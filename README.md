# Realist Vampire(s) Seeking Consenting Suicidal Person(s)

Sources of the extended version of the paper
([hal-05702926](https://hal.science/hal-05702926)), by Fabien Mathieu, and of its
companion notebook. A preliminary version appeared in the proceedings of SAGT 2026
(Springer LNCS,
[doi:10.1007/978-3-032-38782-0_18](https://doi.org/10.1007/978-3-032-38782-0_18)); its
text is not kept here.

- **Read the paper**: [web edition, PDF and notebook](https://balouf.github.io/stochastic_matching/papers/vampires/)
  in the documentation of [stochastic_matching](https://github.com/balouf/stochastic_matching),
  the Python package the paper relies on. The
  [mini-site of this repository](https://balouf.github.io/paper-realist-vampires/) holds the
  same pages, built from the latest commit.
- **Versions**: the tag `vN` holds the sources of the version N of the HAL deposit;
  its [release](https://github.com/balouf/paper-realist-vampires/releases) carries the PDF,
  a bundle of the pages and their SHA-256 sums. The tags start at `v2`: version 1
  of the deposit is the same text in the LNCS layout, made before this repository.
  `v3` updates the companion notebook; the HAL deposit stays at version 2.

## Build the paper

With [Typst](https://typst.app) 0.15.1:

```bash
typst compile --font-path fonts report.typ
typst compile --features html --format html web.typ web.html
```

`report.typ` (PDF, LIPIcs layout) and `web.typ` (one HTML page) read the same text:
`meta.typ` (title, author, abstract) and `body.typ` (sections, references,
appendix). `template.typ` holds the environments and the rules of the paper: those
of its content, shared by both editions, and those of the PDF.

Two layouts are vendored: `lipics_template.typ`, a patched copy of the Typst package
[para-lipics](https://typst.app/universe/package/para-lipics/) 0.1.3 (with
`unsrturl.csl`, `fonts/` and `assets/`), and `web/`, the web layer of
[paper-helper](https://github.com/balouf/paper-helper), version 0.5.0.

`paper-helper build` makes everything the mini-site shows (PDF, web edition,
notebook, home page) from `paper.toml`; `.github/workflows/paper.yml` runs it at
each push.

## Run the notebook

`notebooks/realist_vampires.ipynb` holds the numerical analyses and the simulations
of the paper, with the outputs the author stored: each simulation processes
10<sup>9</sup> arrivals, so a full run is long. `uv.lock` pins its environment
(Python 3.13, stochastic-matching 0.4.0, the versions of 2026-07-20):

```bash
uv run jupyter lab notebooks/realist_vampires.ipynb
```

The compatibility graphs are interactive: they show once the notebook is executed,
and on the pages above. The blood type distribution is read from Wikipedia when the
notebook runs, so later runs may give slightly different numbers.

## Origin

Each commit is a snapshot of the author's working repository, made by
`paper-helper publish`; its message names the commit it comes from. Remarks and
corrections are welcome as issues.

## License

Text, figures and notebook: [CC BY 4.0](LICENSE). `web/` and `lipics_template.typ`:
MIT (paper-helper, para-lipics). `fonts/`: GUST Font License. `assets/`: see its
README.
