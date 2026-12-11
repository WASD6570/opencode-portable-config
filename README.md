# wasd-opencode-config

Portable global OpenCode config for personal machines.

This repo manages:

- `~/.config/opencode/AGENTS.md`
- `~/.config/opencode/skills/` (skill definitions, references and templates listed in the manifest)

It does not install or create repo-local planning artifacts such as `.plans/`, `initiatives/`, or `docs/specs/`. The bundled planning skills are written so durable artifacts stay in the repository they are invoked from.

For safety, reinstalling onto an already managed target is blocked. Uninstall first, then install the new version.

## Layout

```text
opencode/
  AGENTS.md
  skills/<skill-id>/SKILL.md
  skills/<skill-id>/...    # supporting Markdown and licenses where needed
opencode.example.json
install.sh
uninstall.sh
validate.py
manifests/files.txt
```

## Install

Optional V2 settings: merge the fields you want from `opencode.example.json` into your global `opencode.json` or `opencode.jsonc`. The installer does not manage runtime settings, credentials or CLI preferences. Choose an available model. The GitHub example uses the remote server with OAuth; skip it if you already have a GitHub connection. Check `opencode mcp list` and sign in through `/mcps` if needed.

Copy mode:

```bash
./install.sh --copy
```

Symlink mode:

```bash
./install.sh --symlink
```

Dry run:

```bash
./install.sh --copy --dry-run
```

By default the target is `~/.config/opencode`.

## Uninstall

```bash
./uninstall.sh
```

This removes the managed `AGENTS.md` and `skills/` entries and restores the backup recorded for that target install when available.

## Validate

Validate repo contents:

```bash
python3 validate.py
```

Validate an installed target too:

```bash
python3 validate.py --installed "$HOME/.config/opencode"
```

## Notes

- `install.sh` creates timestamped backups under `~/.config/opencode-backups/wasd-opencode-config/`.
- `install.sh` only manages files listed in `manifests/files.txt`.
- OpenCode V2 watches configuration changes. Use `/reload` if discovery needs refreshing.
