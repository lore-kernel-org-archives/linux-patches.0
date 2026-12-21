Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874898;
	b=q/WxYrPfeQtxdF8XkVs0nHknatxBRJeePGqsqCUz8X25gvcGKxGQH+uMMArKkVEvTHsG
	 JUB/9QM+tAiiFLeEdE4KdOEfElSiBmkAhqA1/nyH9HFeYwEjC5oqIIHiVfcMSvHxiED5x
	 aEt5DfEiCgyeXlJHLrdnUOyI3Xv6Y1BmimlZIIZjaKRSXpJmoxGERv1c/wlUhQLHm5dPV
	 ACSs7MizTibBhwUElJw0Ay6bwMT1IZuuIfiJzhQxyn7kfgmlOAWwqiY2Tb2cLN20LVeU1
	 vfohNXXba7TZvBwNUbj2yxBrSoNJXRxJa3pohZsMlqgZn1/p6LDx798XzNwFoJNM2fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hvlUGKZJ3xopD73e66fACQcG4G/Rbp5ixi/6P9AgBO0=;
	b=3dbfG3ash53jFniFz0K8nriA3IjG5vh1W/a/7JiFMSz8w3GGEVn6f1IeAN4+IZHadwh3
	 HfLquB4C9vQ6mPZ/1x/Kuk0ZoukmN5ikyVLm5mFJSS+ZdSQihOUdt0N9ONIn4eQUTwPOg
	 270tCecnMLXskOD614ZMPhiOWIhpMnVaMaOsg4XMOMvsp6Bja6ep7A5l+DP6IjrnUaOGv
	 f8TRpHqt1LZX6RokZiVReXnIB5qKMPtPXxwOgJJhcWaORhIyHzze/p+piTYl+rM8yTSqh
	 L8bzG+encSTWkJKn1yAzMbnLGVy43xYLCBaN/y5pNdueYNSNSLIZQa2+mYmU9bJZN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTZxap9C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8E960C0479;
	Mon, 21 Dec 2026 17:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTZxap9C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25211F000DD;
	Mon, 21 Dec 2026 17:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874898;
	bh=hvlUGKZJ3xopD73e66fACQcG4G/Rbp5ixi/6P9AgBO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oTZxap9Cr2oIUbx2QT05LsqO2Z4UCW5x+4nK9L2eg7mtZlxV4KhymbYR6KiClzV/F
	 grGS/k/Dio3hGx2Jf8rFC1eDYWANb4MJeyA9MuBESJD9hfGXl9183WWEd8rma8BKss
	 vTjCKcCZw5s/PJvTqjQB+QAfFhfX+6M1Etx0nyLKxzqBefyrNNJyZD7QAshiLHmVbd
	 YEn0oNDp5928iUGAuGXBF09lkeU+/GQvqeXMFmiqVbIrtG8jldmp/nnH/m2ecxu5ob
	 5MSi65ybLCnXbJ+ZZUO2Ciwje+GZTtCge7DJU6QC/vLTMUJejUsKjxNq+s1npa0VGe
	 bbG+EvuJxhj8w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Philipp Stanner <phasta@kernel.org>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Sasha Levin <sashal@kernel.org>,
	andrey.grodzovsky@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/sched: Lock drm_sched_entity_is_idle()
Date: Mon, 21 Dec 2026 12:04:00 -0500
Message-ID: <20261221171316.1184659-925-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Philipp Stanner <phasta@kernel.org>

[ Upstream commit 0e118b936dc5904cf0d9859882a40c96057b083d ]

drm_sched_entity_is_idle() contains a badly documented memory barrier
and an invalid lockless access to entity->stopped. Moreover, it also
accesses entity->list which is at all other places protected by
entity->lock.

This function is in no way performance critical, so it is safer, more
readable and more maintainable to take the spinlock.

Add locking to drm_sched_entity_is_idle().

Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20260813094539.2407911-2-phasta@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The idle check in this tree still samples the entity without
`entity->lock`. That race sits on the GPU-scheduler teardown path, and
the fix is small enough to take.

This tree is v7.3.6 (`VERSION`/`PATCHLEVEL`/`SUBLEVEL` in the Makefile,
tag `v7.3.6`). The buggy `drm_sched_entity_is_idle()` is present and the
lock fix is not.

## Phase 1: Commit message

**Record:** [drm/sched] [Lock] [take `entity->lock` inside
`drm_sched_entity_is_idle()`]

Tags present:
- Reviewed-by: Tvrtko Ursulin \<tvrtko.ursulin@igalia.com\>
- Signed-off-by: Philipp Stanner \<phasta@kernel.org\>
- Link:
  https://patch.msgid.link/20260813094539.2407911-2-phasta@kernel.org

