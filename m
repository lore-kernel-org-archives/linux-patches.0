Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873948;
	b=twS11Ta16OSVjH5r+IkaF8j9/PvQ/qeht70/fnX+tloNlWmleXByMzmi4x08u0rGM8Wi
	 FATs7kYSSebNMp1+8asP3JLRYZmozJb4qWB7c/yrRWe9vqmr8BHDZoORR3Zu0ERjJa4T9
	 MVWJaFdjwVgxvm4WPW34+GNX/wY8XUP5Tuhceno+gzfNFskO9prZ5lRxKyvBsEAEH9BM5
	 DMiSBgIOGkq1TanZTKf81Qj+6/VQsY200eM832+jkIhazI84quVlfs1y9EkeF+D0Yl++b
	 P9HW3HDtHVDgzUGPwC7IFsy7L5X2gLvy+IS156aDHGDKTj9eGlxyPsdmEvjTKOD4VdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+sR1RzwpUSw5h+RwmjzWjjr2e4CG0vduTLWzw4QQH38=;
	b=VXlLlpWdbvQYlGW3PlFFuz0mMpCygtN45+uSXKxxancXKLPNj0EXMD+o3Q5i6YPfVkDE
	 IIGHDQr0zjroGWluFlavfexGFPA25KHU7Sqgi3tF46k1327BS1Axb9Pk0nOe8BVC175gI
	 ME6C9pdIR+1y1KtKtFHQEC7SgrVinyprWy0qAhDtfZ0vEq13tBO7NYhqpT4VPcUFQl9Hi
	 Cd4knSbBPap4l3FgJpsYc2dC7eia73m1tLSESdqBQz6cCEiLlIZE6yD8DWqbj3a6hvDlR
	 pP5/rqiRU15JmJvni4yK5+vE0S8EqD7d7E4P8flSk/I5v84UR+702eJz55MeDeozjkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hXMgc/tf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFE5608A8C8;
	Mon, 21 Dec 2026 17:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXMgc/tf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE5F1F000DC;
	Mon, 21 Dec 2026 17:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873948;
	bh=+sR1RzwpUSw5h+RwmjzWjjr2e4CG0vduTLWzw4QQH38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hXMgc/tfkcbHJ3WV2HxlkAel9G5nUzT/KTDHkuouzPr7eIfF45HOj7wiSg0CmTny/
	 nW3t/ohtcDp0WESVRiM3H2OVjQc152HB4XJG4gV5yWwQg4/yrIwTTaKtlXNS5wS4n0
	 vf7wCCYqNtlwXREGQQzY+zYLE9vWezgk4E3adYZWCJ/Z8EZ+lSLE3E8gUMhhZ8zw7u
	 teW4oLG/O8wcWY4X7ir/l3ZXva51yuWkFkh+tyqaUnoz7y+VgPGd9WvG6aK/WRY836
	 qY1mQJUAzHAc7mi8CTEd+iJtt3/3r5qSSREVMAcIbeBHWWSEHdwizTzoYk9IXzoDCo
	 NoA5b36lWSBzg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: YuanShang <YuanShang.Mao@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Felix.Kuehling@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdkfd: mark queues as reset after a full GPU reset
Date: Mon, 21 Dec 2026 11:55:17 -0500
Message-ID: <20261221171316.1184659-402-sashal@kernel.org>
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

From: YuanShang <YuanShang.Mao@amd.com>

[ Upstream commit 7bea1821f93c8bac02ae95b951d30ad8b86ab3ca ]

During a GPU reset, evict_process_queues_cpsch() calls remove_queue_mes()
per queue, which fails with -EIO because the recovery path already holds
the reset domain write lock. The loop aborts on the first queue, leaving
the rest with is_active still set while the reset wipes the MES queue
table.

When the process later exits, process_termination_cpsch() sends
REMOVE_QUEUE for doorbells MES no longer knows about. MES rejects them,
the driver reports it as a timeout and concludes MES is unrecoverable,
so it requests another GPU reset.

  Failed to evict queue 2
  GPU reset(1) succeeded!
  failed to remove queue from MES, doorbell=0x1002
  MES might be in unrecoverable state, issue a GPU reset
  GPU reset begin!. Source:  3

