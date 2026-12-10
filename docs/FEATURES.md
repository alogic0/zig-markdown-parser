# Supported Markdown syntax

This package owns pure-Zig Markdown syntax parsing. Its compatibility target is
the documented syntax and test corpus; this is not a claim of complete
CommonMark or GFM conformance.

## Block syntax

| Syntax | Supported behavior |
| --- | --- |
| Paragraphs | Blank-line separation, multiline content, and lazy continuation inside lists and block quotes. |
| ATX headings | Levels 1 through 6 using `#` markers followed by a space. |
| Setext headings | One-line level-1 (`=`) and level-2 (`-`) headings. |
| Block quotes | Nested `>` containers and lazy paragraph continuation. |
| GitHub alerts (opt-in) | A marker on a top-level quote's opening line selects the alert kind. Body paragraphs, lists, and other blocks retain their normal structure. |
| Frontmatter (opt-in) | A leading YAML or TOML header becomes one leaf containing its original metadata text. |
| Lists | Unordered `-`, `*`, and `+` markers; ordered `.` and `)` markers; nesting; tight/loose rendering; arbitrary ordered-list start values. |
| Task lists | `[ ]`, `[x]`, and `[X]` at the beginning of list items. |
| Fenced code | Backtick and tilde fences, info strings, indentation removal, and closing fences at least as long as the opener. |
| Math blocks | Fences tagged `math`, `tex`, or `latex` produce source-preserving `math_block` leaves for custom renderers; default output is escaped code fallback. |
| Thematic breaks | Matching `-`, `_`, or `*` markers with optional spaces. |
| Tables | A delimiter row is required; outer pipes are optional; escaped pipes, pipes in code spans, header rows, uneven rows, and left/center/right alignment are supported. |
| Footnotes | Labeled references and definitions, indented continuation blocks, repeated-reference numbering, IDs, and backlinks. |
| Raw HTML blocks | Parsed and retained for source fidelity; consumers decide whether to allow or reject them. |

### Frontmatter recognition

Use `Parser.feedWithOptions(source, .{ .frontmatter = true })` with the complete
source. The opening line must consist of exactly `---` (YAML) or `+++` (TOML)
at byte zero, followed by LF or CRLF. The first matching delimiter line closes
the header. At least one line between the delimiters must contain a recognizable
key followed by a colon in YAML or an equals sign in TOML. A YAML colon must be
followed by whitespace or the end of the line. Bare keys may contain ASCII
letters, digits, dots, underscores, and hyphens. Single- or double-quoted keys
also qualify. The metadata must be UTF-8 text without NUL bytes.

The parser preserves the whole metadata body, including comments, nested values,
and original line endings. Applications can interpret its values as needed. A
missing delimiter or key leaves the input available to the ordinary Markdown
parser. The node's source span includes both delimiters and ends before the
closing line ending. Links and footnotes in the body see only definitions from
the Markdown portion of the document.

### GitHub alerts

Pass `.{ .alerts = true }` to `Parser.feedWithOptions`. The five marker names
are `NOTE`, `TIP`, `IMPORTANT`, `WARNING`, and `CAUTION`. A marker such as
`[!NOTE]` must occupy the opening line of a top-level blockquote. The parser
accepts mixed case and exposes a canonical `Document.Node.AlertKind` through
`view.data.alert.kind`. Its `label()` method returns the visible label.
[GitHub alert syntax](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#alerts)

Up to three spaces may precede the quote marker. Inside the quote, the optional
quote-prefix space and up to three more spaces may precede the alert marker.
Tabbed indentation, an unknown kind, or extra text on the marker line gives an
ordinary quote. Markers in nested quotes, lists and code follow the usual rules
for those blocks. Trailing spaces or tabs on a marker line are allowed.

## Inline syntax

| Syntax | Supported behavior |
| --- | --- |
| Text and escapes | UTF-8 input, replacement of invalid bytes, and backslash escapes for punctuation. |
| Emphasis | `*`/`_` emphasis and `**`/`__` strong emphasis, including nesting. |
| Strikethrough | Paired `~~` delimiters with nested inline content. |
| Code spans | Matching backtick runs; Markdown is not interpreted inside. |
| Inline math | Nonempty, single-line `$...$` expressions produce source-preserving `math_inline` leaves; escaped dollars do not close them and `$$` runs remain text. |
| Links and images | Inline destinations, balanced/escaped parentheses, optional titles, and image alt text. |
| Reference links | Full, collapsed, shortcut, image, and forward references. |
| Autolinks | Angle-bracket URI autolinks and plain `http://`/`https://` links with trailing-punctuation handling. |
| Breaks | Soft line breaks and hard breaks introduced by a trailing backslash. |
| Smart punctuation | Contextual quotes/apostrophes, en/em dashes, and ellipses outside code, raw HTML, escapes, and destinations. |
| Inline HTML | Preserved and rendered; consumers decide whether to allow or reject it. |

## Intentional deviations and policy

- The package targets its declared subset, not every CommonMark/GFM example.
- Indented code blocks are not supported; use fenced code blocks.
- Tabs count as one indentation byte rather than expanding to tab stops, and a
  tab does not satisfy syntax requiring a literal space after a marker.
- ATX headings require a space after the marker run.
- Source columns count bytes, not Unicode scalar values, matching the stored
  byte ranges and making invalid UTF-8 positions unambiguous.

The authoritative behavioral coverage is in the parser and renderer unit tests
run by `./build.sh test` and across optimization modes by
`./build.sh test-modes`.
