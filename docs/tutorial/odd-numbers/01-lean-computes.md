# 1. Lean computes

In this chapter we install Lean, create a project and ask Lean to add up the
first ten odd numbers. If you have already installed Lean and created the
`LeanGT` project, in another tutorial for instance, skip to [A first
file](#a-first-file).

## Install Lean

Follow the [official installation instructions](https://lean-lang.org/install/):
install VS Code and its Lean 4 extension, then let the extension's setup guide
install Lean itself. We need the editor because Lean answers us in a pane of it
called the *infoview*. Readers who prefer Neovim can follow [Set up Neovim for
Lean](../../how-to/neovim.md) instead. Once Lean is installed, open a new
terminal, so that its commands are found.

## Create a project

In the terminal, from whichever directory should hold the project:

```sh
lake +leanprover/lean4:v4.33.1 new LeanGT math
cd LeanGT
```

This creates a directory `LeanGT` containing a project that uses Lean 4.33.1, the
version these notes were written with, and Mathlib, its library of mathematics.
It downloads about ten gigabytes and takes several minutes.

Open `lakefile.toml` and put a `#` at the start of this line, which turns on
style checks meant for contributions to Mathlib:

```toml
# weak.linter.mathlibStandardSet = true
```

Finally, open the `LeanGT` directory in VS Code with File, Open Folder.

## A first file

Create a file `LeanGT/OddNumbers.lean`, that is, a file `OddNumbers.lean` inside
the inner `LeanGT` directory. Everything in this tutorial goes in it. It begins:

```lean4
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
```

The imports bring in finite sums and the `ring` tactic from Mathlib. Then ask
Lean for two numbers:

```lean4
#eval ∑ i ∈ Finset.range 10, (2 * i + 1)

#eval 10 ^ 2
```

To type `∑` and `∈`, type `\sum` and `\in`, each followed by a space.

## What Lean says back

Put the cursor on the first `#eval` and the infoview shows `100`; on the second
it shows `100` too. The infoview answers for the line the cursor is on.

![VS Code with OddNumbers.lean open, the cursor on the first #eval, and the
infoview showing 100](../../assets/screenshots/vscode-odd-ch1.png)

`Finset.range 10` is the numbers \(0, 1, \dots, 9\), and
`∑ i ∈ Finset.range 10, (2 * i + 1)` adds up \(2i + 1\) for each of them: the
first ten odd numbers. `#eval` runs that sum, as a program would. Lean is a
programming language as well as a proof assistant, and on whole numbers it can
compute exactly.

## Where you are

You have installed Lean, and it has added up the first ten odd numbers and found
\(10^2\). In chapter 2 you turn that observation into a statement, and prove it.
