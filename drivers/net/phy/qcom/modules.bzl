def register_modules(registry):
    registry.register(
        name = "drivers/net/phy/qcom/qcom-phy-lib",
        out = "qcom-phy-lib.ko",
        config = "CONFIG_QCOM_NET_PHYLIB",
        srcs = [
            # do not sort
            "drivers/net/phy/qcom/qcom-phy-lib.c",
            "drivers/net/phy/qcom/qcom.h",
        ],
    )

    registry.register(
        name = "drivers/net/phy/qcom/at803x",
        out = "at803x.ko",
        config = "CONFIG_AT803X_PHY",
        srcs = [
            # do not sort
            "drivers/net/phy/qcom/at803x.c",
            "drivers/net/phy/qcom/qcom.h",
        ],
        deps = [
            # do not sort
            "drivers/net/phy/qcom/qcom-phy-lib",
        ],
    )

    registry.register(
        name = "drivers/net/phy/qcom/qca808x",
        out = "qca808x.ko",
        config = "CONFIG_QCA808X_PHY",
        srcs = [
            # do not sort
            "drivers/net/phy/qcom/qca808x.c",
            "drivers/net/phy/qcom/qcom.h",
        ],
        deps = [
            # do not sort
            "drivers/net/phy/qcom/qcom-phy-lib",
        ],
    )
