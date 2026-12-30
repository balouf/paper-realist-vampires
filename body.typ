//! Body of "Realist Vampire(s) Seeking Consenting Suicidal Person(s)", shared by
//! report.typ (PDF) and web.typ (HTML): everything after the front matter, references
//! and appendix included. An included file does not see the definitions of the file
//! that includes it, hence the imports below.
#import "template.typ": (
  theorem, proof, definition, proposition, lemma, corollary, example,
)
#import "@preview/cetz:0.4.2"
#import "@preview/cetz-plot:0.1.3"
#import "@preview/fletcher:0.5.8"
#import "@preview/subpar:0.2.2"

#import "data/humans_data.typ": (
  helpless-data as humans-helpless,
  swinger-data as humans-swinger,
  human-data as humans-human,
  autarkic-data as humans-autarkic,
  color-helpless, color-swinger, color-human, color-autarkic,
)
#import "data/waste_data.typ": (
  helpless-data as waste-helpless,
  swinger-data as waste-swinger,
  autarkic-data as waste-autarkic,
)

#let RR = $bb(R)$
#let NN = $bb(N)$
#let ZZ = $bb(Z)$
#let Rp = $RR_(>0)$
#let Rnn = $RR_(>=0)$
#let MM = $cal(M)$

#let floatify(fig) = place(
  top,
  scope: "parent",
  float: true, [
    #fig
  ]
)

= Introduction <sec:intro>

== Motivation

The transformation of a human into a vampire has been exhaustively described in the literature~@stocker @terry @protectorate @carmilla @rice.
Yet one rather neglected fact remains: even fully drained of its
original blood, a vampiric body retains some characteristics of its former
blood type, a phenomenon we call "memory of blood", in analogy with the notorious and undisputed ``memory of water''~@water1 @water2. Counter-intuitive as it
seems, it is thus perfectly meaningful to speak of a vampire's blood type.

This memory manifests itself through an extremely strong digestive
intolerance, called _acute haemolytic feeding reaction_, whenever the blood
type consumed is incompatible with the vampire's own type~@panch2019hemolytic.
For instance, a vampire with type $A^-$ can safely feed on $O^-$ and $A^-$
victims, but will react rather dramatically to any victim carrying a $B$
antigen or a positive Rhesus factor.

Haemolytic reaction has become a real problem because of the rather precise
ritual that is vampiric alimentation: having selected a prospective victim,
the vampire hypnotises it into a state of docile subservience. By a slight
abuse of notation, such a hypnotised human is termed a _ghoul_. Each ghoul
may nourish only one vampire (not necessarily its creator). Like an opened
bottle of fine claret, however, a ghoul should be consumed promptly or
unceremoniously discarded. Further complications arise from a critical
etiquette constraint: a vampire cannot inquire after a human's blood type
_prior_ to hypnosis, such an inquiry being considered vulgar,
bordering on a _faute de goût_. Consequently, vampires frequently find
themselves burdened with ghouls unsuitable for personal consumption.

The vampiric society, having spotted a potentially explosive problem, has long sought a solution. The obvious one is to establish a @GEP, where vampires can trade ghouls to find compatible matches.
Thanks to the programme, Count X ($A^+$) no longer needs to endure the social horror of his $B^-$ ghoul whilst Baroness Y ($A B^-$) bemoans her $O^+$ surplus (cf. @fig:ghoul-exchange). For a modest inscription fee, members can exchange ghouls civilly, resolving supply-demand imbalances with algorithmic precision.
However, the design of such a programme is non-trivial, as it must ensure stability to prevent queues of unmatched ghouls from growing indefinitely#footnote[Which would pose housing issues.], while respecting the delicate social norms of the undead community.

#let v_node = (fill: rgb(255, 200, 200), corner-radius: 5pt)
#let g_node = (fill: rgb(200, 200, 255), corner-radius: 5pt)
#let ko_edge = (stroke: (paint: red, dash: "dashed", thickness: 1.5pt))
#let ok_edge = (stroke: (paint: green.darken(20%), thickness: 1.5pt), marks: (none, "|>"))

