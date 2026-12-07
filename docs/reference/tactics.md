# Tactics

Every tactic used in these notes, including the how-to guides, with what it does,
where it first appears and which library provides it. Each example is taken from
a file that compiles. The table gives the overview; the sections below give the
detail in the same order.
"First used" gives the tutorial and chapter, so that 2a.3 is chapter 3 of
tutorial 2a, and otherwise the how-to or explanation page. The [Press and
Dyson](../tutorial/press-dyson/index.md) tutorial also introduces `refine` and
`rcases` in its chapter 2 and `simp only` in chapter 3, as well as
`linear_combination`, which appears nowhere else.

| Tactic               | Does                                                  | First used                                                  | From    |
| -------------------- | ----------------------------------------------------- | ----------------------------------------------------------- | ------- |
| `decide`             | proves a goal by running a decision procedure         | [1.2](../tutorial/odd-numbers/02-checking-one-case.md)      | Lean    |
| `induction`          | proves a statement for every natural number           | [1.3](../tutorial/odd-numbers/03-every-n-by-induction.md)   | Lean    |
| `rfl`                | proves an equation whose sides agree by definition    | [1.3](../tutorial/odd-numbers/03-every-n-by-induction.md)   | Lean    |
| `rw`                 | rewrites the goal using an equation                   | [1.3](../tutorial/odd-numbers/03-every-n-by-induction.md)   | Lean    |
| `ring`               | proves equations that hold by algebra alone           | [1.3](../tutorial/odd-numbers/03-every-n-by-induction.md)   | Mathlib |
| `calc`               | proves an equation as a chain of steps                | [1.4](../tutorial/odd-numbers/04-a-second-proof.md)         | Lean    |
| `push_cast`          | moves conversions between number types inwards        | [1.4](../tutorial/odd-numbers/04-a-second-proof.md)         | Lean    |
| `simp`               | simplifies with every lemma marked for it             | [1.4](../tutorial/odd-numbers/04-a-second-proof.md)         | Lean    |
| `norm_num`           | proves numerical goals, unfolding what it is told     | [2a.3](../tutorial/prisoners-dilemma/03-the-first-proof.md)  | Mathlib |
| `intro`              | introduces the variable of a `∀` or `→`               | [2a.4](../tutorial/prisoners-dilemma/04-quantifiers.md)      | Lean    |
| `cases`              | splits on the constructors of a type                  | [2a.4](../tutorial/prisoners-dilemma/04-quantifiers.md)      | Lean    |
| `·`                  | focuses on the first remaining goal                   | [2a.4](../tutorial/prisoners-dilemma/04-quantifiers.md)      | Lean    |
| `exact`              | closes the goal with a given proof                    | [2a.4](../tutorial/prisoners-dilemma/04-quantifiers.md)      | Lean    |
| `<;>`                | runs a tactic on every goal the previous produced     | [2a.5](../tutorial/prisoners-dilemma/05-nash-equilibrium.md) | Lean    |
| `have`               | adds a named fact to the context                      | [2a.5](../tutorial/prisoners-dilemma/05-nash-equilibrium.md) | Lean    |
| `at`                 | aims a tactic at a hypothesis                         | [2a.5](../tutorial/prisoners-dilemma/05-nash-equilibrium.md) | Lean    |
| `by_cases`           | splits on whether a statement holds                   | [2a.6](../tutorial/prisoners-dilemma/06-the-capstone.md)     | Lean    |
| `contradiction`      | closes a goal whose context is impossible             | [2a.6](../tutorial/prisoners-dilemma/06-the-capstone.md)     | Lean    |
| `linarith`           | proves a linear consequence of the hypotheses         | [2a.6](../tutorial/prisoners-dilemma/06-the-capstone.md)     | Mathlib |
| `left`               | chooses the left side of a disjunction                | [how-to](../how-to/ess.md)                                  | Lean    |
| `rcases`             | takes apart an `∨`, an `∧` or a pair                  | [how-to](../how-to/ess.md)                                  | Lean    |
| `exact?`             | searches for a lemma that closes the goal             | [how-to](../how-to/find-a-lemma.md)                         | Lean    |
| `trace_state`        | prints the goal to the build output                   | [how-to](../how-to/goal-without-infoview.md)                | Lean    |
| `constructor`        | splits a goal such as `↔` into its parts              | [explanation](../explanation/definitions.md)                | Lean    |
| `refine`             | supplies a proof with holes left as new goals         | [explanation](../explanation/definitions.md)                | Lean    |
| `simp only`          | unfolds the named definitions and nothing else        | [how-to](../how-to/prove-an-inequality.md)                  | Lean    |
| `nlinarith`          | as `linarith`, allowing products of hypotheses        | [how-to](../how-to/prove-an-inequality.md)                  | Mathlib |
| `positivity`         | proves that an expression is positive or non-negative | [how-to](../how-to/prove-an-inequality.md)                  | Mathlib |
| `apply`              | uses a lemma backwards, leaving its assumptions       | [how-to](../how-to/use-a-hypothesis.md)                     | Lean    |
| `obtain`             | unpacks an `∃` or `∧` hypothesis                      | [how-to](../how-to/use-a-hypothesis.md)                     | Lean    |
| `apply?`, `rw?`      | search for a lemma to apply or rewrite with           | [how-to](../how-to/find-a-lemma.md)                         | Lean    |
| `ext`                | proves two functions or strategies equal pointwise    | [how-to](../how-to/hawk-dove-ess.md)                        | Lean    |
| `show`               | restates the goal in an equivalent form               | [how-to](../how-to/hawk-dove-ess.md)                        | Lean    |
| `linear_combination` | proves an equation as a combination of hypotheses     | [2b.3](../tutorial/press-dyson/03-akins-lemma.md)            | Mathlib |

