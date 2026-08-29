<div align="center">

<img src="docs/images/hero.jpg" alt="Cybersecurity — Claude Code Skill" width="640"/>

# 🛡️ Cybersecurity — Claude Code Skill

**Turn Claude into a security engineer.** Vulnerability review, secure-by-default code generation, and OWASP-grade guardrails — triggered automatically, zero setup.

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
[![Stars](https://img.shields.io/github/stars/ibrokhimweb/cybersecurity?style=social)](https://github.com/ibrokhimweb/cybersecurity)
[![Claude Code Skill](https://img.shields.io/badge/Claude%20Code-Skill-5A32FB?logo=anthropic&logoColor=white)](https://github.com/ibrokhimweb/cybersecurity)
[![Format](https://img.shields.io/badge/format-SKILL.md-black)](SKILL.md)

</div>

> Security knowledge scattered across blog posts and half-remembered OWASP talks doesn't scale. This skill packages it into three reference files Claude actually reads before it writes or reviews a line of code — the same 11 vulnerability classes that show up in breach reports, every time.

<br/>

## 🧠 What it does

Drop this skill into any Claude Code session and it triggers automatically on: `security` · `authentication` · `authorization` · `encryption` · `OWASP` · `vulnerability` · `XSS` · `SQL injection` · `CSRF` · `secrets` · `password` · `JWT` · `OAuth` · `permissions` · `audit` · `compliance`.

Once triggered, Claude adopts a security-engineer identity built on 7 core principles — defense in depth, fail secure, least privilege, zero trust, assume breach — and grounds every answer in the reference files below instead of general knowledge.

| Task | Claude consults |
|---|---|
| **Writing new code** | [`references/patterns.md`](references/patterns.md) — secure patterns + anti-patterns, each with a code example |
| **Diagnosing a report or bug** | [`references/sharp_edges.md`](references/sharp_edges.md) — 11 critical vulnerability classes: cause, fix, symptoms, detection regex |
| **Reviewing existing code** | [`references/validations.md`](references/validations.md) — 13 machine-checkable regex rules with severity + fix action |

<br/>

## 📦 Install

**Global** — available in every Claude Code session on this machine:

```bash
git clone https://github.com/ibrokhimweb/cybersecurity.git ~/.claude/skills/cybersecurity
```

**Project-only** — scoped to one repo:

```bash
git clone https://github.com/ibrokhimweb/cybersecurity.git .claude/skills/cybersecurity
```

That's it — no config, no API keys, no dependencies. Claude Code reads `SKILL.md`'s frontmatter and takes it from there.

<br/>

## 🔍 Vulnerability coverage

`references/sharp_edges.md` and `references/validations.md` cover:

`SQL Injection` · `XSS` · `Hardcoded Secrets` · `CSRF` · `Missing Authentication` · `Missing Authorization (IDOR/BOLA)` · `Insecure Password Storage` · `Broken Sessions` · `Weak Cryptography` · `Exposed Error Details` · `Unvalidated Redirects`

Each entry ships with a detection regex — usable as a manual review checklist or wired into a linter/pre-commit hook.

<br/>

## 🗂️ What's inside

```
cybersecurity/
├── SKILL.md                     ← entry point: identity + trigger description
└── references/
    ├── patterns.md              ← 6 secure patterns + 6 anti-patterns
    ├── sharp_edges.md           ← 11 vulnerability classes, deep-dive
    └── validations.md           ← 13 regex rules, severity + fix action
```

<br/>

## 📜 Origin & License

Content originates from [Vibeship Spawner Skills](https://github.com/vibeforge1111/vibeship-spawner-skills) (originally YAML), converted to Markdown by [omer-metin/skills-for-antigravity](https://github.com/omer-metin/skills-for-antigravity). Full attribution in [NOTICE](NOTICE).

Licensed under [Apache License 2.0](LICENSE).

<br/>

<div align="center">

<sub>Managed as a Core project — see <code>docs/</code> for purpose, architecture, and full decision history, and <code>CLAUDE.md</code> for how Claude Code should work in this repo.</sub>

</div>
