

load("@rules_cc//cc:cc_library.bzl", "cc_library")
load("@rules_cc//cc:cc_binary.bzl", "cc_binary")
load("@rules_cc//cc:cc_test.bzl", "cc_test")
load("@rules_cc//cc:objc_library.bzl", "objc_library")

# //submodules/TgVoipWebrtc:dcsctp_registrations_test reads it: DcSctpTransport's registrations on its DTLS transport.
exports_files(["webrtc/media/sctp/dcsctp_transport.cc"])

# A debug build of the app: WebRTC without NDEBUG (RTC_DCHECKs on). Host (macOS, Linux) builds always define NDEBUG,
# in every compilation mode, as the host tests, the tgcalls CLI and the broadcast runner do in their own copts: a host
# test built with `-c dbg` (`Make.py test`) would otherwise see other class layouts than the WebRTC it links.
config_setting(
    name = "debug_build",
    values = {
        "compilation_mode": "dbg",
    },
    constraint_values = ["@platforms//os:ios"],
    visibility = ["//visibility:public"],
)

optimization_flags = select({
    ":debug_build": [
    ],
    "//conditions:default": ["-DNDEBUG"],
})

webrtc_objcpp_sources = [
]

webrtc_headers = [
]

webrtc_sources = [
]

ios_objc_sources = [
]

ios_objcpp_sources = [
]

common_arm_specific_sources = ["webrtc/" + path for path in [
]]

armv7_specific_sources = ["webrtc/" + path for path in [
]]

arm64_specific_sources = ["webrtc/" + path for path in [
]]

arch_specific_sources = select({
    "@build_bazel_rules_apple//apple:ios_arm64": common_arm_specific_sources + arm64_specific_sources,
    "//build-system:ios_sim_arm64": common_arm_specific_sources + arm64_specific_sources,
    "//conditions:default": common_arm_specific_sources + arm64_specific_sources,
})

platform_shared_flags = [
    "-DWEBRTC_POSIX",
    "-DHAVE_WEBRTC_VIDEO",
    "-DRTC_ENABLE_VP9",
    "-DRTC_ENABLE_H265",
    "-DWEBRTC_USE_H264",
    "-DWEBRTC_USE_H264_DECODER",
    "-DHAVE_SCTP",
    "-DWEBRTC_HAVE_DCSCTP",
    "-DWEBRTC_HAVE_SCTP",
    "-DWEBRTC_NS_FLOAT",
    "-DRTC_DISABLE_TRACE_EVENTS",
    "-DWEBRTC_APM_DEBUG_DUMP=0",
    "-DBWE_TEST_LOGGING_COMPILE_TIME_ENABLE=0",
    "-DABSL_ALLOCATOR_NOTHROW=1",
    "-DDYNAMIC_ANNOTATIONS_ENABLED=0",
    "-DWEBRTC_ENABLE_PROTOBUF=0",
    "-DWEBRTC_NON_STATIC_TRACE_EVENT_HANDLERS=0",
    # No Rust in our build: the corruption detection extension's C++ path.
    "-DWEBRTC_WITHOUT_RUST",
]

apple_specific_flags = [
    "-DWEBRTC_IOS",
    "-DWEBRTC_MAC",
    "-D__APPLE__",
    "-D__Userspace_os_Darwin",
    "-DWEBRTC_ENABLE_AVX2",
    "-Wno-shorten-64-to-32",
    "-Wno-macro-redefined",
]

# The macOS host (the tgcalls CLI, host tests, the broadcast runner): WebRTC's macOS configuration, not the iOS one.
# tgcalls' host targets define WEBRTC_MAC without WEBRTC_IOS, and the API types that differ under WEBRTC_IOS
# (AudioOptions, AudioDeviceModule) must have one layout on both sides.
macos_specific_flags = [flag for flag in apple_specific_flags if flag != "-DWEBRTC_IOS"]

linux_specific_flags = [
    "-DWEBRTC_LINUX",
    "-D__Userspace_os_Linux",
]

arm64_specific_flags = [
    "-DWEBRTC_ARCH_ARM64",
    "-DWEBRTC_HAS_NEON",
    "-DLIBYUV_NEON",
]

# Flatten platform + arch flags into a single select to avoid nested selects
arch_specific_cflags = select({
    "@build_bazel_rules_apple//apple:ios_arm64": platform_shared_flags + apple_specific_flags + arm64_specific_flags,
    "//build-system:ios_sim_arm64": platform_shared_flags + apple_specific_flags + arm64_specific_flags,
    "@platforms//os:linux": platform_shared_flags + linux_specific_flags + arm64_specific_flags,
    "@platforms//os:macos": platform_shared_flags + macos_specific_flags + arm64_specific_flags,
    "//conditions:default": platform_shared_flags + apple_specific_flags + arm64_specific_flags,
})

