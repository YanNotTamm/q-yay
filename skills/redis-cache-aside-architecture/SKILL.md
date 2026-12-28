---
name: redis-cache-aside-architecture
description: Design and implement Redis caching using the Cache-Aside pattern to speed up read-heavy APIs and reduce database load while preserving data consistency and resilience. Use whenever the user asks to speed up slow database queries, add Redis caching, design a cache-aside flow, configure TTL/invalidation, or prevent cache stampedes and Redis downtime outages.
---

# Redis Cache-Aside Architecture (Warehouse vs Workbench)

Treat the primary database as permanent disk storage (*warehouse*, ~200 ms) and Redis as fast in-memory RAM cache (*workbench*, ~2 ms) that accelerates — never replaces — the database for read-heavy workloads.

## When to Use

- Read-heavy endpoints repeatedly querying the same data (product catalogs, public profiles, config, dashboard aggregations, sessions, or rate limits).
- Primary DB overloaded by repeated reads that can be served from RAM in milliseconds.
- Skip Redis when datasets are tiny, indexed DB queries already finish in `< 20 ms`, or data changes on every read (*write-heavy* with low read reuse).

## Standard Cache-Aside Flow

1. **Check Redis first (`GET key`)**:
   - **Cache Hit**: Found in RAM -> return immediately without hitting the primary DB.
   - **Cache Miss**: Missing or expired -> proceed to step 2.
2. **Query Primary Database**: Fetch authoritative data from PostgreSQL/MySQL/MongoDB.
3. **Write to Redis with mandatory TTL (`SET key value EX <seconds>`)**: Store result with an explicit *Time-To-Live* + small random jitter before returning.
4. **Invalidate on Writes (Write Path)**: On every DB `UPDATE` or `DELETE`, delete (`DEL key`) or refresh the corresponding Redis key so clients never receive stale data.

## Gotchas

- **Treating Redis as the primary database**: Redis is *in-memory* (volatile without dedicated persistence/replication). Keep permanent source of truth in the primary DB.
- **Caching keys without TTL**: RAM fills steadily until *Out-Of-Memory (OOM)* or unexpected evictions. Set an explicit TTL matched to freshness tolerance (e.g., 60s - 15 min).
- **App going down when Redis is unavailable (*Single Point of Failure*)**: Wrap Redis calls in `try/catch` with short timeouts (`100-300 ms`). On failure, log a warning and fall back gracefully to the primary DB.
- **Cache Stampede on hot keys**: When a popular key expires under 100 concurrent requests, all hit the DB at once. Prevent with **TTL jitter** (+/- 10-20%) or *singleflight / distributed locking* during repopulation.
- **Unstructured keys (*key collision*)**: Use deterministic namespaced keys (e.g., `app:v1:product:{id}`, `tenant:{tid}:menu:list`) for clean invalidation and schema evolution.