#figure(
  {
    import fletcher: diagram, node, edge
    diagram(
      node-stroke: 0.5pt,
      spacing: (1.6cm, .61cm),
      node((0, 0), [Count X ($A^+$)], ..v_node),
      node((2, 0), [Baroness Y ($A B^-$)], ..v_node),
      node((0, 2), [X's ghoul ($B^-$)], ..g_node),
      node((2, 2), [Y's ghoul ($O^+$)], ..g_node),
      edge((0, 0), (0, 2), ..ko_edge),
      edge((2, 0), (2, 2), ..ko_edge),
      edge((0, 0), (2, 2), ..ok_edge),
      edge((2, 0), (0, 2), ..ok_edge),
    )
  },
  caption: [The _ @GEP _ in action: red dashed lines indicate initial incompatibilities; green solid lines show successful feedings post-exchange.],
) <fig:ghoul-exchange>

== @GEP:long vs @KEP:long <sec:gep-vs-kep>

The matching problem we study is structurally identical to a @KEP~@kidney @B21 restricted to ABO+Rh blood-type compatibility. A vampire-ghoul pair, the vampire in the role of a recipient and the ghoul in that of a donor, plays the role of a (recipient, donor) pair: the recipient is incompatible with their own donor and seeks a partner pair whose ghoul the first vampire can feed on and whose vampire can feed on the first ghoul. Pairwise exchange in the @KEP and ghoul swap in the @GEP describe the same algorithmic object.

The vampiric framing is more than stylistic. First, it follows a long tradition of using fictional settings to explore algorithmic problems, initiated by the original _stable marriage_ problem~@galeShapley1962.
Working in the vampiric setting, we set aside the elements of the medical setting that would obscure the model without changing its essence: clinical compatibility beyond ABO+Rh (HLA, crossmatch tests, immunisation), surgical scheduling, the time pressure of patient deterioration, and the consent of all parties. What remains is what matters algorithmically: a compatibility graph derived from marker-set inclusion, stochastic arrival of pairs, and a matching policy with no foresight. The marker count is also reduced for ease of explanation, since a real @KEP can involve many more markers (see for example @blood), but our structural results extend without change to any marker count.

Second, the vampiric setting allows us to explore theoretical results that would risk trivialising real human suffering in a strictly @KEP framing: any allocation policy implicitly orders patient types, and fairness in a stochastic matching market becomes a choice between competing inequities. Vampires, creatures of fiction, seldom protest these conclusions; humans rightly might. We return to these questions in @sec:discussion.

== Contributions

This article studies the design of the @GEP:both from the perspective of online stochastic matching. We make three main contributions.

First, we partition vampire-ghoul pairs into three categories defined by the inclusion relations between their blood-type marker sets: _autarkic_ (vampires that can feed directly on their ghoul), _helpless_ (those whose ghoul carries strictly more markers), and _swinger_ (those who could benefit from an exchange). @thm:instable, our main result, then states that under _mirror invariance_ of the arrival distribution, a natural symmetry condition that holds whenever donors and recipients are drawn from a common population, and provided that the population contains at least one non-autarkic type, no matching policy stabilises the @GEP.
The result persists when compatible hyperedges (_food orgies_) are permitted.

Second, we propose two strategies that recover stability. The first introduces universal _volunteer humans_, who break mirror invariance. The second, called _$k$-filtering_, relaxes compatibility above a queue-length threshold. Both exhibit the same qualitative delay/waste trade-off observed in~@comte:hal-03502084.

Third, in @sec:discussion, we translate our results to real-life @KEP: humans correspond to deceased donors, $k$-filtering to bounded wait-list mortality. We discuss the algorithmic similarities, the ethical specificities, and the implicit valuation of patient outcomes that any reward-maximising policy carries.

All results are grounded in theory and supported by extensive simulations#footnote[Approval for large-scale clinical trials was unfortunately not granted.], available in an accompanying notebook. This is the extended version#footnote[A preliminary version appeared in the Proceedings of the 19th International Symposium on Algorithmic Game Theory (SAGT 2026), Springer LNCS, #link("https://doi.org/10.1007/978-3-032-38782-0_18")[doi:10.1007/978-3-032-38782-0\_18].]: it includes the full proof of @thm:instable in the appendix and the marker-count derivations.

== Roadmap

The remainder of the paper is organised as follows.
@sec:model is a self-contained background recap about online stochastic matching.
It contains no original result.
@sec:graphs presents the adaptation of the model
to the Ghoul Exchange Programme. @sec:instability shows a general impossibility
result, which is circumvented in @sec:stability. @sec:discussion bridges GEP and KEP. @sec:conclusion concludes.

= Online Stochastic Matching <sec:model>

Our journey towards vampiric gastric well-being begins with a brief review of online stochastic matching, whose stability hinges on three ingredients: a compatibility graph, arrival rates, and a matching policy.

== Model

An online stochastic matching model consists of items arriving at random
instants to be matched with other items. Matching may occur immediately upon
arrival or following a period of queueing. Formally, a matching model is
defined by a triple $(G, lambda, phi)$.

The graph $G=(V,E)$, with $|V|=n$ and $|E|=m$, is the _compatibility graph_.
Nodes of $V$ represent item types. An edge $e in E$ is a non-empty multiset
of nodes, and performing the match $e$ removes from the queues one item of
each node in $e$, counted with multiplicity. A _simple edge_ is a set of two
distinct nodes; a _self-loop_ is the singleton ${v}$, matching one item of type $v$ with itself; a _hyperedge_ is any edge on three or more nodes, where
a node may occur several times. $G$ is a _simple graph_ when all its edges
are simple. We assume every node belongs to at least one edge. Unless
otherwise stated, only simple edges and self-loops are considered.

The vector $lambda in #Rp^n$ represents _arrival rates_ per type, with each
type typically following an independent Poisson process. Only types with a
positive arrival rate actually participate in the model.

The _matching policy_ $phi$ is the algorithm that determines which matches
are executed. It is invoked upon each arrival and performs at most one match
per call#footnote[For most reasonable policies, multiple matches per call
offer no advantage.], with unmatched items remaining in queue.

One central property of matching models is stability, which states that the
number of items waiting in the system will not explode with time. Formally,
a model $(G,lambda,phi)$ is _stable_ if its evolution forms a positive
recurrent Markov chain (ensuring that long-run averages such as matching
rates per edge are well-defined). A _matching problem_ $(G,lambda)$ is
_stabilisable_ if some policy $phi$ stabilises it. Other metrics of interest include delay
(related to queue length by Little's law) and matching quality (via edge
utilities). In simulations, we will use the measured average queue size as
a proxy for both stability and delay.

== Main Stability Results

Let $A=(a_(i, j)) in NN^(n times m)$ be the incidence matrix of $G$, where
$a_(i,j)$ indicates whether node $i$ is an endpoint of edge $j$ (possibly
with multiplicity if $j$ is a hyperedge). Under stability, the matches per
edge and unit of time define a _matching rate_ $mu in Rnn^m$. The arrival
rates $lambda$, matching rates $mu$, and incidence matrix $A$ are then
linked by a _conservation equation_:
$ lambda = A mu. $ <eq:conservation>
Note that $A$ defines a linear map from $RR^m$ (edge space) to $RR^n$ (node
space). This map may be _surjective_, _injective_, _bijective_, or none of
these. For simple graphs, the surjectivity of $A$ is equivalent to the
absence of bipartite connected components in $G$.

Remarkably, stability is entirely characterised by @eq:conservation and the
surjectivity of a submatrix of $A$.

#theorem(name: [@comte:hal-03502084 @hyperstab])[A matching problem $(G,lambda)$ is stabilisable if and
  only if @eq:conservation admits a non-negative solution $mu in Rnn^m$ such
  that the restriction of $A$ to the support of $mu$ is surjective.
] <thm:stable>

When stabilisability is established, an effective policy must be identified.
For simple graphs, _longest queue first_ stabilises any stabilisable
problem~@MM16, so @thm:stable is an exact criterion. For general structures
with hyperedges and self-loops, a universal _virtual queue_ policy attains
the same characterisation~@hyperstab. We stress that our impossibility
result (@thm:instable) does _not_ rely on this general sufficiency: its
hyperedge case is a direct compatibility-score argument (@sec:instability).
The sufficiency direction is invoked only to certify the recovered stability
of @sec:stability, where self-loops are added to the compatibility structure.

== Related Work

Online stochastic matching emerged from the study of bipartite models.
Caldentey, Kaplan, and Weiss~@CKW09 introduced the first-come-first-served
infinite bipartite matching model, and Bušić, Gupta, and Mairesse~@BGM13
established stability conditions in the bipartite case. Mairesse and
Moyal~@MM16 extended the stability analysis to non-bipartite graphs. The
general theory, including the polytope perspective underlying @thm:stable
and the universal policies mentioned above, is developed
in~@comte:hal-03502084.

Beyond stability, a complementary line of research investigates matching
quality. Gurvich and Ward~@GW14 study the dynamic control of matching
queues with an emphasis on reward optimisation, and Kerimov, Ashlagi, and
Gurvich~@KAG24 characterise constant-regret policies in dynamic matching.
The delay/quality trade-off explored in @sec:stability belongs to this
family; a formal framework for quantifying such trade-offs is provided
by~@comte:hal-03502084 (Sections 6 and 7).

Online stochastic matching arises in any domain where agents arrive over
time and must be paired subject to compatibility constraints. The most
extensively studied such domain is that of Kidney Exchange
Programmes~@B21 @kidney, where donor-recipient pairs queue for compatible
organ transplants.

= The Ghoul Exchange Programme <sec:graphs>

We now specialise the online stochastic matching model to the Ghoul Exchange
Programme by introducing _vampire-ghoul pairs_ (VGs). Each VG is characterised
by an ordered pair of blood types, using the notation $T_1 \/ T_2$: the
vampire's type $T_1$ (left) and the ghoul's type $T_2$ (right). For instance,
$A^+ \/ B^-$ represents an $A^+$ vampire and their $B^-$ ghoul.

For notational convenience, we refer to the antigens A, B, and the Rh factor
$+$ as _markers_#footnote[Medical terminology distinguishes antigens and
factors, but this is gastronomically irrelevant.]. More generally,
a system with $k$ binary markers yields $2^k$ blood types and $2^(2k)$ VG
types; real-world transfusion compatibility involves considerably more
markers~@blood. Our results apply to any marker system, but we focus on the
$A B O$+Rh system ($k=3$, marker set $#MM = {A, B, +}$), and write
$M(T) subset.eq #MM$ for the marker set of blood type $T$. A vampire of type
$T_V$ can safely feed on a ghoul of type $T_G$ if and only if
$M(T_G) subset.eq M(T_V)$.

== Vampire-Ghoul Compatibility Graph

There are $2^3=8$ possible blood types, yielding $8^2=64$ distinct VG types.
Among the VG types, 8 are _symmetric_, i.e. vampire and ghoul share identical
blood types. Two VG types are _compatible_ if each vampire can feed on the
opposing ghoul, as illustrated by @fig:ghoul-exchange. Notably, type
$T_1 \/ T_2$ is always compatible with its mirror type $T_2 \/ T_1$. This
definition extends to hyperedges: a _compatible_ hyperedge admits a
compatible perfect matching between involved vampires and ghouls.

VG types partition into three categories according to the inclusion relation
between $M(T_V)$ and $M(T_G)$:

/ Autarkic\: $M(T_G) subset.eq M(T_V)$: The vampire can feed directly on
  their ghoul. Example: $A B^- \/ A^-$, since ${A} subset.eq {A,B}$.
/ Helpless\: $M(T_V) subset.neq M(T_G)$: The ghoul carries all the vampire's
  markers and at least one additional marker. Example: $A^+ \/ A B^+$, since
  ${A,+} subset.neq {A,B,+}$.
/ Swinger\: $M(T_V) parallel M(T_G)$: The vampire and the ghoul have
  incomparable marker sets. Example: $A^+ \/ B^+$, since ${A, +}$ and
  ${B, +}$ are incomparable (neither can feed on the other).

These categories satisfy the following properties.
The mirror of a non-symmetric autarkic is helpless, and conversely.
Crucially, a helpless type is compatible _only_ with autarkics: if
$v=T_V \/ T_G$ is helpless and compatible with $v'=T_V' \/ T_G'$, it implies that $M(T_G') subset.eq M(T_V) subset.neq M(T_G) subset.eq M(T_V')$, showing that $v'$ is autarkic.
Conversely, every swinger is compatible with at least one
other swinger (its mirror, which is a distinct swinger type since swingers
are never symmetric).

The category names emphasise the attitude towards the @GEP:
autarkics lack natural incentive to participate;
helpless VGs would starve without autarkic participation;
swingers are the main supporters of the programme, as they both can and must benefit from the exchanges.

Among the 64 VG types, 27 are autarkic, 19 are helpless, and 18 are swingers.
@fig:swingers illustrates the swinger subgraph of the compatibility
graph.

#let pol(r, a) = (r * calc.cos(a), r * calc.sin(a))
#let r1 = 1cm
#let r2 = 2cm
#let r3 = 3cm

#let vg_nodes = (
  (r1, 0deg, "A+", "B-"),
  (r1, 120deg, "AB-", "O+"),
  (r1, 240deg, "B+", "A-"),
  (r2, 40deg, "B-", "O+"),
  (r2, 80deg, "O+", "B-"),
  (r2, 160deg, "O+", "A-"),
  (r2, 200deg, "A-", "O+"),
  (r2, 320deg, "B-", "A-"),
  (r2, 280deg, "A-", "B-"),
  (r3, 0deg, "B-", "A+"),
  (r3, 120deg, "O+", "AB-"),
  (r3, 240deg, "A-", "B+"),
  (r3, 30deg, "AB-", "A+"),
  (r3, 90deg, "A+", "AB-"),
  (r3, 150deg, "B+", "AB-"),
  (r3, 210deg, "AB-", "B+"),
  (r3, 270deg, "A+", "B+"),
  (r3, 330deg, "B+", "A+"),
)

