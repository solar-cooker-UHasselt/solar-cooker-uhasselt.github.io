# AGENTS.md

Guidance for AI coding agents working in this repository. `CLAUDE.md` is a symlink to
this file.

Make sure to also read [`README.md`](README.md) for the human-facing docs.

## Project overview

The overview of the UHasselt solar cooker testing station: one static HTML page with a
card per board, each linking that board's page (3D renders, schematic, interactive
BOM), then the firmware and the previous version. Plain HTML and CSS, no build step and no JavaScript, served by GitHub Pages from
`main` at <https://solar-cooker-uhasselt.github.io/>.

The board pages themselves are not here: each board repo publishes its own, through
[kicad-ci](https://github.com/solar-cooker-UHasselt/kicad-ci).

## Repository map

```
index.html            # the page: one card per board, the firmware, the previous version
style.css             # its styles, the look of the board pages
images/               # the UHasselt logo and the photo of the previous version
.nojekyll             # serve the files as they are, without Jekyll
justfile              # format and link checks, open the page
.github/CODEOWNERS    # who approves pull requests
.agents/              # commit and documentation conventions
```

## Where things live

| To change…                        | Edit                                            |
| --------------------------------- | ----------------------------------------------- |
| A board card (links, badge, text) | `index.html`                                    |
| Colours, layout, the card grid    | `style.css`                                     |
| What a board page shows           | the `kicad-ci` repo, not here                   |
| The org profile on GitHub         | `profile/README.md` in the org's `.github` repo |

## Setup

Nothing to install. `just open` opens the page in a browser. The checks need just, Node
(`npx`) and curl.

## Checks

```bash
just check   # Prettier formatting and every link and render on the page, must pass
just fmt     # format the page and stylesheet
```

No CI runs on this repo, so `just check` is the only gate.

Before finishing, re-read the diff and check it follows existing patterns, is minimal
(nothing unrelated touched), and passes the checks above. (Our convention.)

## Code style

- Formatted with Prettier 3, its defaults: `just fmt`.
- A new board copies an existing `<article>` in the grid: the board page link, its
  `<board>-render-top.png` with an `alt` text, the ERC/DRC badge and a one-line
  description. The files are on the board page. The testing station uses
  `<article class="main">`.
- A link to a file or to GitHub opens in a new tab (`target="_blank"`), a board page does
  not. `just check` does not check the files in `images/`.

## Security

- No secrets, no scripts. Never commit `tmp/`. `.gitignore` covers it.

## Commit & PR guidelines

**Never commit. Propose the message only**, and the maintainer reviews and commits
manually. Do not run `git commit` / `git push` / `git add` unless explicitly told to.
(Our convention.)

Use the `propose-commit` skill: Conventional Commits, one concern per commit, the
message handed over in `tmp/`. This repo's types and check:
[.agents/commit_conventions.md](.agents/commit_conventions.md). **Never use em dashes or
semicolons** in commit messages or any written output. (Our convention.)

Pull requests follow the org's
[CONTRIBUTING.md](https://github.com/solar-cooker-UHasselt/.github/blob/main/.github/CONTRIBUTING.md),
enforced by the org's
[rulesets](https://github.com/solar-cooker-UHasselt/.github/tree/main/rulesets).

## Documentation

Use the `check-docs` skill when writing or reshaping a README or an agent file: one
Diátaxis type per file, the README shape, naming. This repo's doc map, exceptions and
link check: [.agents/documentation_conventions.md](.agents/documentation_conventions.md).
(Our convention.)

## Deployment

- GitHub Pages serves `main` from the repo root (legacy build, no workflow). A push to
  `main` is live within a minute or two. Pull requests never publish.

## References

- agents.md spec: <https://agents.md/>
- GitHub Pages: <https://docs.github.com/en/pages>
