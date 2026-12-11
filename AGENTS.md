# AGENTS.md

## What this is
airl-diagnostics is a single Claude Code skill (Russian language) for AIRL: a diagnostics chat that asks a client up to 7 questions, one at a time with answer options, and ends with a personal commercial proposal or a call script for a sales manager. It is markdown only, with no code, build or tests.

## Layout
- `SKILL.md` the skill itself (frontmatter `name: airl-diagnostics`, `description`, `argument-hint`, then the instructions).
- `references/questions.md`, `references/output.md`, `references/bot.md` reference files the skill reads.
- `install.sh` copies `SKILL.md` and `references/*.md` into `~/.claude/skills/airl-diagnostics/`.
- `README.md` user-facing install and usage guide in Russian.

## Modes the skill implements
- Setup (once): 5 questions to the owner, writes `DIAGNOSTICS.md` with the question set.
- Diagnostics (per client): up to 7 questions, result shown in chat and saved under `diagnostics/` (gitignored).

## Commands
There is nothing to build or test. Do not run `install.sh` here: it writes into `~/.claude` of whoever runs it.
Before committing, check that the frontmatter still parses and the referenced files exist:
```bash
head -5 SKILL.md
ls references/
```

## Conventions
- Write the skill text in Russian; file names and identifiers in Latin.
- The `description` in frontmatter decides when the skill triggers; keep it detailed and keep the trigger phrases.
- The skill must not invent services or prices; it takes them only from the owner's setup. Keep that rule when editing.
- If you add a reference file, also make sure `install.sh` copies it (it copies `references/*.md`).

## Do not
- Do not commit anything under `diagnostics/` or real client answers.
- Do not add API keys, tokens or client contact details to the skill or references.
