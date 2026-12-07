# 4. Quantifiers

Chapter 3 compared two payoffs against one opponent. A strategy is dominant when
it does better against *every* opponent, and in this chapter we say that in Lean,
once for any symmetric two-player game, and then prove it for the Prisoner's
Dilemma.

Create `LeanGT/Dominance.lean` and begin the new file with:

```lean4
import LeanGT.FirstProof

open Action
```

Importing chapter 3's file gives us its theorem, and with it everything that
file imported, including `Action` and `payoff`.

## A definition that is a statement

Here is strict dominance:

```lean4
/-- One strategy strictly dominates another if it pays strictly more against
every strategy the opponent might choose. -/
def StrictlyDominates {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (better worse : Strategy) : Prop :=
  ∀ opponent : Strategy, payoffs worse opponent < payoffs better opponent
```

`payoff` in chapter 2 was a `def` whose type was ℝ, so it produced a number.
This `def` has type `Prop`, so it produces a statement:
`StrictlyDominates payoff defect cooperate` is a claim, which may or may not
have a proof. The symbol `∀`, typed `\forall`, reads 'for every'.

The definition mentions neither `Action` nor our game. It takes any type of
strategies, any payoff function and two strategies to compare. The braces
around `{Strategy : Type}` make that argument *implicit*: Lean works it out from
the payoff function, so we never write it.

## A universal statement

Now the Prisoner's Dilemma:

```lean4
/-- In the Prisoner's Dilemma, defection strictly dominates cooperation. -/
theorem defect_strictlyDominates_cooperate :
    StrictlyDominates payoff defect cooperate := by
  intro opponent
  cases opponent
  · norm_num [payoff]
  · exact cooperate_lt_defect_against_defect
```

`intro opponent` is how we prove a statement that begins with `∀`: take an
arbitrary opponent, name it, and prove the claim for it. With the cursor on the
`cases` line, the infoview shows the opponent above the turnstile, as something
we may now use, and the goal below it:

```
opponent : Action
⊢ payoff cooperate opponent < payoff defect opponent
```

![VS Code with Dominance.lean open, the cursor on the cases line, and the
infoview showing opponent : Action above the
goal](../../assets/screenshots/vscode-ch4.png)

`cases opponent` uses the fact that an `Action` is one of exactly two things,
and replaces the single goal with one goal for each:

```
case cooperate
⊢ payoff cooperate cooperate < payoff defect cooperate

case defect
⊢ payoff cooperate defect < payoff defect defect
```

Each `·`, typed `\.`, works on one of these goals. The first is `3 < 5`, which
`norm_num [payoff]` proves. The second is exactly the theorem of chapter 3, and
`exact` closes a goal by giving a proof of precisely that statement. Here the
proof is the theorem's name.

## Where you are

You have defined a statement for every symmetric game and proved it for one, with
three new tactics: `intro` for `∀`, `cases` to split on the values of a type, and
`exact` to finish with a proof you already have. In chapter 5 you define a Nash
equilibrium.
