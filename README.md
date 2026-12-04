# skill-forge

A builder skill: turn a subject or body of work into a **tested, reusable skill folder**.

You are the student: the goal is better work from the agent, not an expert persona, a giant report, or a guarantee of expertise. The output is a separate skill folder for the researched application.

- Version: 2.0.0
- License: MIT
- Author: Omar

## What it does

`skill-forge` guides a host agent through a research-then-build process:

1. Define the job (not just the subject) and capture a baseline.
2. Map competence and find readable source bodies.
3. Read, verify and keep an evidence ledger.
4. Reconcile sources into operating rules (evidence / heuristic / hypothesis).
5. Write the new topic skill folder (SKILL.md + references).
6. Test the skill on actual work (baseline vs. skill, with reserved transfer cases).
7. Hand off: deliver the skill folder with a usage prompt, file list, gaps, and maintenance info.

## Repository layout

```
SKILL.md                     agent-facing instructions (entry point)
skill-forge.txt              human-readable summary
templates/
  research-workbook.md       working record (keep outside the generated skill)
  topic-skill.md            template for the new skill's SKILL.md
references/
  evaluation.md             baseline/acceptance evaluation method
  founder-example.md        worked illustration (not evidence)
```

## Install

skill-forge is a skill folder (a `SKILL.md` plus supporting files), so it works in any host that supports the Agent Skills standard. To use it:

1. Download this repo — `git clone git@github.com:omar-m-h18/skill-forge.git` or download the ZIP from GitHub.
2. Copy the `skill-forge` folder into the host's skill locations, for example:
   - workspace-level: `<workspace-root>/.agents/skills/skill-forge/`
   - global: `~/.gemini/config/skills/skill-forge/`, `~/.claude/skills/skill-forge/`, and similar per-host directories.
   (Use whatever locations your host documents; the folder can live anywhere on the skill search path.)
3. The host then sees the skill by its `description` trigger; you can also invoke it by name.

If your host ships a skill installer command (e.g., `npx skills add ...`), you can use that instead of copying the folder manually.

## Usage

Ask for a new reusable skill built from a subject, a practitioner's body of work, or an existing folder of material. The skill is used when the task matches its description ("Use when building a skill from research").

## License

MIT — see [LICENSE](LICENSE).
