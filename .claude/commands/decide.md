---
description: Qarorni docs/DECISIONS.md ga to'g'ri formatda yozish
argument-hint: [qaror qisqacha]
---

# Qarorni yozib qo'yish

Qabul qilingan qarorni `docs/DECISIONS.md` ga qat'iy formatda yozadi. Qo'lda yozilganda format buziladi va ID takrorlanadi — shuning uchun shu buyruq ishlatiladi.

## Tartib

1. `docs/DECISIONS.md` ni o'qi. Oxirgi ID ni top, keyingisini hisobla (`D-007` → `D-008`).
2. `$ARGUMENTS` dan qarorni ol. Berilmagan bo'lsa — suhbat kontekstidan aniqla yoki so'ra.
3. Quyidagilar noaniq bo'lsa **so'ra**, taxmin qilma:
   - Sabab nima? (eng muhimi — kelajakdagi siz shuni o'qiydi)
   - Qanday alternativa ko'rib chiqildi va nega rad etildi?
   - Ishonch darajasi: `aniq` mi `taxmin` mi?
   - Teg: `stack` `db` `auth` `deploy` `security` `scope` `ux` `infra`
4. Mavjud qarorlarni ko'r — yangisi ulardan biriga **zid** kelyaptimi. Zid kelsa:
   - Eski qarorning holatini `superseded` ga o'zgartir va yangi ID ga havola qo'y
   - Yangi qarorda eskisiga havola ber
5. Yozuvni fayl oxiriga qo'sh.

## Format

```markdown
## D-00N — <sarlavha>

| | |
|---|---|
| Sana | YYYY-MM-DD |
| Holat | active |
| Ishonch | aniq |
| Teg | stack db |

**Qaror:** <nima qaror qilindi>

**Sabab:** <nega — asosiy qism>

**Alternativa:** <nima ko'rib chiqildi> — rad etildi, chunki <sabab>

**Ta'siri:** <bu nimaga ta'sir qiladi>
```

## Qoidalar

- Eski qaror **hech qachon o'chirilmaydi** va tahrirlanmaydi. Faqat holati o'zgaradi.
- Sana to'liq shaklda: `2026-07-29`.
- Sabab bo'lmagan qaror yozilmaydi — "shunday qildik" yetarli emas.
- Yozgandan keyin qisqa tasdiq ber: ID, sarlavha, holat. Butun faylni qayta ko'rsatma.
