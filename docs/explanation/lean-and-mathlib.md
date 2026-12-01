# Lean and Mathlib

Chapter 1 of the tutorial installs several things with similar names: `elan`,
Lean, `lake`, Mathlib, a language server and an editor plugin. They are easy to
run together, and running them together leads to real confusion, such as
expecting Lean to know about the real numbers, or suspecting the editor of
checking proofs. In this page we set out what each piece is and, as usefully,
what it is not.

<figure markdown="0" style="width:100%;max-width:760px">
<svg width= "100%" viewBox= "0 0 760 440" role= "img" aria-labelledby= "stack-title"
    style= "width:100%;height:auto;font-family:inherit" >
<title id= "stack-title" >The layers of a Lean project, from the kernel up to these
    notes</title>
<g fill="currentColor" font-size="13" text-anchor="end">
<text x="140" y="54">a project</text>
<text x="140" y="138">a library</text>
<text x="140" y="300">the toolchain</text>
<text x="140" y="318" font-size="11" opacity="0.75">installed by elan</text>
</g>
<path d= "M150 190v230" stroke= "currentColor" stroke-opacity= "0.5" stroke-width= "2"
    fill= "none" />
<path d= "M150 190h8M150 420h8" stroke= "currentColor" stroke-opacity= "0.5"
    stroke-width= "2" fill= "none" />
<g stroke="#0072B2" stroke-width="2">
<rect x="170" y="20" width="430" height="58" rx="8" fill="#0072B2" fill-opacity="0.06"/>
<rect x="170" y="94" width="430" height="78" rx="8" fill="#0072B2" fill-opacity="0.14"/>
<rect x= "170" y= "190" width= "430" height= "58" rx= "8" fill= "#0072B2" fill-opacity=
    "0.06" />
<rect x= "170" y= "264" width= "100" height= "76" rx= "8" fill= "#0072B2" fill-opacity=
    "0.06" />
<rect x= "280" y= "264" width= "100" height= "76" rx= "8" fill= "#0072B2" fill-opacity=
    "0.06" />
<rect x= "390" y= "264" width= "100" height= "76" rx= "8" fill= "#0072B2" fill-opacity=
    "0.06" />
<rect x= "500" y= "264" width= "100" height= "76" rx= "8" fill= "#0072B2" fill-opacity=
    "0.06" />
<rect x= "626" y= "264" width= "128" height= "76" rx= "8" fill= "none" stroke-dasharray=
    "5 4" />
</g>
<rect x="170" y="358" width="430" height="62" rx="8" fill="#D55E00"/>
<path d= "M603 302h20M611 296l-8 6 8 6M615 296l8 6-8 6" stroke= "currentColor"
    stroke-width= "2" fill= "none" stroke-linecap= "round" stroke-linejoin= "round" />
<g fill="currentColor" font-size="13">
<text x="186" y="44" font-weight="700">GameTheory, these notes</text>
<text x="186" y="64">Action, payoff, IsESS, IsESS.isSymmetricNash</text>
<text x="186" y="118" font-weight="700">Mathlib, a library written in Lean</text>
<text x="186" y="138">ℝ, stdSimplex, le_of_lt, the norm_num tactic</text>
<text x="186" y="158" opacity="0.75">
8,311 files, about 2.3 million lines, pinned by version</text>
<text x="186" y="214" font-weight="700">Lean's core library</text>
<text x="186" y="234">ℕ, List, Decidable, Std.le_of_lt</text>
</g>
<g fill="currentColor" font-size="12" text-anchor="middle">
<text x="220" y="292" font-weight="700">Elaborator</text>
<text x="220" y="310">and tactics</text>
<text x="220" y="328" opacity="0.75">intro, rw, exact</text>
<text x="330" y="292" font-weight="700">Compiler</text>
<text x="330" y="310">runs code,</text>
<text x="330" y="328" opacity="0.75">#eval</text>
<text x="440" y="292" font-weight="700">Lake</text>
<text x="440" y="310">builds, fetches</text>
<text x="440" y="328" opacity="0.75">Mathlib</text>
<text x="550" y="292" font-weight="700">Language</text>
<text x="550" y="310">server</text>
<text x="550" y="328" opacity="0.75">lake serve</text>
<text x="690" y="292" font-weight="700">Editor plugin</text>
<text x="690" y="310">displays only</text>
<text x="690" y="328" opacity="0.75">lean.nvim, VS Code</text>
</g>
<g fill="#FFFFFF" font-size="13">
<text x="186" y="384" font-weight="700">Kernel: the only part we have to trust</text>
<text x="186" y="404">
checks every proof term, from these notes and from Mathlib alike</text>
</g>
</svg>
<figcaption>The pieces of a Lean project. Everything above the kernel produces proof
terms; only the kernel decides whether they are proofs. The editor plugin sits
outside the toolchain and talks to it through the language server.</figcaption>
</figure>

