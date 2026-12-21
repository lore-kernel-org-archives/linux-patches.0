Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874363;
	b=GuRUpSza6dgil1tjoNipJ1LgwOwi6quBXd5Wz8IbNzvxT6XvGeZrAilPbxMVbjaB5fHC
	 CdVevVc+ZNAwwvEYHYpdiTMYAl1SyHw/zzKTrKBVcCJv/V4n3OhSEbsXYcce6+orI8jzb
	 e8+TGfYjUPmmcl0WhW08UETw4puVrqaA6pOi8qXANn9TRqPGEoi01mJLQpVWIlRtT7+z+
	 NIcxKUJAYySaTSlM5DHRLS/W0p8umgY4b/5R4qCirFpbPtLUm6Ryy/qIQPwvphtkXX8Tt
	 +uKlCR2VCgJX0oBR4GKZCdSfKfLBnrUsC5ZXtX4Lcfxtiie3hOMZjOseBBYUS/OQgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QuxQ9kNAMtQo9K3NOluTLcbRJnO0+G/YqiZx+38YJQw=;
	b=bu03FzXd9+Hys0K+cHBWzu8hNCuH5IO0JeYnCgVhGBn7KFVsSfMxX7ZwVQ7Y23QathTz
	 e/FiXEtkQ2u/HC6zQVuCUN8u5hpJmx2NeGRGOz1D8AIfu7y5Y0aZgjEYzt6O/b+79zWwf
	 DJzzejzDCRaxysI0C4sQ/f4QWJ+j6/lEsoi9l5nPd8+bu3nWJN8DpqEurU0M/ndgWXyUY
	 RrQURtXaE9NHm1HUTPLhQr3Sb0nKStnK5aClzmRL07n9syLPNsSf9lq7xCqzB2rPzzHZF
	 m6xuX3oQTD27EWo13MGsEaqVpOmLGPb6tyt73ckWWIMj1O0dRGV3DixmOl+Z4LCsgfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaxo+DUi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8483607BAA5;
	Mon, 21 Dec 2026 17:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaxo+DUi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 602DC1F000DA;
	Mon, 21 Dec 2026 17:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874362;
	bh=QuxQ9kNAMtQo9K3NOluTLcbRJnO0+G/YqiZx+38YJQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iaxo+DUiuLdXASBhaMFqBOKuSmTjocjw9nt+2jlI/byVH4UrQw6DODQb9qvccC49e
	 Lndkdlat1hyp+bKZ5Cbg78wGRp9r54xyktiyo8g20XnzIOmKzoDcjAe4u+IE/q0bKk
	 KhoUmI8CamkYw/wuYEIwhWXMaTiSQ2GBbsgatzgkrhMTW7CVqPWSd6LM3MnfV7vxOa
	 N1QOkG99tFsGfJl1YJgVeLG0A1fBMnhrjxFBLP0oNx2Wa26ZyeKwVDwWf4MqY41MKZ
	 ASzA0riigt6spBntVGr3PYl6mWAmuRPkDM7BCoy1mziqQupI3c/PbmiGqi8+qmM5Ys
	 0irZIfw3pl4cA==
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
Subject: [PATCH AUTOSEL 7.3] drm/msm/a2xx: Add hangcheck progress detection
Date: Mon, 21 Dec 2026 11:58:56 -0500
Message-ID: <20261221171316.1184659-621-sashal@kernel.org>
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

[ Upstream commit a43726b835b2b3779f87f8da773834dccc5b6754 ]

A2xx has no progress callback, so any submit still running when the
hangcheck timer expires is declared hung, no matter whether the CP is
advancing. A false lockup is particularly expensive here: a2xx recovery
is unreliable, and a second reset shortly after the first one leaves
a2xx_hw_init() failing for good, so everything submitted afterwards
fails as well.

Compare the CP IB1/IB2 base and remaining size between timer
expirations, like a6xx does.

