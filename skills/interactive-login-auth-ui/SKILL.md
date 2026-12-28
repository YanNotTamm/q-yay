---
name: interactive-login-auth-ui
description: Design and build memorable, tactile login, PIN, and OTP verification screens using five proven interactive presets (Soft Neumorphic OTP, Liquid-Wave Split Auth, Brass Key 3D Cutaway Padlock PIN, KeyLock Dual-Mode Password+OTP, and Orbital Ring Morph OTP). Use whenever the user asks for a login page, auth screen, OTP verification UI, PIN admin access, or interactive authentication animations.
---

# Interactive Login & Auth UI Presets

Build tactile, unmistakable authentication screens using five battle-tested interactive presets instead of plain generic login boxes.

## When to Use

- Designing or coding **Login**, **Register / Forgot Password**, **6-digit OTP Verification**, or **Owner/Admin PIN** screens.
- Auth views needing strong visual character, satisfying error/success feedback, and solid mobile + desktop ergonomics.
- When no style is specified, briefly offer the presets below (or pick the best fit for the product context).

## 5 Login & Auth Design Presets

| Preset | Style Name | Best For | Visual Signature & Micro-Interactions |
| :--- | :--- | :--- | :--- |
| **A** | **Soft Neumorphic OTP** | 2FA / SMS / WhatsApp OTP on mobile & fintech apps | Soft UI raised/recessed card (Light & Dark toggle), top shield icon, 6 rounded digit boxes (lavender focus, red shake error, green success sweep), `Resend code in 0:xx` timer, tactile T9 keypad with biometric & backspace keys |
| **B** | **Liquid-Wave Split Auth** | Company portals, SaaS, consumer apps with Login + Register + Forgot Password | Full *quadratic Bézier* liquid wave panel sweeping across the card on **Login ↔ Register** switch, subtle parallax brand illustration, shake error validation, connected success transition |
| **C** | **Brass Key & 3D Cutaway Padlock PIN** | Owner Admin access, financial vaults, high-security internal panels | Tactile neumorphic brass key + 3D cutaway padlock; each of the 6 PIN digits cuts teeth into the key blade, then tests 6 cylinder pins in sequence (jams & retreats on error; shackle pops into emerald badge + confetti + soft mechanical SFX on success) |
| **D** | **KeyLock Dual-Mode (Password + OTP)** | Apps offering both Password and 6-digit OTP in one screen | **Password** / **6-Digit OTP** tab switch paired with golden key + padlock (password characters cut key teeth; unlock/shatter on success, jam on error; flying digits on OTP autofill), Light/Dark toggle, optional mechanical SFX |
| **E** | **Orbital Ring Morph OTP** | Ultra-smooth zero-dependency 4-6 digit OTP / Passcode on web | Pure HTML/CSS/JS (`inputmode="numeric"`, `autocomplete="one-time-code"`): on valid entry/paste, digit boxes lift into a circular orbit (`cos`/`sin` + `transform`), spin around center, glow green (`#30d158`), then collapse into a glowing checkmark tile + `Continue` button |

## Implementation Workflow

1. **Pick preset by context**:
   - OTP verification only -> **Preset A (Soft Neumorphic OTP)** or **Preset E (Orbital Ring Morph OTP)**.
   - Full Login + Register + Forgot Password portal -> **Preset B (Liquid-Wave Split Auth)**.
   - 6-digit Admin/Owner PIN -> **Preset C (Brass Key & Padlock PIN)**.
   - Both Password + OTP in one view -> **Preset D (KeyLock Dual-Mode)**.
2. **Implement complete feedback states**:
   - **Focus**: clear accent highlight on active field/box.
   - **Error**: short shake (`300-400ms`), crisp red border/message, reset input or refocus box 1.
   - **Success**: smooth unlock/collapse transition with unambiguous green confirmation before redirect.
3. **Polish real-world input ergonomics**:
   - For OTP/PIN: support auto-advance, backspace back to previous box, and **6-digit paste** (`onpaste` splits digits across all boxes).
   - For mechanical SFX (Presets C & D): use lightweight Web Audio API unlocked only after user gesture (autoplay policy compliant) plus a mute toggle.
4. **Enforce UX security (`ux-handoff-checklist`)**:
   - Client-side format checks (empty, min length) may reference the specific field.
   - Server-side auth failures must use a combined generic message (*"Email or password does not match"* / *"Invalid code"*) to prevent *account enumeration*.

## Gotchas

- **Card top clipped on mobile (common in Liquid-Wave)**: Never use `align-items: center` on a fixed `height: 100vh` wrapper when cards can exceed phone height. Use `min-height: 100dvh; overflow-y: auto; padding: 24px 16px;` and center with `margin: auto` so the card scrolls fully.
- **Sharp corner seam on left edge of mobile wave**: Ensure the *quadratic Bézier* curve spans seamlessly from `x = 0` to right edge with no flat straight stub.
- **Neumorphism failing WCAG `4.5:1` contrast**: Soft UI easily washes out labels/icons. Keep text, keypad digits, and error messages high-contrast (`>= 4.5:1`).
- **Ambiguous OTP success state**: Beyond digit motion, always turn the shield/border distinctly green so users immediately recognize verification succeeded.
