//! Environments and rules of the paper, read by report.typ (PDF, LIPIcs layout)
//! and web.typ (HTML): theorem-like statements and proofs, `content-rules` (what
//! the paper says: numbering, supplements, references), applied by both editions,
//! and `pdf-rules` (how the PDF lays it out, on top of lipics_template.typ).

#let sans = "New Computer Modern Sans"
#let gray = rgb(31%, 31%, 33%)

#let _thm-head(supplement, number, name) = context if target() == "paged" {
  text(font: "DejaVu Sans Mono", fill: gray, sym.triangle.filled.r)
  h(0.3em)
  text(font: sans, weight: "bold")[#supplement#if number != none [ #number]]
  if name != none { text(font: sans)[ (#name)] }
  text(font: sans, weight: "bold")[.]
} else {
  let head = [#supplement#if number != none [ #number]#if name != none [ (#name)].]
  if number != none { strong(head) } else { emph(head) }
}

#let _thm-kind(kind, supplement, italic: true, numbered: true) = (body, name: none) => figure(
  block(width: 100%, breakable: true, above: 0.5em, below: 0.5em)[
    #set align(left)
    #_thm-head(supplement, if numbered { context counter(figure.where(kind: kind)).display() }, name)
    #if italic { emph(body) } else { body }
  ],
  kind: kind,
  supplement: supplement,
  numbering: if numbered { "1" },
)

#let theorem = _thm-kind("theorem", [Theorem])
#let lemma = _thm-kind("lemma", [Lemma])
#let proposition = _thm-kind("proposition", [Proposition])
#let corollary = _thm-kind("corollary", [Corollary])
#let definition = _thm-kind("definition", [Definition], italic: false)
#let example = _thm-kind("example", [Example], italic: false, numbered: false)

#let _statement = figure.where(kind: "theorem")
  .or(figure.where(kind: "lemma"))
  .or(figure.where(kind: "proposition"))
  .or(figure.where(kind: "corollary"))
  .or(figure.where(kind: "definition"))
  .or(figure.where(kind: "example"))

#let proof(body, of: none) = context if target() == "paged" {
  block(width: 100%, breakable: true, above: 0.5em, below: 0.5em)[
    #set align(left)
    #text(font: sans, fill: gray, weight: "bold")[Proof#if of != none [ of #of].]
    #body
    #h(1fr)
    #text(font: "DejaVu Sans Mono", fill: gray, sym.triangle.filled.l)
  ]
} else {
  html.elem("div", attrs: (class: "proof"), {
    html.elem("span", attrs: (class: "proof-head"), emph[Proof#if of != none [ of #of].])
    [ ]
    body
  })
}

#let _heading-numbering(..n) = {
  let parts = n.pos()
  if parts.len() <= 2 { numbering("1.1", ..parts) }
}

#let content-rules(body) = {
  set text(lang: "en")

  set heading(numbering: _heading-numbering)

  show figure.where(kind: table): set figure(supplement: [Table])
  show figure.where(kind: table): set figure.caption(position: top)

  set math.equation(numbering: "(1)")
  show ref: it => {
    let el = it.element
    if el != none and el.func() == math.equation {
      let n = numbering(
        el.numbering,
        ..counter(math.equation).at(el.location()),
      )
      link(el.location())[Eq.~#n]
    } else {
      it
    }
  }

  set std.bibliography(title: [References])

  body
}

#let pdf-rules(body) = {
  set heading(numbering: _heading-numbering)
  show heading.where(level: 3): it => {
    v(1.1em, weak: true)
    text(font: sans, weight: "bold")[#it.body.] + h(0.5em)
  }
  show heading.where(level: 4): it => {
    v(0.8em, weak: true)
    text(font: sans)[#it.body.] + h(0.5em)
  }

  show _statement: it => block(width: 100%, breakable: true, above: 1.1em, below: 1.1em, it.body)

  show figure.where(kind: image).or(figure.where(kind: table)): set block(above: 14pt, below: 14pt)

  show math.equation.where(block: true): set block(above: 10pt, below: 10pt)
  show math.equation.where(block: true): it => pad(left: 15pt, it)
  show math.equation.where(block: true): set align(left)

  body
}
