
load("@rules_cc//cc:objc_library.bzl", "objc_library")

objc_library(
    name = "LibYuvBinding",
    enable_modules = True,
    module_name = "LibYuvBinding",
    srcs = glob([
    ], allow_empty=True),
    hdrs = glob([
    ]),
    includes = [
        "PublicHeaders",
    ],
    deps = [
        "//third-party/libyuv",
    ],
    sdk_frameworks = [
        "Foundation",
    ],
    visibility = [
        "//visibility:public",
    ],
)
