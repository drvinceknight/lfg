"""Check that every Lean block in the docs comes from a file that compiles.

Notes whose code has quietly rotted against a Mathlib bump are worse than no
notes at all. Every fenced ``lean4`` block in ``docs/`` must therefore appear
verbatim inside one of the ``.lean`` files that ``lake build`` compiles.

A block that is deliberately broken, such as one demonstrating an error
message, is exempted by placing the marker ``<!-- lean-block: no-check -->``
on the line before its opening fence.
"""

import re
from pathlib import Path

import pytest

REPOSITORY_ROOT = Path(__file__).parent.parent
DOCS_ROOT = REPOSITORY_ROOT / "docs"
LEAN_LIBRARY_ROOT = REPOSITORY_ROOT / "GameTheory"

FENCE_PATTERN = re.compile(r"^```lean4?\n(.*?)^```", re.MULTILINE | re.DOTALL)
SKIP_MARKER = "<!-- lean-block: no-check -->"


def normalise(source_text):
    """Strip trailing whitespace and surrounding blank lines."""
    lines = [line.rstrip() for line in source_text.splitlines()]
    while lines and not lines[0]:
        lines.pop(0)
    while lines and not lines[-1]:
        lines.pop()
    return "\n".join(lines)


def collect_lean_sources():
    """Return the normalised text of every Lean file lake compiles.

    That is the library directory and the root modules beside it, but never
    ``.lake/packages``, which holds Mathlib and its several thousand files.
    """
    lean_paths = sorted(REPOSITORY_ROOT.glob("*.lean"))
    if LEAN_LIBRARY_ROOT.is_dir():
        lean_paths += sorted(LEAN_LIBRARY_ROOT.rglob("*.lean"))
    return {path: normalise(path.read_text()) for path in lean_paths}


def collect_documented_blocks():
    """Return every checkable Lean block in the docs, with its location."""
    blocks = []
    for markdown_path in sorted(DOCS_ROOT.rglob("*.md")):
        markdown_text = markdown_path.read_text()
        for match in FENCE_PATTERN.finditer(markdown_text):
            if markdown_text[: match.start()].rstrip().endswith(SKIP_MARKER):
                continue
            line_number = markdown_text.count("\n", 0, match.start()) + 1
            relative_path = markdown_path.relative_to(REPOSITORY_ROOT)
            blocks.append(
                pytest.param(
                    normalise(match.group(1)),
                    id=f"{relative_path}:{line_number}",
                )
            )
    return blocks


def test_docs_tree_is_present():
    """The four Diataxis directories exist, so an empty run is a real failure."""
    for quadrant in ("tutorial", "how-to", "reference", "explanation"):
        assert (DOCS_ROOT / quadrant).is_dir(), f"missing docs/{quadrant}"


@pytest.mark.parametrize("block_source", collect_documented_blocks())
def test_block_appears_in_a_lean_source(block_source):
    """Every documented Lean block is copied from a file lake compiles."""
    lean_sources = collect_lean_sources()
    assert lean_sources, "no Lean sources found to check the docs against"
    if any(block_source in source_text for source_text in lean_sources.values()):
        return
    searched = "\n".join(
        f"  {path.relative_to(REPOSITORY_ROOT)}" for path in lean_sources
    )
    pytest.fail(
        "This documented Lean block does not appear in any compiled file:\n\n"
        f"{block_source}\n\nSearched:\n{searched}"
    )
