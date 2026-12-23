---
id: "Property-Based Testing"
aliases:
  - "Property tests"
  - "Randomized testing"
  - "Soak testing"
  - Fuzzing
tags:
  - testing
  - practices
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Property-Based Testing

**Up:** [[ledge-rs MOC]]

## What it is
Instead of writing examples ("insert `a`, expect `[a]`"), you state a **property that must hold for all inputs** and let the computer try many random inputs. If one fails, good frameworks **shrink** it to a minimal counterexample. Popularized by Haskell's QuickCheck; in Rust: `proptest`, `quickcheck`[^proptest]; in Python: Hypothesis[^hypothesis].

| Example-based test | Property-based test |
|---|---|
| `sort([3,1,2]) == [1,2,3]` | for any list: output is sorted **and** a permutation of the input |
| checks cases you thought of | finds cases you didn't |

## Good properties to look for
- **Round trip**: `decode(encode(x)) == x`.
- **Equivalence with a simple model**: the fast thing equals the obvious thing.
- **Invariants**: "no acknowledged write is ever lost", "exactly one CAS winner".
- **Idempotence / order independence**: applying changes in any order gives the same result.

## How ledge-rs uses it
ledge-rs rolls its own with **seeded random generators** (`StdRng::seed_from_u64`) so any failure is reproducible from its seed[^tests].
- **Prolly tree history independence**: `apply(build(A), changes) == build(A + changes)`, byte for byte, over 200 seeds × 4 rounds, with tiny leaf targets so small key sets make multi-level trees ([[Prolly Tree]]).
- **Concurrency soak tests**: many writers and committers on one branch with random timing; the property is "0 acknowledged writes lost". This is how the missing *validate* step in the write protocol was found: without it, 161 writes were lost in 65 of 100 runs ([[ledge-rs Write and Commit Protocol]]).
- **GC under load**: three GC runs alongside writers and committers lose nothing; the test was run 50/50 in release mode before being trusted.

## Gotchas
- Concurrency bugs are probabilistic: run soak tests many times (and in release *and* debug builds, since timing differs).
- Always log the seed; a failure you can't reproduce is half a bug report.
- Complements, doesn't replace, [[Golden File Testing]] (which pins exact bytes) and example tests (which document intent).

## Related
- [[Golden File Testing]]
- [[Compare-and-Swap]]: CAS protocols are exactly where randomized testing pays off
- [[CI-CD]]

## References
[^proptest]: proptest, [The proptest book](https://proptest-rs.github.io/proptest/intro.html).
[^hypothesis]: Hypothesis, [documentation](https://hypothesis.readthedocs.io/en/latest/).
[^tests]: ledge-rs, [`crates/ledge-rs-core/tests/tree_props.rs`](https://github.com/guarapiche-labs/ledge-rs/blob/main/crates/ledge-rs-core/tests/tree_props.rs) and [verification: staging race](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/verification/2026-12-17-core-prototype/e3-staging-race.md).
- Claessen & Hughes, [QuickCheck: A Lightweight Tool for Random Testing of Haskell Programs (ICFP 2000)](https://www.cs.tufts.edu/~nr/cs257/archive/john-hughes/quick.pdf)
