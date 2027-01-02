---
name: animated-ui-templates
description: Eleven ready animated UI templates (drinks, drag-drop upload, travel, day-night toggle, zipper onboarding, smart home, AI dashboard, watch rings, banking, budget, OTP). Use as micro-interaction starting points.
---

# Animated UI Templates

Eleven self-contained HTML templates in `templates/`, each built around one satisfying micro-interaction. Open the closest one, keep its interaction, and reskin content, colors, and copy to the project — do not ship a template unchanged.

| File | Concept | Micro-interaction |
| :--- | :--- | :--- |
| `01-minuman-segar.html` | Fresh drinks app | Card/hero animation |
| `02-upload-drag-drop.html` | Upload | Real drag-and-drop zone |
| `03-travel-hari-libur.html` | Offday travel | Scroll/card motion |
| `04-toggle-siang-malam.html` | Day/night toggle | Glass capsule scene toggle |
| `05-onboarding-ritsleting.html` | Zipper onboarding | Openable zipper reveal |
| `06-rumah-pintar.html` | Smart home | Slider warms the card |
| `07-dashboard-ai-pabrik.html` | AI factory dashboard | Fault-risk gauge |
| `08-komplikasi-jam.html` | Watch complications | Nine activity rings |
| `09-bank-multi-mata-uang.html` | Multi-currency banking | Currency switching |
| `10-anggaran-travel.html` | Travel budget | Expense animation |
| `11-verifikasi-otp.html` | OTP verification | Auto-advance code boxes |

## Rules
- One hero micro-interaction per screen; the rest stays quiet.
- Respect `prefers-reduced-motion`: the screen must read fully without animation.
- Replace all placeholder content and numbers with real project data; never invent figures.
- Check mobile layout and contrast after reskinning.
