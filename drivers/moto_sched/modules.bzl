def register_modules(registry):
    registry.register(
        name = "drivers/moto_sched/moto_sched",
        out = "moto_sched.ko",
        config = "CONFIG_MOTO_SCHED",
        srcs = [
            # do not sort
            "drivers/moto_sched/msched_common.c",
            "drivers/moto_sched/msched_common.h",
            "drivers/moto_sched/msched_main.c",
            "drivers/moto_sched/msched_sysfs.c",
            "drivers/moto_sched/msched_sysfs.h",
            "drivers/moto_sched/msched_trace.h",
            "drivers/moto_sched/msched_uclamp.c",
            "drivers/moto_sched/msched_uclamp.h",
            "drivers/moto_sched/locking/locking_main.c",
            "drivers/moto_sched/locking/locking_main.h",
        ],
        conditional_srcs = {
            "CONFIG_MOTO_MUTEX_INHERIT": {
                True: ["drivers/moto_sched/locking/mutex.c"],
            },
            "CONFIG_MOTO_RWSEM_INHERIT": {
                True: ["drivers/moto_sched/locking/rwsem.c"],
            },
            "CONFIG_MOTO_FUTEX_INHERIT": {
                True: ["drivers/moto_sched/locking/futex.c"],
            },
            "CONFIG_MOTO_ENABLE_MDPF": {
                True: [
                    "drivers/moto_sched/mdpf/mdpf_sysfs.c",
                    "drivers/moto_sched/mdpf/mdpf_sysfs.h",
                ],
            },
        },
        deps = [
            # do not sort
            "kernel/sched/walt/sched-walt",
        ],
    )