## decide

Proves a goal by finding a decision procedure for it and running it. It works
for concrete statements about natural numbers, integers and finite types, and
fails on real numbers, whose comparisons have no procedure. See [Computation
and the real numbers](../explanation/computation.md).

```lean4
theorem zero_lt_one_nat : (0 : ℕ) < 1 := by
  decide
```

## induction

Proves a statement about every natural number from two cases: `zero`, the
statement for 0, and `succ`, the statement for `n + 1` given the statement for
`n`, which it names.

```lean4
  induction n with
  | zero => rfl
  | succ n step =>
    rw [Finset.sum_range_succ, step]
    ring
```

## rfl

Proves `a = b` when the two sides are equal by definition, by computing both.
It proves equalities only; on an inequality it fails with a type mismatch.

```lean4
theorem payoff_self (hand : Hand) : payoff hand hand = 0 := by
  cases hand <;> rfl
```

## rw

![rw replaces one side of an equation by the other in the
goal](../assets/diagrams/tactic-rw.svg)

`rw [h]`, where `h : a = b`, replaces every `a` in the goal by `b`. After
rewriting it tries to close the goal by reflexivity, which is why `rw [same]`
above finishes its case. Adding `at h'` rewrites a hypothesis instead.

## ring

Proves an equation between expressions in a commutative ring, such as the
real numbers, when it follows from the laws of algebra alone: expanding,
collecting terms and cancelling. It uses no hypotheses.

```lean4
  simp only [expectedPayoff, sum_posture, payoff, mineDove, theirsDove]
  ring
```

## calc

Proves an equation, or a chain of inequalities, as a sequence of steps written
`_ = next := reason`, each step with its own proof, as on paper.

```lean4
    _ = (n : ℤ) ^ 2 - ((0 : ℕ) : ℤ) ^ 2 :=
        Finset.sum_range_sub (fun i : ℕ => (i : ℤ) ^ 2) n
    _ = (n : ℤ) ^ 2 := by simp
```

