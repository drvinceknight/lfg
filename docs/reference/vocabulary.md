# Vocabulary

The words these notes use for the parts of a Lean proof, each with where it first
appears. The diagrams use the Prisoner's Dilemma of the tutorial, with rows for
our action and columns for the opponent's.

## Types and values

Every expression in Lean has a *type*. `5` is a value of type `ℝ`, `cooperate` is a
value of type `Action`, and `#check` reports the type of anything ([Prisoner's
Dilemma, chapter 1](../tutorial/prisoners-dilemma/01-getting-lean-to-talk-back.md)).
A *definition*, such as `def temptation : ℝ := 5`, gives a name to a value of a
stated type.

A *statement* is also a type, of type `Prop`, and its values are *proofs*. A true
statement has at least one proof; a false one has none. A *theorem* names a proof,
and an *example* is a proof with no name
([Prisoner's Dilemma, chapter 3](../tutorial/prisoners-dilemma/03-the-first-proof.md)).

![Four sets drawn as ellipses: the real numbers with some values, the type Action
with its two values, a true statement containing a proof, and a false statement
that is empty](../assets/diagrams/types.svg)

## Goals and tactics

Inside a proof, the *goal* is what remains to be shown. The infoview writes it after
the turnstile `⊢`, with the *context* above: the variables and *hypotheses* we may
use. A *tactic* changes the goal, and a proof is complete when no goals remain
([Prisoner's Dilemma, chapter
3](../tutorial/prisoners-dilemma/03-the-first-proof.md)). The [tactics
reference](tactics.md) lists every tactic in these notes.

![The proof that defection dominates cooperation as four panels: the goal covers
every column, intro leaves one arbitrary column, cases gives two goals, and
norm_num and exact close both](../assets/diagrams/goals.svg)

## Quantifiers

A *quantifier* makes a statement about many values at once. `∀ x, P x` says that `P`
holds for every `x`, and is proved with `intro` ([Prisoner's Dilemma, chapter
4](../tutorial/prisoners-dilemma/04-quantifiers.md)). `∃ x, P x` says that it holds
for at least one, and is proved by giving that value
([how-to](../how-to/use-a-hypothesis.md)). An implication `P → Q` says that `Q`
holds whenever `P` does ([Prisoner's Dilemma, chapter
6](../tutorial/prisoners-dilemma/06-the-capstone.md)).

![Strict dominance as an arrow in every column, and the existential part of weak
dominance as an arrow in at least one column](../assets/diagrams/quantifiers.svg)

## Hypotheses as functions

A hypothesis that begins with `∀` or `→` can be applied to arguments, like a
function, and each argument makes it more specific ([Prisoner's Dilemma, chapter
5](../tutorial/prisoners-dilemma/05-nash-equilibrium.md)). In the capstone,
`dominant deviation same best` applies the dominance hypothesis to a strategy, to a
proof that it differs from `best`, and to a column, and returns one inequality.

![Three panels: dominant compares every row with s in every column, dominant t
same compares row t with s in every column, and dominant t same s compares them
in column s alone](../assets/diagrams/functions.svg)

## Lean, Mathlib and the kernel

*Lean* is the language and its tools, including the tactics and the build tool
`lake`. *Mathlib* is a library written in Lean by its community, which supplies
the real numbers, lemmas such as `le_of_lt` and tactics such as `norm_num`. The
*kernel* is the small program that checks every proof, from these notes and from
Mathlib alike. [Lean and Mathlib](../explanation/lean-and-mathlib.md) describes
each in full.
