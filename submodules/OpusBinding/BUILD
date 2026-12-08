
load("@rules_cc//cc:objc_library.bzl", "objc_library")

objc_library(
    name = "OpusBinding",
    enable_modules = True,
    module_name = "OpusBinding",
    srcs = glob([
    ]),
    hdrs = glob([
    ]),
    includes = [
        "PublicHeaders",
    ],
    copts = [
        "-I{}/Sources".format(package_name()),
        "-I{}/Sources/opusfile".format(package_name()),
        "-I{}/PublicHeaders/OpusBinding".format(package_name()),
    ],
    deps = [
        "//third-party/opus:opus",
    ],
    sdk_frameworks = [
        "Foundation",
    ],
    visibility = [
        "//visibility:public",
    ],
)
