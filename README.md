# Skill Forge

**Turn research into a tested agent skill.**

Stop re-explaining the same research to your agent in every session. Skill Forge is a research-first builder that turns a subject or body of work into a tested, reusable agent skill — for any host that reads `SKILL.md`. It finds primary sources, keeps an evidence ledger, writes the skill, then tests it against a baseline and fresh cases before you call it done.

*Status: v2.1.0 · MIT · Works in OpenCode, Claude Code, Codex, Gemini CLI, Hermes, and any Agent Skills host. On Windows, use install Path 1 below or run the installer under WSL/Git Bash (Path 2 needs a POSIX shell).*

---

## Install it (pick one — the first is easiest)

### 1. Let your agent do it 🤖

Copy this prompt into your agent (OpenCode, Claude Code, Codex, Gemini CLI, Hermes…):

> Install this skill for me: https://github.com/omar-m-h18/skill-forge
> Read https://raw.githubusercontent.com/omar-m-h18/skill-forge/main/AGENT-INSTALL.md and follow it exactly. When done, tell me where you installed it and how you verified it works.

Your agent fetches the skill, puts it where your host looks for skills, checks it landed correctly, and reports back. That’s it. The repo also carries an `AGENTS.md`, so an agent that simply clones or opens the folder gets pointed at the same install steps automatically — no second link needed.

### 2. One command in a terminal (Linux/macOS; Windows: Path 1, or WSL/Git Bash)

```bash
git clone https://github.com/omar-m-h18/skill-forge.git
cd skill-forge
./install.sh
```

No questions asked: the installer detects which agent hosts you have (OpenCode, Claude Code, Codex, Gemini CLI, Hermes), copies the skill into each one’s skills folder, and verifies the result. It installs a separate physical copy per detected host — hosts that also scan shared folders may then see duplicates, so pass `--harness NAME` if you want exactly one copy. When an existing copy differs it is first backed up with a timestamp (`skill-forge.bak.<timestamp>`); preview any run with `--dry-run`, and undo with `--uninstall` (which itself makes no backup). You’ll see output like:

```
• installed version 2.1.0 → /home/you/.config/opencode/skills/skill-forge

Done. Your host may need a restart or a new session before it sees the new skill.
Try it:  "Build me a skill for [subject], from [whose work / which sources]."
```

Options when you need them: `--harness claude` (one host only), `--scope project` (this project only), `--dry-run` (preview), `--uninstall`. Full list: `./install.sh --help`.

### 3. Copy it by hand

Create a folder named `skill-forge` inside your host’s skills directory (table below), then copy these files into it: `SKILL.md`, `LICENSE`, the `templates/` folder, and the `references/` folder. Restart your host or start a new session. Details, including every host’s exact folder: **[docs/install.md](docs/install.md)**.

| Host | Global (every project) | Project (this repo only) |
|---|---|---|
| OpenCode | `${XDG_CONFIG_HOME:-~/.config}/opencode/skills/` | `.opencode/skills/` |
| Claude Code | `${CLAUDE_CONFIG_DIR:-~/.claude}/skills/` | `.claude/skills/` |
| Codex | `~/.agents/skills/` | `.agents/skills/` |
| Gemini CLI | `~/.gemini/skills/` | `.gemini/skills/` |
| Hermes | `~/.hermes/skills/` | — |
| Other Agent Skills hosts | `~/.agents/skills/` | `.agents/skills/` |

## Try it

Start a **new session** (most hosts only notice new skills then), and ask for the job — not just the subject:

> Build me a skill for evaluating feature requests from creator-tool users, from Teresa Torres’s and Marty Cagan’s discovery work.

Skill Forge asks only for what’s missing (what “good” looks like, which sources you trust, your limits), then: captures a baseline of how your agent does today → reads primary sources with an evidence ledger → writes the new skill → tests it on the same tasks plus fresh reserved cases → hands you the finished skill folder with a usage prompt and honest gaps. A plain-language tour: **[docs/guide.md](docs/guide.md)**.

Here’s the shape of a run (illustrative exchange, not a transcript):

> **You:** Build me a skill for evaluating feature requests from creator-tool users, from Teresa Torres’s and Marty Cagan’s discovery work. Good decisions check evidence of a real problem, not enthusiasm.
> **Agent:** Two gaps before I start — which sources should I trust, and any limits on time or access? …anything I can’t read will be listed as a gap, not filled in.
> **You:** Their books and talks are fine. Keep private customer notes out of the skill.
> **Agent (later):** Done. You get a `feature-request-discovery/` folder (lean `SKILL.md` + evidence/examples/tests references), tested against your baseline on the same tasks plus fresh cases. Untested: one source I could only excerpt — labelled in the handoff.

**Copy-paste starters** — pick the shape that matches what you have:

- From a subject and trusted names: `Build me a skill for [the job], from [whose work / which sources].`
- From material you already collected: `Turn the material in [folder or files] into a reusable skill for [the job]. Keep private notes out of the generated skill.`
- Not sure yet: `I want a skill for [roughly what], but I haven’t pinned down the job or sources. Ask me only what’s missing: the job, what good looks like, trusted sources, and limits.`

**What to expect:** a short question round, then research and testing that scale with your scope and budget — there is no fixed length or quota, and a narrow job finishes far sooner than a broad one. If sources turn out unreadable or files can’t be saved, you get a clearly labelled partial result (or the complete files with their intended paths), never a fake “complete”.

