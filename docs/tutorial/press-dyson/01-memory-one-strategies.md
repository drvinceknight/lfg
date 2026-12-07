# 1. Memory-one strategies

In the iterated Prisoner's Dilemma a *memory-one* strategy decides how to play
using only the previous round. There are four things the previous round can
have been, so a memory-one strategy is four probabilities of cooperating:
\(p = (p_1, p_2, p_3, p_4)\), after mutual cooperation, after we cooperated and
the opponent defected, after we defected and the opponent cooperated, and after
mutual defection. This chapter writes that down.

Create `LeanGT/PressDyson/Strategies.lean`. We build on the `Action` type and
`payoff` function of the Prisoner's Dilemma tutorial, so the file begins:

```lean4
import LeanGT.PrisonersDilemma

open Action

/-- A state is what happened last round: our action, then the opponent's. -/
abbrev State := Action × Action
```

`Action × Action` is the type of pairs of actions, written `(cooperate, defect)`
and so on. `abbrev` introduces a name that Lean unfolds freely, so a `State` is
a pair and every fact about pairs applies to it. There are four states, and we
name them so that statements stay readable:

```lean4
/-- Mutual cooperation. -/
abbrev cc : State := (cooperate, cooperate)
/-- We cooperated and the opponent defected. -/
abbrev cd : State := (cooperate, defect)
/-- We defected and the opponent cooperated. -/
abbrev dc : State := (defect, cooperate)
/-- Mutual defection. -/
abbrev dd : State := (defect, defect)
```

## A strategy is a function

A memory-one strategy assigns a probability to each state, so it is a function
from states to real numbers:

```lean4
/-- A memory-one strategy: the probability of cooperating after each state, with the
state written from the strategy's own point of view. -/
abbrev Strategy := State → ℝ
```

This is the same move as `payoff` in the Prisoner's Dilemma tutorial, which was
a function from two actions to a real number. Nothing in the type says the
values lie between zero and one. We add that condition where a result needs it.

The two unconditional strategies ignore the state:

```lean4
/-- Always cooperate. -/
def allC : Strategy := fun _ => 1

/-- Always defect. -/
def allD : Strategy := fun _ => 0
```

`fun _ => 1` is the function that returns 1 whatever it is given; the
underscore says that the argument is not used. Tit for tat looks only at the
opponent's last action, which is the second component of the state:

```lean4
/-- Tit for tat: cooperate exactly when the opponent cooperated. -/
def tft : Strategy
  | (_, cooperate) => 1
  | (_, defect) => 0
```

The pattern `(_, cooperate)` matches every state in which the opponent
cooperated, whatever we did.

## The extortioner

Press and Dyson's example of an extortionate strategy, for the payoffs 3, 0, 5
and 1 of the Prisoner's Dilemma tutorial, is \(p = (11/13, 1/2, 7/26, 0)\):

```lean4
/-- Press and Dyson's extortionate strategy for the payoffs 3, 0, 5, 1. -/
noncomputable def extortioner : Strategy
  | (cooperate, cooperate) => 11 / 13
  | (cooperate, defect) => 1 / 2
  | (defect, cooperate) => 7 / 26
  | (defect, defect) => 0
```

Division of real numbers cannot be run as a program, so without
`noncomputable` Lean refuses the definition. The keyword says that we only
intend to reason about this function, never to evaluate it. `payoff` did not
need it because 3, 0, 5 and 1 involve no division. [Computation and the real
numbers](../../explanation/computation.md) explains the distinction.

## Whose point of view

Each player reads the state from its own side. When we cooperated and the
opponent defected, the state is `cd` for us and `dc` for the opponent. Swapping
the two components of a pair is `Prod.swap`:

```lean4
/-- Tit for tat after the opponent defected while we cooperated. -/
example : tft cd = 0 := rfl

/-- The opponent sees the state the other way round. -/
example : cd.swap = dc := rfl
```

Both close with `rfl`, because both sides compute to the same thing. This swap
is the source of a well-known subtlety in Press and Dyson's paper, where the
opponent's strategy appears as \((q_1, q_3, q_2, q_4)\) in our ordering. In Lean
it is not a convention to remember but a function we apply, and chapter 2 uses
it exactly once.

## Where you are

You have written a memory-one strategy as a function from four states to the
reals, and defined four of them: `allC`, `allD`, `tft` and `extortioner`. In
chapter 2 you let two strategies play.
