# SPDX-License-Identifier: GPL-2.0

ccflags-y += -I$(src)

obj-$(CONFIG_TOUCHSCREEN_GOODIX_BRL) += goodix_brl_mmi.o

goodix_brl_mmi-y := \
	goodix_brl_fwupdate.o \
	goodix_brl_hw.o \
	goodix_brl_i2c.o \
	goodix_brl_spi.o \
	goodix_cfg_bin.o \
	goodix_ts_config.o \
	goodix_ts_core.o \
	goodix_ts_dda.o \
	goodix_ts_gesture_fod.o \
	goodix_ts_inspect.o \
	goodix_ts_log_capture.o \
	goodix_ts_mmi.o \
	goodix_ts_tools.o \
	goodix_ts_utils.o
