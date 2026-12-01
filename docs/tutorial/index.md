# Tutorial

The tutorial is two guided paths, each meant to be followed in order, typing
along the way. The first runs from an empty directory to a proved theorem.
Nothing in it is optional, and nothing in it asks the reader to make a choice.
The second is optional and builds on the first.

The first path is six chapters.

1. [A first conversation with Lean](01-getting-lean-to-talk-back.md). Installing
   the toolchain and confirming that Lean responds.
2. [A game as a Lean object](02-a-game-as-a-lean-object.md). Writing down the
   Prisoner's Dilemma.
3. [The first proof](03-the-first-proof.md). Showing that defection beats
   cooperation against a defector.
4. [Quantifiers](04-quantifiers.md). Defining strict dominance in general, then
   applying it.
5. [Two definitions](05-two-definitions.md). Symmetric Nash equilibrium and
   evolutionary stability.
6. [The capstone](06-the-capstone.md). Proving that an ESS is a symmetric Nash
   equilibrium.

By the end we will have met roughly ten tactics. That is a small fraction of
Lean, and it is enough to state and prove a real theorem.

## A second path

[Press and Dyson](press-dyson/index.md) continues from the capstone into the
iterated Prisoner's Dilemma. Over five chapters it formalises memory-one
strategies, Akin's lemma and Press and Dyson's zero-determinant theorem, proves
that their extortionate strategy extorts every opponent, and shows that the
naive converse of the theorem is false.
