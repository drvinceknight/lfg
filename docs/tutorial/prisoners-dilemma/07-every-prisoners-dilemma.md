# 7. Every Prisoner's Dilemma

So far the payoffs have been 3, 0, 5 and 1. A Prisoner's Dilemma is any game in
which the temptation \(T\), reward \(R\), punishment \(P\) and sucker's payoff
\(S\) satisfy \(T > R > P > S\). In this chapter we prove that in every such game
mutual defection is the only symmetric Nash equilibrium, although mutual
cooperation, with \(R > P\), pays both players more.

Create `LeanGT/Dilemma.lean` and begin the new file with:

```lean4
import LeanGT.Capstone

open Action
```

## Payoffs as assumptions

Instead of numbers, we take any payoff function `game` on the two actions, and
assume the two inequalities that make defection dominant: \(T > R\) and
\(P > S\).

```lean4
/-- In any game on two actions where defecting pays more, both against a cooperator
and against a defector, defection is strictly dominant. -/
theorem defect_strictlyDominant_of_lt {game : Action → Action → ℝ}
    (greedy : game cooperate cooperate < game defect cooperate)
    (fearful : game cooperate defect < game defect defect) :
    StrictlyDominant game defect := by
  intro other different opponent
  cases other
  · cases opponent
    · exact greedy
    · exact fearful
  · contradiction
```

`greedy` says that against a cooperator, defecting pays more: \(R < T\).
`fearful` says the same against a defector: \(S < P\). They are ordinary
assumptions, named so that the proof can use them.

The proof follows chapter 6's proof that defection is dominant, with one more
`cases`, on the opponent. After `intro` and the two `cases`, the goal against a
cooperator is `game cooperate cooperate < game defect cooperate`, which is
exactly `greedy`, and against a defector it is exactly `fearful`. There is no
arithmetic to do, so `exact` hands over the assumption.

## The dilemma

The capstone of chapter 6 now finishes the job:

```lean4
/-- In every Prisoner's Dilemma, mutual defection is the only symmetric Nash
equilibrium. -/
theorem dilemma {game : Action → Action → ℝ}
    (greedy : game cooperate cooperate < game defect cooperate)
    (fearful : game cooperate defect < game defect defect)
    (strategy : Action) (equilibrium : IsSymmetricNash game strategy) :
    strategy = defect :=
  (defect_strictlyDominant_of_lt greedy fearful).eq_of_isSymmetricNash equilibrium
```

The theorem needs only \(T > R\) and \(P > S\). The third inequality, \(R > P\),
plays no part in the proof: it is what makes the only equilibrium worse for
both players than mutual cooperation, and so what makes the game a dilemma.

The game of chapter 2 is one instance. Its two assumptions are a computation and
the theorem of chapter 3:

```lean4
/-- The game of chapter 2 is a Prisoner's Dilemma. -/
example (strategy : Action) (equilibrium : IsSymmetricNash payoff strategy) :
    strategy = defect :=
  dilemma (by norm_num [payoff]) cooperate_lt_defect_against_defect strategy equilibrium
```

`(by norm_num [payoff])` is a tactic proof written in place, in brackets, so that
it can be given as an argument: it proves `greedy` for these payoffs, \(3 < 5\).

## Where you are

You have proved that in every Prisoner's Dilemma mutual defection is the only
symmetric Nash equilibrium, from a general theorem about every symmetric game.
Across the seven chapters you have met nine tactics: `norm_num`, `intro`,
`cases`, `exact`, `have`, `by_cases`, `rw`, `contradiction` and `linarith`, with
the combinator `<;>`.

## Where next

The optional [Press and Dyson](../press-dyson/index.md) tutorial continues into the
iterated Prisoner's Dilemma and proves that a memory-one strategy can extort
every opponent. The how-to guides cover particular tasks, including [proving
that an evolutionarily stable strategy is a Nash equilibrium](../../how-to/ess.md)
and [working with mixed strategies](../../how-to/mixed-payoff.md).

For game theory well beyond these notes, the
[`elazarg/GameTheory`](https://github.com/elazarg/GameTheory) library formalises
Nash, correlated and Bayesian equilibria, repeated games and mechanism design,
and proves the existence of mixed Nash equilibria. We read it at commit
[`1dba332`](https://github.com/elazarg/GameTheory/tree/1dba33272108204204758c6eaa5ef8ce49a428c5),
on 24 September 2026.