## What it does, in eight steps

1. **Define the job** — “evaluate feature requests” beats “learn product sense”.
2. **Capture a baseline** — run representative tasks *before* researching, so improvement is measurable.
3. **Find the people and primary sources** — their own books, talks, docs; not summaries of summaries.
4. **Read and verify** — every load-bearing claim gets a traceable evidence-ledger entry.
5. **Reconcile into rules** — each rule labelled *evidence*, *heuristic*, or *hypothesis*, with exceptions.
6. **Write the skill folder** — a lean `SKILL.md` plus focused `references/` files, loaded on demand.
7. **Test on real work** — baseline vs. skill on the same tasks, plus fresh transfer cases and counterexamples.
8. **Hand off** — the folder, a plain-language usage prompt, what was tested, and what wasn’t.

## Who it’s for — and not for

**For you** if you keep re-teaching your agent the same hard-won research, or you want a skill built from a practitioner’s body of work that you can actually trust and re-test.

**Not for** one-off questions (just ask), or high-stakes medical/legal/financial decisions (this process is not a credential — get expert review).

## How it compares

| | Hand-written `SKILL.md` | Built-in skill creators | Skill Forge |
|---|---|---|---|
| Built from researched primary sources | only if you do the work | usually not — scaffolds from your prompt | **yes, with an evidence ledger** |
| Baseline-vs-skill testing | up to you | rare | **built in, with reserved fresh cases** |
| Labels advice vs. evidence vs. guesses | up to you | no | **yes, per rule** |
| Harness-specific | written for one host | written for one host | **any `SKILL.md` host** |
| Best when | you already know the method cold | you want a quick scaffold | the *research itself* is the job |

## FAQ

**Which agents does it work with?**
Any host that reads the open Agent Skills standard (`SKILL.md` folder): OpenCode, Claude Code, Codex, Gemini CLI, Hermes, and others. The installer detects yours automatically; the manual folders are tabled above and in [docs/install.md](docs/install.md).

**Do I need a terminal?**
No. The easiest path is the copy-paste prompt for your agent in step 1 of Install. A terminal and `./install.sh` is path 2; copying files by hand is path 3.

**What happens after I install it?**
Nothing — until you start a new session and ask for the job (“build me a skill for…”), or your host matches your request to the skill automatically. Installing never changes your agent’s behavior on unrelated tasks, and it never installs or publishes the skills it builds without your say-so.

**What does it actually produce?**
A separate skill folder for your subject: a lean `SKILL.md` with conditional rules, plus focused `references/` (evidence, examples, tests). You get the exact file list, a plain-language prompt for using it, and an honest list of gaps and untested areas.

**How is this different from asking my agent to “just write a skill”?**
It separates research from writing, and testing from storytelling. Claims must trace to verified passages, advice is labelled heuristic or hypothesis rather than dressed up as fact, and the new skill must beat a saved baseline on identical tasks — including fresh cases it wasn’t tuned on.

**Can it work offline or without browsing?**
It works with whatever your host provides. If your agent cannot browse, it asks you for readable sources and states the coverage limit instead of pretending full research happened. If it cannot save files, it returns each complete file with its intended path.

**Will the skills it builds make my agent an expert?**
No — and it won’t claim to. The deliverable is an auditable, tested skill folder with stated limits, not a guarantee of expertise. Passing a few test cases never proves mastery, and the skill says so.

**How do I update or remove it?**
Run `./install.sh` again from a fresh clone — identical copies are skipped, changed copies are backed up with a timestamp before replacement. `./install.sh --uninstall` removes it (backups are left untouched; uninstall itself makes no backup, so it cannot be undone except by reinstalling or restoring a backup).
**Rolling back an update:** delete the new `skill-forge/` copy, then rename the timestamped backup back: `mv skill-forge.bak.<timestamp> skill-forge`. Backups sit inside the skills folder and some hosts may discover them as duplicate skills — once a version is confirmed good, move backups out of the skills folder (or delete them).

**Is my research private?**
The research workbook is a working record kept *outside* the generated skill, precisely so private notes and source copies never leak into a shared folder. Only the finished skill’s rules and short, attributed passages travel with it.

**License and cost?**
MIT, free. Use it, copy it, share it — see [LICENSE](LICENSE).

## Repository layout

```
SKILL.md                     agent-facing instructions (the skill itself)
LICENSE                        MIT license (ships inside the installed skill)
install.sh                   one-command installer (auto-detects your hosts)
AGENTS.md                    tells agents opening this repo how to install it
AGENT-INSTALL.md             instructions for an agent installing this for you
docs/
  install.md                 every host's folder, update/uninstall, troubleshooting
  guide.md                   plain-language walkthrough with a worked example
templates/
  research-workbook.md       working record (keep outside generated skills)
  topic-skill.md             template for the skills Skill Forge builds
references/
  evaluation.md              baseline/acceptance testing method
  founder-example.md         worked illustration (not evidence)
skill-forge.txt              short pointer to this README and AGENT-INSTALL.md
```

## Contributing & help

This repository is the single source of truth — installed copies are deployments of it, never the other way round. See [CONTRIBUTING.md](CONTRIBUTING.md). Problems installing? [docs/install.md](docs/install.md) covers the common ones (skill not appearing, wrong folder nesting, hosts that need a restart).

## License

MIT — see [LICENSE](LICENSE). Version 2.1.0, by Omar.
