Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873616;
	b=xT1kajCL1AflBgZ07+w7i6ueC6fm+Yhdzg6roc2Rh/MqZc1npawgy8xdfVW1hA7ZcUGL
	 hk/DeeRe8yvKesLHJg78mUO+iIm+jWXng7YnVp5S2Qk7pXVC2mjfiD5NNedlq0ZUEAJcY
	 MhmAFA36/NJR5oAG1/fUpthbYHsrt6MSEXYqimVoC2Jm4sCbep2809MqGoE8bH8faLU39
	 bsJlYOEaCTP24cqzy0VUzjPnMZmant1KUsB/EZzI1tF7Cvf1wWqhLQkarGD1XiBPZcXaM
	 4rKuVZT5SAIXwYRx3qGynZH8xrlmCyDZDFz8Uon5QLxvDOMJr2jLCJ0lChDg2eNebcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=33S+qDxM6UeaTuZ5y78pye6I45HlCRMpHtpKcQc2G2A=;
	b=SgsVmoQkmqpXVqo6MvgS1FL8HSYcHig7Kr0xwneyY9XXOoVtuxV36ZTlaGNT7StQiufb
	 wQxWmrP48DrGrKZkLVI4lycMliQWnTmcR4K4+tc8SPF7MdnSYUl9n0EErELOvoOzxN2Bc
	 A+XIQ2sJ9/rKt80LnybZANqQDtHLS+z3M0P+90wklLuI/4eM+3ul4kpusS96gedX2jZlo
	 +uCSExbVp+pr6R7BjDc81ovzS1isnDxIKDgbUNTzMdX8pUCpZllqbi98IFaI34BsoQpUs
	 FXXLmkmRsDIXNyWl6zr8oVwaX5nr4I1OVjuqqkBDOnKmiZxLD9Qh3ds1GNfuS/qEuAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVXfvkVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9345960987FF;
	Mon, 21 Dec 2026 17:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVXfvkVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB3A1F00AC4;
	Mon, 21 Dec 2026 17:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873616;
	bh=33S+qDxM6UeaTuZ5y78pye6I45HlCRMpHtpKcQc2G2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EVXfvkVftjxAKr+kAc/xLTvpjsRxbgNHK28oux4k2L+PDMRQZYMbPsDj+iWNOuB9f
	 TXFTzX/FbIDrW8wHLHFZnYGqSalvDdqwZsw8aYqzNzdqXzNxkWRJaulTLk09oD7myD
	 K7CCtdmBxe5Tui4s+pXPqKWgDfiS4dj12M4GsGGyb73u3lsFhdRiGjcG+8BeP4eI4s
	 oGEvec8zLmCTNqWIij6eh9YzFjyumgjPJXWbcbOgV5UPKyDH5ePIYRq+TyXVTmhHx9
	 3ysUMakfBiqPubwbyH32yGSumEhoUWrhfn6YMiRIu4nzh1JMmNZzAi1VEQ9aEyL8bY
	 W7LCQ+aJ2/IMQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/xe: split VF pause into prepare and revert phases
Date: Mon, 21 Dec 2026 11:52:22 -0500
Message-ID: <20261221171316.1184659-227-sashal@kernel.org>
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

From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

[ Upstream commit 245d86b3d5cef572c3b87f1c8bd55a833b415889 ]

Extract xe_sched_submission_stop() + cancel_delayed_work_sync() into a
new guc_exec_queue_pause_prepare() helper, then call it in a first pass
over all queues before the existing revert loop in
xe_guc_submit_pause_vf().

In a multi-queue group a secondary's run_job() can register the primary
queue, which must not race an in-progress revert of a sibling queue.
Stopping every scheduler before reverting any queue prevents that race.

No functional change outside the VF migration path.

Assisted-by: Github-Copilot:Claude-opus-4.8
Signed-off-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20260803230528.3428029-7-niranjana.vishwanathapura@intel.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The race is real in this tree: during SR-IOV VF migration,
`xe_guc_submit_pause_vf()` reverts each queue as soon as that queue's
scheduler stops, while another queue in the same multi-queue group can
still be inside `run_job()` and register the primary. This checkout is
v7.3.6, the buggy path is present, and the patch applies cleanly.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1:** Record: [drm/xe] [split] VF pause into a prepare phase and
a revert phase. The subject reads like a refactor. The body describes a
race fix.

