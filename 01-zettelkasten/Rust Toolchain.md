---
id: "Rust Toolchain"
aliases:
  - rustup
  - cargo
  - cargo-binstall
  - sccache
  - bacon
  - irust
tags:
  - tools
  - rust
  - dev-env
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Rust Toolchain

**Up:** [[Terminal Workflow MOC]]

Most of my CLI tools are Rust binaries installed through cargo, which is why Rust is installed early in [[Dotfiles]] setup.

## Pieces
| Tool | Role |
|---|---|
| **rustup** | installs/updates toolchains (`rustup update`, `rustup toolchain install nightly`) |
| **cargo** | build tool & package manager (`cargo build/test/run/clippy/fmt`) |
| **cargo-binstall** | installs **prebuilt binaries** instead of compiling: `cargo binstall ripgrep` |
| **sccache** | compilation cache (`RUSTC_WRAPPER=sccache`), `sccache --show-stats` |
| **bacon** | background checker: re-runs `check`/`clippy`/`test` on file save in a TUI |
| **IRust** | Rust REPL for quick experiments |
| **rusty-man** | read rustdoc in the terminal |
| **cargo-info** | show crate info from crates.io |

## Keeping tools up to date
```bash
cargo install-update -a      # needs cargo-update
cargo binstall --force <tool>
```

## Related
- [[Polars]] (Rust core; I contribute there)
- [[PyO3]]: Rust → Python wheels (maturin)
- [[ledge-rs]]: my Rust workspace (cargo, clippy, cargo-deny)
- Language concepts: [[Rust Traits]] · [[Rust Async and Tokio]] · [[Cargo Features]]
- [[Dotfiles]]

## References
- [rustup book](https://rust-lang.github.io/rustup/)
- [The Cargo book](https://doc.rust-lang.org/cargo/)
- [cargo-binstall](https://github.com/cargo-bins/cargo-binstall)
- [sccache](https://github.com/mozilla/sccache)
- [bacon](https://dystroy.org/bacon/)
