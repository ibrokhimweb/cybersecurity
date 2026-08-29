---
description: Ishni yakunlash — hujjatlarni yangilash va holatni saqlash
---

# Ishni yakunlash

Sessiyani tugatishdan oldin hamma narsa yozib qo'yilganiga ishonch hosil qiladi. `Stop` hook bloklashidan **oldin** ishlatiladi.

## Tartib

### 1. Nima qilindi

`git diff`, `git status` va sessiya kontekstidan aniqla: bu sessiyada nima o'zgardi.

### 2. `docs/STATUS.md` ni yangila

- `Oxirgi yangilanish` — bugungi sana
- `Tugagan` — shu sessiyada tugatilgan ishlar qo'shiladi
- `Ustida ishlanyapti` — yarim qolgan ish bo'lsa, aniq qayerda to'xtaganini yoz
- `Keyingi qadam` — keyingi sessiya nimadan boshlashi. **Aniq bo'lsin**: "davom etish" emas, "`src/lib/auth.ts` da token yangilash mantiqini yozish"
- `Bloklangan` — to'siq bo'lsa
- `Ochiq savollar` — hal qilinmagan savollar

Sarlavhalar formatini buzma — `session-start` hook ularni o'qiydi.

### 3. Qarorlar

Bu sessiyada muhim qaror qabul qilinganmi? Qilingan bo'lsa va `DECISIONS.md` ga yozilmagan bo'lsa — `/decide` bilan yoz.

### 4. Hujjatlar

Quyidagilardan biri eskirgan bo'lsa yangila:
- `README.md` — ishga tushirish buyruqlari yoki bog'liqliklar o'zgargan bo'lsa
- `docs/ARCHITECTURE.md` — yangi modul yoki tashqi bog'lanish qo'shilgan bo'lsa
- `.env.example` — yangi muhit o'zgaruvchisi paydo bo'lgan bo'lsa

### 5. Git

Commit qilinmagan o'zgarish bo'lsa — **ayt**, lekin o'zing commit qilma. Commit faqat so'ralganda.

### 6. Xulosa

```
Sessiya yakuni
Qilindi   : <qisqa ro'yxat>
Yangilandi: <qaysi hujjatlar>
Keyingi   : <keyingi qadam>
Commit    : <N ta o'zgarish commit kutmoqda | toza>
```

## Qoida

Bo'sh yoki umumiy gap yozma. "Ishlar davom etdi" — bu ma'lumot emas. Aniq fayl, aniq funksiya, aniq qadam.
