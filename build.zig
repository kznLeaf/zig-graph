const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const lib = b.addLibrary(.{
        .name = "graph",
        .linkage = .static,
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/graph.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });

    const test_exe = b.addTest(.{
        .name = "test",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/graph.zig"),
            .target = b.graph.host,
        }),
    });
    const test_a = b.addRunArtifact(test_exe);
    const test_step = b.step("test", "Run library tests");
    test_step.dependOn(&test_a.step);

    b.default_step.dependOn(&lib.step);
    b.installArtifact(lib);
}
