
load("@rules_cc//cc:cc_library.bzl", "cc_library")

ffmpeg_header_paths = [
]

# The genrule's archives. `ffmpeg_lib` below lists them again in link order: add a new one there too.
ffmpeg_libs = [
    "libavutil.a",
    "libavcodec.a",
    "libavformat.a",
    "libswresample.a",
]

source_files = glob([
    "Sources/**/*",
], exclude = ["Sources/**/.*"])

filegroup(
    name = "FFMpegSources",
    srcs = source_files,
)

vpx_headers = [
]

vpx_libs = [
    "VPX",
]

opus_headers = [
]

opus_libs = [
    "opus",
]

dav1d_headers = [
]

dav1d_libs = [
    "dav1d",
]

genrule(
    name = "libffmpeg_build",
    srcs = [
        ":FFMpegSources"
    ] + [
        "//third-party/libvpx:Public/vpx/{}".format(x) for x in vpx_headers
    ] + [
        "//third-party/libvpx:Public/vpx/lib{}.a".format(x) for x in vpx_libs
    ] + [
        "//third-party/opus:Public/opus/{}".format(x) for x in opus_headers
    ] + [
        "//third-party/opus:Public/opus/lib/lib{}.a".format(x) for x in opus_libs
    ] + [
        "//third-party/dav1d:Public/{}".format(x) for x in dav1d_headers
    ] + [
        "//third-party/dav1d:Public/dav1d/lib/lib{}.a".format(x) for x in dav1d_libs
    ],
    cmd_bash =
    """
        set -x

        ABS_RULEDIR="$$(pwd)/$(RULEDIR)"
        echo "ABS_RULEDIR=$$ABS_RULEDIR"

        SOURCE_PATH="$$ABS_RULEDIR/FFMpegSource"
        rm -rf "$$SOURCE_PATH"

        cp -R "submodules/ffmpeg/Sources/FFMpeg" "$$SOURCE_PATH"

        mkdir "$$SOURCE_PATH/libvpx"
        mkdir -p "$$SOURCE_PATH/libvpx/include/vpx"
        mkdir -p "$$SOURCE_PATH/libvpx/lib"
    """ +
        "\n" +
        "\n".join([
            "cp $(location //third-party/libvpx:Public/vpx/{}) $$SOURCE_PATH/libvpx/include/vpx/".format(x) for x in vpx_headers
        ]) +
        "\n" +
        "\n".join([
            "cp $(location //third-party/libvpx:Public/vpx/libVPX.a) $$SOURCE_PATH/libvpx/lib/".format(x) for x in vpx_libs
        ]) +
        "\n" +
    """
    
        mkdir "$$SOURCE_PATH/libopus"
        mkdir -p "$$SOURCE_PATH/libopus/include/opus"
        mkdir -p "$$SOURCE_PATH/libopus/lib"
    """ + 
        "\n" +
        "\n".join([
            "cp $(location //third-party/opus:Public/opus/{}) $$SOURCE_PATH/libopus/include/opus/".format(x) for x in opus_headers
        ]) +
        "\n" +
        "\n".join([
            "cp $(location //third-party/opus:Public/opus/lib/lib{}.a) $$SOURCE_PATH/libopus/lib/".format(x) for x in opus_libs
        ]) +
        "\n" +
    """
        mkdir "$$SOURCE_PATH/libdav1d"
        mkdir -p "$$SOURCE_PATH/libdav1d/include"
        mkdir -p "$$SOURCE_PATH/libdav1d/include/compat"
        mkdir -p "$$SOURCE_PATH/libdav1d/include/compat/msvc"
        mkdir -p "$$SOURCE_PATH/libdav1d/include/compat/gcc"
        mkdir -p "$$SOURCE_PATH/libdav1d/include/common"
        mkdir -p "$$SOURCE_PATH/libdav1d/include/dav1d"
        mkdir -p "$$SOURCE_PATH/libdav1d/lib"
    """ + 
    "\n" +
        "\n".join([
            "cp $(location //third-party/dav1d:Public/{}) $$SOURCE_PATH/libdav1d/include/{}".format(x, x) for x in dav1d_headers
        ]) +
        "\n" +
        "\n".join([
            "cp $(location //third-party/dav1d:Public/dav1d/lib/lib{}.a) $$SOURCE_PATH/libdav1d/lib/".format(x) for x in dav1d_libs
        ]) +
        "\n" +
    """
        BUILD_DIR="$$ABS_RULEDIR/build"
        rm -rf "$$BUILD_DIR"
        mkdir -p "$$BUILD_DIR"

        VARIANT=release

        FFMPEG_VERSION="8.1.2"

        if [ "$(TARGET_CPU)" == "ios_arm64" ]; then
            BUILD_ARCH="arm64"
        elif [ "$(TARGET_CPU)" == "ios_sim_arm64" ]; then
            BUILD_ARCH="sim_arm64"
            VARIANT="debug"
        elif [ "$(TARGET_CPU)" == "darwin_arm64" ]; then
            BUILD_ARCH="macos_arm64"
            VARIANT="debug"
        elif [ "$(TARGET_CPU)" == "k8" ] || [ "$(TARGET_CPU)" == "x86_64" ]; then
            BUILD_ARCH="linux_x86_64"
        elif [ "$(TARGET_CPU)" == "aarch64" ] || [ "$(TARGET_CPU)" == "arm64" ]; then
            BUILD_ARCH="linux_arm64"
        else
            echo "Unsupported architecture $(TARGET_CPU)"
        fi

        "$$SOURCE_PATH/build-ffmpeg-bazel.sh" "$$VARIANT" "$$BUILD_ARCH" "$$BUILD_DIR" "$$SOURCE_PATH" "$$FFMPEG_VERSION"
    """ + "\n" + "\n".join([
        "cp \"$$BUILD_DIR/FFmpeg-iOS/include/{header_path}\" \"$(location Public/third_party/ffmpeg/{header_path})\"".format(header_path = header_path) for header_path in ffmpeg_header_paths
    ]) + "\n" + "\n".join([
        "cp \"$$BUILD_DIR/FFmpeg-iOS/include/{header_path}\" \"$(location Public/{header_path})\"".format(header_path = header_path) for header_path in ffmpeg_header_paths
    ]) + "\n" + "\n".join([
        "cp \"$$BUILD_DIR/FFmpeg-iOS/lib/{lib}\" \"$(location {lib})\"".format(lib = lib) for lib in ffmpeg_libs
    ]),
    outs = [
        "Public/third_party/ffmpeg/{}".format(header_path) for header_path in ffmpeg_header_paths
    ] + [
        "Public/{}".format(header_path) for header_path in ffmpeg_header_paths
    ] + ffmpeg_libs,
    visibility = [
        "//visibility:public",
    ],
)

cc_library(
    name = "ffmpeg_lib",
    # Each archive before the ones it calls: GNU ld (Linux) reads archives once, in order, so libavutil last.
    srcs = [
        "libavformat.a",
        "libavcodec.a",
        "libswresample.a",
        "libavutil.a",
    ],
    visibility = [
        "//visibility:public",
    ]
)

cc_library(
    name = "ffmpeg",
    hdrs = ["Public/third_party/ffmpeg/" + x for x in ffmpeg_header_paths] + ["Public/" + x for x in ffmpeg_header_paths],
    includes = [
        "Public",
    ],
    linkopts = select({
        "@platforms//os:linux": ["-lbz2", "-lz"],
        "//conditions:default": [
            "-lbz2", "-liconv", "-lz",
            "-framework AudioToolbox",
            "-framework CoreAudio",
            "-framework VideoToolbox",
        ],
    }),
    deps = [
        ":ffmpeg_lib",
        "//third-party/libvpx:vpx",
        "//third-party/opus:opus",
        "//third-party/dav1d:dav1d",
    ],
    visibility = [
        "//visibility:public",
    ],
)
