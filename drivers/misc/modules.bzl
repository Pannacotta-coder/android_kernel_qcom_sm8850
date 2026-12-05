load(":drivers/misc/isl97900_led/modules.bzl", register_isl97900_led = "register_modules")
load(":drivers/misc/lkdtm/modules.bzl", register_lkdtm = "register_modules")

def register_modules(registry):
    register_lkdtm(registry)
    register_isl97900_led(registry)

    registry.register(
        name = "drivers/misc/qseecom_proxy",
        out = "qseecom_proxy.ko",
        config = "CONFIG_QSEECOM_PROXY",
        srcs = [
            # do not sort
            "drivers/misc/qseecom_proxy.c",
        ],
    )

    registry.register(
        name = "drivers/misc/bootmarker_proxy",
        out = "bootmarker_proxy.ko",
        config = "CONFIG_BOOTMARKER_PROXY",
        srcs = [
            # do not sort
            "drivers/misc/bootmarker_proxy.c",
        ],
    )

    registry.register(
        name = "drivers/misc/frpc-adsprpc",
        out = "frpc-adsprpc.ko",
        config = "CONFIG_QTI_FASTRPC",
        srcs = [
            # do not sort
            "drivers/misc/fastrpc.c",
        ],
        deps = [
            # do not sort
            "drivers/firmware/qcom/qcom-scm",
        ],
    )

    registry.register(
        name = "drivers/misc/tps6286",
        out = "tps6286.ko",
        config = "CONFIG_TPS6286_STEP_DOWN_CONV",
        srcs = [
            # do not sort
            "drivers/misc/tps6286.c",
        ],
    )

    registry.register(
        name = "drivers/misc/ina234b",
        out = "ina234b.ko",
        config = "CONFIG_INA234_CURRENT_MONITOR",
        srcs = [
            # do not sort
            "drivers/misc/ina234b.c",
        ],
    )

    registry.register(
        name = "drivers/misc/slg4dc",
        out = "slg4dc.ko",
        config = "CONFIG_SLG4DC_SIGNAL_IC",
        srcs = [
            # do not sort
            "drivers/misc/slg4dc.c",
        ],
    )

    registry.register(
        name = "drivers/misc/utag/utags",
        out = "utags.ko",
        config = "CONFIG_MMI_UTAGS",
        srcs = [
            # do not sort
            "drivers/misc/utag/utags.c",
        ],
    )

    registry.register(
        name = "drivers/misc/awinic/sarsensor/awinic_sar",
        out = "awinic_sar.ko",
        config = "CONFIG_AWINIC_SAR",
        srcs = [
            # do not sort
            "drivers/misc/awinic/sarsensor/aw_sar.c",
            "drivers/misc/awinic/sarsensor/comm/aw_sar_comm_interface.c",
            "drivers/misc/awinic/sarsensor/aw9610x/aw9610x.c",
            "drivers/misc/awinic/sarsensor/aw9620x/aw9620x.c",
            "drivers/misc/awinic/sarsensor/aw9620x/aw_update_fw.c",
            "drivers/misc/awinic/sarsensor/aw963xx/aw963xx.c",
            "drivers/misc/awinic/sarsensor/aw9610x.h",
            "drivers/misc/awinic/sarsensor/aw9620x.h",
            "drivers/misc/awinic/sarsensor/aw963xx.h",
            "drivers/misc/awinic/sarsensor/aw_sar.h",
            "drivers/misc/awinic/sarsensor/aw_sar_chip_interface.h",
            "drivers/misc/awinic/sarsensor/aw_sar_comm_interface.h",
            "drivers/misc/awinic/sarsensor/aw_sar_type.h",
            "drivers/misc/awinic/sarsensor/aw_update_fw.h",
            "drivers/misc/awinic/sarsensor/aw_update_fw_interface.h",
        ],
        includes = [
            ".",
        ],
        deps = [
            # do not sort
            "drivers/sensors/sensors_class",
        ],
    )

    registry.register(
        name = "drivers/misc/sx937x_multi/sx937x_multi",
        out = "sx937x_multi.ko",
        config = "CONFIG_SX937X_MULTI",
        srcs = [
            # do not sort
            "drivers/misc/sx937x_multi/sx937x_multi.c",
        ],
        deps = [
            # do not sort
            "drivers/sensors/sensors_class",
        ],
    )

    registry.register(
        name = "drivers/misc/mmi_sys_temp/mmi_sys_temp",
        out = "mmi_sys_temp.ko",
        config = "CONFIG_MMI_SYS_TEMP",
        srcs = [
            # do not sort
            "drivers/misc/mmi_sys_temp/mmi_sys_temp.c",
        ],
    )

    registry.register(
        name = "drivers/misc/bhs-irq-controller",
        out = "bhs-irq-controller.ko",
        config = "CONFIG_BHS_IRQ",
        srcs = [
            # do not sort
            "drivers/misc/bhs-irq-controller.c",
        ],
    )
