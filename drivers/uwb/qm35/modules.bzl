def register_modules(registry):
    registry.register(
        name = "drivers/uwb/qm35/qm35",
        out = "qm35.ko",
        config = "CONFIG_QM35",
        srcs = [
            # do not sort
            "drivers/uwb/qm35/qm35-spi.c",
            "drivers/uwb/qm35/qm35_rb.c",
            "drivers/uwb/qm35/qmrom_spi.c",
            "drivers/uwb/qm35/libqmrom/src/qmrom_common.c",
            "drivers/uwb/qm35/libqmrom/src/qm357xx_rom_common.c",
            "drivers/uwb/qm35/libqmrom/src/qm357xx_rom_b0.c",
            "drivers/uwb/qm35/libqmrom/src/qm357xx_rom_c0.c",
            "drivers/uwb/qm35/libqmrom/src/qm358xx_rom.c",
            "drivers/uwb/qm35/libqmrom/src/qmrom_log.c",
            "drivers/uwb/qm35/libfwupdater/src/fwupdater.c",
            "drivers/uwb/qm35/hsspi.c",
            "drivers/uwb/qm35/hsspi_uci.c",
            "drivers/uwb/qm35/hsspi_log.c",
            "drivers/uwb/qm35/debug.c",
            "drivers/uwb/qm35/hsspi_test.c",
            "drivers/uwb/qm35/qm35-trace.c",
        ],
        deps = [
            # do not sort
            "drivers/mmi_info/mmi_info",
        ],
    )
