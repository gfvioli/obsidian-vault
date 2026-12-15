---
id: hyperfine
aliases:
  - benchmark
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# hyperfine

**Up:** [[Terminal Workflow MOC]]

## What it is
A command-line **benchmarking** tool: warmup runs, statistical analysis, comparisons and exports.

```bash
hyperfine --warmup 3 'fd -e py' 'find . -name "*.py"'
hyperfine -p 'sync' 'uv run python bench_pandas.py' 'uv run python bench_polars.py'
hyperfine --parameter-scan threads 1 8 'POLARS_MAX_THREADS={threads} python job.py'
hyperfine --export-markdown results.md ...
```

## Related
- [[Polars]] (benchmarking against pandas)
- [[tokei]]

## References
- [hyperfine](https://github.com/sharkdp/hyperfine)
