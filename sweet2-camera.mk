# Copyright (C) 2023 Paranoid Android
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Namespace
PRODUCT_SOONG_NAMESPACES += \
    vendor/xiaomi/camera

MIUICAMERA_PATH := vendor/xiaomi/camera

# Uses MiuiCamera
$(call soong_config_set,camera,package_name,com.xiaomi.sessionparams.clientName)
$(call soong_config_set_bool,camera,uses_miui_camera,true)

# Camera property
PRODUCT_PRODUCT_PROPERTIES += \
    ro.com.google.lens.oem_camera_package=com.android.camera \
    ro.product.mod_device=sweet2_global \
    ro.product.marketname=Redmi Note 12 Pro 4G \
    camera.disable_zsl_mode=true \
    ro.miui.notch=1

PRODUCT_SYSTEM_PROPERTIES += \
    persist.vendor.camera.privapp.list=com.android.camera \
    persist.sys.cam.skip_detach_image=true

# AI scene (ASD) models — diambil dari MIUI OS1.0.34.0.THGMIXM sweet_k6a.
# Tanpa file ini, com.mi.node.aiasd gagal init model dan Leica Authentic
# membuat libcamera_scene.so melempar std::bad_alloc.
PRODUCT_COPY_FILES += \
    $(MIUICAMERA_PATH)/prebuilt/camera/model_back.dlc:$(TARGET_COPY_OUT_VENDOR)/etc/camera/model_back.dlc \
    $(MIUICAMERA_PATH)/prebuilt/camera/model_front.dlc:$(TARGET_COPY_OUT_VENDOR)/etc/camera/model_front.dlc \
    $(MIUICAMERA_PATH)/prebuilt/camera/GpuKernelRepo.pb:$(TARGET_COPY_OUT_VENDOR)/etc/camera/GpuKernelRepo.pb

PRODUCT_PACKAGES += \
    android.hidl.memory.block@1.0 \
    android.hidl.memory.block@1.0.vendor

# Init scripts
PRODUCT_COPY_FILES += \
    $(MIUICAMERA_PATH)/init/init.miuicamera.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.miuicamera.rc

# MIUI Camera Overlay
PRODUCT_PACKAGES += \
    MiuiCameraOverlay

# Permissions
PRODUCT_COPY_FILES += \
    $(MIUICAMERA_PATH)/configs/permissions/miuicamera-permissions.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/default-permissions/miuicamera-permissions.xml \
    $(MIUICAMERA_PATH)/configs/permissions/miuicamera-hiddenapi-package-whitelist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-whitelist.xml \
    $(MIUICAMERA_PATH)/configs/permissions/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-miuicamera.xml

# Sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(MIUICAMERA_PATH)/sepolicy/vendor
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(MIUICAMERA_PATH)/sepolicy/private
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += $(MIUICAMERA_PATH)/sepolicy/public

# Vendor Proprietary
$(call inherit-product, vendor/xiaomi/camera/miuicamera.mk)
