
load("@rules_cc//cc:objc_library.bzl", "objc_library")

objc_library(
    name = "Stripe",
    enable_modules = True,
    module_name = "Stripe",
    srcs = glob([
    ]),
    hdrs = glob([
    ]),
    includes = [
        "PublicHeaders",
    ],
    copts = [
        "-I{}/PublicHeaders/Stripe".format(package_name()),
        "-Werror",
    ],
    sdk_frameworks = [
        "Foundation",
        "UIKit",
        "AddressBook",
    ],
    weak_sdk_frameworks = [
        "PassKit",
    ],
    visibility = [
        "//visibility:public",
    ],
)