**Step 1.2:** Record:
- No `Fixes:` tag (expected for this review).
- No `Reported-by:`, no syzbot, no `Tested-by:`, no `Cc: stable`.
- `Reviewed-by: Matthew Brost <matthew.brost@intel.com>` (Xe GuC
  submission author).
- `Signed-off-by: Niranjana Vishwanathapura
  <niranjana.vishwanathapura@intel.com>`.
- `Assisted-by: Github-Copilot:Claude-opus-4.8`.
- `Link: https://patch.msgid.link/20260803230528.3428029-7-
  niranjana.vishwanathapura@intel.com`.
- Lore subject is `[PATCH v3 1/4]`. Message-id `-7` is patch 1 of that
  series; the cover letter is `-6`.

**Step 1.3:** Record: In a multi-queue group, a secondary `run_job()`
can register the primary queue while `xe_guc_submit_pause_vf()` is
already reverting a sibling. The fix stops every scheduler, then
reverts. Symptom is a torn pause snapshot on the VF migration path
(registration flags and ring tail updated while revert is rewriting
them). The author limits the behavior change to that path. No kernel
version range is named.

**Step 1.4:** Record: This is a race fix implemented by splitting one
function. It is not a pure rename. The new helper is called immediately
in the same commit.

## PHASE 2: DIFF ANALYSIS

**Step 2.1:** Record: `drivers/gpu/drm/xe/xe_guc_submit.c` only. Lore
diffstat is +23/−3. Functions: new static
`guc_exec_queue_pause_prepare()`, `guc_exec_queue_pause()` loses its
stop/cancel, `xe_guc_submit_pause_vf()` gains a first xarray pass.
Single-file surgical change.

**Step 2.2:** Record:
- Hunk 1: `xe_sched_submission_stop()` and
  `cancel_delayed_work_sync(&sched->base.work_tdr)` move from
  `guc_exec_queue_pause()` into `guc_exec_queue_pause_prepare()`.
  Revert, parallel WQ NOP, and ring-tail rewind stay in
  `guc_exec_queue_pause()`.
- Hunk 2: `xe_guc_submit_pause_vf()` walks the queue xarray twice under
  `submission_state.lock`. Pass 1 stops every scheduler. Pass 2 reverts.
  The `q->guc->id != index` skip for parallel queues is unchanged.
  `xe_guc_submit_pause()` is untouched.

**Step 2.3:** Record: Synchronization / ordering fix. Today each
iteration stops one scheduler and then reverts that queue.
`drm_sched_wqueue_stop()` only sets `pause_submit` and
`cancel_work_sync()`s that scheduler's `work_run_job`. Secondaries have
their own `drm_gpu_scheduler` even when they share the primary's ordered
`submit_wq` (`xe_guc_submit.c` around the multi-queue `submit_wq`
assignment). A secondary `run_job()` therefore still runs while an
earlier queue is inside `guc_exec_queue_revert_pending_state_change()`.
That `run_job()` calls `register_exec_queue(primary)` when the primary
is not registered, which `atomic_or`s `EXEC_QUEUE_STATE_REGISTERED` and
then submits. Revert concurrently `atomic_and`s the same bit and writes
`q->lrc[i]->ring.tail`. Last writer wins, so the replay snapshot taken
for VF resume is torn.

**Step 2.4:** Record: The fix is the same two calls, moved ahead of
every revert, still under the same mutex. `guc_exec_queue_pause()` has
one caller, the function updated in this patch, so no caller keeps
reverting without a prior stop. Lock order matches the existing per-
queue `cancel_work_sync()` while `submission_state.lock` is held.
Regression risk is low.

## PHASE 3: GIT HISTORY

