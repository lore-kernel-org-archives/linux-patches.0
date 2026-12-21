Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873208;
	b=XQYXs2CcSBb4c/xt6AmkU1TQCvTq9XWhE64Uuqh64ogTg8mpNrFbQbLuZew9FOImcWPj
	 JCt9L0zEf17bWviJem2AJUEyHicUFOBZpVpMmTZIz7UJIwFELhDEf3rYDuLgXSjSstHcM
	 CttTa7zDiZQ+w3RXHYJzFMkoaXFL2xPb3onXPULPHtP0fpJnO0c0DTs1FbQspC3mrvxAF
	 Uy70yCnij4mbKFSnohh333tyqEQibsDwpSVmHYnpPIl/i5CVKCnsUUQz3iChq6SZZC5m8
	 +nPUZ+p4pkxD+WT+tvZ1C8d8Qq41A/2Llyz6hqm53RNC1Atq4q8r9kWEV3DNJmjdfZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=l2EjdCwvFJf01vkEdP0nO+s5CoYHNyad60sxNioPW64=;
	b=2BYpVuTZKmKUX1d8xm6OUcgOwQt9TUGWNc+L0487xEFV1mxMMioL5wGZvtg953bvx6Qe
	 0j1DtQXZXoFRAsTxfUcXKvQTqz7iUmHn3ohM15bc8eU8N50uuXDYD0bvrwo9D/IA1AE1g
	 +Hl8epA6W6Ghme1gw07UwvVbWMhx03UUNTbOe1ooyABPHIblrOTq+HIJxDT0gsvaD87Yz
	 T0mM3p5rN2bbgLU75nhvk70Y0L0gBkejdkANG1rtQgeooM1ykAIVQN9zedRN5+iklVKB7
	 1jD45Z2ImKwXYnOazh0DkWarFzPLxuVoFAOqBCx+VeV5FH6NPhrmv9/7k0OFwwfthYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgZ9Sg9Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C0A606A69F;
	Mon, 21 Dec 2026 17:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgZ9Sg9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABFA91F008B3;
	Mon, 21 Dec 2026 17:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873208;
	bh=l2EjdCwvFJf01vkEdP0nO+s5CoYHNyad60sxNioPW64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XgZ9Sg9ZJupKBbqdeiYogV65BlrU2NzUP47r900L7AIi32kla666w076q/TSWAiIE
	 3kO9/Ty/WIn/9PvyY/NEbjHhnFAjDbeg/epG8+RY+oy733ZCUBJazm1+LzzxV5mEsx
	 EeBX6RuxXPWwq7U7X4Dyoj+XaK+lfvRRhLVwIgA2oi6pjO82mDWISNzgVWaiKbN45O
	 IsE8CAYc23QspI+6se2nDN8Il3tKROW+g0UgFwxuH/oFOSn39CCdto5/sW7rEHLnEm
	 6TYtlUabPy89/HxVtZaerFHFZFWGSIEXk7zRCVQgZZyvW+tBVET6Q/33xKV0UdPeiM
	 /iGfP9ajrYCcQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jozef Wludzik <jozef.wludzik@intel.com>,
	Dawid Osuchowski <dawid.osuchowski@linux.intel.com>,
	Karol Wachowski <karol.wachowski@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] accel/ivpu: Synchronize context abort work with device reset
Date: Mon, 21 Dec 2026 11:48:42 -0500
Message-ID: <20261221171316.1184659-7-sashal@kernel.org>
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

From: Jozef Wludzik <jozef.wludzik@intel.com>

[ Upstream commit 2c6be28cee1624b622d5dbd02f85c80bc7b8dbc5 ]

Acquire pm->reset_lock in ivpu_context_abort_work_fn() to prevent it
from running concurrently with a device reset. If the lock cannot be
acquired immediately, skip the abort work to avoid racing with reset.
The device power management is disabled during reset.

Signed-off-by: Jozef Wludzik <jozef.wludzik@intel.com>
Reviewed-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
Signed-off-by: Karol Wachowski <karol.wachowski@linux.intel.com>
Link: https://patch.msgid.link/20260914083006.892645-1-karol.wachowski@linux.intel.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2c6be28cee16` to the checked-out v7.3.6 tree.** Its context-
abort worker can run while device reset holds `reset_lock` for writing
and has disabled runtime PM. The patch makes the worker return
immediately in that case. That matters because reset itself waits for
this worker and takes responsibility for aborting outstanding jobs. The
patch applies without edits, the changed object compiles, and seven
mocked control-flow tests passed. [Abort worker](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_job.c:1210) · [Reset
path](/home/sasha/linux-cve/drivers/accel/ivpu/ivpu_pm.c:126) · [Work
flush](/home/sasha/linux-cve/drivers/accel/ivpu/ivpu_drv.c:514)

