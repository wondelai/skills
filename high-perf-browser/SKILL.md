---
name: high-perf-browser
description: 'Load before you speed up a slow web page, fix a PageSpeed or Core Web Vitals score, set up browser or CDN caching or pick WebSockets or server-sent events, even with all the facts given. Use for "my site is slow" or "clicks feel laggy". Backend or database overload: system-design.'
license: MIT
metadata:
  author: wondelai
  version: "1.6.1"
---

# High Performance Browser Networking Framework

A systematic approach to web performance grounded in how browsers, protocols, and networks actually work. Apply these principles when building frontend applications, setting performance budgets, configuring servers, or diagnosing slow page loads.

## Core Principle

**Latency, not bandwidth, is the bottleneck.** Most web performance problems stem from too many round trips, not too little throughput. A 5x bandwidth increase yields diminishing returns; a 5x latency reduction transforms the user experience.

**The foundation:** Every request passes through DNS resolution, TCP handshake, TLS negotiation, and HTTP exchange before a single byte of content arrives — each step adding round-trip latency. High-performance applications minimize round trips, parallelize requests, and eliminate unnecessary network hops. Understanding the protocol stack is the prerequisite for meaningful optimization.

## Working a Case

Work in this order on a real page, trace, log or decision. Give the user the results in plain words.

1. **Set the size first.** Plan the reply at about 85% of the user's limit, tables included, and decide what to leave out. Give every note or email inside the reply its own budget, with the same margin, counting subject, greeting and sign-off.
2. **Rebuild the timeline.** Add up the steps until they match the measured total, and say what waits for what. When a handler starts late, find out which task held the main thread, and do not count that time twice. Count work that runs when a response arrives as well.
3. **Follow the longest chain.** Savings overlap, so remove one blocker, recompute, and name the blocker that shows up next. A smaller file shortens its download, and often its parsing or decoding, but not the wait before its request starts. A faster server saves only its own thinking time, never the round trip.
4. **Order the fixes by certainty.** Put safe fixes within the team's control first. A fix that rests on something unconfirmed (who runs a host, what a vendor or proxy supports) comes later, with a check for day one and a fallback. Give the forecast with and without it, and do not build the headline or a draft on it.
5. **Forecast per group of visitors.** Show the sum for each path into the page. Never call a figure the worst case if the reply holds a worse one. Field pass or fail is judged at the 75th percentile, so a slow group above a quarter of visits can fail the page alone. Chrome's public field data covers a rolling 28 days and reports each origin separately: work out how many of those days follow the release, and say if a fix moves visits to another hostname.
6. **For slow interactions, delete work before delaying it.** Update only what changed. Drop scripts that redo what browser layout already does, and stop recomputing or serializing a whole list for one edit. Give deferred work a maximum wait, not only a pause. Never let an old response overwrite newer input. Keep the user's target as stated, and name every background task that could make one interaction slower.
7. **For cache changes, plan every copy.** A CDN purge does not reach browsers. Upload hashed files before the HTML that names them, then purge the HTML, and keep old files. Set and test the rule for error responses before allowing long storage. Browsers subtract the time a copy spent at the CDN (the `Age` header) from its lifetime. The two lifetimes add up only if the CDN resets or drops `Age`, or sets its own browser lifetime, so check the headers before stating a maximum age. Expect a cold cache after a purge or launch, and ask the CDN to merge identical requests. Say what to do if the first release under the new scheme fails.
8. **For live data, connected does not mean current.** Late heartbeats still arrive regularly, so compare message timestamps with server time and fall back mid-session, not only at connect. Over HTTP/2, streams to one origin normally share one connection, so they stall and drop together. The server must refuse an action based on an outdated state and answer a repeated ID with the first result.
9. **Make it buildable.** Spread the work over the days available, and write out the code or header for the trickiest step, not only a description.
10. **Test each risk you named.** Give each one, and each group that had trouble before, a pass mark and a way to force the fault, with timing that really triggers it. Warnings must fire before the harm is done. Say what happens if a test fails.

Before sending, check:
- Every person, date, constraint and odd remark in the request is dealt with, and a wrong belief is corrected with the evidence.
- A suspected cause is called likely, with the test that would settle it. Unmeasured savings are called estimates.
- Drafts the user will send use the same figures as the reply, promise only what is agreed, and offer a measured follow-up instead of a guarantee.

## Scoring

