load(":drivers/input/touchscreen/goodix_berlin_mmi/modules.bzl", register_goodix_berlin_mmi = "register_modules")
load(":drivers/input/touchscreen/touchscreen_mmi/modules.bzl", register_touchscreen_mmi = "register_modules")

def register_modules(registry):
    registry.register(
        name = "drivers/input/touchscreen/cap1296",
        out = "cap1296.ko",
        config = "CONFIG_TOUCHSCREEN_CAP1296",
        srcs = [
            # do not sort
            "drivers/input/touchscreen/cap1296.c",
            "drivers/input/touchscreen/cap1296.h",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_config.h",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_core.h",
            "drivers/input/touchscreen/goodix_berlin_mmi/goodix_ts_mmi.h",
        ],
    )

    register_touchscreen_mmi(registry)
    register_goodix_berlin_mmi(registry)
