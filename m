Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873803;
	b=HLGKMZYFzwZ1Je3APbGTFq/jtqYC/RSvI66DiQ5hsEMp14qZs1xfly44wHinCQ4Bil2k
	 zpMLQuYLfctsdPKmTeY9vuV6DQUD45QO6llnD9KF+YCZbaWmGu9sAzoEWgiphDM2I2JXK
	 uPnNc3+z7VFmhwIaC4sqPAzZ3Ges27gtrrWML81hXcgFeHRnh/ayAyQZju0cpt4TryAZW
	 CtPwG3RKo3qZTKtroJ97EPUbyZm4rOxJMNoYBDYblaQRqRvq/iMg7jsbk4tz6tYbTrhnj
	 Z2hJ8er8junmla6h1rEq0W8Du/ApTA4b25guyZ0K8PMYyTrpjwoM58ZfDwjAKprIF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873803;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8RN+5sNvV01PxD4ksr2t/yfY3YzrZxOeQqdNPTCE0Tc=;
	b=N59WeMO+NradwwIjw+p7e2znhbZKaPAJgqiqEIhCGdA6guQtNosr54c1pNrtUOgnVad0
	 +JiViFf85uEpDldb9LkGfgG/A23CRSFtTg7s+UqosMAwjkFHpqTyZhqNeEM0RAOzgRt5y
	 gD3nFtHkiR/taYe+rC7zcrLF67659dinpLRoLibGaHkhkDmQ0yItWIvIc33LsmHaoSz5p
	 brawJJcBzNOHJ0RJD8f8MI9+h2YqjhZ31jRHnLkhWt22ESBha2LweUI3XOQ+ksRqipVeX
	 +mZV4vbKiM3c90Zt95g/Z2TSI/S8ql0fdNLeKYj/rXkTe/QFTuAxy55sViBYr6dyOFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9JadpkM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950586072067;
	Mon, 21 Dec 2026 17:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9JadpkM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A5B51F000DC;
	Mon, 21 Dec 2026 17:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873803;
	bh=8RN+5sNvV01PxD4ksr2t/yfY3YzrZxOeQqdNPTCE0Tc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j9JadpkMIvYgKAseqoojQC3rD7qLcnPgJ5BFR3mrfdDFpROZRWBBab4Tn5jslt5f4
	 +ege+qRqL+E0R+G59O0uM+r3S+54dt18lZuG00+BmPrWCHAH8q4ki/9kLTHqwAZAk1
	 iwWZiO+ViAEgGF1OKNi9C/E4EKR1XlOMcysYul+POVFuEUs8Z8FLZCtGbxVzf3me3G
	 CZv6pDmnBEONHVbKPDGTazsCYyMXALF+VP8CJ1Y5aEGCmxt5CsAhJNuYxCl/N0hi1P
	 4ORAGyiGUkajBtpi3EIzvWa8GKeSkt/8zd3TKNkdWpPWD3QSg89Nmohqsio9vkNtR2
	 ioH0x8qfq0IwA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	andersson@kernel.org,
	mathieu.poirier@linaro.org,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] remoteproc: implement synchronize_cbs() for virtio devices
Date: Mon, 21 Dec 2026 11:54:05 -0500
Message-ID: <20261221171316.1184659-330-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit ffe14d610cb0169f607e95f994c49d089c507952 ]

Platform drivers invoke rproc_vq_interrupt() from hard-IRQ handlers,
threaded handlers, and work items. Because rpmsg callbacks may sleep,
the virtio core's synchronize_rcu() fallback does not synchronize with
callbacks across all these contexts. A device reset can therefore
complete while a callback is still running.

Add an SRCU domain per rproc. Protect both the queue lookup and
vring_interrupt() with it, and synchronize the domain in the new hook.

__rproc_virtio_del_vqs() can race with rproc_vq_interrupt() too. Clear
all queue pointers and synchronize the SRCU domain before freeing the
queues, so callers that already found a queue can finish using it.
Read rvring->vq once to avoid a second load after deletion starts.

The SRCU domain has the same lifetime as struct rproc. Its cleanup can
sleep, so document that rproc_free() and rproc_put() must not drop the
last reference from atomic context.

Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260908053817.26065-4-kmehltretter@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is v7.3.6. This commit fixes a real virtqueue use-
after-free on remoteproc stop and recovery, and it applies cleanly here.

