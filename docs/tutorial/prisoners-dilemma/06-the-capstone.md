# 6. The capstone

In this chapter we prove, for every symmetric two-player game, that a strictly
dominant strategy is a symmetric Nash equilibrium and that no other strategy is.
Then we apply it to the Prisoner's Dilemma, using the dominance proved in chapter
4.

On paper both halves take a line or two. Let \(s\) strictly dominate every other
strategy. For any deviation \(t \ne s\), dominance in column \(s\) gives
\(u(t, s) < u(s, s)\), so \(s\) is an equilibrium. And if \(t \ne s\) were an
equilibrium, Nash at \(t\) would give \(u(s, t) \le u(t, t)\), while dominance in
column \(t\) gives \(u(t, t) < u(s, t)\), which is impossible. Neither argument
asks what the payoffs are, and neither does the Lean proof.

Create `LeanGT/Capstone.lean` and begin the new file with:

```lean4
import LeanGT.Equilibria
import Mathlib.Tactic.Linarith

open Action
```

## Strict dominance over every strategy

Chapter 4 compared two strategies. A strategy is *strictly dominant* when it
strictly dominates every other one:

```lean4
/-- A strategy is strictly dominant if it strictly dominates every other strategy. -/
def StrictlyDominant {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (best : Strategy) : Prop :=
  ∀ other : Strategy, other ≠ best → StrictlyDominates payoffs best other
```

The symbol `≠`, typed `\ne`, means 'is not equal to', and the arrow after
`other ≠ best` reads 'implies': for every other strategy, if it differs from
`best`, then `best` strictly dominates it.

## A dominant strategy is an equilibrium

```lean4
/-- A strictly dominant strategy is a symmetric Nash equilibrium. -/
theorem StrictlyDominant.isSymmetricNash {Strategy : Type}
    {payoffs : Strategy → Strategy → ℝ} {best : Strategy}
    (dominant : StrictlyDominant payoffs best) : IsSymmetricNash payoffs best := by
  intro deviation
  by_cases same : deviation = best
  · rw [same]
  · exact le_of_lt (dominant deviation same best)
```

The statement reads: for any symmetric game, given a proof `dominant` that `best` is
strictly dominant, `best` is a symmetric Nash equilibrium. The payoff function is
arbitrary, so there is no `norm_num [payoff]` to fall back on, and everything is proved
from `dominant`.

`intro deviation` takes an arbitrary deviation, as in chapter 5. `by_cases` then
splits on whether the deviation is `best` itself, giving one goal that assumes
`same : deviation = best` and one that assumes the opposite. In the first,
`rw [same]` replaces `deviation` with `best`, leaving
`payoffs best best ≤ payoffs best best`, which `rw` closes itself.

In the second, we apply `dominant` like a function, as we applied `claim` in
chapter 5. Given `deviation`, and the proof `same` that it differs from `best`,
it returns `StrictlyDominates payoffs best deviation`. That is itself a statement
about every opponent, so given the opponent `best` it returns
`payoffs deviation best < payoffs best best`. Mathlib's `le_of_lt` turns a strict
inequality into a weak one, and `exact` hands over the result.

## It is the only one

```lean4
/-- A strictly dominant strategy is the only symmetric Nash equilibrium. -/
theorem StrictlyDominant.eq_of_isSymmetricNash {Strategy : Type}
    {payoffs : Strategy → Strategy → ℝ} {best other : Strategy}
    (dominant : StrictlyDominant payoffs best)
    (equilibrium : IsSymmetricNash payoffs other) : other = best := by
  by_cases same : other = best
  · exact same
  · have tempted := equilibrium best
    have beaten := dominant other same other
    linarith
```

If `other` is `best` there is nothing to prove. Otherwise we take the two facts
from the paper proof: `equilibrium best` is Nash at `other` against the deviation
`best`, and `dominant other same other` is dominance in column `other`. With the
cursor on the last line, the infoview shows them together:

```
case neg
Strategy : Type
payoffs : Strategy → Strategy → ℝ
best other : Strategy
dominant : StrictlyDominant payoffs best
equilibrium : IsSymmetricNash payoffs other
same : ¬other = best
tempted : payoffs best other ≤ payoffs other other
beaten : payoffs other other < payoffs best other
⊢ other = best
```

![VS Code with Capstone.lean open, the cursor on the linarith line, and the
infoview showing tempted and beaten above the
goal](../../assets/screenshots/vscode-ch6.png)

`tempted` and `beaten` contradict each other. `linarith`, a Mathlib tactic, finds
contradictions between linear inequalities, and once the assumptions contradict
each other any goal follows, including `other = best`. That is why the file
imports `Mathlib.Tactic.Linarith`.

## The Prisoner's Dilemma

To apply the theorems, we show that defection is strictly dominant. There is
only one other strategy, and chapter 4 proved that defection dominates it:

```lean4
/-- In the Prisoner's Dilemma, defection is strictly dominant. -/
theorem defect_strictlyDominant : StrictlyDominant payoff defect := by
  intro other different
  cases other
  · exact defect_strictlyDominates_cooperate
  · contradiction
```

`intro` can name several things at once: here the other strategy and the
assumption that it differs from `defect`. After `cases other`, the second case
assumes `different : defect ≠ defect`, which cannot hold, and `contradiction`
closes any goal whose assumptions contradict each other.

Both theorems now apply with no further work:

```lean4
/-- Mutual defection is a symmetric Nash equilibrium of the Prisoner's Dilemma. -/
example : IsSymmetricNash payoff defect :=
  defect_strictlyDominant.isSymmetricNash

/-- It is the only one. -/
example (strategy : Action) (equilibrium : IsSymmetricNash payoff strategy) :
    strategy = defect :=
  defect_strictlyDominant.eq_of_isSymmetricNash equilibrium
```

Because the theorems are named `StrictlyDominant.isSymmetricNash` and
`StrictlyDominant.eq_of_isSymmetricNash`, Lean lets us write them after any proof
of `StrictlyDominant`, with a dot.

## Where you are

You have proved that in every symmetric two-player game, a strictly dominant
strategy is the one and only symmetric Nash equilibrium, and that in the
Prisoner's Dilemma of chapter 2 it is mutual defection. In chapter 7 you prove
the same for every Prisoner's Dilemma, whatever its payoffs.
