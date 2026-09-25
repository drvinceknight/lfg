import GameTheory.HowTo.MixedPayoff
import Mathlib.Tactic.Linarith

namespace HawkDove

/-- The two postures in the Hawk-Dove game. -/
inductive Posture where
  | hawk
  | dove
  deriving Repr, DecidableEq

open Posture

/-- There are exactly two postures. -/
instance : Fintype Posture where
  elems := {hawk, dove}
  complete := by
    intro posture
    cases posture <;> simp

/-- A sum over postures has two terms. -/
theorem sum_posture (f : Posture → ℝ) : ∑ posture, f posture = f hawk + f dove :=
  Fintype.sum_eq_add hawk dove (by decide) (by
    intro posture both
    cases posture <;> simp at both)

/-- The two probabilities of a mixed strategy add up to one. -/
theorem total (strategy : stdSimplex ℝ Posture) :
    strategy hawk + strategy dove = 1 := by
  rw [← sum_posture]
  exact stdSimplex.sum_eq_one strategy

/-- The payoff to the first player when the resource is worth 2 and a fight
costs 4: two hawks split the value and the cost, a hawk takes everything from a
dove, and two doves share. -/
def payoff : Posture → Posture → ℝ
  | hawk, hawk => -1
  | hawk, dove => 2
  | dove, hawk => 0
  | dove, dove => 1

/-- The expected payoff depends only on how often each player is a hawk. -/
theorem expectedPayoff_eq (mine theirs : stdSimplex ℝ Posture) :
    expectedPayoff payoff mine theirs =
      1 + mine hawk - theirs hawk - 2 * mine hawk * theirs hawk := by
  have mineDove : mine dove = 1 - mine hawk := by linarith [total mine]
  have theirsDove : theirs dove = 1 - theirs hawk := by linarith [total theirs]
  simp only [expectedPayoff, sum_posture, payoff, mineDove, theirsDove]
  ring

/-- The mixed strategy that plays hawk and dove with equal probability. -/
noncomputable def halfHawk : stdSimplex ℝ Posture :=
  ⟨fun _ => 1 / 2, fun _ => by norm_num, by rw [sum_posture]; norm_num⟩

/-- Playing hawk half the time is an evolutionarily stable strategy. -/
theorem halfHawk_isESS : IsESS (expectedPayoff payoff) halfHawk := by
  intro mutant distinct
  have half : halfHawk hawk = 1 / 2 := rfl
  have moved : mutant hawk ≠ 1 / 2 := by
    intro same
    apply distinct
    ext posture
    cases posture
    · rw [same]
      rfl
    · show mutant dove = 1 / 2
      linarith [total mutant]
  right
  constructor
  · rw [expectedPayoff_eq, expectedPayoff_eq, half]
    ring
  · rw [expectedPayoff_eq, expectedPayoff_eq, half]
    have gap : mutant hawk - 1 / 2 ≠ 0 := sub_ne_zero.mpr moved
    have square := mul_self_pos.mpr gap
    nlinarith

/-- It is therefore a symmetric Nash equilibrium, by the capstone of the tutorial. -/
theorem halfHawk_isSymmetricNash : IsSymmetricNash (expectedPayoff payoff) halfHawk :=
  halfHawk_isESS.isSymmetricNash

/-- Always playing hawk is not: against a hawk, a dove does better. -/
theorem not_hawk_isSymmetricNash :
    ¬ IsSymmetricNash (expectedPayoff payoff) (stdSimplex.vertex hawk) := by
  intro claim
  have tempted := claim (stdSimplex.vertex dove)
  rw [expectedPayoff_vertex, expectedPayoff_vertex] at tempted
  norm_num [payoff] at tempted

end HawkDove
