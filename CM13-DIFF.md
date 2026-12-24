# CM13 vendor bundle diff — grandpplteser

Tarih: 2026-12-24  
Kaynak: `/home/aden/android/los16_vendor_cm13_inspect` (`grandpplteser`, `v1.3-cm13`, `3524810`, 232 dosya).  
Hedef: `/home/aden/android/los16_vendor_staging/grandpplteser` (Oreo `vendor_grandppltedx` tabanı, 750 dosya).

## Yöntem
- CM13 yolu `proprietary/system/<x>` → `<x>`.
- Oreo yolu `proprietary/bin/{mtk-device-only,mtk-vendor,samsung}/<x>` → `bin/<x>`.
- Staging `proprietary/libsecril-client/libsecril-client.so` → `lib/libsecril-client.so` (modülle `/system/lib` altına kurulur).
- Oreo `proprietary/vendor/...` yapısı CM13 `vendor/...` ile aynı sistem yolu değildir; aynı isimli dosyalar için ayrıca "taşınanlar" tablosuna bakın.

## Özet

| Ölçüm | Staged | CM13 | Ortak | Yalnız staged | Yalnız CM13 |
|---|---:|---:|---:|---:|---:|
| Tüm dosyalar | 750 | 232 | 195 | 555 | 37 |
| `.so` dosyaları | 429 | 179 | 148 | 281 | 31 |

Staging, Oreo vendor tabanından **3 dosya çıkarıp 1 dosya ekledi**:
- Çıkarıldı: `lib/libsec-ril-dsds.so` (tek SIM), `lib64/libSecMMCodec.so` (32-bit hedef), `etc/spn-conf.xml` (device tree aynı hedefe aynı içerikle kopyalıyor).
- Eklendi: `lib/libsecril-client.so` (CM13 vendor’dan, 32-bit ARM, `proprietary/libsecril-client/` altında prebuilt modül olarak).

## CM13’te olup staging’de olmayanlar (37)

Bunların bir kısmı Oreo vendor’da `vendor/lib` altına taşınmış, bir kısmı LOS16 kaynağından build ediliyor, bir kısmı da bilinçli olarak alınmadı.

