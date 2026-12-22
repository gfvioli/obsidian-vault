---
id: "Open Source Licensing"
aliases:
  - "Software licenses"
  - "Permissive license"
  - Copyleft
  - "Business Source License"
  - BSL
  - BUSL
  - DCO
  - CLA
  - "Dual licensing"
tags:
  - legal
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Open Source Licensing

**Up:** [[ledge-rs MOC]]

## What it is
A license says what others may do with your code. "Open source" has a precise meaning (the Open Source Definition: free redistribution, source available, derived works allowed, no discrimination against fields of use…)[^osd]. Licenses fall into three families:

| Family | Examples | You may… | Catch |
|---|---|---|---|
| **Permissive** | MIT, Apache-2.0, BSD | use, modify, sell, embed in closed products | keep the notice; Apache-2.0 adds an explicit **patent grant** |
| **Copyleft** | GPL, **AGPL** | same, but derived works must use the same license | AGPL also triggers when you serve it over a network |
| **Source-available** (not open source) | **BSL 1.1**, SSPL, Elastic | read the code; use it within limits | e.g. no competing production use; BSL converts to an open license after a change date[^bsl] |

## The story behind ledge-rs
- lakeFS was Apache-2.0. Starting with **1.87.0 it's BSL 1.1**; earlier releases stay Apache-2.0, and each BSL version converts to Apache-2.0 four years after release[^lakefs].
- ledge-rs answers with: **`MIT OR Apache-2.0`** (the Rust ecosystem's usual dual license: users pick either), plus a pledge that it will **never be relicensed** to source-available (ADR 0001)[^adr].
- `cargo deny check` enforces a **permissive-only dependency policy** in CI, so no copyleft code sneaks in.

## DCO vs CLA: who can relicense
| | **CLA** (Contributor License Agreement) | **DCO** (Developer Certificate of Origin) |
|---|---|---|
| What contributors do | sign a legal agreement granting broad rights to the owner | add `Signed-off-by:` to each commit (`git commit -s`), certifying they may submit it[^dco] |
| Who holds the rights | the project owner (can relicense) | each contributor keeps their copyright |
| Relicensing needs | the owner's decision | **every** contributor's agreement |
A CLA is what made license switches like lakeFS's possible; ledge-rs uses the DCO precisely so no single party can do that. Its git hooks check the sign-off.

## Gotchas
- "Source-available" ≠ open source, even if the code is on GitHub.
- Permissive code can go into copyleft (e.g. AGPL) projects, but not the reverse without the copyleft terms coming along.
- ledge-rs's `deny.toml` allows only a fixed list (MIT, Apache-2.0, BSD, ISC, Zlib, …); each exception (like a CA-certificate bundle under CDLA-Permissive-2.0) needs its own ADR.
- Licenses of *dependencies* matter as much as your own: hence `cargo deny`.

## Related
- [[Clean-Room Design]]
- [[LakeFS]]
- [[Rust Toolchain]]: cargo-deny lives there

## References
[^osd]: Open Source Initiative, [The Open Source Definition](https://opensource.org/osd).
[^bsl]: MariaDB, [Business Source License 1.1](https://mariadb.com/bsl11/).
[^lakefs]: treeverse/lakeFS, [license change pull request #10536 (conversation)](https://github.com/treeverse/lakeFS/pull/10536); summarized in ledge-rs [docs/scope.md](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/scope.md).
[^adr]: ledge-rs, [ADR 0001: Dual license](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0001-dual-license.md).
[^dco]: Linux Foundation, [Developer Certificate of Origin](https://developercertificate.org/).
- [choosealicense.com: Licenses](https://choosealicense.com/licenses/)
- SPDX, [BUSL-1.1](https://spdx.org/licenses/BUSL-1.1.html)
- cargo-deny, [Licenses check](https://embarkstudios.github.io/cargo-deny/checks/licenses/index.html)
