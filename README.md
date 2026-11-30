# docs-gen-mkd

Example project: an embedded software architecture document built entirely
from Markdown and converted to PDF with [Pandoc](https://pandoc.org) — no
Microsoft Word, no manual copy-pasting of diagrams or screenshots into a
`.docx`.

Diagrams are either generated from text-based diagram-as-code sources
(PlantUML) or embedded directly as image files, then pulled together by a
single build command:

```
docs/01-title.md                      <- title page + index
docs/02-application-architecture.md   <- PlantUML diagram
docs/03-bsp-architecture.md           <- PNG image
        |
        v
      pandoc
        |
        v
docs/output/embedded-architecture.pdf
```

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
PLANTUML_JAR=/tmp/tools/plantuml.jar ./build.sh --regen-diagrams
```

Output: `docs/output/embedded-architecture.pdf`.
