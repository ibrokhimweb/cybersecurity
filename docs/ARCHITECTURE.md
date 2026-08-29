# Arxitektura

Bu fayl tizim qanday yig'ilganini tushuntiradi. Arxitektura o'zgarsa — shu fayl ham o'zgaradi, aks holda u yolg'on gapira boshlaydi.

## Umumiy ko'rinish

Bu loyiha kod emas — Claude Code'ning skill formatidagi bilim moduli. "Modul" tushunchasi o'rniga fayl vazifasi tasvirlanadi.

**Stack:** yo'q (faqat Markdown, kod bazasi yo'q)

## Fayllar va vazifasi

| Fayl | Vazifasi |
|---|---|
| `SKILL.md` | Skill kirish nuqtasi — identity, trigger `description`, uchta reference faylga yo'naltirish qoidalari |
| `references/patterns.md` | Xavfsiz patternlar (nima qilish kerak) va anti-patternlar (nima qilmaslik kerak), kod misollari bilan |
| `references/sharp_edges.md` | Kritik zaif nuqtalar — sabab, yechim, belgilar, regex detection pattern |
| `references/validations.md` | Avtomatik tekshiriladigan regex qoidalar — severity, fix action, fayl turi |

Claude Code SKILL.md'dagi `description` maydonidagi kalit so'zlarga qarab shu skillni avtomatik yuklaydi, keyin kerakli reference faylni o'qiydi.

## Ma'lumot oqimi

1. Foydalanuvchi so'rovida trigger so'z bor (masalan "authentication", "SQL injection") → Claude Code `SKILL.md` ni yuklaydi.
2. Vazifa turiga qarab (yaratish / diagnostika / tekshirish) mos reference fayl o'qiladi.
3. Javob shu faylning qoidalariga asoslanadi — umumiy bilimga emas.

## Ma'lumotlar bazasi

**Tanlov:** yo'q

## Tashqi bog'lanishlar

Yo'q. Skill hech qanday tashqi API yoki servisga bog'liq emas — bu sof bilim/qoida to'plami.

## Deploy

**Qayerda ishlaydi:** Alohida "deploy" yo'q. GitHub repo (`https://github.com/ibrokhimweb/cybersecurity`) o'zi distributsiya birligi — kimdir uni klonlab `~/.claude/skills/cybersecurity/` yoki o'z loyihasining `.claude/skills/cybersecurity/` papkasiga qo'yadi.

## Manba va litsenziya

Kontent asl holda Vibeship Spawner Skills loyihasidan olingan (YAML formatda), `omer-metin/skills-for-antigravity` reposi orqali Markdown'ga konvertatsiya qilingan. Litsenziya: Apache 2.0. Atribut `NOTICE` faylida saqlanadi.
