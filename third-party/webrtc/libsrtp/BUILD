
load("@rules_cc//cc:cc_library.bzl", "cc_library")

common_flags = [
    "-DWEBRTC_IOS",
    "-DWEBRTC_MAC",
    "-DWEBRTC_POSIX",
    "-DHAVE_WEBRTC_VIDEO",
    "-DRTC_ENABLE_VP9",
    "-DRTC_ENABLE_H265",
    "-DWEBRTC_USE_H264",
    "-DHAVE_SCTP",
    "-DWEBRTC_HAVE_DCSCTP",
    "-DWEBRTC_HAVE_SCTP",
    "-DWEBRTC_NS_FLOAT",
    "-DRTC_DISABLE_TRACE_EVENTS",
    #"-DWEBRTC_OPUS_SUPPORT_120MS_PTIME=1",
    "-DWEBRTC_APM_DEBUG_DUMP=0",
    "-DBWE_TEST_LOGGING_COMPILE_TIME_ENABLE=0",
    "-DABSL_ALLOCATOR_NOTHROW=1",
    "-DDYNAMIC_ANNOTATIONS_ENABLED=0",
    #"-DNS_BLOCK_ASSERTIONS=1",
    "-DWEBRTC_ENABLE_PROTOBUF=0",
    "-DWEBRTC_ENABLE_AVX2",
    "-DWEBRTC_NON_STATIC_TRACE_EVENT_HANDLERS=0",
    "-Wno-shorten-64-to-32",
    "-Wno-macro-redefined",
    "-D__APPLE__",
    "-DWEBRTC_OPUS_USE_CODEC_PLC",
    "-DWEBRTC_OPUS_SUPPORT_DRED",
]

arm64_specific_flags = [
    "-DWEBRTC_ARCH_ARM64",
    "-DWEBRTC_HAS_NEON",
    "-DLIBYUV_NEON",
]

arch_specific_cflags = select({
    "@build_bazel_rules_apple//apple:ios_arm64": common_flags + arm64_specific_flags,
    "//build-system:ios_sim_arm64": common_flags + arm64_specific_flags,
    "//conditions:default": [],
})

optimization_flags = select({
    "//third-party/webrtc:debug_build": [
    ],
    "//conditions:default": ["-DNDEBUG"],
})

cc_library(
    name = "libsrtp",
    srcs = [ "third_party/libsrtp/" + path for path in [
        # includes

        # headers

        # sources (libsrtp v2.8.0, chromium/deps/libsrtp@cd5d177b: BUILD.gn's list)
    ]],
    copts = [
        "-Ithird-party/webrtc/libsrtp/third_party/libsrtp/crypto/include",
        "-Ithird-party/webrtc/libsrtp/third_party/libsrtp/include",
        "-Ithird-party/webrtc/libsrtp/third_party/libsrtp",
        # libsrtp includes config.h (//third-party/webrtc/libsrtp_config: OPENSSL, PACKAGE_VERSION, HAVE_*) only with
        # this defined; empty, as config.h defines it again.
        "-DHAVE_CONFIG_H=",
        # AES-GCM (the group calls' SRTP suites): v2.8.0 builds it only with GCM defined.
        "-DGCM",
        "-DLIBSRTP_HAVE_CRYPTEX",
        "-DHAVE_NETINET_IN_H",
        "-DPACKAGE_STRING=\\\"\\\"",
        "-DHAVE_SCTP",
        "-DWEBRTC_HAVE_DCSCTP",
        "-DWEBRTC_HAVE_SCTP",
    ] + arch_specific_cflags + optimization_flags,
    deps = [
        "//third-party/boringssl:crypto",
        "//third-party/boringssl:ssl",
        "//third-party/webrtc/libsrtp_config",
    ],
    includes = [
        ".",
    ],
    visibility = ["//visibility:public"],
)
