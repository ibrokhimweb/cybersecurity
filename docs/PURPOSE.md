# Nima uchun bu loyiha bor

Bu fayl kamdan-kam o'zgaradi. O'zgarsa — sabab `DECISIONS.md` ga yoziladi.

## Muammo

AI agent kod yozayotganda yoki mavjud loyihani tekshirayotganda xavfsizlik zaifliklarini (SQL injection, XSS, hardcoded secrets, zaif shifrlash, CSRF va h.k.) qo'lda eslab yurishi qiyin va nomukammal. Skill bu bilimni tizimli, har doim mavjud qoidalar to'plamiga aylantiradi.

## Kim foydalanadi

O'zi — boshqa Core loyihalarida Claude Code orqali (avtomatik trigger bo'ladi: "security", "auth", "encryption", "OWASP" va h.k. so'zlarda). Shuningdek GitHub'da ochiq bo'lgani uchun istalgan Claude Code foydalanuvchisi o'z `~/.claude/skills/` papkasiga qo'shib ishlatishi mumkin.

## Muvaffaqiyat mezoni

- Skill tegishli kalit so'zlarda (`SKILL.md` dagi `description`) to'g'ri trigger bo'ladi.
- Kod yozish so'ralganda `references/patterns.md` dagi xavfsiz patternlarga amal qilinadi.
- Loyiha tekshirilganda `references/sharp_edges.md` va `references/validations.md` asosida zaif nuqtalar topiladi.

## MVP ko'lami

### Birinchi versiyada bor

`SKILL.md` + `references/{patterns,sharp_edges,validations}.md` — manbadan (Vibeship Spawner Skills, `omer-metin/skills-for-antigravity` orqali) klonlangan, ingliz tilida, o'zgartirilmagan holda.

### Birinchi versiyada yo'q

- O'zbek tiliga tarjima
- Avtomatik skanerlash skripti (hozircha faqat qo'llanma — regex patternlar `validations.md` da yozilgan, lekin ularni ishga tushiruvchi kod yo'q)
- Til-specific qo'shimcha patternlar (Python, Go va h.k. uchun alohida bo'limlar)

## Bu loyiha nima EMAS

Ko'lam kengayib ketmasligi uchun: yuqoridagi "yo'q" ro'yxatidagi narsalar ustida ishlash uchun avval `PURPOSE.md` o'zgarishi va sababi `DECISIONS.md` ga yozilishi kerak.
