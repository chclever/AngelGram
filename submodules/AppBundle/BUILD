
load("@rules_cc//cc:objc_library.bzl", "objc_library")

objc_library(
    name = "AppBundle",
    module_name = "AppBundle",
    enable_modules = True,
    srcs = glob([
    ], allow_empty=True),
    hdrs = glob([
    ]),
    includes = [
       "PublicHeaders", 
    ],
    sdk_frameworks = [
        "Foundation",
        "UIKit",
    ],
    visibility = [
        "//visibility:public",
    ],
)