#let sym_edges = (
  ("A+", "B-"), ("AB-", "O+"), ("B+", "A-"),
  ("O+", "A-"), ("O+", "B-"), ("B-", "A-"),
  ("A+", "B+"), ("AB-", "A+"), ("AB-", "B+"),
)
#let asym_edges = (
  ("AB-O+", "A+B-"), ("A+B-", "B+A-"), ("B+A-", "AB-O+"),
  ("AB-O+", "O+A-"), ("A-O+", "B+A-"),
  ("B+A-", "A-B-"), ("B-A-", "A+B-"),
  ("A+B-", "B-O+"), ("O+B-", "AB-O+"),
  ("A+B-", "AB-A+"), ("A+AB-", "AB-O+"),
  ("AB-O+", "B+AB-"), ("AB-B+", "B+A-"),
  ("B+A-", "A+B+"), ("B+A+", "A+B-"),
)

#let vg_style = (shape: circle, fill: rgb(255, 200, 200), stroke: .3pt, inset: 2pt)

#let blood(s) = {
  let chars = s.clusters()
  let last = chars.last()
  let base = chars.slice(0, -1).join()
  if last == "+" or last == "-" {
    $#base^#last$
  } else {
    $#s$
  }
}

#place(
  top,
  scope: "parent",
  float: true, [
#figure(
  {
    import fletcher: diagram, node, edge
    diagram(
      spacing: (.51cm, .51cm),
      ..vg_nodes.map(((r, a, t1, t2)) => node(
        pol(r, a),
        text(size: 5.5pt)[#blood(t1)/#blood(t2)],
        ..vg_style,
        name: label(t1 + t2),
      )),
      ..sym_edges.map(((t1, t2)) => edge(label(t1 + t2), label(t2 + t1), "-")),
      ..asym_edges.map(((t1, t2)) => edge(label(t1), label(t2), "-")),
    )
  },
  caption: [Restriction of the VG compatibility graph to its swinger component.],
) <fig:swingers>
  ])

== Blood type distribution

For numerical experiments, realistic data are desirable. We adopt the US blood type distribution proposed
in~@distribution@AABB_Manual_18th_2014#footnote[Specifically, @distribution is a Wikipedia page that uses numbers from @AABB_Manual_18th_2014, which focuses on prevalence per ethnicity but ignores possible correlations between Rhesus and antigens. For our fictional purposes, however, vaguely realistic-looking numbers suffice.], shown in @tab:blood-dist-us.

#figure(
  table(
    columns: 8,
    stroke: 0.5pt,
    align: center,
    inset: 4pt,
    [$O^+$], [$A^+$], [$B^+$], [$A B^+$], [$O^-$], [$A^-$], [$B^-$], [$A B^-$],
    [37.4%], [35.7%], [8.5%], [3.4%], [6.6%], [6.3%], [1.5%], [0.6%],
  ),
  caption: [US Blood Type Distribution, from~@distribution.],
) <tab:blood-dist-us>

For VG pairs, unless otherwise stated, we assume vampires and ghouls follow
identical independent distributions: VG pairs are sampled independent and
identically distributed (i.i.d.) across both components. For instance, the
probability of an $A B^+ \/ O^-$ VG is $3.4% times 6.6% approx 2.2 permille$.

