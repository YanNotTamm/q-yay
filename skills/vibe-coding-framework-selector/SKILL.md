---
name: vibe-coding-framework-selector
description: Platform-based stack guide (Astro, Next.js, TanStack, Vite+React SPA, Laravel+Filament, Expo, Flutter, Tauri) with Vite+React folder layout. Use when starting a project or choosing a stack.
---

# Vibe Coding Framework Selector (Right Stack First)

Pick the framework with the strongest AI coding-agent ergonomics, ecosystem conventions, and fastest path to a working v1 based on the target platform.

## Framework Selection Matrix

| App Target | Primary Recommendation | Vibe Coding Strengths | Practical Notes |
| :--- | :--- | :--- | :--- |
| **Content-First Marketing Sites, Docs, Company Profiles** | **Astro** (or static HTML + Tailwind) | Zero-JS by default, instant Core Web Vitals, simple Markdown/component islands without SPA/SSR bloat | Ideal when pages are mostly static content with minimal auth or client state |
| **Full-Stack Web, SaaS, SEO Landing + API** | **Next.js** (React + Tailwind) | Largest AI training corpus, unified App Router + SSR + API Routes, mature deploy ecosystem (Vercel/Node) | Do not over-engineer Server Actions when a simple REST/Route Handler suffices |
| **Interactive Web App / Type-Safe SPA Dashboard** | **TanStack** (*TanStack Start / Router / Query*) | Explicit, lightweight end-to-end type-safe routing and data fetching without hidden magic | Ideal for state-rich apps needing tight client or full-stack control |
| **Lightweight Client-Side SPA / Fast React Prototype** | **Vite + React** | Instant dev server & HMR, minimal config, clean beginner-friendly structure | Pair with the starter folder layout below; add a backend/API separately when needed |
| **Business Apps, CRUD, Admin Panels, Fast Monolith** | **Laravel** (+ **Filament**) | *Batteries-included* (Auth, Eloquent ORM, Migrations, Queues, Mail) + **Filament** generates polished admin panels in minutes | Ideal for internal ops, POS/backoffice, and business MVPs needing rapid stability |
| **Mobile Apps (iOS & Android) in JS/TS** | **Expo** (React Native) | Shares TypeScript with web, fast hot reload, managed native module ecosystem | If **Expo Go** fails QR scan or needs custom native SDKs, switch to a *Development Build* (`npx expo prebuild` / EAS) |
| **Mobile / Multi-Platform with Custom UI** | **Flutter** (Dart) | Consistent 60/120fps rendering across iOS, Android, and web with rich built-in widgets | Best when native-feel mobile UX and heavy custom animations are the top priority |
| **Lightweight Desktop (Windows / macOS / Linux)** | **Tauri** (Rust backend + Web UI) | Much smaller installers and lower RAM usage than Electron while reusing React/HTML/Tailwind | Choose when local OS/file access and native performance matter with a web UI |

## Recommended Folder Structure: Vite + React

Use this clean, predictable layout when scaffolding a **Vite + React** project (create optional folders only when the app actually needs them):

```text
my-react-app/
├── index.html          # Main HTML entry loaded by Vite
├── public/             # Static files served directly at root (e.g., favicon.svg, robots.txt)
│   └── favicon.svg
├── src/                # Main React source code
│   ├── assets/         # Imported static assets (images, fonts, media)
│   ├── components/     # Reusable UI components (optional)
│   ├── hooks/          # Reusable custom React hooks (optional)
│   ├── context/        # React Context for global state: theme, auth (optional)
│   ├── services/       # API clients & external service integrations (optional)
│   ├── utils/          # Pure helper & utility functions (optional)
│   ├── App.jsx         # Root component (routes & global providers)
│   ├── main.jsx        # Entry point rendering App into the DOM
│   ├── index.css       # Global CSS (Tailwind CSS or global custom styles)
│   └── App.css         # Component-specific CSS (optional)
├── package.json        # Dependencies and npm scripts
├── vite.config.js      # Vite build & dev-server configuration
└── README.md           # Project documentation
```

### File & Folder Responsibilities

| Path | Required? | Responsibility |
| :--- | :--- | :--- |
| `index.html` | Required | Main HTML shell that Vite uses to mount the React app |
| `public/` | Required | Static files copied as-is and served directly from `/` (favicon, images, `robots.txt`) |
| `src/assets/` | Recommended | Images, fonts, and media imported inside JS/CSS so Vite bundles and hashes them |
| `src/components/` | Optional | Reusable UI building blocks shared across screens |
| `src/hooks/` | Optional | Reusable custom React hooks for shared stateful logic |
| `src/context/` | Optional | React Context providers for global state (theme, authentication, etc.) |
| `src/services/` | Optional | API call functions and external service integrations (never put secret keys here) |
| `src/utils/` | Optional | Pure helper/formatter functions with no React UI dependency |
| `src/App.jsx` | Required | Root React component holding routes and global providers |
| `src/main.jsx` | Required | JavaScript entry point mounting `<App />` into the DOM |
| `src/index.css` | Required | Global stylesheet (Tailwind CSS directives or global design tokens) |
| `src/App.css` | Optional | Styles scoped to `App.jsx` / root layout |
| `package.json` | Required | Project metadata, dependencies, and scripts (`dev`, `build`, `preview`) |
| `vite.config.js` | Required | Vite configuration (plugins, path aliases, dev proxy) |
| `README.md` | Required | Project setup instructions and overview |

## Quick Selection Flow (Before Project Init)

1. **Lock the primary platform first**: Content/marketing/docs -> **Astro** (or static HTML); full-stack SaaS/API -> **Next.js**; type-safe SPA dashboard -> **TanStack**; lightweight client-side SPA -> **Vite + React**; backoffice/CRUD/business speed -> **Laravel + Filament**; JS/TS mobile -> **Expo**; heavy custom mobile UI -> **Flutter**; lightweight desktop -> **Tauri**.
2. **Choose stable ecosystems over beta experiments**: Do not pick unstable (`< 1.0`) frameworks or ports for a first production build solely for hype.
3. **Lock stack before coding**: Once agreed, pair with `lean-engineering-workflow` (Pillars 1-2) and `vibe-coding-security-guard` from repo initialization.

## Gotchas

- **Mixing `public/` and `src/assets/`**: Files in `public/` are served verbatim at `/file.ext` without bundling; files in `src/assets/` must be imported in JS/CSS so Vite hashes and optimizes them.
- **Putting secret API keys in `src/services/` or `VITE_*` env vars**: Everything inside a Vite + React frontend bundle is publicly readable in the browser. Keep private keys strictly on a backend server.
- **Picking niche frameworks with scarce docs**: AI agents produce far more accurate code in well-known, convention-driven stacks (Astro, Next.js, Laravel, Expo, Flutter, TanStack, Vite + React) than obscure experimental tools.
- **Getting stuck in Expo Go with native modules**: Expo Go limits bundled native modules and can hit LAN/QR issues. Plan a *Development Build* early for camera/Bluetooth/custom SDKs.
- **Hand-building CRUD admin panels in React under tight deadlines**: For internal business/ops tools, **Laravel + Filament** cuts weeks of form and table boilerplate.
