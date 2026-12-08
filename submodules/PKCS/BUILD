
load("@rules_cc//cc:objc_library.bzl", "objc_library")

objc_library(
    name = "PKCS",
    enable_modules = True,
    module_name = "PKCS",
    srcs = glob([
    ], allow_empty=True),
    hdrs = glob([
    ]),
    includes = [
        "PublicHeaders",
    ],
    copts = [
        "-DTELEGRAM_USE_BORINGSSL=1",
    ],
    deps = [
        "//third-party/boringssl:crypto",
    ],
    sdk_frameworks = [
        "Foundation",
    ],
    visibility = [
        "//visibility:public",
    ],
)
