# solar-cooker-uhasselt.github.io

The board overview of the [solar cooker](https://github.com/solar-cooker-UHasselt)
testing station: a card per board, each opening that board's page with 3D renders,
schematic, board layers and the interactive BOM.

<https://solar-cooker-uhasselt.github.io/>

## Usage

The site is `index.html` and `style.css`, with no build step. GitHub Pages publishes
`main`.

To add a board, copy a `<a class="board">` card in `index.html` and point it at the new
board page, once that page is on GitHub Pages. Before committing, format the files and
check that every link and render resolves, with [just](https://just.systems), Node and
curl:

```bash
just fmt
just check
```

`just open` opens the page in a browser.

## Contributing

Branches, pull requests, approval and commits work as in every repo of the org, see
[CONTRIBUTING.md](https://github.com/solar-cooker-UHasselt/.github/blob/main/.github/CONTRIBUTING.md).
Types and the check for commits are in
[.agents/commit_conventions.md](.agents/commit_conventions.md).
