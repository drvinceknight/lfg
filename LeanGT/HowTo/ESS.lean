import LeanGT.Equilibria

open Action

/-- A strategy is evolutionarily stable if every distinct mutant either does
strictly worse against the resident, or ties against the resident and then
does strictly worse against itself than the resident does against it. -/
def IsESS {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (resident : Strategy) : Prop :=
  ∀ mutant : Strategy, mutant ≠ resident →
    payoffs mutant resident < payoffs resident resident ∨
      (payoffs mutant resident = payoffs resident resident ∧
        payoffs mutant mutant < payoffs resident mutant)

/-- Defection is an evolutionarily stable strategy of the Prisoner's Dilemma. -/
theorem defect_isESS : IsESS payoff defect := by
  intro mutant distinct
  cases mutant
  · left
    norm_num [payoff]
  · contradiction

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