## push_cast

Moves conversions between number types, which the infoview shows as `↑`, inwards
past arithmetic, so that `↑(i + 1)` becomes `↑i + 1`.

```lean4
        push_cast
        ring
```

## simp

Simplifies the goal with every lemma Mathlib marks for simplification, such as
`0 ^ 2 = 0`. It is powerful but less predictable than `simp only`, which uses
only the lemmas it is given.

## norm_num

![norm_num closes a numerical goal](../assets/diagrams/tactic-normnum.svg)

Proves goals that are arithmetic once definitions are unfolded, such as
inequalities between numerals. Definitions it may unfold are passed in
brackets; without them it treats `payoff` as opaque and makes no progress. It
builds a proof from Mathlib lemmas and never computes with real numbers, which
is why it works where `decide` does not.

```lean4
example : payoff defect cooperate = 5 := by
  norm_num [payoff]
```

## intro

![intro turns a for-all goal into a goal about an arbitrary named
value](../assets/diagrams/tactic-intro.svg)

Proves a goal of the form `∀ x, P x` or `P → Q` by naming the variable or the
hypothesis and moving it into the context. Several names may be given at once,
and a goal `¬ P` is treated as `P → False`.

```lean4
  intro opponent
  cases opponent
```

Before and after `intro opponent`:

```
⊢ StrictlyDominates payoff defect cooperate
```

```
opponent : Action
⊢ payoff cooperate opponent < payoff defect opponent
```

## cases

![cases splits a goal into one goal for each value of a
type](../assets/diagrams/tactic-cases.svg)

Splits a variable of an inductive type into one goal per constructor,
substituting the constructor for the variable in the goal and in every
hypothesis. On `Action` it produces the goals `case cooperate` and
`case defect`.

## The focusing dot

`·`, typed `\.`, focuses on the first remaining goal. The tactics indented
beneath it must close that goal, and Lean reports an error if they do not.

```lean4
  cases opponent
  · norm_num [payoff]
  · exact cooperate_lt_defect_against_defect
```

## exact

![exact closes a goal with a hypothesis that is exactly the
goal](../assets/diagrams/tactic-exact.svg)

`exact e` closes the goal when `e` is a proof of exactly that goal, such as a
theorem proved earlier or a lemma applied to hypotheses.

```lean4
  · exact cooperate_lt_defect_against_defect
```

## The combinator <;>

`t <;> s` runs `t`, then runs `s` on every goal that `t` produced.

```lean4
  cases opponent <;> norm_num [payoff]
```

## have

![have adds a named fact to the context and leaves the goal
unchanged](../assets/diagrams/tactic-have.svg)

Adds a named fact to the context. The fact is often a hypothesis applied to
particular arguments, since a proof of a `∀` statement is a function.

```lean4
  intro claim
  have tempted := claim defect
  norm_num [payoff] at tempted
```

## at

Many tactics act on the goal by default; `at h` makes them act on the
hypothesis `h` instead. In the example above, `norm_num [payoff] at tempted`
reduces the hypothesis to `False`, which closes the goal.

## by_cases

![by_cases splits a goal into a case where a statement holds and a case where it
does not](../assets/diagrams/tactic-bycases.svg)

`by_cases h : P` splits into two goals, `case pos` with `h : P` and `case neg`
with `h : ¬P`. It works for any statement, whether or not a type has
constructors to split on.

```lean4
  by_cases same : deviation = best
  · rw [same]
  · exact le_of_lt (dominant deviation same best)
```

## contradiction

![contradiction closes a goal whose hypotheses include one that cannot
hold](../assets/diagrams/tactic-contradiction.svg)

Closes the goal when the context contains something impossible, such as a
hypothesis `h : a ≠ a` or `h : False`. The goal itself need not be true.

## linarith

![linarith closes a goal when the hypotheses are linear inequalities that contradict
each other](../assets/diagrams/tactic-linarith.svg)

