# Skill Forge, explained simply

*New here? This page takes about five minutes. You’ll see the whole process work on one small example before any theory. If you just want to install, see [install.md](install.md) instead.*

## First, see it happen

You type one sentence:

> Build me a skill for deciding what to learn next when a user requests a feature.

Skill Forge doesn’t just write a skill. It asks a few short questions —

- What should the finished skill *do* — what decision should it help with?
- What does good work look like?
- Whose work do you trust?
- What are the limits: time, money, access, privacy?

— then it goes away and does research like a careful student: finds the real sources, reads them, and keeps notes on exactly where every claim came from. At the end you don’t get a giant report. You get a **folder with a skill in it**, tested on real tasks, plus a short note saying what was *not* covered.

That folder is the point. Everything else on this page explains how it’s made and why you can trust it more than “just ask the AI to write a skill”.

## The three ideas behind everything

**1. Define the job, not the subject.**
“Learn product sense” is too big to test. “Given a feature request, produce a problem hypothesis, diagnostic questions, the riskiest assumption, and a next test” is a job you can check. Skill Forge always squeezes your topic down to a job like that first.

**2. The agent is the student.**
You are not installing expertise into the model. You’re giving it a well-researched playbook to follow. The playbook labels every rule honestly:

| Label | Means | Example |
|---|---|---|
| **Evidence** | A source actually establishes this | “Torres’s interview method asks about past behaviour, not hypotheticals [source S3]” |
| **Heuristic** | A useful rule of thumb, incl. practitioner advice | “Ask about the last time they did the job, not whether they’d pay” |
| **Hypothesis** | A promising guess, not yet tested | “This diagnostic will surface the real problem in creator tools” |

If a rule can’t trace back to something read and verified, it says so. That honesty is a feature.

**3. Test the skill like you’d test software.**
Before researching, Skill Forge saves how your agent handles the job *today* (the **baseline**). After writing the skill, it runs the same tasks again — plus **fresh cases it didn’t tune on** — and compares. If the baseline was already fine, it tells you. Passing a few examples never proves mastery, and the skill says that too.

## The eight steps, one by one

**Step 1 — Define the job.**
One short conversation. Output: a brief you could read in 30 seconds — the job, what good looks like, trusted sources, limits, and where the finished folder will live.

**Step 2 — Map the territory and capture a baseline.**
The agent lists the decisions a good practitioner makes here: core concepts, common mistakes, judgement calls, and what’s deliberately out of scope. Then it runs a few representative tasks *before reading anything new*, and saves the exact prompts and answers. Fresh test cases are set aside now, untouched, for later.

**Step 3 — Find the people and the real sources.**
Not blog summaries of summaries. The practitioners’ own books, essays, talks with transcripts, papers, official docs, and real artefacts — plus at least one credible competing view. Only material the agent can actually read counts; gaps are recorded as gaps.

**Step 4 — Read, verify, keep a ledger.**
Each important claim gets an entry: source, exact supporting passage, what it does and doesn’t prove. Quotes get checked against the text, numbers get checked for units and arithmetic, duplicate copies of the same original count once. Anything that can’t be verified is marked unverified and kept out of the rules.

**Step 5 — Turn knowledge into behaviour.**
Sources are compared against each other — different contexts often explain apparent disagreements. What survives becomes a small set of operating rules, each in the same shape:

> **When** [context] → ask [diagnostic question] → then [action], **because** [evidence] — **except** [failure mode]. **Check**: [observable result].

**Step 6 — Write the skill folder.**
A lean `SKILL.md` (trigger, scope, core rules, procedure, pitfalls) with the heavy detail in linked `references/` files that load only when needed. This is the folder you’ll actually use.

**Step 7 — Test it.**
Same tasks, same model, same rubric — only difference: the skill. Then the reserved fresh cases and a counterexample (a case where blindly following the rules would be wrong). Failures get fixed and retested; anything untested is labelled untested.

**Step 8 — Hand off.**
You receive the folder, a plain-language prompt for using it, what was read and tested, and what’s still missing. Nothing is installed or published without your separate say-so.

## A worked example (small slice)

The repo’s [`references/founder-example.md`](../references/founder-example.md) walks one narrow slice end-to-end — *deciding what to learn next when a creator-tool user requests a feature* —:

- **Candidate rule (a hypothesis until tested):** when a prospect says “I’d definitely pay for a dashboard,” ask them to walk through the last time they did the job and the workaround they used — don’t count hypothetical enthusiasm as demand.
- **Development case:** a creator says “I’d pay for that.” Does the agent seek evidence instead of declaring validation?
- **Fresh transfer case:** same method, different creator workflow. Does it still produce a relevant next test?
- **Counterexample:** a paying customer’s export is broken *today*. The right move is fixing the operational problem, not prescribing discovery interviews.

Notice what makes the rule useful: it says when to act, what to ask, what to do, why, when *not* to, and how you’d know it worked. “Be customer-obsessed” does none of that. (Those cases are illustrations — a real run reserves different, unseen cases and saves actual before/after answers.)

## Using the skill it builds

Once you have the folder, using it is one sentence, e.g.:

> Read this `feature-request-discovery` skill and apply it to this new request: *[paste request + context]*. Give me the decision, the uncertainty, and the next test.

Hosts that match skills automatically will pick the folder up when a request fits its `description`; every host lets you invoke it by name (menus like `/skills`, or `$skill-name` in Codex).

## Honest limits

- A skill doesn’t teach the model weights anything permanent. Your host must load the files again each session.
- Research is bounded by what could be read legally and actually opened. Excerpts are labelled excerpts.
- For medical, legal, financial, or safety-critical work, this process is not a substitute for expert review.
- When time runs out you get a clearly-labelled *partial* skill — missing parts omitted, never fabricated.

## Go deeper

- The full procedure, exactly as agents follow it: [`SKILL.md`](../SKILL.md)
- How testing works in detail: [`references/evaluation.md`](../references/evaluation.md)
- The templates the agent fills in: [`templates/`](../templates/)
- Installing and troubleshooting: [install.md](install.md)
