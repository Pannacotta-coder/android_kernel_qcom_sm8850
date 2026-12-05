def register_modules(registry):
    registry.register(
        name = "drivers/input/touchscreen/touchscreen_mmi",
        out = "touchscreen_mmi.ko",
        config = "CONFIG_INPUT_TOUCHSCREEN_MMI",
        srcs = [
            # do not sort
            "drivers/input/touchscreen/touchscreen_mmi/touchscreen_mmi_class.c",
            "drivers/input/touchscreen/touchscreen_mmi/touchscreen_mmi_gesture.c",
            "drivers/input/touchscreen/touchscreen_mmi/touchscreen_mmi_notif.c",
            "drivers/input/touchscreen/touchscreen_mmi/touchscreen_mmi_panel.c",
        ],
        copts = [
            "-DCONFIG_TOUCHSCREEN_DEVICE_VIRTUAL_PATH",
            "-DCONFIG_DRM_PANEL_EVENT_NOTIFICATIONS",
        ],
        deps = [
            # do not sort
            "drivers/mmi_relay/mmi_relay",
            "drivers/sensors/sensors_class",
            "drivers/soc/qcom/panel_event_notifier",
        ],
    )
