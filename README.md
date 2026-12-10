# zig-markdown-parser

`zig-markdown-parser` is a standalone, pure-Zig Markdown syntax parser with
source byte ranges and deterministic HTML rendering. It is derived from Zig's
documentation Markdown implementation and carries Zine's tested CommonMark/GFM
extensions without depending on Zine or SuperMD.

The package exposes one module named `markdown`:

```zig
const markdown = @import("markdown");

var parser = try markdown.Parser.init(allocator);
defer parser.deinit();
try parser.feed(source);

var document = try parser.endInput();
defer document.deinit(allocator);

try document.render(writer);
```

The syntax layer supports source-preserving byte spans through
`Document.span`. Consumers can inspect the immutable tree through
`Document.nodeCount`, `Document.nodeAt`, and `Document.children`; returned
views and child slices borrow from the document. It owns no application
semantics: SuperMD directives, page metadata, layouts, assets, and
syntax-highlighting classifications belong to consumers.

To recognize a leading YAML or TOML metadata block, pass the complete document
to `parser.feedWithOptions(source, .{ .frontmatter = true })`. A `frontmatter`
leaf exposes the format and the original metadata text through
`document.string(view.data.frontmatter.content)`. The default renderer escapes
the text inside a preformatted block.

The same options accept `.alerts = true` for GitHub-style alert blockquotes.
Use `view.data.alert.kind.label()` for the label and `document.children(node)`
to traverse the body. Both options can be enabled together.

Inline single-dollar expressions are exposed as source-preserving
`math_inline` leaves. Fences tagged `math`, `tex`, or `latex` are exposed as
`math_block` leaves. The default renderer preserves safe escaped source;
consumers may provide their own math typesetter without adding one to this
syntax package. Double-dollar runs remain literal text.

Use the pinned compiler and run the local gates with:

```sh
./build.sh test
./build.sh test-modes
```

Supported syntax and intentional deviations are documented in
[docs/FEATURES.md](docs/FEATURES.md). Upstream provenance is recorded in
[docs/UPSTREAM.md](docs/UPSTREAM.md).
