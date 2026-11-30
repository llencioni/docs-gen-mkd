---
title: "Embedded Software Architecture"
subtitle: "Example Document Set — Markdown to PDF, No Word Required"
author: "Luiz Lencioni"
date: \today
---

\newpage

# Embedded Software Architecture

**Example project:** this document is generated entirely from plain Markdown
files and converted to PDF with [Pandoc](https://pandoc.org) — no Microsoft
Word, no manual copy-pasting of diagrams or screenshots into a `.docx`.

Diagrams are either generated from text-based diagram-as-code sources
(PlantUML) or embedded directly as image files, then pulled together by a
single build command.

## How this document is built

```
docs/01-title.md                      <- this file
docs/02-application-architecture.md   <- PlantUML diagram
docs/03-bsp-architecture.md           <- PNG image
        |
        v
      pandoc
        |
        v
docs/output/embedded-architecture.pdf
```

See `build.sh` in the project root for the exact Pandoc command used.

## Index

1. [Application Software Architecture](#application-software-architecture)
2. [BSP Software Architecture](#bsp-software-architecture)

\newpage
