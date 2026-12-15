# tlm-booklet

Traditional Latin Mass booklets, set with LuaLaTeX and GregorioTeX. The Mass currently in the tree is the third Mass of Christmas Day, *In Nativitate Domini*, according to the 1962 rubrics.

`main.tex` is the A5 booklet. `booklet.tex` imposes those pages two-up on A4 landscape for duplex printing on the short edge.

## Requirements

- LuaLaTeX and `latexmk`
- [GregorioTeX](https://gregorio-project.github.io/) (`gregoriotex`, with autocompile)
- [EB Garamond](https://github.com/octaviopardo/EBGaramond)

## Build

```sh
cp .env.example .env
```

Set `NAME` in `.env` to the PDF job name. `booklet.tex` reads that name through `name.lua` and includes `NAME.pdf`.

```sh
make pdf       # NAME.pdf
make booklet   # NAME.pdf, then NAME-booklet.pdf
```

`.env` is local and is not committed. Build products (PDFs, LaTeX auxiliaries, and Gregorio’s `tmp-gre/`) are ignored.

## Layout

- `sections/` — ordinary and propers
- `chants/` — `.gabc` scores and the wrappers that call `\gregorioscore`
- `graphics/` — images used in the booklet
