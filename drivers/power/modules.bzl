load(":drivers/power/mmi_lpd_mitigate/modules.bzl", register_mmi_lpd_mitigate = "register_modules")
load(":drivers/power/reset/modules.bzl", register_reset = "register_modules")
load(":drivers/power/supply/mmi/modules.bzl", register_mmi_supply = "register_modules")
load(":drivers/power/supply/modules.bzl", register_supply = "register_modules")

def register_modules(registry):
    register_mmi_lpd_mitigate(registry)
    register_reset(registry)
    register_mmi_supply(registry)
    register_supply(registry)
