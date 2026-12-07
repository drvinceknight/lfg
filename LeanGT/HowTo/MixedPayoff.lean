import LeanGT.HowTo.ESS
import Mathlib.Analysis.Convex.StdSimplex

/-- The expected payoff to a player using the mixed strategy `mine` against an
opponent using `theirs`: each pair of actions contributes its payoff, weighted
by the probability that the pair is played. -/
def expectedPayoff {Action : Type} [Fintype Action] (payoff : Action → Action → ℝ)
    (mine theirs : stdSimplex ℝ Action) : ℝ :=
  ∑ first, ∑ second, mine first * theirs second * payoff first second

/-- Against pure strategies, the expected payoff is the entry of the matrix. -/
theorem expectedPayoff_vertex {Action : Type} [Fintype Action] [DecidableEq Action]
    (payoff : Action → Action → ℝ) (first second : Action) :
    expectedPayoff payoff (stdSimplex.vertex first) (stdSimplex.vertex second) =
      payoff first second := by
  simp [expectedPayoff, Pi.single_apply]

/-- Every ESS is a symmetric Nash equilibrium, for mixed strategies as for pure. -/
example {Action : Type} [Fintype Action] {payoff : Action → Action → ℝ}
    {resident : stdSimplex ℝ Action} (stable : IsESS (expectedPayoff payoff) resident) :
    IsSymmetricNash (expectedPayoff payoff) resident :=
  stable.isSymmetricNash
