import LeanGT.Dominance

open Action

/-- A strategy is a symmetric Nash equilibrium if, when the opponent plays it,
no deviation pays strictly more than playing it too. -/
def IsSymmetricNash {Strategy : Type} (payoffs : Strategy → Strategy → ℝ)
    (candidate : Strategy) : Prop :=
  ∀ deviation : Strategy, payoffs deviation candidate ≤ payoffs candidate candidate

/-- Mutual defection is a symmetric Nash equilibrium of the Prisoner's Dilemma. -/
theorem defect_isSymmetricNash : IsSymmetricNash payoff defect := by
  intro deviation
  cases deviation <;> norm_num [payoff]

/-- Mutual cooperation is not: a cooperator facing a cooperator gains by
defecting. -/
theorem not_cooperate_isSymmetricNash : ¬ IsSymmetricNash payoff cooperate := by
  intro claim
  have tempted := claim defect
  norm_num [payoff] at tempted
