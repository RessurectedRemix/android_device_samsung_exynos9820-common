#
# Open Linaro camera HAL (hardware/samsung_slsi-linaro/camera/N23).
#
# Inherit this from the device.mk of a device whose sensors are listed in
# camera/BoardConfigCamera.mk and whose vendor tree no longer carries
# Samsung's libexynoscamera3 and camera.exynos98x5.
#

TARGET_USES_LINARO_CAMERA := true

PRODUCT_PACKAGES += \
    camera.linaro

# Recording profiles for the camera IDs of the Linaro HAL, selected with
# ro.media.xml_variant.profiles
PRODUCT_COPY_FILES += \
    device/samsung/exynos9820-common/camera/media_profiles_linaro.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_linaro.xml \
    device/samsung/exynos9820-common/camera/media_profiles_linaro_f62.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_linaro_f62.xml

PRODUCT_SOONG_NAMESPACES += \
    hardware/samsung_slsi-linaro/camera/N23
