def register_modules(registry):
    registry.register(
        name = "drivers/nfc/st21nfc/st21nfc",
        out = "st21nfc.ko",
        config = "CONFIG_ST21NFC",
        srcs = [
            # do not sort
            "drivers/nfc/st21nfc/st21nfc.c",
        ],
        deps = [
            # do not sort
            "drivers/mmi_info/mmi_info",
        ],
    )