**Goal: 10/10.** Score by how many of the eight Quick Diagnostic rows pass, weighted toward the field metrics. If all four field-metric rows (TTFB, LCP, INP, CLS) pass, score 10 minus 1 for each failed transport, caching, or compression row; if any field-metric row fails, score 4 minus the number of failed field-metric rows. Bands: **9-10** = field metrics green, at most one other row fails; **7-8** = field metrics green, two or three others fail; **5-6** = field metrics green, all four others fail; **<=3** = at least one field metric is in the red. When the user asked for a score, a rating or an audit, report the score, which diagnostic rows failed, and the specific fix for each, in plain words. For any other request, use the score to check your own work.

## The High Performance Browser Networking Framework

Six domains for building fast, resilient web applications:

### 1. Network Fundamentals

**Core concept:** Every HTTP request pays a latency tax — DNS lookup, TCP three-way handshake, TLS negotiation — before any application data flows. Reducing or eliminating these round trips is the single highest-leverage optimization.

**Why it works:** Light travels at a finite speed: a New York–London packet takes ~28ms one way regardless of bandwidth. These physics-level constraints cannot be solved with bigger pipes — only with fewer trips.

**Key insights:**
- TCP three-way handshake adds one full RTT before data transfer begins
- TCP slow start limits initial throughput to ~14KB (10 segments) in the first round trip — keep critical resources under this threshold
- Upgrade to TLS 1.3: it halves the handshake round trips of TLS 1.2 and enables 0-RTT resumption for returning visitors
- Head-of-line blocking in TCP means one lost packet stalls all streams on that connection
- Bandwidth-delay product caps in-flight data; high-latency links underutilize bandwidth

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Connection warmup** | Pre-establish connections to critical origins | `<link rel="preconnect" href="https://cdn.example.com">` |
| **DNS prefetch** | Resolve third-party domains early (saves 20-120ms) | `<link rel="dns-prefetch" href="https://analytics.example.com">` |
| **TLS optimization** | TLS 1.3 + session resumption | `ssl_protocols TLSv1.2 TLSv1.3;` with session tickets |
| **Connection reuse** | Keep-alive avoids repeated handshakes | `Connection: keep-alive` (default in HTTP/1.1+) |

See [references/network-fundamentals.md](references/network-fundamentals.md) when tuning servers or diagnosing handshake latency — the full TLS 1.2-vs-1.3 RTT derivation, slow-start doubling table, initcwnd/BDP math, OCSP-stapling Nginx config, and the DNS cache hierarchy.

### 2. HTTP Protocol Evolution

**Core concept:** HTTP evolved from a simple request-response protocol into a multiplexed, binary system. Choosing the right protocol version and configuring it properly eliminates entire categories of performance problems.

**Why it works:** HTTP/1.1 forces workarounds (domain sharding, sprites, concatenation) because it cannot multiplex. HTTP/2 multiplexes but inherits TCP head-of-line blocking; HTTP/3 (QUIC over UDP) eliminates it. Each generation removes a bottleneck — and makes the previous generation's workarounds counterproductive.

**Key insights:**
- HTTP/1.1 allows one outstanding request per TCP connection; browsers open 6 per host as a workaround
- HTTP/2 multiplexes many concurrent streams (servers typically allow 100 or more) over one connection — domain sharding becomes counterproductive
- HPACK header compression in HTTP/2 cuts header overhead substantially (Cloudflare measured about 76% on request headers)
- HTTP/3 (QUIC) eliminates TCP head-of-line blocking and enables 0-RTT resumption and connection migration
- Prefer `103 Early Hints` over HTTP/2 Server Push (which over-pushes and is widely deprecated)
- Connection coalescing lets one HTTP/2 connection serve multiple hostnames sharing a certificate

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **HTTP/2 migration** | Remove HTTP/1.1 workarounds | Undo domain sharding and sprites; replace one giant bundle with route-level chunks |
| **103 Early Hints** | Send preload hints before the full response | `103` with `Link: </style.css>; rel=preload` |
| **QUIC/HTTP/3** | Advertise HTTP/3 on CDN or origin | `Alt-Svc: h3=":443"` header |
| **Stream prioritization** | Signal resource importance | CSS and fonts highest priority; images lower |

See [references/http-protocols.md](references/http-protocols.md) when picking or migrating a protocol version — side-by-side HTTP/1.1-vs-2-vs-3 comparison, the step-by-step de-sharding migration, and why Server Push lost to 103 Early Hints.

### 3. Resource Loading and Critical Rendering Path

**Core concept:** The browser must build the DOM, CSSOM, and render tree before painting pixels: HTML → DOM → CSSOM → Render Tree → Layout → Paint → Composite. Any resource that blocks this pipeline delays first paint.

**Why it works:** CSS is render-blocking (no paint until CSSOM is ready) while JavaScript is parser-blocking (`<script>` halts DOM construction until it downloads and executes) — so each needs a different optimization strategy. Every blocking resource adds latency directly to time-to-first-paint.

