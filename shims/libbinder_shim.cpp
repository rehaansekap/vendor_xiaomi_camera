/*
 * Copyright (C) 2026 The LineageOS Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

// Minimal libbinder_shim: provides the legacy android::binder::atrace_begin /
// atrace_end symbols that libgui-xiaomi.so (MiuiCamera) links against.
// Newer libbinder no longer exports these; tracing hooks are no-ops here.

namespace android {
namespace binder {

void atrace_begin(unsigned long, const char*) {}
void atrace_begin(unsigned long long, const char*) {}
void atrace_end(unsigned long) {}
void atrace_end(unsigned long long) {}

}  // namespace binder
}  // namespace android