Mark every queue as reset in kgd2kfd_post_reset(). This clears is_active,
corrects the queue counts and sets is_reset so the queue is skipped later.

Add a verbose argument to set_queue_as_reset() so the full reset path
does not log a message for every queue.

Signed-off-by: YuanShang <YuanShang.Mao@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## drm/amdkfd: mark queues as reset after a full GPU reset (upstream
7bea1821f93c8) for 7.3.6

The verdict is **YES** for this tree. On every MES-based AMD GPU (all
GFX11 and GFX12 parts), a full GPU reset leaves KFD queues marked active
even though the reset has erased them in the firmware. When the compute
process exits, the driver tries to remove those queues, takes the
rejection for a hang, and starts a second full GPU reset. The fix is 33
added and 7 removed lines that only run on the reset path. It applies
cleanly to 7.3.6, and the touched files compile.

### Phase 1: Commit message
- **1.1 Subject:** subsystem `drm/amdkfd`; verb "mark … as reset". It is
  a state-correction fix: queues must be marked dead after a full reset.
- **1.2 Tags:**
  - Signed-off-by from YuanShang (AMD).
  - Acked-by and Signed-off-by from Alex Deucher (amdgpu maintainer).
  - No Fixes:, Reported-by:, Link: or Cc: stable tags.
- **1.3 Body:** during a reset, `evict_process_queues_cpsch()` calls
  `remove_queue_mes()`. That returns -EIO because the recovery path
  holds the reset-domain write lock, so the loop stops at the first
  queue and the rest keep `is_active=true`. Meanwhile the reset wipes
  the firmware scheduler's (MES) queue table. At process exit,
  `process_termination_cpsch()` sends REMOVE_QUEUE for doorbells MES no
  longer knows. MES rejects them, and the driver treats that as
  unrecoverable and asks for another GPU reset. The commit includes a
  dmesg trace. v1 said it was seen on Navi32 SR-IOV, where the extra
  reset resets the whole card and disturbs the other VFs.
- **1.4 Hidden fix?** It is an explicit bug fix with a log signature.

### Phase 2: Diff
- **2.1 Scope:** three files, +33/−7.
  - `kgd2kfd_post_reset()`: +3 lines.
  - New `kfd_dqm_set_queues_as_reset()`: about 19 lines.
  - `set_queue_as_reset()` gains a `verbose` argument; its three
    existing callers pass `true`.
  - One prototype added to the header.
- **2.2 Flow:** post-reset now walks every process and every queue on
  each node under `dqm_lock` and calls `set_queue_as_reset(…, false)`.
  That sets `is_reset` and `has_reset_queue`, and if the queue is still
  active it clears `is_active` and decrements the counts. This happens
  before `kfd_resume()` restarts the queue manager. Existing callers
  behave as before.
- **2.3 Bug class:** a logic and state-consistency error that causes a
  spurious second full GPU reset.
- **2.4 Quality:** the change is small and reuses the existing helper.
  `remove_queue_mes_on_reset_option()` already returns early on
  `is_reset` (line 294). The termination and destroy paths only call
  `remove_queue_mes()` for `is_active` queues (lines 3122 and 2874). The
  lock order (reset sem, then `dqm_lock`) already exists in pre-reset
  eviction, so no new ordering is introduced. Calling
  `set_queue_as_reset()` twice on a queue is harmless.

### Phase 3: Git history
- **3.1 Blame:**
  - The `is_reset` skip came from eed95012c71ad ("Reset queue/pipe in
    MES"), first in v7.2-rc1, and is in this tree.
  - The evict loop's `goto out` on failure came from 079ae5118e1f0 (6.18
    fixes).
  - The `down_read_trylock` returning -EIO came from 1802b042a343c
    (6.11).
  - All three are ancestors of HEAD.