**Key insights:**
- `async` downloads in parallel and executes immediately (use for independent scripts); `defer` downloads in parallel but executes after DOM parsing (use for most scripts)
- `<link rel="preload">` fetches critical resources early, at the priority of their `as` type; `rel="prefetch"` fetches likely next-navigation resources at low priority
- Inline above-the-fold CSS and async-load the rest to eliminate the render-blocking CSS request
- Fonts can block text rendering for up to 3s — use `font-display: swap`

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Critical CSS** | Inline above-the-fold styles in `<head>` | `<style>/* critical */</style>` + async full CSS |
| **Script loading** | `defer` by default; `async` for independents | `<script src="app.js" defer></script>` |
| **Resource hints** | Preload critical fonts, and hero images set in CSS | `<link rel="preload" href="font.woff2" as="font" crossorigin>` |
| **Image optimization** | Lazy-load below-fold; modern formats | `<img loading="lazy" src="photo.avif" srcset="...">` |

See [references/resource-loading.md](references/resource-loading.md) when shaving first paint — the exact async/defer/module execution order, the full resource-hint decision tree, and the image/font (`font-display`, `srcset`, AVIF) playbook.

### 4. Caching Strategies

**Core concept:** The fastest network request is one that never happens. Layer caches — browser memory, disk, service worker, CDN, origin — to eliminate round trips for repeat visitors.

**Why it works:** Cache-Control headers tell the browser and intermediaries exactly how long a response stays valid; content-hashed URLs make aggressive immutable caching safe. Each cache hit eliminates a full network round trip.

**Key insights:**
- `Cache-Control: no-cache` still caches but revalidates every time; `no-store` never caches — don't confuse them
- `ETag` / `Last-Modified` enable conditional requests (`304 Not Modified`) that skip the body transfer
- Service workers provide a programmable cache layer that works offline (cache-first shell, network-first dynamic content)
- Misconfigured `Vary` headers cause CDN cache pollution — serve the wrong encoding or format to the wrong client

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Static assets** | Immutable cache + hash busting | `style.a1b2c3.css` with `Cache-Control: max-age=31536000, immutable` |
| **HTML documents** | Revalidate on every request | `Cache-Control: no-cache` with `ETag` |
| **API responses** | Short TTL + background refresh | `Cache-Control: max-age=60, stale-while-revalidate=3600` |
| **CDN config** | Cache at edge with correct Vary | `Vary: Accept-Encoding`; add `Accept` for AVIF/WebP only if the CDN honours it (Cloudflare ignores it by default) |

See [references/caching-strategies.md](references/caching-strategies.md) when designing a cache policy — the full browser/SW/CDN/origin hierarchy, copy-paste service-worker cache-first vs network-first recipes, and the `Vary` pitfalls that pollute a CDN.

### 5. Core Web Vitals Optimization

**Core concept:** Core Web Vitals — LCP, INP, CLS — are Google's user-centric metrics covering loading, interactivity, and visual stability. They impact search ranking and reflect real user experience.

**Why it works:** A fast TTFB means nothing if the hero image still loads late (LCP) or main-thread JavaScript blocks interactions (INP) — so server-side timing can look green while users wait. Optimize the perceived milestones, not the byte-delivery clock.

**Key insights** (numeric pass/fail thresholds live in the Quick Diagnostic; judge each at the 75th percentile of field page loads, mobile and desktop separately):
- LCP — optimize the largest visible element (hero image, heading block, video poster)
- INP — keep the main thread free; break long tasks so every interaction (not only the first) stays responsive
- CLS — reserve space for dynamic content before it loads
- Split LCP into TTFB, delay before the request, download and render delay, and fix the largest part first. After speeding up one element, check that a late overlay does not become the LCP element
- Measure with Real User Monitoring (RUM) in production — lab/synthetic tests miss real-device and network variance

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **LCP** | Raise the LCP image's priority; preload it only if CSS or JS references it | `<img src="hero.webp" fetchpriority="high">` |
| **INP** | Break long tasks; yield to main thread | `scheduler.yield()` or `setTimeout` chunking |
| **CLS** | Reserve space for async content | `<img width="800" height="600">` or CSS `aspect-ratio` |
| **Performance budget** | Fail CI when a vital regresses past its Quick Diagnostic threshold | Lighthouse CI assertions on LCP, CLS, and TBT (the lab proxy for INP) |

See [references/core-web-vitals.md](references/core-web-vitals.md) when a metric is in the red — per-metric debugging workflows (what to inspect for a bad LCP/INP/CLS), the lab-vs-RUM tooling map, and per-vital optimization checklists.

### 6. Real-Time Communication

