# copr-skills

Community marketplace for Claude Code skills. Also usable from Cursor via a
symlink-based install script.

## Try in Claude Code, Cursor, Claude.ai, and the API

### Claude Code

Register this repository as a Claude Code Plugin marketplace:

```
/plugin marketplace add fedora-copr/copr-skills
```

Then browse and install skills:

1. Select `Browse and install plugins`
2. Select the skill set you want
3. Select `Install now`

Or install a specific plugin directly:

```
/plugin install <skill-name>@copr-skills
```

After installing, use the skill by mentioning it in conversation.

### Cursor

Clone this repo, then run:

```bash
./scripts/install-cursor.sh
```

This installs (or updates) everything into `~/.cursor/`. Re-run it
after `git pull` to pick up new or updated skills. Useful options:

```bash
./scripts/install-cursor.sh --target ./.cursor/skills   # install into a project instead of your home dir
./scripts/install-cursor.sh --remove                    # uninstall
```

### Codex

```bash
./scripts/install-cursor.sh --target ~/.agents/skills   # install
./scripts/install-cursor.sh --remove                    # uninstall
```

### Claude.ai

To use skills from this repository or upload custom skills, follow the instructions in [Using skills in Claude](https://support.claude.com/en/articles/12512180-using-skills-in-claude#h_a4222fa77b).

### Claude API

Use skills via the Claude API. See the [Skills API Quickstart](https://docs.claude.com/en/api/skills-guide#creating-a-skill) for details.

## Structure

```
skills/
  <skill-name>/
    SKILL.md                    # skill implementation (Claude Code / Cursor entrypoint)
    skill.yaml                  # metadata
    README.md                   # usage docs
```

## Submit a skill

See [CONTRIBUTING.md](CONTRIBUTING.md).