Assisted-by: LLM
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/757299/
Message-ID: <20260930-adreno-progress-v2-1-3882f0fcd7b4@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a43726b835b2` to the checked-out Linux v7.3.6 tree
(`1a0388846138`).** A valid A2xx submission can still be executing when
its completion fence is sampled. The local driver treats an unchanged
fence as a GPU hang and can reset the GPU and retire that submission
before it finishes. The patch gives advancing work more time while
preserving the existing three-extension limit. It applies unchanged,
cross-compiles for ARM, and passed a test of the progress and retry
logic. Physical A2xx behavior was not independently tested. [Local
hangcheck handler](/home/sasha/linux-
cve/drivers/gpu/drm/msm/msm_gpu.c:654) · [Recovery
worker](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:461) ·
[Upstream submission](https://lore.kernel.org/all/20260930-adreno-
progress-v2-1-3882f0fcd7b4@oss.qualcomm.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/msm/a2xx`, verb `Add`. The claimed
  intent is to distinguish a long-running submission from a stalled
  Adreno command processor.
- **1.2 Record:** The complete trailers are `Assisted-by: LLM`, `Signed-
  off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>`,
  `Patchwork: https://patchwork.freedesktop.org/patch/757299/`,
  `Message-ID: <20260930-adreno-
  progress-v2-1-3882f0fcd7b4@oss.qualcomm.com>`, and `Signed-off-by: Rob
  Clark <robin.clark@oss.qualcomm.com>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or
  stable `Cc` trailers.
- **1.3 Record:** The author reports false resets on unfinished work and
  says a second reset in quick succession can leave `a2xx_hw_init()`
  failing on subsequent work. The message gives no affected release,
  A2xx workload, or crash trace. The local source confirms the false-
  reset path and the hardware-init error path. The persistence of the
  second-reset failure is the author’s observation. [Patchwork
  submission](https://patchwork.freedesktop.org/patch/757299/) · [A2xx
  recovery](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/adreno/a2xx_gpu.c:269) · [Adreno
  reinitialization](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/adreno/adreno_gpu.c:715)
- **1.4 Record:** Despite the additive subject, this fixes a correctness
  bug. A2xx emits its completion fence after the indirect buffers and a
  wait-for-idle command. An unchanged fence therefore cannot distinguish
  advancing work from a stall. [A2xx submission
  sequence](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/adreno/a2xx_gpu.c:13)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/gpu/drm/msm/adreno/a2xx_gpu.c`,
  **+18/−0**. The two hunks add `a2xx_progress()` and register it in
  `a2xx_gpu_funcs`.
- **2.2 Record:** The first hunk reads the base and remaining-size
  registers for both indirect-buffer levels, compares all four values
  with the previous per-ring sample, saves the new sample, and returns
  whether it changed. The second hunk connects that result to the
  existing hangcheck timer. Previously `made_progress()` returned false
  immediately for A2xx because the callback was absent. [Posted
  diff](https://patchwork.freedesktop.org/patch/757299/) · [Local
  callback handling](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gpu.c:639)
- **2.3 Record:** The bug is a false hang diagnosis. When a fence is
  unchanged and work is outstanding, a changed command-processor sample
  now earns an extension. An unchanged sample or an exhausted retry
  budget still permits recovery.
- **2.4 Record:** The change is surgical. All snapshot fields are
  initialized, the four register offsets already appear in the A2xx
  register-dump ranges, and the callback adds no allocation, lock, or
  hardware write. The timing change matters: registering the callback
  halves the nominal default period from 500 to 250 ms. Work that keeps
  the same four values can therefore still time out, while an initial
  sample differing from saved state can grant a stalled job an
  extension. The timer rounds expiry and the core caps progress
  extensions at three. [Register definitions](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/registers/adreno/adreno_common.xml:238) ·
  [Timer setup](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:916)
  · [Period and retry constants](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gpu.h:237)

### Phase 3 — Git history

