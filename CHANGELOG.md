# Changelog

## Unreleased

- Added root `AGENTS.md`: agents that clone/open this repo are pointed at
  `AGENT-INSTALL.md` automatically when asked to install skill-forge.
- README: illustrative example exchange, copy-paste starter prompts, and
  honest expectations about effort and partial results.

## 2.1.0 — 2026-12-09

Documentation and install overhaul, so anyone can install skill-forge
without knowing anything about agent hosts:

- **Added `AGENT-INSTALL.md`** — step-by-step instructions for an AI agent
  given the repo link (“install this for me”), with scope guards, a
  per-host destination table, backup rules, and a verification checklist.
- **Added `install.sh`** — zero-dependency POSIX installer. Auto-detects
  OpenCode, Claude Code, Codex, Gemini CLI, and Hermes; supports
  `--harness`, `--scope project`, `--dry-run`, `--uninstall`, and
  timestamped backups when replacing an existing copy.
- **Added `docs/install.md`** — per-host skills folders (verified against
  current host docs; Gemini CLI is now `~/.gemini/skills/`), update and
  uninstall instructions, and troubleshooting.
- **Added `docs/guide.md`** — plain-language walkthrough: a one-minute
  example, the three guiding ideas, and the eight steps explained simply.
- **Added `CONTRIBUTING.md`** — the repo-as-source-of-truth rule and the
  tests every change must pass.
- **Rewrote `README.md`** as a single happy path: agent prompt → installer →
  manual copy, then an honest comparison table and FAQ.
- **Changed `SKILL.md`** — merged the duplicated “Onboarding” and “How to
  use” sections into one; added literal example requests; widened the
  trigger description. Procedure unchanged.
- **Shrank `skill-forge.txt`** to a short pointer at the README and
  AGENT-INSTALL.md so the three documents can’t drift apart again.

## 2.0.0 — 2026-12-04

Shareable edition: harness-agnostic `SKILL.md`, onboarding contract,
README, `skill-forge.txt` summary, LICENSE (MIT), templates for the
research workbook and generated skills, and evaluation/founder-example
references.
