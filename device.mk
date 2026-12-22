$(call inherit-product, vendor/samsung/grandprimeve3g/blobs.mk)
PRODUCT_AAPT_CONFIG := normal hdpi
PRODUCT_AAPT_PREF_CONFIG := hdpi
PRODUCT_CHARACTERISTICS := phone
PRODUCT_FULL_TREBLE_OVERRIDE := false
PRODUCT_COPY_FILES += $(foreach f,fstab.sc8830 init.board.rc init.sc8830.rc init.sc8830.usb.rc init.wifi.rc ueventd.sc8830.rc,device/samsung/grandprimeve3g/root/$(f):root/$(f))
PRODUCT_PACKAGES += \
    gralloc.sc8830 hwcomposer.sc8830 libHWCUtils \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.graphics.composer@2.1-service \
    android.hardware.graphics.mapper@2.0-impl \
    android.hardware.keymaster@3.0-impl android.hardware.keymaster@3.0-service \
    android.hardware.light@2.0-impl android.hardware.light@2.0-service \
    android.hardware.audio@2.0-impl android.hardware.audio@2.0-service \
    android.hardware.audio.effect@2.0-impl \
    android.hardware.memtrack@1.0-impl android.hardware.memtrack@1.0-service \
    android.hardware.sensors@1.0-impl android.hardware.sensors@1.0-service \
    android.hardware.vibrator@1.0-impl android.hardware.vibrator@1.0-service \
    android.hardware.usb@1.0-service android.hardware.gatekeeper@1.0-service \
    android.hardware.gatekeeper@1.0-impl gatekeeper.default \
    libtinyalsa libstdc++ audio.a2dp.default audio.r_submix.default audio.usb.default
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=240 ro.opengles.version=131072 ro.hardware.egl=mali \
    ro.config.low_ram=true ro.zygote=zygote32 \
    dalvik.vm.heapstartsize=5m dalvik.vm.heapgrowthlimit=96m dalvik.vm.heapsize=192m \
    dalvik.vm.dex2oat-threads=1 dalvik.vm.boot-dex2oat-threads=1 \
    ro.adb.secure=1