== Companion Code <sec:companion>

In lieu of clinical trials, all numerical analyses and simulations of the
@GEP were performed using the Python package
_stochastic-matching_~@SM22. All results, code, and interactive
visualisations are available at
#link("https://balouf.github.io/stochastic_matching/companion/realist_vampires.html").
Each simulation processed $10^9$ arrivals.

= Instability of the Programme <sec:instability>

We begin with a broad instability result, then we quantify its practical
impact.

== Theoretical result

#theorem[
  Consider a matching problem $(G=(V,E),lambda)$ where the types $V$ are
  VG types. Assume that $(V, lambda)$ is _mirror-invariant_: if
  $v_i = T_1 \/ T_2 in V$, then $v_j = T_2 \/ T_1 in V$ and
  $lambda_i = lambda_j$. Furthermore assume that the support of $lambda$
  contains at least one non-symmetric VG type and that every edge $e in E$
  is compatible. Then $(G, lambda)$ is not stabilisable.
] <thm:instable>

Mirror invariance amounts to assuming that the joint distribution of
(vampire, ghoul) types is symmetric under swapping the vampire and ghoul
types, $T_1 <-> T_2$.
A simple way to achieve it is i.i.d. sampling: draw the vampire type from
any distribution $pi$ over blood types (e.g. @tab:blood-dist-us), then
independently draw the ghoul type from the same $pi$. But mirror invariance
does not require independence. For instance, a _copy-cat_ mixture, in which
the ghoul copies the vampire's blood type with some probability $p$ and is
drawn independently from $pi$ otherwise, also satisfies the hypothesis for
any $p in [0, 1]$. In a real-life KEP context, where donor and recipient are
frequently family-related and therefore positively correlated, mixture
models of this kind are arguably more realistic than i.i.d., yet they remain
mirror-invariant.

*Proof idea (full proof in the appendix).* Assign each type
a _compatibility score_ $s(v) = |M(T_V)| - |M(T_G)|$, non-negative on every
compatible edge. By mirror invariance, the cumulative arrival score
$W(t) = sum_(v in V_t) s(v)$ is a symmetric random walk on $ZZ$ with positive
per-step variance, while the score $S(t)$ of the pending queue satisfies
$S(t) <= W(t)$. When $W(t) <= 0$ we have $|S(t)| >= |W(t)|$, so
$EE[thin |S(t)| thin] = Omega(sqrt(t))$; since $|W(t)| -> oo$ in probability and
$|s| <= 3$ bounds each pending score, the queue length cannot stay tight, which
a positive recurrent chain would require. Hence no policy stabilises the system.
The degenerate case in which every type has score $0$ is settled separately
through @thm:stable: the swingers split into bipartite mirror pairs whose
incidence submatrix is not surjective.

== Numerical evaluation

Theoretical impossibility does not mean practical impossibility.
Instability need not mean unusability: in the best case the obstruction is only a symmetric random walk, a gentle square-root growth punctuated by returns to zero, and not all VG types suffer equally. We thus benchmark @thm:instable numerically, gathering results by VG category in @tab:queue_sizes.

#floatify[#figure(
  table(
    columns: 4,
    stroke: 0.5pt,
    align: (left, right, right, right),
    inset: 5pt,
    [], [Autarkic], [Helpless], [Swinger],
    [Swinger-only], [N/A], [N/A], [$43048$],
    [Autarkic & Swinger], [$4.16$], [N/A], [$10.75$],
    [Autarkic & Helpless], [$<0.01$], [$55012$], [N/A],
    [All categories], [$<0.01$], [$49526$], [$10186$],
    [All categories, threesomes allowed], [$265$], [$21061$], [$7806$],
  ),
  caption: [Measured average queue size per category for different compatibility graphs. Other configurations (Autarkic-only, Helpless-only, Swinger~&~Helpless) have trivial behaviour and are omitted.]
)<tab:queue_sizes>]

We first examine the swingers' compatibility graph in @fig:swingers, a
natural restriction since autarkics have little incentive to participate
(dooming the helpless by their absence). Instability follows from
@thm:instable but also directly from @thm:stable: the conservation law
@eq:conservation admits a unique non-negative solution, where each swinger
type matches only with its mirror, partitioning the 18 swinger types into
9 bipartite components. Numerically, swingers alone exhibit the predicted
$Omega(sqrt(t))$ explosion: $43,048$, confirming the theorem's grim prognosis.

Assuming that autarkics can be lured into the programme, allowing the matching policy to utilise their self-loops as needed, we next consider the full compatibility graph. In this setting,
autarkic queues are near zero, with occasional brief holds due to virtual queue reservations. The waiting time of swingers is notably reduced:
autarkic-swinger matchings lighten the bipartite aspect of the internal swinger matching rates. The helpless, on the other hand, are in a tough spot, as they can only match with autarkics, who can match with themselves, swingers, or helpless. They accumulate substantial queues: almost 50,000.

The pair ${A B^+ \/ O^-, O^- \/ A B^+}$ makes this concrete: it carries the maximum score imbalance ($|s| = 3$), and since $O^- \/ A B^+$ can match only with the universal $A B^+ \/ O^-$, every solution of @eq:conservation must route the full $A B^+ \/ O^-$ rate to it, forcing a bipartite component and hence instability.

Vampires being licentious by nature, we next permit ghoul exchanges among more than two VGs; for instance ${O^- \/ A B^+, A B^+ \/ A^+, A^+ \/ O^-}$ forms a compatible hyperedge. Food orgies do not evade @thm:instable: a compatible hyperedge still carries non-negative score, so the score walk underlying the proof is unaffected and the same $Omega(sqrt(t))$ obstruction reappears. They do, however, allow feeding in more numerous (if not necessarily better) company. Limiting ourselves to threesomes for tractability, @tab:queue_sizes shows substantial gains for the helpless and modest ones for swingers, at the cost of larger autarkic queues (aggressive hyperedge reservations).

The two partial-population configurations behave differently. _Autarkic & Swinger_ breaks mirror invariance (every non-symmetric autarkic has its mirror in the excluded helpless category), so @thm:instable does not apply and stability holds. _Autarkic & Helpless_ preserves mirror invariance and is unstable by @thm:instable, with helpless queues of the same order as in the full graph.

Excluding the entire helpless population (28.2%) seems, however, a steep price for stability. Our next step proposes subtler alternatives.

= Stabilising the Programme <sec:stability>

To evade @thm:instable, one must violate at least one of its hypotheses.
This section explores two avenues: @sec:humans breaks the mirror invariance;
@sec:k-filtering relaxes compatibility.

== To Serve Man <sec:humans>

A first path to stability skews the type distributions to induce positive
drift in the compatibility score. Excluding the helpless works, but
targeted decimation suffices: remove a positive proportion of $O^-$
vampires, or $A B^+$ ghouls, or merely of $O^- \/ A B^+$ VGs, and the system
is stable.