**Step 3.1:** Record: `git blame` on the pause loop is `c25c1010df88f6`
(Matthew Brost, 2025-10-09), `drm/xe/vf: Replay GuC submission state on
pause / unpause`. `cancel_delayed_work_sync(&sched->base.work_tdr)` is
`ddb5cf9b90c52` (2026-01-09). The cross-queue register is
`bc5775c59258e` (Niranjana Vishwanathapura, 2025-12-11),
`drm/xe/multi_queue: Add GuC interface for multi queue support`. Both
are ancestors of HEAD. The race exists once those two meet: per-queue
stop-then-revert, plus a secondary `run_job()` that registers the
primary.

**Step 3.2:** Record: No `Fixes:` tag. Not applicable. The introducing
interaction is the pair above, and both commits are in this tree (`git
merge-base --is-ancestor` succeeded).

**Step 3.3:** Record: Recent history on `xe_guc_submit.c` is other
multi-queue suspend and wedged-timeout work (through 2026-08-20). None
of those commits splits VF pause. This patch is 1/4 of "Handle lost
message during VF migration". Patches 2–4 handle a lost `CGP_SYNC` (wait
condition, tracking, replay). They are not required to build or to make
this ordering correct. This patch does not depend on them.

**Step 3.4:** Record: Niranjana Vishwanathapura is the multi-queue GuC
author (`bc5775c59258e` and later multi-queue fixes already in this
tree). Matthew Brost, who wrote the VF pause/replay path, reviewed this
patch.

**Step 3.5:** Record: Symbols used (`xe_sched_submission_stop`,
`sched->base.work_tdr`, `guc_exec_queue_revert_pending_state_change`,
`vf_recovery`, the xarray lookup) all exist. `git apply --check`
succeeded, hunks at +6 lines. Standalone.

## PHASE 4: MAILING LIST

**Step 4.1:** Record: The commit is not in this checkout, so `b4 dig -c
<sha>` was not usable. The Message-ID on lore is the v3 submission:
https://lore.kernel.org/intel-
xe/20260803230528.3428029-7-niranjana.vishwanathapura@intel.com/. Cover:
https://lore.kernel.org/intel-
xe/20260803230528.3428029-6-niranjana.vishwanathapura@intel.com/
(`[PATCH v3 0/4] drm/xe/multi_queue: Handle lost message during VF
migration`, 2026-08-03). v2 of this same diff (identical index lines
`8aaed4fd13ea..314747336fb9`) received `Reviewed-by: Matthew Brost` on
2026-08-03 with no change requested: https://lore.kernel.org/intel-
xe/anDH917vEbbhdwQD@gsse-cloud1.jf.intel.com/. The v3 thread mbox
contains only the cover and four patches. No NAK, no objection, no
request to change this diff.

**Step 4.2:** Record: To `intel-xe@lists.freedesktop.org`, Cc
`matthew.brost@intel.com`. Brost reviewed it.

**Step 4.3:** Record: No bugzilla, syzbot, or `Reported-by`. The report
is the commit message plus the in-tree `FIXME: Support VF migration` on
the CGP wait in `xe_guc_exec_queue_group_cgp_sync()`.

**Step 4.4:** Record: Series mates, not prerequisites of this diff:
- 2/4 wakes the CGP wait on `vf_recovery()` so migration does not ban
  the group.
- 3/4 records a lost CGP update and recovers it in revert.
- 4/4 replays that update on unpause.

This patch only reorders stop vs revert.

**Step 4.5:** Record: `lore.kernel.org/stable` search for this subject
returned HTTP 404. No stable discussion was found. Nobody in the intel-
xe thread argued against stable.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1:** Record: `guc_exec_queue_pause_prepare()` (new),
`guc_exec_queue_pause()`, `xe_guc_submit_pause_vf()`.

**Step 5.2:** Record: `xe_guc_submit_pause_vf()` is called only from
`vf_post_migration_shutdown()` in `drivers/gpu/drm/xe/xe_gt_sriov_vf.c`,
after `xe_guc_ct_flush_and_stop()`. `guc_exec_queue_run_job()` is the
DRM scheduler `run_job` callback (`drm_sched_ops` in this file). It runs
from `drm_sched_run_job_work` on `submit_wq`.