**Core concept:** When data must flow continuously, the transport choice — WebSocket, SSE, or long polling — determines latency, resource usage, and scalability.

**Why it works:** HTTP's request-response model adds overhead to every real-time update. WebSocket offers full-duplex with ~2-byte framing; SSE offers simpler server-to-client push over plain HTTP. Match the transport to the data flow direction and frequency instead of defaulting to the most powerful option.

**Key insights:**
- WebSocket: bidirectional (chat, gaming, collaborative editing); SSE: server-to-client only, auto-reconnects, simpler; client actions go as ordinary requests beside it
- SSE needs response buffering off at every proxy you control, and HTTP/2 to the browser: HTTP/1.1 allows about 6 connections per host across all tabs, shared with ordinary requests
- Long polling is a fallback only — high overhead from repeated HTTP requests
- Each WebSocket is a separate TCP connection unless the server supports WebSocket over HTTP/2 (RFC 8441)
- Send heartbeats, because mobile networks silently drop idle connections. Over SSE use a named event: page code cannot see comment lines
- Reconnect with exponential backoff and random jitter. Do not resend queued actions blindly: first load the current state and check what the server already received

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Chat / collaboration** | WebSocket + heartbeat + reconnection | `new WebSocket('wss://...')` with ping every 30s |
| **Live feeds / notifications** | SSE for server-to-client streaming | `new EventSource('/api/updates')` |
| **Connection resilience** | Exponential backoff on reconnect | Random wait up to 1s, 2s, 4s, 8s... capped at 30s; shorter when seconds matter |
| **Scaling** | Pub/sub broker behind WebSocket servers | Redis Pub/Sub or NATS |

See [references/real-time-communication.md](references/real-time-communication.md) when building a live feature — the WebSocket connect/heartbeat/reconnect lifecycle, the SSE `EventSource` pattern, and how to scale fan-out behind a pub/sub broker.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|-----|
| Adding bandwidth to fix slow pages | Latency is the bottleneck, not throughput | Reduce round trips: preconnect, cache, CDN |
| Loading all JS upfront | Parser-blocking scripts delay paint and interactivity | Code-split; `defer`; lazy-load non-critical modules |
| No resource hints | Browser discovers critical resources too late | `preconnect` + `preload` for above-fold criticals |
| Missing Cache-Control / `no-store` everywhere | Every visit re-downloads everything | Proper `max-age` + content hashing |
| Ignoring CLS | Layout shifts destroy trust and ranking | Explicit dimensions on images, embeds, ads |
| WebSocket for everything | Needless complexity when SSE/polling suffices | Match transport to data flow; SSE for server push |
| Domain sharding on HTTP/2 | Defeats multiplexing; extra TCP connections | Consolidate origins; let HTTP/2 multiplex |
| No compression | Text resources transfer at full size | Enable Brotli (preferred) or Gzip on server/CDN |

## Quick Diagnostic

| Question | If No | Action |
|----------|-------|--------|
| Is TTFB under 800ms? | Server or network too slow | CDN, server caching, check backend |
| Is LCP under 2.5s? | Largest element loads too late | LCP image in the HTML with `fetchpriority="high"`; preload if CSS or JS references it |
| Is INP under 200ms? | Main thread blocked | Break long tasks; defer non-critical JS |
| Is CLS under 0.1? | Elements shift after render | Explicit dimensions; reserve space |
| Are static assets content-hashed and cached? | Repeat visitors re-download | Hashed filenames + `Cache-Control: immutable` |
| Is HTTP/2 or HTTP/3 enabled? | No multiplexing or header compression | Enable HTTP/2 on server; HTTP/3 via CDN |
| Are render-blocking resources minimized? | CSS and sync JS delay first paint | Inline critical CSS; `defer` scripts; prune unused CSS |
| Is compression enabled (Brotli/Gzip)? | Uncompressed text transfers | Enable Brotli on server/CDN; Gzip fallback |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

Based on Ilya Grigorik's comprehensive guide to browser networking and web performance:

- [*"High Performance Browser Networking"*](https://www.amazon.com/High-Performance-Browser-Networking-performance/dp/1449344763?tag=wondelai00-20) by Ilya Grigorik (the complete reference for networking protocols, browser internals, and performance optimization)
- [hpbn.co](https://hpbn.co/) -- Free online edition maintained by the author

## About the Author

**Ilya Grigorik** is a web performance engineer who spent over a decade at Google working on Chrome, web platform performance, and HTTP standards, and co-chaired the W3C Web Performance Working Group. His book *High Performance Browser Networking* (O'Reilly, 2013) is widely regarded as the definitive reference on how browsers interact with the network.
