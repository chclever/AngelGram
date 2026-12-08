load("@rules_cc//cc:objc_library.bzl", "objc_library")

load("//build-system/bazel-utils:unique_directories.bzl", "unique_directories")

private_headers = glob([
])

objc_library(
    name = "RMIntro",
    enable_modules = True,
    module_name = "RMIntro",
    srcs = glob([
    ]) + private_headers,
    hdrs = glob([
    ]),
    includes = [
        "PublicHeaders",
    ],
    copts = [
        "-I{}/{}".format(package_name(), directory) for directory in unique_directories(private_headers)
    ] + [
        "-Werror",
        "-I{}/PublicHeaders/RMIntro".format(package_name()),
    ],
    deps = [
        "//submodules/LegacyComponents:LegacyComponents",
    ],
    sdk_frameworks = [
        "Foundation",
        "UIKit",
        "GLKit",
    ],
    visibility = [
        "//visibility:public",
    ],
)
