#!/usr/bin/env python3
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

NAME_RE = re.compile(r"^name:\s*([a-z0-9]+(?:-[a-z0-9]+)*)\s*$", re.MULTILINE)

REQUIRED_PATTERNS_BY_SKILL = {
    "program-planning": [
        ".plans/STATE.md",
        "initiatives/",
        "docs/specs/",
        ".plans/epics/",
        ".plans/completed/{feature_name}/",
    ],
    "program-refining": [
        ".plans/STATE.md",
        "initiatives/",
        "docs/specs/",
        ".plans/epics/",
        ".plans/completed/{feature_name}/",
        ".plans/{feature_name}/",
    ],
    "feature-planning": [
        ".plans/STATE.md",
        "initiatives/",
        "docs/specs/",
        ".plans/epics/",
        ".plans/completed/{feature_name}/",
        ".plans/{feature_name}/",
    ],
    "feature-implementing": [
        ".plans/STATE.md",
        "initiatives/",
        "docs/specs/",
        ".plans/epics/",
        ".plans/completed/{feature_name}/",
        ".plans/{feature_name}/",
    ],
    "feature-testing": [
        ".plans/STATE.md",
        ".plans/completed/{feature_name}/",
        ".plans/{feature_name}/",
    ],
}


def load_manifest(root: Path) -> list[str]:
    manifest = root / "manifests" / "files.txt"
    return [line.strip() for line in manifest.read_text(encoding="utf-8").splitlines() if line.strip()]


def is_safe_manifest_entry(rel: str) -> bool:
    if not rel or rel.startswith("/"):
        return False
    parts = rel.split("/")
    return all(part not in {"", ".", ".."} for part in parts)


def validate_repo(root: Path) -> list[str]:
    errors: list[str] = []
    opencode = root / "opencode"
    agents = opencode / "AGENTS.md"
    manifest_entries = load_manifest(root)

    if not agents.exists():
        errors.append(f"missing file: {agents}")

    if len(manifest_entries) != len(set(manifest_entries)):
        errors.append("manifest contains duplicate entries")

    for rel in manifest_entries:
        if not is_safe_manifest_entry(rel):
            errors.append(f"unsafe manifest entry: {rel}")
            continue
        path = opencode / rel
        if not path.exists():
            errors.append(f"manifest entry missing: {path}")

    actual_files = sorted(
        str(path.relative_to(opencode))
        for path in opencode.rglob("*")
        if path.is_file()
    )
    manifest_set = set(manifest_entries)
    actual_set = set(actual_files)

    for extra in sorted(actual_set - manifest_set):
        errors.append(f"file present under opencode but missing from manifest: {extra}")

    for missing in sorted(manifest_set - actual_set):
        errors.append(f"manifest entry missing on disk: {missing}")

    skills_dir = opencode / "skills"
    for skill_dir in sorted(p for p in skills_dir.iterdir() if p.is_dir()):
        skill_file = skill_dir / "SKILL.md"
        if not skill_file.exists():
            errors.append(f"missing skill file: {skill_file}")
            continue
        text = skill_file.read_text(encoding="utf-8")
        opening, _, rest = text.partition("\n")
        header, end, body = rest.partition("\n---\n")
        if opening != "---" or not end or not body.strip():
            errors.append(f"invalid skill frontmatter or empty body: {skill_file}")
            continue
        if not re.search(r"^description:[ \t]+\S", header, re.MULTILINE):
            errors.append(f"missing skill description: {skill_file}")
        for link in re.findall(r"\]\(([^)\s]+\.md)(?:#[^)]*)?\)", body):
            if "://" not in link and not (skill_dir / link).is_file():
                errors.append(f"missing skill reference: {skill_file} -> {link}")
        match = NAME_RE.search(header)
        if not match:
            errors.append(f"missing skill name frontmatter: {skill_file}")
            continue
        if match.group(1) != skill_dir.name:
            errors.append(f"skill name mismatch: {skill_file} != {skill_dir.name}")

    for skill_name, patterns in REQUIRED_PATTERNS_BY_SKILL.items():
        plan_skill = skills_dir / skill_name / "SKILL.md"
        text = plan_skill.read_text(encoding="utf-8")
        for pattern in patterns:
            if pattern not in text:
                errors.append(f"missing repo-local planning reference '{pattern}' in {plan_skill}")

    return errors


def validate_installed(target: Path, root: Path) -> list[str]:
    errors: list[str] = []
    for rel in load_manifest(root):
        if not is_safe_manifest_entry(rel):
            errors.append(f"unsafe manifest entry: {rel}")
            continue
        installed = target / rel
        source = root / "opencode" / rel
        if not installed.exists() and not installed.is_symlink():
            errors.append(f"installed file missing: {installed}")
            continue
        if installed.is_symlink():
            if installed.resolve() != source.resolve():
                errors.append(f"installed symlink points to wrong source: {installed}")
            continue
        if installed.read_bytes() != source.read_bytes():
            errors.append(f"installed file contents differ from source: {installed}")
    return errors


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--installed", type=Path)
    args = parser.parse_args()

    root = Path(__file__).resolve().parent
    errors = validate_repo(root)
    if args.installed:
        errors.extend(validate_installed(args.installed, root))

    if errors:
        for error in errors:
            print(f"ERROR: {error}")
        return 1

    print("validation passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
