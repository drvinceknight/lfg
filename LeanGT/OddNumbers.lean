import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

#eval ∑ i ∈ Finset.range 10, (2 * i + 1)

#eval 10 ^ 2

/-- The first ten odd numbers add up to ten squared. -/
example : ∑ i ∈ Finset.range 10, (2 * i + 1) = 10 ^ 2 := by
  decide

/-- The first `n` odd numbers add up to `n` squared. -/
theorem sum_odd (n : ℕ) : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2 := by
  induction n with
  | zero => rfl
  | succ n step =>
    rw [Finset.sum_range_succ, step]
    ring

/-- The case of the first thousand odd numbers, from the general theorem. -/
example : ∑ i ∈ Finset.range 1000, (2 * i + 1) = 1000 ^ 2 :=
  sum_odd 1000

/-- The same statement in the integers, proved by telescoping: each odd number is
the gap between two consecutive squares. -/
theorem sum_odd_telescope (n : ℕ) :
    ∑ i ∈ Finset.range n, (2 * (i : ℤ) + 1) = (n : ℤ) ^ 2 := by
  calc ∑ i ∈ Finset.range n, (2 * (i : ℤ) + 1)
      = ∑ i ∈ Finset.range n, (((i + 1 : ℕ) : ℤ) ^ 2 - (i : ℤ) ^ 2) := by
        apply Finset.sum_congr rfl
        intro i _
        push_cast
        ring
    _ = (n : ℤ) ^ 2 - ((0 : ℕ) : ℤ) ^ 2 :=
        Finset.sum_range_sub (fun i : ℕ => (i : ℤ) ^ 2) n
    _ = (n : ℤ) ^ 2 := by simp
