---
name: interactive-login-auth-ui
description: 5 interactive login, PIN, and OTP presets with runnable HTML templates and hardened Better Auth wiring. Use when building auth, OTP, or admin PIN screens.
---

# Interactive Login & Auth UI Presets (HTML Templates + Better Auth)

Build tactile, unmistakable authentication screens using five battle-tested interactive presets with ready-to-run HTML blueprints and hardened **Better Auth** security wiring instead of plain generic login boxes.

## When to Use

- Designing or coding **Login**, **Register / Forgot Password**, **6-digit OTP Verification**, or **Owner/Admin PIN** screens.
- Auth views needing strong visual character, satisfying error/success feedback, runnable HTML reference code, and production **Better Auth** security.
- When no style is specified, briefly offer the 5 presets below (or pick the best fit for the product context).

## 5 Login & Auth Design Presets (with Runnable HTML Templates)

| Preset | Style Name | Best For | Runnable HTML Blueprint | Visual Signature & Micro-Interactions |
| :--- | :--- | :--- | :--- | :--- |
| **A** | **Soft Neumorphic OTP** | 2FA / SMS / Email OTP on mobile & fintech apps | `templates/preset-a-soft-neumorphic-otp.html` | Soft UI raised/recessed card (Light & Dark toggle), top shield icon, 6 rounded digit boxes (focus, red shake error, green success sweep), `Resend code in 0:30` timer, tactile T9 keypad |
| **B** | **Liquid-Wave Split Auth** | Company portals, SaaS, consumer apps with Login + Register + Forgot Password | `templates/preset-b-liquid-wave-split-auth.html` | Full *quadratic Bezier* liquid wave panel sweeping across the card on **Login <-> Register** switch, Forgot Password flow, shake error validation, mobile-safe `100dvh` layout |
| **C** | **Brass Key & 3D Cutaway Padlock PIN** | Owner Admin access, financial vaults, high-security internal panels | `templates/preset-c-brass-key-padlock-pin.html` | Tactile brass key + cutaway padlock; each of the 6 PIN digits cuts teeth into the key blade, then tests 6 cylinder pins (jams on error; shackle pops into emerald badge + Web Audio SFX on success) |
| **D** | **KeyLock Dual-Mode (Password + OTP)** | Apps offering both Password and 6-digit OTP in one screen | `templates/preset-d-keylock-dual-mode.html` | **Password** / **6-Digit OTP** tab switch paired with golden key + padlock (input characters cut key teeth; unlock on success, error state on mismatch), Light/Dark toggle |
| **E** | **Orbital Ring Morph OTP** | Ultra-smooth zero-dependency 4-6 digit OTP / Passcode on web | `templates/preset-e-orbital-ring-morph-otp.html` | Pure HTML/CSS/JS (`inputmode="numeric"`, `autocomplete="one-time-code"`): on valid entry/paste, digit boxes lift into a circular `cos`/`sin` orbit, spin around center, glow green (`#30d158`), then collapse into a glowing checkmark tile + `Continue` button |

## Implementation Workflow

1. **Pick preset by context & inspect its HTML template**:
   - OTP verification only -> open `templates/preset-a-soft-neumorphic-otp.html` or `templates/preset-e-orbital-ring-morph-otp.html`.
   - Full Login + Register + Forgot Password portal -> open `templates/preset-b-liquid-wave-split-auth.html`.
   - 6-digit Admin/Owner PIN -> open `templates/preset-c-brass-key-padlock-pin.html`.
   - Both Password + OTP in one view -> open `templates/preset-d-keylock-dual-mode.html`.
2. **Wire production security with Better Auth**:
   - Read [`references/better-auth-security.md`](references/better-auth-security.md) and replace the demo `betterAuthAdapter` hook with real `authClient` calls (`signIn.email`, `signUp.email`, `emailOtp.sendVerificationOtp` + `signIn.emailOtp` for passwordless OTP sign-in, `emailOtp.verifyEmail` for email verification, or `twoFactor.verifyTotp` / `verifyOtp` for 2FA).
   - Enforce `rateLimit` (`5 req/60s` on auth/OTP routes), `trustedOrigins`, `HttpOnly` + `Secure` + `SameSite` cookies, server-side `auth.api.getSession()`, and safe relative redirects.
   - For Admin PIN / `/admin` screens, also apply **Pillar #12** in `vibe-coding-security-guard` (IP allowlist / VPN / Zero-Trust Access).
3. **Implement complete feedback states**:
   - **Focus**: clear accent highlight on active field/box.
   - **Error**: short shake (`300-400ms`), crisp red border/message, reset input or refocus box 1.
   - **Success**: smooth unlock/collapse transition with unambiguous green confirmation before redirect.
4. **Polish real-world input ergonomics**:
   - Set input `min-height: 48px` and `font-size: 16px` (prevents iOS Safari auto-zoom).
   - For OTP/PIN: support auto-advance, backspace back to previous box, and **6-digit paste** (`onpaste` splits digits across all boxes).
   - For mechanical SFX (Preset C): use lightweight Web Audio API unlocked only after user gesture (autoplay policy compliant) plus a mute toggle.
5. **Enforce UX security (`ux-handoff-checklist`)**:
   - Client-side format checks (empty, min length) may reference the specific field.
   - Server-side auth failures must use a combined generic message (*"Email or password does not match"* / *"Invalid or expired code"*) to prevent *account enumeration*.

## Deep Reference & Runnable Templates

- Read [`references/better-auth-security.md`](references/better-auth-security.md) for full **Better Auth** server/client configuration, rate limiting, cookie hardening, and preset-to-API mapping.
- Open any file in `templates/` (`preset-a` through `preset-e`) to copy, preview, or adapt the exact HTML/CSS/JS implementation.

## Gotchas

- **Leaving demo credentials in production**: Every HTML template ships with a stubbed `betterAuthAdapter` for local preview. Always swap it for real server-backed **Better Auth** endpoints before deploying.
- **Card top clipped on mobile (common in Liquid-Wave)**: Never use `align-items: center` on a fixed `height: 100vh` wrapper when cards can exceed phone height. Use `min-height: 100dvh; overflow-y: auto; padding: 24px 16px;` and center with `margin: auto` so the card scrolls fully.
- **Storing session tokens in `localStorage`**: Exposes sessions to XSS. Use Better Auth's `HttpOnly`, `Secure`, `SameSite` cookies.
- **Neumorphism failing WCAG `4.5:1` contrast**: Soft UI easily washes out labels/icons. Keep text, keypad digits, and error messages high-contrast (`>= 4.5:1`).
- **Ambiguous OTP success state**: Beyond digit motion, always turn the shield/border distinctly green so users immediately recognize verification succeeded.
- **Re-displaying the OTP code on the success screen**: Clear or mask verified OTP digits immediately after success instead of echoing the code back.