In vampire society, decimation needs no Thanos-style finger-snap, only a well-aimed rumour: that $A B^+$ vampires feeding on $O^-$ humans keep werewolf-adjacent company, and reputational ruin follows overnight.
The club baulks at this, deeming it borderline genocidal. Instead,
they propose admitting _pre-ghouls_, i.e. regular _humans_, to the exchange
programme. Formally, a human is a vampire-ghoul pair where the vampire
component is a universal placeholder compatible with any blood type. Humans
possess self-loops: if undesired, they exit unharmed.

For any $0 < alpha < 1$, blending the VG compatibility graph with a
proportion $alpha$ of humans yields a stabilisable problem. This is an
immediate consequence of @thm:stable: the universal human self-loops let one
exhibit a matching-rate vector of full support (for instance, matching $O^-$
humans uniformly with every VG type), and the incidence matrix restricted to
that support is surjective, which is exactly the stabilisability criterion.
However, this stability is relative: for small $alpha$, queue sizes of the
obstructed categories can remain operationally large. The smaller the human
inflow, the longer the finite-horizon behaviour resembles the unstable case.

That said, modern technology complicates un-hypnotised human procurement.
In the Dark Ages, a swift horse and sturdy net sufficed. Today, the safest
method persuades humans (without hypnosis) that mingling with vampires
appeals. This requires gothic romance novels wherein the human protagonist
discovers that vampires are misunderstood, not bloodthirsty monsters, and
falls desperately for a brooding, eternally youthful vampire~@twilight.
In short: with great $alpha$ comes great romantic absurdity. Vampires,
having refined literary tastes, loathe such productions and wish to limit
them to a strict minimum.

We thus evaluate the $alpha$-queue trade-off numerically; results appear in
@fig:humans.

#floatify[#figure(
  cetz.canvas({
    import cetz-plot: *
    plot.plot(
      size: (10, 4.6),
      x-label: [Proportion $alpha$ of humans (%)],
      y-label: [Queue size],
      x-mode: "log",
      y-mode: "log",
      x-tick-step: none,
      x-ticks: ((0.1, [0.1]), (1, [1]), (10, [10]), (50, [50])),
      y-tick-step: none,
      y-ticks: ((0.01, [$10^(-2)$]), (1, [$10^0$]), (100, [$10^2$]), (10000, [$10^4$])),
      x-min: 0.03, x-max: 80, y-min: 0.001, y-max: 50000,
      x-grid: true, y-grid: true,
      legend: "inner-west",
      legend-style: (item: (spacing: 0.15), padding: 0.1, fill: white.transparentize(30%)),
      {
        plot.add(humans-helpless, style: (stroke: color-helpless + 1.2pt), mark: "x", mark-style: (stroke: color-helpless), label: [Helpless])
        plot.add(humans-swinger, style: (stroke: color-swinger + 1.2pt), mark: "o", mark-style: (stroke: color-swinger, fill: none), label: [Swinger])
        plot.add(humans-human, style: (stroke: color-human + 1.2pt), mark: "*", mark-style: (stroke: color-human), label: [Human])
        plot.add(humans-autarkic, style: (stroke: color-autarkic + 1.2pt), mark: "+", mark-style: (stroke: color-autarkic), label: [Autarkic])
      }
    )
  }),
  caption: [Delay vs proportion $alpha$ of regular humans in the exchange programme.],
) <fig:humans>]

Helpless and swinger queues drop sharply with $alpha$, while human and
autarkic queues rise modestly (virtual reservations again). Autarkic queues
barely exceed $1$ even in the worst case.

For $alpha = 0.1%$ (a haiku on the sensuality of moonlight over ruined
castles), the helpless queue falls to $tilde 10000$ (vs $50000$ without
humans). At $alpha = 1%$ (fan-fiction of _Gone with the Wind_, vampire
edition), it reaches $1000$. With $alpha = 10%$ (a 5+ tomes trilogy,
adaptation rights bought by Netflix), it drops below $100$. Using these
results, vampiric society can surely balance haematic famine against
literary torment.

== Hunger games <sec:k-filtering>

The second escape from @thm:instable permits, sparingly, incompatible edges.
It is a standard approach in online matching: approximate an unstable
problem via a parameterised family of stabilisable
instances~@comte:hal-03502084.

Here, we render the problem stabilisable by adding self-loops to all
non-autarkic types, then deploy a stable policy family minimising their use.
Numerous policy families achieve this; we advocate $k$-filtering for its
simplicity and strong empirical performance. The $k$-filtering mechanism is
straightforward: choose a universal matching algorithm, e.g. _virtual
queue_; fix parameter $k$; as long as the largest type-specific queue
remains below $k$, the system is fluid enough and incompatible edges are
forbidden; above $k$, the policy is allowed to select incompatible edges to
avert catastrophe.

In practice, selecting an incompatible edge forces the vampire to discard
the ghoul and exit hungry, or consume it gambling on negligible gastric
repercussions. Most vampires opt for the former.

We evaluate the queue-regret trade-off numerically (@fig:kfiltering), where
regret is assessed as follows: assign reward $-1$ to forbidden edges, $+1$
to autarkic self-loops, and $+2$ to proper exchanges; then compute the
observed rate-reward gap against the optimal (unstable) policy avoiding
forbidden edges entirely~@SM22.

#floatify[#figure(
  cetz.canvas({
    import cetz-plot: *
    plot.plot(
      size: (10, 4.6),
      x-label: [Regret ($tilde$ wastage)],
      y-label: [Queue size],
      x-mode: "log",
      y-mode: "log",
      x-tick-step: none,
      x-ticks: ((0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]), (0.5, [0.5])),
      y-tick-step: none,
      y-ticks: ((0.01, [$10^(-2)$]), (1, [$10^0$]), (100, [$10^2$]), (10000, [$10^4$])),
      x-min: 0.0002, x-max: 1, y-min: 0.001, y-max: 50000,
      x-grid: true, y-grid: true,
      legend: "inner-west",
      legend-style: (item: (spacing: 0.15), padding: 0.1, fill: white.transparentize(30%)),
      {
        plot.add(waste-helpless, style: (stroke: color-helpless + 1.2pt), mark: "x", mark-style: (stroke: color-helpless), label: [Helpless])
        plot.add(waste-swinger, style: (stroke: color-swinger + 1.2pt), mark: "o", mark-style: (stroke: color-swinger, fill: none), label: [Swinger])
        plot.add(waste-autarkic, style: (stroke: color-autarkic + 1.2pt), mark: "+", mark-style: (stroke: color-autarkic), label: [Autarkic])
      }
    )
  }),
  caption: [Delay vs ghoul wastage; cleansing thresholds from $k=1$ (right) to $k=1024$ (left).],
) <fig:kfiltering>]

The profile is very similar to @fig:humans, without the human part: a clear
trade-off sharply reduces queues for challenged categories (helpless,
swingers), at the cost of wasted ghouls and modestly longer autarkic waits.

== Comparing the two approaches

Both techniques exhibit the same qualitative trade-off and achieve comparable
queue reductions for similar levels of "waste", unsurprisingly, since such
trade-offs are provably unavoidable in similar frameworks~@comte:hal-03502084.
The human approach wastes no food but demands a supply of willing humans,
constrained by the pace of romantic fiction production; $k$-filtering needs no
external supply but discards ghouls. The choice thus depends on whether
vampiric society finds romantic fiction or food waste more distasteful, and
given the average vampire's literary tastes, neither option is without
suffering.