Proves a goal that follows from the hypotheses by adding them and multiplying
them by constants. It works by assuming the goal is false and deriving a
contradiction, so when the hypotheses already contradict each other it proves
any goal. It does not unfold definitions, so `simp only` usually comes first. See
[Prove an inequality](../how-to/prove-an-inequality.md).

```lean4
  · simp only [symbolicPayoff]
    linarith
```

## left

Proves `P ∨ Q` by committing to `P`, leaving `P` as the goal. The tactic
`right` commits to `Q`.

## rcases

Takes a hypothesis apart according to a pattern. `a | b` splits a disjunction
into two goals; `⟨a, b⟩` splits a conjunction into two hypotheses; `_` discards
a part, which then appears in the context with a dagger, as in `right✝`.

On a pair, such as a state of the iterated game, `⟨a, b⟩` names its two
components.

```lean4
  · rcases stable deviation same with worse | ⟨tie, _⟩
    · exact le_of_lt worse
    · exact le_of_eq tie
```

## exact?

Searches the imported libraries for a lemma that closes the goal and reports
it as a suggestion, in the form `Try this: exact ...`. It is for exploring;
the suggestion is then written into the proof in its place.

## trace_state

Prints the current goals as an informational message without changing them,
so that they appear in the output of `lake build`. See [Read a goal without an
infoview](../how-to/goal-without-infoview.md).

```lean4
  trace_state
  intro opponent
```

## constructor

Splits a goal built from a structure into one goal per part. On `P ↔ Q` it
produces the two directions, `P → Q` and `Q → P`.

```lean4
  constructor
  · intro stable
    refine ⟨stable.isSymmetricNash, ?_⟩
```

## refine

`refine e` closes the goal with a term `e` that may contain holes written `?_`.
Each hole becomes a new goal. Above, the first half of a conjunction is
supplied at once and the second is left to prove.

## simp only

`simp only [f, g]` unfolds the definitions `f` and `g`, and simplifies with
the given lemmas only. Plain `simp` would also use every lemma Mathlib marks
for simplification, which is more powerful and less predictable.

## nlinarith

As `linarith`, but it also multiplies pairs of hypotheses together, which
handles products such as a probability times a payoff. It accepts extra facts
as hints in brackets.

## positivity

Proves goals of the form `0 < e` or `0 ≤ e` by the structure of `e`: squares,
sums of non-negative terms, products of positive terms and so on.

## apply

`apply f` closes the goal with the lemma `f` when its conclusion matches,
leaving each of its assumptions as a new goal. See [Use a
hypothesis](../how-to/use-a-hypothesis.md).

## obtain

`obtain ⟨x, h⟩ := e` takes apart a proof `e` of `∃ x, P x` or of `P ∧ Q`,
naming the pieces.

## apply? and rw?

Like `exact?`, these search the imported libraries: `apply?` for a lemma that
applies to the goal, possibly leaving further goals, and `rw?` for an equation
to rewrite with. See [Find a lemma](../how-to/find-a-lemma.md).

## ext

Reduces an equality between functions, or between structures built from
functions such as mixed strategies, to an equality at each argument. After
`ext posture` the goal is about the value at an arbitrary `posture`.

## show

`show P` replaces the goal with `P`, provided the two are the same statement
once definitions are unfolded. It is used to make a goal readable, or to put it
in the form a following tactic expects.

## linear_combination

Proves an equation by naming the combination of hypotheses it follows from.
`linear_combination e₁ + c * e₂` subtracts that combination of the equations
`e₁` and `e₂` from the goal and asks `ring` to check that nothing is left. The
coefficients may be any expressions. When they are wrong it reports
`ring failed` and shows the remainder, which points to the right ones.

```lean4
  simp only [next, transition, prob, Prod.swap_prod_mk] at now_cc now_cd
  linear_combination now_cc + now_cd
```
