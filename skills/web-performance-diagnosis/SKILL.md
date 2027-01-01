---
name: web-performance-diagnosis
description: Diagnose a slow website by measuring where time goes (DNS, connection, TLS, time-to-first-byte, transfer, browser rendering) before choosing a fix. Use when a site feels slow, TTFB is suspected, or performance work needs evidence instead of guessing.
---

# Web Performance Diagnosis

Principle: **measure first, then choose what to fix.** "The website feels slow" is not a diagnosis; the slow phase decides the remedy.

## Measure the phases
Break one request into phases: **DNS lookup -> connection -> TLS handshake -> server wait (time to first byte, TTFB) -> transfer -> browser parse/render**.

Tools:
- Vercel projects: `vercel httpstat /` from the linked project shows connection and response timing, including when the first byte arrives.
- Any host: `curl -o /dev/null -s -w` with `time_namelookup`, `time_connect`, `time_appconnect`, `time_starttransfer`, `time_total`; or the browser DevTools Network waterfall.

## Measurement discipline
- Measure **several times on the same network**; one run is noise.
- Measure the **homepage and one frequently complained-about page**; compare DNS, connection, and TTFB between them.
- Record conditions (network, device, cache state, cold vs warm) with the numbers; unlabeled numbers cannot be compared later.
- Illustrative charts are not measurements; never present invented timings as results.

## Read the result
| Finding | Likely layer | Next step |
| :--- | :--- | :--- |
| DNS lookup slow | DNS provider / resolver | Check DNS hosting, TTL, resolver path |
| Connection/TLS slow | Network distance, no keep-alive, TLS config | CDN/edge, HTTP/2-3, session resumption |
| First byte late after connection is ready | Server work: DB queries, cold start, uncached rendering | Server logs, query timings, caching (see `redis-cache-aside-architecture`), render mode (see `csr-vs-ssr`) |
| Response fast but screen still slow | Browser: JS bundle, hydration, layout thrash, big images | Browser performance panel, bundle analysis, image sizing |
| Transfer dominates | Payload size, no compression | gzip/brotli, asset diet, pagination |

## Interaction latency (INP) and big DOMs
Slow clicks after the page loads are a different phase: measure INP (Interaction to Next Paint), not just load timings.
- **Myth:** wrapping a state update in React `startTransition` does not automatically fix INP. It only lets React interrupt its own **render** phase (virtual DOM calculation) when a more urgent interaction arrives.
- **What cannot be paused:** DOM commit, browser layout, and paint run synchronously on the main thread. With a huge DOM (e.g. 2,500 nodes rendered at once), the main thread stays blocked drawing elements and clicks feel stuck (INP in the hundreds of ms) no matter the transition wrapper.
- **Fix:** render fewer elements at once — `slice` to a page size (e.g. 50), pagination, or list virtualization. Small DOM = fast paint; in the demo this dropped INP from ~420 ms to ~28 ms. (Pairs with `ui-pagination-patterns`.)
- **Flow:** measure INP on the complained-about interaction -> count rendered DOM nodes -> shrink the rendered set first -> only then tune transitions/memoization -> re-measure.

## Rules
- Fix the **largest phase first**; optimizing a 30 ms phase while TTFB is 2 s is decoration.
- Re-measure after each fix under the same conditions; keep before/after numbers in the report.
- Perceived speed is a separate layer: skeletons and optimistic UI (`perceived-performance-ux`) help waiting feel shorter, but never substitute for fixing a slow phase.
- Report format: page, conditions, phase table (median of runs), the dominant phase, the chosen fix, and the re-measured result.