= Implications for Kidney Exchange Programmes <sec:discussion>

This section drops the vampiric lore to discuss what our approach says about real-life Kidney Exchange Programmes.
The discussion is structural, not prescriptive: we are not health economists and do not recommend calibrated policy.

== What changes when moving from GEP to KEP

A few things separate the fictional @GEP from real-life @KEP, mainly the compatibility structure, the blood distribution, and the objective.

=== Markers
The @GEP uses the ABO+Rh system, three binary markers. Real-life @KEP design considers many more compatibility constraints, including HLA matching and the recipient's history of immunisation; the modelling and optimisation literature on European KEPs is reviewed in~@B21. The analogy has clear limits: in kidney transplantation the Rhesus factor is in fact immaterial (it matters for other organs, such as the liver), and the clinically decisive markers, chiefly HLA, are neither few nor binary. Our ABO+Rh coding is thus an algorithmic abstraction, not a clinical compatibility model. For comparison, the related but distinct problem of red-blood-cell transfusion compatibility involves on the order of ten clinically significant antigen systems~@blood. Our results extend without modification to any binary marker count $k >= 2$; what is essential is the _binary_ nature of each marker, since the entire analysis rests on marker-set inclusion. It therefore applies to any present-or-absent attribute, but not directly to graded or continuous compatibility. The triangle of score-$1$ swingers seen in @fig:swingers appears as soon as $k >= 3$, so the swinger subgraph remains non-bipartite for all marker counts of practical interest.

For any $k >= 1$, the number of autarkic types is $3^k$: for each marker, the only forbidden case is the donor carrying it while the recipient does not, which leaves three configurations (recipient only, both, neither). The number of helpless types is $3^k - 2^k$ (autarkic count minus the symmetric autarkics, by mirror symmetry of the strict inclusion), and the number of swingers is $4^k - 2 dot 3^k + 2^k$. Swingers dominate as $k$ grows: $88.8%$ at $k = 10$, $99.4%$ at $k = 20$.

=== Blood distribution
Ghouls and vampires are usually not blood-related, so independent blood types are natural in the @GEP. In a @KEP, donors and recipients are often family-related and positively correlated; yet, as noted after @thm:instable, mirror invariance does not require independence. Two conditions suffice for it: that needing a transplant is uncorrelated with one's own blood type, and that willingness to donate is symmetric#footnote[If $X$ agrees to donate to a sick $Y$, then a healthy $Y$ would agree to donate to a sick $X$.]. We neither confirm nor refute these in any specific population. Even when they hold only approximately, the random-walk argument behind @thm:instable suggests a _near-instability_ regime: the chain may be technically positive recurrent, yet the score walk still produces large deviations on operational timescales, so wait-list dynamics can appear unstable even when the Markov chain is not.

=== Rewards and optimisation
The operations-research literature on kidney allocation typically optimises @QALE~@zeniosCWX2000 and accounts for patient-specific deadlines via wait-list mortality models~@anderson2017barter @ashlagi2023dynamic. The full set of trade-offs that real KEP design must weigh (post-transplant quality of life, distributional fairness, time pressure, surgical capacity) is beyond our scope, but we can describe the structural pressure that our framework imposes on any reward profile, whatever the metric. The rest of this section explores that pressure.

== Reading our framework onto KEP design

The three points below are not new prescriptions: each corresponds to a feature already known and debated in the KEP literature. Our narrower claim is that a deliberately minimal model already exhibits them in closed form, offering a structural lens rather than practical advice.

=== Autarkic participation
Autarkic pairs can arrange a compatible exchange without external help and may at first see no reason to enter a matching programme; our experiments suggest otherwise. In @tab:queue_sizes, without autarkics the helpless have no compatible partner among swingers and cannot be matched at all, while swingers alone queue above $43,000$. With autarkics joining, the helpless become matchable, the swinger queue drops four-fold, and autarkics' own queue stays near zero (below $0.01$ on pair exchanges, $265$ with threesomes); a larger pool may also raise the @QALE of each autarkic exchange (@sec:diamond).

The all-category system stays unstable: @thm:instable still applies and the helpless queue keeps growing. What changes is the _order of magnitude_ of the obstruction: under a wait-list mortality model, a four-fold queue reduction is, by Little's law, a four-fold reduction in expected waiting time, with immediate consequences on mortality.

=== Non-directed and deceased donors
Human volunteers correspond to donors who enter the pool without a paired
recipient of their own. The closest real-life analogue is the _non-directed_
(altruistic living) donor, who gives without needing to receive; a deceased
donor plays the same structural role. Their mathematical role is identical:
their self-loops break the mirror invariance of the arrival distribution and
lift the obstruction of @thm:instable. As noted in @sec:humans, any positive
proportion suffices in theory, but a non-trivial inflow is needed in practice
(@fig:humans). The vampire struggle to recruit humans with romantic nonsense
translates into the real-life tension of promoting altruistic and post-mortem
organ donation. Modern KEPs increasingly route such donors through _chains_
rather than isolated swaps; extending the mirror-symmetry analysis to chains,
and more generally to the longer exchange cycles that we only touch on through
food-orgy hyperedges, remains an open direction.

This argues for one concrete design choice. Deceased-donor and KEP pools often operate as parallel pipelines~@zeniosCWX2000 @anderson2017barter, with the deceased-donor pool feeding wait-listed recipients and the @KEP pool handling living-donor pairs. Our framework confirms that a combined pool, in which a deceased donor entering the system can be allocated either to a wait-listed recipient or to a @KEP pair (enabling the @KEP donor for another transplantation in the latter), would mutualise inflow and reduce queues on both sides at near-zero added cost.

=== Bounded mortality and $k$-filtering
The $k$-filtering policy of @sec:k-filtering discards a pair, via an incompatible match, once queues grow past a threshold $k$. In real KEPs, no operator explicitly discards a pair: the recipient may simply die on the wait-list, with effective $k$ being their patience for the disease~@anderson2017barter @ashlagi2023dynamic. The two mechanisms differ ethically: one decides, the other observes. They produce, however, comparable system-level behaviours, with stabilised queues at the cost of bounded discards and a Pareto-type trade-off between delay and waste.

Wait-list mortality can thus be folded into the matching design via the discard threshold $k$ and the optimisation target, both of which may be made type-specific. The reverse reading is less comfortable: once mortality is part of the model, the choice of objective is no longer purely technical, since it favours some recipients over others. The diamond example below makes this concrete.

== An ethical workbench: the diamond <sec:diamond>

We illustrate the structural pressure of optimisation with a small running example. The compatibility graph used here, the _diamond_, is one of the simplest stabilisable structures with a non-trivial polytope of stable allocations; a generic version is used in~@comte:hal-03502084 as a running example, and we decorate it with blood-type markers to bring it into the @GEP/@KEP setting.

