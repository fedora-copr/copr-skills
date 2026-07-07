# Contributing

## Adding a new skill

1. Copy `skills/_template/` to `skills/<your-skill-name>/`
2. Edit `skill.yaml` with your metadata
3. Write your skill in `SKILL.md` (this file name must be uppercase — it's
   the entrypoint both Claude Code and Cursor look for)
4. Add a `README.md` with usage examples
5. Add an entry to `registry.yaml`
6. Add an entry to the `plugins` array in the root `.claude-plugin/marketplace.json`
   (this is what makes `/plugin install <your-skill-name>@copr-skills` work)
7. Submit a pull request

## Skill naming

- Lowercase, kebab-case
- Descriptive, concise

## Metadata requirements

All fields in `skill.yaml` are required:
- `name` — unique identifier
- `version` — semver
- `author` — your name or handle
- `description` — one-line summary
- `category` — one of the categories in `categories.yaml`
- `tags` — searchable keywords
- `license` — SPDX identifier
