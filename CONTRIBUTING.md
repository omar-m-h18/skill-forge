# Contributing

Thanks for helping. The rules that keep this repo trustworthy are short:

## The repo is the source of truth

- Make changes in a clone of this repo, never in an installed copy under `~/.agents/skills/`, `~/.claude/skills/`, etc. Installed copies are deployments; edits there drift silently (this already happened once — see CHANGELOG 2.0.0 → 2.1.0).
- The skill’s payload is exactly `SKILL.md`, `LICENSE`, `templates/`, and `references/`. Those are what `install.sh` and [AGENT-INSTALL.md](AGENT-INSTALL.md) copy. Docs (`README.md`, `docs/`, `AGENT-INSTALL.md`) are for humans and installing agents; they don’t ship inside the installed skill folder.

## Changing the skill (`SKILL.md`)

- Keep it lean: trigger, scope, core procedure, pitfalls, verification. Detail goes in `references/` and loads on demand.
- The `description` frontmatter is the trigger — keep it in the words users actually type (“build me a skill for…”). Test both activation (right prompt loads it) and non-activation (unrelated prompt doesn’t).
- Bump `metadata.version` in the `SKILL.md` frontmatter (`version`/`author` live under `metadata:` per the Agent Skills spec — spec top-level fields are name/description/license/compatibility/metadata, plus `platforms:` retained as a Hermes host-gate extension (Hermes reads top-level `platforms:`; absent means all OSes)), the version line in `README.md`, and add a `CHANGELOG.md` entry in the same change.

## Changing install behavior

- `install.sh` must stay POSIX `sh`, zero-dependency, and safe by default: dry-run available, existing copies backed up (timestamped) before replacement, uninstall refuses folders that aren’t skill-forge’s.
- Any new host path must be checked against that host’s current documentation — paths move (Gemini’s did). Note the source when you add one.
- Test in a throwaway `HOME` before committing, e.g.:

  ```bash
  tmp=$(mktemp -d)
  HOME="$tmp" ./install.sh --harness claude            # installs into $tmp/.claude/skills
  HOME="$tmp" ./install.sh --harness claude            # again → "already up to date"
  HOME="$tmp" ./install.sh --harness claude --uninstall
  ```

## Changing the docs

- Every command printed in the README or docs must have been run exactly as written. Expected output shown to users must match real output.
- Keep the happy path single and linear (agent prompt → installer → manual). New detail goes in `docs/`, linked at the point of need.
- Run the install-from-docs-alone test: in a fresh session with no repo context, hand an agent only the README/AGENT-INSTALL prompt and see if it installs unaided. Any question it must ask is a doc bug.

## Style

Plain words first, jargon defined when first used. Short sentences. One idea per section. If a change makes a first-time user stop and think “wait, what?”, simplify the change.
