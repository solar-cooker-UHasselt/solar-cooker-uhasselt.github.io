# Commit conventions

This repo's commit rules. The shared procedure is the `propose-commit` skill, which
reads this file first and follows it where the two differ.

## Check

Every commit leaves the page formatted and every board link and image resolving:

```bash
just check
```

It runs Prettier's check on `index.html` and `style.css`, then fetches every link and
image on the page. A new board's link only resolves once its board page is on GitHub
Pages.

## Types

Choose by the change's *nature*, not by copying past messages.

| Type    | When to use                                                      |
| ------- | ---------------------------------------------------------------- |
| `feat`  | A new board card or section on the page                          |
| `fix`   | A broken link or image, a wrong description, a layout bug        |
| `style` | Formatting / whitespace only, no visible change                  |
| `docs`  | README                                                           |
| `chore` | `.gitignore`, `.nojekyll`, the justfile, CODEOWNERS, agent files |

## Scope

Not used: the site is one page and its stylesheet.

## Rules

- Breaking changes: never marked. The site has no versions, but the board repos and the
  org profile link to it, so keep its URL and the board page links stable.
- A board card is added only once that board's page is on GitHub Pages (the comment
  above the grid in `index.html`).

## Well-formed examples

```
feat: add the BME680 board
fix: point the microSD card at its render
chore: serve the site without Jekyll
```
