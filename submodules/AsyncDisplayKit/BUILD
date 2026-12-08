load("@rules_cc//cc:objc_library.bzl", "objc_library")

public_headers = glob([
])

private_headers = glob([
], allow_empty=True)

objc_library(
    name = "AsyncDisplayKit",
    enable_modules = True,
    module_name = "AsyncDisplayKit",
    srcs = glob([
    ], allow_empty=True) + private_headers,
    copts = [
        "-Werror",
    ],
    cxxopts = [
        "-Werror",
        "-std=c++17",
    ],
    hdrs = public_headers,
    defines = [
        "MINIMAL_ASDK",
    ],
    includes = [
      "Source/PublicHeaders",
    ],
    sdk_frameworks = [
      "Foundation",
      "UIKit",
      "QuartzCore",
      "CoreMedia",
      "CoreText",
      "CoreGraphics",
    ],
    visibility = [
        "//visibility:public",
    ],
)
