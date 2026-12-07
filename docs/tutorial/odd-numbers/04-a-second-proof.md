# 4. A second proof

There is a proof with no induction at all. Each odd number is the gap between two
consecutive squares, \(2i + 1 = (i + 1)^2 - i^2\), so adding the first \(n\) odd
numbers adds up the gaps from \(0^2\) to \(n^2\). Everything in between cancels,
and what is left is \(n^2 - 0^2\). A sum that collapses like this is called
*telescoping*.

![The squares 0, 1, 4, 9 and 16 on a number line, with the gaps between them
labelled 1, 3, 5 and 7, and the whole span labelled 1 + 3 + 5 + 7 = 4 squared minus
0 squared](../../assets/diagrams/telescope.svg)

## Whole numbers that can be negative

The gaps are differences, and subtraction in `ℕ` stops at zero: in Lean,
\(3 - 5 = 0\) in the natural numbers. So this proof works in `ℤ`, the integers,
typed `\Z`. Writing `(i : ℤ)` turns the natural number `i` into an integer, and
Lean shows such a conversion as `↑i`.

## The proof

Add to `OddNumbers.lean`:

```lean4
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
```

`calc` writes a proof as a chain of equalities, each with its own reason, as on
paper. The chain has three links.

The first rewrites each odd number as a gap between squares. `Finset.sum_congr rfl` says
that two sums over the same range are equal if their terms are, and `intro i _`
takes one term. The goal is then

```
⊢ 2 * ↑i + 1 = ↑(i + 1) ^ 2 - ↑i ^ 2
```

![VS Code with the cursor on push_cast, and the infoview showing the goal with its
conversions written as arrows](../../assets/screenshots/vscode-odd-ch4.png)

Each `↑` is how the infoview shows a conversion from `ℕ` to `ℤ`, the one written
`(i : ℤ)` in the file; it is never typed. `push_cast` moves the conversion
inside, turning `↑(i + 1)` into `↑i + 1`, and `ring` checks the algebra.

The second link is the telescoping itself: `Finset.sum_range_sub` is Mathlib's theorem
that a sum of gaps \(f(i + 1) - f(i)\) collapses to \(f(n) - f(0)\), applied with
\(f(i) = i^2\). The third removes the \(0^2\), which `simp` simplifies away.

## Where you are

You have two proofs of the same formula. The induction is shorter, and works
directly in `ℕ`. The telescoping proof has no induction, and follows the picture
of odd numbers as gaps between squares, at the cost of moving to `ℤ`.

Tutorial 2a, [the Prisoner's
Dilemma](../prisoners-dilemma/01-getting-lean-to-talk-back.md), uses the same
ideas on a game: statements and proofs, goals and tactics, and theorems applied
like functions.
