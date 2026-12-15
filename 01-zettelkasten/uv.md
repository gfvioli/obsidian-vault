---
id: uv
aliases:
  - uvx
  - "astral uv"
tags:
  - tools
  - python
  - dev-env
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# uv

**Up:** [[Terminal Workflow MOC]]

## What it is
Astral's extremely fast Python package & project manager (Rust). It replaces pip, pip-tools, virtualenv, pyenv, pipx and poetry in a single binary.

## Commands
```bash
uv init myproj && cd myproj
uv add polars deltalake           # updates pyproject.toml + uv.lock
uv add --dev pytest ruff
uv sync                           # create/update .venv from the lockfile
uv run pytest                     # run inside the project env
uv python install 3.13
uv tool install ruff              # global CLI tools (like pipx), e.g. thefuck
uvx ruff check .                  # one-off tool run
uv lock --upgrade-package polars
```

## Workspaces
Multiple packages in one repo sharing a lockfile: `[tool.uv.workspace] members = ["libraries/*"]`, used in my [[dagster-delta]] repo.

## In Docker / CI
```dockerfile
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv
RUN uv sync --frozen --no-dev
```

## Related
- [[mise]]
- [[dagster-delta]]
- [[Container Image]]

## References
- [uv docs](https://docs.astral.sh/uv/)
- [uv: Workspaces](https://docs.astral.sh/uv/concepts/projects/workspaces/)
- [uv: Using uv in Docker](https://docs.astral.sh/uv/guides/integration/docker/)
