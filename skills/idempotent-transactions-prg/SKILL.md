---
name: idempotent-transactions-prg
description: Prevent duplicate orders, double charges, and browser form-resubmission bugs on payment, checkout, transfer, and order-creation flows using three defense layers: Idempotency Keys on the server, HTTP 303 See Other Post-Redirect-Get (PRG), and frontend submit locking. Use whenever building payment endpoints, checkout buttons, wallet transfers, booking submissions, or retryable mutation APIs.
---

# Idempotent Transactions & PRG (Anti-Double-Charge)

Never blame users for clicking "Pay" twice on a slow connection or pressing Back/Refresh after checkout. Guarantee that repeating the same mutation request produces the exact same outcome without double-charging or creating duplicate records.

## When to Use

- Building **payment, wallet transfer, checkout/order creation, booking, or financial/inventory mutation** endpoints.
- Fixing duplicate orders caused by slow networks, HTTP auto-retries, duplicate tabs, or browser `Back`/`Refresh`.

## 3 Mandatory Defense Layers

| Layer | Mechanism | Role | Implementation Standard |
| :--- | :--- | :--- | :--- |
| **1 (UX Guard)** | **Frontend Button Lock** | Helper (*not* primary protection) | Disable the button (`disabled`) + show loading state immediately on first click to block accidental double-clicks |
| **2 (Web Form Guard)** | **PRG (`HTTP 303 See Other`)** | Prevents form resubmit on `Refresh` / `Back` | **Never** render success HTML directly from a `POST` response. Respond to successful `POST` with **`303 See Other`** pointing to `GET /orders/:id` so `Refresh` only repeats `GET` |
| **3 (Server Truth)** | **Idempotency Key** | Primary guard across retries, duplicate tabs, & mobile apps | Client generates a unique UUID (`Idempotency-Key` header/field) **per transaction attempt** and reuses it on retries. Server checks it atomically (DB `UNIQUE` index or Redis lock) before processing; if already seen, return the original outcome without reprocessing |

## Standard Idempotent Server Flow

1. Require `Idempotency-Key` from the client on critical mutation endpoints.
2. Check the idempotency store atomically (`INSERT ... ON CONFLICT DO NOTHING` or Redis `SET NX`):
   - If **`COMPLETED`**: immediately return the stored HTTP status and response payload.
   - If **`IN_PROGRESS`**: return `409 Conflict` / `Retry-After` to prevent concurrent execution (*race conditions*).
   - If new: mark `IN_PROGRESS`, execute business logic inside a DB transaction, persist `COMPLETED` + response, then return (or redirect `303 See Other` for web forms).
3. Validate that a retried request carrying an existing `Idempotency-Key` matches the original payload (reject with `422` if reused for a different amount/recipient).

## Gotchas

- **Relying solely on disabling the frontend button**: Dropped connections, client auto-retries, or two open tabs still send duplicate `POST` requests. True protection must live server-side via **Idempotency Keys**.
- **Generating a fresh UUID inside `onClick`**: Generating a new UUID per click/retry makes the server treat them as distinct transactions. Create `idempotencyKey` once when checkout/form mounts (or when cart changes) and reuse it across retries of that attempt.
- **Using `302` instead of `303 See Other` or rendering HTML from `POST`**: Rendering success directly from `POST` makes browser `Refresh` trigger resubmit prompts and double charges. Always redirect with **`303 See Other`** to a `GET` route.
- **Keeping idempotency keys forever without cleanup**: Define sensible retention (e.g., 24h - 7 days for payments) so the idempotency table does not grow unbounded.
