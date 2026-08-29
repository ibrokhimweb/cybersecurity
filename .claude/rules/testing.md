# Test qoidalari

## Qachon test yoziladi

**Majburiy:**
- Biznes-mantiq: hisob-kitob, qoida, shart tekshiruvi
- Ma'lumotni o'zgartiradigan funksiyalar
- Tuzatilgan har bir xato — avval xatoni ko'rsatuvchi test yoziladi, keyin tuzatiladi
- Public API (kutubxonada — hamma eksport qilingan funksiya)

**Shart emas:**
- Oddiy getter/setter
- Faqat tashqi kutubxonani chaqiruvchi o'ram
- Statik UI markup

## Nima hisoblanadi

- Test **haqiqiy xatoni ushlashi** kerak. Faqat qoplamni oshirish uchun yozilgan test — foydasiz.
- Har test bitta narsani tekshiradi. Nomi nimani tekshirayotganini aytadi: `hisobdan ortiq pul yechilmasligi kerak`.
- Testlar bir-biriga bog'liq bo'lmaydi — istalgan tartibda ishlashi kerak.
- Tashqi servis (API, to'lov, pochta) haqiqiy chaqirilmaydi — mock qilinadi.

## Ishga tushirish

Test yiqilsa — **yiqildi deb aytiladi**. Chiqishi ko'rsatiladi. Test o'chirib qo'yilmaydi, `skip` qilinmaydi, natija bo'yash uchun o'zgartirilmaydi.

Testni "o'tkazish uchun" mantiqni o'zgartirish taqiqlanadi. Agar test noto'g'ri bo'lsa — sababi aytiladi va test tuzatiladi, lekin bu ochiq aytiladi.

## Qoplam

Raqamli maqsad qo'yilmaydi. Muhimi — yuqoridagi "majburiy" ro'yxati qoplangan bo'lsin.
