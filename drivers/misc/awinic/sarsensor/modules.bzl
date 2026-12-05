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
        ],
        deps = [
            # do not sort
            "drivers/sensors/sensors_class",
        ],
    )
