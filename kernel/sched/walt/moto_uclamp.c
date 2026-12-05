// SPDX-License-Identifier: GPL-2.0-only
/*
 * Copyright (C) 2025 Motorola Mobility LLC
 *
 * Re-apply a task's effective uclamp after the Moto uclamp vendor hook
 * changed its requested clamp. The helpers below mirror the static
 * uclamp_rq_*_id() bookkeeping in kernel/sched/core.c because those are
 * not visible to this module. Keep them in sync with the ACK.
 */

#include "walt.h"
#include <linux/sched/walt.h>

#if IS_ENABLED(CONFIG_SCHED_MOTO_UNFAIR)

static inline unsigned int
moto_uclamp_idle_value(struct rq *rq, enum uclamp_id clamp_id,
		       unsigned int clamp_value)
{
	if (clamp_id == UCLAMP_MAX) {
		rq->uclamp_flags |= UCLAMP_FLAG_IDLE;
		return clamp_value;
	}

	return uclamp_none(UCLAMP_MIN);
}

static inline void moto_uclamp_idle_reset(struct rq *rq, enum uclamp_id clamp_id,
					  unsigned int clamp_value)
{
	if (!(rq->uclamp_flags & UCLAMP_FLAG_IDLE))
		return;

	uclamp_rq_set(rq, clamp_id, clamp_value);
}

static inline unsigned int moto_uclamp_rq_max_value(struct rq *rq,
						    enum uclamp_id clamp_id,
						    unsigned int clamp_value)
{
	struct uclamp_bucket *bucket = rq->uclamp[clamp_id].bucket;
	int bucket_id = UCLAMP_BUCKETS - 1;

	for (; bucket_id >= 0; bucket_id--) {
		if (!bucket[bucket_id].tasks)
			continue;
		return bucket[bucket_id].value;
	}

	return moto_uclamp_idle_value(rq, clamp_id, clamp_value);
}

static void moto_uclamp_rq_dec_id(struct rq *rq, struct task_struct *p,
				  enum uclamp_id clamp_id)
{
	struct uclamp_rq *uc_rq = &rq->uclamp[clamp_id];
	struct uclamp_se *uc_se = &p->uclamp[clamp_id];
	struct uclamp_bucket *bucket;
	unsigned int bkt_clamp;
	unsigned int rq_clamp;

	lockdep_assert_rq_held(rq);

	if (unlikely(!uc_se->active))
		return;

	bucket = &uc_rq->bucket[uc_se->bucket_id];

	SCHED_WARN_ON(!bucket->tasks);
	if (likely(bucket->tasks))
		bucket->tasks--;

	uc_se->active = false;

	if (likely(bucket->tasks))
		return;

	rq_clamp = uclamp_rq_get(rq, clamp_id);
	SCHED_WARN_ON(bucket->value > rq_clamp);
	if (bucket->value >= rq_clamp) {
		bkt_clamp = moto_uclamp_rq_max_value(rq, clamp_id, uc_se->value);
		uclamp_rq_set(rq, clamp_id, bkt_clamp);
	}
}

static void moto_uclamp_rq_inc_id(struct rq *rq, struct task_struct *p,
				  enum uclamp_id clamp_id)
{
	struct uclamp_rq *uc_rq = &rq->uclamp[clamp_id];
	struct uclamp_se *uc_se = &p->uclamp[clamp_id];
	struct uclamp_bucket *bucket;

	lockdep_assert_rq_held(rq);

	bucket = &uc_rq->bucket[uc_se->bucket_id];
	bucket->tasks++;
	uc_se->active = true;

	moto_uclamp_idle_reset(rq, clamp_id, uc_se->value);

	if (bucket->tasks == 1 || uc_se->value > bucket->value)
		bucket->value = uc_se->value;

	if (uc_se->value > uclamp_rq_get(rq, clamp_id))
		uclamp_rq_set(rq, clamp_id, uc_se->value);
}

/*
 * Refresh the rq's uclamp aggregation for @p after its requested clamp
 * changed. Called with @p's rq lock held, from the Moto scheduler driver.
 */
void sched_moto_reinc_uclamp(struct rq *rq, struct task_struct *p)
{
	enum uclamp_id clamp_id;

	lockdep_assert_rq_held(rq);

	for_each_clamp_id(clamp_id) {
		struct uclamp_se old = p->uclamp[clamp_id];
		struct uclamp_se new;
		unsigned int value;

		if (!old.active)
			continue;

		/*
		 * uclamp_eff_value() returns the back-annotated value while
		 * the clamp is active; clear the flag so it recomputes the
		 * effective clamp through the vendor hook instead.
		 */
		p->uclamp[clamp_id].active = false;
		value = uclamp_eff_value(p, clamp_id);
		p->uclamp[clamp_id].active = true;

		uclamp_se_set(&new, value, old.user_defined);
		new.active = true;

		if (new.bucket_id == old.bucket_id && new.value == old.value)
			continue;

		moto_uclamp_rq_dec_id(rq, p, clamp_id);
		p->uclamp[clamp_id] = new;
		moto_uclamp_rq_inc_id(rq, p, clamp_id);
	}
}
EXPORT_SYMBOL_GPL(sched_moto_reinc_uclamp);

#endif /* CONFIG_SCHED_MOTO_UNFAIR */
