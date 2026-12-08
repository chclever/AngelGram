
load("@rules_cc//cc:objc_library.bzl", "objc_library")

objc_library(
    name = "MozjpegBinding",
    module_name = "MozjpegBinding",
    enable_modules = True,
    srcs = glob([
    ], allow_empty=True),
    hdrs = glob([
    ]),
    includes = [
        "Public",
    ],
    deps = [
        "//third-party/mozjpeg:mozjpeg",
        #"//third-party/libjxl:jxl",
    ],
    visibility = [
        "//visibility:public",
    ]
)
