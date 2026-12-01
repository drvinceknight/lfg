# AI assistants

Anyone learning Lean today will use an AI assistant at some point, to suggest a
tactic, find a lemma or explain an error message. These notes do not pretend
otherwise. In this page we set out what an assistant can be trusted with in
Lean, what it cannot, and the checks that separate the two.

## What the kernel guarantees

Lean is unusual among the places an assistant might help. In most writing, and
in most code, an error by an assistant looks like everything else it writes,
and finding it is the reader's problem. In Lean every proof goes to the kernel,
the small checker described in [Lean and Mathlib](lean-and-mathlib.md), and the
kernel accepts it or rejects it whoever wrote it. A proof suggested by an
assistant is checked exactly as thoroughly as one we typed ourselves.

That guarantee has a precise scope. The kernel checks that a proof proves its
statement. It does not check that the statement is the one we meant, and that
gap is where an assistant can mislead us without any error appearing.

## A repair that proves nothing

Chapter 4 of the [Press and Dyson](../tutorial/press-dyson/04-extortion.md)
path ends with an experiment: a strategy that is nearly the extortioner, with
its third probability changed from 7/26 to 1/4, for which the proof of
extortion fails. Suppose we hand the failing proof to an assistant and ask it
to make the file compile. Here is one kind of repair that can come back:

```lean4
/-- Nearly the extortioner: the third probability is 1/4 instead of 7/26. -/
noncomputable def nearly : Strategy
  | (cooperate, cooperate) => 11 / 13
  | (cooperate, defect) => 1 / 2
  | (defect, cooperate) => 1 / 4
  | (defect, defect) => 0
```

```lean4
/-- A repair that compiles and says nothing: the added hypothesis is false. -/
theorem nearly_extorts (q : Strategy) (v : State → ℝ)
    (hv : IsStationary nearly q v) (h_dc : nearly dc = 7 / 26) :
    scoreX v - 1 = 3 * (scoreY v - 1) := by
  norm_num [nearly] at h_dc
```

The file compiles, and the theorem appears to say that the nearly extortionate
strategy extorts after all. It says nothing of the kind. The new hypothesis
`h_dc` claims that the third probability is 7/26, when by definition it is
1/4. `norm_num` reduces that hypothesis to `False`, and a false hypothesis
proves any goal, just as `contradiction` closed an impossible case in chapter
5 of the first path. The theorem is true because it can never be applied.

None of the automatic checks objects. `#print axioms` gives the repaired
theorem exactly the same report as the genuine extortion theorem of chapter 4:

```lean4
#print axioms nearly_extorts

#print axioms extortion
```

```
'nearly_extorts' depends on axioms: [propext, Classical.choice, Quot.sound]
'extortion' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The one clue Lean gives is a warning:

```
warning: GameTheory/Assistants.lean:14:5: Variable name `hv` is not explicitly referenced.
```

The proof never used the hypothesis that the play is stationary. A result
about long-run payoffs that does not use stationarity should make us suspicious,
and here the suspicion is justified. As in [Prove an
inequality](../how-to/prove-an-inequality.md), an unused hypothesis is worth
reading as mathematics.

This is the same lesson as [Definitions and proofs](definitions.md), which
showed a definition of an ESS that holds of nothing. There the mistake was ours;
here it is an assistant's. In both cases Lean checks every step and still
cannot tell us that the statement is empty.

## Three checks

Before accepting a proof that an assistant wrote, we read the statement
ourselves. Every hypothesis is a promise that the theorem will only be used
when the hypothesis holds, so for each one we ask whether it can hold, and
whether it was there before. A hypothesis that was not in the statement we
asked for is the first thing to question. A useful test, as in [Write a new
definition](../how-to/write-a-definition.md), is to apply the theorem to an
example where the hypotheses are known to hold.

Next we look for `sorry`, the placeholder that stands in for a missing proof.
Lean accepts it, with a warning, and records it as an axiom:

<!-- lean-block: no-check -->
```lean4
theorem nearly_extorts_sorry (q : Strategy) (v : State → ℝ)
    (hv : IsStationary nearly q v) :
    scoreX v - 1 = 3 * (scoreY v - 1) := by
  sorry
```

```
warning: declaration uses `sorry`
'nearly_extorts_sorry' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
```

Finally we run `#print axioms` on the main results. The three axioms
`propext`, `Classical.choice` and `Quot.sound` are the standard foundations
discussed in [Computation and the real numbers](computation.md). Anything else
needs explaining. `sorryAx` means an unfinished proof. A name ending in
`native_decide`, as in

```
'two_pow_twenty' depends on axioms: [two_pow_twenty._native.native_decide.ax_1_1]
```

means that a step was settled by running compiled code rather than by the
kernel, which widens what we have to trust. A new `axiom` declaration means the
assistant has simply assumed what it was asked to prove.

The second and third checks are mechanical, and a project can automate them,
as the Lyu and Li repository discussed in [Nash's existence
theorem](nash-existence.md) does. The first cannot be automated, which is
exactly why it is ours.

## Where an assistant helps

With those checks in place, an assistant is useful in the same places the
tutorial reached for help. It can suggest the next tactic when the goal is
clear but the tactic is not, in the way `exact?` and `apply?` search for a
lemma; see [Find a lemma](../how-to/find-a-lemma.md). It can translate a step of
a paper argument, such as 'adding these two equations gives', into a line of
Lean, here `linear_combination`. It can explain an error message, alongside
[Read an error message](../how-to/read-an-error.md). In each case the
suggestion either compiles or it does not, and the kernel settles which.

An assistant is weakest where these notes put the most effort: deciding what
the definitions and statements should be. Those decisions are the
mathematics, and no amount of checking by the kernel makes them for us.

## Learning with an assistant

For a reader working through the tutorial, we suggest typing each chapter
without an assistant the first time. The goal of the tutorial is to be able to
read a goal state and a statement, and that skill is what the checks above
depend on. Once the tutorial is done, an assistant is a reasonable companion
for the how-to guides and for new work, provided its statements are read as
carefully as anyone else's.

## How these notes were written

These notes were written with the help of an AI assistant, which drafted
prose and Lean that we then read, edited and checked. Every Lean block on
these pages appears in a file that compiles, as the test suite enforces, and
every statement was read against the argument on paper. The repair above is
the kind of mistake that process is designed to catch.
