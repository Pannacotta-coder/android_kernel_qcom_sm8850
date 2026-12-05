# SPDX-License-Identifier: GPL-2.0

ccflags-y += -I$(src)

obj-$(CONFIG_INPUT_TOUCHSCREEN_MMI) += touchscreen_mmi.o

touchscreen_mmi-y := \
	touchscreen_mmi_class.o \
	touchscreen_mmi_gesture.o \
	touchscreen_mmi_notif.o \
	touchscreen_mmi_panel.o
