# Installing skill-forge

Three ways, easiest first. Pick one — you only need a single copy per host.

1. **Ask your agent** — copy-paste prompt (best if you don’t use a terminal)
2. **Installer script** — one command, auto-detects your hosts
3. **Copy by hand** — full control, every host’s exact folder below

Whichever you choose, end with **Verify** and **Try it** at the bottom.

---

## 1. Ask your agent (recommended for most people)

Copy this into your agent:

> Install this skill for me: https://github.com/omar-m-h18/skill-forge
> Read https://raw.githubusercontent.com/omar-m-h18/skill-forge/main/AGENT-INSTALL.md and follow it exactly. When done, tell me where you installed it and how you verified it works.

Your agent downloads the skill, places it in the folder your host scans,
checks the files landed correctly (including the classic nested-folder
mistake), and reports the path. Expect a short report like:

```
Installed skill-forge:
- Location: /home/you/.config/opencode/skills/skill-forge
- Version: 2.1.0
- Verification: passed …
```

If your agent says it cannot fetch the repo or cannot write to disk, fall
back to option 2 or 3 below.

## 2. Installer script (Linux/macOS terminal)

```bash
git clone https://github.com/omar-m-h18/skill-forge.git
cd skill-forge
./install.sh
```

With no arguments the installer looks for host config folders
(`${XDG_CONFIG_HOME:-~/.config}/opencode`, `${CLAUDE_CONFIG_DIR:-~/.claude}`,
`~/.codex`, `~/.gemini`, `~/.hermes` — it honours `XDG_CONFIG_HOME` for
OpenCode and `CLAUDE_CONFIG_DIR` for Claude Code)
and installs into each detected host’s global skills folder. Copies are
per-host physical copies; because some hosts also scan shared folders
(see the OpenCode note below), a host may see duplicate skills — pass
`--harness NAME` if you want exactly one copy. If it finds
none, it uses the shared `~/.agents/skills/` folder that several hosts read.

Useful options:

| Flag | What it does |
|---|---|
| `--harness claude` | Install for one host only (`opencode`, `claude`, `codex`, `gemini`, `hermes`, `agents`) |
| `--scope project` | Install into the current project instead of globally (shared `.agents/skills/`; or combine with `--harness`) |
| `--dry-run` | Print what would happen; change nothing |
| `--uninstall` | Remove skill-forge from the location(s) |
| `--no-backup` | Replace an existing copy without keeping a timestamped backup |
| `--source DIR` | Install from a folder other than the script’s own |

Updating is just running `./install.sh` again from a fresh clone: identical
copies are skipped (“already up to date”); a changed copy is backed up to
`skill-forge.bak.<timestamp>` before the new version replaces it.

**Rolling back an update:** remove the new `skill-forge/` copy, then move
the backup back into place: `mv skill-forge.bak.<timestamp> skill-forge`
(in the same skills folder). Backups live inside the scanned skills folder
and some hosts may discover them as duplicate skills, so once a version is
confirmed good, move backups out of the skills folder or delete them.
`--uninstall` makes no backup of its own — it deletes the copy outright.

## 3. Copy by hand

Create the skills folder for your host (table below), make a `skill-forge`
folder inside it, and copy in exactly these files from this repo:

```
skill-forge/
├── SKILL.md
├── LICENSE
├── templates/research-workbook.md
├── templates/topic-skill.md
├── references/evaluation.md
└── references/founder-example.md
```

The finished path must look like `<skills-folder>/skill-forge/SKILL.md`.
Not `skill-forge/skill-forge/SKILL.md` (one folder too deep — no host finds
that), and not the repo’s `README.md`/`docs/` copied in place of the payload.

### Where each host looks

Checked against each host’s current documentation (2026-12-09):

| Host | Global | Project |
|---|---|---|
| OpenCode | `${XDG_CONFIG_HOME:-~/.config}/opencode/skills/` | `.opencode/skills/` |
| Claude Code | `${CLAUDE_CONFIG_DIR:-~/.claude}/skills/` | `.claude/skills/` |
| Codex | `~/.agents/skills/` | `.agents/skills/` |
| Gemini CLI | `~/.gemini/skills/` | `.gemini/skills/` |
| Hermes | `~/.hermes/skills/` | — (global only) |
| Other Agent Skills hosts | `~/.agents/skills/` | `.agents/skills/` |

