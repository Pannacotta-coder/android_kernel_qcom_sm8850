# SPDX-License-Identifier: GPL-2.0

ccflags-y += -I$(src) -I$(src)/aw9610x -I$(src)/aw9620x -I$(src)/aw963xx \
	     -I$(src)/comm

awinic_sar-objs := aw_sar.o comm/aw_sar_comm_interface.o
awinic_sar-objs += aw9610x/aw9610x.o aw9620x/aw9620x.o
awinic_sar-objs += aw9620x/aw_update_fw.o aw963xx/aw963xx.o

obj-$(CONFIG_AWINIC_SAR) += awinic_sar.o
