# Documentation conventions

This repo's documentation rules. The shared conventions are the `check-docs` skill,
which reads this file first and follows it where the two differ.

## Doc map

Each document and the one type it is:

| File                                   | Type      |
| -------------------------------------- | --------- |
| `README.md`                            | how-to    |
| `AGENTS.md`                            | reference |
| `.agents/commit_conventions.md`        | reference |
| `.agents/documentation_conventions.md` | reference |

## Where things go

- **`docs/`**: none.
- **`.agents/`**: `commit_conventions.md` (types and the check per commit),
  `documentation_conventions.md` (this file).

## Exceptions

- **Repo name.** `solar-cooker-uhasselt.github.io` is the name GitHub requires for the
  organization's Pages site.
- **`.nojekyll`.** The name GitHub Pages looks for to serve the files as they are.

## Check

Every relative link in the repo's own Markdown resolves: the fallback link check in the
`check-docs` skill.
