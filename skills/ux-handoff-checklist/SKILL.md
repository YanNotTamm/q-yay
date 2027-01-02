---
name: ux-handoff-checklist
description: Enforce 4 UX laws, borderless hierarchy, 48px form ergonomics, 3-pillar error handling, WCAG AA contrast, and 5 settings rules. Use before UI handoff or UX audits.
---

# UX Handoff, Usability & Visual Cleanliness Checklist

Keep every interface clear, forgiving, and visually breathable by enforcing foundational UX laws, five core usability rules, and seven border-restraint rules before handoff or shipping code.

## When to Use

- Before UI handoff or shipping frontend components (forms, settings, tables, lists, modals, checkout, product cards).
- UX/UI audits ("UI looks clean but users get confused", "settings screen has too many borders", "review this form UX").
- Mandatory quality gate alongside `mobile-app-feel-ui`, `premium-web-effects`, and `responsive-layout-foundations`.
- **Scope note:** Covers full pre-handoff usability (forms, borders, errors, Settings, checkout trust, 20 motion/UX principles). For a measurable pass/fail audit of 7 behavioral laws (Closure peek, Figure & Ground, Banner Blindness, Parkinson, Connectedness, Choice Overload, Hick's fold), use `../ux-laws-practical/SKILL.md`.

## 4 Foundational UX Laws (UX Law 101)

| UX Law | Core Principle | Practical UI Application |
| :--- | :--- | :--- |
| **Jakob's Law** | Users spend most of their time on other apps and expect familiar patterns | Keep standard conventions (cart top-right, logo top-left, familiar navigation) instead of relocating controls for novelty |
| **Fitts's Law** (*Paul Fitts, 1954*) | Larger, closer targets are faster to hit (*73% of phone use is thumb-driven* - Hoober, 2013) | Place large primary actions (e.g., **Pay / Checkout**) in the **bottom thumb zone** (top = hard, middle = okay, bottom = natural) |
| **Law of Proximity** | Visually close elements are perceived as one group | Keep label-to-input gaps much tighter than field-to-field gaps (e.g., `8-12px` label gap vs `24px` between fields) without adding extra boxes |
| **Miller's Law** (*George A. Miller, 1956*) | Working memory holds **`7 +/- 2` items** (5-9 slots; **5 core slots** is safest) | Apply **Chunking**: format long digits (phone `0812-8675-3094`, card `4-4-4-4`, OTP `3-3`), cap core nav/tabs at 5-7 items, group forms into 3-5 fields |

## 5 Mandatory UX Rules (Do & Don't)

| No | UX Rule | Do | Don't | Code / UI Verification |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Specific, Actionable Errors** | Highlight the offending field (`aria-invalid="true"` + red border) and state the fix (e.g., *"Minimum 8 characters - 2 more needed"*) | Show generic banners like *"An error occurred. Try again."* for input validation | Every input links an inline error slot via `aria-describedby` |
| 2 | **Single Primary CTA** | Max 1 high-contrast solid primary button per screen, card, or modal; style secondary actions as outline/ghost/text links | Place two equal solid buttons side by side (e.g., solid *+ Cart* and solid *Buy now*) | Check every card/modal/footer: exactly 1 primary button |
| 3 | **Chunk Fields by Topic** | Split long forms into labeled logical groups (*Contact Info*, *Address*, *Payment*) or multi-step flows | Stack 8-15 flat fields without section breaks | Max 3-5 fields per group or `<fieldset>` with clear group spacing |
| 4 | **Clear Exits (No Trapping)** | Provide obvious exits (`X`, *Cancel*, *Skip*, *Not now*), backdrop click close, and `Escape` key support | Hide close buttons, force signup without dismissal, or use *confirmshaming* copy | Every modal, popup, bottom sheet, and optional flow exposes a visible exit |
| 5 | **Sufficient Contrast (WCAG AA)** | Normal text contrast `>= 4.5:1`; large text (`18pt+` / `14pt+ bold`) and active UI icons `>= 3:1` | Light-gray text on white or thin text over photos without a dark scrim | Verify foreground/background ratios (including labels, errors, key placeholders) `>= 4.5:1` |

## 7 Content-Separation Rules (Fewer Borders, Airier Panels)

Core principle: *"Lines are the laziest separator. Fewer lines, calmer panels."* Escalate separators in this order before adding borders:

| No | Rule | Practical Implementation | UX Rationale & Examples |
| :--- | :--- | :--- | :--- |
| 1 | **Spacing** | Separate groups using whitespace (larger `gap`/`margin` between groups than within) | Hierarchy reads naturally with zero visual noise |
| 2 | **Subtle Surface Shift** | Replace bordered boxes with soft background shifts (e.g., `#F7F7F5` on white, subtle elevation in dark mode) | Defines clear groups without enclosing strokes |
| 3 | **One Line per Level** | Max 1 divider per hierarchy level; never stack outer card borders with inner row borders | Double lines feel like stiff spreadsheets (*Lists, Menus, Settings*) |
| 4 | **Hairline Opacity (6-8%)** | Keep necessary dividers whisper-thin at `6-8%` opacity (`rgba(0,0,0,0.07)` light / `rgba(255,255,255,0.08)` dark) | Separates rows without competing with text (*Row dividers*) |
| 5 | **Inset Dividers** | Start dividers flush with text start, not the left edge (offset by icon/avatar width + gap, e.g., `56px-96px`) | Icons/avatars align as one clean column (*Contacts, Chat, Settings*) |
| 6 | **Horizontal Table Lines Only** | Keep subtle horizontal row lines only; remove all vertical column borders (`0` vertical lines) | Eyes scan rows, not rigid grid boxes (*Transactions, Invoices*) |
| 7 | **State-Only Borders** | Reserve crisp borders for interactive states: `:focus-visible`, `selected`, or `error` | Borders signal active interaction rather than permanent decoration |

## Form Sign-Up & Input Ergonomics (High-Conversion Defaults)

Apply these two rules to every sign-up, checkout, and profile form (in addition to persistent labels and inline errors above):

1. **Input minimum height `48px` (`font-size: 16px` on mobile)**: Set `min-height: 48px` on all text inputs, selects, and submit buttons for comfortable thumb taps, and keep `font-size >= 16px` on mobile inputs so iOS Safari does not auto-zoom on focus.
2. **Mark only `(Optional)` fields**: When most fields in a form are required (e.g., sign-up or checkout), omit red `*` asterisks on every required label and explicitly mark only the minority optional fields with `(Optional)` (e.g., `Company name (Optional)`).

## 3-Pillar Error Handler & Validation Timing (Anti "Error 5002")

Codes like `"Error 5002"` belong in developer logs, not user messages. Every UI error must satisfy:

1. **Human language**: Explain clearly what happened in everyday words (keep technical error codes in logs or collapsible support details).
2. **Actionable recovery**: Never stop at `"Failed"` + `"OK"`. State context and provide a direct recovery CTA (e.g., `"Your balance is $12 short for this order"` with **`Top up`** and **`Change method`** buttons).
3. **Right place & time (*Reward Early, Punish Late* - Nielsen Norman Group)**:
   - **Place**: Show inline errors right next to the failing field, not only in a top-of-form banner.
   - **Timing**: Do not fire errors on the first keystroke. Validate on `onBlur` or `onSubmit`, then clear the error **in real time** as soon as the user fixes the input.

## 3-Step Polish for AI-Generated UI (Hierarchy, Spacing & User-Language Copy)

One-shot AI UIs often look "okay at a glance" but remain unshippable. Run these three passes before handoff:

1. **Information Hierarchy (Promote What Decides)**: Move the key decision fact to the top. Example listing: surface **Price (`$350/mo`) & Distance** above amenity tags (`WiFi`, `AC`, `Private bath`).
2. **Consistent Spacing & Margins**: Lock edge margins (e.g., `24px`) and an `8pt` rhythm across the whole screen (see `ui-color-and-spacing`).
3. **User-Language UX Copy (Drop System Jargon)**:
   - Generic `"Property Listing Detail"` -> specific **`"Melati Residence, Dago"`**.
   - Raw metric `"Distance 2.3 km"` -> relatable **`"8-min walk to campus"`**.
   - Stiff CTA `"Submit Inquiry"` -> concrete action **`"Message host"`**.
   - Surface real trust signals on product visuals where relevant (e.g., **`"Verified video"`** badge).

## 5 Rules for Clean Settings & Preference Screens (iOS / Android / Web)

1. **Group rows into short labeled sections**: Separate *Account*, *Preferences*, *Storage*, and *Support* for fast scanning.
2. **One uniform icon style (`24px`, single muted gray)**: Do not give every row icon a different bright color.
3. **Label left, current value right**: e.g., `Language` (left) -> `English` (right), `Storage` -> `3.4 GB used`.
4. **Right control per row**: Use a **Switch** strictly for *On/Off* toggles, and show a **Chevron (`>`)** only when the row opens a child page.
5. **Isolate the Danger Zone at the bottom**: Place destructive actions like **`Delete account`** alone in red at the very bottom (never next to `Profile` or above `Password`).

## 5 Pre-Release Details AI-Built Screens Miss
A pretty screen is not a used screen. Before release, check:
1. **Validate after the field is finished**, not while the user is still typing.
2. **Numeric keyboard + autofill for OTP codes.**
3. **Reserve image space upfront** so the layout does not jump when images load.
4. **Tap targets at least 44 pt (iOS) / 48 dp (Android)**, even when the icon is small.
5. **Lock the pay button after the first tap**, and make the backend reject duplicate transactions (idempotency) — a double-tap must never mean double-charged.

## 20 Principles for UI That Feels Alive
**Motion (12 animation principles, applied to UI):**
1. Squash & Stretch — bounce so elements feel mass. 2. Anticipation — wind up before moving. 3. Staging — direct the eye to one focus. 4. Pose to Pose — define start, middle, end. 5. Follow Through — contents settle after the container stops. 6. Slow In, Slow Out — ease both ends. 7. Arcs — curved paths feel natural. 8. Secondary Action — small effects reinforcing the main action. 9. Timing — about 150–300 ms. 10. Exaggeration — make feedback unmistakable. 11. Solid Drawing — consistent volume and shadow. 12. Appeal — pleasing to look at.
**UX (8 laws):**
13. Fitts's Law — big and near is fast to hit. 14. Hit Area — touch targets at least 44–48 px. 15. Hick's Law — fewer options, faster choice. 16. Miller's Law — chunk information into groups. 17. Doherty Threshold — respond under 0.4 seconds. 18. Postel's Law — flexible input, tidy output. 19. Jakob's Law — use familiar patterns. 20. Frequency of Use — frequent actions up front.

## Quick 6-Step UX & Visual Audit Flow

1. **Scan friction points**: Inspect all forms, error states, modals, and action cards.
2. **Audit button hierarchy**: Pick one highest-value action per context; demote all others to secondary/tertiary.
3. **Fix form structure**: Group inputs by topic, use persistent labels above fields (not placeholder-only), and hint expected formats upfront.
4. **Trim excess borders**: Replace bordered boxes with spacing/subtle surfaces, max 1 thin divider (6-8% opacity) per level, inset icon lists, and strip vertical table lines.
5. **Check user control & accessibility**: Verify clear exits and WCAG contrast on text and controls.
6. **Report concrete findings**: Cite the exact violated rule number, element, and fix.

## High-Trust Interaction & Research Rules (Checkout, Journeys & Testing)

1. **Hick's Law (Curate Choices)**: More simultaneous options slow decisions. Surface the **top 3 common options** first (e.g., payment methods, pricing plans), mark one *Recommended* / *Popular*, and tuck remaining options under **View all**.
2. **Anti-Dark-Pattern Checkout**: Optional add-ons (insurance, protection, extra donations, subscriptions) must **never be pre-checked**. Show honest total pricing upfront before payment, and make declining just as easy as accepting.
3. **Swipe-to-Confirm (Irreversible Actions Only)**: Reserve slide/swipe-to-confirm strictly for irreversible, high-stakes actions (pay, transfer, permanent delete) to prevent accidental taps. Do **not** overuse it (causes muscle-memory blindness), and **always provide a WCAG-accessible alternative** (tap-and-hold or explicit confirm button) for users who cannot drag.
4. **User Flow vs User Journey (Design the Wait)**: A smooth 3-click submit (*flow*) fails if users sit in the dark for days (*journey*). After submission (refunds, approvals, shipping), display specific honest status, clear ETA, proactive status-change notifications, and a support shortcut carrying context.
5. **5-User Usability Testing (Iterate Fast)**: Test with **5 representative users per distinct role** -> fix blockers -> test **5 fresh users**. Track where people get stuck, not generic *"do you like it?"* opinions.

## Gotchas

- **Security exception for login errors**: On server-side login failures, **NEVER** distinguish *"Email not found"* vs *"Wrong password"* (enables account enumeration & brute-force). Return a combined message like *"Email or password does not match"*, while client-side format validation (empty field, invalid email syntax) stays field-specific.
- **Hairline dividers (6-8%) vs interactive control borders (WCAG 1.4.11)**: Decorative row dividers belong at `6-8%` opacity, but active input borders, checkboxes, switches, and focus rings must meet `>= 3:1` non-text contrast.
- **Relying on red alone for errors**: Color-blind users can miss red indicators. Pair color with an icon and clear text.
- **Placeholder-only labels**: Placeholders vanish once typing begins. Always keep persistent `<label>` elements.
- **Contrast regressions in Dark Mode or over images**: Grays/translucent buttons safe in Light Mode often drop below `4.5:1` in Dark Mode. Verify both themes.
- **Hardcoded mobile `inset` widths**: Match inset offset to actual avatar/icon width + gap per breakpoint so dividers stay aligned with text without overflow.
- **Premature keystroke validation**: Flashing `"Invalid email"` on character 1 frustrates users. Wait for `onBlur`/`onSubmit` to show errors, then clear immediately once valid.