**Step 5.3:** Record: Prepare calls `xe_sched_submission_stop()`
(`drm_sched_wqueue_stop()` plus `cancel_work_sync()` of
`work_process_msg`) and cancels TDR. Pause then calls
`guc_exec_queue_revert_pending_state_change()`, `lrc_parallel_clear()`
for parallel queues, and rewrites `ring.tail` from the first pending
job. `run_job()` calls `register_exec_queue()` and
`submit_exec_queue()`. Registration sets the registered bit, then
`xe_guc_exec_queue_group_cgp_sync()`. With the CT already stopped,
`__guc_ct_send_locked()` returns `-ECANCELED` immediately when
`ct->state == XE_GUC_CT_STATE_STOPPED` or `xe_gt_recovery_pending()` is
set, so this path does not block in the CT send itself.

**Step 5.4:** Record: Host VF post-migration recovery calls
`vf_post_migration_shutdown()` → `xe_guc_submit_pause_vf()`, while guest
submissions can still be inside `run_job()`. Reachable on a migrated Xe
VF that has a live multi-queue group. Not a generic syscall on a non-VF
host. Primary queues are allocated first and therefore tend to have the
lower GuC id, so the xarray visits them first and reverts them before
secondary schedulers are stopped. That is the common order, not a rare
inversion.

**Step 5.5:** Record: `xe_guc_submit_pause()` already stops every
scheduler and does not revert, so it does not have this race. The
engine-state comment at the top of the file already says these bits can
change concurrently and therefore uses atomics. Atomics keep the bit
update defined. They do not make the pause snapshot consistent with
`ring.tail`.

