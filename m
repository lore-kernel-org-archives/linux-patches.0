Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873695;
	b=bQmdNDOm0VcBKI5m9m0QNbM2X4k5jHD9ULl2zEm8a2UuuPb9ZKA0njNVOlsSDO+70XID
	 ma9SP/zMrMP11lnlNCJK6Px/JZvycgXq3YxIb8NWMhcXV4l+2zXVWKhxMqFTkIIm2uO6A
	 KE1SswVrmkdw7uP3EdWhizfq5VW8d36zn1UqFm5mmoN0SgCEVog2KDKkRmB1Nb/FEGq6i
	 I3M4TJYp5guMqL1vFTwW+Eh+WIjHhAjLI4n3pQZF5IWh2pMYpAHb/au2zcJdgUt9Tr8lg
	 eWu052mqp+eyxhoGcrgJqLrdzSr3tqVJQbuAAa0U2q62OOe2pgj82s/XAr5Jkb6DfAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GlswkERKD11/gP860i2nNFuo+aA5iSLy2GS6y1swE4U=;
	b=bsqwNh94icQ8PsJ9HOFtQAojPqTj4VfKq1fBzyocSNhRsyhPMXGWssvOt4bU5k7Trit/
	 UVyPsgAas0qYsuyEt9kWgFW8jaA3PyJsTnkvZVMrMoLWsz9bsZcwW7KidbCsuJfyhn8vg
	 QumGPnb0PUL9HMrGYCmZdqwM9udRyqdvUZtuAJv/7vWZlKi+xayT4LcmIO2vSx4CaGL9E
	 ct9qRieiRPKGJ8Q8cZz59GXoBQwSkhxV0GDitQNiOGMB3UAEW5Lg6EwUhbxk02UXzIOFe
	 3nSAFQPbdZBBDsA1xcHSTQDoWe1dNR4VhR0x2h0alZHXDjxX3pHA44WPPVa/ZEuE5rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSmkAi1j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E235F60A86D8;
	Mon, 21 Dec 2026 17:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSmkAi1j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7D401F000D9;
	Mon, 21 Dec 2026 17:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873694;
	bh=GlswkERKD11/gP860i2nNFuo+aA5iSLy2GS6y1swE4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OSmkAi1jy+eMXNb7WxnvtlbW8jFcPI/jv2H80HU59ahHQbp45HYX8wYPVbuCXwRAA
	 mKGh2pvI8uu4UVK/qbjZQyKUKrxrQb00S17pkSBzKxrrXtrKaxUHhNonN7Qc4ySBiW
	 4QaBB2qUteiyMVt3s5DHP8/D55kZyNY7UnGHfis++F3vVnFfP6y+EKS7BP4qWbGd2b
	 oguwduKMeupqARrJbsjPxAV1k8irzjW2GPL9d9OtbCsJC72FXV9kh3YDCkJVpe9bHS
	 GMNIzAyFYWvSUcoP56EI5yliURPJk0QP17QAF6GbEYeIWcVdgiiehWYZbIeD0R0dk+
	 S1797SJ2canlA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	jasowang@redhat.com,
	virtualization@lists.linux-foundation.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] virtio_vdpa: implement synchronize_cbs()
Date: Mon, 21 Dec 2026 11:53:05 -0500
Message-ID: <20261221171316.1184659-270-sashal@kernel.org>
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

[ Upstream commit dd886653d2038a510a21bff476fa1be0422a4fb9 ]

virtio_vdpa relies on the core's synchronize_rcu() fallback for callback
synchronization. That covers IRQ handlers and sections with interrupts,
preemption or bottom halves disabled. virtio_vdpa does not enforce any
of those contexts when a vDPA driver invokes a callback.

Add an SRCU domain per device and enter it around the virtqueue and
config callbacks. Implement synchronize_cbs() with synchronize_srcu()
so it covers the callbacks regardless of the calling context.

SRCU uses per-CPU reader accounting, avoiding a single callback lock
shared by all queues. Cover the config callback too, as virtio-pci
does for its config vector.

Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260908053817.26065-7-kmehltretter@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is Linux 7.3.6. `virtio_vdpa` still has no
`synchronize_cbs()` hook, so reset and shutdown fall back to
`synchronize_rcu()` while vDPA parents invoke those callbacks from
ordinary process context. This patch closes that hole and should be
backported here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [virtio_vdpa] [implement] [per-device SRCU around
virtqueue and config callbacks, and a `synchronize_cbs()` op that calls
`synchronize_srcu()`].

