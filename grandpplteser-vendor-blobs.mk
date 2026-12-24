#bin
PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/bin/mtk-device-only,$(TARGET_COPY_OUT_SYSTEM)/bin)
PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/bin/mtk-vendor,$(TARGET_COPY_OUT_SYSTEM)/bin)
PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/bin/samsung,$(TARGET_COPY_OUT_SYSTEM)/bin)

# camdata / yuv420
PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/cameradata,$(TARGET_COPY_OUT_SYSTEM)/cameradata)

# self-explanatory
PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/etc,$(TARGET_COPY_OUT_SYSTEM)/etc)

PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/lib,$(TARGET_COPY_OUT_SYSTEM)/lib)


PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/media,$(TARGET_COPY_OUT_SYSTEM)/media)

PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/usr,$(TARGET_COPY_OUT_SYSTEM)/usr)

PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/vendor,$(TARGET_COPY_OUT_VENDOR))

PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/tee,$(TARGET_COPY_OUT_SYSTEM)/tee)

PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/xbin,$(TARGET_COPY_OUT_SYSTEM)/xbin)

PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,vendor/samsung/grandpplteser/proprietary/T9DB,$(TARGET_COPY_OUT_SYSTEM)/T9DB)

# These four libraries are installed by prebuilt modules (Android.mk/Android.bp).
# Do not also copy them via PRODUCT_COPY_FILES (avoids duplicate install rules).
PRODUCT_COPY_FILES := $(filter-out \
    vendor/samsung/grandpplteser/proprietary/lib/libcam.client.so:$(TARGET_COPY_OUT_SYSTEM)/lib/libcam.client.so \
    vendor/samsung/grandpplteser/proprietary/lib/libcam_utils.so:$(TARGET_COPY_OUT_SYSTEM)/lib/libcam_utils.so \
    vendor/samsung/grandpplteser/proprietary/vendor/lib/libion_mtk.so:$(TARGET_COPY_OUT_VENDOR)/lib/libion_mtk.so \
    vendor/samsung/grandpplteser/proprietary/vendor/lib/libdpframework.so:$(TARGET_COPY_OUT_VENDOR)/lib/libdpframework.so, \
    $(PRODUCT_COPY_FILES))


