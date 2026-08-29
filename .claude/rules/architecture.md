# Arxitektura qoidalari

Bu qoidalar kod yozishda majburiy. Chetlashish kerak bo'lsa — sababi `docs/DECISIONS.md` ga yoziladi.

## Umumiy tamoyillar

1. **Bitta fayl — bitta mas'uliyat.** Fayl 300 qatordan oshsa, bo'lish haqida o'ylash kerak.
2. **Bog'liqlik yo'nalishi ichkariga.** UI biznes-mantiqqa bog'lanadi, biznes-mantiq UI'ga bog'lanmaydi.
3. **Tashqi servis to'g'ridan-to'g'ri chaqirilmaydi.** Har bir tashqi API uchun alohida adapter/client qatlami bo'ladi — shunda servis almashsa bitta joy o'zgaradi.
4. **Konfiguratsiya kodda qattiq yozilmaydi.** URL, kalit, limit — hammasi muhit o'zgaruvchisi yoki config faylida.
5. **Xatolik yutilmaydi.** `catch` bloki bo'sh qolmaydi — yo qayta ishlanadi, yo yuqoriga uzatiladi, yo loglanadi.

## Qatlamlar

Kod uchta qatlamga bo'linadi. Har biri faqat o'zidan pastdagiga murojaat qiladi:

```
UI / Interfeys      ← foydalanuvchi ko'radigan qism
    ↓
Biznes-mantiq       ← qoidalar, hisob-kitob, qaror
    ↓
Ma'lumot            ← DB, tashqi API, fayl tizimi
```

## Papka tuzilmasi

Kod `src/` ichida turadi. Loyiha kattalashsa **modul bo'yicha** bo'linadi (`src/user/`, `src/order/`), fayl turi bo'yicha emas (`src/controllers/`, `src/models/`) — chunki modul bo'yicha bo'linish o'zgarish bitta papkada qolishini ta'minlaydi.

## O'zgarishlarni kiritish

- Yangi funksiya qo'shishdan oldin mavjud kodda shunga o'xshashi bor-yo'qligi qidiriladi. Takrorlash yaratilmaydi.
- Katta refaktoring alohida commit bilan, funksional o'zgarish bilan aralashtirilmaydi.
- Ishlab turgan narsani sababsiz qayta yozish yo'q.

## Ishlash tezligi

Optimizatsiya o'lchovdan keyin qilinadi, taxmindan emas. "Sekin bo'lishi mumkin" degan asosda kod murakkablashtirilmaydi.