- **3.2 Fixes: tag:** none to follow.
- **3.3 Related history:** v7.3..HEAD touched these files twice
  (6a0eed6acab0b, b01c68b7f1ec7), and neither conflicts. Upstream has no
  follow-up that references 7bea1821f93c8, and the upstream code still
  uses the function unchanged. It is a standalone patch, not part of a
  series.
- **3.4 Author:** an AMD engineer with prior amdkfd/amdgpu fixes; the
  patch was acked by the subsystem maintainer.
- **3.5 Dependencies:** none beyond what is already in 7.3.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` finds v1 (2026-08-20) and v2 (2026-08-28). The
  committed version is v2.
  - Alex Deucher asked of v1 "Why is this MES specific? Shouldn't this
    be true for KIQ as well?"
  - v2 dropped the `enable_mes` check and added the `verbose` flag. The
    author explained that the older KIQ scheduler path does not hit the
    bug, because its evict loop cannot fail, and that marking there only
    keeps the state accurate.
  - Alex acked v2. There were no NAKs and no stable nomination.
- **4.2** The patch was posted to amd-gfx, and the maintainer reviewed
  and acked it.
- **4.3** No external bug report. The trace in the commit came from the
  author's own testing.
- **4.4** Single patch.
- **4.5** A lei search of the stable list found no discussion of this
  patch.

### Phase 5: Code semantics
- **5.1 Functions:** `kgd2kfd_post_reset`, `set_queue_as_reset`, the new
  `kfd_dqm_set_queues_as_reset`, and the callers `reset_queue_mes`,
  `reset_hung_queues` and `set_sdma_queue_as_reset`.
- **5.2 Callers:** `kgd2kfd_post_reset` runs after every full GPU reset
  (job timeout, RAS, or KFD's own `kfd_hws_hang`).
- **5.3 Callees:** `kfd_hws_hang()` calls `amdgpu_amdkfd_gpu_reset()`,
  which is the second reset.
- **5.4 Reachability:**
  - Any GPU hang that triggers a full reset while a ROCm/KFD process has
    queues sets this up.
  - The second reset then fires when that process exits.
  - An unprivileged user with /dev/kfd access can create queues.
- **5.5 Similar code:** `kfd_hws_hang()` already marks `has_reset_queue`
  for every queue; the new code extends that to `is_reset` and
  `is_active`.

### Phase 6: This tree (v7.3.6)
- **6.1** The buggy code is present. The evict loop (lines 1460–1478),
  the termination path (3116–3134), the `is_reset` skip (294) and
  `set_queue_as_reset()` (2412) match upstream's pre-patch context
  exactly.
- **6.2** `git apply --check` succeeds with only line offsets. In a
  scratch worktree with W=1, `kfd_device.o` and
  `kfd_device_queue_manager.o` compiled with no warnings or errors.
- **6.3** No other fix for this problem is in the tree.

### Phase 7: Subsystem
- **7.1** amdgpu/amdkfd is an important driver. MES is enabled for GC
  11.0.x, 11.5.x, 11.7.x, 12.0.x and 12.1.0, which covers RDNA3 and
  RDNA4 discrete cards and the Phoenix and Strix APUs.
- **7.2** The area is very active, and its reset handling is being fixed
  continuously.

### Phase 8: Impact and risk
- **8.1 Who is affected:** users of GFX11/GFX12 hardware running KFD
  compute (ROCm), on bare metal and SR-IOV.
- **8.2 Trigger:** any full GPU reset while KFD queues exist, followed
  by that process exiting. That is the normal sequence after a reset,
  since KFD keeps such processes evicted until they terminate.
- **8.3 Severity:** medium-high. One hang becomes two full GPU resets,
  so every GPU context, including graphics and the desktop, is lost a
  second time. On SR-IOV the whole card resets and the other VFs are
  disturbed.
- **8.4 Benefit vs. risk:** the benefit is moderate to high and the risk
  is low.
  - The new code runs only in post-reset, so normal operation is
    untouched.
  - Side effect: `has_reset_queue` now also gets set on non-MES GPUs.
    That makes later queue-update calls from an already-dead process
    return -EACCES, and it is otherwise only consulted on the per-queue
    reset paths. Both effects only touch processes that cannot run on
    the GPU again anyway.

### Phase 9: Synthesis
- **For:**
  - Real, reproduced bug with a clear log signature.
  - Small and contained, maintainer-acked, and the reviewed v2 is what
    was merged.
  - Prerequisites are present; it applies cleanly and compiles.
  - Broad affected hardware.
- **Against:** it adds a small internal helper and a new warning message
  (not a user-facing API), and the non-MES state change described above.
- **Unresolved:** I could not run it on hardware.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| Obviously correct | PASS |
| Fixes a real bug | PASS |
| Important (repeated full GPU reset, multi-tenant disruption) | PASS |
| Small and contained | PASS |
| No new features or APIs | PASS |
| Applies to this tree | PASS |

**Exception category:** none applies.

### Verification
- [Phase 1] `git show 7bea1821f93c8`: tags are author SoB and Alex
  Deucher's Acked-by/SoB only; it first appears in next-20261006 and is
  an ancestor of v7.4-rc1.
- [Phase 2] Read the diff and the local `set_queue_as_reset`,
  `decrement_queue_count`, `destroy_queue_cpsch` and
  `process_termination_cpsch`: REMOVE_QUEUE is gated on `is_active` and
  skipped when `is_reset` is set.
- [Phase 3] `git blame` plus `merge-base --is-ancestor`: eed95012c71ad,
  079ae5118e1f0 and 1802b042a343c are all in HEAD; the `is_reset` skip
  first appears in v7.2-rc1.
- [Phase 3] `git log 7bea1821f93c8..origin/master` on the three files:
  no follow-ups or Fixes: references.
- [Phase 4] `b4 dig -a`: found v1 and v2. Read both threads with lei:
  Alex's KIQ comment, the author's reply, Alex's ack on v2, no NAKs.
- [Phase 4] lei search of stable.vger.kernel.org: no discussion of this
  patch.
- [Phase 5] Read `kfd_hws_hang()`: it calls `amdgpu_amdkfd_gpu_reset()`.
  Read `kgd2kfd_pre_reset` → `kgd2kfd_suspend` →
  `kfd_suspend_all_processes`, and confirmed post-reset does not restore
  processes.
- [Phase 5] `amdgpu_discovery.c`: `enable_mes` is set for GC 11.0.x,
  11.5.x, 11.7.x, 12.0.x and 12.1.0.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds
  with offsets only. W=1 build of both touched objects is clean; the
  scratch worktree and outputs were removed afterwards.
- UNVERIFIED: not tested on real hardware; whether bare-metal MES
  rejects the stale REMOVE_QUEUE exactly as in the SR-IOV report rests
  on the author's description and the code path, not on a reproduction.

**YES**

 drivers/gpu/drm/amd/amdkfd/kfd_device.c       |  3 ++
 .../drm/amd/amdkfd/kfd_device_queue_manager.c | 36 +++++++++++++++----
 .../drm/amd/amdkfd/kfd_device_queue_manager.h |  1 +
 3 files changed, 33 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index b30f72fda2ff9..7730435c9c258 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1039,6 +1039,9 @@ int kgd2kfd_post_reset(struct kfd_dev *kfd)
 	if (!kfd->init_complete)
 		return 0;
 
+	for (i = 0; i < kfd->num_nodes; i++)
+		kfd_dqm_set_queues_as_reset(kfd->nodes[i]->dqm);
+
 	for (i = 0; i < kfd->num_nodes; i++) {
 		ret = kfd_resume(kfd->nodes[i]);
 		if (ret)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index dd2c8ac7cb9c4..b86ba50161418 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -75,7 +75,7 @@ static int reset_queues_on_hws_hang(struct device_queue_manager *dqm, bool is_sd
 static struct queue *find_queue_by_doorbell_offset(struct device_queue_manager *dqm,
 						   u32 doorbell_offset);
 static void set_queue_as_reset(struct device_queue_manager *dqm, struct queue *q,
-			       struct qcm_process_device *qpd);
+			       struct qcm_process_device *qpd, bool verbose);
 static int reset_queues_mes(struct device_queue_manager *dqm, struct queue *q);
 
 static inline
@@ -433,7 +433,7 @@ static int reset_queue_mes(struct device_queue_manager *dqm, struct queue *q,
 		return r;
 	/* Proceed remove_queue with reset=true */
 	remove_queue_mes_on_reset_option(dqm, q, &pdd->qpd, true, true);
-	set_queue_as_reset(dqm, q, &pdd->qpd);
+	set_queue_as_reset(dqm, q, &pdd->qpd, true);
 	return 0;
 }
 
@@ -2410,12 +2410,14 @@ static int map_queues_cpsch(struct device_queue_manager *dqm)
 }
 
 static void set_queue_as_reset(struct device_queue_manager *dqm, struct queue *q,
-			       struct qcm_process_device *qpd)
+			       struct qcm_process_device *qpd, bool verbose)
 {
 	struct kfd_process_device *pdd = qpd_to_pdd(qpd);
 
-	dev_err(dqm->dev->adev->dev, "queue id 0x%0x at pasid %d is reset\n",
-		q->properties.queue_id, pdd->process->lead_thread->pid);
+	if (verbose)
+		dev_err(dqm->dev->adev->dev,
+			"queue id 0x%0x at pasid %d is reset\n",
+			q->properties.queue_id, pdd->process->lead_thread->pid);
 
 	pdd->has_reset_queue = true;
 	q->properties.is_reset = true;
@@ -2425,6 +2427,26 @@ static void set_queue_as_reset(struct device_queue_manager *dqm, struct queue *q
 	}
 }
 
+void kfd_dqm_set_queues_as_reset(struct device_queue_manager *dqm)
+{
+	struct device_process_node *cur;
+	struct qcm_process_device *qpd;
+	struct queue *q;
+
+	dqm_lock(dqm);
+	if (dqm->processes_count)
+		dev_warn(dqm->dev->adev->dev,
+			 "GPU reset: queues of %d process(es) are no longer usable\n",
+			 dqm->processes_count);
+
+	list_for_each_entry(cur, &dqm->queues, list) {
+		qpd = cur->qpd;
+		list_for_each_entry(q, &qpd->queues_list, list)
+			set_queue_as_reset(dqm, q, qpd, false);
+	}
+	dqm_unlock(dqm);
+}
+
 static int detect_queue_hang(struct device_queue_manager *dqm)
 {
 	int i;
@@ -2540,7 +2562,7 @@ static int reset_hung_queues(struct device_queue_manager *dqm)
 			goto reset_fail;
 		}
 
-		set_queue_as_reset(dqm, q, &pdd->qpd);
+		set_queue_as_reset(dqm, q, &pdd->qpd, true);
 		reset_count++;
 	}
 
@@ -2587,7 +2609,7 @@ static bool set_sdma_queue_as_reset(struct device_queue_manager *dqm,
 			if ((q->properties.type == KFD_QUEUE_TYPE_SDMA ||
 			     q->properties.type == KFD_QUEUE_TYPE_SDMA_XGMI) &&
 			     q->properties.doorbell_off == doorbell_off) {
-				set_queue_as_reset(dqm, q, qpd);
+				set_queue_as_reset(dqm, q, qpd, true);
 				return true;
 			}
 		}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h
index c9f9f7a871117..8ddde9f75541b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h
@@ -333,6 +333,7 @@ int debug_refresh_runlist(struct device_queue_manager *dqm);
 bool kfd_dqm_is_queue_in_process(struct device_queue_manager *dqm,
 				 struct qcm_process_device *qpd,
 				 int doorbell_off, u32 *queue_format);
+void kfd_dqm_set_queues_as_reset(struct device_queue_manager *dqm);
 int kfd_reset_queue_mes(struct device_queue_manager *dqm, int queue_type,
 			int pipe, int queue, unsigned int db);
 size_t mqd_size_from_queue_type(struct device_queue_manager *dqm,
-- 
2.53.0

