---
name: ux-laws-practical
description: Audit screens with 7 measurable UX laws (Closure peek, Figure & Ground, Banner Blindness, Parkinson autofill, Connectedness, Choice Overload, Hick's fold).
---

# UX Laws (Practical)

Seven laws, each as a testable UI rule. Numbers below are demonstration targets, not universal constants — treat them as starting targets, verify on the real screen.

> **Scope note:** Use this skill for a measurable pass/fail audit of these 7 behavioral UX laws per screen. For broader pre-handoff checks (48px form ergonomics, border restraint, 3-pillar error handling, Settings screens, checkout trust, and 20 motion/UX principles), pair with `../ux-handoff-checklist/SKILL.md`.

## 1. Law of Closure — let the next card peek
The eye completes cut-off shapes. A list that fills the screen exactly looks finished, so users stop scrolling.
- **Rule:** In horizontal carousels and card rails, let ~30% of the next card peek past the edge. The cut edge itself says "more here".
- **Check:** Screenshot the rail at rest. If every visible card is whole and flush with the edge, shrink card width or add peek.
- Applies to vertical lists too: avoid a card bottom landing exactly on the viewport fold.

## 2. Figure & Ground — dim the background, not just blur it
The eye splits screen into foreground and background. A modal over a full-contrast page (17.4:1 in the demo) fights for focus.
- **Rule:** Backdrop scrim drops background contrast to roughly 2.5:1 so the dialog is the only high-contrast element.
- **Check:** Dialog text must be the darkest/lightest thing on screen; background text should be unreadable at a glance. A light blur with no darkening usually fails this.

## 3. Banner Blindness — important info must not look like an ad
Users reflexively skip anything shaped like a banner. A bright "PERINGATAN!!! KLIK SEKARANG" banner got zero glances in the demo; the same warning styled as a normal feed item was read twice.
- **Rule:** Critical alerts, warnings, and required actions use the app's normal content styling (same card, same type scale), placed in the content flow — never banner proportions, flashing colors, or ad-like copy.
- **Check:** If the element could be mistaken for a promo at arm's length, restyle it as content.

## 4. Parkinson's Law — shrink the task, autofill what you know
Work expands to fill the time given, so give less work. Typing a full address took 30 keystrokes in the demo; postal code + autofill took 7.
- **Rule:** Every field the system can derive, prefill it (postal code → city/district, account → name/phone, last choice → default). Ask only for what only the user knows.
- **Check:** Count keystrokes/taps to complete the form. Each derivable field left blank is a defect. Prefer pickers, defaults, and one-tap confirm over typing.

## 5. Uniform Connectedness — one line makes one group
Elements joined by a line read as one unit. Four separate dots look like four unrelated things; connect them and it reads as one flow, start to finish.
- **Rule:** Steppers, timelines, and progress flows get a visible connecting line/track between steps, with completed segments filled. Never bare dots for a sequence.
- **Check:** Squint test — the flow should read as a single object with a clear start, current position, and end.

## 6. Choice Overload — few options first
In the classic jam study cited, 24 options converted 3% of stoppers; 6 options converted 30% (10x).
- **Rule:** Show a small curated set first (around 3-6), hide the rest behind "see all"/search/filters. Applies to menus, plans, categories, and action sheets.
- **Check:** Any screen presenting >6 equal-weight choices at once needs a default recommendation, grouping, or progressive disclosure.

## 7. Hick's Law — few shown first, the rest behind "see all"
Decision time grows with the number of choices presented at once. Checkout screens prove it: marketplaces with 12 payment methods show only 3 upfront (e.g. QRIS, e-wallet, PayLater); the rest sit behind "Lihat Semua" (see all). Twelve rows force up-down scanning even though users pick the same few every time.
- **Rule:** When all options are genuinely needed, show the few most-used first and fold the rest behind an explicit "see all". Order by real usage, and remember the user's last choice as the default.
- **Rule:** When options are merely similar (e.g. 7 subscription tiers), do not fold — consolidate with the team toward ~3 meaningfully different tiers.
- **Check:** Count equal-weight options visible before any tap. More than ~5 without grouping, ordering by usage, or a see-all fold is a defect. Distinguish from Choice Overload (#6): overload is about willingness to choose at all; Hick's is about time to decide among presented options.

## Audit pass
For each screen, mark Lulus/Gagal/Tidak berlaku with on-screen evidence:
1. Rail/list peek visible at rest?
2. Modal backdrop dims background to unreadable?
3. Critical info styled as content, not banner?
4. Derivable fields prefilled; keystroke count minimal?
5. Sequence steps connected by a line?
6. First-screen choices ≤6 or progressively disclosed?
7. Many needed options folded behind "see all" with most-used first; similar options consolidated instead of folded?
