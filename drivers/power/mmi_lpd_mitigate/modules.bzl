def register_modules(registry):
    registry.register(
        name = "drivers/power/mmi_lpd_mitigate/mmi_lpd_mitigate",
        out = "mmi_lpd_mitigate.ko",
        config = "CONFIG_MMI_LPD_MITIGATE",
        srcs = [
            # do not sort
            "drivers/power/mmi_lpd_mitigate/mmi_lpd_mitigate.c",
        ],
        deps = [
            # do not sort
            "drivers/mmi_relay/mmi_relay",
            "drivers/power/supply/mmi/qti_glink_charger",
        ],
    )
