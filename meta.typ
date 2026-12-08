//! Front matter of "Realist Vampire(s) Seeking Consenting Suicidal Person(s)",
//! extended version (hal-05702926), read by report.typ and web.typ.

#let title = [Realist Vampire(s) Seeking\ Consenting Suicidal Person(s)]
#let title-running = [Realist Vampire(s) Seeking Consenting Suicidal Person(s)]

#let inst-swapcard = (
  name: "Swapcard Lab",
  addr: "Paris, France",
  email: "fabien@swapcard.com",
  url: none,
)
#let inst-lip6 = (
  name: "Sorbonne Université, CNRS, LIP6",
  addr: "F-75005 Paris, France",
  email: none,
  url: none,
)
#let authors = (
  (
    name: "Fabien Mathieu",
    orcid: "0000-0003-1362-0359",
    insts: (inst-swapcard, inst-lip6),
  ),
)

#let abstract = [
  Most people believe that the principal weaknesses of vampires are sunlight, wooden stakes in inconvenient places, and extortionate dentist bills. Most people are mistaken. Being creatures of undeniably aristocratic persuasion, vampires fear social humiliation above all. In particular, exhibiting symptoms of haematological indigestion (typically induced by an incompatible blood type) constitutes a social death sentence, occasionally followed by the literal kind.

  To preserve gastric decorum within the undead community, we study the _Ghoul Exchange Programme_, an online matching market in which vampires trade ghouls so as to align blood types. We model it as a stochastic matching problem, prove that no policy can stabilise it under a natural symmetry condition on arrivals (called _mirror invariance_), and analyse two ways to recover stability: admitting human volunteers, or tolerating a bounded discard rate. Both yield a trade-off between delay and waste.

  Our framework maps onto Kidney Exchange Programmes: volunteers become deceased donors, discard becomes wait-list mortality, and any reward-maximising policy is revealed to carry an implicit valuation of patient outcomes, with consequences ranging from the inequitable to the disturbing.
]

#let keywords = (
  "Online stochastic matching",
  "Stability",
  "Impossibility result",
  "Kidney exchange",
  "Vampires",
)

#let ccs-desc = [Mathematics of computing $->$ Queueing theory; Theory of computation $->$ Random walks and Markov chains; Theory of computation $->$ Online algorithms]

#let acronyms = (
  GEP: "Ghoul Exchange Programme",
  KEP: "Kidney Exchange Programme",
  VG: "Vampire-Ghoul pair",
  QALE: "Quality-Adjusted Life Expectancy",
)
