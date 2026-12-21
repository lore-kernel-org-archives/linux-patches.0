Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874022;
	b=B0a4yXGk/dzMu0bkzxioOJuNE/CL3yn5M0eYHBnKc2a9SMbTGHdGyuzARj5NdfiEoCtR
	 /OoAdcZVeHcOCK4Iih91UuDAteGzQAsUs4+noWXyqMCadk/9+jQ16A4w3HP+HuCuFJzmb
	 btqB/r5W3P48GDEQ7wkqDV3A7/8ZZzXuK7lMurwxcx+WUKlYXbbml21xONwxh3eVeIacP
	 26NV+qzuyiHGoKCXgZTmhrmc/lE5gtTZwneDMHy/9SqzGTOwgJUL9l81CVYt49HQ56WQC
	 cpiTgfdpYivFU4BhKIQRv1dJ8RL9fJTqPR3W5PNZF/SBlDAbGEKHf2/XyY15nmP2H9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sO1+DB2GIRrCfSymmv2s1peR24fwXQ1n90A7mCYq6aU=;
	b=n+EdQct2HxafsPO+TKtoqoVOLqMlOaUd8zLokUKfSNHdxcXMCW5nZb6ZYWBbhec+Y2K2
	 1U5kYHM9Kia6q5CQ2pyPePHHwuWU6AfhxgE4sGZJagtn5rMWL3fK4ZNWA1uCamNhM9ETe
	 iWF3RKnoYmSCf2+9t5zgLMAOdUjaJua4FD5iyTX3zzDRG38W0MvJUfSdJj/alaPLLzcmN
	 iOn2u8kvsGcoJdqHTur9esDBrPY21PAXMZv2lEHwNKUOy5n3CetL1+hWwHSrc7zW1BLo/
	 DJtMSzSrUn327k7qum19Hv5r29hYH4Y6jOFyDYINOWs7PsOWA5gA/fwQqOKioAAPTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyBo6bFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C3D608DAB4;
	Mon, 21 Dec 2026 17:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyBo6bFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630DD1F000DD;
	Mon, 21 Dec 2026 17:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874021;
	bh=sO1+DB2GIRrCfSymmv2s1peR24fwXQ1n90A7mCYq6aU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eyBo6bFEV6afT7GvIEXz6XplVxqGK/wZ1GGv70sVzQjUArW4tr6HCUzML9lw55OH+
	 F2qdJ0tvcWBgIo9XEfqCXl52hgCHKegxGuFCBAeyEIFAeNasksbSvqZJPy9HRPopqE
	 xkNiSys3TDqIkhzRwGv8y6hiJ8Ysf2L8E4F2bmJabpfA+pcywnpVxBLunupDKm78og
	 kQGXm/v4roL5ZLDwiM4gid1W/+xHm8QzNHNSCxB6sLBHBeEXKceYJsa7s0G/cJu0l2
	 RQ6upsL1oIZlBYNRLVtgHctd9EWFx7WxgFy2JM0xjN4cvDRHU3sqpfRv+Gys9k1/6H
	 qMMMnQLuAN3WQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	robdclark@gmail.com,
	quic_abhinavk@quicinc.com,
	dmitry.baryshkov@linaro.org,
	airlied@gmail.com,
	daniel@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/msm/a5xx: Add hangcheck progress detection
Date: Mon, 21 Dec 2026 11:55:51 -0500
Message-ID: <20261221171316.1184659-436-sashal@kernel.org>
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

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[ Upstream commit 65222fbe88896d7999b6c7dd779ecb52889ffd66 ]

A5xx has no progress callback, so any submit still running when the
hangcheck timer expires is declared hung, and long compute dispatches
such as KHR-GLES31.core.compute_shader.simple-compute-shared_context are
reset on A530 while still making progress.