## Phase 1: Commit message forensics

**Record:** [remoteproc] [implement] synchronize_cbs() for virtio
devices so a reset cannot finish while a virtqueue callback is still
running.

**1.2 Tags.** No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-
by:, Cc: stable, or Link:. Present: Assisted-by: LLM; Signed-off-by:
Karl Mehltretter; Signed-off-by: Michael S. Tsirkin; Message-ID:
`<20260908053817.26065-4-kmehltretter@gmail.com>`. That id is patch 3/6
of a series (cover letter is -1). Sasha Levin’s trailer is absent. No
syzbot report.

**1.3 Body.** Platform drivers call `rproc_vq_interrupt()` from hard
IRQ, threaded IRQ, and work items. rpmsg callbacks may sleep, so
virtio’s `synchronize_rcu()` fallback does not wait for them. Reset can
return, and queue teardown can free the virtqueue, while
`vring_interrupt()` is still using it. The fix adds a per-`rproc` SRCU
domain, holds it across the queue lookup and `vring_interrupt()`, and
waits on it from the new `synchronize_cbs` hook and from
`__rproc_virtio_del_vqs()` before `vring_del_virtqueue()`.
`cleanup_srcu_struct()` can sleep, so the last `rproc_free()` /
`rproc_put()` must not run in atomic context. No stack trace and no
version range in the message.

**1.4 Hidden fix?** No. The subject is an implementation, but the body
describes a concrete lifetime race, not a feature.

## Phase 2: Diff analysis

**Record:** `remoteproc_core.c` (+12), `remoteproc_virtio.c` (+37/−7),
`include/linux/remoteproc.h` (+3). Functions: `rproc_type_release`,
`rproc_alloc`, `rproc_free`, `rproc_put`, `rproc_vq_interrupt`,
`rp_find_vq`, `__rproc_virtio_del_vqs`, new
`rproc_virtio_synchronize_cbs`, and `rproc_virtio_config_ops`. Single-
subsystem, about 45 lines. Not a refactor.

**Before → after**

- `rproc_vq_interrupt()` looked up `rvring->vq` and called
  `vring_interrupt()` with no wait point. It now takes `srcu_read_lock`,
  loads the pointer once with `READ_ONCE`, runs the callback, then
  unlocks.
- `__rproc_virtio_del_vqs()` cleared `rvring->vq` and freed the queue in
  the same loop. It now publishes NULL with `WRITE_ONCE` for every
  queue, `synchronize_srcu()`, then frees.
- `rp_find_vq()` publishes the new queue with `WRITE_ONCE`.
- `virtio_config_ops.synchronize_cbs` was NULL, so
  `virtio_synchronize_cbs()` used `synchronize_rcu()`. It now waits on
  the same SRCU domain.
- `rproc_alloc()` / `rproc_type_release()` init and clean up that
  domain. `init_srcu_struct()` failure frees the allocation before
  `device_initialize()`.

**Bug class:** use-after-free / missing callback synchronization.
`rpmsg_recv_done()` takes `vrp->endpoints_lock` and `ept->cb_lock` and
allocates with `GFP_KERNEL`, so the callback sleeps.
`virtio_synchronize_cbs()` documents the RCU fallback as only covering
interrupt, preemption-disabled, and softirq regions. A work item or
threaded handler is not one of those.

**Quality.** The publish/wait pattern is the usual one: NULL the
pointer, wait until readers that already loaded it have finished, then
free. `srcu_read_lock()` and `srcu_read_unlock()` are paired in the same
function, and SRCU readers may sleep. `synchronize_srcu()` runs from
reset and `del_vqs`, which are process context (`rpmsg_remove()` →
`virtio_reset_device()`).

Two limits, both visible in the patch and the cover letter: remoteproc
reset only stores status 0, so a new notification can still arrive after
`synchronize_cbs()` returns; and `cleanup_srcu_struct()` sleeps
(`flush_work` / `timer_delete_sync` in `kernel/rcu/srcutree.c`), which
is a new constraint on the last `put_device()`. `idr_find()`’s header
says the caller should hold `rcu_read_lock()`; this patch does not add
that. The existing call site has never held it either, and
`idr_remove()` happens later in `rproc_virtio_remove()`, not in
`del_vqs`.

## Phase 3: Git history