## The kernel

At the bottom sits the kernel, a small program that checks whether a term has
the type it claims to have. Since a statement is a type and a proof is a term
of that type, this is the same as checking whether a proof proves what it
says. Every theorem in these notes, and every one of Mathlib's, ends up in
front of the kernel.

The kernel is not a proof search engine and knows nothing about real numbers,
games or inequalities. That smallness is the point. Tactics can be large,
clever and occasionally wrong, but a mistaken tactic can only produce a term
the kernel rejects, never a false theorem. Trusting a Lean proof means
trusting the kernel and the axioms reported by `#print axioms`, and nothing
else. Computer scientists call this the de Bruijn criterion, after the
designer of the Automath system.

## Lean

Lean proper is everything else in the bottom two layers: the language, the
elaborator that turns what we type into terms, the tactic framework, a
compiler, the language server, `lake`, and a core library of basic types. It
is a programming language as much as a proof assistant, and most of it is
written in Lean.

Lean is not a computer algebra system. It does not simplify expressions for
us or evaluate real numbers, as [Computation and the real
numbers](computation.md) explains. It is also not an automatic theorem prover,
although tactics automate a great deal.

It is easy to overestimate how much of the tutorial depends on Mathlib. We
checked each tactic by compiling it in a file with no imports at all. In the
first path all but one ship with Lean, and the second path adds three from
Mathlib, all of them for algebra over the reals:

| Used in the tutorial                                          | Provided by |
| ------------------------------------------------------------- | ----------- |
| `intro`, `cases`, `exact`, `rw`, `have`, `left`               | Lean        |
| `contradiction`, `by_cases`, `rcases`, `decide`, `exact?`     | Lean        |
| `rfl`, `inductive`, `def`, `theorem`, `#check`, `#eval`       | Lean        |
| `norm_num`                                                    | Mathlib     |
| `ℝ`, `le_of_lt`, `le_of_eq`                                   | Mathlib     |
| `refine`, `obtain`, `rintro`, `simp only` (second path)        | Lean        |
| `linear_combination`, `ring`, `linarith` (second path)        | Mathlib     |

The dependence on Mathlib in these notes is therefore mostly about the real
numbers, not about proving.

## Mathlib

Mathlib is a library, written in Lean and maintained by the Lean community.
At the version these notes pin, it runs to 8,311 files and about 2.3 million
lines. It contains definitions, such as the real numbers and the standard
simplex; theorems, such as `le_of_lt`; and tactics, such as `norm_num`,
`linarith` and `positivity`, which are ordinary Lean programs that happen to
live in the library.

Mathlib is not part of Lean, and it is not trusted. Its proofs are checked by
the same kernel as ours, which is why a library of this size can be relied on
at all. It is also not stable: names are changed and lemmas generalised from
month to month. That is why a project pins a Mathlib version in
`lakefile.toml` and a matching compiler in `lean-toolchain`, and why the two
move together. Finally, it is not complete. It has no Brouwer fixed point
theorem, for instance, as [Nash's existence theorem](nash-existence.md)
discusses.

## Elan and Lake

`elan` manages toolchains, in the way that `pyenv` manages Python versions.
It reads `lean-toolchain` and makes sure the `lean` and `lake` commands in a
project are the matching version. It knows nothing about Mathlib.

`lake` is the build tool and package manager. It reads `lakefile.toml`,
fetches dependencies such as Mathlib, downloads prebuilt artefacts with
`lake exe cache get`, and compiles a project with `lake build`. It does not
install Lean.

## The editor

The editor plugin, `lean.nvim` or the VS Code extension, starts the language
server with `lake serve` and displays what it reports. The infoview is a view
onto the server, nothing more. The plugin checks nothing, which is why the
same goals appear, character for character, in the output of `lake build`.

## In summary

The table below collects the distinctions made on this page.

| Component     | Is                                         | Is not                              |
| ------------- | ------------------------------------------ | ----------------------------------- |
| Kernel        | a small checker of proof terms             | a search for proofs                 |
| Lean          | a language, elaborator and tactic engine   | a computer algebra system           |
| Core library  | basic types and lemmas shipped with Lean   | where ℝ lives                       |
| Mathlib       | a community library of mathematics        | part of Lean, trusted, or stable    |
| `lake`        | the build tool and package manager         | an installer for Lean               |
| `elan`        | the toolchain version manager              | aware of Mathlib                    |
| Editor plugin | a display for the language server          | a proof checker                     |
