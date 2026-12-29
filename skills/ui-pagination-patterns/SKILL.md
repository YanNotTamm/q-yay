---
name: ui-pagination-patterns
description: 8 UI pagination styles plus backend cursor/keyset and sargable SQL optimization. Use when building table paging, carousels, wizards, or large-dataset list queries.
---

# UI Pagination Patterns

Match pagination controls to how much page context and jumping flexibility users actually need instead of defaulting to one generic numbered bar everywhere.

## When to Use

- Data tables, product catalogs, search results, blogs, galleries/carousels, or multi-step flows (*wizard/checkout*).
- Choosing a pagination style suited to total page count and device size (desktop vs mobile).
- Skip manual pagination for open-ended discovery feeds where *infinite scroll* or a *"Load more"* button fits better.

## 8 Pagination Style Selection Matrix

| No | Style | Visual Pattern | Best For | Ideal Page Count |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Classic** | `< 1 [2] 3 4 5 >` | Blogs, search results, medium catalogs | 2-7 pages |
| 2 | **Pills (Ellipsis)** | `< 1 ... 3 [4] 5 ... 9 >` | Large data tables, e-commerce, archives needing quick jumps to start/end | 8-100+ pages |
| 3 | **Dots** | `<< [==] o o o >>` | Image carousels, promo banners, onboarding slides (page numbers irrelevant) | 2-7 slides |
| 4 | **Bordered** | `<- [1] [2] [3] [4] [5] ->` | Admin dashboards & structured tables using crisp borders | 2-10 pages |
| 5 | **Track** | `< 1 2_ 3 4 5 >` (active underline) | Editorial layouts, docs, minimal clean catalogs | 2-7 pages |
| 6 | **Segmented** | `< |1|2|3|4|5| >` (joined) | Compact table toolbars, filter panels, utility apps | 2-6 pages |
| 7 | **Progress** | `< [====----] 2 / 5 >` | Quizzes, multi-part articles, onboarding, narrow mobile views | 2-20 sections |
| 8 | **Steps** | `1 - [2] - 3 - 4 - 5` | Sequential flows: checkout, registration, setup wizards | 3-6 steps |

## Implementation Workflow

1. **Identify navigation mode**:
   - **Free jumping to any page** -> `Classic`, `Pills`, `Bordered`, `Track`, or `Segmented`.
   - **Progress / strict sequence** -> `Steps` (wizards) or `Progress` (reading/mobile).
   - **Lightweight visual indicator without numbers** -> `Dots` (max 7 items).
2. **Truncate large datasets with ellipses**: If total pages `> 7`, cap visible numeric slots at 5-7 (`First ... Prev Current Next ... Last`). For 100+ page tables, add a *"Jump to page"* input or *rows per page* selector.
3. **Ensure semantic HTML & accessibility**:
   - Wrap in `<nav aria-label="Pagination">`.
   - Mark the active page with `aria-current="page"`.
   - Disable `Previous` on page 1 and `Next` on the last page (`disabled` + `aria-disabled="true"`).
   - Keep click/touch targets `>= 40x40px` (`>= 44x44px` on mobile).
4. **Adapt cleanly for phones**: Collapse desktop `Classic`, `Bordered`, or `Pills` below `480px` into `Progress` (`< 2 / 5 >`) or just `Prev`, current page, and `Next`.

## Backend Pagination Performance (Large Datasets)

Apps that feel fast with 10 demo rows crawl at thousands/millions because **`OFFSET` pagination** (`OFFSET 50000 LIMIT 20`) forces the DB to scan and discard tens of thousands of rows:

1. **Time-series data (invoices, transactions, logs)**: Pair or replace pagination with a **time-range filter** (*Last 7 days*, *Last month*, *Custom range*) so queries touch only the requested slice.
2. **Large general lists (products, users, feeds)**: Use **Cursor-Based / Keyset Pagination** (`WHERE id > last_seen_id ORDER BY id ASC LIMIT 20`) — or a composite tie-breaker cursor (`WHERE (created_at, id) < (last_ts, last_id) ORDER BY created_at DESC, id DESC LIMIT 20`) when sorting by non-unique timestamps — for constant speed on page 1 or page 10,000.
3. **Index-friendly (*sargable*) SQL**: Filter timestamp/date ranges with half-open intervals **`WHERE created_at >= start AND created_at < next_day_start`** (safer than `BETWEEN`, which risks missing end-of-day sub-second timestamps or double-counting midnight boundaries). **NEVER** wrap indexed columns in functions like `WHERE MONTH(created_at) = 12`, which disables indexes.
4. **Bulk exports (yearly / thousands of rows)**: Never run synchronous exports inside normal HTTP requests (timeout/OOM risk); use streaming or a background job.

## Gotchas

- **Rendering dozens of page buttons at once**: 100 pills for a 100-page table breaks layout. Always truncate with ellipses (`...`) and a max slot cap.
- **Using `Steps` for plain lists/tables**: Connecting lines imply step 1 must finish before step 2. Reserve `Steps` for sequential flows.
- **Using `Dots` for more than 7 items**: Too many dots are indistinguishable and impossible to tap on phones. Switch to `Progress` (`3 / 15`).
- **Forgetting scroll reset on page change**: After clicking Next on a long list, scroll back to the top of the list/table instead of leaving users stuck at the footer.