**Step 1.2:** Record: No `Fixes:`, `Reported-by:`, `Tested-by:`,
`Reviewed-by:`, `Acked-by:`, `Link:`, or `Cc: stable`. Present tags:
`Assisted-by: LLM`; `Signed-off-by: Karl Mehltretter
<kmehltretter@gmail.com>`; `Signed-off-by: Michael S. Tsirkin
<mst@redhat.com>` (virtio maintainer); `Message-ID:
<20260908053817.26065-7-kmehltretter@gmail.com>`. That id is patch 6/6
of `[PATCH v3 0/6] virtio: fix and add callback synchronization hooks`
(cover letter is `-1`, this patch is `-7`).

**Step 1.3:** Record: Bug: `virtio_vdpa` never implements
`synchronize_cbs()`, so `virtio_synchronize_cbs()` uses
`synchronize_rcu()`. That grace period waits for RCU readers and for
sections with preemption, interrupts, or bottom halves disabled
(`include/linux/rcupdate.h`). vDPA parents are not required to call the
callback in any of those contexts. Symptom: after reset or shutdown, the
core treats callbacks as finished while one is still running, and the
driver tears down virtqueue state underneath it. The author roots this
in the transport, and points at virtio-pci, which already synchronizes
its config vector the same way.

**Step 1.4:** Record: This is a direct bug fix. "Implement" here fills
in an existing optional op whose absence makes the core's post-reset
flush a no-op for this transport.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file, `drivers/virtio/virtio_vdpa.c`. The v3
submission is 34 insertions and 3 deletions. Functions touched:
`virtio_vdpa_config_cb`, `virtio_vdpa_virtqueue_cb`, new
`virtio_vdpa_synchronize_cbs`, `virtio_vdpa_config_ops`,
`virtio_vdpa_release_dev`, `virtio_vdpa_probe`. Scope: single-file
surgical fix. The blob of the file in this tree is `6bcf4567a9292…`,
which is the patch's `index` line, so the preimage matches this
checkout.

**Step 2.2:** Record:
- Config callback: calls `virtio_config_changed()` with no reader
  section → same call inside `srcu_read_lock()` / `srcu_read_unlock()`.
- Virtqueue callback: `return vring_interrupt(0, vq)` → look up the
  device, enter SRCU, call `vring_interrupt()`, leave SRCU, return its
  result.
- New `virtio_vdpa_synchronize_cbs()` → `synchronize_srcu()`. Wired into
  `.synchronize_cbs`.
- `release_dev`: `kfree` → `cleanup_srcu_struct()` then `kfree`.
- `probe`: after `kzalloc_obj`, `init_srcu_struct()`; failure frees the
  device and returns `-ENOMEM`. The `register_virtio_device()` failure
  path still uses `put_device()` (release cleans SRCU). The path that
  never registers cleans SRCU and frees directly.

**Step 2.3:** Record: Synchronization fix. In-flight callbacks become
SRCU readers, so `virtio_reset_device()` and `virtio_device_shutdown()`
wait for them in any context. Normal (not fast) `srcu_read_lock()`
includes the memory barrier the op's contract requires: writes before
`synchronize_cbs()` are visible to a later `vring_interrupt()`.

**Step 2.4:** Record: The change is small and locally correct. Init
failure, the unregistered error path, and `put_device()` → `release` do
not double-clean the SRCU domain. `synchronize_srcu()` sleeps; callers
already sleep because the fallback is `synchronize_rcu()`. Reader cost
is a per-CPU counter, which is why the author dropped a per-device
rwlock between revisions. A callback that itself called
`synchronize_srcu()` on this domain would deadlock; the virtio config-
ops comment already forbids reset from a virtqueue or config callback.

## Phase 3: Git history

**Step 3.1:** Record: Callbacks and the missing hook come from
`c043b4a8cf3b1` ("virtio: introduce a vDPA based transport",
2020-04-01), which is an ancestor of HEAD. `synchronize_cbs` itself
arrived in `48b69959a8559` (2022-05-31); pci, mmio, and ccw implemented
it in the same series. `virtio_vdpa` did not. The bug is present in this
tree.

