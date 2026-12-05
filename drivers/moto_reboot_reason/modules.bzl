def register_modules(registry):
    registry.register(
        name = "drivers/moto_reboot_reason/moto_reboot_reason",
        out = "moto_reboot_reason.ko",
        config = "CONFIG_MOTO_REBOOT_REASON",
        srcs = [
            # do not sort
            "drivers/moto_reboot_reason/moto_reboot_reason.c",
        ],
    )