Organ-allocation ethics is a field in its own right, spanning bioethics, health economics, and operations research~@persad2009 @dickerson2014. We do not revisit it. Our aim is narrower: to show how a few of its dilemmas surface, in closed form, on the polytope of stable allocations.

#let diamond_nodes = (
  (0, 1, "B+", "A-"),
  (1, 0, "AB-", "O+"),
  (-1, 0, "A+", "B-"),
  (0, -1, "B+", "O-"),
)

#let diamond_edges = (
  ("B+A-", "AB-O+", (label-angle: auto, label-side:right)),
  ("B+A-", "A+B-",  (label-angle: auto, label-side:left)),
  ("B+O-", "AB-O+", (label-angle: auto)),
  ("B+O-", "A+B-",  (label-angle: auto)),
  ("A+B-", "AB-O+", (:)),
  ("B+O-", "B+O-",  (bend: 130deg, loop-angle: 90deg)),
  ("B+A-", "B+A-",  (stroke: red, bend: 130deg, loop-angle: 270deg)),
)

#let diamond_labels = (
  $1-alpha-gamma$,
  $1+alpha-gamma$,
  $1+alpha-beta$,
  $1-alpha-beta$,
  $1+beta+gamma$,
  $2 beta$,
  $2 gamma$
)

#let diamond_diagram(nodes, edges, labels) = {
  import fletcher: diagram, node, edge
  diagram(
    spacing: (.4cm, 1.7cm),
    ..nodes.map(((x, y, t1, t2)) => node((x, y),
      text(size: 7.5pt)[#blood(t1)/#blood(t2)],
      ..vg_style,
      name: label(t1 + t2),
    )),
    ..edges.zip(labels).map(((e, lbl)) => {
      let (from, to, opts) = e
      if type(lbl) == array {
        let (s, t) = lbl
        (
          edge(label(from), label(to), "-", s, ..opts, label-sep: 1pt, label-pos: 0.2),
          edge(label(from), label(to), t, ..opts, label-sep: 1pt, label-pos: 0.8, stroke: none),
        )
      } else {
        (edge(label(from), label(to), "-", lbl, ..opts, label-sep: 1pt),)
      }
    }).flatten(),
  )
}

#let asym_qale = (
  (1, 4),
  (4, 1),
  (4, 1),
  (1, 4),
  (2, 2), 2, $- infinity$
)

#let death_qale = (2, 2, 5, 5, 5, 2, 0)

#floatify[#subpar.grid(
figure(
  diamond_diagram(diamond_nodes, diamond_edges, diamond_labels),
  caption: [Feasible rates.],), <fig:diamond_rates>,
figure(
  diamond_diagram(diamond_nodes, diamond_edges, asym_qale),
  caption: [Asymmetric QALE.],), <fig:diamond_asym>,
figure(
diamond_diagram(diamond_nodes, diamond_edges, death_qale),
  caption: [Exclusion allowed.],), <fig:diamond_death>,
  columns: (1fr, 1fr, 1fr),
  caption: [Ethical variations on a diamond graph. In @fig:diamond_rates, edge labels are matching rates and sum, around each node, to its arrival rate; the two self-loops sit on nodes arriving at rate $2$ and therefore carry $2 beta$ and $2 gamma$ for $beta, gamma in [0, 1]$. The feasible allocations are parameterised by $-1 <= alpha <= 1$ and $0 <= beta, gamma <= 1 - |alpha|$, with $gamma > 0$ the use of the incompatible loop $B^+\/A^-$ (in red). @fig:diamond_asym assigns asymmetric rewards to perimeter edges, each carrying a separate reward per endpoint (placed nearer the node it rewards), introducing a _stable marriage_ flavour. @fig:diamond_death shows weights for which selecting the incompatible loop (without reward) gives a better global optimum.],
  label: <fig:diamond>
)]

=== The diamond polytope <sec:diamond-polytope>
Consider the four following type pairs,
$
V = {B^+ \/ A^-, A B^- \/ O^+, A^+ \/ B^-, B^+ \/ O^-},
$
with arrival rates $(lambda_(B^+\/A^-), lambda_(A B^-\/O^+), lambda_(A^+\/B^-), lambda_(B^+\/O^-)) = (2, 3, 3, 2)$.
The compatibility graph has five pair-edges and one self-loop on the autarkic type $B^+\/O^-$. In anticipation, we also add a self-loop on $B^+\/A^-$, although it is incompatible.
The problem, shown in @fig:diamond, is stabilisable: there is no mirror invariance in the joint distribution of donors and recipients so @thm:instable does not apply.

The non-negative solutions of @eq:conservation can be parameterised by three scalars $alpha, beta, gamma$, as shown in @fig:diamond_rates: $alpha$ balances the outer edges, while $beta$ and $gamma$ set the rates of the autarkic and incompatible self-loops. They form a polytope, the convex hull of the vertices $(-1, 0, 0)$, $(1, 0, 0)$, $(0, 1, 0)$, $(0, 0, 1)$, and $(0, 1, 1)$ (in coordinates $(alpha, beta, gamma)$). Feasibility is not stabilisability, though: by @thm:stable, a stable policy realises a rate only where the incidence matrix restricted to its support is surjective. This holds throughout the polytope except at the three vertices $(plus.minus 1, 0, 0)$ and $(0, 1, 1)$, whose support drops rank; those are reachable only with discards, i.e. by $k$-filtering.

Given edge-based rewards, the linear objective attains its optimum at a vertex (up to ties); whether a stable policy realises that optimum or only approaches it hinges on the surjectivity above, as the variations below make concrete.

=== Variation A: asymmetric rewards and blocking pairs

Reward-based optimisation rests on two convenient assumptions: each edge carries a single reward split evenly between its two endpoints, and a global planner simply sums rewards over matched edges. The first breaks as soon as the two recipients on an edge value the match differently: in a @KEP, the survival gain for one recipient need not equal the other's. @fig:diamond_asym shows such an allocation, giving each pair-edge a separate reward per endpoint.

For a global planner, every perimeter solution $(alpha in [-1, 1], beta = 0, gamma = 0)$ is optimal and equivalent, with an aggregate reward of $24$ (the four perimeter edges contribute $4 times 5 = 20$, the central edge $4$). Locally, the choice of $alpha$ is anything but neutral. Each vertex of the West-East axis collects $7 - 3 alpha$, hence $10$ at $alpha = -1$ and $4$ at $alpha = 1$; the North-South axis is its mirror image, rising from $2$ to $8$. The diamond thus carries a _stable-marriage_ flavour~@galeShapley1962, the two axes playing the two sides: globally equivalent solutions are locally very different, and either axis can object to a choice that disadvantages it.

The central edge sharpens this into a _blocking-pair_ dilemma. Consider the vertex $(alpha = 0, beta = 1, gamma = 1)$, which routes all $A^+\/B^-$ and $A B^-\/O^+$ arrivals through the central edge and leaves North and South to their self-loops. The autarkic loop ($B^+\/O^-$) is harmless, but the incompatible loop ($B^+\/A^-$) is used, so the aggregate reward collapses to $-infinity$. Yet each West-East vertex then collects $6$, against $7 - 3 alpha$ on the perimeter: the axis strictly prefers this internal matching whenever $alpha > 1\/3$, and can credibly threaten it to repel any such proposal. Worse, raising the central reward from $2$ to $5$ lets the internal matching ($15$ per vertex) beat every perimeter allocation, so a self-interested West-East coalition can drag the planner off the global optimum entirely.

