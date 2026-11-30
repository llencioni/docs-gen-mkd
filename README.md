# docs-gen-mkd

Example project: an embedded software architecture document built entirely
from Markdown and converted to PDF with [Pandoc](https://pandoc.org) — no
Word document involved.

## Layout

```
docs/
  01-title.md                     # title page + index
  02-application-architecture.md  # app-layer diagram (PlantUML-generated)
  03-bsp-architecture.md          # BSP diagram (plain PNG) + text
  diagrams/*.puml                 # PlantUML sources
  images/*.png                    # rendered diagrams, embedded in the .md files
  output/embedded-architecture.pdf  # build output (git-ignored)
build.sh                          # pandoc build command
```

## Build

Requirements: `pandoc`, a LaTeX engine (e.g. `xelatex` from MacTeX/TeX Live).

```sh
./build.sh
```

To also regenerate the PNGs from the `.puml` sources (requires Java and a
[plantuml.jar](https://github.com/plantuml/plantuml/releases)):

```sh
PLANTUML_JAR=/path/to/plantuml.jar ./build.sh --regen-diagrams
```

Output: `docs/output/embedded-architecture.pdf`.