## Verification

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | Record: `git show` confirmed subsystem `accel/ivpu`, verb
**Synchronize**, and intent to serialize context-abort work with device
reset. |
| 1.2 | Record: The complete trailers are `Signed-off-by: Jozef Wludzik
<jozef.wludzik@intel.com>`, `Reviewed-by: Dawid Osuchowski
<dawid.osuchowski@linux.intel.com>`, `Signed-off-by: Karol Wachowski
<karol.wachowski@linux.intel.com>`, and `Link:` to the [original submiss
ion](https://patch.msgid.link/20260914083006.892645-1-
karol.wachowski@linux.intel.com). |
| 1.3 | Record: The body identifies concurrent abort work and reset,
explains that reset disables PM, and specifies skipping work on lock
contention. It gives no affected version, crash trace, test result, or
user report. [Upstream commit](https://cgit.freedesktop.org/drm-
tip/commit/?id=2c6be28cee1624b622d5dbd02f85c80bc7b8dbc5) |
| 1.4 | Record: This is an explicit synchronization fix. The locally
verifiable symptom is `drm_WARN_ON` followed by early return when the PM
get fails. [Worker entry](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_job.c:1218) |

### Phase 2 — Diff and correctness

| Step | Record |
|---|---|
| 2.1 | Record: `git show --numstat` found six insertions and one
deletion in `drivers/accel/ivpu/ivpu_job.c`, all in
`ivpu_context_abort_work_fn()`. |
| 2.2 | Record: At entry, the worker previously went straight to
`pm_runtime_get_if_active()`. It now tries the read lock first and
returns on contention. At exit, a failed PM get goes directly to
`up_read()`. Every path after a successful get performs the PM put
before unlocking. [Upstream diff](https://cgit.freedesktop.org/drm-
tip/commit/?id=2c6be28cee1624b622d5dbd02f85c80bc7b8dbc5) |
| 2.3 | Record: This is a recovery-path race. The PM helper returns
`-EINVAL` when runtime PM is disabled. A worker that obtained its PM
reference earlier could also continue firmware or MMU operations as
reset entered its write-side section. [PM
implementation](/home/sasha/linux-cve/drivers/base/power/runtime.c:1232)
· [Worker operations](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_job.c:1221) |
| 2.4 | Record: The trylock is important. Reset can hold the write lock
while calling `flush_work(&vdev->context_abort_work)`. A blocking reader
there would make reset and the worker wait for each other. The patch
also has a precise limit. Reset disables PM **before** taking the write
lock and enables PM **after** releasing it. A PM warning remains
possible in those intervals. [Reset ordering](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_pm.c:126) · [Flush site](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_drv.c:520) |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | Record: Targeted `git blame`, `git show`, and `git merge-base
--is-ancestor` traced the separate abort work to `5bbccadaf33e` and its
PM warning to `7806bad76ac3`. Both first appeared in the v6.15 mainline
release and are ancestors of local `HEAD`. Reset-side PM disabling came
from `41a2d8286c90`, present by v6.14. |
| 3.2 | Record: There is no `Fixes:` trailer to follow. The history
above establishes the origins of the relevant code independently. |
| 3.3 | Record: The path-limited 20-commit logs include `9f6c63285737`,
which balanced PM puts on engine errors, and `72b782097e53`, which
separated timeout tracking. Local source inspection confirmed that the
worker still enters without the reset lock. |
| 3.4 | Record: The path-limited author search found this candidate as
Jozef Wludzik’s only matching IVPU commit through the candidate revision
and none through local `HEAD`. Local `MAINTAINERS` lists Karol Wachowski
and Andrzej Kacprowski for IVPU. Karol signed off the commit.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:8003) |
| 3.5 | Record: Path-limited history searches, symbol checks, and
comparison with the upstream parent found no missing prerequisite. The
entire local worker and both reset begin/complete helpers match their
upstream-parent counterparts byte for byte. |

### Phase 4 — Mailing-list evidence

