---
name: vibe-coding-framework-selector
description: Platform-based stack guide (Astro, Next.js, TanStack, Laravel+Filament, Expo, Flutter, Tauri). Use when starting a new project or choosing a framework.
---

# Vibe Coding Framework Selector (Right Stack First)

Pick the framework with the strongest AI coding-agent ergonomics, ecosystem conventions, and fastest path to a working v1 based on the target platform.

## Framework Selection Matrix

| App Target | Primary Recommendation | Vibe Coding Strengths | Practical Notes |
| :--- | :--- | :--- | :--- |
| **Content-First Marketing Sites, Docs, Company Profiles** | **Astro** (or static HTML + Tailwind) | Zero-JS by default, instant Core Web Vitals, simple Markdown/component islands without SPA/SSR bloat | Ideal when pages are mostly static content with minimal auth or client state |
| **Full-Stack Web, SaaS, SEO Landing + API** | **Next.js** (React + Tailwind) | Largest AI training corpus, unified App Router + SSR + API Routes, mature deploy ecosystem (Vercel/Node) | Do not over-engineer Server Actions when a simple REST/Route Handler suffices |
| **Interactive Web App / Type-Safe SPA Dashboard** | **TanStack** (*TanStack Start / Router / Query*) | Explicit, lightweight end-to-end type-safe routing and data fetching without hidden magic | Ideal for state-rich apps needing tight client or full-stack control |
| **Business Apps, CRUD, Admin Panels, Fast Monolith** | **Laravel** (+ **Filament**) | *Batteries-included* (Auth, Eloquent ORM, Migrations, Queues, Mail) + **Filament** generates polished admin panels in minutes | Ideal for internal ops, POS/backoffice, and business MVPs needing rapid stability |
| **Mobile Apps (iOS & Android) in JS/TS** | **Expo** (React Native) | Shares TypeScript with web, fast hot reload, managed native module ecosystem | If **Expo Go** fails QR scan or needs custom native SDKs, switch to a *Development Build* (`npx expo prebuild` / EAS) |
| **Mobile / Multi-Platform with Custom UI** | **Flutter** (Dart) | Consistent 60/120fps rendering across iOS, Android, and web with rich built-in widgets | Best when native-feel mobile UX and heavy custom animations are the top priority |
| **Lightweight Desktop (Windows / macOS / Linux)** | **Tauri** (Rust backend + Web UI) | Much smaller installers and lower RAM usage than Electron while reusing React/HTML/Tailwind | Choose when local OS/file access and native performance matter with a web UI |

## Quick Selection Flow (Before Project Init)

1. **Lock the primary platform first**: Content/marketing/docs -> **Astro** (or static HTML); full-stack SaaS/API -> **Next.js**; type-safe SPA dashboard -> **TanStack**; backoffice/CRUD/business speed -> **Laravel + Filament**; JS/TS mobile -> **Expo**; heavy custom mobile UI -> **Flutter**; lightweight desktop -> **Tauri**.
2. **Choose stable ecosystems over beta experiments**: Do not pick unstable (`< 1.0`) frameworks or ports for a first production build solely for hype.
3. **Lock stack before coding**: Once agreed, pair with `lean-engineering-workflow` (Pillars 1-2) and `vibe-coding-security-guard` from repo initialization.

## Gotchas

- **Picking niche frameworks with scarce docs**: AI agents produce far more accurate code in well-known, convention-driven stacks (Next.js, Laravel, Expo, Flutter, TanStack) than obscure experimental tools.
- **Getting stuck in Expo Go with native modules**: Expo Go limits bundled native modules and can hit LAN/QR issues. Plan a *Development Build* early for camera/Bluetooth/custom SDKs.
- **Hand-building CRUD admin panels in React under tight deadlines**: For internal business/ops tools, **Laravel + Filament** cuts weeks of form and table boilerplate.