We flag these as potential ethical hazards, not as problems we claim to solve.

=== Variation B: type exclusion

@fig:diamond_death keeps a symmetric reward structure but adds a twist: the incompatible loop on $B^+\/A^-$ is allowed, with reward $0$. In @KEP terms, this is the option to exclude a subset of patients from the matching pool.

The optimum is the vertex $(alpha = 0, beta = 0, gamma = 1)$, where all $B^+\/A^-$ arrivals are excluded and the remaining three types reorganise into a triangle, for an aggregate reward of $20$. Forbidding exclusion ($gamma = 0$) leaves, as best option, the whole segment $alpha in [-1, 1], beta = 0$, with aggregate reward $19$. Exclusion is preferable for the global welfare.

This is the mirror image of Variation A: there the global optimum was indifferent and local preferences imposed an arbitrary choice, here it is strict and prescribes the removal of a type. Both leave a category of recipients with fewer or no transplants, but only the second writes that choice into the global objective. In both, the West-East axis is decisive, defecting _from_ the welfare optimum in A and being _recruited_ by it in B at the cost of the South; local pivotal power and global prescription point in opposite directions, yet rest on the same fact: any reward-maximising stable policy carries an implicit ranking of recipient types, visible in closed form on a graph this small.

The diamond is, in miniature, a gallery of the ethical pathologies that reward-maximising stability can breed in a @KEP:long.

= Conclusion <sec:conclusion>

We have examined the delicate balance between vampiric etiquette and haematic compatibility. Under mirror invariance, no matching policy can stabilise the @GEP:long (@thm:instable); stability is recoverable either by admitting human volunteers, which break the symmetry, or by discarding ghouls once queues grow too long, at the price of food waste, both exhibiting the same Pareto-style delay/waste trade-off. Carried over to the @KEP:long, where many more markers are in play but the impossibility persists, our results raise both thrilling prospects and unsettling ethical implications.

#bibliography("vampire.bib", style: "unsrturl.csl")

#context if target() == "paged" [
  #v(.5cm)
  #line(length: 5cm)
  #v(.5cm)
]

#heading(numbering: none)[Appendix]

#proof(of: [@thm:instable])[
  Fix a system of $k$ binary markers (the ABO+Rh setting is $k = 3$). Define
  the _compatibility score_ of $v = T_V \/ T_G in V$ by
  $ s(v) = |M(T_V)| - |M(T_G)| in {-k, dots, k}. $
  If $T_V$ can feed on $T_G$, then $M(T_G) subset.eq M(T_V)$, so $s(v) >= 0$.
  The converse is false: $A^+ \/ B^-$ scores $+1$ but is not autarkic.

  Without loss of generality, we assume that the support of $lambda$ is $V$
  (all considered types have a positive probability to be drawn). We
  distinguish two cases.

  *Case 1: all types in $V$ have score $0$.* Score $0$ means
  $|M(T_V)| = |M(T_G)|$. For autarkic types, $M(T_G) subset.eq M(T_V)$
  combined with equal cardinalities forces $M(T_G) = M(T_V)$, i.e. only
  symmetric autarkics are possible. By hypothesis, $V$ contains at least
  one non-symmetric type, which must therefore be a swinger.

  We claim that score-$0$ swingers are compatible only with their mirrors.
  Let $u = T_1 \/ T_2$ and $v = T_3 \/ T_4$ be two compatible score-$0$
  swingers. Compatibility requires $M(T_2) subset.eq M(T_3)$ and
  $M(T_4) subset.eq M(T_1)$. These inclusions, combined with
  $|M(T_1)| = |M(T_2)|$ and $|M(T_3)| = |M(T_4)|$, force all four
  cardinalities to be equal, hence both inclusions are equalities:
  $T_3 = T_2$ and $T_4 = T_1$, so $v$ is the mirror of $u$. Similarly,
  symmetric autarkics are incompatible with swingers (compatibility would
  force $M(T_G) subset.eq M(T) subset.eq M(T_V)$ for a symmetric pair
  $T \/ T$, contradicting the swinger's incomparability).

  Consequently, swingers partition into mirror pairs
  ${T_V \/ T_G, T_G \/ T_V}$, each forming a bipartite connected
  component#footnote[In @fig:swingers, the types of score $0$ are exactly the
  $12$ nodes of degree $2$. Restricting the graph to them leaves only $6$
  compatibility edges (visually, each is parallel to one side of the central
  triangle).]. The solution of @eq:conservation is then unique:
  $mu_({i, j}) = lambda_i = lambda_j$ for all swinger pairs ${i, j}$ and
  $mu_i = lambda_i$ for all autarkic types (self-loops). The incidence matrix
  restricted to the positive component of the solution is not surjective (it
  contains bipartite components), so the problem is not stabilisable by
  @thm:stable.

  *Case 2: some types in $V$ have non-zero score.* Extend the score to
  edges: $s(e) = sum_(v in e) s(v)$. Any compatible edge has non-negative
  score: a compatible (hyper)edge admits a perfect internal matching in
  which each vampire feeds on a ghoul carrying no more markers, and summing
  these inequalities gives $s(e) >= 0$.

  After $t$ arrivals, let $V_t$ denote the multiset of arrivals and $E_t$
  the multiset of matchings performed. The _system score_
  $ S(t) = sum_(v in V_t) s(v) - sum_(e in E_t) s(e) $
  equals the total compatibility score of VGs currently pending in queue
  ($S(t)$ increases by $s(v)$ on each arrival and decreases by
  $s(e) >= 0$ on each matching). Let $W(t) = sum_(v in V_t) s(v)$ denote the
  cumulative arrival score. By mirror invariance, $W(t)$ is a symmetric
  random walk over $ZZ$ with positive per-step variance (since $V$ contains
  types with $s != 0$, each appearing with the same rate as its
  opposite-score mirror). Since matchings have non-negative scores,
  $S(t) <= W(t)$ for all $t$.

  When $W(t) <= 0$, the inequality $S(t) <= W(t) <= 0$ gives
  $|S(t)| >= |W(t)|$. By symmetry of $W$,
  $ EE[thin |S(t)| thin] >= EE[thin |W(t)| dot bb(1)_(W(t)<0)] = 1/2 EE[thin |W(t)| thin] = Omega(sqrt(t)). $
  Since each pending VG satisfies $|s(v)| <= k$, the total queue length
  $|Q(t)|$ satisfies $|Q(t)| >= (|S(t)|) / k$, hence
  $EE[thin |Q(t)| thin] = Omega(sqrt(t))$. In fact, as $W$ is a symmetric
  random walk, $|W(t)| -> oo$ in probability; since
  $|Q(t)| >= |W(t)| thin bb(1)_(W(t) < 0) \/ k$, the queue length is not
  tight, whereas a stable (positive recurrent) chain would keep it tight.
  Hence no policy stabilises $(G, lambda)$.
]