| Step | Record |
|---|---|
| 4.1 | Record: Direct Lore retrieval failed with HTTP 503 in `b4`.
Retrying against the Lore mirror succeeded by exact patch ID. `b4 dig
-a` found one revision, v1. The thread contains the submission, Dawid’s
review, and Karol’s reply. Neither reply raised an objection or
nominated it for stable. [Original mail](https://lore-
kernel.gnuweeb.org/dri-
devel/20260914083006.892645-1-karol.wachowski@linux.intel.com/raw) ·
[Review](https://lore-kernel.gnuweeb.org/dri-
devel/c90719c7-ce9f-42f5-a182-82e00eaaeb31@linux.intel.com/raw) ·
[Maintainer reply](https://lore-kernel.gnuweeb.org/dri-
devel/ce048cc5-010b-4483-8b90-d1cf8e220875@linux.intel.com/raw) |
| 4.2 | Record: `b4 dig -w` and the raw headers confirmed that Karol
sent the patch to `dri-devel`, copying co-maintainer Andrzej Kacprowski,
reviewer Dawid Osuchowski, author Jozef Wludzik, Oded Gabbay, Jeff Hugo,
and Lizhi Hou. |
| 4.3 | Record: The `Link:` leads to the patch. A separate archive
search for the worker and PM helper found patch traffic. An independent
bug report, affected-user count, and hardware test remain unverified. |
| 4.4 | Record: The submission was a standalone `[PATCH]`. The
author/date archive search showed the nearby timeout and file-close
changes as separate submissions. |
| 4.5 | Record: The stable archive returned no exact-subject match.
Broader searches found the earlier runtime-suspend fix and an unrelated
release-diff match. I found no stable-specific technical objection or
nomination for this candidate. [Stable archive search](https://lore-kern
el.gnuweeb.org/stable/?q=s%3A%22Synchronize+context+abort+work+with+devi
ce+reset%22) |

### Phase 5 — Call paths

| Step | Record |
|---|---|
| 5.1 | Record: Both diff hunks modify `ivpu_context_abort_work_fn()`. |
| 5.2 | Record: Semcode was unavailable. `git grep` found the
`INIT_WORK` registration and three queueing sites: the MMU event IRQ
handler, firmware job-error handling, and the hardware-scheduling
timeout worker. The callback itself runs as workqueue work.
[Registration](/home/sasha/linux-cve/drivers/accel/ivpu/ivpu_drv.c:610)
· [MMU event](/home/sasha/linux-cve/drivers/accel/ivpu/ivpu_mmu.c:947) ·
[Job error](/home/sasha/linux-cve/drivers/accel/ivpu/ivpu_job.c:597) ·
[Timeout](/home/sasha/linux-cve/drivers/accel/ivpu/ivpu_pm.c:225) |
| 5.3 | Record: The worker aborts faulty contexts and discards MMU
events. Under hardware scheduling it also requests an engine reset and
resume, then signals and destroys affected jobs. Full device reset
independently walks all submitted jobs and signals their fences. [Abort
worker](/home/sasha/linux-cve/drivers/accel/ivpu/ivpu_job.c:1210) ·
[Fence signaling and reset cleanup](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_job.c:635) |
| 5.4 | Record: Both submission ioctls reach `ivpu_submit()` and
`ivpu_job_submit()`, which starts timeout detection. Separately, driver
recovery work and PCI reset callbacks enter the write-side reset path.
This establishes reachability during user workloads. An unprivileged
user’s ability to force the overlap was not verified. [Submit
ioctls](/home/sasha/linux-cve/drivers/accel/ivpu/ivpu_drv.c:392) · [Job
timeout setup](/home/sasha/linux-cve/drivers/accel/ivpu/ivpu_job.c:786)
· [PCI reset callbacks](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_pm.c:378) |
| 5.5 | Record: Searching IVPU’s other `reset_lock` users found that job
submission already takes the read side and device reset takes the write
side. The patch extends that existing locking scheme to abort work.
[Submission lock](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_job.c:943) |

### Phase 6 — Local applicability

| Step | Record |
|---|---|
| 6.1 | Record: `git describe HEAD` returned `v7.3.6` at `1a0388846138`.
The Makefile independently reports 7.3.6. The unguarded PM check is
present at local line 1218. [Makefile](/home/sasha/linux-cve/Makefile:2)
· [Affected line](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_job.c:1218) |
| 6.2 | Record: `git apply --check --verbose` accepted both hunks with
an offset of 86 lines and no edits. I applied the patch to a temporary
copy of the local driver and compiled `ivpu_job.o` against this
checkout’s prepared x86-64 build tree. The tracked checkout remained
clean. |
| 6.3 | Record: The local file history, targeted subject searches, and
direct source comparison found the earlier PM-reference protection. It
leaves device reset unsynchronized with the abort worker. |

