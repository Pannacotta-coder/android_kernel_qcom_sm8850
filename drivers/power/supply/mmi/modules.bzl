def register_modules(registry):
    registry.register(
        name = "drivers/power/supply/mmi/bm_adsp_ulog",
        out = "bm_adsp_ulog.ko",
        config = "CONFIG_BM_ADSP_ULOG",
        srcs = [
            # do not sort
            "drivers/power/supply/mmi/bm_adsp_ulog/bm_adsp_ulog.c",
        ],
        hdrs = [
            # do not sort
            "include/linux/power/bm_adsp_ulog.h",
        ],
        deps = [
            # do not sort
            "drivers/soc/qcom/qti_pmic_glink",
            "kernel/trace/qcom_ipc_logging",
        ],
    )

    registry.register(
        name = "drivers/power/supply/mmi/mmi_charger",
        out = "mmi_charger.ko",
        config = "CONFIG_MMI_CHARGER",
        srcs = [
            # do not sort
            "drivers/power/supply/mmi/mmi_charger/mmi_charger.c",
        ],
        hdrs = [
            # do not sort
            "include/linux/mmi_charger.h",
        ],
        deps = [
            # do not sort
            "kernel/trace/qcom_ipc_logging",
        ],
    )

    registry.register(
        name = "drivers/power/supply/mmi/qti_glink_charger",
        out = "qti_glink_charger.ko",
        config = "CONFIG_QTI_GLINK_CHARGER",
        srcs = [
            # do not sort
            "drivers/power/supply/mmi/qti_glink_charger/qti_glink_charger_core.c",
            "drivers/power/supply/mmi/qti_glink_charger/trusted_shash_lib.c",
            "drivers/power/supply/mmi/qti_glink_charger/qti_glink_charger.h",
            "drivers/power/supply/mmi/qti_glink_charger/trusted_shash_lib.h",
        ],
        hdrs = [
            # do not sort
            "drivers/power/supply/mmi/qti_glink_charger/qti_glink_charger.h",
        ],
        deps = [
            # do not sort
            "drivers/power/supply/mmi/bm_adsp_ulog",
            "drivers/power/supply/mmi/mmi_charger",
            "drivers/soc/qcom/qti_pmic_glink",
            "kernel/trace/qcom_ipc_logging",
        ],
    )