Notes:

- **OpenCode** also scans `${CLAUDE_CONFIG_DIR:-~/.claude}/skills/` and
  `~/.agents/skills/` as compatibility locations, and `.claude/skills/` /
  `.agents/skills/` in projects — one copy in a shared folder can serve
  several hosts. The installer honours `XDG_CONFIG_HOME` (OpenCode) and
  `CLAUDE_CONFIG_DIR` (Claude Code); unset, both behave as the `~/…`
  defaults above. Other harnesses have no equivalent env override in the
  installer and keep their `~/…` homes.
- **Gemini CLI** also accepts `~/.agents/skills/` / `.agents/skills/` as
  aliases, and can install a skill itself: `gemini skills install
  github.com/omar-m-h18/skill-forge.git`. Project-scope workspace skills
  only load in trusted folders (`/trust`).
- **Hermes** can also scan a shared folder if you add `~/.agents/skills` to
  `skills.external_dirs` in `~/.hermes/config.yaml` — but its native home is
  `~/.hermes/skills/`, which is what the installer uses.
- **Windows:** use path 1 (ask your agent) or copy the payload files with
  Explorer/PowerShell into the same folder names under your user profile
  (e.g. `%USERPROFILE%\.claude\skills\skill-forge\`). `./install.sh` needs a
  POSIX shell (Git Bash / WSL works).

## Verify it worked

1. The file exists: `<skills-folder>/skill-forge/SKILL.md`
2. Its first lines include `name: skill-forge`
3. `LICENSE` came across, and `templates/` and `references/` came across (2 files each)

Then **restart your host or start a new session** — most hosts only scan for
new skills at startup, so “it’s installed but nothing happens” usually just
means the current session predates the install.

## Try it

In the new session, ask for the job in plain words:

> Build me a skill for \[subject\], from \[whose work / which sources\].
> What should good work look like, and what are my limits?

Skill Forge asks about the job, trust sources, and budget — then does the
8-step process in [docs/guide.md](guide.md). If your host supports explicit
skill invocation (`/skills`, `$skill-forge`, …), selecting it by name works
too.

## Troubleshooting

**Skill doesn’t appear after install**
Restart the host / start a new session (see Verify). Then check the path:
it must be `<skills-folder>/skill-forge/SKILL.md` with exactly that casing
(`SKILL.md`, not `skill.md`). For Gemini CLI, run `/skills list` (or
`/skills reload`); for Hermes, `/skills search skill-forge` or
`hermes skills list`.

**Skill exists but never triggers**
Triggering depends on the skill’s `description` matching your request.
Invoke it by name explicitly to confirm it loads; if it loads by name but
not by request, rephrase toward “build me a skill for…”. A host whose
context is full of skills may also shorten descriptions — fewer, sharper
skills trigger more reliably.

**Two copies fight each other**
Project copies generally win over global ones (Claude Code is the notable
exception: personal wins). Remove the copy you don’t mean to use —
`./install.sh --uninstall` only touches the location(s) it detects, so
check both scopes.

**Installer says “already up to date” but I wanted the latest**
You already have the latest from that clone. For a newer version, pull/clone
again and rerun — a differing copy is backed up and replaced automatically.

**Agent-installed copy looks wrong**
Compare against the payload list in option 3. The repo is the source of
truth; re-running `./install.sh` (or asking your agent to redo
[AGENT-INSTALL.md](../AGENT-INSTALL.md)) fixes drift. Never hand-edit the
installed copy and expect the repo to know.

**Uninstall**
`./install.sh --uninstall` (add `--harness`/`--scope` to target one
location). It refuses to remove a folder whose `SKILL.md` isn’t
skill-forge’s, and timestamped backups are left in place for you to delete.
Uninstall itself makes no backup — the removal is immediate, so restore
from a timestamped backup first if you might want the old copy back (see
**Rolling back an update** above).