**Record:** The racy body of `rproc_vq_interrupt()` and
`__rproc_virtio_del_vqs()` comes from Ohad Ben-Cohen, 2011–2012
(`7a186941626d19`, `ac8954a413930d`). The hook it fills in has been in
this tree since `48b69959a8559` (“virtio: introduce config op to
synchronize vring callbacks”, 2022-05-31), which is an ancestor of HEAD.
There is no Fixes: tag. Recent history of these files is unrelated
(trace-buffer naming, shutdown-vs-crash races, async attach). This
commit is not part of a remoteproc prerequisite series; the other five
patches are other virtio transports.

`git log --oneline --author='Karl Mehltretter' -- drivers/remoteproc`
was not needed beyond the one commit: the author is not the subsystem
maintainer. Michael S. Tsirkin applied it.

The object `ffe14d610cb0` exists in the database and is not an ancestor
of HEAD. `git merge-base --is-ancestor` exits 1. `vq_srcu` is absent
from the tree.

## Phase 4: Mailing list

lore.kernel.org returned an Anubis challenge, so `b4 dig` could not
match a hash that is not on HEAD. The thread is on openwall and in the
git object.

**Record:** [PATCH v3 0/6] and [PATCH v3 3/6], Message-ID
`20260908053817.26065-4-kmehltretter@gmail.com`. v1 was 2026-08-18, v2
2026-09-05, v3 2026-09-08. v3 split transports into separate patches
and, after review, added the single `READ_ONCE` of the queue pointer and
the `synchronize_srcu()` inside `__rproc_virtio_del_vqs()`.

Recipients included Michael Tsirkin, Jason Wang, Bjorn Andersson, and
Mathieu Poirier, plus `linux-remoteproc` and `virtualization`. Tsirkin
replied on 2026-09-08: “Thanks I applied since this looks like a net
improvement,” and asked the author to keep working on remaining
reset/shutdown issues. No NAK on this patch.

The cover letter says this hook was only build-tested (`W=1`, clang and
gcc); no remoteproc hardware was available. It also says remoteproc
reset does not stop the remote side, so a callback can still start after
reset returns. That limitation is real and is not fixed here. The
`del_vqs` wait still covers the free of the queue.

A later patch for the same race was dropped because Mathieu Poirier’s
tree already had `ffe14d610cb0` in v7.4-rc1 (Yuho Choi, 2026-11-02,
linux-remoteproc). No stable-list discussion found; lore stable search
was blocked.

## Phase 5: Call paths

**Record:** Modified functions are `rproc_vq_interrupt`,
`__rproc_virtio_del_vqs`, `rp_find_vq`, `rproc_virtio_synchronize_cbs`,
`rproc_alloc`, `rproc_type_release`.

`rproc_vq_interrupt()` is exported and called from platform drivers,
including:

- work items: stm32 (`stm32_rproc_mb_vq_work`), i.MX
  (`imx_rproc_vq_work`), i.MX DSP (`imx_dsp_rproc_vq_work`), Keystone
  (`handle_event`), Xilinx R5 (`handle_event_notified`)
- threaded IRQ: DA8xx `handle_event`
- hard IRQ: Ingenic `vpu_interrupt`
- mailbox RX: ST, TI K3, OMAP

`vring_interrupt()` calls `vq->callback` directly. For virtio rpmsg that
is `rpmsg_recv_done()`, which sleeps. `virtio_reset_device()` in
`drivers/virtio/virtio.c` calls `virtio_synchronize_cbs()` and then the
driver calls `del_vqs()`. `rpmsg_remove()` does exactly that: reset,
drop child devices, `del_vqs()`.

`rproc_stop()` runs `rproc_stop_subdevices()` (which unregisters the
virtio device and frees the queues) before `rproc->ops->stop()`.
Keystone’s `flush_work()` is inside `keystone_rproc_stop()`, so it runs
after the queue has already been freed. The race is reachable on a
normal stop or crash recovery, not only on an error path.

`__rproc_shutdown()` and `rproc_trigger_recovery()` hold `rproc->lock`
across that stop. stm32 and i.MX DSP take that mutex before calling
`rproc_vq_interrupt()`, so they enter SRCU while already holding the
same lock the synchronizer takes first. That order does not deadlock
with `synchronize_srcu()`. rpmsg itself does not take `rproc->lock`.
`rproc_report_crash()` is explicitly atomic-safe and only queues work
under `crash_handler_lock`.

