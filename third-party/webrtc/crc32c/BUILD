
load("@rules_cc//cc:cc_library.bzl", "cc_library")

arch_specific_crc32c_sources = select({
    "@build_bazel_rules_apple//apple:ios_arm64": [
        "third_party/crc32c/src/crc32c_arm64.cc",
    ],
    "//build-system:ios_sim_arm64": [
        "third_party/crc32c/src/crc32c_arm64.cc",
    ],
    "//conditions:default": [],
})

crc32c_sources = ["third_party/crc32c/src/" + x for x in [
]] + arch_specific_crc32c_sources

cc_library(
    name = "crc32c",
    hdrs = [
        "third_party/crc32c/src/include/crc32c/crc32c.h",
        "third_party/crc32c/src/include/crc32c/crc32c_config.h",
    ],
    srcs = crc32c_sources,
    copts = [
        "-Ithird-party/webrtc/crc32c/third_party/crc32c/src/include"
    ],
    cxxopts = [
        "-std=c++20",
    ],
    deps = [
    ],
    includes = [
        ".",
    ],
    visibility = ["//visibility:public"],
)