**Step 3.2:** Record: No `Fixes:` tag. The related core commit that is
in this tree is `098ef0ee55ebf` ("virtio: synchronize callbacks after
device reset", upstream `dd75508e6fe7`). It adds
`virtio_synchronize_cbs()` after `reset()` and states that only
transports which implement the hook actually flush an in-flight
callback. `f49e6cf91942`, the linux-next commit the series was rebased
onto, is a commit object but is not an ancestor of HEAD. The behavior it
provided is the `098ef0ee55ebf` change, which is in this tree.

**Step 3.3:** Record: Recent `virtio_vdpa.c` history is map ops,
allocation helpers, and affinity fixes. None adds callback
synchronization. Same-series patches already in this tree:
`395c923d3946d` and `707cb4908186c` (virtio-ccw `synchronize_cbs` fixes,
Message-IDs `…26065-2` and `…26065-3`). Remoteproc, UML, and tmfifo
pieces of that series are not in this tree. This patch does not depend
on them; it only uses `virtio_config_ops.synchronize_cbs` and the SRCU
API, both present.

**Step 3.4:** Record: Karl Mehltretter already has virtio fixes in this
tree (`3f9a0fceb730f` unregister UAF, `d7808b37da0a6` virtio_input
callback ordering) and is `Reported-by` / `Tested-by` on the core reset-
sync commit. Michael Tsirkin is listed under VIRTIO CORE in
`MAINTAINERS` and signed off.

**Step 3.5:** Record: No prerequisite commit. `TREE_SRCU` defaults on
when `TINY_RCU` is off, and `TINY_SRCU` defaults on when `TINY_RCU` is
on, so SRCU is built for every config. The patch applies on its own.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 mbox` of
`20260908053817.26065-7-kmehltretter@gmail.com` saved a 17-message
thread. Latest revision is v3; `b4` reported no newer revision. v3
switched virtio_vdpa from a per-device rwlock to SRCU and extended
coverage to the config callback. Michael Tsirkin replied to the cover
letter: "Thanks I applied since this looks like a net improvement," and
asked the author to say which patches were tested. No NAK on this patch.
An automated review flagged a pre-existing use-after-free if
`find_vqs()` fails midway; Tsirkin called that a false positive because
IRQs are not allocated yet. No reviewer added `Cc: stable` on this
patch.

**Step 4.2:** Record: The thread went to the virtio maintainer. Tsirkin
applied the series. Jason Wang and Eugenio Pérez are the other VIRTIO
CORE maintainers; the saved thread does not show a separate review from
them on this patch.

**Step 4.3:** Record: No syzbot, bugzilla, or stack trace. The concrete
failure mode is the one already documented by `098ef0ee55ebf`: a
callback still running while the driver tears down the queues. That
commit is already in 7.3.6.

**Step 4.4:** Record: Standalone relative to the other five patches.
Cover letter: UML and tmfifo callbacks already run in contexts
`synchronize_rcu()` covers; remoteproc callbacks can sleep; virtio_vdpa
is the transport whose callback context is unconstrained. The two ccw
patches from this series are already in this tree because they carried
`Fixes:` tags. This one did not, which is why it is under manual review.

**Step 4.5:** Record: No stable-list discussion of this specific patch
turned up in the lore thread. The core hook it implements was backported
here as `098ef0ee55ebf`.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: `virtio_vdpa_config_cb`,
`virtio_vdpa_virtqueue_cb`, `virtio_vdpa_synchronize_cbs`,
`virtio_vdpa_probe`, `virtio_vdpa_release_dev`.

**Step 5.2:** Record: The two callbacks are registered with
`ops->set_vq_cb()` and `ops->set_config_cb()` and invoked by the vDPA
parent. `virtio_synchronize_cbs()` (`include/linux/virtio_config.h`)
calls `.synchronize_cbs` when it is set. Call sites in this tree:
`virtio_reset_device()` (after reset, unconditional; also before reset
when notification hardening is on), `virtio_device_shutdown()`, and
`virtio_device_ready()` under `CONFIG_VIRTIO_HARDEN_NOTIFICATION`.
Drivers such as virtio_net, virtio_blk, virtio_scsi, and virtio_fs call
`virtio_reset_device()` on remove.

**Step 5.3:** Record: Callbacks call `virtio_config_changed()` and
`vring_interrupt()`. The new op calls `synchronize_srcu()`. Probe calls
`init_srcu_struct()`; release calls `cleanup_srcu_struct()`.

**Step 5.4:** Record: Reachable on device remove, reset, and shutdown of
a virtio device bound through vDPA. Parents that call the callback
outside an RCU-covered section, verified in this tree:
- `mlx5_cvq_kick_handler()` is a work item on
  `create_singlethread_workqueue("mlx5_vdpa_wq")` and calls
  `vringh_notify()` → `mlx5_cvq_notify()` → the virtqueue callback with
  no `local_bh_disable()` and no interrupt disable.
- `update_carrier()` is on that same workqueue and calls the config
  callback the same way.
- `pds_vdpa_notify_handler()` runs from `blocking_notifier_call_chain()`
  (`BLOCKING_NOTIFIER_HEAD(pds_notify_chain)`) and calls the config
  callback from process context.

IRQ parents (ifcvf, vp_vdpa, eni, octep, solidrun, pds ISR, mlx5
`mlx5_vdpa_int_handler`) and BH-disabled parents (vduse `spin_lock_bh`,
vdpa_sim `local_bh_disable` around `vringh_notify`) are already covered
by `synchronize_rcu()`. The workqueue and blocking-notifier paths are
not.

**Step 5.5:** Record: pci uses `synchronize_irq()` via
`vp_synchronize_vectors()`; mmio uses `synchronize_irq()`; ccw takes the
handler lock. virtio_vdpa is the transport in this tree that still has a
NULL hook. No second copy of this bug in `virtio_vdpa.c`.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`). `drivers/virtio/virtio_vdpa.c` has
the unguarded callbacks and no `.synchronize_cbs`. The bug is in this
tree, from the 2020 driver plus the 2022 core fallback.

