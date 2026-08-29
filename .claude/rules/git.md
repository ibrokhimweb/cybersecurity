# Git qoidalari

## Commit

**Avtomatik commit yo'q.** Commit faqat aniq so'ralganda qilinadi.

Commit xabari ingliz tilida, buyruq shaklida, kichik harf bilan:

```
add user authentication
fix null check in date parser
refactor api client into modules
update readme install steps
```

- Sarlavha 72 belgidan oshmasin, nuqta qo'yilmaydi.
- "updated", "fixes", "adding" emas — `update`, `fix`, `add`.
- Nima uchun qilinganini tushuntirish kerak bo'lsa — bo'sh qator qoldirib, tanada yoziladi.

## Bitta commit — bitta fikr

- Refaktoring va yangi funksiya **aralashtirilmaydi**. Alohida commit.
- Formatlash o'zgarishlari mazmun o'zgarishi bilan aralashtirilmaydi.
- Commit'ni tushuntirish uchun "va" so'zi kerak bo'lsa — u ikkita commit bo'lishi kerak edi.

## Branch

| Turi | Format | Misol |
|---|---|---|
| Yangi funksiya | `feat/<qisqa-nom>` | `feat/user-profile` |
| Xato tuzatish | `fix/<qisqa-nom>` | `fix/token-refresh` |
| Refaktoring | `refactor/<qisqa-nom>` | `refactor/api-client` |
| Hujjat | `docs/<qisqa-nom>` | `docs/setup-guide` |

Kichik loyihalarda to'g'ridan-to'g'ri `main` da ishlash mumkin — bu qaror `docs/DECISIONS.md` ga yoziladi.

## Nima commit qilinmaydi

- `.env` va har qanday kalit — `.gitignore` da bo'lishi shart
- `node_modules/`, `dist/`, `build/`, `.next/`, `.venv/`
- 1 MB dan katta fayllar (hook ogohlantiradi)
- Yiqilgan test bilan kod — avval tuzatiladi yoki test alohida commit qilinadi

## Tarixni qayta yozish

`git push --force`, `git reset --hard`, `git clean -fd` — hook tasdiq so'raydi.

Push qilingan commit'lar qayta yozilmaydi. Xato bo'lsa — yangi commit bilan tuzatiladi (`git revert`), tarix o'zgartirilmaydi.

## Qachon commit qilinadi

- Bir ma'noli, ishlaydigan o'zgarish tugagach
- Katta ish oxirigacha kutilmaydi — bo'laklab commit qilinadi
- Kun oxirida yarim ish qolsa — `wip:` prefiksi bilan commit qilinishi mumkin, lekin u push qilinmaydi va keyin birlashtiriladi
