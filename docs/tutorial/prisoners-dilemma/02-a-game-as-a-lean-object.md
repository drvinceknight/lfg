# 2. A game as a Lean object

In this chapter we write down the Prisoner's Dilemma. Nothing is proved yet.

Everything in this chapter goes in one new file, `LeanGT/PrisonersDilemma.lean`,
next to the `Hello.lean` of chapter 1. It begins by importing chapter 1's file,
for `temptation` and the real numbers, and the `norm_num` tactic, which we use
from chapter 3:

```lean4
import LeanGT.Hello
import Mathlib.Tactic.NormNum
```

Save `Hello.lean` first. When one of our files imports another, Lean uses the
saved version, and if that has changed since it was last built the infoview
reports that imports are out of date. Click Restart File, at the bottom of the
infoview, and Lean rebuilds it. The same message can appear in every later
chapter, and the same click clears it.

## The actions

A player has two actions, and we give them names:

```lean4
/-- The two actions available to a player in the Prisoner's Dilemma. -/
inductive Action where
  | cooperate
  | defect
```

An `inductive` type is defined by listing the ways of building one. Here there
are two, so `Action` has exactly two values, and Lean knows that these are the
only possibilities.

Their full names are `Action.cooperate` and `Action.defect`. To write the short
names we open the namespace:

```lean4
open Action
```

This lasts only to the end of the file, and it hides nothing: if two opened
namespaces both had a `cooperate`, Lean would refuse the short name as ambiguous
rather than pick one.

## The payoffs

Chapter 1 defined the temptation payoff. The other three are defined the same
way:

```lean4
/-- The reward for mutual cooperation. -/
def reward : ℝ := 3

/-- The punishment for mutual defection. -/
def punishment : ℝ := 1

/-- The sucker's payoff, for cooperating with a defector. -/
def sucker : ℝ := 0

attribute [simp] temptation reward punishment sucker
```

The last line marks the four as *simplification* rules. From chapter 3 onwards,
tactics such as `norm_num` will then replace each name by its value without
being asked.

The payoff to the first player is a function of both players' actions, given by
cases:

```lean4
/-- The payoff to the first player. -/
def payoff : Action → Action → ℝ
  | cooperate, cooperate => reward
  | cooperate, defect => sucker
  | defect, cooperate => temptation
  | defect, defect => punishment
```

Each line is one cell of the payoff matrix. The line
`| defect, cooperate => temptation` says that a defector meeting a cooperator
receives the temptation payoff. Lean checks that the cases are exhaustive: delete
a line and the definition is rejected, with an error naming the missing case.

The game is symmetric, so the second player's payoff is `payoff` with the
arguments swapped, and we only write down the first player's.

## What Lean makes of it

Ask Lean what it now knows:

```lean4
#check Action

#check payoff
```

With the cursor on each line in turn, it answers:

```
Action : Type
payoff : Action → Action → ℝ
```

`Action` is a type, like ℝ in chapter 1. The type of `payoff` reads: give it an
action, then another action, and it returns a real number. We write
`payoff defect cooperate` for the payoff to a defector meeting a cooperator.

## Where you are

You have written the Prisoner's Dilemma as a Lean object: a type with two values,
and a function giving a real number for each pair of them. In chapter 3 you prove
a first statement about it.
