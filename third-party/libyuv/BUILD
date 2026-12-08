
load("@rules_cc//cc:cc_library.bzl", "cc_library")

config_setting(
    name = "debug_build",
    values = {
        "compilation_mode": "dbg",
    },
)

optimization_flags = select({
    ":debug_build": ["-O2", "-DNDEBUG"],
    "//conditions:default": ["-DNDEBUG"],
})

common_flags = []

arm64_specific_flags = [
    "-DLIBYUV_NEON",
]

x86_64_specific_flags = [
    "-DHAVE_SSE2",
]

arch_specific_cflags = select({
    "@build_bazel_rules_apple//apple:ios_arm64": common_flags + arm64_specific_flags,
    "//build-system:ios_sim_arm64": common_flags + arm64_specific_flags,
    "@build_bazel_rules_apple//apple:ios_x86_64": common_flags + x86_64_specific_flags,
    "//build-system:linux_arm64": common_flags + arm64_specific_flags,
    "//build-system:linux_x86_64": common_flags + x86_64_specific_flags,
    "//conditions:default": common_flags + arm64_specific_flags,
})

cc_library(
    name = "libyuv",
    hdrs = [ "third_party/libyuv/" + path for path in [
        # Headers
    ]],
    srcs = [ "third_party/libyuv/" + path for path in [
        # Source Files

        # ARM Source Files
    ]],
    includes = [
        "third_party/libyuv/include",
    ],
    copts = [
        "-ffp-contract=fast",
    ] + arch_specific_cflags + optimization_flags,
    visibility = ["//visibility:public"],
)