Comparing the CP IB1/IB2 state, as a3xx and a6xx do, is not enough: during
a long dispatch the CP has fetched the whole IB and waits in one packet.
Also count ALU working cycles on SP performance counter 0, which Mesa
leaves to the kernel (and the kernel hasn't been using up to now).

Assisted-by: LLM
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/757302/
Message-ID: <20260930-adreno-progress-v2-3-3882f0fcd7b4@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `65222fbe88896` to the checked-out v7.3.6 tree
(`1a0388846138`).** A valid compute dispatch can keep the A530 shaders
busy while its completion fence and command-processor position stay
unchanged. The local driver treats that condition as a GPU lockup.
Recovery can reset the GPU and retire the unfinished submission. The
patch gives that work more time while preserving the existing three-
retry limit for a genuine hang. [Local hangcheck](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_gpu.c:639) · [Recovery
path](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:539) · [A530
report](https://patchwork.freedesktop.org/patch/757302/)

The patch applied without adjustment and the patched A5xx object
compiled for arm64. I also tested the callback and retry logic with
controlled register samples. The remaining validation gap is an A530
hardware run of the named test after the fix.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **`drm/msm/a5xx` · `Add`**. Supply the progress callback that
the MSM watchdog uses to distinguish ongoing GPU work from a lockup. |
| 1.2 | The complete trailers are `Assisted-by: LLM`, `Signed-off-by:
Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>`, `Patchwork:
https://patchwork.freedesktop.org/patch/757302/`, `Message-ID:
<20260930-adreno-progress-v2-3-3882f0fcd7b4@oss.qualcomm.com>`, and
`Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>`. There is no
reporter, tester, reviewer, acknowledgment, `Fixes`, `Link`, or stable
Cc trailer. |
| 1.3 | The author identifies a specific failure on A530 in `KHR-
GLES31.core.compute_shader.simple-compute-shared_context`. The command
processor has fetched the indirect buffer and waits in one packet while
the shaders execute. A fence or command-position check alone misses that
work. The message gives no affected kernel version, stack trace, or
post-fix test result. [Original
submission](https://patchwork.freedesktop.org/patch/757302/) |
| 1.4 | This is a correctness fix despite the verb “Add.” The missing
callback has an observable consequence on an existing workload, and the
local recovery path confirms how that submission can be lost. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `drivers/gpu/drm/msm/adreno/a5xx_gpu.c` gains 27 lines and
`a5xx_gpu.h` gains 2. There are no removals. The four hunks touch one
existing function, add one function, register it in the operations
table, and extend one private structure. |
| 2.2 | **Initialization:** `a5xx_hw_init()` programs shader processor
counter 0 (SP0) to count ALU working cycles. **Timer sampling:** the new
`a5xx_progress()` reads the two indirect-buffer bases, their remaining
sizes, and SP0. It compares them with the previous samples and saves the
new values. **Dispatch:** `a5xx_gpu_funcs.base.progress` supplies the
callback to the existing watchdog. **Storage:** `struct a5xx_gpu` gains
`last_alu_cycles`; the command-processor sample already has per-ring
storage. |
| 2.3 | **Watchdog logic error.** An unchanged completion fence with
work outstanding currently suffices to queue recovery on A5xx. With the
fix, movement in either the command stream or the shader counter permits
another interval, subject to the retry cap. [Local decision
point](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:654) |
| 2.4 | The implementation is small and uses the registers defined for
A5xx. Mesa reserves SP0, including in its older A5xx counter table. The
material risk is that shader activity can also occur in a job that will
never finish. The common watchdog limits the resulting delay. [A5xx
register definitions](/home/sasha/linux-
cve/drivers/gpu/drm/msm/registers/adreno/a5xx.xml:1269) · [Mesa counter
table](https://gitlab.freedesktop.org/mesa/mesa/-/blob/mesa-
24.3.0/src/freedreno/perfcntrs/fd5_perfcntr.c#L329) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | `b5f103ab98c77` introduced A5xx support. At that revision the
common watchdog already recovered on a stationary outstanding fence. The
driver first appeared in v4.10, whose device table includes A530. Blame
attributes the current missing-callback fallback to `d73b1d02de085`,
which introduced optional progress detection in v6.2. The later
operations-table move, `491fadb2b818e`, did not introduce the failure. |
| 3.2 | There is no `Fixes:` target. I checked the original driver and
watchdog history directly. `d73b1d02de085` explicitly records that an
earlier A5xx implementation was dropped over concerns about command-
processor buffering. Its tested-by trailer applies to that earlier
framework change. |
| 3.3 | Recent local A5xx history includes `20f4f677801cc`, which guards
GPMU register reads. Upstream, this candidate is patch 3/3 alongside
`a43726b835b2b` for A2xx and `2c6eb25fecd71` for A3xx. Each sibling
changes only its own GPU source file. |
| 3.4 | Dmitry Baryshkov is a regular Adreno contributor, including the
local A5xx GPMU fix and the two sibling progress callbacks. The checkout
lists Rob Clark, the final signatory, as Adreno GPU maintainer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:8278) |
| 3.5 | The common callback, `struct msm_cp_state`, per-ring snapshot,
bounded retries, MMIO helpers, and A5xx register definitions are present
in v7.3.6. The candidate builds independently of the A2xx and A3xx
changes. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. I found v1 and v2.
The A5xx diff has the same patch ID in both and in the commit. No A5xx
NAK, requested change, or stable nomination appeared in the retrieved
thread. [v1 submission](https://lore.kernel.org/r/20260927-adreno-
progress-v1-2-f0bbbd6a4ac7@oss.qualcomm.com) · [v2
discussion](https://patchwork.freedesktop.org/patch/757302/) |
| 4.2 | `b4 dig -w` confirmed that Rob Clark and listed Adreno reviewers
Sean Paul, Konrad Dybcio, and Akhil P Oommen received the patch, along
with `linux-arm-msm`, `dri-devel`, `freedreno`, and `linux-kernel`. The
commit records Clark’s sign-off. Recipient status alone supplies no
review or testing endorsement. |
| 4.3 | The A530 evidence comes from the author’s named workload.
Searching for the workload and A530 returned the two patch revisions.
One other person, Nickolay Goppen, reported continuing SDM660 hangs and
said he thought they were unrelated. The author directed that issue to
Mesa and identified a separate GPMU fix. The exchange supplies no
independent post-fix A530 result or affected-user count. [Discussion](ht
tps://patchwork.freedesktop.org/patch/757302/#comment_1398303) ·
[Separate GPMU fix](https://patchwork.freedesktop.org/series/174541/) |
| 4.4 | The v2 cover letter identifies the series change as adding an
A2xx patch. The identical A5xx patch IDs and disjoint sibling diffs
confirm that patch 3 can be taken alone. [v2 cover
letter](https://lore.kernel.org/r/20260930-adreno-
progress-v2-0-3882f0fcd7b4@oss.qualcomm.com) |
| 4.5 | Direct stable-archive queries returned HTTP 403. A stable-list
mirror returned the older generic watchdog patch, and a second archive
returned no exact-subject match. I found no candidate-specific technical
objection or nomination in those results. Archive coverage is
incomplete. [Stable archive mirror
search](https://yhbt.net/lore/stable/?q=a5xx+hangcheck) |

### Phase 5 — Call paths and semantics

| Step | Record: |
|---|---|
| 5.1 | The executable changes are in `a5xx_hw_init()` and the new
`a5xx_progress()`. The adjacent `a5xx_get_rptr()` is unchanged. |
| 5.2 | `msm_gpu_hw_init()` invokes the hardware-init operation. The
hangcheck timer calls `hangcheck_handler()`, obtains the active ring,
and calls `made_progress()` when the fence is outstanding and unchanged.
That helper is the caller of the new callback. [Hardware-init
dispatch](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:160) ·
[Timer path](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:639) |
| 5.3 | The initialization hunk adds one `gpu_write()`. The callback
uses `gpu_read64()`, `gpu_read()`, and `memcmp()`, then stores the two
snapshots. The register map confirms adjacent low/high halves for both
buffer bases and SP0. There is no allocation or lock acquisition in the
added callback. |
| 5.4 | The ordinary `MSM_GEM_SUBMIT` render ioctl queues a scheduler
job. `msm_job_run()` calls `msm_gpu_submit()`, which submits the work
and arms the timer. If recovery runs while the submission is still
pending, it advances the active ring’s fence, calls `a5xx_recover()` to
reset the GPU, and retires the presumed hung job. [Render
ioctl](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_drv.c:804) ·
[Scheduler](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_ringbuffer.c:14) ·
[Submission](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:793) ·
[A5xx reset](/home/sasha/linux-
cve/drivers/gpu/drm/msm/adreno/a5xx_gpu.c:1011) |
| 5.5 | Local A6xx code already compares per-ring command-processor
snapshots and accounts for prefetched data. The upstream A2xx and A3xx
siblings also sample command state. A5xx adds the shader signal needed
for the reported single-packet wait. [A6xx
implementation](/home/sasha/linux-
cve/drivers/gpu/drm/msm/adreno/a6xx_gpu.c:2414) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, consistent with the
Makefile. Its A530 catalog entry selects `a5xx_gpu_funcs`, which omits
`.progress`. Its common watchdog returns false for that missing
callback. The failure mechanism is present. [A530 catalog
entry](/home/sasha/linux-
cve/drivers/gpu/drm/msm/adreno/a5xx_catalog.c:116) · [A5xx
operations](/home/sasha/linux-
cve/drivers/gpu/drm/msm/adreno/a5xx_gpu.c:1822) |
| 6.2 | **Clean apply.** Both target files have identical Git blob IDs
at local HEAD and at the candidate’s parent. `git apply --check` passed.
An isolated application compiled for arm64 with `CONFIG_DRM_MSM=m`, and
the resulting object contains `a5xx_progress`. |
| 6.3 | The local history and operations table show the common framework
and hardware fault detection, with no equivalent A5xx software progress
check. The separate GPMU guard discussed in review is present locally. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT, driver-specific.** The change affects Qualcomm
Adreno A5xx GPU submission and recovery. The register programming and
callback registration are confined to that GPU family. |
| 7.2 | The latest 20 local MSM changes include fixes in A5xx, A6xx,
A8xx, and display code. The subsystem is active, while the fence-only
behavior on A5xx dates to the original driver. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users of the MSM driver on A5xx
hardware. A530 is the model with a documented example. Incidence on
other A5xx models is unverified. |
| 8.2 | The trigger is an outstanding submission that continues
executing across a hangcheck sample without advancing the completion
fence. An ordinary process with render-node access can submit this work.
The evidence identifies a conformance workload but gives no frequency
estimate for general use. |
| 8.3 | **HIGH for the affected workload.** Recovery can discard valid
GPU work and reset the device. The worker rechecks whether the
submission is pending before acting. The documented failure is a GPU
reset during computation. [Recovery worker](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_gpu.c:480) |
| 8.4 | **High benefit for affected jobs, low regression risk.** SP0 is
reserved and the common watchdog still recovers after three progress
extensions with the same fence. Registering the callback also changes
the nominal default sampling period from 500 ms to 250 ms. The retry cap
limits the delay if shader activity persists during a genuine hang.
[Watchdog constants](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_gpu.h:237) · [Timer
initialization](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:916)
|

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The named A530 failure, verified local recovery path,
reserved counter, bounded retries, and clean arm64 build support
backporting. The trade-off is a possible delay in recovering a genuinely
stuck but active shader. Unresolved items are physical A530 post-fix
validation, incidence across other A5xx models, and complete stable-list
coverage.

**9.2 Record:** I applied the requested criteria against the local
stable rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The patched object compiled.
A controlled-register test of the actual callback and common retry
helper passed for stationary samples, shader-only activity, command-only
movement, and retry exhaustion. Hardware validation remains open. |
| Fixes a real user-visible bug | **PASS** | The author identifies the
A530 dispatch that resets. The local code explains the recovery decision
and loss of unfinished work. |
| Fixes an important issue | **PASS** | A valid GPU submission can be
retired during a device reset. |
| Small and contained | **PASS** | 29 additions across two A5xx files.
The standard diff is 65 lines including context and headers. |
| No new feature or public API | **PASS** | Implements an existing
internal watchdog hook. The ioctl, UAPI, and configuration interfaces
are unchanged. |
| Applies to the local tree | **PASS** | Identical preimage blobs,
successful apply check, and successful arm64 object build. |

**9.3 Record:** No exception is needed. The patch qualifies as a driver
correctness fix under the ordinary stable rules.

**9.4 Record:** The concrete cost of incorrectly resetting a working GPU
outweighs the bounded delay this patch can introduce in genuine-hang
recovery.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `git describe HEAD`, the Makefile version, and HEAD SHA.
Located the candidate by path-limited subject search and read its
complete commit message and trailers. The project-specific memory
directory was absent. |
| 2 | Read every hunk with `git show --numstat --patch`, counted the
standard diff, and checked the A5xx XML register definitions, the local
SP reservation, and Mesa’s current and older counter tables. |
| 3 | Ran line-range `git blame` on the A5xx source, private header, and
common watchdog. Inspected original commits, historical A530
registration, release-tag ancestry, path-limited file and author logs,
the sibling diffs, and `MAINTAINERS`. Confirmed the framework is an
ancestor of HEAD. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Compared v1,
v2, and Git patch IDs. Read the saved thread, v1 mailbox, Patchwork
comments, and separate GPMU series. Direct web fetches and some `b4`
lookups failed with access or server errors. The mailbox, Patchwork, and
mirror searches supplied the evidence reported above. |
| 5 | Semcode was unavailable. Used path-limited `git grep` and source
reads to trace render ioctl, scheduler, hardware initialization, GPU
submit, timer, active-ring selection, recovery, and reset. Compared
sibling implementations. |
| 6 | Compared the candidate parent and HEAD blobs, searched local
history for equivalent fixes, ran `git apply --check`, and applied the
patch to isolated source files. Built `a5xx_gpu.o` with arm64 defconfig
and confirmed the new symbol with `nm`. The working-tree driver files
remained clean. |
| 7 | Read MSM Kconfig, its Makefile, the A5xx catalog, the Adreno
maintainer entry, and the last 20 local MSM changes. |
| 8 | Checked render-node permissions, pending-submit recheck, fence
advancement, reset, retirement, timer period, and retry limit. Compiled
and ran the callback and common helper with controlled register inputs,
including the missing-hook baseline. All assertions passed. No A530 was
available for runtime testing. |
| 9 | Compared the findings with `Documentation/process/stable-kernel-
rules.rst`. The decision rests on the reported A530 failure, verified
local code, and bounded behavior of the fix. |

**YES**

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 27 +++++++++++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a5xx_gpu.h |  2 ++
 2 files changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 3974aaf6fd33f..16c7335c4b1f8 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -748,6 +748,9 @@ static int a5xx_hw_init(struct msm_gpu *gpu)
 	/* Select RBBM0 to countable 6 to get the busy status for devfreq */
 	gpu_write(gpu, REG_A5XX_RBBM_PERFCTR_RBBM_SEL_0, 6);
 
+	/* Select SP0 to count ALU cycles for hangcheck progress detection */
+	gpu_write(gpu, REG_A5XX_SP_PERFCTR_SP_SEL_0, PERF_SP_ALU_WORKING_CYCLES);
+
 	/* Increase VFD cache access so LRZ and other data gets evicted less */
 	gpu_write(gpu, REG_A5XX_UCHE_CACHE_WAYS, 0x02);
 
@@ -1730,6 +1733,29 @@ static uint32_t a5xx_get_rptr(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
 	return ring->memptrs->rptr = gpu_read(gpu, REG_A5XX_CP_RB_RPTR);
 }
 
+static bool a5xx_progress(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
+{
+	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	struct a5xx_gpu *a5xx_gpu = to_a5xx_gpu(adreno_gpu);
+	struct msm_cp_state cp_state = {
+		.ib1_base = gpu_read64(gpu, REG_A5XX_CP_IB1_BASE),
+		.ib2_base = gpu_read64(gpu, REG_A5XX_CP_IB2_BASE),
+		.ib1_rem  = gpu_read(gpu, REG_A5XX_CP_IB1_BUFSZ),
+		.ib2_rem  = gpu_read(gpu, REG_A5XX_CP_IB2_BUFSZ),
+	};
+	u64 alu_cycles = gpu_read64(gpu, REG_A5XX_RBBM_PERFCTR_SP_0_LO);
+	bool progress;
+
+	/* The CP can stall on one packet while shaders keep running */
+	progress = !!memcmp(&cp_state, &ring->last_cp_state, sizeof(cp_state)) ||
+		   alu_cycles != a5xx_gpu->last_alu_cycles;
+
+	ring->last_cp_state = cp_state;
+	a5xx_gpu->last_alu_cycles = alu_cycles;
+
+	return progress;
+}
+
 static void check_speed_bin(struct device *dev)
 {
 	struct nvmem_cell *cell;
@@ -1843,6 +1869,7 @@ const struct adreno_gpu_funcs a5xx_gpu_funcs = {
 		.gpu_state_put = a5xx_gpu_state_put,
 		.create_vm = adreno_create_vm,
 		.get_rptr = a5xx_get_rptr,
+		.progress = a5xx_progress,
 	},
 	.init = a5xx_gpu_init,
 	.get_timestamp = a5xx_get_timestamp,
diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.h b/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
index 407bb950d3502..fb05f1ca3e81a 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
@@ -36,6 +36,8 @@ struct a5xx_gpu {
 	uint64_t preempt_iova[MSM_GPU_MAX_RINGS];
 	uint32_t last_seqno[MSM_GPU_MAX_RINGS];
 
+	uint64_t last_alu_cycles;
+
 	atomic_t preempt_state;
 	spinlock_t preempt_start_lock;
 	struct timer_list preempt_timer;
-- 
2.53.0

