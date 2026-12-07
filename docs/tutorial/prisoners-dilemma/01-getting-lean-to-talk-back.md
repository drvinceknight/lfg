# 1. A first conversation with Lean

In this chapter we install Lean, create a project and ask Lean a first question.
Nothing is proved yet. If you have already installed Lean and created the
`LeanGT` project, in the odd numbers tutorial for instance, skip to [A first
file](#a-first-file). The installation downloads about ten gigabytes, most of it
the Mathlib library, so it is best started on a good connection.

## Install Lean

Follow the [official installation instructions](https://lean-lang.org/install/):
install VS Code and its Lean 4 extension, then let the extension's setup guide
install Lean itself. We need the editor because Lean answers us in a pane of it
called the *infoview*, which we watch in every chapter. Readers who prefer Neovim
can follow [Set up Neovim for Lean](../../how-to/neovim.md) instead.

Once Lean is installed, open a new terminal, so that its commands are found.

## Create a project

In the terminal, from whichever directory should hold the project:

```sh
lake +leanprover/lean4:v4.33.1 new LeanGT math
cd LeanGT
```

This creates a directory `LeanGT` containing a project that uses Lean 4.33.1, the
version these notes were written with, and Mathlib, which provides the real
numbers among much else. It takes several minutes.

Open `lakefile.toml` and put a `#` at the start of this line, which turns on
style checks meant for contributions to Mathlib:

```toml
# weak.linter.mathlibStandardSet = true
```

Finally, open the `LeanGT` directory in VS Code with File, Open Folder.

## A first file

Create a file `LeanGT/Hello.lean`, that is, a file `Hello.lean`, with a capital
H, inside the inner `LeanGT` directory. A file's name is how other files import
it, so the capital matters. It contains:

```lean4
import Mathlib.Data.Real.Basic

/-- The payoff to a defector meeting a cooperator: the temptation to defect. -/
def temptation : ℝ := 5

#check temptation

#check ℝ
```

To type ℝ, type `\R` followed by a space.

## What Lean says back

The infoview answers for one position at a time: the line the text cursor is on.
Put the cursor on line 6 of `Hello.lean`, the `#check temptation`, and the
infoview shows:

```
temptation : ℝ
```

![VS Code with Hello.lean open, the cursor on line 6, and the infoview showing
"temptation : ℝ"](../../assets/screenshots/vscode-ch1.png)

Move the cursor to line 8 and it shows:

```
ℝ : Type
```

On a blank line it shows nothing.

Three ideas are already present. First, `def temptation : ℝ := 5` is a definition
with its type written down: the name, then a colon and the type, then `:=` and the
value. Second, `#check` asks Lean for the type of an expression, and Lean answers
with `expression : type`. We use it constantly. Third, `ℝ : Type` says that types
are themselves expressions with types, which is what lets one language talk about
numbers, games and propositions alike.

The text between `/--` and `-/` is a documentation comment. Resting the mouse on
`temptation` shows it.

## Where you are

You have installed Lean, created a project, and seen Lean answer questions about
what you write. In the next chapter you write down the Prisoner's Dilemma.
