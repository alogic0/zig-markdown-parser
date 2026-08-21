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

Use the pinned compiler and run the local gates with:

```sh
./build.sh test
./build.sh test-modes
```

Supported syntax and intentional deviations are documented in
[docs/FEATURES.md](docs/FEATURES.md). Upstream provenance is recorded in
[docs/UPSTREAM.md](docs/UPSTREAM.md).
