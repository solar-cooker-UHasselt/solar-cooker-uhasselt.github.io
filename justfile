set shell := ["bash", "-euo", "pipefail", "-c"]

opener := if os() == "macos" { "open" } else { "xdg-open" }

# List the recipes
[private]
default:
    @just --list

# Check that the page and stylesheet are formatted with Prettier
[private]
fmt-check:
    npx --yes prettier@3 --check index.html style.css

# Check that every board link and render on the page resolves
[private]
links:
    @grep -oE '(href|src)="https[^"]+"' index.html | cut -d'"' -f2 | sort -u | \
        while read -r u; do curl -sfIo /dev/null "$u" || { echo "broken: $u" >&2; exit 1; }; done

# Check formatting and links
check: fmt-check links

# Format the page and stylesheet with Prettier
fmt:
    npx --yes prettier@3 --write index.html style.css

# Open the page in the browser
open:
    {{ opener }} index.html
