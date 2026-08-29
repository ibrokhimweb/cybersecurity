# Qaror jurnali

Har bir muhim qaror shu yerga **darhol** yoziladi — keyinga qoldirilmaydi.

Bu faylni asosan AI agentlar o'qiydi: yangi qaror qabul qilishdan oldin mavjud qarorlarga zid kelmasligi tekshiriladi. Shuning uchun format qat'iy.

## Format

| Maydon | Qiymat |
|---|---|
| `ID` | `D-001` dan boshlab o'sadi. Hech qachon qayta ishlatilmaydi. |
| `Holat` | `active` — kuchda · `superseded` — boshqa qaror bilan almashtirilgan · `reverted` — qaytarilgan |
| `Ishonch` | `aniq` — asosli qaror · `taxmin` — ma'lumot yetishmagan, tavsiya asosida qabul qilingan |
| `Teg` | qidirish uchun: `stack` `db` `auth` `deploy` `security` `scope` `ux` `infra` |

**Qaror o'chirilmaydi.** Fikr o'zgarsa — eski yozuvning holati `superseded` ga o'tadi va yangi qarorga havola qo'yiladi.

`taxmin` belgili qarorlar aniqlik paydo bo'lganda qayta ko'rib chiqiladi.

---

## D-001 — Loyiha ochildi

| | |
|---|---|
| Sana | 2026-08-30 |
| Holat | active |
| Ishonch | aniq |
| Teg | scope stack |

**Qaror:** `cybersecurity` loyihasi `library` turida (moslashtirilgan) ochildi, `skills` guruhi ichida (`projects/skills/cybersecurity`). Stack: yo'q (faqat Markdown). Ma'lumotlar bazasi: yo'q. Deploy: yo'q.

**Sabab:** Claude Code uchun xavfsizlik skili — loyihani zaif nuqtalarga tekshiradi va kod yozishda xavfsizlik qoidalariga amal qildiradi.

**Ta'siri:** Loyiha Core standarti bo'yicha qurildi (`~/Desktop/claude/rules/structure.md`), lekin kod loyihasi bo'lmagani uchun bir nechta ochiq kelishilgan chetlashish bilan (qarang D-005).

---

## D-002 — `skills` guruh sifatida, har skill alohida repo

| | |
|---|---|
| Sana | 2026-08-30 |
| Holat | active |
| Ishonch | aniq |
| Teg | scope infra |

**Qaror:** `projects/skills/` — Core standartidagi oddiy guruh papkasi (`bots` kabi, domensiz). Har bir skill (masalan `cybersecurity`) ichida **to'liq alohida loyiha** sifatida quriladi va **o'z GitHub repo'siga** ega bo'ladi.

**Sabab:** Har bir skill mustaqil distributsiya birligi bo'lishi kerak — boshqalar faqat kerakli skillni klonlab olishi uchun, butun Core repo'sini emas.