## Phase 6: This tree

**Record:** `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). The buggy code is present:
`rproc_vq_interrupt()` still returns `vring_interrupt(0, rvring->vq)`
with no SRCU, and `__rproc_virtio_del_vqs()` still nulls and frees in
one loop. `virtio_config_ops.synchronize_cbs` exists and the remoteproc
ops table leaves it NULL. `git apply --check` of `ffe14d610cb0`
succeeds; the core hunks land at a 3-line offset, and the virtio and
header hunks match. Blob `drivers/remoteproc/remoteproc_virtio.c` is
`d5e9ff045a28`, the same preimage as the patch. No earlier fix for this
race is in the file history.

## Phase 7: Subsystem

**Record:** `drivers/remoteproc/` plus virtio rpmsg. Criticality is
IMPORTANT: coprocessors, DSPs, and MCUs on SoCs, not every desktop, but
a normal path on those systems. The subsystem is active (shutdown,
crash, and attach fixes are recent) and this particular race has been in
the virtio callback path since 2012, and has been wrong relative to
`synchronize_cbs` since 2022.

## Phase 8: Impact and risk

**Record:** Users of remoteproc virtio/rpmsg. Trigger is stop, unbind,
shutdown, or crash recovery while a threaded or workqueue callback is
inside `vring_interrupt()`. That is a normal operation, not a crafted
race. Unprivileged users can reach it where remoteproc sysfs or the
character device is exposed (`rproc_cdev_write` / sysfs call
`rproc_shutdown()`); otherwise it is a privileged or driver-unbind path.
Failure mode is a use-after-free of the virtqueue and anything the
callback still touches. Severity is HIGH.

Benefit is high for those platforms. Risk is low: about 45 lines, no
userspace API, no signature change, SRCU read-side on the interrupt path
and a grace period only on reset/teardown. Residual risk is the one the
author stated: a callback that starts after `synchronize_cbs()` returns
can still race with rpmsg child removal until `del_vqs()` waits. That
window is pre-existing. The new sleep-in-release rule is documented; in-
tree `rproc_free()` / `rproc_put()` callers are probe, remove, and devm
paths.

## Phase 9: Synthesis

For: virtqueue UAF on stop/recovery; `synchronize_rcu()` cannot wait for
a sleeping rpmsg callback; work is flushed only after the queue is
freed; fix matches the virtio hook contract; small; applies to v7.3.6;
virtio maintainer applied it; remoteproc maintainer treated
`ffe14d610cb0` as the fix for this race.

Against: build-tested only; author states that reset still does not stop
new callbacks; `idr_find()` is still not under `rcu_read_lock()`; last
reference must not be dropped in atomic context.

Unresolved: no hardware run was reported upstream. No in-tree callback
was found that takes `rproc->lock` inside the SRCU section.

Stable checklist:

1. Obviously correct and tested: PASS for the queue-free race (standard
   SRCU publish/wait). Runtime testing upstream was build-only.
2. Real user bug: PASS.
3. Important: PASS (use-after-free, crash).
4. Small and contained: PASS (3 files, +45/−7).
5. No new feature or API: PASS. It fills an existing optional
   `virtio_config_ops` hook.
6. Applies here: PASS (`git apply --check`).

Not a device-id, quirk, DT, build, or documentation exception. It is a
straight bugfix.

## Verification

- [Phase 1] Subject, body, and tags taken from the given message and
  confirmed with `git show -s ffe14d610cb0`. No Fixes/Reported-by/Cc:
  stable.
- [Phase 2] Diff is +45/−7 across three remoteproc files.
  `rpmsg_recv_done()` takes mutexes and uses `GFP_KERNEL`
  (`drivers/rpmsg/virtio_rpmsg_bus.c`). `virtio_synchronize_cbs()` falls
  back to `synchronize_rcu()` (`include/linux/virtio_config.h`).
  `cleanup_srcu_struct()` flushes work (`kernel/rcu/srcutree.c`).
- [Phase 3] `git blame` on `rproc_vq_interrupt` and
  `__rproc_virtio_del_vqs`: introduced 2011–2012. `48b69959a8559` is an
  ancestor. `ffe14d610cb0` is a commit object and is not an ancestor of
  HEAD.
- [Phase 4] Openwall thread for `20260908053817.26065-4` and Tsirkin’s
  “net improvement” reply. Cover letter: v1→v3, build-tested only, reset
  does not stop new callbacks. Yuho Choi: same race already fixed by
  `ffe14d610cb0` in v7.4-rc1. lore.kernel.org fetch blocked by Anubis.
  `b4 dig` had no commit on HEAD to match.
- [Phase 5] Callers from `git grep rproc_vq_interrupt`. Stop order from
  `rproc_stop()`: subdevice stop (virtio unregister) then `ops->stop()`.
  Keystone `flush_work()` is in `ops->stop`. `rpmsg_remove()` calls
  `virtio_reset_device()` then `del_vqs()`.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Buggy functions present.
  `git apply --check` of `ffe14d610cb0` succeeded.
- [Phase 7] Files are `drivers/remoteproc/` and
  `include/linux/remoteproc.h`. `CONFIG_REMOTEPROC` selects `VIRTIO`.
  SRCU is `default y` (`TINY_SRCU` or `TREE_SRCU`).
- [Phase 8] Failure mode is virtqueue use-after-free during
  stop/recovery. No in-tree `rproc->lock` acquisition inside the rpmsg
  callback. `rproc_report_crash()` does not take `rproc->lock`.
- UNVERIFIED: no upstream hardware reproduction. Whether an out-of-tree
  rpmsg callback takes `rproc->lock` was not exhaustively proven.

This should be backported to v7.3.6. It closes a virtqueue use-after-
free on a path those systems already exercise, and the patch applies as-
is.

**YES**

 drivers/remoteproc/remoteproc_core.c   | 12 +++++++++
 drivers/remoteproc/remoteproc_virtio.c | 37 +++++++++++++++++++++-----
 include/linux/remoteproc.h             |  3 +++
 3 files changed, 45 insertions(+), 7 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 263e12f022ea8..4bf69003b7da2 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -2413,6 +2413,7 @@ static void rproc_type_release(struct device *dev)
 
 	dev_info(&rproc->dev, "releasing %s\n", rproc->name);
 
+	cleanup_srcu_struct(&rproc->vq_srcu);
 	idr_destroy(&rproc->notifyids);
 
 	if (rproc->index >= 0)
@@ -2510,6 +2511,11 @@ struct rproc *rproc_alloc(struct device *dev, const char *name,
 	if (!rproc)
 		return NULL;
 
+	if (init_srcu_struct(&rproc->vq_srcu)) {
+		kfree(rproc);
+		return NULL;
+	}
+
 	rproc->priv = &rproc[1];
 	rproc->auto_boot = true;
 	rproc->elf_class = ELFCLASSNONE;
@@ -2574,6 +2580,9 @@ EXPORT_SYMBOL(rproc_alloc);
  *
  * If no one holds any reference to rproc anymore, then its refcount would
  * now drop to zero, and it would be freed.
+ *
+ * Context: Any context, but the last reference must not be dropped from
+ * atomic context.
  */
 void rproc_free(struct rproc *rproc)
 {
@@ -2589,6 +2598,9 @@ EXPORT_SYMBOL(rproc_free);
  *
  * If no one holds any reference to rproc anymore, then its refcount would
  * now drop to zero, and it would be freed.
+ *
+ * Context: Any context, but the last reference must not be dropped from
+ * atomic context.
  */
 void rproc_put(struct rproc *rproc)
 {
diff --git a/drivers/remoteproc/remoteproc_virtio.c b/drivers/remoteproc/remoteproc_virtio.c
index d5e9ff045a28a..7fefb4bd7adcb 100644
--- a/drivers/remoteproc/remoteproc_virtio.c
+++ b/drivers/remoteproc/remoteproc_virtio.c
@@ -23,6 +23,7 @@
 #include <linux/err.h>
 #include <linux/kref.h>
 #include <linux/slab.h>
+#include <linux/srcu.h>
 
 #include "remoteproc_internal.h"
 
@@ -88,15 +89,23 @@ static bool rproc_virtio_notify(struct virtqueue *vq)
  */
 irqreturn_t rproc_vq_interrupt(struct rproc *rproc, int notifyid)
 {
+	irqreturn_t ret = IRQ_NONE;
 	struct rproc_vring *rvring;
+	struct virtqueue *vq;
+	int idx;
 
 	dev_dbg(&rproc->dev, "vq index %d is interrupted\n", notifyid);
 
+	idx = srcu_read_lock(&rproc->vq_srcu);
+
 	rvring = idr_find(&rproc->notifyids, notifyid);
-	if (!rvring || !rvring->vq)
-		return IRQ_NONE;
+	vq = rvring ? READ_ONCE(rvring->vq) : NULL;
+	if (vq)
+		ret = vring_interrupt(0, vq);
 
-	return vring_interrupt(0, rvring->vq);
+	srcu_read_unlock(&rproc->vq_srcu, idx);
+
+	return ret;
 }
 EXPORT_SYMBOL(rproc_vq_interrupt);
 
@@ -153,7 +162,7 @@ static struct virtqueue *rp_find_vq(struct virtio_device *vdev,
 
 	vq->num_max = num;
 
-	rvring->vq = vq;
+	WRITE_ONCE(rvring->vq, vq);
 	vq->priv = rvring;
 
 	/* Update vring in resource table */
@@ -165,14 +174,20 @@ static struct virtqueue *rp_find_vq(struct virtio_device *vdev,
 
 static void __rproc_virtio_del_vqs(struct virtio_device *vdev)
 {
+	struct rproc *rproc = vdev_to_rproc(vdev);
 	struct virtqueue *vq, *n;
 	struct rproc_vring *rvring;
 
-	list_for_each_entry_safe(vq, n, &vdev->vqs, list) {
+	list_for_each_entry(vq, &vdev->vqs, list) {
 		rvring = vq->priv;
-		rvring->vq = NULL;
-		vring_del_virtqueue(vq);
+		WRITE_ONCE(rvring->vq, NULL);
 	}
+
+	/* Synchronize with rproc_vq_interrupt() callers that found a queue. */
+	synchronize_srcu(&rproc->vq_srcu);
+
+	list_for_each_entry_safe(vq, n, &vdev->vqs, list)
+		vring_del_virtqueue(vq);
 }
 
 static void rproc_virtio_del_vqs(struct virtio_device *vdev)
@@ -242,6 +257,13 @@ static void rproc_virtio_reset(struct virtio_device *vdev)
 	dev_dbg(&vdev->dev, "reset !\n");
 }
 
+static void rproc_virtio_synchronize_cbs(struct virtio_device *vdev)
+{
+	struct rproc *rproc = vdev_to_rproc(vdev);
+
+	synchronize_srcu(&rproc->vq_srcu);
+}
+
 /* provide the vdev features as retrieved from the firmware */
 static u64 rproc_virtio_get_features(struct virtio_device *vdev)
 {
@@ -330,6 +352,7 @@ static const struct virtio_config_ops rproc_virtio_config_ops = {
 	.find_vqs	= rproc_virtio_find_vqs,
 	.del_vqs	= rproc_virtio_del_vqs,
 	.reset		= rproc_virtio_reset,
+	.synchronize_cbs = rproc_virtio_synchronize_cbs,
 	.set_status	= rproc_virtio_set_status,
 	.get_status	= rproc_virtio_get_status,
 	.get		= rproc_virtio_get,
diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index a44368737b39a..ff0ad1e12c015 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -15,6 +15,7 @@
 #include <linux/cdev.h>
 #include <linux/completion.h>
 #include <linux/idr.h>
+#include <linux/srcu.h>
 #include <linux/of.h>
 #include <linux/rsc_table.h>
 
@@ -228,6 +229,7 @@ enum rproc_features {
  * @mappings: list of iommu mappings we initiated, needed on shutdown
  * @bootaddr: address of first instruction to boot rproc with (optional)
  * @rvdevs: list of remote virtio devices
+ * @vq_srcu: SRCU domain for the virtqueue callbacks of @rvdevs
  * @subdevs: list of subdevices, to following the running state
  * @notifyids: idr for dynamically assigning rproc-wide unique notify ids
  * @index: index of this rproc device
@@ -274,6 +276,7 @@ struct rproc {
 	struct list_head mappings;
 	u64 bootaddr;
 	struct list_head rvdevs;
+	struct srcu_struct vq_srcu;
 	struct list_head subdevs;
 	struct idr notifyids;
 	int index;
-- 
2.53.0