**Step 6.2:** Record: Clean apply. Current probe, callbacks, ops table,
and release match the patch context, and the file blob id matches.

**Step 6.3:** Record: `git log --grep='synchronize_cbs' --
drivers/virtio` shows the core flush and the pci/mmio/ccw
implementations. Nothing in `virtio_vdpa.c` implements the hook. No
earlier version of this fix is present.

## Phase 7: Subsystem

**Step 7.1:** Record: virtio transport, `drivers/virtio/virtio_vdpa.c`.
Criticality IMPORTANT: virtio_net, virtio_blk, and similar drivers bound
to vDPA devices (mlx5 offload, IFC, vduse, vdpa_sim, AMD PDS).

**Step 7.2:** Record: The file is still changing (map ops, allocation
helpers, affinity). The missing hook dates from 2022, not from a commit
that landed after 7.3 branched.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific. Hosts using virtio drivers on top
of a vDPA device. mlx5_vdpa and PDS are production paths; vduse and
vdpa_sim are software devices.

**Step 8.2:** Record: Trigger is reset, remove, or shutdown while a
parent invokes a callback from process context. Interface teardown,
driver reload, and reboot do this. Not a typical unprivileged syscall.
The window is real on mlx5's control-queue and link-update workqueue and
on PDS's blocking notifier; it is timing-dependent.

**Step 8.3:** Record: Failure mode is a virtqueue or config callback
still executing after `virtio_reset_device()` has returned, while the
virtio driver frees the queues. That is a use-after-free. Severity HIGH.
`virtio_config_changed()` holds `config_lock` with IRQs disabled for the
driver callback itself, so the config path is partly covered by the RCU
fallback once that lock is taken. `vring_interrupt()` does not disable
preemption around the driver callback, so the virtqueue path is not.

**Step 8.4:** Record: Benefit is high for vDPA users because this tree
already calls `virtio_synchronize_cbs()` after every reset and relies on
the transport to make that wait real. Risk is low: one file, about 30
lines, standard SRCU, no new API, clean apply. Reset waits a grace
period, which is the point of the hook.

## Phase 9: Synthesis

**Step 9.1:** Record:
- For: real use-after-free window on reset/shutdown; core fix already in
  7.3.6 only works when the transport implements the hook; process-
  context callers verified in mlx5 and PDS; same pattern as
  pci/mmio/ccw; maintainer applied it; small; clean apply; SRCU always
  built; sibling ccw fixes from the same series already in this tree.