**Alternativa:** Bitta monorepo ichida barcha skillar — rad etildi, chunki distributsiya (git clone qilib `~/.claude/skills/` ga qo'yish) qiyinlashadi.

**Ta'siri:** Keyingi har bir skill shu naqsh bo'yicha quriladi: `projects/skills/<skill-nomi>/`, alohida GitHub repo.

---

## D-003 — Repo ildizida to'g'ridan-to'g'ri `SKILL.md`

| | |
|---|---|
| Sana | 2026-08-30 |
| Holat | active |
| Ishonch | aniq |
| Teg | scope |

**Qaror:** `SKILL.md` va `references/` repo **ildizida** turadi (Core meta-fayllari — `CLAUDE.md`, `docs/`, `.claude/ — bilan bir qatorda), `skill/` kabi ichki papkaga joylashtirilmaydi.

**Sabab:** Boshqalar repo'ni to'g'ridan-to'g'ri klonlab `~/.claude/skills/cybersecurity/` ga qo'ya olishi kerak — qo'shimcha papka qatlami bu jarayonni murakkablashtiradi.

**Alternativa:** Core skeleti ustunlik qilib, skill fayllari `skill/` ichida — rad etildi, distributsiya qulayligi ustunlik qildi.

---

## D-004 — Skill matni ingliz tilida qoladi

| | |
|---|---|
| Sana | 2026-08-30 |
| Holat | active |
| Ishonch | aniq |
| Teg | scope |

**Qaror:** `SKILL.md` va `references/*.md` ingliz tilida qoladi (manbadagidek). Faqat loyiha meta qismi (`CLAUDE.md`, `docs/`, `.claude/rules/`) o'zbek tilida.

**Sabab:** Claude Code skill ekotizimida (skills.sh, boshqa foydalanuvchilar) trigger tizimi va portativlik ingliz tilida ishlashni talab qiladi — butun ekotizim shu tilda.

---

## D-005 — Litsenziya: Apache 2.0 + NOTICE

| | |
|---|---|
| Sana | 2026-08-30 |
| Holat | active |
| Ishonch | aniq |
| Teg | scope |

**Qaror:** Repo litsenziyasi Apache 2.0. `NOTICE` fayliga asl manba (Vibeship Spawner Skills) va konvertatsiya qiluvchi (`omer-metin/skills-for-antigravity`) uchun atribut yoziladi.

**Sabab:** Manba kontenti aynan shu litsenziya bilan tarqatilgan (`omer-metin/skills-for-antigravity` repo, `LICENSE` fayli). Bir xil litsenziyani saqlash — huquqiy jihatdan eng toza yo'l.

**Alternativa:** MIT — rad etildi, chunki Apache 2.0 kodni boshqa litsenziyaga qayta litsenziyalash NOTICE talablari sababli to'g'ri kelavermaydi.

---

## D-006 — Skeletdan olib tashlangan qismlar

| | |
|---|---|
| Sana | 2026-08-30 |
| Holat | active |
| Ishonch | aniq |
| Teg | scope |

**Qaror:** Standart Core skeletidan quyidagilar olib tashlandi:

- `src/`, `tests/`, `examples/` — kod yozilmaydi, hammasi Markdown
- `.mcp.json` — lokal MCP server kerak emas
- `.claude/agents/*` (code-reviewer, test-runner, explorer, doc-writer, db-migrator) — kod loyihasi emas, agentlar kerak emas
- `.claude/hooks/post-write-lint.sh` — lint qoidasi Markdown-only loyihaga mos emas
- `.claude/commands/review.md`, `ship.md` — yo'q qilingan agentlarga (`code-reviewer`, `test-runner`) tayanadi
- `docs/BOOTSTRAP.md` — kod skeleton generatsiya vositasi (`npm init` va h.k.) kerak emas; MVP shunchaki manba fayllarni ko'chirishdan iborat, bu D-001 sessiyasida bevosita bajarildi

**Sabab:** Bu loyiha kod emas, balki Claude Code skill-kontenti. Kod-yo'naltirilgan standart skelet elementlari qo'llanilmaydi.

**Ta'siri:** Qolgan skelet: `CLAUDE.md`, `README.md`, `.gitignore`, `.env.example` (bo'sh, kalitsiz), `docs/{PURPOSE,ARCHITECTURE,DECISIONS,STATUS}.md`, `CHANGELOG.md`, `.claude/{settings.json,statusline.sh,rules/,commands/{decide,wrap}.md,hooks/{session-start,pre-bash-guard,session-stop-sync,core-protect}.sh,skills/(bo'sh)}`, repo ildizida `SKILL.md` + `references/` + `LICENSE` + `NOTICE`.

---

## D-007 — GitHub'ning avtomatik `README.md`/`LICENSE` bilan birlashtirish

| | |
|---|---|
| Sana | 2026-08-30 |
| Holat | active |
| Ishonch | aniq |
| Teg | infra |

**Qaror:** `git push` paytida remote'da GitHub reponi yaratishda avtomatik qo'shilgan `README.md` (repo tavsifi) va `LICENSE` (GitHub'ning standart Apache 2.0 shabloni) borligi aniqlandi. Ikkalasi ham bizning versiyalarimizga zid emas edi (bir xil litsenziya, bir xil loyiha tavsifi) — `git merge origin/main --allow-unrelated-histories -X ours` bilan birlashtirildi, bizning to'liqroq versiyalarimiz saqlandi.

**Sabab:** Force push bilan remote tarixini yo'q qilish o'rniga oddiy merge — hech narsa yo'qolmaydi, ikkala tomon tarixi saqlanadi.

**Ta'siri:** Keyingi skill loyihalarida GitHub repo yaratishda "Add README" / "Choose a license" avtomatik variantlari **belgilanmasligi** tavsiya etiladi — bu qadamni qayta-qayta bajarish shart emas.
