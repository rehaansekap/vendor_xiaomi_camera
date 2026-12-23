/*
 * Copyright (C) 2026 The ArrowOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Android 13 platform libc++.so does not export
 *   std::__1::__libcpp_verbose_abort(char const*, ...)
 * which newer NDK libc++ (used by the MiuiCamera blobs
 * libcamera_algoup_jni.xiaomi.so and
 * android.hardware.graphics.common-V5-ndk.so) references on abort paths.
 * The shim libraries are DT_NEEDED by those blobs, so defining the symbol
 * here lets the dynamic linker resolve it.
 */

#include <cstdarg>
#include <cstdio>
#include <cstdlib>

extern "C" void libcxx_verbose_abort_shim(const char* fmt, ...)
        __asm__("_ZNSt3__122__libcpp_verbose_abortEPKcz");

extern "C" void libcxx_verbose_abort_shim(const char* fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    if (fmt != nullptr) {
        std::vfprintf(stderr, fmt, ap);
    }
    va_end(ap);
    std::abort();
}
