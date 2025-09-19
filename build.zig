const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const websocket = b.dependency("websocket", .{
        .target = target,
        .optimize = optimize,
    });

    const cli_module = b.createModule(.{
        .root_source_file = b.path("cli.zig"),
        .target = target,
        .optimize = optimize,
    });
    cli_module.addImport("websocket", websocket.module("websocket"));

    const cli = b.addExecutable(.{
        .name = "cli",
        .root_module = cli_module,
    });
    b.installArtifact(cli);

    const server_module = b.createModule(.{
        .root_source_file = b.path("server.zig"),
        .target = target,
        .optimize = optimize,
    });
    server_module.addImport("websocket", websocket.module("websocket"));

    const server = b.addExecutable(.{
        .name = "server",
        .root_module = server_module,
    });
    b.installArtifact(server);

    const run_cli = b.addRunArtifact(cli);
    run_cli.step.dependOn(b.getInstallStep());
    if (b.args) |args| run_cli.addArgs(args);
    const cli_step = b.step("cli", "Run the CLI");
    cli_step.dependOn(&run_cli.step);

    const run_server = b.addRunArtifact(server);
    run_server.step.dependOn(b.getInstallStep());
    if (b.args) |args| run_server.addArgs(args);
    const server_step = b.step("server", "Run the server");
    server_step.dependOn(&run_server.step);
}
