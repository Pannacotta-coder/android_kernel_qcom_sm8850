def register_modules(registry):
    registry.register(
        name = "drivers/mmi_info/mmi_info",
        out = "mmi_info.ko",
        config = "CONFIG_MMI_INFO",
        srcs = [
            # do not sort
            "drivers/mmi_info/mmi_boot_info.c",
            "drivers/mmi_info/mmi_info_main.c",
            "drivers/mmi_info/mmi_ram_info.c",
            "drivers/mmi_info/mmi_storage_info.c",
            "drivers/mmi_info/mmi_unit_info.c",
        ],
        deps = [
            # do not sort
            "drivers/mmi_annotate/mmi_annotate",
            "drivers/soc/qcom/smem",
            "drivers/mmi_info/mmi_info.h",
        ],
    )
