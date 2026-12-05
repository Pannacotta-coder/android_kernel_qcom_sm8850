def register_modules(registry):
    registry.register(
        name = "drivers/input/misc/goodix_fod_mmi",
        out = "goodix_fod_mmi.ko",
        config = "CONFIG_GOODIX_FOD_MMI",
        srcs = [
            # do not sort
            "drivers/input/misc/goodix_fod_mmi/gf_spi.c",
            "drivers/input/misc/goodix_fod_mmi/gf_spi.h",
            "drivers/input/misc/goodix_fod_mmi/gf_trace.h",
            "drivers/input/misc/goodix_fod_mmi/netlink.c",
            "drivers/input/misc/goodix_fod_mmi/platform.c",
        ],
        copts = [
            "-DMMI_RELAY_MODULE",
            "-DCONFIG_DRM_PANEL_EVENT_NOTIFICATIONS",
        ],
        deps = [
            # do not sort
            "drivers/mmi_relay/mmi_relay",
            "drivers/soc/qcom/panel_event_notifier",
        ],
    )
