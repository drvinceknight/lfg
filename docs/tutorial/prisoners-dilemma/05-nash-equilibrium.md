# 5. Nash equilibrium

In this chapter we define a symmetric Nash equilibrium, for any symmetric game, and
check the definition against the Prisoner's Dilemma: mutual defection is an equilibrium
and mutual cooperation is not.

Create `LeanGT/Equilibria.lean` and begin the new file with:

```lean4
import LeanGT.Dominance

open Action
```

## The definition

A strategy is a symmetric Nash equilibrium when, with the opponent playing it,
no deviation pays more than playing it too:

```lean4
/-- A strategy is a symmetric Nash equilibrium if, when the opponent plays it,
no deviation pays strictly more than playing it too. -/
def IsSymmetricNash {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (candidate : Strategy) : Prop :=
  ∀ deviation : Strategy, payoffs deviation candidate ≤ payoffs candidate candidate
```

This has the shape of `StrictlyDominates`: a `def` producing a `Prop`, with a `∀`
over strategies. The symbol `≤` is typed `\le`. Since the game is symmetric, one
player's incentive to deviate is the same statement as the other's, so a single
inequality covers both.

## An equilibrium

Mutual defection is a symmetric Nash equilibrium:

```lean4
/-- Mutual defection is a symmetric Nash equilibrium of the Prisoner's Dilemma. -/
theorem defect_isSymmetricNash : IsSymmetricNash payoff defect := by
  intro deviation
  cases deviation <;> norm_num [payoff]
```

The proof is chapter 4's, except that both cases are proved the same way:
`0 ≤ 1` and `1 ≤ 1`. The combinator `<;>` runs the tactic on its right on every
goal that the tactic on its left produces, so one line handles both.

## Not an equilibrium

A definition should also rule out what it ought to. Mutual cooperation is not an
equilibrium, since a cooperator facing a cooperator gains by defecting:

```lean4
/-- Mutual cooperation is not: a cooperator facing a cooperator gains by
defecting. -/
theorem not_cooperate_isSymmetricNash : ¬ IsSymmetricNash payoff cooperate := by
  intro claim
  have tempted := claim defect
  norm_num [payoff] at tempted
```

The symbol `¬`, typed `\not`, is negation. To prove that something is false we
assume it and derive a contradiction, so `intro claim` names the assumption that
cooperation is an equilibrium, and the goal becomes `False`.

`claim` says something about every deviation, and we may apply it to one, as
if it were a function: `claim defect` is the inequality for the deviation
`defect`. `have` records it under the name `tempted`. With the cursor on the last
line, the infoview shows both:

```
claim : IsSymmetricNash payoff cooperate
tempted : payoff defect cooperate ≤ payoff cooperate cooperate
⊢ False
```

![VS Code with Equilibria.lean open, the cursor on the last line, and the
infoview showing claim and tempted above the goal
False](../../assets/screenshots/vscode-ch5.png)

`tempted` says that 5 is at most 3. The last line runs `norm_num` on `tempted`
rather than on the goal, which is what `at tempted` asks for. That turns
`tempted` into `False`, and an assumption that is `False` proves anything, so the
proof is finished.

## Where you are

You have a definition of symmetric Nash equilibrium that accepts mutual defection
and rejects mutual cooperation. You have met `<;>`, `have` and `at`, and seen
that an assumption about every strategy can be applied to one of them like a
function. In chapter 6 you use that to prove a theorem about every symmetric
game.
