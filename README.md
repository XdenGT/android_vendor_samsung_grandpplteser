# Vendor Tree — Samsung Galaxy J2 Prime / Grand Prime Plus (grandpplteser, SM-G532F)

Bu ağaç, LineageOS 16.0 (Android 9 Pie) için `grandpplteser` / SM-G532F (tek SIM,
32-bit) hedefinin **staging** vendor tree'sidir. Kaynak, Oreo dönemi
`vendor_grandppltedx` ağacıdır (`lineage-15.1`, `d7d1ff06`); git geçmişi
taşınmamıştır. CM13 vendor bundle (`grandpplteser`, `v1.3-cm13`, `3524810`)
yalnızca eksik `libsecril-client.so` ve karşılaştırma için kullanıldı.

- Toplam: **750 proprietary dosyası**, ağaç boyutu **196M**.
- Yerleşim: non-Treble; `proprietary/vendor/...` → `/system/vendor/...`,
  `proprietary/lib/...` → `/system/lib/...`.
- Raporlar: [CM13-DIFF.md](CM13-DIFF.md), [CM13-DIFF-FULL.txt](CM13-DIFF-FULL.txt),
  [VENDOR-CONFIGS.txt](VENDOR-CONFIGS.txt).

## Yapılan değişiklikler

### Kimlik ve yollar
- `grandppltedx-vendor.mk` → `grandpplteser-vendor.mk`;
  `grandppltedx-vendor-blobs.mk` → `grandpplteser-vendor-blobs.mk`.
