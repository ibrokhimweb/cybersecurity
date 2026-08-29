# Cybersecurity — Claude Code Skill

Claude Code uchun xavfsizlik skili — loyihani zaif nuqtalarga tekshiradi va kod yozishda xavfsizlik qoidalariga amal qildiradi.

| | |
|---|---|
| Turi | library (moslashtirilgan — kod yo'q, faqat skill kontenti) |
| Stack | yo'q (Markdown) |
| Deploy | yo'q — GitHub repo o'zi distributsiya birligi |
| Yaratildi | 2026-08-30 |

## Ish tartibi

1. Ish boshlashdan oldin `docs/STATUS.md` o'qiladi — nima tugagan, keyingi qadam nima.
2. Muhim qaror qabul qilinganda **darhol** `docs/DECISIONS.md` ga yoziladi. Keyinga qoldirilmaydi.
3. Arxitektura o'zgarsa `docs/ARCHITECTURE.md` yangilanadi.
4. Yangi tashqi bog'liqlik qo'shilsa `README.md` va `.env.example` yangilanadi.

## Buyruqlar

| Buyruq | Vazifasi |
|---|---|
| `/decide` | Qarorni `docs/DECISIONS.md` ga to'g'ri formatda yozadi |
| `/wrap` | Ishni yakunlaydi: `STATUS.md` va hujjatlarni yangilaydi |

`/review` va `/ship` bu loyihada yo'q — ular `code-reviewer`/`test-runner` agentiga tayanadi, bu yerda kod yozilmaydi (sabab: `docs/DECISIONS.md` D-005).

## Skill mazmuni va Core meta qismi

Bu repo ikki qatlamdan iborat:

- **`SKILL.md` + `references/`** — haqiqiy distributsiya birligi. Claude Code buni `~/.claude/skills/cybersecurity/` yoki loyiha ichidagi `.claude/skills/cybersecurity/` sifatida o'qiydi. **Shu ikkisi skill mazmuni bo'lgani uchun ingliz tilida qoladi.**
- **`CLAUDE.md`, `docs/`, `.claude/` (loyiha meta qismi)** — Core boshqaruvi uchun, o'zbek tilida, boshqa Core loyihalari bilan bir xil standartda.

`SKILL.md` yoki `references/` ga o'zgarish kiritilganda `CHANGELOG.md` yangilanadi.

## Kontekst

- **Nima uchun bu loyiha bor:** `docs/PURPOSE.md`
- **Qanday yig'ilgan:** `docs/ARCHITECTURE.md`
- **Nega shunday qilingan:** `docs/DECISIONS.md`
- **Hozir qayerda:** `docs/STATUS.md`

## Chegaralar

- `.env` o'qilmaydi, ekranga chiqarilmaydi, commit qilinmaydi.
- Avtomatik commit yo'q — commit faqat aniq so'ralganda.
- Core papkasi (`~/Desktop/claude/`) dagi `rules/`, `registry/`, `templates/` fayllari bu sessiyadan o'zgartirilmaydi.
- Bu loyiha Core standartiga bo'ysunadi: `~/Desktop/claude/rules/structure.md`.

@.claude/rules/architecture.md
@.claude/rules/naming.md
@.claude/rules/testing.md
@.claude/rules/security.md
@.claude/rules/git.md