## PHASE 6: LOCAL TREE

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`, committed 2026-11-23).
`guc_exec_queue_pause_prepare()` is absent. `guc_exec_queue_pause()`
still stops and reverts in one function, and `xe_guc_submit_pause_vf()`
still has a single loop. The bug is in this tree. `v7.3-rc1` is
2026-08-30, after the 2026-08-03 posting, and the fix is not among the
xe commits on this branch (latest touch of this file is 2026-08-20).

**Step 6.2:** Record: Clean apply. `git apply --check` on the lore diff:
both hunks succeeded at offset 6. No rework.

**Step 6.3:** Record: `git log --grep` on this file found no earlier
split of VF pause and no `guc_exec_queue_pause_prepare`. No equivalent
fix is already present.

## PHASE 7: SUBSYSTEM

**Step 7.1:** Record: DRM Xe GuC submission, Intel GPU driver, SR-IOV VF
migration. Criticality IMPORTANT for users of that feature, not core
kernel.

**Step 7.2:** Record: The file is actively changing through mid-2026
(multi-queue suspend, wedged handling, CT fixes). The VF replay path
itself has been in the tree since October 2025. The race appeared when
multi-queue registration landed in December 2025 and has been present
for the whole 7.3 series.

## PHASE 8: IMPACT AND RISK

**Step 8.1:** Record: Driver-specific and config/runtime-specific. Intel
Xe SR-IOV VF live migration while a multi-queue group has a `run_job()`
in flight. Ordinary non-VF desktop use does not enter
`xe_guc_submit_pause_vf()` (`IS_SRIOV_VF` and `vf_recovery` are
asserted).

**Step 8.2:** Record: Trigger is VF post-migration shutdown with a
secondary scheduler still runnable. The window is structural for the
whole revert of every earlier queue, not a few instructions. An
unprivileged guest does not start migration. The host/PF does. The
guest's in-flight jobs are what race.

**Step 8.3:** Record: Torn registered/enabled/pending bits versus
`ring.tail` and `restore_replay`. Pause exists so VF resume can replay
registration and rewrite the ring over stale GGTT addresses. A torn
snapshot submits or skips replay against the new host's addresses.
Failure mode is a hung or wedged migrated VF, lost GPU work, or a bad
ring. Severity HIGH for that path. This is not, on the evidence in this
tree, a host oops or a privilege escalation.
`xe_guc_exec_queue_group_cgp_sync()` can also ban the group if
`sync_pending` stays set. That ban is what patch 2/4 addresses. It
remains with or without this patch.

**Step 8.4:** Record: Benefit is high for VF migration users and none
for everyone else. Risk is very low: about twenty lines, same lock, same
two calls, one static function, one caller, maintainer review, clean
apply. Benefit outweighs risk.

## PHASE 9: SYNTHESIS

**Step 9.1:** For: real cross-queue race on a path whose job is to
preserve submission state; realistic whenever a secondary job is running
during migration; torn ring tail and registration bits; small; reviewed
by the author of the replay code; applies to v7.3.6; both sides of the
race are already in this tree.

Against: narrow population (Xe SR-IOV VF plus multi-queue). No syzbot
report and no `Tested-by`. It is 1/4 of a series, and the
lost-`CGP_SYNC` ban is a separate bug that this patch does not fix. That
remaining bug is not a reason to keep the torn-snapshot race.

Unresolved: stable-lore search 404. No evidence in this checkout of a
later mainline SHA beyond the lore v3 text, which matches the diff under
review.

**Step 9.2:**
1. Obviously correct and tested? PASS. Reorder of existing calls.
   Reviewed by Matthew Brost. No separate `Tested-by`. The change is
   small enough to check by reading.
2. Fixes a real bug that affects users? PASS. Secondary `run_job()`
   registers and submits the primary while revert rewrites that queue.
3. Important issue? PASS. HIGH. Torn VF replay state, stale GGTT ring,
   hung migrated VF. Not a host panic.
4. Small and contained? PASS. One file, +23/−3.
5. No new features or APIs? PASS. No uAPI, no new behavior outside
   `xe_guc_submit_pause_vf()`.
6. Can apply to the local tree? PASS. `git apply --check` succeeded on
   v7.3.6.

**Step 9.3:** Record: Not a device ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bugfix.

**Step 9.4:** Backport it to this 7.3.6 tree. The VF pause loop stops
one scheduler and then reverts that queue, and a secondary `run_job()`
can still register the primary and move `ring.tail` during that revert.
Stopping every scheduler first removes that window. The other three
patches in the series fix a different lost-`CGP_SYNC` failure and are
not required for this one.

Verification:
- [Phase 1] Parsed the supplied message: Reviewed-by Matthew Brost, Link
  to msgid `20260803230528.3428029-7`, no Fixes/Reported-by/Cc stable.
- [Phase 1] Lore raw mail subject is `[PATCH v3 1/4]`; body matches the
  race description in the commit.
- [Phase 2] Diff is one file: extract stop plus
  `cancel_delayed_work_sync` into `guc_exec_queue_pause_prepare()`, call
  it in a first loop in `xe_guc_submit_pause_vf()`.
- [Phase 2] Local `guc_exec_queue_pause()` at line 2746 still stops then
  reverts. `xe_guc_submit_pause_vf()` at 2806 has a single loop.
- [Phase 2] `drm_sched_wqueue_stop()` only pauses that scheduler and
  cancels its own `work_run_job` / `work_free_job` (`sched_main.c`).
- [Phase 2] Secondaries copy the primary `submit_wq` but get their own
  scheduler (`xe_guc_submit.c` init path). `submit_wq` is an ordered
  workqueue (`drm_sched_alloc_wq`).
- [Phase 2] `guc_exec_queue_run_job()` registers the primary when it is
  unregistered (lines 1223–1230). Registered bit is `atomic_or` /
  `atomic_and`. Revert clears it and writes `ring.tail`.
- [Phase 2] Grep: `guc_exec_queue_pause` has one call site, inside
  `xe_guc_submit_pause_vf()`.
- [Phase 3] `git blame` pause loop: `c25c1010df88f6` (2025-10-09).
  Multi-queue register in `run_job`: `bc5775c59258e` (2025-12-11). Both
  `git merge-base --is-ancestor` of HEAD.
- [Phase 3] No `Fixes:` tag to follow.
- [Phase 3] `git log -30 -- drivers/gpu/drm/xe/xe_guc_submit.c`: no
  prior pause split. Author's multi-queue commits are already in the
  tree.
- [Phase 4] Fetched lore raw for msgid `-6` (cover), `-7` (this patch),
  `-8` `-9` `-10` (rest of series). Thread mbox has those five messages
  only.
- [Phase 4] v2 review from Matthew Brost is Reviewed-by only. v2 and v3
  diffs share the same index lines.
- [Phase 4] `lore.kernel.org/stable` query returned HTTP 404. No stable
  nomination found on intel-xe.
- [Phase 5] Only caller of `xe_guc_submit_pause_vf` is
  `vf_post_migration_shutdown()` after `xe_guc_ct_flush_and_stop()`.
- [Phase 5] `__guc_ct_send_locked()` returns `-ECANCELED` when the CT is
  stopped or VF recovery is pending, so the racy `run_job()` is not
  stuck in the send.
- [Phase 5] `xe_guc_exec_queue_group_cgp_sync()` still has `FIXME:
  Support VF migration` and can ban the group. That is the bug patches
  2–4 fix. It is separate from this ordering fix.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`.
  `guc_exec_queue_pause_prepare` is absent.