dcsctp_sources = [ "webrtc/net/dcsctp/" + path for path in [

    




]]

fft4g_sources = [
    "fft4g/fft4g.h",
    "fft4g/fft4g.cc",
]

raw_combined_cpp_sources = webrtc_headers + webrtc_sources
raw_combined_objcpp_sources = webrtc_objcpp_sources

# Platform-specific source files: GCD task queue on Apple, stdlib on Linux
apple_only_cpp_sources = [
    "webrtc/rtc_base/task_queue_gcd.cc",
    "webrtc/rtc_base/task_queue_gcd.h",
    "webrtc/api/task_queue/default_task_queue_factory_gcd.cc",
    "webrtc/rtc_base/mac_ifaddrs_converter.cc",
]

linux_only_cpp_sources = [
    "webrtc/rtc_base/task_queue_stdlib.cc",
    "webrtc/rtc_base/task_queue_stdlib.h",
    "webrtc/api/task_queue/default_task_queue_factory_stdlib.cc",
]

# Files excluded from common sources because they are platform-specific
platform_specific_excludes = [
]

combined_cpp_sources = [
    "webrtc/" + path for path in raw_combined_cpp_sources
    if path not in platform_specific_excludes
] + arch_specific_sources + fft4g_sources + dcsctp_sources

combined_objcpp_sources = [
    "webrtc/" + path for path in raw_combined_objcpp_sources
]

genrule(
    name = "generate_field_trials_header",
    srcs = [
        ":webrtc/experiments/field_trials.py",
    ],
    cmd_bash = 
    """
    set -ex
    python3 $(location :webrtc/experiments/field_trials.py) header --output "$@"
    """,
    outs = [":field_trials_header/experiments/registered_field_trials.h"],
    visibility = [
        "//visibility:public",
    ]
)

cc_library(
    name = "field_trials_header",
    srcs = [],
    hdrs = [":field_trials_header/experiments/registered_field_trials.h"],
    includes = [
        "field_trials_header",
    ],
)

opus_header_list = [
]

genrule(
    name = "copy_opus_headers",
    srcs = [
        "//third-party/opus:Public/opus/{}".format(x) for x in opus_header_list
    ],
    cmd_bash = 
    """
    set -ex
    cp $(location //third-party/opus:Public/opus/opus_defines.h) $(location :opus_headers/third_party/opus/src/include/opus_defines.h)
    cp $(location //third-party/opus:Public/opus/opus_multistream.h) $(location :opus_headers/third_party/opus/src/include/opus_multistream.h)
    cp $(location //third-party/opus:Public/opus/opus_projection.h) $(location :opus_headers/third_party/opus/src/include/opus_projection.h)
    cp $(location //third-party/opus:Public/opus/opus_types.h) $(location :opus_headers/third_party/opus/src/include/opus_types.h)
    cp $(location //third-party/opus:Public/opus/opus.h) $(location :opus_headers/third_party/opus/src/include/opus.h)
    """,
    outs = [
        ":opus_headers/third_party/opus/src/include/{}".format(x) for x in opus_header_list
    ],
    visibility = [
        "//visibility:public",
    ]
)

cc_library(
    name = "opus_headers",
    srcs = [],
    hdrs = [
        ":opus_headers/third_party/opus/src/include/{}".format(x) for x in opus_header_list
    ],
    includes = [
        "opus_headers",
    ],
)

# WebRTC M159 includes libvpx by Chromium's path (third_party/libvpx/source/libvpx/vpx/...); our libvpx publishes
# Public/vpx/. Copied there, as the opus headers are.
libvpx_header_list = [
]

genrule(
    name = "copy_libvpx_headers",
    srcs = ["//third-party/libvpx:Public/vpx/{}".format(x) for x in libvpx_header_list],
    cmd_bash = "\n".join([
        "cp $(location //third-party/libvpx:Public/vpx/{0}) $(location :libvpx_headers/third_party/libvpx/source/libvpx/vpx/{0})".format(x)
        for x in libvpx_header_list
    ]),
    outs = [":libvpx_headers/third_party/libvpx/source/libvpx/vpx/{}".format(x) for x in libvpx_header_list],
)

cc_library(
    name = "libvpx_headers",
    hdrs = [":libvpx_headers/third_party/libvpx/source/libvpx/vpx/{}".format(x) for x in libvpx_header_list],
    includes = [
        "libvpx_headers",
    ],
)