No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable. That
absence is expected for a candidate and is not treated as a negative
signal.

The body says the helper has a badly documented `rmb()`, an invalid
lockless read of `entity->stopped`, and a read of `entity->list` that
every other site takes `entity->lock` for. It argues the helper is not
performance-critical, so the spinlock is safer. No stack trace,
reproducer, or version range is given.

**Record:** Hidden bug fix: yes. The wording is “safer / more readable,”
but the mechanism is a data race on fields that are otherwise lock-
protected. The July draft of the same diff also said the lock would
enable later cleanup; the applied August patch drops that and stands by
itself.

## Phase 2: Diff

**Record:** One file, `drivers/gpu/drm/scheduler/sched_entity.c`. One
function, `drm_sched_entity_is_idle()`. About +7/−3. Single-function
change.

Before: `rmb()`, then return true if `list_empty(&entity->list)` or
`spsc_queue_count() == 0` or `entity->stopped`. After: the same
predicate under `spin_lock(&entity->lock)`, with the result stored so
the lock is dropped on every return.

**Record:** Category is a synchronization / data-race fix.
`entity->stopped` is a plain `bool` written under `entity->lock` in
`drm_sched_entity_kill()` and read here with no `READ_ONCE`.
`entity->list` is inserted and deleted only from
`drm_sched_rq_add_entity()` / `drm_sched_rq_remove_entity()`, both of
which `lockdep_assert_held(&entity->lock)` and also hold `rq->lock`.
`list_empty()` only compares `next` to the head, so it does not crash by
itself, but the lone `rmb()` is not paired with the writer’s
`spin_unlock()`. Because the three checks are OR-ed, a transient
`list_empty()` makes the helper return idle even when
`spsc_queue_push()` has already bumped the job count and has not yet
linked the entity. That window is inside `drm_sched_entity_push_job()`,
which in this tree holds `entity->lock` across the push and the run-
queue add.

The fix is obviously correct for that snapshot: the lock is the one the
writers already take, and it is released before return.
`spsc_queue_count()` stays an atomic read. No new API, no unrelated
edits. Regression risk is a deadlock if a caller already held
`entity->lock`, or if the wait-queue lock were held across this
spinlock. Neither is true here (Phase 5).

## Phase 3: Git history

**Record:** `git blame` attributes the helper and the `rmb()` to
Christian König, 2018-08-06 (`620e762f9a984f`) and the “cleanup entity
coding style” commit `7b10574eac0b44` (2018-08-27). The `stopped` / job-
count terms were added by Andrey Grodzovsky in `c61cdbdbffc169`
(2021-05-19), “drm/scheduler: Fix hang when sched_entity released,” so a
scheduler that had already stopped would not leave
`drm_sched_entity_flush()` waiting forever. Both commits are ancestors
of HEAD. There is no Fixes: tag on this patch. `git log
--grep='entity_is_idle' -- drivers/gpu/drm/scheduler/` shows only that
2021 hang fix; the lock change is not in this history.

Recent history of the same file in this tree includes the fair-policy
run-queue work and Philipp Stanner’s `d25e3a610bae0` (“drm/sched: Fix
race in drm_sched_entity_select_rq()”), which is the same class of bug
(entity fields read without `entity->lock`, called a data race and
potential UB) and was marked Cc: stable. In this tree,
`drm_sched_entity_push_job()` and `drm_sched_entity_pop_job()` already
take `entity->lock` around the queue and run-queue updates, so the new
lock in the idle helper pairs with those writers. The patch does not
depend on another commit in its series. The August mail is a standalone
`[PATCH]`, not `[PATCH n/m]`.

Philipp Stanner is a drm/sched maintainer in this tree (the `select_rq`
race, the `drm_sched_fini()` lifetime cleanup, making
`drm_sched_entity_kill()` public).

## Phase 4: Mailing list

**Record:** `b4 dig` matched
https://patch.msgid.link/20260813094539.2407911-2-phasta@kernel.org (13
Aug 2026). An earlier form was `[PATCH 4/5] drm/sched: Lock
drm_sched_entity_is_idle()` in
https://patch.msgid.link/20260701085920.3253248-6-phasta@kernel.org,
part of “Introduce the miracle of locking to entity” (1 Jul 2026). The
cover letter’s goal was to replace barriers, RCU, and `entity_idle` with
the entity spinlock. Tvrtko Ursulin replied to 4/5 on 1 Jul 2026: “I
think this is fine and indeed not performance critical,” and gave
Reviewed-by. The rest of that series (protect `last_scheduled`, lock the
spsc queue in `pop_job`, break a lock cycle, delete `entity_idle`) was
not what got applied. On 13 Aug the idle-helper change was resent alone.
Tvrtko noted he had already given R-b. Stanner replied on 18 Aug 2026:
“Applied to misc-next with your r-b.” No NAK, no stable nomination, no
bugzilla or syzbot link.

