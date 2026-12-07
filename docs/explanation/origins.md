# The origins of Lean

Lean is younger than most of the game theory these notes assume, and its
history explains several things a newcomer notices: why it feels like a
programming language, why its mathematics lives in a separate community
library, and why older material online often does not compile.

![A timeline from 2013 to 2026: Lean begins at Microsoft Research in 2013, Lean 3
and the library that becomes Mathlib in 2017, Scholze's challenge in 2020, the
Liquid Tensor Experiment completed in 2022, Lean 4 with Mathlib ported in 2023,
and a proof of the Riemann hypothesis checked in Lean in
2026](../assets/diagrams/timeline.svg)

## A theorem prover from Microsoft Research

Leonardo de Moura launched the Lean project in 2013 at Microsoft Research in
Redmond. De Moura had previously created Z3, an automated solver widely used
to verify software, and the stated aim of Lean was to bridge the gap between
automated and interactive theorem proving: to combine a system in which a
person writes the proof with the automation that makes long proofs bearable.

Like Coq, now renamed Rocq, Lean is founded on dependent type theory, a
variant of the calculus of inductive constructions. This is the setting in
which, as the tutorials put it, a statement is a type and a proof
is a value of that type.

The first versions, later known as Lean 1 and Lean 2, were experimental. They
included features, such as support for homotopy type theory, that were later
dropped. Lean 3, released in January 2017, was the first version stable enough
for sustained use.

## Mathematicians arrive

Lean 3 attracted mathematicians rather than only computer scientists, and the
community library that became Mathlib grew up around it. Kevin Buzzard's Xena
project at Imperial College London brought undergraduates into formalisation
and argued publicly for checking mathematics by machine.

The turning point in visibility was the Liquid Tensor Experiment. In December
2020 Peter Scholze challenged the community to verify a central theorem of his
work with Dustin Clausen on condensed mathematics, a result he was not fully
confident of himself. The formalisation was completed on 14 July 2022, a year
and a half after the challenge was posed. It showed that Lean and Mathlib
could handle research mathematics at the frontier, not only textbook results.

## Lean 4

Lean 4 was rewritten from scratch. De Moura and Sebastian
Ullrich described it in 2021 as a theorem prover and programming language, and
it is largely written in Lean itself. It is fast enough to be used for
ordinary programs, and tactics such as `norm_num` are ordinary Lean code that
anybody can read or write.

Lean 4 was not backwards compatible with Lean 3, so Mathlib had to be
translated, partly by an automatic tool and partly by hand. The port was
declared complete on 16 July 2023, and Lean 4.0.0 was released on 8 September
2023. This is why material written for Lean 3, with syntax such as `begin`
and `end` around proofs, does not work today. A tutorial found online may have
been written for Lean 3, so check which version it uses.

In July 2023 the Lean Focused Research Organization was formed as a
non-profit, under Convergent Research, with de Moura as its chief architect.
Its purpose is to develop Lean's core systems and guide the project towards
long-term sustainability. Lean now ships a new release roughly every month,
and Mathlib tracks each one, which is why these notes pin both.

## The Riemann hypothesis

On 20 November 2026 Levent Alpöge released a proof of the Riemann hypothesis as a
Lean library of about 17 million lines. The statement it proves is the one
already in Mathlib, `RiemannHypothesis`. Within a day, members of the community
had compiled it and checked the exported proof with Lean's kernel and with
several independent checkers, as the Lean FRO and the Mathlib Initiative reported
on 21 November. Their post adds that explaining the new ideas in the proof is
work still to come.

## Why this matters here

For a game theorist, the history explains the division of labour described
in [Lean and Mathlib](lean-and-mathlib.md). Lean itself is a general-purpose
system built by a small core team. The mathematics, including the real
numbers every payoff in these notes relies on, comes from a large community
that took shape around Lean 3 and was carried over to Lean 4. At the version
these notes pin, Mathlib contains no Nash equilibria and no evolutionary
stability at all. That is one reason projects such as `elazarg/GameTheory`
exist outside it, and why a set of notes like these still starts from
nothing.

## Sources

The dates and events on this page are drawn from the following.

- [Lean verification of the Riemann
  Hypothesis](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/),
  Lean FRO and Mathlib Initiative, 21 November 2026.
- [Lean (proof assistant)](https://en.wikipedia.org/wiki/Lean_(proof_assistant)),
  Wikipedia.
- [Leonardo de Moura](https://en.wikipedia.org/wiki/Leonardo_de_Moura),
  Wikipedia.
- [About the Lean FRO](https://lean-lang.org/fro/about/), Lean Focused
  Research Organization.
- [Completion of the Liquid Tensor
  Experiment](https://leanprover-community.github.io/blog/posts/lte-final/),
  Lean community blog.
- [Mathlib porting status](https://leanprover-community.github.io/mathlib-port-status/),
  Lean community.
- [Lean 2022 round-up](https://xenaproject.wordpress.com/2023/01/08/lean-2022-round-up/),
  Xena project.
