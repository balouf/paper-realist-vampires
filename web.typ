//! Realist Vampire(s) Seeking Consenting Suicidal Person(s), extended version
//! (hal-05702926), web edition: one HTML page, same text as report.typ.
//! Compile with Typst 0.15.1, from this folder:
//!   typst compile --features html --format html web.typ web.html
#import "@preview/glossy:0.9.1": init-glossary
#import "web/web.typ": article, web-rules
#import "template.typ": content-rules
#import "meta.typ": title, authors, abstract, keywords, acronyms

#set document(author: authors.map(a => a.name), keywords: keywords)

#show: init-glossary.with(acronyms)
#show: content-rules
#show: web-rules
#set text(font: "New Computer Modern", size: 10pt)

#show: article.with(
  title: title,
  authors: authors.map(a => (
    name: a.name,
    orcid: a.orcid,
    affiliations: a.insts.map(i => i.name).join("; "),
  )),
  abstract: abstract,
  keywords: keywords,
  emails: false,
  links: (
    ([PDF], "report.pdf"),
    ([HAL], "https://hal.science/hal-05702926"),
  ),
)

#include "body.typ"
