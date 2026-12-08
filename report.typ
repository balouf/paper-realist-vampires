//! Realist Vampire(s) Seeking Consenting Suicidal Person(s), extended version
//! (hal-05702926), LIPIcs layout.
//! Compile with Typst 0.15.1, from this folder:
//!   typst compile --font-path fonts report.typ
#import "@preview/glossy:0.9.1": init-glossary
#import "lipics_template.typ": para-lipics
#import "template.typ": content-rules, pdf-rules
#import "meta.typ": title, title-running, authors, abstract, keywords, ccs-desc, acronyms

#set document(title: title, author: authors.map(a => a.name), keywords: keywords)

#let lipics-authors = authors.map(a => {
  let emails = a.insts.map(i => i.email).filter(e => e != none)
  (
    name: a.name,
    orcid: a.orcid,
    affiliations: a.insts.map(i => [#i.name, #i.addr]).join(linebreak()),
  ) + if emails.len() > 0 { (email: emails.first()) } else { (:) }
})
#let author-running = authors.map(a => {
  let parts = a.name.split(" ")
  parts.first().first() + ". " + parts.last()
}).join(", ")

#show: init-glossary.with(acronyms)
#show: content-rules
#show: para-lipics.with(
  title: title,
  title-running: title-running,
  authors: lipics-authors,
  author-running: author-running,
  abstract: abstract,
  keywords: keywords.join(", "),
  ccs-desc: ccs-desc,
  hide-lipics: true,
  two-sided: false,
)
#show: pdf-rules

#include "body.typ"
