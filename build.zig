const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const tinyexpr_dep = b.dependency("tinyexpr", .{});

    const translate_c = b.addTranslateC(.{
        .root_source_file = tinyexpr_dep.path("tinyexpr.h"),
        .target = target,
        .optimize = optimize,
    });
    const tinyexpr_mod = b.addModule("tinyexpr", .{
        .root_source_file = translate_c.getOutput(),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    tinyexpr_mod.addCSourceFile(.{ .file = tinyexpr_dep.path("tinyexpr.c") });

    const executables = [6][]const u8{
        "benchmark",
        "example",
        "example2",
        "example3",
        "repl",
        "smoke",
    };

    inline for (executables) |name| {
        const exe = b.addExecutable(.{
            .name = name,
            .root_module = b.createModule(.{
                .target = target,
                .optimize = optimize,
                .link_libc = true,
            }),
        });
        exe.root_module.addCSourceFile(.{ .file = tinyexpr_dep.path(name ++ ".c") });
        exe.root_module.addCSourceFile(.{ .file = tinyexpr_dep.path("tinyexpr.c") });
        b.installArtifact(exe);

        const run = b.addRunArtifact(exe);
        run.addPassthruArgs();
        const step = b.step("run-" ++ name, "");
        step.dependOn(&run.step);
    }
}
