# Lean for Game Theorists

<img src="docs/assets/logo-large.svg" alt="" width="96" align="right">

Notes on the Lean theorem prover, written for readers who already know game
theory and have never written a line of Lean. The destination is a single
theorem: an evolutionarily stable strategy is a symmetric Nash equilibrium.
A second guided path then formalises Press and Dyson's zero-determinant
strategies for the iterated Prisoner's Dilemma.

The notes are published at <https://drvinceknight.github.io/lean/>. They follow
the [Diátaxis](https://diataxis.fr) split and live in `docs/`.
The Lean sources they draw on live in `GameTheory/`.

## Installation

We manage the Lean toolchain with `elan` and the Python tooling with `uv`.
Install `elan`, then fetch the prebuilt Mathlib artefacts and build:

```sh
lake exe cache get
lake build
```

The cache download is around 7GB and the compiler a further 3GB, so allow for
it. Once cached, a rebuild takes a couple of seconds.

## Documentation

The documentation is built with [zensical](https://zensical.org):

```sh
uv sync --group dev
uv run zensical build      # output in site/
uv run zensical serve      # preview locally
```

## Tests

Every fenced `lean4` block in `docs/` must appear verbatim in a file under
`GameTheory/` that `lake build` compiles. This is enforced by the test suite,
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
