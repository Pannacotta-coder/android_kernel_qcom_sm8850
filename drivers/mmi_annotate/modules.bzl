def register_modules(registry):
    registry.register(
        name = "drivers/mmi_annotate/mmi_annotate",
        out = "mmi_annotate.ko",
        config = "CONFIG_MMI_ANNOTATE",
        srcs = [
            # do not sort
            "drivers/mmi_annotate/mmi_annotate.c",
        ],
        deps = [
            # do not sort
            "drivers/soc/qcom/minidump",
        ],
    )
