#!/usr/bin/env bash
set -euo pipefail

TARGET="${HOME}/.config/opencode"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      [[ $# -ge 2 ]] || { echo "Missing value for --target" >&2; exit 1; }
      TARGET="$2"
      shift 2
      ;;
    -h|--help)
      cat <<'EOF'
Usage: ./uninstall.sh [--target PATH]
EOF
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANAGED_MARKER="${TARGET}/.wasd-opencode-config.managed"
BACKUP_BASE="${HOME}/.config/opencode-backups/wasd-opencode-config"
STATE_BASE="${BACKUP_BASE}/state"

resolve_path() {
  python3 - "$1" <<'PY'
from pathlib import Path
import sys

print(Path(sys.argv[1]).expanduser().resolve())
PY
}

ensure_safe_host_path() {
  python3 - "$1" <<'PY'
from pathlib import Path
import sys

raw = Path(sys.argv[1]).expanduser()
path = raw if raw.is_absolute() else (Path.cwd() / raw)

if path.exists() and not path.is_dir():
    raise SystemExit(f"Path must be a directory path: {path}")

for candidate in [path, *path.parents]:
    if candidate.exists() and candidate.is_symlink():
        raise SystemExit(f"Path must not include symlinks: {candidate}")

for ancestor in path.parents:
    if ancestor.exists() and not ancestor.is_dir():
        raise SystemExit(f"Path has a non-directory ancestor: {ancestor}")
PY
}

ensure_safe_file_destination() {
  local path="$1"

  ensure_safe_host_path "$(dirname "$path")"

  if [[ -L "$path" ]]; then
    echo "Refusing to use symlink file path: $path" >&2
    exit 1
  fi

  if [[ -e "$path" && ! -f "$path" ]]; then
    echo "Refusing to use non-file path: $path" >&2
    exit 1
  fi
}

target_id_for() {
  python3 - "$1" <<'PY'
from pathlib import Path
import hashlib
import sys

raw = str(Path(sys.argv[1]).expanduser().resolve())
print(hashlib.sha256(raw.encode('utf-8')).hexdigest()[:12])
PY
}

ensure_safe_target_root() {
  python3 - "$TARGET" <<'PY'
from pathlib import Path
import sys

raw = Path(sys.argv[1]).expanduser()
if any(ord(ch) < 32 or ord(ch) == 127 for ch in str(raw)):
    raise SystemExit(f"Target path contains control characters: {raw!r}")

target = raw if raw.is_absolute() else (Path.cwd() / raw)

if target.exists() and not target.is_dir():
    raise SystemExit(f"Target root must be a directory path: {target}")

for candidate in [target, *target.parents]:
    if candidate.exists() and candidate.is_symlink():
        raise SystemExit(f"Target path must not include symlinks: {candidate}")

for ancestor in target.parents:
    if ancestor.exists() and not ancestor.is_dir():
        raise SystemExit(f"Target path has a non-directory ancestor: {ancestor}")
PY
}

ensure_safe_target_path() {
  local rel="$1"
  local current="$TARGET"
  local dir_part
  dir_part="$(dirname "$rel")"

  if [[ "$dir_part" == "." ]]; then
    return
  fi

  IFS='/' read -r -a parts <<< "$dir_part"
  for part in "${parts[@]}"; do
    [[ -z "$part" ]] && continue
    current="${current}/${part}"
    if [[ -L "$current" ]]; then
      echo "Refusing to use symlink parent under target: $current" >&2
      exit 1
    fi
    if [[ -e "$current" && ! -d "$current" ]]; then
      echo "Refusing to use non-directory parent under target: $current" >&2
      exit 1
    fi
  done
}

ensure_removable_destination() {
  local dst="$1"

  if [[ -e "$dst" && ! -f "$dst" && ! -L "$dst" ]]; then
    echo "Refusing to remove non-file managed path: $dst" >&2
    exit 1
  fi
}

validate_manifest_entry() {
  local rel="$1"

  if [[ -z "$rel" || "$rel" == /* ]]; then
    echo "Invalid manifest entry: $rel" >&2
    exit 1
  fi

  IFS='/' read -r -a parts <<< "$rel"
  for part in "${parts[@]}"; do
    if [[ -z "$part" || "$part" == "." || "$part" == ".." ]]; then
      echo "Invalid manifest entry: $rel" >&2
      exit 1
    fi
  done
}

ensure_safe_target_root
TARGET_REAL="$(resolve_path "$TARGET")"
TARGET_ID="$(target_id_for "$TARGET")"
STATE_FILE="${STATE_BASE}/${TARGET_ID}.env"
ensure_safe_host_path "$BACKUP_BASE"
ensure_safe_host_path "$STATE_BASE"
ensure_safe_host_path "${BACKUP_BASE}/${TARGET_ID}"
ensure_safe_file_destination "$MANAGED_MARKER"
ensure_safe_file_destination "$STATE_FILE"

if [[ ! -f "$MANAGED_MARKER" || -L "$MANAGED_MARKER" ]]; then
  echo "Target is not marked as managed by wasd-opencode-config: ${TARGET}" >&2
  exit 1
fi

if [[ ! -f "$STATE_FILE" || -L "$STATE_FILE" ]]; then
  echo "Managed state file is missing for target: ${TARGET}" >&2
  exit 1
fi

STATE_DATA="$(python3 - "$STATE_FILE" <<'PY'
from pathlib import Path
import sys

state = Path(sys.argv[1])
values = {
    "backup_dir": "",
    "target": "",
    "target_id": "",
}
for line in state.read_text(encoding="utf-8").splitlines():
    for key in values:
        if line.startswith(f"{key}="):
            values[key] = line.split("=", 1)[1]

print(values["backup_dir"])
print(values["target"])
print(values["target_id"])
PY
)"

BACKUP_DIR="$(printf '%s\n' "$STATE_DATA" | python3 -c 'import sys; print(sys.stdin.read().splitlines()[0])')"
STATE_TARGET="$(printf '%s\n' "$STATE_DATA" | python3 -c 'import sys; lines=sys.stdin.read().splitlines(); print(lines[1] if len(lines) > 1 else "")')"
STATE_TARGET_ID="$(printf '%s\n' "$STATE_DATA" | python3 -c 'import sys; lines=sys.stdin.read().splitlines(); print(lines[2] if len(lines) > 2 else "")')"

if [[ "$STATE_TARGET" != "$TARGET_REAL" || "$STATE_TARGET_ID" != "$TARGET_ID" ]]; then
  echo "Managed state does not match target: ${TARGET}" >&2
  exit 1
fi

EXPECTED_PREFIX="${BACKUP_BASE}/${TARGET_ID}/"
EXPECTED_PREFIX_REAL="$(resolve_path "${BACKUP_BASE}/${TARGET_ID}")/"
BACKUP_DIR_REAL="$(resolve_path "$BACKUP_DIR")"
ensure_safe_host_path "$BACKUP_DIR"

case "${BACKUP_DIR_REAL}/" in
  "${EXPECTED_PREFIX_REAL}"*) ;;
  *)
    echo "Backup dir is outside the managed namespace: ${BACKUP_DIR}" >&2
    exit 1
    ;;
esac

MANIFEST_SNAPSHOT="${BACKUP_DIR_REAL}/managed-manifest.txt"
ensure_safe_file_destination "$MANIFEST_SNAPSHOT"

if [[ ! -f "$MANIFEST_SNAPSHOT" || -L "$MANIFEST_SNAPSHOT" ]]; then
  echo "Manifest snapshot is missing for target: ${TARGET}" >&2
  exit 1
fi

ACTIVE_MANIFEST="$(mktemp)"
trap 'rm -f "$ACTIVE_MANIFEST"' EXIT
cp "$MANIFEST_SNAPSHOT" "$ACTIVE_MANIFEST"

while IFS= read -r rel; do
  [[ -z "$rel" ]] && continue
  validate_manifest_entry "$rel"
  ensure_safe_target_path "$rel"
  ensure_removable_destination "${TARGET}/${rel}"
done < "$ACTIVE_MANIFEST"

while IFS= read -r rel; do
  [[ -z "$rel" ]] && continue
  validate_manifest_entry "$rel"
  ensure_safe_target_path "$rel"
  ensure_removable_destination "${TARGET}/${rel}"
  rm -f "${TARGET}/${rel}"
done < "$ACTIVE_MANIFEST"

RESTORED=0

if [[ -n "$BACKUP_DIR_REAL" && -d "$BACKUP_DIR_REAL" ]]; then
  while IFS= read -r rel; do
    [[ -z "$rel" ]] && continue
    validate_manifest_entry "$rel"
    if [[ -f "${BACKUP_DIR_REAL}/${rel}" || -L "${BACKUP_DIR_REAL}/${rel}" ]]; then
      ensure_safe_target_path "$rel"
      mkdir -p "${TARGET}/$(dirname "$rel")"
      mv "${BACKUP_DIR_REAL}/${rel}" "${TARGET}/${rel}"
      RESTORED=1
    fi
  done < "$ACTIVE_MANIFEST"
fi

if [[ "$RESTORED" -eq 1 ]]; then
  printf 'Restored backup from %s\n' "$BACKUP_DIR_REAL"
else
  printf 'Removed managed files; no backup found to restore.\n'
fi

rm -f "${TARGET}/.wasd-opencode-config.managed"
rm -f "$STATE_FILE"
