---
name: file-upload-ux
description: Blueprint-first multi-file upload UX with drag-over glow, %/ETA progress, isolated retry/cancel, validation, and thumbnails. Use when building or fixing uploaders.
---

# File Upload UX (Zero-Guessing Multi-File Upload)

Make file uploads unmistakably clear from first drag to final proof. **Mandatory gate**: Present a **module-by-module blueprint first** and wait for user approval before writing code. **Do not modify storage or backend upload logic** without explicit approval.

## When to Use

- Building or fixing single- or multi-file upload UIs (images, PDFs, documents, media).
- Replacing confusing spinner-only uploaders with honest progress, retry, cancel, and receipt proof.
- Auditing mobile + desktop upload ergonomics before shipping.

## 5 Mandatory Upload UX Requirements

| No | Requirement | Mandatory Standard |
| :--- | :--- | :--- |
| 1 | **Welcoming Drop Zone (Pre-Release)** | Before the user drops files, react immediately on `dragenter`/`dragover`: highlight border with a visible glow/accent ring, subtly tint the surface, and swap helper copy to an inviting release prompt (e.g., `"Release to upload files"`). Reset cleanly on `dragleave` (guard child-element flicker using a drag counter) and `drop`. |
| 2 | **Per-File Percent + Remaining Time (ETA)** | Never show a bare spinner. Track bytes via `XMLHttpRequest.upload.onprogress` (note: native `fetch()` does not expose upload byte progress reliably across browsers) and render **percentage (`0-100%`)**, progress bar, and **estimated time remaining** (e.g., `64% - ~4s left`), smoothed so the timer does not jump wildly. |
| 3 | **In-Place Retry (No Full Reset)** | If one file fails or disconnects, render a **Retry** button **inside that same file row**. Retrying must re-upload only that failed file (never wipe or restart sibling files that are uploading or already finished). |
| 4 | **Proof of Completion (Upload Receipt)** | When a file succeeds, replace the progress bar with clear proof: **image thumbnail** (via `URL.createObjectURL` revoked on cleanup, or returned preview URL; crisp file-type icon for non-images), **file name**, **file type** (MIME/extension), and **human-readable size** (e.g., `2.4 MB`). |
| 5 | **Independent Multi-File Queue** | Maintain per-file state (`queued`, `uploading`, `done`, `failed`, `cancelled`). Each file owns its own progress bar and request instance; **one failed file must never block, pause, or abort the others**. |

## Additional Ergonomics & Safety Rules

- **Limits upfront + pre-upload validation**: Print allowed file types and max file size **directly beside the drop zone** (e.g., `"JPG, PNG, or PDF up to 10 MB each"`). Validate **before** starting the network request and reject invalid files with plain human-language errors (e.g., `"budget.zip is not supported. Please choose a JPG, PNG, or PDF file."`).
- **Per-file Cancel**: Provide an accessible **Cancel** button while uploading that calls `xhr.abort()` (or `AbortController.abort()` for chunked adapters) and immediately updates that row to `Cancelled` without affecting other files.
- **Mobile-first ergonomics**: Render a large primary file-picker button (`min-height: 48px`, full width on narrow viewports) and keep each file's progress bar, percentage, cancel, and retry controls fully visible at `375px` and `390px` width without horizontal scrolling.
- **Actionable failure messages**: Every failure message MUST state **what went wrong** and **the next step** (e.g., `"Connection dropped while uploading invoice.pdf. Check your internet and click Retry."`).
- **Backend boundary**: Reuse the existing upload endpoint/SDK unchanged unless the user explicitly approves backend or storage edits.

## Implementation Blueprint (Present Before Coding)

Before editing files, outline these 4 modules for user approval:

1. **Drop Zone & Validation Module**: visible limits, drag-counter state, large mobile picker button, pre-upload type/size validator.
2. **Queue & State Store**: per-file state map (`id`, `file`, `status`, `progress`, `etaSeconds`, `error`, `previewUrl`, `abortRef`).
3. **Upload Transport Adapter**: wraps the **existing** backend endpoint with byte progress, ETA smoothing, per-file cancel, and isolated retry.
4. **File Row & Receipt Renderer**: renders uploading (`%` + ETA + Cancel), failed (cause + next step + Retry), and completed (thumbnail + name + type + size).

## Mandatory 5-State Verification (Mobile & Desktop)

After implementation (with approval), verify visually at **both mobile (`375px`-`390px`) and desktop (`1280px+`)** widths and capture screenshots of all **5 states**:

1. **Empty** (drop zone + visible type/size limits + large mobile picker).
2. **Drag-over active** (border glow + inviting release text).
3. **Progress active** (multiple files showing independent `%` + remaining time + Cancel).
4. **One file failed** (clear cause + next step + in-place Retry while other files keep progressing or stay done).
5. **All complete** (image thumbnails + file names + types + sizes as proof).

## Gotchas

- **Using `fetch()` for upload progress**: Standard `fetch()` provides no cross-browser upload byte progress event. Use `XMLHttpRequest` (`xhr.upload.onprogress`) or a resumable upload SDK (e.g., tus) when `%` and ETA are required.
- **`dragleave` flicker over child elements**: Moving a dragged file over text or icons inside the drop zone fires `dragleave` on the parent and collapses the glow. Track a `dragDepth` counter (`dragenter` increments, `dragleave` decrements, reset to `0` on `drop`).
- **Leaking `createObjectURL` previews**: Always call `URL.revokeObjectURL(previewUrl)` when a file row is removed or the component unmounts.
- **Unstable ETA jumping wildly**: Compute remaining time from a smoothed rolling bytes/sec rate (exponential moving average) and show `"Calculating..."` during the first second.
- **Re-uploading already completed files on Retry**: Key queue items by a stable unique `id` and retry only the single row where `status === 'failed'`.
