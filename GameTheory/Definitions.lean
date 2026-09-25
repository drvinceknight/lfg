import GameTheory.Capstone

/-- Evolutionary stability stated with the Nash condition as its first clause, in
the style of the `elazarg/GameTheory` library. -/
def IsESSNashFirst {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (resident : Strategy) : Prop :=
  (∀ mutant : Strategy, payoffs mutant resident ≤ payoffs resident resident) ∧
    ∀ mutant : Strategy, mutant ≠ resident →
      payoffs mutant resident = payoffs resident resident →
        payoffs mutant mutant < payoffs resident mutant

/-- Under this definition, the capstone theorem is the first clause. -/
theorem IsESSNashFirst.isSymmetricNash {Strategy : Type}
    {payoffs : Strategy → Strategy → ℝ} {resident : Strategy}
    (stable : IsESSNashFirst payoffs resident) :
    IsSymmetricNash payoffs resident :=
  stable.1

/-- The two definitions of evolutionary stability agree. -/
theorem isESS_iff_isESSNashFirst {Strategy : Type}
    {payoffs : Strategy → Strategy → ℝ} {resident : Strategy} :
    IsESS payoffs resident ↔ IsESSNashFirst payoffs resident := by
  constructor
  · intro stable
    refine ⟨stable.isSymmetricNash, ?_⟩
    intro mutant distinct tie
    rcases stable mutant distinct with worse | ⟨_, second⟩
    · exact absurd tie (ne_of_lt worse)
    · exact second
  · intro stable mutant distinct
    rcases lt_or_eq_of_le (stable.1 mutant) with worse | tie
    · exact Or.inl worse
    · exact Or.inr ⟨tie, stable.2 mutant distinct tie⟩
