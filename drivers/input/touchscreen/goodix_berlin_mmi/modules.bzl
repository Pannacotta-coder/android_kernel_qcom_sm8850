def register_modules(registry):
    registry.register(
        name = "drivers/input/touchscreen/goodix_berlin_mmi",
        out = "goodix_brl_mmi.ko",
        config = "CONFIG_TOUCHSCREEN_GOODIX_BRL",
        srcs = [
            # do not sort
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_brl_fwupdate.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_brl_hw.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_brl_i2c.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_brl_spi.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_cfg_bin.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_config.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_config.h",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_core.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_core.h",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_dda.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_gesture_fod.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_inspect.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_log_capture.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_mmi.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_mmi.h",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_tools.c",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_utils.c",
        ],
        copts = [
            "-DCONFIG_DRM_PANEL_EVENT_NOTIFICATIONS",
            "-DCONFIG_GTP_DDA_STYLUS",
            "-DCONFIG_GTP_GHOST_LOG_CAPTURE",
            "-DCONFIG_INPUT_TOUCHSCREEN_MMI",
            "-DPRODUCT_CTWO",
        ],
        deps = [
            # do not sort
            "drivers/input/touchscreen/touchscreen_mmi",
            "drivers/mmi_info/mmi_info",
            "drivers/mmi_relay/mmi_relay",
        ],
    )