objc_library(
    name = "webrtc_objc",
    enable_modules = True,
    module_name = "webrtc_objc",
    srcs = [ "webrtc/sdk/" + path for path in ios_objc_sources ] + [
        "webrtc/sdk/" + path for path in ios_objcpp_sources ] + [
        "webrtc/rtc_base/system/gcd_helpers.m",
    ],
    copts = [
        "-w",
        "-Ithird-party/webrtc/webrtc/",
        "-Ithird-party/webrtc/webrtc/sdk/objc",
        "-Ithird-party/webrtc/webrtc/sdk/objc/base",
        "-Ithird-party/libyuv",
        "-Ithird-party/webrtc/absl",
        "-DBSD=1",
        "-DHAVE_PTHREAD",
        "-DWEBRTC_APM_DEBUG_DUMP=0",
        "-DWEBRTC_USE_BUILTIN_ISAC_FLOAT",
        "-DWEBRTC_OPUS_VARIABLE_COMPLEXITY=0",
        "-DHAVE_NETINET_IN_H",
        "-DSCTP_SIMPLE_ALLOCATOR",
        "-DSCTP_PROCESS_LEVEL_LOCKS",
        "-D__Userspace__",
        "-D__Userspace_os_Darwin",
        "-DPACKAGE_VERSION=\\\"\\\"",
        "-DHAVE_SCTP",
        "-DWEBRTC_HAVE_DCSCTP",
        "-DWEBRTC_HAVE_SCTP",
        "-DNO_MAIN_THREAD_WRAPPING",
        "-DRTC_DISABLE_TRACE_EVENTS",
        "-DRTC_DISABLE_METRICS",
    ] + arch_specific_cflags + optimization_flags,
    deps = [
        "//third-party/boringssl:crypto",
        "//third-party/boringssl:ssl",
        "//third-party/opus",
        ":opus_headers",
        ":libvpx_headers",
        "//third-party/webrtc/libsrtp",
        "//third-party/libyuv",
        "//third-party/libvpx:vpx",
        "//submodules/ffmpeg",
        "//third-party/openh264",
        ":field_trials_header",
        "//third-party/webrtc/absl",
    ],
    cxxopts = [
        "-std=c++20",
    ],
    sdk_frameworks = [
        "AVFoundation",
        "AudioToolbox",
        "VideoToolbox",
        "UIKit",
        "CoreMedia",
        "CoreVideo",
        "CoreGraphics",
        "QuartzCore",
    ],
    weak_sdk_frameworks = [
        "Network",
        "Metal",
    ],
    visibility = ["//visibility:public"],
)

cc_library(
    name = "webrtc",
    srcs = combined_cpp_sources + select({
        "@platforms//os:linux": linux_only_cpp_sources,
        "//conditions:default": combined_objcpp_sources + apple_only_cpp_sources,
    }),
    copts = [
        "-w",
        "-include", "stdint.h",
        "-Ithird-party/webrtc/libsrtp/third_party/libsrtp/include",
        "-Ithird-party/webrtc/libsrtp/third_party/libsrtp/crypto/include",
        "-Ithird-party/webrtc/libsrtp",
        "-Ithird-party/webrtc/webrtc/",
        "-Ithird-party/libyuv",
        "-Ithird-party/webrtc/absl",
        "-DBSD=1",
        "-DHAVE_PTHREAD",
        "-DWEBRTC_APM_DEBUG_DUMP=0",
        "-DWEBRTC_USE_BUILTIN_ISAC_FLOAT",
        "-DWEBRTC_OPUS_VARIABLE_COMPLEXITY=0",
        "-DHAVE_NETINET_IN_H",
        "-DSCTP_SIMPLE_ALLOCATOR",
        "-DSCTP_PROCESS_LEVEL_LOCKS",
        "-D__Userspace__",
        "-DPACKAGE_VERSION=\\\"\\\"",
        "-DHAVE_SCTP",
        "-DWEBRTC_HAVE_DCSCTP",
        "-DWEBRTC_HAVE_SCTP",
        "-DNO_MAIN_THREAD_WRAPPING",
        "-DRTC_DISABLE_TRACE_EVENTS",
        "-DRTC_DISABLE_METRICS",
    ] + arch_specific_cflags + optimization_flags,
    cxxopts = [
        "-std=c++20",
    ],
    deps = [
        "//third-party/boringssl:crypto",
        "//third-party/boringssl:ssl",
        "//third-party/opus",
        ":opus_headers",
        ":libvpx_headers",
        "//third-party/libyuv",
        "//third-party/libvpx:vpx",
        "//submodules/ffmpeg",
        "//third-party/dav1d:dav1d_webrtc",
        "//third-party/openh264",
        ":field_trials_header",
        "//third-party/webrtc/crc32c",
        "//third-party/webrtc/libsrtp_config",
        "//third-party/webrtc/rnnoise:webrtc_rnnoise",
        "//third-party/webrtc/pffft",
        "//third-party/webrtc/libsrtp",
        "//third-party/webrtc/sframe",
        "//third-party/webrtc/absl",
    ] + select({
        "@platforms//os:linux": [],
        "//conditions:default": [":webrtc_platform_helpers"],
    }),
    linkopts = select({
        "@platforms//os:linux": ["-lpthread", "-lm"],
        "//conditions:default": [
            "-framework AVFoundation",
            "-framework AudioToolbox",
            "-framework VideoToolbox",
            "-framework CoreMedia",
            "-framework CoreVideo",
            "-framework CoreGraphics",
            "-framework QuartzCore",
            "-weak_framework Network",
            "-weak_framework Metal",
        ],
    }) + select({
        "@platforms//os:macos": ["-framework AppKit"],
        "//conditions:default": [],
    }),
    visibility = ["//visibility:public"],
)

