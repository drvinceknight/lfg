# The odd numbers

This is tutorial 1, and the place to start. It proves one formula,
that the first \(n\) odd numbers add up to \(n^2\):

\[
1 + 3 + 5 + \dots + (2n - 1) = n^2.
\]

![Squares of side 1, 2, 3 and 4 built from L-shaped layers of 1, 3, 5 and 7
cells](../../assets/diagrams/oddsquares.svg)

We compute the sum, check one case, and prove the formula for every \(n\), in
four short chapters, all in one file.

1. [Lean computes](01-lean-computes.md). Installing Lean, and adding up the first
   ten odd numbers.
2. [Checking one case](02-checking-one-case.md). A statement, and a proof of it
   by computation.
3. [Every n, by induction](03-every-n-by-induction.md). The formula for every
   \(n\).
4. [A second proof](04-a-second-proof.md). The same formula by telescoping, with
   the odd numbers as gaps between squares.
