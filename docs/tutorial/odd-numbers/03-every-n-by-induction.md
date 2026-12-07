# 3. Every n, by induction

In this chapter we prove the formula for every \(n\) at once, by induction, as
on paper: it holds for \(n = 0\), and if it holds for \(n\) it holds for
\(n + 1\).

## The theorem

Add to `OddNumbers.lean`:

```lean4
/-- The first `n` odd numbers add up to `n` squared. -/
theorem sum_odd (n : ℕ) : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2 := by
  induction n with
  | zero => rfl
  | succ n step =>
    rw [Finset.sum_range_succ, step]
    ring
```

`theorem` is `example` with a name, here `sum_odd`, so that we can use it later.
`(n : ℕ)` says the statement is about any natural number \(n\).

## The two cases

![A row of cases n = 0, 1, 2 and so on, the first ticked, with an arrow labelled
step from each case to the next](../../assets/diagrams/induction.svg)

`induction n` splits the proof into the two cases of the paper argument, labelled
`zero` and `succ`. With the cursor at the start of the `zero` line, the goal is
the formula for \(n = 0\):

```
⊢ ∑ i ∈ Finset.range 0, (2 * i + 1) = 0 ^ 2
```

An empty sum is 0, and so is \(0^2\), so both sides are equal by definition.
`rfl`, short for *reflexivity*, the fact that everything equals itself, closes a
goal whose two sides compute to the same thing.

In the `succ` case the goal is the formula for \(n + 1\), and above the turnstile
is the assumption that it holds for \(n\), named `step`:

```
n : ℕ
step : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2
⊢ ∑ i ∈ Finset.range (n + 1), (2 * i + 1) = (n + 1) ^ 2
```

![VS Code with the cursor on the rw line, and the infoview showing the succ case,
with step above the turnstile](../../assets/screenshots/vscode-odd-ch3.png)

## The step

`rw` rewrites the goal with equations. `Finset.sum_range_succ` is Mathlib's rule that a
sum up to \(n + 1\) is the sum up to \(n\) plus the last term, and `step` then
replaces that sum up to \(n\) by \(n^2\). What remains is

```
⊢ n ^ 2 + (2 * n + 1) = (n + 1) ^ 2
```

which holds by expanding the square, and `ring` proves equations that hold by
algebra alone.

## Using the theorem

A theorem about every \(n\) can be applied to one, like a function:

```lean4
/-- The case of the first thousand odd numbers, from the general theorem. -/
example : ∑ i ∈ Finset.range 1000, (2 * i + 1) = 1000 ^ 2 :=
  sum_odd 1000
```

No computation happens here. `sum_odd 1000` is the theorem with \(n = 1000\), and
it is already a proof of exactly this statement.

## Where you are

You have proved the formula for every \(n\), with four tactics: `induction`,
`rfl`, `rw` and `ring`. In chapter 4 you prove it again, a different way.
