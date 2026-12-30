---
name: csr-vs-ssr
description: Choose web rendering strategy (CSR, SSR, SSG, ISR/Hybrid) by SEO, first paint, interactivity, caching, and cost. Use for web architecture audits.
---

# CSR vs SSR (Web Rendering Strategy)

Kitchen analogy: **CSR** ships raw ingredients and the user's browser cooks; **SSR** cooks on the server per request and ships the finished dish; **SSG** pre-cooks dishes before anyone orders.

## 4 Rendering Modes

| Mode | How It Works | Strengths | Trade-offs |
| :--- | :--- | :--- | :--- |
| **CSR** (*Client-Side*) | Server ships empty HTML + JS; browser builds UI | App-like transitions after initial load; cheap static hosting | Slow first paint, blank flash, weak SEO & link previews |
| **SSR** (*Server-Side*) | Server renders full HTML on every request | Fast first paint, strong SEO, rich Open Graph previews | Always-on server cost; higher TTFB if uncached |
| **SSG** (*Static Site*) | Pages pre-built once at deploy time | Fastest delivery, lowest cost, CDN-cached | Rebuild or revalidation needed when content changes |
| **ISR / Hybrid** | Static pages refreshed periodically; interactive zones render client-side | Combines SSG speed/SEO with dynamic updates | Requires framework support & clear cache rules |

Note: Rendering mode is determined by **framework configuration**, not the UI library name alone (React can run CSR via a pure SPA or SSR/SSG/ISR via frameworks like Next.js or Astro).

## When to Pick What

- **SSR / SSG**: Public pages that must rank in search engines and show rich WhatsApp/social link previews (`landing pages`, `portfolios`, `blogs/articles`, `public product catalogs`). Use **SSG** when content rarely changes; use **SSR** when public content varies per request/time.
- **CSR**: Authenticated, heavily interactive apps where SEO does not matter (`dashboards`, `admin panels`, `POS/cashier apps`, `internal tools`). Users wait once up front, then navigate smoothly.
- **Hybrid (most real products)**: Render **public pages with SSR/SSG** and **logged-in workspaces with CSR**. Do not force one mode onto every route.

## Additional Decision Factors

- **Low-end phones & slow networks**: Prefer **SSR/SSG** so the browser does less initial JS work.
- **Private / real-time data**: Use **CSR** or **SSR with strict cache isolation** (never cache user-specific HTML publicly).
- **Server cost**: `SSG` is cheapest, `ISR` is low, `SSR` requires continuous compute.
- **Skeletons do not fix SEO**: Skeleton loading improves perceived speed in CSR, but crawlers and link-preview bots still need server-rendered HTML or metadata.

## Gotchas

- **Using pure CSR SPA for SEO landing pages**: Search crawlers and messaging-app link previews miss titles, images, and body copy.
- **Using SSR for internal login-only dashboards**: Adds server cost and complexity with zero SEO payoff.
- **Double-fetching on SSR pages**: Rendering on the server and re-fetching the exact same data on client mount causes a needless second loading flash.
