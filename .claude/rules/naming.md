# Nomlash konvensiyasi

**Barcha nomlar ingliz tilida.** Izohlar va hujjatlar o'zbek tilida.

## Fayl va papka

| Nima | Uslub | Misol |
|---|---|---|
| Papka | `kebab-case` | `user-profile/`, `api-client/` |
| Oddiy fayl | `kebab-case` | `date-format.ts`, `auth-guard.ts` |
| React komponent fayli | `PascalCase` | `UserCard.tsx`, `LoginForm.tsx` |
| Test fayli | manba nomi + `.test` | `date-format.test.ts` |
| Konfiguratsiya | odatiy nom saqlanadi | `next.config.js`, `docker-compose.yml` |

## Kod

| Nima | Uslub | Misol |
|---|---|---|
| O'zgaruvchi, funksiya | `camelCase` | `getUserById`, `isActive` |
| React komponent | `PascalCase` | `UserCard` |
| Hook | `use` + `PascalCase` | `useAuth`, `useDebounce` |
| Tip, interfeys | `PascalCase` | `User`, `OrderStatus` |
| Konstanta | `UPPER_SNAKE_CASE` | `MAX_RETRY_COUNT` |
| Muhit o'zgaruvchisi | `UPPER_SNAKE_CASE` | `DATABASE_URL` |
| Python | `snake_case` | `get_user_by_id` |

## Ma'lumotlar bazasi

| Nima | Uslub | Misol |
|---|---|---|
| Jadval | `snake_case`, ko'plik | `users`, `order_items` |
| Ustun | `snake_case` | `created_at`, `user_id` |
| Tashqi kalit | `<jadval_birlik>_id` | `user_id`, `order_id` |
| Indeks | `idx_<jadval>_<ustun>` | `idx_users_email` |

## API

- Endpoint yo'li: `kebab-case`, ko'plik ot — `/api/user-profiles`
- Query parametr: `camelCase` — `?sortBy=createdAt`
- JSON maydonlari: `camelCase`

## Umumiy qoidalar

- Qisqartma yozilmaydi: `usr`, `btn`, `cfg` emas — `user`, `button`, `config`.
- Boolean nomi savolga o'xshaydi: `isActive`, `hasAccess`, `canEdit`.
- Funksiya nomi fe'l bilan boshlanadi: `getUser`, `createOrder`, `validateEmail`.
- Nom uzun bo'lsa ham tushunarli bo'lgani ma'qul — qisqa va sirli emas.
