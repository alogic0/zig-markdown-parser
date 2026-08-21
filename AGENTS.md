## Commit Message Workflow

When creating a commit, first create a temporary file and write the complete
commit message into that file. Then create the commit with
`git commit -F path_to_temp_file`. Do not use `git commit -m`. Remove the
temporary file after the commit succeeds.

## Pinned Zig

Treat `.minimum_zig_version` in `build.zig.zon` as the compiler source of
truth and use `./build.sh` for normal local build and test commands.

The parser is an independently consumable syntax package. Do not add Zine,
SuperMD, layout, asset, or syntax-highlighting dependencies to it.
