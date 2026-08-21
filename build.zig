const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const markdown = b.addModule("markdown", .{
        .root_source_file = b.path("src/markdown.zig"),
        .target = target,
        .optimize = optimize,
    });

    const tests = b.addTest(.{ .root_module = markdown });
    const run_tests = b.addRunArtifact(tests);
    const test_step = b.step("test", "Run Markdown parser and renderer tests");
    test_step.dependOn(&run_tests.step);

    const test_modes = b.step(
        "test-modes",
        "Run Markdown tests in Debug, ReleaseSafe, ReleaseFast, and ReleaseSmall",
    );
    for ([_]std.builtin.OptimizeMode{ .debug, .safe, .fast, .small }) |mode| {
        const mode_tests = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path("src/markdown.zig"),
                .target = target,
                .optimize = mode,
            }),
        });
        mode_tests.name = b.fmt("markdown-tests-{s}", .{@tagName(mode)});
        test_modes.dependOn(&b.addRunArtifact(mode_tests).step);
    }
}
