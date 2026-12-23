---
id: "Server-Side Rendering"
aliases:
  - SSR
  - "Server-rendered HTML"
  - maud
  - "No-JavaScript UI"
  - Hypermedia
tags:
  - networking
  - tools
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# Server-Side Rendering

**Up:** [[ledge-rs MOC]] · [[Networking MOC]]

## What it is
The server builds the **finished HTML page** and sends it; the browser just displays it. The opposite of a single-page app (SPA), where the server sends JSON and JavaScript builds the page in the browser. SSR is how the web worked before SPAs, and it's back in fashion (htmx, Rails Hotwire, Phoenix LiveView) because it's simpler for many apps.

| | SSR (no/low JS) | SPA (React, …) |
|---|---|---|
| Build toolchain | none beyond the server's | Node, bundler, framework |
| Every view has a URL | naturally (links and GET forms) | needs a router |
| Interactivity | page loads, forms (+ htmx for partial updates) | rich, client-side |
| Security surface | small: no client-side code, escaping done once on the server | larger |

## In ledge-rs: the web UI[^ui]
- HTML rendered in Rust with **maud**: templates are Rust macros, checked at **compile time**, and output is **escaped by default** (no accidental XSS).
- **No JavaScript at all**: pages are links and `GET` forms; menus and the directory tree use `<details>` elements. Every view is a shareable URL (`?ref=main~1`).
- The UI ships **inside the binaries** (`ledge ui`, `ledge-server`): no Node toolchain, no WASM build, no third-party JS to license-track.
- Considered and deferred: Leptos with hydration (needs a WASM build) and htmx (an asset to vendor). Can be adopted later if writes from the UI need interactivity.
- Read-only in v0.1, which keeps the security surface tiny ([[Session Cookies and CSRF]]).

## Example
Illustrative, not ledge-rs code:
```rust
use maud::{html, Markup};
fn branch_list(branches: &[String]) -> Markup {
    html! {
        ul { @for b in branches { li { a href={"/ui/sales/commits?ref=" (b)} { (b) } } } }
    }
}
```

## Gotchas
- Without JS, anything "live" (progress bars, auto-refresh) is awkward; that's the trade.
- Escaping protects HTML text and attributes, not URLs you build by string concatenation; encode path segments.

## Related
- [[Session Cookies and CSRF]]
- [[HTTP]]
- [[OWASP Top 10]]: XSS is why escape-by-default matters
- [[Apache DataFusion]]: the UI's SQL page

## References
[^ui]: ledge-rs, [design 0003: Web UI](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0003-web-ui.md).
- maud, [The maud book](https://maud.lambda.xyz/)
- htmx, [Hypermedia Systems](https://hypermedia.systems/)