- Against: no crash report or `Tested-by` on this patch; maintainer
  asked which patches were tested and the thread does not answer that;
  some parents also flush their own work or share a lock with reset, so
  those particular paths are already serialized inside `reset()`; hot-
  path SRCU reader cost.
- Unresolved: no stable@ discussion of this patch specifically; no
  statement in the thread of which patches the author ran.

The parent-side flush does not cover `virtio_device_shutdown()`, which
synchronizes before `reset()`, and it is not a property the virtio core
can rely on. The hook is how the core waits.

**Step 9.2:**
1. Obviously correct and tested? PASS for correctness (SRCU readers
   around both callbacks, cleanup on every free path, maintainer
   applied). Testing is only the author's general virtio work and the
   core commit's `Tested-by`, not a separate tag on this patch.
2. Fixes a real bug that affects users? PASS. Process-context callbacks
   are in this tree, and reset already claims they are finished.
3. Important issue? PASS. Use-after-free on device
   reset/remove/shutdown. Severity HIGH.
4. Small and contained? PASS. One file, 34 insertions, 3 deletions.
5. No new features or APIs? PASS. Fills an optional op added in 2022.
6. Can apply to the local tree? PASS. Preimage blob matches HEAD.

**Step 9.3:** Record: Not a device-id, quirk, devicetree, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4:** Backport it. 7.3.6 already flushes callbacks after reset
and already contains the rest of the virtio-ccw half of this series.
`virtio_vdpa` is the transport where that flush is still
`synchronize_rcu()`, and parents in this tree invoke the callback from
workqueues and a blocking notifier. The patch makes that flush wait for
those callbacks, applies as written, and does not add an API.

Verification:
- [Phase 1] Parsed the message: no Fixes/Reported-by/syzbot; SOB Michael
  Tsirkin; Message-ID `20260908053817.26065-7-kmehltretter@gmail.com`.
- [Phase 2] Diff is `drivers/virtio/virtio_vdpa.c` only; SRCU around
  both callbacks; `synchronize_srcu()`; init/cleanup on probe, release,
  and the unregistered error path. v3 mail says 34 insertions, 3
  deletions.
- [Phase 3] `git blame` callbacks: `c043b4a8cf3b1` (2020), ancestor of
  HEAD. `synchronize_cbs` op: `48b69959a8559`, ancestor. Core post-reset
  flush: `098ef0ee55ebf`, ancestor. `f49e6cf91942` exists and is not an
  ancestor.
- [Phase 3] `git rev-parse HEAD:drivers/virtio/virtio_vdpa.c` starts
  with `6bcf4567a9292`, the patch index.
- [Phase 3] Author commits in-tree: `3f9a0fceb730f`, `d7808b37da0a6`.
  Same-series ccw commits in-tree: `395c923d3946d`, `707cb4908186c`. No
  `vq_srcu` / tmfifo / uml synchronize symbols in the tree.
- [Phase 4] `b4 mbox` retrieved 17 messages. Tsirkin: "I applied since
  this looks like a net improvement." v3 is the latest revision.
  Automated UAF note dismissed by Tsirkin as a false positive.
- [Phase 5] `virtio_synchronize_cbs()` callers: `virtio_reset_device`,
  `virtio_device_shutdown`, `virtio_device_ready`. mlx5
  `mlx5_cvq_kick_handler` / `update_carrier` run on a singlethread
  workqueue and call callbacks with no BH/IRQ disable. PDS uses
  `BLOCKING_NOTIFIER_HEAD` and calls the config callback from
  `pds_vdpa_notify_handler`. `rcupdate.h` documents that
  `synchronize_rcu()` waits for preempt-disabled, irq-disabled, and bh-
  disabled regions.
- [Phase 6] `git describe HEAD` = `v7.3.6`. `synchronize_cbs` is absent
  from `drivers/virtio/virtio_vdpa.c`.
- [Phase 7] `MAINTAINERS` VIRTIO CORE: Michael S. Tsirkin.
  `kernel/rcu/Kconfig`: `TINY_SRCU` / `TREE_SRCU` default y, so SRCU is
  always built.
- [Phase 8] Failure mode: callback still running after reset returns,
  driver frees the virtqueue. Severity HIGH.
- UNVERIFIED: No runtime test of the race in this checkout. No stable@
  thread specifically about this patch. The thread does not say whether
  the author booted virtio_vdpa with the patch.

