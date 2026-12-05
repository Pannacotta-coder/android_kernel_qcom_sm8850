def register_modules(registry):
    registry.register(
        name = "drivers/ese/st54spi_gpio/st54spi_gpio",
        out = "st54spi_gpio.ko",
        config = "CONFIG_ST54SPI_GPIO",
        srcs = [
            # do not sort
            "drivers/ese/st54spi_gpio/st54spi_gpio.c",
        ],
    )
