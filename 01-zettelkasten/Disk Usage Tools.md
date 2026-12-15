---
id: "Disk Usage Tools"
aliases:
  - dua
  - dust
  - kondo
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Disk Usage Tools

**Up:** [[Terminal Workflow MOC]]

| Tool | What it does | Usage |
|---|---|---|
| **dust** | `du` with an intuitive tree + bars | `dust -d 2 ~` |
| **dua** | fast disk usage; **interactive mode** to browse & delete | `dua i ~/` (`d` mark, `ctrl-r` delete) |
| **kondo** | finds & cleans build artifacts (`target/`, `node_modules/`, `.venv`, `__pycache__`) | `kondo ~/` |

With Rust repos like `~/polars` around, `target/` dirs get huge, so run `kondo` regularly. `docker system prune -af` / `podman system prune` for images.

## Related
- [[btop]]
- [[Rust Toolchain]]

## References
- [dust](https://github.com/bootandy/dust)
- [dua-cli](https://github.com/Byron/dua-cli)
- [kondo](https://github.com/tbillington/kondo)
