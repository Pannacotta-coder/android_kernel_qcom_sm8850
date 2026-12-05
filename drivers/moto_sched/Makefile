# SPDX-License-Identifier: GPL-2.0

ccflags-y += -I$(srctree) -I$(src)

moto_sched-objs := msched_main.o msched_sysfs.o msched_common.o \
		   msched_uclamp.o locking/locking_main.o

moto_sched-$(CONFIG_MOTO_MUTEX_INHERIT) += locking/mutex.o
moto_sched-$(CONFIG_MOTO_RWSEM_INHERIT) += locking/rwsem.o
moto_sched-$(CONFIG_MOTO_FUTEX_INHERIT) += locking/futex.o
moto_sched-$(CONFIG_MOTO_ENABLE_MDPF) += mdpf/mdpf_sysfs.o

obj-$(CONFIG_MOTO_SCHED) += moto_sched.o
