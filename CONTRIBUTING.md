# Contributing

## Adding a new skill

1. Copy `skills/_template/` to `skills/<your-skill-name>/`
2. Edit `skill.yaml` with your metadata
3. Write your skill in `skill.md`
4. Add a `README.md` with usage examples
5. Add entry to `registry.yaml`
6. Submit a pull request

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