Recipients on the applied submission: Matthew Brost, Danilo Krummrich,
Christian König, Maarten Lankhorst, Maxime Ripard, Thomas Zimmermann,
David Airlie, Simona Vetter, dri-devel, linux-kernel.

The patch’s `base-commit` `c9a2c8ddcd65` is in the object store (13 Aug
2026) but `git merge-base --is-ancestor` says it is not an ancestor of
this HEAD. The idle helper at that commit is byte-for-byte the helper in
v7.3.6.

## Phase 5: Call paths

**Record:** Only `drm_sched_entity_is_idle()` is modified. It is static.
The only callers are the `wait_event_timeout` and `wait_event_killable`
conditions in `drm_sched_entity_flush()` (`sched_entity.c`).

Those waits are reached from:
- `drm_sched_entity_destroy()` → flush, then `drm_sched_entity_fini()` →
  `drm_sched_entity_kill()`
- amdgpu file `flush` (`amdgpu_ctx_mgr_entity_flush`,
  `amdgpu_vm_wait_idle`)
- msm `msm_submitqueue_close()`
- direct `drm_sched_entity_destroy()` in amdgpu, msm, panfrost, panthor,
  etnaviv, lima, v3d, imagination, and the amdxdna / ethosu / rocket
  accel drivers

`prepare_to_wait_event()` drops the wait-queue lock before the condition
runs, and the new spinlock is dropped before `schedule()`.
`drm_sched_run_job_work()` calls `wake_up(&sched->job_scheduled)` only
after `drm_sched_entity_pop_job()` has released `entity->lock`. Writers
take `entity->lock` and then `rq->lock`; the idle helper takes only
`entity->lock`. Every existing `entity->lock` user in the scheduler uses
`spin_lock`, not the irqsave variant, and flush is process context
(`wait_event` may sleep). The path is reachable from ordinary fd close
and context teardown.

`spsc_queue_count()` is also used locklessly from
`drm_sched_entity_is_ready()` and `drm_sched_entity_select_rq()`. This
patch does not change those.

## Phase 6: This tree

**Record:** v7.3.6 still has the `rmb()` and the unlocked predicate at
`sched_entity.c:205`. The bug dates from 2018, with the `stopped` term
from 2021. The file has moved on since the patch’s base (per-priority
run queues, fair policy, `entity->rq->sched` instead of `container_of`
on an embedded rq), so a patch generated against `c51101ec70c1` needs a
line offset. The function body the hunk replaces is identical, and
`entity->lock` is already a `spinlock_t` initialized in
`drm_sched_entity_init()`. No other commit in this tree fixes this
helper.

## Phase 7: Subsystem

**Record:** DRM GPU scheduler, `drivers/gpu/drm/scheduler/`. Criticality
is IMPORTANT: not core mm/vfs, but it is the job submission and teardown
path for amdgpu and the other drivers listed above. The subsystem is
actively changing in this tree (fair scheduling, fini lifetime fixes).

## Phase 8: Impact and risk

**Record:** Affected users are anyone whose driver uses the DRM
scheduler. The trigger is `drm_sched_entity_flush()` running while
another thread is in `drm_sched_entity_push_job()` or
`drm_sched_entity_kill()`. That happens on process exit and on entity
destroy, including an unprivileged close of a DRM fd. The window is
short (the push/kill critical section), but a single true return ends
`wait_event`. The failure mode is a false idle: flush stops waiting, and
`drm_sched_entity_fini()` then kills whatever is still queued (`-ESRCH`
fences) instead of letting the queue drain. Missing a concurrent
`stopped = true` plus list removal has the same shape as the 2021 hang,
if the scheduler will not wake `job_scheduled` again. Severity is HIGH
for a teardown race (canceled GPU work, possible hang in
`wait_event_killable`), not a demonstrated oops.

Benefit is a consistent snapshot of the idle predicate on a real
teardown path. Risk is low: the critical section is three reads and the
lock is not held across the sleep. Benefit outweighs risk.

## Phase 9: Synthesis

For backporting: real lockless read of `entity->stopped` and
`entity->list`; false idle can finish `drm_sched_entity_flush()` while a
job is still being queued; used by amdgpu fd close and by
`drm_sched_entity_destroy()` across several GPU drivers; the same
maintainer’s similar entity-lock race was accepted as a stable fix; the
patch is tiny, reviewed by Tvrtko Ursulin, and applied on its own; the
code it changes is in v7.3.6.