**YES**

 drivers/virtio/virtio_vdpa.c | 34 +++++++++++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
index 6bcf4567a9292..f9559b6b2e0b6 100644
--- a/drivers/virtio/virtio_vdpa.c
+++ b/drivers/virtio/virtio_vdpa.c
@@ -12,6 +12,7 @@
 #include <linux/device.h>
 #include <linux/kernel.h>
 #include <linux/slab.h>
+#include <linux/srcu.h>
 #include <linux/uuid.h>
 #include <linux/group_cpus.h>
 #include <linux/virtio.h>
@@ -27,6 +28,7 @@
 struct virtio_vdpa_device {
 	struct virtio_device vdev;
 	struct vdpa_device *vdpa;
+	struct srcu_struct cb_srcu;
 	u64 features;
 };
 
@@ -114,8 +116,11 @@ static bool virtio_vdpa_notify_with_data(struct virtqueue *vq)
 static irqreturn_t virtio_vdpa_config_cb(void *private)
 {
 	struct virtio_vdpa_device *vd_dev = private;
+	int idx;
 
+	idx = srcu_read_lock(&vd_dev->cb_srcu);
 	virtio_config_changed(&vd_dev->vdev);
+	srcu_read_unlock(&vd_dev->cb_srcu, idx);
 
 	return IRQ_HANDLED;
 }
@@ -123,8 +128,22 @@ static irqreturn_t virtio_vdpa_config_cb(void *private)
 static irqreturn_t virtio_vdpa_virtqueue_cb(void *private)
 {
 	struct virtqueue *vq = private;
+	struct virtio_vdpa_device *vd_dev = to_virtio_vdpa_device(vq->vdev);
+	irqreturn_t ret;
+	int idx;
+
+	idx = srcu_read_lock(&vd_dev->cb_srcu);
+	ret = vring_interrupt(0, vq);
+	srcu_read_unlock(&vd_dev->cb_srcu, idx);
+
+	return ret;
+}
+
+static void virtio_vdpa_synchronize_cbs(struct virtio_device *vdev)
+{
+	struct virtio_vdpa_device *vd_dev = to_virtio_vdpa_device(vdev);
 
-	return vring_interrupt(0, vq);
+	synchronize_srcu(&vd_dev->cb_srcu);
 }
 
 static struct virtqueue *
@@ -440,6 +459,7 @@ static const struct virtio_config_ops virtio_vdpa_config_ops = {
 	.reset		= virtio_vdpa_reset,
 	.find_vqs	= virtio_vdpa_find_vqs,
 	.del_vqs	= virtio_vdpa_del_vqs,
+	.synchronize_cbs = virtio_vdpa_synchronize_cbs,
 	.get_features	= virtio_vdpa_get_features,
 	.finalize_features = virtio_vdpa_finalize_features,
 	.bus_name	= virtio_vdpa_bus_name,
@@ -454,6 +474,7 @@ static void virtio_vdpa_release_dev(struct device *_d)
 	struct virtio_vdpa_device *vd_dev =
 	       container_of(vdev, struct virtio_vdpa_device, vdev);
 
+	cleanup_srcu_struct(&vd_dev->cb_srcu);
 	kfree(vd_dev);
 }
 
@@ -467,6 +488,11 @@ static int virtio_vdpa_probe(struct vdpa_device *vdpa)
 	if (!vd_dev)
 		return -ENOMEM;
 
+	if (init_srcu_struct(&vd_dev->cb_srcu)) {
+		kfree(vd_dev);
+		return -ENOMEM;
+	}
+
 	vd_dev->vdev.dev.parent = vdpa->map ? &vdpa->dev :
 				  vdpa_get_map(vdpa).dma_dev;
 	vd_dev->vdev.dev.release = virtio_vdpa_release_dev;
@@ -489,10 +515,12 @@ static int virtio_vdpa_probe(struct vdpa_device *vdpa)
 	return 0;
 
 err:
-	if (reg_dev)
+	if (reg_dev) {
 		put_device(&vd_dev->vdev.dev);
-	else
+	} else {
+		cleanup_srcu_struct(&vd_dev->cb_srcu);
 		kfree(vd_dev);
+	}
 	return ret;
 }
 
-- 
2.53.0

