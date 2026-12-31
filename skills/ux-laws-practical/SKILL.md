---
name: ux-laws-practical
description: Apply six practical UX laws (Closure, Figure & Ground, Banner Blindness, Parkinson's Law, Uniform Connectedness, Choice Overload) as concrete UI checks with measurable targets. Use when designing or auditing lists, modals, alerts, forms, steppers, and option screens.
---

# UX Laws (Practical)

Six laws, each as a testable UI rule. Numbers below are demonstration targets, not universal constants — treat them as starting targets, verify on the real screen.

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

## Audit pass
For each screen, mark Lulus/Gagal/Tidak berlaku with on-screen evidence:
1. Rail/list peek visible at rest?
2. Modal backdrop dims background to unreadable?
3. Critical info styled as content, not banner?
4. Derivable fields prefilled; keystroke count minimal?
5. Sequence steps connected by a line?
6. First-screen choices ≤6 or progressively disclosed?
