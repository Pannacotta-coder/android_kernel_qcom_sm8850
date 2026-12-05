def register_modules(registry):
    registry.register(
        name = "drivers/watchdogtest/watchdogtest",
        out = "watchdogtest.ko",
        config = "CONFIG_MOTO_WATCHDOG_TEST",
        srcs = [
            # do not sort
            "drivers/watchdogtest/watchdogtest.c",
        ],
        deps = [
            # do not sort
            "drivers/soc/qcom/qcom_wdt_core",
        ],
    )
