# Removes the FFmpeg media backend from a deployed Qt runtime directory.
#
# The application only plays its own bundled animations and a short audio clip, which the native
# Windows Media Foundation backend handles. Shipping FFmpeg would add a large decoder surface with
# a steady stream of security advisories for no functional gain.
#
# Usage: cmake -DAPD_RUNTIME_DIR=<dir> -P RemoveFFmpegRuntime.cmake

if (NOT APD_RUNTIME_DIR)
    message(FATAL_ERROR "APD_RUNTIME_DIR is not set.")
endif()

file(GLOB APD_FFMPEG_RUNTIME_FILES
    "${APD_RUNTIME_DIR}/avcodec-*.dll"
    "${APD_RUNTIME_DIR}/avdevice-*.dll"
    "${APD_RUNTIME_DIR}/avfilter-*.dll"
    "${APD_RUNTIME_DIR}/avformat-*.dll"
    "${APD_RUNTIME_DIR}/avutil-*.dll"
    "${APD_RUNTIME_DIR}/swresample-*.dll"
    "${APD_RUNTIME_DIR}/swscale-*.dll"
    "${APD_RUNTIME_DIR}/multimedia/ffmpegmediaplugin*.dll"
)

foreach (APD_FFMPEG_RUNTIME_FILE IN LISTS APD_FFMPEG_RUNTIME_FILES)
    message(STATUS "Removing FFmpeg runtime file: ${APD_FFMPEG_RUNTIME_FILE}")
    file(REMOVE "${APD_FFMPEG_RUNTIME_FILE}")
endforeach()
