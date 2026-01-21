load("//clang_tidy/private:clang_tidy_from_cc_toolchain.bzl", "clang_tidy_from_cc_toolchain")

filegroup(
    name = "clang_tidy_config_default",
    srcs = [
        ".clang-tidy",
        # '//example:clang_tidy_config', # add package specific configs if needed
    ],
)

label_flag(
    name = "clang_tidy_config",
    build_setting_default = ":clang_tidy_config_default",
    visibility = ["//visibility:public"],
)

label_flag(
    name = "clang_tidy_executable",
    build_setting_default = "//clang_tidy:clang_tidy_from_cc_toolchain",
    visibility = ["//visibility:public"],
)

filegroup(
    name = "clang_tidy_additional_deps_default",
    srcs = [],
)

label_flag(
    name = "clang_tidy_additional_deps",
    build_setting_default = ":clang_tidy_additional_deps_default",
    visibility = ["//visibility:public"],
)

sh_binary(
    name = "clang_tidy_from_env",
    srcs = ["clang_tidy.sh"],
    data = ["//:clang_tidy_config"],
    visibility = ["//visibility:public"],
)

clang_tidy_from_cc_toolchain(
    name = "clang_tidy_from_cc_toolchain",
)