- `Android.mk`: `ifeq ($(TARGET_DEVICE),grandpplteser)`.
- Tüm metin dosyalarında `grandppltedx` → `grandpplteser`,
  `SM-G532G` → `SM-G532F` (referans vendor'da `SM-G532G` metni yoktu).
- `Android.bp` modülü `libdpframework` adını ve `vendor: true` değerini korur.

### 32-bit hedef
- `proprietary/lib64/` ve `lib64/libSecMMCodec.so` kaldırıldı.
- `grandpplteser-vendor-blobs.mk` içindeki `lib64` kopyalama satırı kaldırıldı.
- `proprietary/lib` içinde 64-bit ELF kalmadı; aynı kütüphanenin 32-bit
  `lib/libSecMMCodec.so` dosyası duruyor.

### Tek SIM / RIL
- `proprietary/lib/libsec-ril-dsds.so` kaldırıldı. Bu, vendor'daki tek
  `dsds`/`multisim`/`gemini` adlı dosyaydı; `libsec-ril.so` (tek SIM) kaldı.
- CM13 vendor'dan 32-bit ARM `libsecril-client.so` eklendi:
  `proprietary/libsecril-client/libsecril-client.so` (30.208 bayt, ELF32 ARM).
  Oreo vendor'da ve LOS16 kaynaklarında yoktu.
- `Android.mk` içinde `libsecril-client` prebuilt modülü tanımlandı; modül
  `/system/lib/libsecril-client.so` altına kurulur. Device `device.mk` bu paketi
  zaten `PRODUCT_PACKAGES` içinde istiyor.
- `system.prop` / `rild.libpath=/system/lib/libsec-ril.so` ile uyumlu; ikinci
  RIL yolu veya `libsec-ril-dsds` yok.

### Modül ve kopyalama yolları
`grandpplteser-vendor-blobs.mk` blokları:

| Kaynak | Hedef |
|---|---|
| `proprietary/bin/{mtk-device-only,mtk-vendor,samsung}` | `/system/bin` |
| `proprietary/cameradata` | `/system/cameradata` |
| `proprietary/etc` | `/system/etc` |
| `proprietary/lib` | `/system/lib` |
| `proprietary/media` | `/system/media` |
| `proprietary/usr` | `/system/usr` |
| `proprietary/vendor` | `/system/vendor` |
| `proprietary/tee` | `/system/tee` |
| `proprietary/xbin` | `/system/xbin` |
| `proprietary/T9DB` | `/system/T9DB` |

Modül olarak kurulan ve `PRODUCT_COPY_FILES`'dan çıkarılan kütüphaneler:

| Modül | Kaynak | Kurulum yolu |
|---|---|---|
| `libcam.client` | `proprietary/lib/libcam.client.so` | `/system/lib` |
| `libcam_utils` | `proprietary/lib/libcam_utils.so` | `/system/lib` |
| `libion_mtk` | `proprietary/vendor/lib/libion_mtk.so` | `/system/vendor/lib` |
| `libdpframework` | `proprietary/vendor/lib/libdpframework.so` | `/system/vendor/lib` |

Bu dördü `grandpplteser-vendor.mk` içinde `PRODUCT_PACKAGES`'e eklendi; blobs
makefile'da `filter-out` ile kopyalama listesinden çıkarıldı. Böylece aynı hedefe
iki kez yazılmıyor. `libsecril-client` ayrı dizinde tutulduğu için kopyalama
listesine zaten girmiyor.

### Config çakışma kontrolü
Device tree ile aynı hedefe yazan vendor config'i kalmadı:

| Config | Vendor | Device tree | Sonuç |
|---|---|---|---|
| `gps.conf` | yok | `configs/gps/gps.conf` → `/system/etc/gps.conf` | Çakışma yok |
| `audio_policy.conf` | yok | `configs/audio/audio_policy.conf` → `/system/etc/audio_policy.conf` | Çakışma yok |
| `wpa_supplicant_overlay.conf` | yok | `configs/wifi/...` → `/system/vendor/etc/wifi/...` | Çakışma yok |
| `WMT_SOC.cfg` | `proprietary/etc/firmware/WMT_SOC.cfg` → `/system/etc/firmware/` | yok | Vendor'da kalır |
| `init.*.rc` | yok (yalnız `init.sec.boot.sh`) | `configs/init/` ve `rootdir/` → `/system/vendor/etc/init` | Çakışma yok |
| `spn-conf.xml` | **kaldırıldı** | `configs/carrier/spn-conf.xml` → `/system/etc/spn-conf.xml` | Device tree kazanır |
| `egl.cfg` | `proprietary/vendor/lib/egl/egl.cfg` | `BOARD_EGL_CFG` tanımlı; build'de kopyalama kuralı bulunamadı | Vendor'da kalır |
| `media_codecs_sec_primary/secondary.xml` | `proprietary/etc/...` → `/system/etc` | `configs/media/...` → `/system/vendor/etc` | Farklı hedef; ikisi de duruyor |

`proprietary/etc` altında **163**, `proprietary/vendor/etc` altında **1** dosya
(`mtk_omx_core.cfg`) ve `proprietary/vendor/lib/egl/egl.cfg` kaldı. Tam liste
[VENDOR-CONFIGS.txt](VENDOR-CONFIGS.txt) içindedir. Ağırlıklı gruplar:
`audio_param` (93 dosya), `audio_effects_sec.conf`, `audio_em.xml`, `bluetooth/`,
`dhcpcd/`, `firmware/`, `fmr/`, `mddb/`, `apdb/`, `wide-dhcpv6/`, `ppp/`,
`radvd/`, `custom.conf`, `epdg_apns_conf.xml`, `factory.ini`, `nwk_info.xml`,
`plmn_*.bin`, `security_profile.dat`, `spn-conf.xml` (kaldırıldı), `strongswan.conf`,
`mtklog-config.prop`, `xlog-*` ve `init.sec.boot.sh`.

## Eklenen / çıkarılan dosyalar

**Eklendi**
- `proprietary/libsecril-client/libsecril-client.so` — CM13 vendor, 32-bit ARM.
- `CM13-DIFF.md`, `CM13-DIFF-FULL.txt`, `VENDOR-CONFIGS.txt` — raporlar.
- Bu `README.md` (referansın 3 satırlık README'si değiştirildi).

**Çıkarıldı**
- `proprietary/lib/libsec-ril-dsds.so` — tek SIM.
- `proprietary/lib64/` — 32-bit hedef.
- `proprietary/etc/spn-conf.xml` — device tree ile aynı hedef; içerik aynı.
- `proprietary/lib64` kopyalama satırı.

**Yeniden adlandırıldı**
- `grandppltedx-vendor.mk` → `grandpplteser-vendor.mk`.
- `grandppltedx-vendor-blobs.mk` → `grandpplteser-vendor-blobs.mk`.

## Bilinen eksikler / riskler

1. `libsecril-client.so` CM13 (Android 6.0) dönemine ait; Pie `rild` ile ilk
   boot'ta doğrulanmalı. `NEEDED`: `libutils`, `libcutils`, `libhardware_legacy`,
   `libc++`, `libdl`, `libc`, `libm`.
2. CM13'te olup Oreo vendor'da olmayan ve **eklenmeyen** dosyalar:
   `bin/MtkCodecService`, `lib/libBnMtkCodec.so`, `usr/keylayout/ACCDET.kl`,
   `usr/keylayout/AVRCP.kl` ve `lib/libk2ViewerJni.so`. Bunların bir kısmı
   Oreo/Pie'da kaynaktan gelen servislerle değiştirilmiş olabilir; boot
   logcat'inde eksiklik görülürse ayrıca ele alınmalı.
3. `rild`, `libril`, `libxml2`, `libprotobuf-cpp-full`, `libcamera_client`,
   `libcamera_metadata` CM13'te var; LOS16'da kaynaktan build ediliyor.
   `libui_ext`, `libgui_ext`, `libgralloc_extra` device tree'nin
   `mtk/graphics` kaynağından build ediliyor.
4. `media_codecs_sec_primary/secondary.xml` aynı içerikle iki yolda
   (`/system/etc` vendor'dan, `/system/vendor/etc` device'tan) duruyor. Farklı
   hedefler olduğu için çakışma yok; Pie tarafında hangisinin okunduğu boot
   logcat'inde doğrulanmalı.
5. Vendor config'lerinin bir kısmı (ör. `custom.conf`, `factory.ini`,
   `epdg_apns_conf.xml`) cihaza özgü; SM-G532F stok firmware ile birebir aynı
   olup olmadığı ayrıca doğrulanmadı.
6. Bu ağaçta ilk build denemesi Oturum 4’te başlatıldı; ilk hata `libril`
   modülüydü ve device `BoardConfig.mk` içindeki `BOARD_PROVIDES_LIBRIL`
   kaldırılarak düzeltildi. Güncel build durumu plan ve `refs-notes.md` §11’de.

## Binary blob düzeltmeleri

### gps.default.so — codec_sock yolu (v1.19 / Build-49)

- `proprietary/lib/hw/gps.default.so` içindeki `/data/misc/codec_sock`
  (21 byte) → `/data/misc/gps/c_sock` (21 byte). Aynı uzunlukta olduğu için
  ELF yapısı değişmez; yalnızca string değişir.
- Eski SHA256: `7104012d6bf5ccd1bfada08b2abb417f242fe36ab648e8429a0c384078c3a88f`
- Yeni SHA256: `4b098e9e2bea1e3b40e2f4bca1c4462554791c7eec18e2a68d6403f2e8a3ac54`
- Gerekçe: GNSS servisi `/data/misc/codec_sock` soketini yaratınca
  `gps:inet` sahipliği oluşuyordu; `/data/misc` sticky bit'i nedeniyle
  `cameraserver`/`mediaserver` aynı yola erişemiyor, `media.camera`
  yayınlanmıyordu. Yol `/data/misc/gps` altına taşındı; GNSS servisinden
  `misc` grubu kaldırıldı.
- Yedek: `E:\LOS16\04-LOGS\boot-49\gps.default.so.v1.18.bak`

### GNSS — CM13 mnld + CM13 gps.default.so (v1.20 / Build-50)

- `proprietary/xbin/mnld`: Oreo `59cd2edc...` → CM13 `c4463cf6...`.
- `proprietary/lib/hw/gps.default.so`: Oreo c_sock `4b098e9e...` → CM13
  orijinal `96c7b8ec...` üzerine c_sock yaması `65f6c649...`.
- `libmnl` `ac117a9f...` ve `mtk_agpsd` `6743a898...` değişmedi.
- Gerekçe: v1.19 A/B'de CM13 mnld + CM13 HAL açık havada 7 uydu / fix /
  `GET_RTC_OK=18` aldı; Oreo çifti 1–3 uydu / 0 fix / `GET_RTC_FAIL` idi.
  LNA pini GPIO79 ve kernel/DTS değişmedi.
- Yedek: `E:\LOS16\04-LOGS\v120-backup\mnld-oreo-vendor`,
  `gps-default-oreo-vendor`.
- **Known issue (v1.20.1'de incelenecek):** `tombstone_13` — `mnld` child
  SIGSEGV at `strncmp`/`__libc_init` (17:55); parent `mnld` PID stable,
  GNSS fix works.

## Kaynaklar
- Oreo vendor: `/home/aden/android/los16_refs/vendor_grandppltedx`
  (`lineage-15.1`, `d7d1ff06`).
- CM13 vendor: `/home/aden/android/los16_vendor_cm13_inspect`
  (`grandpplteser`, `v1.3-cm13`, `3524810`).
- Device tree: `/home/aden/android/los16_device_staging/grandpplteser`.
- Plan/notlar: `E:\LOS16\LOS16-plan.md`, `E:\LOS16\02-REFS\refs-notes.md`.
