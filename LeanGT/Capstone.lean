import LeanGT.Equilibria
import Mathlib.Tactic.Linarith

open Action

/-- A strategy is strictly dominant if it strictly dominates every other strategy. -/
def StrictlyDominant {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (best : Strategy) : Prop :=
  ∀ other : Strategy, other ≠ best → StrictlyDominates payoffs best other

/-- A strictly dominant strategy is a symmetric Nash equilibrium. -/
theorem StrictlyDominant.isSymmetricNash {Strategy : Type}
    {payoffs : Strategy → Strategy → ℝ} {best : Strategy}
    (dominant : StrictlyDominant payoffs best) : IsSymmetricNash payoffs best := by
  intro deviation
  by_cases same : deviation = best
  · rw [same]
  · exact le_of_lt (dominant deviation same best)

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

/-- In the Prisoner's Dilemma, defection is strictly dominant. -/
theorem defect_strictlyDominant : StrictlyDominant payoff defect := by
  intro other different
  cases other
  · exact defect_strictlyDominates_cooperate
  · contradiction

/-- Mutual defection is a symmetric Nash equilibrium of the Prisoner's Dilemma. -/
example : IsSymmetricNash payoff defect :=
  defect_strictlyDominant.isSymmetricNash

/-- It is the only one. -/
example (strategy : Action) (equilibrium : IsSymmetricNash payoff strategy) :
    strategy = defect :=
  defect_strictlyDominant.eq_of_isSymmetricNash equilibrium
