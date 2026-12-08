load("@rules_cc//cc:cc_library.bzl", "cc_library")
load("@rules_cc//cc:objc_library.bzl", "objc_library")

openssl_headers = [
]

openssl_libs = [
    "libcrypto.a",
    "libssl.a",
]

genrule(
    name = "openssl_build",
    srcs = [
        "build-openssl-bazel.sh",
        "openssl-1.1.1d.tar.gz",
        "patch-conf.patch",
        "patch-include.patch",
    ],
    cmd_bash =
        """

        if [ "$(TARGET_CPU)" == "ios_armv7" ]; then
            BUILD_ARCH="armv7"
        elif [ "$(TARGET_CPU)" == "ios_arm64" ]; then
            BUILD_ARCH="arm64"
        elif [ "$(TARGET_CPU)" == "ios_x86_64" ]; then
            BUILD_ARCH="x86_64"
        else
            echo "Unsupported architecture $(TARGET_CPU)"
        fi
        BUILD_DIR="$(RULEDIR)/$$BUILD_ARCH"
        rm -rf "$$BUILD_DIR"
        mkdir -p "$$BUILD_DIR"
        """ + "\n" +
        "mkdir -p $$BUILD_DIR" + "\n" +
        "cp $(SRCS) $$BUILD_DIR/" + "\n" +
        "sh $$BUILD_DIR/build-openssl-bazel.sh $$BUILD_DIR $$BUILD_DIR $$BUILD_ARCH" + "\n" +
        "\n".join([
            "cp \"$$BUILD_DIR/build/$$BUILD_ARCH/include/openssl/{}\" \"$(location :{})\"\n".format(x, x) for x in openssl_headers
        ]) +
        "\n".join([
            "cp \"$$BUILD_DIR/build/$$BUILD_ARCH/lib/{}\" \"$(location :{})\"\n".format(x, x) for x in openssl_libs
        ]),
    outs = openssl_headers + openssl_libs,
    visibility = [
        "//visibility:public",
    ]
)

genrule(
    name = "openssl_include",
    srcs = [":" + x for x in openssl_headers],
    outs = ["Public/openssl/" + x for x in openssl_headers],
    cmd_bash = " && ".join(["cp $(location :{}) $(location Public/openssl/{})".format(x, x) for x in openssl_headers]),
    visibility = [
        "//visibility:public",
    ],
)

cc_library(
    name = "openssl_lib",
    srcs = [":" + x for x in openssl_libs],
    cxxopts = [
        "-std=c++17",
    ],
)

objc_library(
    name = "openssl",
    module_name = "openssl",
    enable_modules = True,
    hdrs = ["Public/openssl/" + x for x in openssl_headers],
    includes = [
        "Public",
    ],
    deps = [
        ":openssl_lib",
    ],
    visibility = [
        "//visibility:public",
    ]
)
