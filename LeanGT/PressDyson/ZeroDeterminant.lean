import LeanGT.PressDyson.Akin

open Action

/-- **The zero-determinant theorem.** If `p` minus "did we cooperate" is a fixed
combination of the two players' payoffs, every stationary distribution satisfies the
same linear relation between the long-run payoffs, whatever the opponent does. -/
theorem zero_determinant (p q : Strategy) (v : State → ℝ) (α β γ : ℝ)
    (h_cc : p cc - 1 = α * 3 + β * 3 + γ)
    (h_cd : p cd - 1 = α * 0 + β * 5 + γ)
    (h_dc : p dc = α * 5 + β * 0 + γ)
    (h_dd : p dd = α * 1 + β * 1 + γ)
    (hv : IsStationary p q v) :
    α * scoreX v + β * scoreY v + γ = 0 := by
  rcases hv with ⟨_, total, steady⟩
  have lemma_of_akin := akin p q v steady
  rw [h_cc, h_cd, h_dc, h_dd] at lemma_of_akin
  simp only [scoreX, scoreY, payoff, temptation, reward, punishment, sucker]
  linear_combination lemma_of_akin - γ * total

/-- **Extortion.** Against every opponent, the extortioner's surplus over mutual
defection is three times the opponent's. -/
theorem extortion (q : Strategy) (v : State → ℝ)
    (hv : IsStationary extortioner q v) :
    scoreX v - 1 = 3 * (scoreY v - 1) := by
  have h := zero_determinant extortioner q v (1 / 26) (-3 / 26) (1 / 13)
    (by norm_num [extortioner]) (by norm_num [extortioner])
    (by norm_num [extortioner]) (by norm_num [extortioner]) hv
  linear_combination 26 * h

/-- The relation in action: against `allC`, 41/11 − 1 is three times 21/11 − 1. -/
example : scoreX settled - 1 = 3 * (scoreY settled - 1) :=
  extortion allC settled settled_isStationary
