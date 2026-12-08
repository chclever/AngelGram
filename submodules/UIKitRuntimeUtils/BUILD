
load("@rules_cc//cc:objc_library.bzl", "objc_library")

objc_library(
    name = "UIKitRuntimeUtils",
    enable_modules = True,
    module_name = "UIKitRuntimeUtils",
    srcs = glob([
    ]),
    copts = [
        "-Werror",
    ],
    hdrs = glob([
    ]),
    includes = [
      "Source",
    ],
    deps = [
      "//submodules/AsyncDisplayKit",
      "//submodules/ObjCRuntimeUtils",
    ],
    sdk_frameworks = [
      "Foundation",
      "UIKit",
      "WebKit",
    ],
    visibility = [
        "//visibility:public",
    ],
)