- [Phase 6] `git apply --check` on the lore diff: hunks succeeded at
  offset 6, exit 0.
- [Phase 6] `v7.3-rc1` dated 2026-08-30. Patch posted 2026-08-03. Fix is
  not in this branch.
- [Phase 8] Failure mode verified from the code: concurrent registered-
  bit and `ring.tail` updates during the pause snapshot. Host oops and
  unprivileged exploit were not shown.
- UNVERIFIED: stable mailing-list archive (HTTP 404). No later mainline
  SHA was looked up outside this checkout.

**YES**

 drivers/gpu/drm/xe/xe_guc_submit.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 6bbb7f8abbef7..06f0a71358b9a 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2783,17 +2783,24 @@ static void lrc_parallel_clear(struct xe_lrc *lrc)
  * during VF resume flows. The function scans the queue state, make adjustments
  * as needed, and queues jobs / messages which replayed upon unpause.
  */
-static void guc_exec_queue_pause(struct xe_guc *guc, struct xe_exec_queue *q)
+static void guc_exec_queue_pause_prepare(struct xe_guc *guc, struct xe_exec_queue *q)
 {
 	struct xe_gpu_scheduler *sched = &q->guc->sched;
-	struct xe_sched_job *job;
-	int i;
 
 	lockdep_assert_held(&guc->submission_state.lock);
 
 	/* Stop scheduling + flush any DRM scheduler operations */
 	xe_sched_submission_stop(sched);
 	cancel_delayed_work_sync(&sched->base.work_tdr);
+}
+
+static void guc_exec_queue_pause(struct xe_guc *guc, struct xe_exec_queue *q)
+{
+	struct xe_gpu_scheduler *sched = &q->guc->sched;
+	struct xe_sched_job *job;
+	int i;
+
+	lockdep_assert_held(&guc->submission_state.lock);
 
 	guc_exec_queue_revert_pending_state_change(guc, q);
 
@@ -2852,6 +2859,19 @@ void xe_guc_submit_pause_vf(struct xe_guc *guc)
 	xe_gt_assert(guc_to_gt(guc), vf_recovery(guc));
 
 	mutex_lock(&guc->submission_state.lock);
+	/*
+	 * Stop all schedulers before reverting any queue: in a multi-queue
+	 * group a secondary's run_job() can register the primary, which must
+	 * not race an in-progress revert.
+	 */
+	xa_for_each(&guc->submission_state.exec_queue_lookup, index, q) {
+		/* Prevent redundant attempts to stop parallel queues */
+		if (q->guc->id != index)
+			continue;
+
+		guc_exec_queue_pause_prepare(guc, q);
+	}
+
 	xa_for_each(&guc->submission_state.exec_queue_lookup, index, q) {
 		/* Prevent redundant attempts to stop parallel queues */
 		if (q->guc->id != index)
-- 
2.53.0

