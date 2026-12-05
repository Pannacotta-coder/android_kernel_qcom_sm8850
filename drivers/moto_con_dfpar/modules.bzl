def register_modules(registry):
    registry.register(
        name = "drivers/moto_con_dfpar/con_dfpar",
        out = "con_dfpar.ko",
        config = "CONFIG_MOTO_CON_DFPAR",
        srcs = [
            # do not sort
            "drivers/moto_con_dfpar/con_dfpar.c",
        ],
    )
