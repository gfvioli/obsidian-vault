# Vault conventions

## Folders
| Folder | Content | `type` |
|---|---|---|
| `00-inbox/` | raw captures; new notes from obsidian.nvim land here | any |
| `01-zettelkasten/` | atomic notes, one concept each | `zettel` |
| `02-maps/` | Maps of Content (hubs) | `moc` |
| `03-sources/` | one note per course/video/book/repo being studied | `source` |
| `04-daily/` | daily notes (`YYYY-MM-DD.md`) | `daily` |
| `05-projects/` | active projects (repo, goals, log, TODOs) | `project` |
| `templates/` | Zettel, MOC, Source, Daily | n/a |
| `skills/` | agent skills (this one); not notes | n/a |
| root | `Home.md`, `How This Vault Works.md`, `Review Queue.base` | `moc`/`meta` |
| root | `README.md`: GitHub landing page (no frontmatter, Markdown links only, exempt from orphan checks) | n/a |

## Filenames
- The filename is the concept title, in human-readable Title Case: `Kubernetes Service.md`, `AWS vs Azure vs GCP.md`. Tool names keep their real casing: `kubectl.md`, `k9s.md`, `pi.md`.
- No `\ / : * ? " < > | # ^ [ ]`. Never end a title with `.md` (see the gotcha in SKILL.md).
- Disambiguate collisions: `Kubernetes Service` (not `Service`), `ADK Recipes (google)`.

## Frontmatter (zettel)
```yaml
---
id: Kubernetes Service            # = filename without .md
aliases:                          # other names people search for / link with
  - Service
  - ClusterIP
tags:                             # lowercase domain tags, hierarchical with /
  - k8s
  - networking
type: zettel                      # zettel | moc | source | project | daily | meta
status: seedling                  # seedling (AI/raw) → budding → evergreen (user-owned)
area: devops                      # devops | data | ai | cloud | tooling | ...
project: ""                       # project slug if tied to one (e.g. dotfiles, dagster-delta)
created: 2026-12-15
---
```
Existing tags: `k8s` `containers` `gitops` `ci-cd` `iac` `networking` `security` `observability` `data` `ai` `cloud` `tools/terminal` `moc` `source` `project` (+ narrower ones like `protocol`, `framework`, `harness`). Reuse before inventing.

Source notes add `author`, `url`, `local_path`. Project notes add `repo`, `local_path`.

## Zettel body
```markdown
# Title

**Up:** [[Some MOC]] · [[Another MOC]]

## What it is
One or two sentences. Plain language first, then precision.

## Why it matters / Key points / Key concepts
Tables are great for comparisons (X vs Y) and for command or keybinding cheatsheets.

## Example
Real, runnable snippet (bash/yaml/python). Prefer the user's actual setup.

## Gotchas
Things that bite in practice.

## Related
- [[Note A]]
- [[Note B]]: short reason when the link isn't obvious

## References
[^key]: Publisher, [Page title](https://canonical.url) (date if relevant).
- [Official docs: topic](https://...)
- [Spec / RFC / paper](https://...)
```
Optional sections when they fit: `## My setup`, `## My contributions`, `## Status`, `## X vs Y`, `## DevOps angle`.

## MOC body
- `**Up:** [[Home]]` (or a parent MOC)
- A short framing paragraph
- For confusing landscapes, a **"Where does X fit?" table** (thing | layer | one-line definition | analogy to something the user already knows: Kubernetes, LSP, Terraform…)
- Sections grouping links: Concepts / Tools / Platforms / My stuff / Open questions (`- [ ]` items)
- `## References` with the best entry points for the domain

## Linking rules
- Link the first meaningful mention of another concept in a note, not every mention.
- Analogies to the user's existing knowledge are encouraged and should be *linked* (e.g. the Agent Loop note links [[Reconciliation Loop]]).
- Use aliases for readable text: `[[AGENTS.md Format|AGENTS.md]]`, `[[TCP vs UDP|UDP]]`.
- After adding a note, add it to its MOC(s) and to the `## Related` section of 1–3 neighbors.
- Linking to a note that doesn't exist yet is fine when the concept deserves its own note (it's a visible TODO). Name it exactly as the future filename. Agents should use this sparingly and mention new unwritten links in their report.

## Writing style
- Concise, scannable, written for future-Gian: tables, short bullets, real commands.
- Explain jargon once and link it.
- Mark non-equivalence explicitly (`≈`), and call out renames ("formerly X").
- Opinions are fine but labeled ("(opinion)").