Against: no syzbot or user report; the author also described it as
readability and as enabling later cleanup; the race window is a few
instructions; `drm_sched_entity_kill()` still cleans up jobs if flush
returns early, so this is not a proven panic.

Unresolved: lore’s web UI is behind Anubis, so the thread was read via
`b4`’s cached mbox rather than a browser fetch. No stable-list
discussion of this subject turned up in that thread.

Stable-rules checklist:
1. Obviously correct and tested? PASS. The lock matches the writers;
   unit tests were mentioned for the July series; Tvrtko reviewed this
   hunk. No separate Tested-by on the August mail.
2. Fixes a real bug that affects users? PASS. Unlocked idle state on
   entity flush/destroy.
3. Important? PASS. Teardown race that can cancel in-flight scheduler
   jobs or leave flush waiting; severity HIGH, not a cosmetic cleanup.
4. Small and contained? PASS. One static function, about ten lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Same function body; line offset only
   because the rest of the file moved.

Not a device-id, quirk, DT, build, or documentation exception. It
qualifies as a normal bug fix.

`drm_sched_entity_is_idle()` is what `drm_sched_entity_flush()` polls
before an entity is destroyed. In v7.3.6 it still does that with an
`rmb()` and unlocked reads, while `push_job`, `pop_job`, and `kill`
update those fields under `entity->lock`. Taking that lock makes the
idle result match a real critical section, which is what the flush wait
is for. The change does not add an API, does not depend on the
unfinished July cleanup series, and does not nest with the wait-queue
lock.

Verification:
- [Phase 1] Parsed subject `drm/sched: Lock drm_sched_entity_is_idle()`
  and tags: Reviewed-by Tvrtko Ursulin, SOB Philipp Stanner, Link msgid
  `20260813094539.2407911-2`. No Fixes, Reported-by, syzbot, or Cc:
  stable.
- [Phase 2] Diff is only `drm_sched_entity_is_idle()`: drop `rmb()`,
  take `entity->lock`, keep the same OR predicate, unlock before return.
- [Phase 3] `git blame`: `rmb()` from `7b10574eac0b44` (2018), `stopped`
  from `c61cdbdbffc169` (2021). Both are ancestors. `git merge-base
  --is-ancestor` used for those; no `--all`.
- [Phase 3] `git log --oneline --grep='entity_is_idle' --
  drivers/gpu/drm/scheduler/` found only the 2021 hang fix. The lock
  commit is not in this history.
- [Phase 3] `d25e3a610bae0` in this tree is the same author’s entity-
  lock data-race fix and carries Cc: stable.
- [Phase 4] `b4 dig` found the 13 Aug 2026 standalone patch and the 1
  Jul 2026 `[PATCH 4/5]` revision. Tvrtko R-b on 1 Jul; “Applied to
  misc-next with your r-b” on 18 Aug. No NAK.
- [Phase 4] `b4 dig -w`: DRM maintainers and dri-devel were on the
  August mail. No stable nomination in the thread.
- [Phase 5] Grep: only callers are the two waits in
  `drm_sched_entity_flush()`. `prepare_to_wait_event()` unlocks the wait
  queue before the condition. `wake_up(&sched->job_scheduled)` in
  `sched_main.c` runs after `pop_job` drops `entity->lock`.
- [Phase 6] `git describe HEAD` / Makefile: v7.3.6. Idle helper at line
  205 still has the `rmb()`. Patch base `c9a2c8ddcd65` is not an
  ancestor; its copy of this function matches HEAD.
- [Phase 6] `git diff` of `sched_entity.c` from that base to HEAD shows
  run-queue refactor and new `entity->lock` around push/pop, not a
  change to `drm_sched_entity_is_idle()`.
- [Phase 8] Failure mode: false idle in flush during push/kill, then
  entity teardown. Not a traced oops. Unverified as a field crash: no
  Reported-by.
- UNVERIFIED: direct browser fetch of lore returned 403 (Anubis). Thread
  text came from `b4 dig -m`.

**YES**

 drivers/gpu/drm/scheduler/sched_entity.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 0206bbad2ce09..80a52f0232508 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -204,14 +204,18 @@ EXPORT_SYMBOL(drm_sched_entity_modify_sched);
 
 static bool drm_sched_entity_is_idle(struct drm_sched_entity *entity)
 {
-	rmb(); /* for list_empty to work without lock */
+	bool idle = false;
+
+	spin_lock(&entity->lock);
 
 	if (list_empty(&entity->list) ||
 	    spsc_queue_count(&entity->job_queue) == 0 ||
 	    entity->stopped)
-		return true;
+		idle = true;
 
-	return false;
+	spin_unlock(&entity->lock);
+
+	return idle;
 }
 
 /**
-- 
2.53.0