### Phase 7 — Subsystem

| Step | Record |
|---|---|
| 7.1 | Record: **PERIPHERAL, platform-specific.**
`CONFIG_DRM_ACCEL_IVPU` selects the Intel NPU driver on supported x86-64
PCI systems. The checkout’s current build configuration has
`CONFIG_DRM_ACCEL` disabled. The verdict concerns users who enable this
driver in the v7.3.6 source tree. [Driver Kconfig](/home/sasha/linux-
cve/drivers/accel/ivpu/Kconfig:3) |
| 7.2 | Record: The last 20 path-limited IVPU commits show active
maintenance, including firmware validation, IRQ handling, and timeout
fixes. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | Record: The affected population is users of supported Intel NPUs
running IVPU. |
| 8.2 | Record: The trigger requires pending or running abort work to
overlap device recovery or PCI reset. The driver’s separate queueing and
reset paths establish that overlap is possible. Its field frequency is
unverified. |
| 8.3 | Record: **MEDIUM** for the verified failure mode. A worker
entering during the write-locked reset can hit the PM warning and
abandon its abort attempt. A worker already past the PM get can still be
processing the engine when reset starts. The evidence establishes
neither a system crash nor data loss. |
| 8.4 | Record: **Moderate benefit, low regression risk.** Reset already
aborts outstanding jobs, so skipping per-context work while reset owns
the lock is justified. If the worker gets the lock first, reset waits
for it, potentially including a firmware IPC wait. That cost is confined
to overlapping recovery paths. [Reset cleanup](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_pm.c:135) · [IPC wait](/home/sasha/linux-
cve/drivers/accel/ivpu/ivpu_ipc.c:252) |

### Phase 9 — Stable decision

**9.1 Record:** The local race, independent review, identical affected
code, clean application, and balanced exits favor backporting. The
limits are the PM transition windows outside the write lock and the
absence of on-device runtime validation. Neither undermines the
exclusion the patch provides while reset holds the lock.

**9.2 Record:** I checked the six requested criteria against the local
stable rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** The changed object compiled.
Seven tests of the actual patched worker with mocked kernel operations
passed: writer contention, disabled PM, inactive device, engine-reset
failure, software scheduling, engine-resume failure, and hardware-
scheduling success. These checked lock and PM-reference balance. No
hardware reset test was performed. |
| Real bug affecting users | **PASS.** An actual device-recovery path
can run the old worker into its PM warning. |
| Important issue | **PASS.** The change corrects conflicting fault-
recovery operations and a reachable kernel warning. Verified severity is
medium. |
| Small and contained | **PASS.** Six insertions and one deletion in one
function. |
| No new features or APIs | **PASS.** The patch reuses the driver’s
existing reset semaphore. |
| Applies to the local tree | **PASS.** Both hunks apply directly and
the patched object builds. |

**9.3 Record:** No exception category is needed. This qualifies as a
driver synchronization fix.

**9.4 Record:** The verified benefit during device recovery outweighs
the limited locking risk for v7.3.6.

**YES**

 drivers/accel/ivpu/ivpu_job.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 4689b8ab519d7..eb488e0cc4b8f 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -1215,9 +1215,12 @@ void ivpu_context_abort_work_fn(struct work_struct *work)
 	unsigned long ctx_id;
 	unsigned long id;
 
-	if (drm_WARN_ON(&vdev->drm, pm_runtime_get_if_active(vdev->drm.dev) <= 0))
+	if (!down_read_trylock(&vdev->pm->reset_lock))
 		return;
 
+	if (drm_WARN_ON(&vdev->drm, pm_runtime_get_if_active(vdev->drm.dev) <= 0))
+		goto unlock;
+
 	if (vdev->fw->sched_mode == VPU_SCHEDULING_MODE_HW)
 		if (reset_engine_and_mark_faulty_contexts(vdev))
 			goto runtime_put;
@@ -1258,4 +1261,6 @@ void ivpu_context_abort_work_fn(struct work_struct *work)
 
 runtime_put:
 	pm_runtime_put_autosuspend(vdev->drm.dev);
+unlock:
+	up_read(&vdev->pm->reset_lock);
 }
-- 
2.53.0

