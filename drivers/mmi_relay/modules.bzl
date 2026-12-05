def register_modules(registry):
    registry.register(
        name = "drivers/mmi_relay/mmi_relay",
        out = "mmi_relay.ko",
        config = "CONFIG_MMI_RELAY",
        srcs = [
            # do not sort
            "drivers/mmi_relay/mmi_relay.c",
        ],
    )
