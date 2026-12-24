$(call inherit-product, vendor/samsung/grandpplteser/grandpplteser-vendor-blobs.mk)

# Prebuilt libraries whose blobs are excluded from PRODUCT_COPY_FILES above.
PRODUCT_PACKAGES += \
    libcam.client \
    libcam_utils \
    libion_mtk \
    libdpframework
