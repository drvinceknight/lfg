# Lean for Game Theorists

<img src="docs/assets/logo-large.svg" alt="" width="96" align="right">

Notes on the Lean theorem prover, written for readers who already know game
theory and have never written a line of Lean. There are three tutorials: the sum
of the odd numbers, as a first taste; the Prisoner's Dilemma, proving that in every
Prisoner's Dilemma mutual defection is the only symmetric Nash equilibrium; and
Press and Dyson's zero-determinant strategies for the iterated Prisoner's
Dilemma.

The notes are published at <https://vknight.org/lean/>. They follow
the [Diátaxis](https://diataxis.fr) split and live in `docs/`.
The Lean sources they draw on live in `LeanGT/`.

## Installation

We manage the Lean toolchain with `elan` and the Python tooling with `uv`.
Install Lean following the [official instructions](https://lean-lang.org/install/),
then fetch the prebuilt Mathlib artefacts and build:

```sh
lake exe cache get
lake build
```

The cache unpacks to around 7.5GB and the compiler takes a few GB more, so
allow for it. Once cached, a rebuild takes a couple of seconds.

## Documentation

The documentation is built with [zensical](https://zensical.org):

```sh
uv sync --group dev
uv run zensical build      # output in site/
uv run zensical serve      # preview locally
```

## Tests

Every fenced `lean4` block in `docs/` must appear verbatim in a file under
`LeanGT/` that `lake build` compiles. This is enforced by the test suite,
so that a Mathlib bump which breaks a proof also breaks the notes that quote
it:

```sh
uv run pytest
```

A block that is deliberately broken, such as one demonstrating an error
message, is exempted with `<!-- lean-block: no-check -->` on the line before
its opening fence.

## Versions

Lean 4.33.1 and Mathlib `v4.33.1`, pinned in `lean-toolchain` and
`lakefile.toml`.

## Licence

The notes and the Lean sources are released under the MIT License; see
`LICENSE`. Short extracts quoted from other projects are attributed where they
appear and remain under their own licences.
