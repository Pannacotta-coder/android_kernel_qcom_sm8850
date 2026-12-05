# Device tree lists for the cliffs (SM8635) family.
#
# The SoC tree in this repository pulls its devicetrees from
# //vendor/qcom/sm8850-devicetrees, which has no cliffs support. Cliffs boards
# are built from their own devicetree package instead; the lists below mirror
# arch/arm64/boot/dts/vendor/qcom/Makefile from the Motorola msm-6.1 tree
# (CONFIG_CTWO_DTB block). Techpack overlays (display, camera, audio, ...)
# are added together with their techpacks.

CLIFFS_DTSTREE = "//vendor/qcom/cliffs-devicetrees:msm_dt"

_cliffs_dtbs = [
    # Motorola ctwo (Edge 50 Ultra)
    "cliffs-ctwo-base.dtb",
]

_cliffs_dtbos = [
    # keep in sync with qcom/platform_map.bzl in cliffs-devicetrees
    "cliffs-ctwo-dvt1-overlay.dtbo",
    "cliffs-ctwo-dvt1b-overlay.dtbo",
    "cliffs-ctwo-evb3-overlay.dtbo",
    "cliffs-camera.dtbo",
    "cliffs-camera-sensor-ctwo-evb3.dtbo",
    "cliffs-audio.dtbo",
    "cliffs-audio-moto-ctwo-evb3.dtbo",
    "cliffs-eva.dtbo",
    "cliffs-gpu.dtbo",
    "cliffs-ipa.dtbo",
    "cliffs-kiwi-bt-ctwo-evb3.dtbo",
    "cliffs-kiwi-cnss-ctwo-dvt1b.dtbo",
    "cliffs-kiwi-cnss-ctwo-evb3.dtbo",
    "cliffs-sde-display-ctwo-evb3-overlay.dtbo",
    "cliffs-sde.dtbo",
    "cliffs-vidc.dtbo",
]

def is_cliffs_target(target):
    return target.startswith("cliffs")

def get_cliffs_dtb_list(_target):
    return list(_cliffs_dtbs)

def get_cliffs_dtbo_list(_target):
    return list(_cliffs_dtbos)

def get_cliffs_custom_dtbo_img_list(_target):
    return []