- **3.1 Record:** `21af872cd8c69` introduced A2xx support in the v5.0
  development cycle. The hangcheck at that commit already diagnosed a
  hang from an unchanged, outstanding fence. `d73b1d02de085` added the
  optional progress mechanism in the v6.2 cycle and implemented it for
  A6xx. Blame attributes the current A2xx table layout to
  `491fadb2b818e`, a later move into the GPU catalogue. Both the
  original A2xx driver and the progress framework are ancestors of local
  `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. The driver
  introduction, the contemporary hangcheck code, and the later framework
  commit establish the history directly.
- **3.3 Record:** The recent A2xx file history includes the catalogue
  move, an A225 shader fix (`6a7b0a670ba4d`), and removal of obsolete
  performance infrastructure (`6477bd5ef0f69`). The candidate is patch 1
  of 3. Its sibling commits implement callbacks in other GPU drivers.
- **3.4 Record:** Dmitry Baryshkov is a regular MSM contributor and a
  listed Qualcomm display maintainer. The Adreno-specific entry lists
  Rob Clark as maintainer. Clark committed and signed the patch. His
  sign-off is distinct from a `Reviewed-by` or `Tested-by` statement.
  [Maintainer entries](/home/sasha/linux-cve/MAINTAINERS:8278)
- **3.5 Record:** The callback signature, `msm_cp_state`, per-ring
  storage, register definitions, and retry policy all exist in v7.3.6.
  The A3xx and A5xx patches supply no dependency. [Callback
  interface](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.h:89) ·
  [Snapshot and ring state](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_ringbuffer.h:43)

### Phase 4 — Mailing lists and external evidence

- **4.1 Record:** `b4 dig` matched the committed diff by exact patch ID.
  The September 27 v1 covered A3xx and A5xx. The September 30 v2 added
  A2xx as patch 1. V2 was the latest revision found. The retrieved
  thread contained no A2xx objection, review request, or stable
  nomination. [V1 cover](https://lore.kernel.org/all/20260927-adreno-
  progress-v1-0-f0bbbd6a4ac7@oss.qualcomm.com/) · [V2
  cover](https://lore.kernel.org/all/20260930-adreno-
  progress-v2-0-3882f0fcd7b4@oss.qualcomm.com/)
- **4.2 Record:** `b4 dig -w` confirmed recipients included Rob Clark,
  Sean Paul, Konrad Dybcio, Akhil P Oommen, and the `linux-arm-msm`,
  `dri-devel`, `freedreno`, and `linux-kernel` lists. The A2xx thread
  contains no independent test result. [Original
  message](https://lore.kernel.org/all/20260930-adreno-
  progress-v2-1-3882f0fcd7b4@oss.qualcomm.com/)
- **4.3 Record:** Searching for `a2xx_hw_init`, reset, and hangcheck
  found the author’s patch. I found no independent A2xx report,
  affected-user count, or hardware trace. The concrete rendering
  workload measured on A306 belongs to the A3xx patch. [A3xx
  report](https://lore.kernel.org/all/20260930-adreno-
  progress-v2-2-3882f0fcd7b4@oss.qualcomm.com/)
- **4.4 Record:** Patch 2 implements A3xx sampling. Patch 3 uses an
  additional performance counter on A5xx. The replies about continuing
  SDM660 hangs were attached to patch 3. Neither sibling is required to
  build or use the A2xx change. [Series
  thread](https://lore.kernel.org/all/20260930-adreno-
  progress-v2-0-3882f0fcd7b4@oss.qualcomm.com/)
- **4.5 Record:** Searches of the stable archive found no discussion
  specifically nominating or rejecting this A2xx change. This is a
  bounded search result and carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** `a2xx_progress()` is the only new function. The other
  change is the A2xx operations-table entry.
- **5.2 Record:** `made_progress()` is the sole caller through
  `gpu->funcs->progress`. It runs from `hangcheck_handler()` in timer
  context when the completed fence is unchanged and behind the submitted
  fence. A2xx initializes one ring, and `adreno_active_ring()` returns
  ring zero. [Hangcheck handler](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gpu.c:654) · [Active
  ring](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/adreno/adreno_gpu.c:710)
- **5.3 Record:** The callback calls `gpu_read()` four times and
  `memcmp()` once, then writes the snapshot into `ring->last_cp_state`.
  `gpu_read()` uses `readl()` on the GPU register mapping. The ring is
  zero-allocated. [MMIO accessor](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gpu.h:654) · [Ring
  allocation](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_ringbuffer.c:82)
- **5.4 Record:** Ordinary userspace submissions reach this path.
  `MSM_GEM_SUBMIT` allows render-node access. Its handler queues a DRM
  scheduler job, `msm_job_run()` calls `msm_gpu_submit()`, and that
  function submits to A2xx and arms the timer. The special privileged-
  submit flag is unnecessary. [Ioctl registration](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_drv.c:804) · [Scheduler
  callback](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_ringbuffer.c:14) · [Submit and timer
  arm](/home/sasha/linux-cve/drivers/gpu/drm/msm/msm_gpu.c:793)
- **5.5 Record:** Local A6xx uses the same per-ring comparison, with
  generation-specific handling for power collapse and prefetched
  commands. The A3xx sibling uses the same four registers as the
  candidate. [Local A6xx implementation](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/adreno/a6xx_gpu.c:2414) · [A3xx
  sibling](https://lore.kernel.org/all/20260930-adreno-
  progress-v2-2-3882f0fcd7b4@oss.qualcomm.com/)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, consistent
  with the Makefile. The A2xx operations table has no `.progress` entry,
  and the generic code still returns false for a missing callback. The
  bug is present. [Local A2xx table](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/adreno/a2xx_gpu.c:537)
- **6.2 Record:** **Clean apply.** The local target file and upstream
  parent have the identical blob `df4cded9143f8`. `git apply --check`
  passed. In an isolated source tree, the patched file matched upstream
  byte for byte and built as a 32-bit ARM object with
  `CONFIG_DRM_MSM=m`. `llvm-nm` confirmed the object contains
  `a2xx_progress`.
- **6.3 Record:** The scoped local history search and direct inspection
  found no equivalent A2xx fix. The existing A6xx callback is registered
  only in other operations tables.

### Phase 7 — Subsystem context

- **7.1 Record:** **Peripheral, hardware-specific.** The affected
  subsystem is the DRM/MSM Adreno A2xx GPU driver. The catalogue assigns
  this operations table to A200, its i.MX51 variant, A220, and A225.
  [A2xx catalogue](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/adreno/a2xx_catalog.c:12)
- **7.2 Record:** The Adreno subsystem is active. Its latest 20 local
  path-history entries include resume, runtime power management, and
  register-access fixes. The A2xx fence-only behavior predates that
  recent work.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are those running the MSM driver on a
  supported A2xx GPU. The change is confined to that hardware’s callback
  table.
- **8.2 Record:** The trigger is outstanding work whose completion fence
  remains unchanged at a hangcheck observation even though the command
  processor has advanced. A process with access to the render node can
  submit such work through the ordinary interface. Its frequency on
  deployed A2xx systems is unverified.
- **8.3 Record:** **High severity for affected GPU clients.** If the job
  is still outstanding when recovery runs, the worker advances its
  fence, resets the GPU, retires the presumed offending job, and replays
  the remaining jobs. This establishes a concrete consequence even
  without relying on the reported persistent failure after repeated
  resets. [Recovery worker](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/msm_gpu.c:461)
- **8.4 Record:** **High benefit for affected workloads, low backport
  risk.** The patch can prevent a valid job from being discarded. The
  main trade-off is the shorter sampling period for work that shows no
  change in the four observed registers. The existing retry cap bounds
  how long changing samples can postpone recovery.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the reachable false-
  reset path, loss of the presumed offending submission, existing
  bounded retry logic, identical source context, successful ARM
  compilation, and passing logic checks. The principal uncertainty is
  hardware coverage: A2xx register movement under real workloads, field
  frequency, and the persistent second-reset failure were not
  independently verified.
- **9.2 Record:** The six requested stable criteria are assessed below.
  [Local stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | ARM object build and executable
tests of the actual callback and retry logic passed. Hardware coverage
remains unverified. |
| Fixes a real user-visible bug | PASS | Normal render submissions can
be falsely reset and retired. |
| Fixes an important issue | PASS | A false GPU reset can interrupt
valid rendering work. |
| Small and contained | PASS | 18 additions in one hardware-specific
file. |
| No new feature or API | PASS | Implements an existing internal
watchdog callback. |
| Applies to the local tree | PASS | Identical preimage, clean apply,
successful target-object build. |

- **9.3 Record:** The ordinary hang/correctness rule applies. No device-
  ID, quirk, device-tree, build, or documentation exception is needed.
- **9.4 Record:** The verified loss of valid GPU work justifies taking
  the standalone patch for v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Used a path- and date-limited subject search to identify the
upstream object. `git show` confirmed the subject, body, author,
committer, and trailers. |
| 2 | Inspected both diff hunks and `--numstat`, the register XML, all
three A2xx dump tables, the state layout, and timer setup. Confirmed
+18/−0, four register reads, a halved nominal interval, and three
permitted extensions. |
| 3 | Ran targeted blame, file and author histories, function/subject
searches, `git show` on the driver and framework introductions, and
`merge-base --is-ancestor` checks against release boundaries and `HEAD`.
Verified the v5.0 and v6.2 history, catalogue move, and local
prerequisites. |
| 4 | Ran `b4 dig` in match, revision, recipient, and mbox modes. Read
both series and the eight-message v2 thread. Direct browser access
failed, but the lore mbox and Patchwork page were retrieved separately.
Scoped `lei` searches found the author’s report and no A2xx-specific
stable discussion. |
| 5 | Semcode was unavailable. Traced the ioctl, scheduler, submit,
timer, callback, and recovery paths with source searches and direct
reads. Compared A6xx and the A3xx sibling. |
| 6 | Checked the version, blobs, ancestry, local history, and clean
application. Built `a2xx_gpu.o` with LLVM and ARM `multi_v7_defconfig`.
`file`, `llvm-nm`, and a byte comparison verified the object
architecture, callback symbol, and patched source. The checkout’s driver
file remained unchanged. |
| 7 | Read `MAINTAINERS`, Kconfig, the A2xx catalogue, and the latest 20
Adreno history entries to verify ownership, hardware scope, and
activity. |
| 8 | Inspected fence publication and recovery ordering. Ran the actual
callback and `made_progress()` against mock register reads. The checks
passed for a missing callback, each register changing independently,
repeated identical samples, retry exhaustion, and retry reset. No A2xx
hardware was available. |
| 9 | Compared those results with the checked-out stable rules. The
verdict rests on the verified false-reset and job-retirement path,
independently of the unverified repeated-reset outcome. |

**YES**

 drivers/gpu/drm/msm/adreno/a2xx_gpu.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a2xx_gpu.c b/drivers/gpu/drm/msm/adreno/a2xx_gpu.c
index df4cded9143f8..59d2f1684e6a4 100644
--- a/drivers/gpu/drm/msm/adreno/a2xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a2xx_gpu.c
@@ -489,6 +489,23 @@ static u32 a2xx_get_rptr(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
 	return ring->memptrs->rptr;
 }
 
+static bool a2xx_progress(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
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
 static struct msm_gpu *a2xx_gpu_init(struct drm_device *dev)
 {
 	struct a2xx_gpu *a2xx_gpu = NULL;
@@ -553,6 +570,7 @@ const struct adreno_gpu_funcs a2xx_gpu_funcs = {
 		.gpu_state_put = adreno_gpu_state_put,
 		.create_vm = a2xx_create_vm,
 		.get_rptr = a2xx_get_rptr,
+		.progress = a2xx_progress,
 	},
 	.init = a2xx_gpu_init,
 };
-- 
2.53.0

