# Prove that an ESS is a Nash equilibrium

This page defines an evolutionarily stable strategy, checks the definition on the
Prisoner's Dilemma, and proves that every ESS is a symmetric Nash equilibrium. It
uses `IsSymmetricNash` from [chapter
5](../tutorial/prisoners-dilemma/05-nash-equilibrium.md) of the tutorial, and the
code lives in `LeanGT/HowTo/ESS.lean`, which begins with `import LeanGT.Equilibria`.

## The definition

A resident strategy is evolutionarily stable if every mutant that differs from it
either does strictly worse against the resident, or ties against the resident and
then does strictly worse against itself than the resident does against it. This
is the condition of Maynard Smith and Price:

```lean4
/-- A strategy is evolutionarily stable if every distinct mutant either does
strictly worse against the resident, or ties against the resident and then
does strictly worse against itself than the resident does against it. -/
def IsESS {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (resident : Strategy) : Prop :=
  ∀ mutant : Strategy, mutant ≠ resident →
    payoffs mutant resident < payoffs resident resident ∨
      (payoffs mutant resident = payoffs resident resident ∧
        payoffs mutant mutant < payoffs resident mutant)
```

The symbols `∨` and `∧`, typed `\or` and `\and`, are 'or' and 'and'. The
hypothesis `mutant ≠ resident` matters: without it the resident is its own
mutant, the definition asks for a payoff strictly less than itself, and no
strategy is stable. Lean would accept that version too; see [Definitions and
proofs](../explanation/definitions.md).

## Checking it on the Prisoner's Dilemma

Defection is an ESS:

```lean4
/-- Defection is an evolutionarily stable strategy of the Prisoner's Dilemma. -/
theorem defect_isESS : IsESS payoff defect := by
  intro mutant distinct
  cases mutant
  · left
    norm_num [payoff]
  · contradiction
```

A cooperating mutant does strictly worse against defection, so `left` chooses
the first side of the disjunction and `norm_num` checks `0 < 1`. The defecting
mutant is not a mutant at all, and `contradiction` uses the impossible
hypothesis `distinct : defect ≠ defect`.

## Every ESS is Nash

On paper: take any deviation. If it is the resident there is nothing to show.
Otherwise the ESS condition gives a strict inequality or an equality against the
resident, and either implies the weak inequality that Nash asks for.

```lean4
/-- Every evolutionarily stable strategy is a symmetric Nash equilibrium. -/
theorem IsESS.isSymmetricNash {Strategy : Type} {payoffs : Strategy → Strategy → ℝ}
    {resident : Strategy} (stable : IsESS payoffs resident) :
    IsSymmetricNash payoffs resident := by
  intro deviation
  by_cases same : deviation = resident
  · rw [same]
  · rcases stable deviation same with worse | ⟨tie, _⟩
    · exact le_of_lt worse
    · exact le_of_eq tie
```

The proof follows the [capstone](../tutorial/prisoners-dilemma/06-the-capstone.md)
of the tutorial until the second case. There, `stable deviation same` is a proof of
the disjunction for this deviation, and `rcases` takes it apart. The pattern
`worse | ⟨tie, _⟩` names the first alternative `worse` and the two halves of the
second `tie` and `_`, giving two goals:

```
case neg.inl
worse : payoffs deviation resident < payoffs resident resident
⊢ payoffs deviation resident ≤ payoffs resident resident

case neg.inr
tie : payoffs deviation resident = payoffs resident resident
right✝ : payoffs deviation deviation < payoffs resident deviation
⊢ payoffs deviation resident ≤ payoffs resident resident
```

`le_of_lt` and `le_of_eq` turn a strict inequality and an equality into a weak
one. The underscore left the second half of the conjunction unnamed, shown as
`right✝`, and the proof never uses it. That half is the second-order condition,
the part of the ESS that is stronger than Nash, and the Lean proof makes it
plain that the Nash property comes from the first-order condition alone.

Because `IsESS` and `IsSymmetricNash` take any type of strategies, the theorem
applies unchanged to [mixed strategies](mixed-payoff.md), as [Verify a mixed ESS
in Hawk-Dove](hawk-dove-ess.md) shows. A different but equivalent definition of
an ESS gives a very different proof, as [Definitions and
proofs](../explanation/definitions.md) discusses.
