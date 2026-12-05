load(":drivers/input/misc/goodix_fod_mmi/modules.bzl", register_goodix_fod_mmi = "register_modules")

def register_modules(registry):
    registry.register(
        name = "drivers/input/misc/vl53L1_14_1_2/stmvl53l3",
        out = "stmvl53l3.ko",
        config = "CONFIG_STMVL53L3",
        srcs = [
            # do not sort
            "drivers/input/misc/vl53L1_14_1_2/stmvl53l1_module.c",
            "drivers/input/misc/vl53L1_14_1_2/stmvl53l1_module-i2c.c",
            "drivers/input/misc/vl53L1_14_1_2/vl53l1_platform_ipp.c",
            "drivers/input/misc/vl53L1_14_1_2/protected/src/vl53l1_hist_funcs.c",
            "drivers/input/misc/vl53L1_14_1_2/protected/src/vl53l1_xtalk.c",
            "drivers/input/misc/vl53L1_14_1_2/protected/src/vl53l1_hist_algos_gen3.c",
            "drivers/input/misc/vl53L1_14_1_2/protected/src/vl53l1_hist_core.c",
            "drivers/input/misc/vl53L1_14_1_2/protected/src/vl53l1_sigma_estimate.c",
            "drivers/input/misc/vl53L1_14_1_2/protected/src/vl53l1_dmax.c",
            "drivers/input/misc/vl53L1_14_1_2/protected/src/vl53l1_hist_algos_gen4.c",
            "drivers/input/misc/vl53L1_14_1_2/stmvl53l1_i2c.c",
            "drivers/input/misc/vl53L1_14_1_2/stmvl53l1_log.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_api.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_api_core.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_api_strings.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_error_strings.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_core.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_register_funcs.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_api_preset_modes.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_api_calibration.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_silicon_core.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_zone_presets.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_nvm.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_api_debug.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_core_support.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_wait.c",
            "drivers/input/misc/vl53L1_14_1_2/src/vl53l1_nvm_debug.c",
        ],
    )

    registry.register(
        name = "drivers/input/misc/pm8941-pwrkey",
        out = "pm8941-pwrkey.ko",
        config = "CONFIG_INPUT_PM8941_PWRKEY",
        srcs = [
            # do not sort
            "drivers/input/misc/pm8941-pwrkey.c",
        ],
    )

    registry.register(
        name = "drivers/input/misc/qcom-hv-haptics",
        out = "qcom-hv-haptics.ko",
        config = "CONFIG_INPUT_QCOM_HV_HAPTICS",
        srcs = [
            # do not sort
            "drivers/input/misc/qcom-hv-haptics.c",
            "drivers/input/misc/qcom-hv-haptics-debugfs.h",
        ],
        deps = [
            # do not sort
            "drivers/power/supply/qti_battery_charger",
            "drivers/soc/qcom/panel_event_notifier",
            "drivers/soc/qcom/qti_pmic_glink",
            "drivers/soc/qcom/pdr_interface",
            "drivers/soc/qcom/qmi_helpers",
            "drivers/remoteproc/rproc_qcom_common",
            "drivers/rpmsg/qcom_smd",
            "drivers/rpmsg/qcom_glink_smem",
            "drivers/rpmsg/qcom_glink",
            "kernel/trace/qcom_ipc_logging",
            "drivers/soc/qcom/minidump",
            "drivers/soc/qcom/smem",
            "drivers/soc/qcom/debug_symbol",
            "drivers/dma-buf/heaps/qcom_dma_heaps",
            "drivers/iommu/msm_dma_iommu_mapping",
            "drivers/soc/qcom/mem_buf/mem_buf_dev",
            "drivers/soc/qcom/secure_buffer",
            "drivers/firmware/qcom/qcom-scm",
            "drivers/virt/gunyah/gh_rm_drv",
            "drivers/virt/gunyah/gh_msgq",
            "drivers/virt/gunyah/gh_dbl",
            "arch/arm64/gunyah/gh_arm_drv",
        ],
    )

    register_goodix_fod_mmi(registry)
