# SPDX-License-Identifier: GPL-2.0

ccflags-y += -I$(src)

# Subdirectories
obj-y += awinic/sarsensor/
obj-y += isl97900_led/
obj-y += lkdtm/
obj-y += mmi_sys_temp/
obj-y += sx937x_multi/
obj-y += utag/

obj-$(CONFIG_QSEECOM_PROXY) += qseecom_proxy.o

obj-$(CONFIG_BOOTMARKER_PROXY) += bootmarker_proxy.o

obj-$(CONFIG_BHS_IRQ) += bhs-irq-controller.o

obj-$(CONFIG_QTI_FASTRPC) += frpc-adsprpc.o
frpc-adsprpc-objs += fastrpc.o

