# Cybersecurity — Claude Code Skill

A Claude Code skill that reviews projects for security vulnerabilities and enforces secure coding practices while code is being written.

## What this is

This skill turns Claude into a security-minded engineer: when triggered by keywords like `security`, `authentication`, `authorization`, `encryption`, `OWASP`, `XSS`, `SQL injection`, `CSRF`, `secrets`, `password`, `JWT`, `OAuth`, it consults its reference files before writing or reviewing code.

- **`SKILL.md`** — entry point. Defines the security-engineer identity and points to the right reference file depending on the task (creation, diagnosis, or review).
- **`references/patterns.md`** — secure patterns to follow (defense in depth, least privilege, input validation, secrets management, session security) and anti-patterns to avoid, each with code examples.
- **`references/sharp_edges.md`** — critical vulnerability classes (SQL injection, XSS, hardcoded secrets, CSRF, weak crypto, broken sessions, IDOR, and more), each with cause, fix, symptoms, and a detection regex.
- **`references/validations.md`** — machine-checkable regex rules with severity and fix action, for automated or manual scanning.

## Install

**Global** (available in every Claude Code session):

```bash
git clone https://github.com/ibrokhimweb/cybersecurity.git ~/.claude/skills/cybersecurity
```

**Project-specific** (only this project):

```bash
git clone https://github.com/ibrokhimweb/cybersecurity.git .claude/skills/cybersecurity
```

Claude Code loads `SKILL.md` automatically once it's under a recognized `skills/` directory and triggers on the keywords in its `description`.

## Origin & license

The skill content originates from [Vibeship Spawner Skills](https://github.com/vibeforge1111/vibeship-spawner-skills) (originally YAML), converted to Markdown by [omer-metin/skills-for-antigravity](https://github.com/omer-metin/skills-for-antigravity). See [NOTICE](NOTICE) for full attribution.

Licensed under [Apache License 2.0](LICENSE).

## Project management (Core)

This repo is also managed as a project under [ibrokhimweb's Core system](https://github.com/ibrokhimweb) — see `docs/` for purpose, architecture, and decision history, and `CLAUDE.md` for how Claude Code should work in this repo.
