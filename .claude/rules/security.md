# Xavfsizlik qoidalari — Cybersecurity Skill

Core qoidalari (`~/Desktop/claude/rules/security.md`) shu loyihada ham kuchda. Quyidagilar — qo'shimcha.

## Maxfiy ma'lumot

Bu loyihada maxfiy kalit yo'q va kerak ham emas — faqat Markdown kontent, kod yozilmaydi, tashqi servis chaqirilmaydi.

## Skill kontenti ustidan ishlash

- `SKILL.md` va `references/*.md` ga o'zgartirish kiritishdan oldin manba (agar boshqa loyihadan klonlangan bo'lsa) va bu loyihaning o'z qo'shimchalari aniq ajratiladi — qaysi qism qayerdan kelgani `CHANGELOG.md` da qayd etiladi.
- `references/validations.md` dagi regex patternlar **tekshirilmagan holda** ishonchli deb qaralmaydi — real kodda sinovdan o'tkazilmasdan boshqa loyihaga tavsiya qilinmaydi.
- Bu skill boshqa loyihalarda xavfsizlik bo'yicha maslahat beradi — shuning uchun undagi tavsiyalar (masalan bcrypt rounds, AES rejimi) zamonaviy amaliyotga mos qolishi vaqti-vaqti bilan tekshiriladi.

## Taqiqlangan buyruqlar

Quyidagilar hook orqali bloklanadi:
- `rm -rf`, ommaviy o'chirish
- `git push --force`, `git reset --hard`, `git clean -fdx`
- `.env` ni o'qiydigan yoki chop etadigan buyruqlar

## Tashqi harakatlar

Deploy, ommaviy nashr, xabar yuborish, to'lov — har biri alohida tasdiq so'raydi. Bir marta berilgan ruxsat keyingi safarga o'tmaydi.

## Kalit ochilib qolsa

Ish to'xtatiladi, darhol xabar beriladi, kalit almashtirilishi kerakligi aytiladi. Sukut saqlab davom etilmaydi.
