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

## Installing Pandoc

Building the PDF also requires a LaTeX engine (Pandoc uses one, e.g.
`xelatex`, to typeset the PDF).

### Windows

- **Installer (recommended):** download the `.msi` from the
  [latest Pandoc release](https://github.com/jgm/pandoc/releases/latest)
  and run it.
- **winget:** `winget install --source winget --exact --id JohnMacFarlane.Pandoc`
- **Chocolatey:** `choco install pandoc`
- LaTeX engine: install [MiKTeX](https://miktex.org/download) (or
  `winget install MiKTeX.MiKTeX`) — it fetches missing LaTeX packages
  on demand the first time you build.

### macOS

- **Homebrew (recommended):** `brew install pandoc`
- **Installer:** download the `.pkg` from the
  [latest Pandoc release](https://github.com/jgm/pandoc/releases/latest)
  and run it.
- LaTeX engine: `brew install --cask mactex-no-gui` (full MacTeX) or
  `brew install --cask basictex` (smaller, may need
  `sudo tlmgr install <package>` for missing LaTeX packages later).

### Linux

- **Debian/Ubuntu:** `sudo apt install pandoc texlive-xetex`
- **Fedora:** `sudo dnf install pandoc texlive-xetex`
- **Arch:** `sudo pacman -S pandoc texlive-most`
- **Latest version (any distro):** download the `.deb`/`.rpm`/`.tar.gz`
  from the [latest Pandoc release](https://github.com/jgm/pandoc/releases/latest),
  e.g. `sudo dpkg -i pandoc-*-amd64.deb`

Verify with `pandoc --version` and `xelatex --version` after installing.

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
