import GameTheory.PressDyson.Chain
import Mathlib.Tactic.LinearCombination

open Action

/-- **Akin's lemma.** Whatever the opponent plays, at a stationary distribution the
probability of cooperating next round equals the probability of having cooperated
this round. -/
theorem akin (p q : Strategy) (v : State → ℝ) (hv : ∀ t, next p q v t = v t) :
    v cc * (p cc - 1) + v cd * (p cd - 1) + v dc * p dc + v dd * p dd = 0 := by
  have now_cc := hv cc
  have now_cd := hv cd
  simp only [next, transition, prob, Prod.swap_prod_mk] at now_cc now_cd
  linear_combination now_cc + now_cd
