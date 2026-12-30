# Realist Vampire(s) Seeking Consenting Suicidal Person(s)

*Realist Vampire(s) Seeking Consenting Suicidal Person(s)*, by Fabien Mathieu. Extended version, 2026, [hal-05702926](https://hal.science/hal-05702926). A preliminary version appeared in the proceedings of the 19th International Symposium on Algorithmic Game Theory (SAGT 2026), Springer LNCS, [doi:10.1007/978-3-032-38782-0_18](https://doi.org/10.1007/978-3-032-38782-0_18).

- <a href="report.pdf">PDF</a>, in the LIPIcs layout. The first version of the HAL deposit, [hal-05702926v1](https://hal.science/hal-05702926v1), has the same text in the LNCS layout.
- {doc}`Web edition <report>`: the full text, appendix included, with links between statements, equations and references.
- {doc}`Companion notebook <realist_vampires>`: the numerical analyses and simulations of the paper, with the Python package [stochastic-matching](https://balouf.github.io/stochastic_matching/).
- Sources of the paper and of the notebook: [balouf/paper-realist-vampires](https://github.com/balouf/paper-realist-vampires).

## Abstract

Most people believe that the principal weaknesses of vampires are sunlight, wooden stakes in inconvenient places, and extortionate dentist bills. Most people are mistaken. Being creatures of undeniably aristocratic persuasion, vampires fear social humiliation above all. In particular, exhibiting symptoms of haematological indigestion (typically induced by an incompatible blood type) constitutes a social death sentence, occasionally followed by the literal kind.

To preserve gastric decorum within the undead community, we study the *Ghoul Exchange Programme*, an online matching market in which vampires trade ghouls so as to align blood types. We model it as a stochastic matching problem, prove that no policy can stabilise it under a natural symmetry condition on arrivals (called *mirror invariance*), and analyse two ways to recover stability: admitting human volunteers, or tolerating a bounded discard rate. Both yield a trade-off between delay and waste.

Our framework maps onto Kidney Exchange Programmes: volunteers become deceased donors, discard becomes wait-list mortality, and any reward-maximising policy is revealed to carry an implicit valuation of patient outcomes, with consequences ranging from the inequitable to the disturbing.

:::{toctree}
:hidden:

Web edition <report>
Companion notebook <realist_vampires>
:::
