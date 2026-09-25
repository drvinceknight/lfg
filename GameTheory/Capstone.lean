import GameTheory.Equilibria

open Action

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

/-- Mutual defection is Nash again, this time as a consequence of stability. -/
example : IsSymmetricNash payoff defect :=
  defect_isESS.isSymmetricNash