| CM13 yolu | Oreo/staging karşılığı / not |
|---|---|
| `bin/MtkCodecService` | CM13-only; Oreo/Pie uses source-built OMX service. Verify if needed. |
| `bin/rild` | Built from LOS16 source. |
| `etc/media_profiles.xml` | Device tree supplies configs/media/media_profiles.xml as vendor/etc/media_profiles_V1_0.xml. |
| `lib/camera.mt6737t.so` | Oreo vendor uses lib/hw/camera.mt6735.so; device is legacy camera HAL1. |
| `lib/egl/egl.cfg` | Taşındı: `vendor/lib/egl/egl.cfg` |
| `lib/egl/libGLES_android.so` | Device.mk includes libGLES_android (source). |
| `lib/egl/libGLES_mali.so` | Taşındı: `vendor/lib/egl/libGLES_mali.so` |
| `lib/hw/camera.mt6737t.so` | Oreo vendor uses lib/hw/camera.mt6735.so. |
| `lib/hw/gatekeeper.mt6737t.so` | Device uses source gatekeeper@1.0-impl. |
| `lib/hw/gralloc.mt6737t.so` | Oreo vendor uses lib/hw/gralloc.mt6735.so; HWC2 path is source-built. |
| `lib/hw/hwcomposer.mt6737t.so` | Oreo vendor uses lib/hw/hwcomposer.mt6735.so; TARGET_USES_HWC2=true. |
| `lib/hw/keystore.mt6737t.so` | Device uses source keymaster@3.0-impl. |
| `lib/hw/memtrack.mt6737t.so` | Oreo vendor uses lib/hw/memtrack.mt6735.so; device uses source memtrack@1.0-impl. |
| `lib/hw/sensors.mt6737t.so` | Oreo vendor uses lib/hw/sensors.mt6735.so; device uses source sensors@1.0-impl. |
| `lib/libBnMtkCodec.so` | CM13-only; not present in Oreo vendor. Possible legacy OMX gap. |
| `lib/libcamera_client.so` | Built from LOS16 source. |
| `lib/libcamera_metadata.so` | Built from LOS16 source. |
| `lib/libdpframework.so` | Taşındı: `vendor/lib/libdpframework.so` |
| `lib/libgas.so` | Taşındı: `vendor/lib/libgas.so` |
| `lib/libged.so` | Taşındı: `vendor/lib/libged.so` |
| `lib/libgpu_aux.so` | Taşındı: `vendor/lib/libgpu_aux.so` |
| `lib/libgralloc_extra.so` | Device tree builds mtk/graphics source. |
| `lib/libgui_ext.so` | Device tree builds mtk/graphics source. |
| `lib/libion_mtk.so` | Taşındı: `vendor/lib/libion_mtk.so` |
| `lib/libk2ViewerJni.so` | CM13-only; not present in Oreo vendor. Not referenced by device.mk. |
| `lib/libm.so` | CM13-only oddity; not added. |
| `lib/libm4u.so` | Taşındı: `vendor/lib/libm4u.so` |
| `lib/libpq_cust.so` | Taşındı: `vendor/lib/libpq_cust.so` |
| `lib/libpq_prot.so` | Taşındı: `vendor/lib/libpq_prot.so` |
| `lib/libprotobuf-cpp-full.so` | Built from LOS16 source (device.mk includes libprotobuf-cpp-full). |
| `lib/libril.so` | Built from LOS16 source. |
| `lib/libui_ext.so` | Device tree builds mtk/graphics source. |
| `lib/libxml2.so` | Built from LOS16 source (device.mk includes libxml2). |
| `lib64/libSecMMCodec.so` | Bilinçli olarak alınmadı (64-bit). Staging’de 32-bit `lib/libSecMMCodec.so` var. |
| `usr/keylayout/ACCDET.kl` | CM13-only keylayout; not present in Oreo vendor. |
| `usr/keylayout/AVRCP.kl` | CM13-only keylayout; not present in Oreo vendor. |
| `vendor/lib/mediadrm/libmockdrmcryptoplugin.so` | Device.mk includes libmockdrmcryptoplugin; built from LOS16 source. |

## Staging’de olup CM13’te olmayanlar (555)

Tam liste `CM13-DIFF-FULL.txt` içinde. Dizin dağılımı:

| Dizin | Yalnız staged dosya |
|---|---:|
| `T9DB/` | 19 |
| `bin/` | 67 |
| `cameradata/` | 2 |
| `etc/` | 138 |
| `lib/` | 263 |
| `media/` | 27 |
| `tee/` | 14 |
| `usr/` | 3 |
| `vendor/` | 22 |

Yalnız staged `.so` sayısı: **281**. CM13’e göre fazla olan blob’ların büyük kısmı Oreo dönemine ait ek Samsung/MediaTek kütüphaneleri, `tee`, `T9DB`, `cameradata`, `media` ve `etc/audio_param` dosyalarıdır.

## Taşınan dosyalar (CM13 `lib/` → Oreo `vendor/lib/`)

| CM13 yolu | Staging yolu |
|---|---|
| `lib/egl/egl.cfg` | `vendor/lib/egl/egl.cfg` |
| `lib/egl/libGLES_mali.so` | `vendor/lib/egl/libGLES_mali.so` |
| `lib/libdpframework.so` | `vendor/lib/libdpframework.so` |
| `lib/libgas.so` | `vendor/lib/libgas.so` |
| `lib/libged.so` | `vendor/lib/libged.so` |
| `lib/libgpu_aux.so` | `vendor/lib/libgpu_aux.so` |
| `lib/libion_mtk.so` | `vendor/lib/libion_mtk.so` |
| `lib/libm4u.so` | `vendor/lib/libm4u.so` |
| `lib/libpq_cust.so` | `vendor/lib/libpq_cust.so` |
| `lib/libpq_prot.so` | `vendor/lib/libpq_prot.so` |

`lib64/libSecMMCodec.so` bilinçli olarak alınmadı; aynı kütüphanenin 32-bit sürümü `lib/libSecMMCodec.so` olarak staging’de mevcut.