# Minimal helpers needed by tgcalls C++ code on non-iOS platforms.
# Separate from webrtc_objc to avoid pulling in iOS SDK dependencies.
objc_library(
    name = "webrtc_platform_helpers",
    srcs = [
        "webrtc/rtc_base/system/gcd_helpers.m",
        "webrtc/rtc_base/system/cocoa_threading.mm",
    ],
    hdrs = [
        "webrtc/rtc_base/system/gcd_helpers.h",
        "webrtc/rtc_base/system/cocoa_threading.h",
    ],
    copts = [
        "-w",
        "-Ithird-party/webrtc/webrtc/",
        "-Ithird-party/webrtc/absl",
        "-DWEBRTC_MAC",
    ] + select({
        "@platforms//os:macos": [],
        "//conditions:default": ["-DWEBRTC_IOS"],
    }),
    deps = [
        "//third-party/webrtc/absl",
    ],
    visibility = ["//visibility:public"],
)

# The Opus DRED test signal, shared with tgcalls' group_opus_dred_test.
exports_files(["tests/OpusDredTestSignal.h"])

# Host tests of the Opus DRED patch (TGCALLS PATCH: Opus DRED; docs/superpowers/specs/2026-11-26-opus-dred-group-calls-design.md).
opus_dred_test_copts = [
    "-w",
    "-include", "stdint.h",
    "-Ithird-party/webrtc/webrtc/",
    "-Ithird-party/webrtc/absl",
] + arch_specific_cflags + optimization_flags

# libopus is built without its neural weights: the tests load the blob from OPUS_DNN_WEIGHTS
# (opus_dred_test::DnnWeights).
opus_dred_test_data = ["//third-party/opus:opus_dnn_weights"]
opus_dred_test_env = {"OPUS_DNN_WEIGHTS": "$(rootpath //third-party/opus:opus_dnn_weights)"}

cc_test(
    name = "opus_dred_encoder_test",
    srcs = ["tests/OpusDredEncoderTest.cpp", "tests/OpusDredTestSignal.h"],
    copts = opus_dred_test_copts,
    cxxopts = ["-std=c++20"],
    data = opus_dred_test_data,
    env = opus_dred_test_env,
    deps = [":webrtc"],
)

cc_test(
    name = "opus_dred_decoder_test",
    srcs = ["tests/OpusDredDecoderTest.cpp", "tests/OpusDredTestSignal.h"],
    copts = opus_dred_test_copts,
    cxxopts = ["-std=c++20"],
    data = opus_dred_test_data,
    env = opus_dred_test_env,
    deps = [":webrtc"],
)

cc_test(
    name = "neteq_dred_test",
    srcs = ["tests/NetEqDredTest.cpp", "tests/OpusDredTestSignal.h"],
    copts = opus_dred_test_copts,
    cxxopts = ["-std=c++20"],
    data = opus_dred_test_data,
    env = opus_dred_test_env,
    deps = [":webrtc"],
)

# The report the owner read before group senders switched DRED on (plan Task 5):
# ./build-input/bazel-9.2.0-darwin-arm64 run //third-party/webrtc:opus_dred_quality -- --input <s16le mono 48 kHz>
#   --out-dir <dir> --seed 1
cc_binary(
    name = "opus_dred_quality",
    srcs = ["tests/OpusDredQualityTool.cpp", "tests/OpusDredTestSignal.h"],
    copts = opus_dred_test_copts,
    cxxopts = ["-std=c++20"],
    data = opus_dred_test_data,
    env = opus_dred_test_env,
    deps = [":webrtc"],
)

# Host regression test for NetEq's Normal (CVE-2026-9119); the test's header says how to run it under ASan.
cc_test(
    name = "neteq_normal_test",
    srcs = ["tests/NetEqNormalTest.cpp"],
    copts = [
        "-w",
        "-include", "stdint.h",
        "-Ithird-party/webrtc/webrtc/",
        "-Ithird-party/webrtc/absl",
    ] + arch_specific_cflags + optimization_flags,
    cxxopts = [
        "-std=c++20",
    ],
    deps = [
        ":webrtc",
    ],
)
