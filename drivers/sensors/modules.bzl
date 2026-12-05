def register_modules(registry):
    registry.register(
        name = "drivers/sensors/sensors_class",
        out = "sensors_class.ko",
        config = "CONFIG_SENSORS_CLASS",
        srcs = [
            # do not sort
            "drivers/sensors/sensors_class.c",
        ],
    )
