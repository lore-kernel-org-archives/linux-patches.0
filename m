Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874100;
	b=C9eiV1HTZSS1HE1SPSHmzj0Cc1H5nVrGXAupGChHyxKIpLJkc+yOO+2eoRbyMzloOV9z
	 WOu6Jis3hdwNEEYTkYk8zoWZ48XXPJooJKL/Ync6bH2QGaUS/oL9zSrdBSxPi/dcFI6x4
	 FaPsBIz8mKaSiNHqL7e17+5ViVQtdLZRa1YEIhKW/ZOPGA8NrsMmVhYndVFD53NrNzgok
	 rjhzFcuoHZ0THcXEcKixvXCMZM5PTEJ+Fddbm1vBZ1bmU8o92HmC7pSbRCDs0L3Y5XfmU
	 x+1EIJIWc20gYLmMDrvPqpzwtaUilik4SxmKgagc+DONFl1+wSN/wtdHMViFz6EDi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xRnPZMNpyr84sWxg6+kyHrGZhIsAuKoRRmyhZaYlIz8=;
	b=utXewoso/xH43cOVkbL34VbXCSnU3rsrGsQ+/ell8B9HeDrmqBKFK6qd1+qf+atxVFKc
	 e5FngR3v2EyFVbMMpNoLWhMb56O22qtQ/IQxQo78fvyARjyfIrDXmX+m7tQTqobxpo5o/
	 OrKsIV70/j7QAt+H+aIbw9tzUFmRoszYpkQU1yhnWQdTVeyKBL6yw+pHmWJbKLIeV6z+H
	 KNaG7DRY4BLhZwlF/G/L/g3THK1eypfufzOu4RWRWYBdiITUfdS2oLxElMnKyHnujI15R
	 u96d8hF2tMwEgLTjMLvf8uzO0dlDRzdlOaqxq/EC0S81dd02U0tHDBh8YrD76vCEGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/bTw1x+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE5A60E4F58;
	Mon, 21 Dec 2026 17:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/bTw1x+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02FD21F000DD;
	Mon, 21 Dec 2026 17:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874100;
	bh=xRnPZMNpyr84sWxg6+kyHrGZhIsAuKoRRmyhZaYlIz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n/bTw1x+kYxmIYMO9H6Po7BvYTK+SrrOSEOBLdPcAoXifapNLmMQFjdlV2JEfOBCR
	 ss8xQ+rvqFg1bFfyBbVBRISpRO3E66gXSrgwX6jhNBuIWIKVnVVOgFjrLU7dz1cs6V
	 ScuoyUo9d+/5lqyH57plVg4hP1v1FUZi+2Q3TeYhbSXC04b/+OzemVJZOGIp/Surx8
	 zWVU4navIeFJhtgkZkqXADLRHL51/jN+NHmL0nCoC7tLdGBqnF+eMgQh/bk6JP8BMF
	 XqCJ7NEWg0lBup8tblkKJ74KHyTajjcn7PtgtfioQ61VOBtVtgOt4BU2IObwKuYb7r
	 WM9yHvQs01Waw==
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
Subject: [PATCH AUTOSEL 7.3] drm/msm/a3xx: Add hangcheck progress detection
Date: Mon, 21 Dec 2026 11:56:35 -0500
Message-ID: <20261221171316.1184659-480-sashal@kernel.org>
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

[ Upstream commit 2c6eb25fecd7198b0cf69cd8be055f145fac1023 ]

A3xx has no progress callback, so the hangcheck declares a lockup as soon
as a submit is still running when the timer expires, no matter whether
the CP is advancing. On A306 a piglit tex-miplevel-selection run is a
single submit of about 58k draws that takes 1.2-1.3 s to complete, and it
gets reset partway through on every run. With the hangcheck period raised
to 10 s the same runs pass without a hang.

Compare the CP IB1/IB2 base and remaining size between timer expirations,
like a6xx does. On A306 these move on every 20 ms sample while such a
submit executes and read zero when idle. The prefetch queues are small
(32 and 64 for IB1 and IB2), so buffered data does not hide progress for
long.

