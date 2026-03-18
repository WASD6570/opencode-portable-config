#!/usr/bin/env bash
set -euo pipefail

MODE="copy"
DRY_RUN=0
TARGET="${HOME}/.config/opencode"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --copy)
      MODE="copy"
      shift
      ;;
    --symlink)
      MODE="symlink"
      shift
      ;;
    --target)
      [[ $# -ge 2 ]] || { echo "Missing value for --target" >&2; exit 1; }
      TARGET="$2"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      cat <<'EOF'
Usage: ./install.sh [--copy|--symlink] [--target PATH] [--dry-run]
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
SRC_DIR="${ROOT}/opencode"
MANIFEST="${ROOT}/manifests/files.txt"
BACKUP_BASE="${HOME}/.config/opencode-backups/wasd-opencode-config"
STATE_BASE="${BACKUP_BASE}/state"
STAMP="$(date +%Y%m%d-%H%M%S)"
MANAGED_MARKER="${TARGET}/.wasd-opencode-config.managed"
TARGET_REAL=""
TARGET_ID=""
BACKUP_DIR=""
STATE_FILE=""
MUTATED=0

run() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '[dry-run]'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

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
    echo "Refusing to write through symlink: $path" >&2
    exit 1
  fi

  if [[ -e "$path" && ! -f "$path" ]]; then
    echo "Refusing to overwrite non-file path: $path" >&2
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

rollback_on_error() {
  local exit_code="$1"

  if [[ "$exit_code" -eq 0 || "$MUTATED" -eq 0 ]]; then
    return
  fi

  while IFS= read -r rel; do
    [[ -z "$rel" ]] && continue
    validate_manifest_entry "$rel"
    ensure_safe_target_path "$rel"
    rm -f "${TARGET}/${rel}"
    if [[ -f "${BACKUP_DIR}/${rel}" || -L "${BACKUP_DIR}/${rel}" ]]; then
      mkdir -p "${TARGET}/$(dirname "$rel")"
      mv "${BACKUP_DIR}/${rel}" "${TARGET}/${rel}"
    fi
  done < "$MANIFEST"

  rm -f "$MANAGED_MARKER" "$STATE_FILE"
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

ensure_supported_destination() {
  local dst="$1"

  if [[ -e "$dst" && ! -f "$dst" && ! -L "$dst" ]]; then
    echo "Refusing to overwrite non-file destination: $dst" >&2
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

backup_existing() {
  run mkdir -p "$BACKUP_DIR"

  while IFS= read -r rel; do
    [[ -z "$rel" ]] && continue
    validate_manifest_entry "$rel"
    ensure_safe_target_path "$rel"
    dst="${TARGET}/${rel}"
    ensure_supported_destination "$dst"
    if [[ -L "$dst" || -f "$dst" ]]; then
      run mkdir -p "${BACKUP_DIR}/$(dirname "$rel")"
      run mv "$dst" "${BACKUP_DIR}/${rel}"
    fi
  done < "$MANIFEST"
}

preflight_manifest() {
  while IFS= read -r rel; do
    [[ -z "$rel" ]] && continue
    validate_manifest_entry "$rel"
    ensure_safe_target_path "$rel"
    ensure_supported_destination "${TARGET}/${rel}"

    if [[ ! -f "${SRC_DIR}/${rel}" || ! -r "${SRC_DIR}/${rel}" ]]; then
      echo "Missing readable source file for manifest entry: ${SRC_DIR}/${rel}" >&2
      exit 1
    fi
  done < "$MANIFEST"
}

install_copy() {
  while IFS= read -r rel; do
    [[ -z "$rel" ]] && continue
    validate_manifest_entry "$rel"
    ensure_safe_target_path "$rel"
    ensure_supported_destination "${TARGET}/${rel}"
    run mkdir -p "${TARGET}/$(dirname "$rel")"
    run cp "${SRC_DIR}/${rel}" "${TARGET}/${rel}"
  done < "$MANIFEST"
}

install_symlink() {
  while IFS= read -r rel; do
    [[ -z "$rel" ]] && continue
    validate_manifest_entry "$rel"
    ensure_safe_target_path "$rel"
    ensure_supported_destination "${TARGET}/${rel}"
    run mkdir -p "${TARGET}/$(dirname "$rel")"
    run ln -s "${SRC_DIR}/${rel}" "${TARGET}/${rel}"
  done < "$MANIFEST"
}

write_manifest_snapshot() {
  ensure_safe_file_destination "${BACKUP_DIR}/managed-manifest.txt"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '[dry-run] copy manifest to %s\n' "${BACKUP_DIR}/managed-manifest.txt"
  else
    cp "$MANIFEST" "${BACKUP_DIR}/managed-manifest.txt"
  fi
}

write_state_file() {
  ensure_safe_file_destination "$STATE_FILE"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '[dry-run] write %s\n' "$STATE_FILE"
  else
    mkdir -p "$STATE_BASE"
    cat > "$STATE_FILE" <<EOF
target=${TARGET_REAL}
target_id=${TARGET_ID}
backup_dir=${BACKUP_DIR}
mode=${MODE}
EOF
  fi
}

write_marker() {
  ensure_safe_file_destination "$MANAGED_MARKER"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '[dry-run] write %s\n' "$MANAGED_MARKER"
  else
    printf 'managed=1\n' > "$MANAGED_MARKER"
  fi
}

main() {
  trap 'rollback_on_error "$?"' EXIT
  ensure_safe_target_root
  TARGET_REAL="$(resolve_path "$TARGET")"
  TARGET_ID="$(target_id_for "$TARGET")"
  BACKUP_DIR="${BACKUP_BASE}/${TARGET_ID}/${STAMP}"
  STATE_FILE="${STATE_BASE}/${TARGET_ID}.env"
  ensure_safe_host_path "$BACKUP_BASE"
  ensure_safe_host_path "$STATE_BASE"
  ensure_safe_host_path "${BACKUP_BASE}/${TARGET_ID}"
  ensure_safe_host_path "$BACKUP_DIR"

  if [[ -e "$MANAGED_MARKER" || -e "$STATE_FILE" ]]; then
    echo "Target already appears managed; uninstall first: ${TARGET}" >&2
    exit 1
  fi

  preflight_manifest
  run mkdir -p "$TARGET"
  MUTATED=1
  backup_existing

  if [[ "$MODE" == "copy" ]]; then
    install_copy
  else
    install_symlink
  fi

  write_manifest_snapshot
  write_state_file
  write_marker

  if [[ "$DRY_RUN" -eq 0 ]]; then
    python3 "${ROOT}/validate.py" --installed "$TARGET"
    printf 'Installed to %s using %s mode.\n' "$TARGET" "$MODE"
    printf 'Backup: %s\n' "$BACKUP_DIR"
  fi

  trap - EXIT
}

main
