def register_modules(registry):
    registry.register(
        name = "drivers/moto_mmap_fault/moto_mmap_fault",
        out = "moto_mmap_fault.ko",
        config = "CONFIG_MOTO_MMAP_FAULT",
        srcs = [
            # do not sort
            "drivers/moto_mmap_fault/moto_mmap_fault.c",
        ],
    )
