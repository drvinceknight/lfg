import LeanGT.PressDyson.ZeroDeterminant
import Mathlib.Tactic.Linarith

open Action

/-- Always defecting also fixes a linear relation, against every opponent. -/
theorem allD_relation (q : Strategy) (v : State → ℝ) (hv : IsStationary allD q v) :
    -(scoreX v - 1) = 4 * (scoreY v - 1) := by
  rcases hv with ⟨_, total, steady⟩
  have never_cc := steady cc
  have never_cd := steady cd
  simp only [next, transition, prob, allD, zero_mul, mul_zero, add_zero]
    at never_cc never_cd
  simp only [scoreX, scoreY, payoff, temptation, reward, punishment, sucker]
  linarith

/-- But always defecting is not a zero-determinant strategy. -/
theorem allD_not_zero_determinant :
    ¬ ∃ α β γ : ℝ,
      allD cc - 1 = α * 3 + β * 3 + γ ∧ allD cd - 1 = α * 0 + β * 5 + γ ∧
        allD dc = α * 5 + β * 0 + γ ∧ allD dd = α * 1 + β * 1 + γ := by
  intro claim
  rcases claim with ⟨α, β, γ, h_cc, h_cd, h_dc, h_dd⟩
  simp only [allD] at h_cc h_cd h_dc h_dd
  linarith
