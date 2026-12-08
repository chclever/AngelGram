
load("@rules_cc//cc:objc_library.bzl", "objc_library")

objc_library(
    name = "FFMpegBinding",
    module_name = "FFMpegBinding",
    enable_modules = True,
    srcs = glob([
    ], allow_empty=True),
    hdrs = glob([
    ]),
    copts = [
        "-Werror",
    ],
    includes = [
        "Public",
    ],
    deps = [
        "//submodules/ffmpeg",
    ],
    sdk_frameworks = [
        "CoreMedia",
    ],
    visibility = [
        "//visibility:public",
    ]
)
