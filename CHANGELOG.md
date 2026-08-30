# Changelog

All notable changes to Zig Markdown Parser are documented here. Releases use
[Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.2.0] - 2026-08-30

### Added

- Read-only document traversal through stable node views, node counts, and
  borrowed child slices.
- Source-preserving `math_inline` leaves for nonempty, single-line `$...$`
  expressions.
- Source-preserving `math_block` leaves for `math`, `tex`, and `latex` fences.
- Safe default rendering that preserves math source without depending on a
  typesetting library.

[Unreleased]: https://github.com/alogic0/zig-markdown-parser/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/alogic0/zig-markdown-parser/releases/tag/v0.2.0
