/*
 * Copyright (c) 2025 Motorola Inc.
 */

#define get_bucket_id(__val)								      \
		min_t(unsigned int,							      \
		      __val / DIV_ROUND_CLOSEST(SCHED_CAPACITY_SCALE, UCLAMP_BUCKETS),	      \
		      UCLAMP_BUCKETS - 1)

#define VENDOR_INHERITANCE_BINDER 0
#define VENDOR_INHERITANCE_RTMUTEX 1

struct binder_transaction;
void msched_binder_set(struct binder_transaction *t, struct task_struct *task, bool ux);
void msched_binder_restore(struct binder_transaction *t, struct task_struct *task);
extern void msched_uclamp_vh_dup_task_struct(void *unused, struct task_struct *task, struct task_struct *orig);
