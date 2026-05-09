// zedge — Edge saved-password dumper
// Original research by https://x.com/L1v1ng0ffTh3L4N
// https://github.com/L1v1ng0ffTh3L4N/EdgeSavedPasswordsDumper
// Build: zig build (Zig 0.16.0-dev.3041+3dc5f1398)
// Target: x86_64-windows-gnu (hardcoded; tool is Windows-only)

const std = @import("std");

pub fn build(b: *std.Build) void {
    const tgt = std.Target.Query{
        .cpu_arch = .x86_64,
        .os_tag = .windows
    };
    const target = b.resolveTargetQuery(tgt);
    const optimize = b.standardOptimizeOption(.{});
    const exe = b.addExecutable(.{ 
        .name = "zedge",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
    });
    b.installArtifact(exe);

    const run_step = b.step("run", "Run the app");

    const run_cmd = b.addRunArtifact(exe);
    run_step.dependOn(&run_cmd.step);

    run_cmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

}
