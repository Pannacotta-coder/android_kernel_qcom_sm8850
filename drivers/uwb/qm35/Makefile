# SPDX-License-Identifier: GPL-2.0

ccflags-y += -I$(src) -I$(src)/libqmrom -I$(src)/libqmrom/src \
	     -I$(src)/libfwupdater -I$(src)/libfwupdater/src
ccflags-y += -DCONFIG_DEFAULT_QM35_GEN=DEVICE_GEN_UNKNOWN

qm35-y := qm35-spi.o qm35_rb.o qmrom_spi.o
qm35-y += libqmrom/src/qmrom_common.o
qm35-y += libqmrom/src/qm357xx_rom_common.o
qm35-y += libqmrom/src/qm357xx_rom_b0.o
qm35-y += libqmrom/src/qm357xx_rom_c0.o
qm35-y += libqmrom/src/qm358xx_rom.o
qm35-y += libqmrom/src/qmrom_log.o
qm35-y += libfwupdater/src/fwupdater.o
qm35-y += hsspi.o hsspi_uci.o hsspi_log.o debug.o hsspi_test.o
qm35-y += qm35-trace.o

qm35-$(CONFIG_QM35_SPI_DEBUG_FW) += debug_qmrom.o
qm35-$(CONFIG_QM35_COREDUMP) += hsspi_coredump.o

obj-$(CONFIG_QM35) += qm35.o
