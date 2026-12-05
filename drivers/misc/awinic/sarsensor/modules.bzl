def register_modules(registry):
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
