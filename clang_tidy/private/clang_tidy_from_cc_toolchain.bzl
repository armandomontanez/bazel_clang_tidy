load("@rules_cc//cc/common:cc_common.bzl", "cc_common")
load("@rules_cc//cc:find_cc_toolchain.bzl", "find_cc_toolchain")
load("//clang_tidy:action_names.bzl", "CLANG_TIDY_ACTION_NAME")

visibility([
    "//...",
])

def _clang_tidy_from_cc_toolchain_impl(ctx):
    cc_toolchain = find_cc_toolchain(ctx)
    features = cc_common.configure_features(ctx, cc_toolchain)
    clang_tidy_tool = cc_common.get_tool_for_action(features, CLANG_TIDY_ACTION_NAME)

    runfiles = default_info.default_runfiles
    clang_tidy_shim = ctx.actions.declare_file(ctx.attr.name)
    ctx.actions.symlink(
        output = clang_tidy_shim,
        target_file = clang_tidy_tool,
        is_executable = True,
    )
    return DefaultInfo(
        executable = clang_tidy_shim,
        runfiles = runfiles.merge(ctx.runfiles([clang_tidy_shim]))
        files = depset(direct = [clang_tidy_shim], transitive = [cc_toolchain.all_files]),
    )


clang_tidy_from_cc_toolchain = rule(
    implementation = _clang_tidy_from_cc_toolchain_impl,
    executable = True,
    toolchains = ["@bazel_tools//tools/cpp:toolchain_type"],
)