Assisted-by: LLM
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/757301/
Message-ID: <20260930-adreno-progress-v2-2-3882f0fcd7b4@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2c6eb25fecd7` to the checked-out Linux 7.3.6 tree.** On
Adreno A306, the driver repeatedly resets a working GPU during a valid
graphics submission. The local recovery path advances the fence past the
submission and retires it, so the false alarm loses work. The 18-line
patch gives hangcheck evidence that the command processor is advancing.
It applies cleanly, builds for ARM64, and preserves the existing limit
on recovery delays. [Local hangcheck](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_gpu.c:639) · [Recovery
path](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:537) ·
[Original A306 report](https://patchwork.freedesktop.org/patch/757301/)

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | Record: `drm/msm/a3xx`, action **Add**. The stated intent is to
distinguish a long-running submission from a GPU lockup. |
| 1.2 | Record: `Assisted-by: LLM` · `Signed-off-by: Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com>` · `Patchwork:
https://patchwork.freedesktop.org/patch/757301/` · `Message-ID:
<20260930-adreno-progress-v2-2-3882f0fcd7b4@oss.qualcomm.com>` ·
`Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>`. There are no
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`,
or stable `Cc` trailers. |
| 1.3 | Record: The author reports that Piglit’s `tex-miplevel-
selection` issues about 58,000 draws in one A306 submission taking
1.2–1.3 seconds. Every run reset partway through. Raising hangcheck to
10 seconds let the same runs pass. The indirect-buffer registers changed
at every 20 ms sample during execution and read zero at idle. The report
gives no affected kernel version or explicit post-patch Piglit result.
[Submission](https://patchwork.freedesktop.org/patch/757301/) |
| 1.4 | Record: The additive title describes a correctness fix. A
submission can make progress before it writes its completion fence. The
missing callback makes that progress invisible to hangcheck. [A3xx
submission code](/home/sasha/linux-
cve/drivers/gpu/drm/msm/adreno/a3xx_gpu.c:33) |

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 | Record: One file, `drivers/gpu/drm/msm/adreno/a3xx_gpu.c`,
**+18/−0**. The patch adds `a3xx_progress()` and one initializer in
`a3xx_gpu_funcs`. |
| 2.2 | Record: Hunk 1 reads the base and remaining size of each of the
two indirect buffers, compares all four fields with the ring’s previous
sample, then saves the current sample. Hunk 2 registers the callback.
This changes the timer path when work is outstanding and the completion
fence has stayed still. |
| 2.3 | Record: This is a false-positive hang diagnosis. A3xx writes the
fence after the draw commands, idle wait, and cache-flush event. With a
stationary fence, the callback now gives the timer a second way to
recognize useful work. [Fence emission](/home/sasha/linux-
cve/drivers/gpu/drm/msm/adreno/a3xx_gpu.c:58) |
| 2.4 | Record: All four fields of the existing `msm_cp_state` are
initialized. The callback performs four MMIO reads, a comparison, and a
per-ring state update. It adds no allocation, lock, or userspace
interface. An identical sample can still miss work within a long
command, and a changed sample can delay recognition of a genuine hang.
The common code caps extensions at three. [State
layout](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_ringbuffer.h:44) ·
[Retry policy](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:639)
|

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | Record: Blame and the introducing diff trace fence-based A3xx
recovery to `bd6f82d82894`, first included in v3.12. A306 support
arrived in `de558cd2ae2e`, first included in v4.2. The optional progress
hook arrived in `d73b1d02de08`, first included in v6.2, with an A6xx
implementation. Blame on the present A3xx table points to
`491fadb2b818`, which moved the table. These dates establish code
history; the first release to exhibit the exact Piglit failure is
unverified. |
| 3.2 | Record: No `Fixes` trailer to follow. Direct inspection and
ancestry checks confirmed that the initial hangcheck, A306 support, and
shared progress mechanism are all in local `HEAD`. |
| 3.3 | Record: Recent A3xx changes include the VBIF halt-mask fix
`bb27b9774221` and suspend handling `be0e82b8e0c9`. Neither supplies
hangcheck progress detection. The candidate belongs to a series with
independent A2xx and A5xx changes. |
| 3.4 | Record: Dmitry Baryshkov has recent MSM and Adreno
contributions, including both sibling patches. Local `MAINTAINERS` lists
him as a Qualcomm display maintainer and Rob Clark, the final signatory,
as the Adreno GPU maintainer. [Maintainer entries](/home/sasha/linux-
cve/MAINTAINERS:8278) |
| 3.5 | Record: The callback slot, per-ring state, retry policy, and
four register definitions all exist locally. Neither sibling introduces
a symbol used by A3xx. The candidate stands alone. |

### Phase 4 — Mailing list and external research

| Step | Record |
|---|---|
| 4.1 | Record: `b4 dig` matched the commit by patch ID. It found v1 on
September 27 and v2 on September 30. Both A3xx diffs have the same patch
ID as the commit. The v2 change was the addition of A2xx to the series.
I found no A3xx objection, NAK, stable nomination, or later revision in
the retrieved discussion. [A3xx
submission](https://lore.kernel.org/all/20260930-adreno-
progress-v2-2-3882f0fcd7b4@oss.qualcomm.com/) · [v2 cover
letter](https://lore.kernel.org/all/20260930-adreno-
progress-v2-0-3882f0fcd7b4@oss.qualcomm.com/) |
| 4.2 | Record: `b4 dig -w` confirmed recipients included Rob Clark,
Sean Paul, Konrad Dybcio, Akhil P Oommen, and the `linux-arm-msm`, `dri-
devel`, `freedreno`, and `linux-kernel` lists. Clark signed the commit.
The thread contains no independent A3xx review or test endorsement. |
| 4.3 | Record: The original submission and Patchwork contain the
author’s repeatable A306 measurements. Searching the archive by workload
and GPU returned the series. I found no separate A3xx bug report or
count of affected users. [Patchwork
report](https://patchwork.freedesktop.org/patch/757301/) |
| 4.4 | Record: A3xx is v2 patch 2/3. Patch 1 changes A2xx and patch 3
changes A5xx. The reply reporting persistent SDM660 hangs was on the
A5xx patch. It supplies no adverse A3xx test result. [A5xx
discussion](https://lore.kernel.org/all/41bbbfda-
de3c-4ecd-87f5-cc784fd6483a@mainlining.org/) |
| 4.5 | Record: Stable-list searches by subject and workload returned
HTTP 403/404 through the archive interfaces. A web search found no
corroborating result. Stable-specific discussion remains **unverified**
and carries no weight in the recommendation. |

### Phase 5 — Code semantics and reachability

| Step | Record |
|---|---|
| 5.1 | Record: `a3xx_progress()` is the only new function. Its only
registration is `.base.progress` in `a3xx_gpu_funcs`. |
| 5.2 | Record: `hangcheck_handler()` calls `made_progress()` when the
completed fence is unchanged and behind the last submitted fence.
`made_progress()` invokes the callback if the retry budget permits. A3xx
initializes one ring, and `adreno_active_ring()` returns ring zero.
[Hangcheck caller](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_gpu.c:654) · [Active
ring](/home/sasha/linux-cve/drivers/gpu/drm/msm/adreno/adreno_gpu.c:710)
|
| 5.3 | Record: `gpu_read()` uses `readl()` for each register.
`memcmp()` checks the snapshot, and assignment preserves it for the next
timer expiry. The ring starts zero-initialized. [MMIO
accessor](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.h:654) ·
[Ring allocation](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_ringbuffer.c:82) |
| 5.4 | Record: The ordinary `MSM_GEM_SUBMIT` ioctl queues a scheduler
job. `msm_job_run()` calls `msm_gpu_submit()`, which submits the
commands and arms hangcheck. The ioctl has `DRM_RENDER_ALLOW`, so an
unprivileged process with render-node access can reach this path. [Ioctl
registration](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_drv.c:804) ·
[Scheduler callback](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_ringbuffer.c:14) · [Timer
arming](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:829) |
| 5.5 | Record: Local A6xx code already compares the same four logical
quantities. It also adjusts for prefetched data. The A3xx hardware
initialization documents 32-byte and 64-byte queues for IB1 and IB2 on
the A306 path, consistent with the author’s sampling rationale. [A6xx
implementation](/home/sasha/linux-
cve/drivers/gpu/drm/msm/adreno/a6xx_gpu.c:2414) · [A3xx queue
setup](/home/sasha/linux-cve/drivers/gpu/drm/msm/adreno/a3xx_gpu.c:338)
|

### Phase 6 — Local applicability

| Step | Record |
|---|---|
| 6.1 | Record: `git describe HEAD` reports **v7.3.6**, commit
`1a0388846138e`, corroborated by the Makefile. Its A3xx function table
ends after `.get_rptr`, and its shared hangcheck returns false for a
missing progress callback. The faulty path exists here. [Local function
table](/home/sasha/linux-cve/drivers/gpu/drm/msm/adreno/a3xx_gpu.c:617)
|
| 6.2 | Record: Local `a3xx_gpu.c` and the candidate’s parent have the
identical blob `f672abd5e15e`. `git apply --check --index` passed. The
patched object built against this tree with ARM64 defconfig and
`CONFIG_DRM_MSM=m`. No backport adjustments are required. |
| 6.3 | Record: Path-limited history and direct inspection found no
equivalent A3xx fix. The shared progress support is present, but A3xx
currently leaves its callback empty. |

### Phase 7 — Subsystem context

| Step | Record |
|---|---|
| 7.1 | Record: **PERIPHERAL**, in the requested classification. The
changed table belongs to the Qualcomm Adreno A3xx GPU driver. All
entries in the local A3xx catalogue use that table. [A3xx
catalogue](/home/sasha/linux-
cve/drivers/gpu/drm/msm/adreno/a3xx_catalog.c:11) |
| 7.2 | Record: MSM is actively maintained. The 20 most recent local MSM
commits include GPU power-management, display, and A306-specific fixes.
The A3xx file history separately establishes the longstanding hangcheck
behavior. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | Record: The affected population is users of supported A3xx GPUs
with MSM DRM enabled. The reproduced hardware is A306. Broader A3xx
hardware testing is unverified. |
| 8.2 | Record: The trigger is a valid submission that remains
outstanding across a hangcheck observation while its completion fence
stays unchanged. The author saw it on every run of the named test. Its
frequency in other workloads is unknown. Ordinary render-node access
suffices. |
| 8.3 | Record: **HIGH for the affected workload.** A false diagnosis
can reset the GPU and retire the still-running submission. The author
observed interrupted graphics work. The evidence establishes a device-
level failure, with no reported system panic or security impact. [A3xx
reset](/home/sasha/linux-cve/drivers/gpu/drm/msm/adreno/a3xx_gpu.c:362)
· [Recovery and retirement](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_gpu.c:537) |
| 8.4 | Record: **High benefit on the reproduced workload, low
regression risk.** The existing policy halves the nominal 500 ms period
when a callback is installed and permits three progress extensions.
Timer scheduling rounds expiry upward, so those values are not exact
wall-clock deadlines. A stationary sample still sends a pending
submission to recovery. [Period and retry constants](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_gpu.h:237) · [Timer
setup](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:916) |

### Phase 9 — Stable rules and synthesis

**9.1 Record:** The case for backporting rests on a reproducible false
reset, measured hardware progress, the verified local recovery path, an
exact source match, a successful ARM64 build, and bounded retries. The
residual risks are delayed detection of a real hang and incomplete
coverage of work that leaves the sampled registers stationary. An end-
to-end patched A306 result, testing on other A3xx models, and stable-
list discussion remain unverified.

**9.2 Record:** Assessment against the requested criteria and the
checkout’s [stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | A306 measurements validate
the signal. A local test exercised the exact callback and retry logic
with simulated register reads. The patched ARM64 object compiled.
Hardware validation is limited as described above. |
| Fixes a real user-visible bug | **PASS** | A valid Piglit submission
reset on every reported run and completed with a longer timeout. |
| Important issue | **PASS** | Recovery resets the GPU and retires
legitimate work. |
| Small and contained | **PASS** | 18 additions, one driver file, two
hunks. |
| No new feature or API | **PASS** | Implements an existing internal
callback to correct recovery behavior. |
| Applies to this tree | **PASS** | Identical preimage, clean apply
check, successful target-object build. |

**9.3 Record:** No exception is needed. This qualifies as a driver
correctness fix under the ordinary stable rules.

**9.4 Record:** The verified loss of valid GPU work outweighs the
bounded change in hang-detection timing on this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream object by a path-limited subject search,
confirmed it is reachable from the `v7.4-rc1` mainline tag, and read its
complete message and trailers. |
| 2 | Inspected both diff hunks and `--numstat`, the local CP state
layout, all four XML register definitions, the A3xx fence emission, and
the shared timer and recovery branches. |
| 3 | Ran line-limited blame, inspected the originating commits, checked
release boundaries and local ancestry with `git merge-base --is-
ancestor`, and read path-limited file, subsystem, and author histories.
Checked maintainer roles against local `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, retrieved the v1 mailbox,
and read both revisions and their replies. The v1, v2, and committed
diffs share patch ID `d9ac33d724098665851547706fc16f7790c1522b`. Direct
web access failed for some archive URLs. `b4` recovered the thread, and
the Patchwork page and API 1.0 confirmed the submission. Direct and
list-filtered stable searches remained inconclusive. |
| 5 | Semcode was unavailable. Traced the ioctl, scheduler, submit,
timer, progress, and recovery calls in source. Checked render
permissions, MMIO access, zero-initialized ring storage, and sibling
implementations. A local test passed for a missing callback, zero state,
changes to each individual register, identical samples, and exhaustion
of the three-retry budget. |
| 6 | Checked the tag, Makefile, local file history, blob identity, and
`git apply --check --index`. An initial compile using stale in-tree
build products failed. A fresh isolated ARM64 build succeeded after
supplying the kernel build inputs. `file` identified the AArch64 object,
`nm` confirmed `a3xx_progress`, and the compiled source hash matched the
candidate. Tracked MSM sources still matched `HEAD`. |
| 7 | Inspected the A3xx catalogue, driver Kconfig and Makefile,
maintainer entries, and 20 recent path-limited MSM commits. |
| 8 | Cross-checked the author’s A306 observations against fence
emission, render access, recovery retirement, retry limits, and timer
rounding. No `/dev/dri` device was available for a local Piglit run. |
| 9 | Checked the local stable rules against the upstream diff, target
tree, build, and functional-test evidence. Neither presumed selection
status nor unverified mailing-list history entered the decision. |

**YES**

 drivers/gpu/drm/msm/adreno/a3xx_gpu.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a3xx_gpu.c b/drivers/gpu/drm/msm/adreno/a3xx_gpu.c
index f672abd5e15e4..160d302e16a3e 100644
--- a/drivers/gpu/drm/msm/adreno/a3xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a3xx_gpu.c
@@ -540,6 +540,23 @@ static u32 a3xx_get_rptr(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
 	return ring->memptrs->rptr;
 }
 
+static bool a3xx_progress(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
+{
+	struct msm_cp_state cp_state = {
+		.ib1_base = gpu_read(gpu, REG_AXXX_CP_IB1_BASE),
+		.ib2_base = gpu_read(gpu, REG_AXXX_CP_IB2_BASE),
+		.ib1_rem  = gpu_read(gpu, REG_AXXX_CP_IB1_BUFSZ),
+		.ib2_rem  = gpu_read(gpu, REG_AXXX_CP_IB2_BUFSZ),
+	};
+	bool progress;
+
+	progress = !!memcmp(&cp_state, &ring->last_cp_state, sizeof(cp_state));
+
+	ring->last_cp_state = cp_state;
+
+	return progress;
+}
+
 static struct msm_gpu *a3xx_gpu_init(struct drm_device *dev)
 {
 	struct a3xx_gpu *a3xx_gpu = NULL;
@@ -634,6 +651,7 @@ const struct adreno_gpu_funcs a3xx_gpu_funcs = {
 		.gpu_state_put = adreno_gpu_state_put,
 		.create_vm = adreno_create_vm,
 		.get_rptr = a3xx_get_rptr,
+		.progress = a3xx_progress,
 	},
 	.init = a3xx_gpu_init,
 };
-- 
2.53.0

