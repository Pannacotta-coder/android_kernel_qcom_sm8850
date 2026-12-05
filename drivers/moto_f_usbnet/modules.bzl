def register_modules(registry):
    registry.register(
        name = "drivers/moto_f_usbnet/moto_f_usbnet",
        out = "moto_f_usbnet.ko",
        config = "CONFIG_MOTO_F_USBNET",
        srcs = [
            # do not sort
            "drivers/moto_f_usbnet/f_usbnet.c",
        ],
    )
