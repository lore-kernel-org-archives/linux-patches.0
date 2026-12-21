Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875152;
	b=cfuMzxslhdgVbjQ9gS63TmtAvJWAGKUmiLyKejERC4nmW37AtcxJBc0TaXGq/l/x9a21
	 jwzHr7v3Q129ynI/MHUPRefFmcAk4PvUlluzZozvBD0FiHP0eT/6jXaR5UlD3ZYocgJZL
	 dzBBe9SxezLjoy8p3eNsrdoyr8fbNbm1f3ST7Qxjpm8+AszG2oYm7OR7KCWod61V8X0ku
	 AuOIe7wyelvkpGPOCWR6gbfa3xDhKWkch1UEieSGv4D1HxhzOxNLwPYpn8maRba6kcx7E
	 ZMgBDCn3TKJplrdJ5bPnECwhwAVhXX0LDUBEyjP4FvIp2nR/+vrRcb6OyW0E4M0yh/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cKJ3tOEmABGkyP166VWihxtLB9QK530qwvilXF9cWPM=;
	b=0e9IYah5bhMO5a3/xzdzWqdZv2qEu+fT3g64hjXq73Eh6v0PC5i4vrBongUmBa5nWSDh
	 3wJMG9zZsIpbrPGw267D1qEs/hOXCPgFs1LNnVQcUf79ond4TbiPu+bFgmz54OApsu+Z5
	 zqxT6WMx8JQDqRYhD4dtivCG8ceZgebf4zhkvC8H2QrDtNf0Jh7A4wZ1I3mIgkKXPuVGx
	 iR/zcwHqeFXV+xHb2Gakl1lJWxX8zIH3EFkxVUjBn9lc0bTpqa4fhYn8LOb6uee/Z4N4W
	 Zq87XmXGwhI7PHCuLQC05ZkoBRsTzCkYsb2ohQ5n470lX4akYSubq5j3/QRJb33cBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5I1GfsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8576C608A220;
	Mon, 21 Dec 2026 17:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5I1GfsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 660A21F000DD;
	Mon, 21 Dec 2026 17:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875152;
	bh=cKJ3tOEmABGkyP166VWihxtLB9QK530qwvilXF9cWPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E5I1GfsDw20K1SVl8gTO3GiOzTvAIhAnjzkc2XgGoFXrENaYTkuJQE+o8/LS6UCet
	 NRCB94M1gGAwruEb6wfW/kpkTZ5TMA2kK7x9YgWkVbIPSIaGcrMz6Uos7BKs0os2Hh
	 BywFLziuoV3iQVH64xXjwpC6LgzRbnMQfD6WnIajUpFeTqFlNPK5hZLT0xeXUwlwdP
	 hT2Gh+ZlY05K8d0jYa+WnhvLMjB3R5I28PGWCG65vWAPKgTRoUWf6+OKx4stBLQMCJ
	 nwDhjB2lAX2psgw1TvKZBTE5thAC/fg48d7ExA1b0G4mFjkBIcYSm9FA4vqYbEWYDQ
	 hmwrsOF/M+NBw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Slavin Liu <bolin.liu@seu.edu.cn>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] dmaengine: fsl-edma: check channel acquisition before use
Date: Mon, 21 Dec 2026 12:06:25 -0500
Message-ID: <20261221171316.1184659-1070-sashal@kernel.org>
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

From: Slavin Liu <bolin.liu@seu.edu.cn>

[ Upstream commit bfd958664fccd794377a8adb74b492498c824643 ]

dma_get_slave_channel() can return NULL when acquiring a channel fails,
for example if fsl_edma_alloc_chan_resources() cannot request an IRQ.
fsl_edma3_xlate() dereferences that return value to update privatecnt.

Acquire and check the channel before publishing its source ID and
request parameters. A NULL-only check after the existing source-ID
assignment would leave the failed request marked as in use, causing
fsl_edma_srcid_in_use() to reject a subsequent request for that source.
The channel resource-allocation callback does not consume these request
parameters, so set them only after acquisition succeeds. The existing
scoped mutex release and successful-channel return are preserved.

Detected by static analysis and reviewed with AI-assisted source auditing.

Assisted-by: LLM
Signed-off-by: Slavin Liu <bolin.liu@seu.edu.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260911060902.94153-1-bolin.liu@seu.edu.cn
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bfd958664fcc` to the checked-out v7.3.6 tree.** A failed IRQ
request can make `dma_get_slave_channel()` return NULL, which this
tree’s eDMA driver immediately dereferences. The patch handles that
failure before recording the channel as in use, so a later request for
the same source can succeed. It applies cleanly, compiles for ARM64, and
passed a focused failure-and-retry test.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `dmaengine: fsl-edma`. Action `check`. The
  stated intent is to verify channel acquisition before using the
  result.
- **1.2 Record:** The committed trailers are `Assisted-by: LLM`,
  `Signed-off-by: Slavin Liu <bolin.liu@seu.edu.cn>`, `Reviewed-by:
  Frank Li <Frank.Li@nxp.com>`, `Link:
  https://patch.msgid.link/20260911060902.94153-1-bolin.liu@seu.edu.cn`,
  and `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. The commit has no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailer. The original submission does identify the introducing commit.
  [Original submission](https://patch.msgid.link/20260911060902.94153-1-
  bolin.liu@seu.edu.cn)
- **1.3 Record:** The author identifies an IRQ allocation failure as a
  concrete path to a NULL dereference at `chan->device->privatecnt++`.
  The message also explains why the acquisition must precede the source-
  ID assignment. Static analysis found the defect. The message supplies
  no crash trace, affected-version range, or hardware test result.
- **1.4 Record:** This is an explicit correctness fix. The less obvious
  part is preserving retry behavior after the immediate crash is fixed.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/dma/fsl-edma-main.c`, with four
  lines added and one removed. The single hunk changes only
  `fsl_edma3_xlate()`.
- **2.2 Record:** Previously, the translator selected a channel, wrote
  five request fields, acquired the channel, and dereferenced the result
  unconditionally. The patch first acquires the selected channel and
  returns NULL on failure. On success it writes the same five fields,
  increments `privatecnt`, and returns the acquired channel. [Local
  translator](/home/sasha/linux-cve/drivers/dma/fsl-edma-main.c:294)
- **2.3 Record:** The primary bug is a NULL pointer dereference. The
  ordering also matters because `fsl_edma_srcid_in_use()` checks every
  channel for a matching **nonzero** source ID. A NULL check placed
  after the assignment would allow a failed request to block its own
  retry. [Source-ID check](/home/sasha/linux-cve/drivers/dma/fsl-edma-
  main.c:235)
- **2.4 Record:** The allocation callback uses the channel clock,
  descriptor pool, and IRQ information. It consumes none of the five
  deferred fields. The existing scoped mutex covers the new return. The
  principal limitation is that a failed acquisition ends this
  translation attempt, even on hardware that could offer another
  channel. [Allocation callback](/home/sasha/linux-cve/drivers/dma/fsl-
  edma-common.c:842)

### Phase 3 — Git history

- **3.1 Record:** Blame assigns the current dereference to
  `2e7b5cf72e51`, but its parent already contained the same unchecked
  operation. Inspecting `72f5801a4e2b` showed that it introduced
  `fsl_edma3_xlate()` with the dereference. Ancestry checks place its
  first mainline release at v6.6 and confirm it is in local `HEAD`.
- **3.2 Record:** The committed message has no `Fixes` trailer. The
  original RFC names `72f5801a4e2b` (“dmaengine: fsl-edma: integrate v3
  support”), consistent with the introducing diff. Later local changes
  added duplicate-source detection (`9542961494bf`) and moved the
  source-ID write ahead of acquisition (`2e7b5cf72e51`). Both are
  ancestors of this checkout.
- **3.3 Record:** The file history also contains `3fa53518ad41`, an
  earlier channel-selection fix, and `90d21f6e57a8`, the scoped-mutex
  conversion. Both are present. The candidate is a standalone change.
- **3.4 Record:** The path-limited author search found no earlier Slavin
  Liu commit under `drivers/dma/` in local `HEAD`. The relevant driver
  maintainer is Frank Li, who reviewed this patch and authored the
  original translator. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:10394)
- **3.5 Record:** No prerequisite backport is needed. The helper,
  source-ID check, selection logic, and mutex guard are present. The
  local driver blob matches the candidate’s parent blob exactly.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the RFC by patch ID. It found one
  revision, v1. Frank Li suggested removing the RFC label and including
  Joy Zou, who had changed this logic. He then gave `Reviewed-by`. The
  five-message thread contains no human NAK or stable nomination.
  [Initial
  review](https://lore.kernel.org/r/aqQWpnGmv1NxUGcr@SMW015318/) ·
  [Final review](https://lore.kernel.org/r/aqgZmtQwpZoxuTzd@lizhi-
  Precision-Tower-5810/)
- **4.2 Record:** Original recipients included Frank Li, DMAengine
  maintainer Vinod Koul, and the `imx`, `dmaengine`, and `linux-kernel`
  lists. Vinod confirmed mainline application. [Maintainer reply](https:
  //lore.kernel.org/r/178949379263.248239.2249782721178774310.b4-
  ty@kernel.org/)
- **4.3 Record:** The targeted bug-report search returned this patch
  thread. It yielded no independent crash report, hardware reproduction,
  or affected-user count. An automated reviewer asked whether
  multiplexed allocation should try another channel and flagged pre-
  existing concerns about `privatecnt`, legacy-translator cleanup, free-
  time state updates, and pool allocation. The thread did not establish
  those other concerns as consequences of this patch. [Automated review]
  (https://lore.kernel.org/r/20260911062609.D49AE1F00893@smtp.kernel.org
  /)
- **4.4 Record:** `b4 dig -a`, the author/subject archive search, and
  the maintainer’s `[1/1]` reply identified a single patch. No companion
  change was found.
- **4.5 Record:** Stable-list searches by exact subject and by the
  specific dereference found no matching discussion. A broader search
  found discussion of the earlier fixed-channel parameter change. No
  stable-specific technical objection to this candidate surfaced.

### Phase 5 — Code semantics

- **5.1 Record:** `fsl_edma3_xlate()` is the only modified function.
- **5.2 Record:** `fsl_edma_probe()` registers it as the device-tree DMA
  translation callback when `drvdata->dmamuxs` is zero. The OF DMA core
  invokes that callback during channel requests and can also dispatch
  through an OF DMA router. The direct request path runs under a mutex.
  [Driver registration](/home/sasha/linux-cve/drivers/dma/fsl-edma-
  main.c:885) · [OF request dispatch](/home/sasha/linux-
  cve/drivers/dma/of-dma.c:292)
- **5.3 Record:** The translator checks source ownership and calls
  `dma_get_slave_channel()`. That helper calls `dma_chan_get()`, which
  invokes the driver’s resource allocator. A negative allocator result
  propagates back to the helper, which unwinds its private count and
  returns NULL. Both per-channel IRQ request error paths in the driver
  can return such an error. [DMA core acquisition](/home/sasha/linux-
  cve/drivers/dma/dmaengine.c:455) · [NULL return](/home/sasha/linux-
  cve/drivers/dma/dmaengine.c:710)
- **5.4 Record:** An in-tree example is i.MX93 LPUART. Its device tree
  specifies eDMA channels for RX and TX. Serial-port startup calls
  `lpuart_request_dma()`, then `dma_request_chan()`, OF DMA, and the
  translator. A user with device access can reach startup through
  ordinary TTY use. The ability of an unprivileged user to *cause
  acquisition to fail* was not established. [i.MX93 DMA
  wiring](/home/sasha/linux-
  cve/arch/arm64/boot/dts/freescale/imx91_93_common.dtsi:299) · [UART
  channel request](/home/sasha/linux-
  cve/drivers/tty/serial/fsl_lpuart.c:1728)
- **5.5 Record:** The sibling `fsl_edma_xlate()` already checks the
  acquired pointer before dereferencing it. Both translators contain a
  driver-side `privatecnt` increment on success, in addition to the core
  increment. The candidate preserves that existing behavior. [Sibling
  translator](/home/sasha/linux-cve/drivers/dma/fsl-edma-main.c:273)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6** at
  `1a0388846138`. The Makefile agrees. Lines 335–336 contain the
  unchecked acquisition and dereference. [Affected
  lines](/home/sasha/linux-cve/drivers/dma/fsl-edma-main.c:335)
- **6.2 Record:** `git apply --check` passed. Applying the patch to an
  isolated copy with zero fuzz produced blob `6934ac8826976`, exactly
  matching the upstream result. No adjustment is required.
- **6.3 Record:** The local history includes related selection and
  parameter fixes. Direct inspection confirms the failure remains in
  `HEAD`.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** under the requested classification.
  This is the Freescale/NXP eDMA platform driver. The patch changes one
  translator and leaves the generic DMA core untouched.
- **7.2 Record:** `drivers/dma/` is active. Its latest 20 local commits
  include multiple driver fixes. The narrower eDMA history distinguishes
  the long-standing dereference from the later parameter-ordering
  change.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is platform- and configuration-specific. It
  requires `CONFIG_FSL_EDMA`, an OF DMA consumer, and a controller using
  this translator. The local match table includes affected i.MX8QM,
  i.MX8ULP, i.MX93, and i.MX95 configurations. [Driver
  configuration](/home/sasha/linux-cve/drivers/dma/Kconfig:218) ·
  [Platform data](/home/sasha/linux-cve/drivers/dma/fsl-edma-main.c:562)
- **8.2 Record:** An eligible channel must fail acquisition. IRQ
  allocation is a verified error path. The defect requires no timing
  race. Its field frequency is unknown.
- **8.3 Record:** **CRITICAL under the supplied oops rubric.** The
  unchecked access can turn a recoverable resource failure into a kernel
  NULL dereference. No actual system-wide panic or security exploit was
  verified.
- **8.4 Record:** **High benefit, low regression risk.** The patch
  removes a crash path and keeps the source available for retry. A
  multiplexed request can still fail on its first eligible channel, as
  the reviewer observed. The new failure return is understood by the OF
  caller, and the successful path passed the focused test.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the concrete error
  propagation, local presence, exact patch fit, driver-maintainer
  review, ARM64 compilation, and successful retry test. The remaining
  limitations are the first-channel failure behavior, unknown field
  incidence, and lack of a hardware run.
- **9.2 Record:** The six requested stable checks yield the following
  results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Verified allocator contract,
  ARM64 compile, and mocked failure/retry test of the patched functions
  |
  | Fixes a real user-affecting bug | PASS | A normal driver request
  reaches an unchecked nullable return |
  | Important failure | PASS | Kernel NULL dereference on resource
  failure |
  | Small and contained | PASS | One function, one hunk, +4/−1 |
  | No new feature or API | PASS | Existing helper, fields, lock, and
  callback contract |
  | Applies to this tree | PASS | Clean application and exact upstream
  result blob |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver crash fix.
- **9.4 Record:** The local tree contains the defect and accepts the
  reviewed fix without adaptation. The remaining test limitation does
  not outweigh the verified failure path.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the supplied message and the path-matched upstream Git
commit. Compared the committed trailers with the original RFC. |
| 2 | Checked the blob diff and `--numstat`. Read the translator,
duplicate-ID lookup, complete allocator, and mutex-guard definitions. |
| 3 | Ran targeted blame, inspected the introducing and reworking diffs,
searched file and author history, and checked ancestry against `HEAD`
and release tags. This distinguished the original defect from the later
line attribution. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read all five
messages. Direct web/HTML fetches failed. Lore’s mailbox search
interface succeeded for the author, bug-report, and stable-list queries.
|
| 5 | Semcode was unavailable. Source searches traced the OF dispatch
sites, DMA core, IRQ allocation callback, sibling translator, TTY
startup, and device-tree consumer. |
| 6 | Checked `git describe`, the Makefile, driver blob IDs, local
history, and `git apply --check`. A zero-fuzz application in an isolated
copy reproduced the expected result. |
| 7 | Read the DMAengine and Freescale entries in `MAINTAINERS`, driver
Kconfig and platform data, and the latest 20 subsystem commits. |
| 8 | Cross-compiled `fsl-edma-main.o` and `fsl-edma-common.o` with
ARM64 defconfig and `CONFIG_FSL_EDMA=y`. Initial sandbox and isolated-
build attempts hit exhausted `/tmp` inodes, missing build inputs, and an
unavailable aggregate object target. Both individual ARM64 objects
subsequently compiled. |
| 9 | Ran the patched translator and source-ID helper with mocked
acquisition in fixed and multiplexed modes. Failed acquisition preserved
request state, same-source retry succeeded, and a duplicate request was
rejected. Checked the six criteria against the local rules and removed
the temporary test files. |

**Unverified:** On-hardware behavior, real-world failure frequency,
affected-user count, and whether an unprivileged user can induce the
underlying resource failure. The verdict relies on the local code path
and the verified patch behavior.

**YES**

 drivers/dma/fsl-edma-main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/fsl-edma-main.c b/drivers/dma/fsl-edma-main.c
index d9fb717b5b53c..6934ac8826976 100644
--- a/drivers/dma/fsl-edma-main.c
+++ b/drivers/dma/fsl-edma-main.c
@@ -326,13 +326,16 @@ static struct dma_chan *fsl_edma3_xlate(struct of_phandle_args *dma_spec,
 		if ((dma_spec->args[2] & FSL_EDMA_ODD_CH) && !(i & 0x1))
 			continue;
 
+		chan = dma_get_slave_channel(chan);
+		if (!chan)
+			return NULL;
+
 		fsl_chan->srcid = dma_spec->args[0];
 		fsl_chan->priority = dma_spec->args[1];
 		fsl_chan->is_rxchan = dma_spec->args[2] & FSL_EDMA_RX;
 		fsl_chan->is_remote = dma_spec->args[2] & FSL_EDMA_REMOTE;
 		fsl_chan->is_multi_fifo = dma_spec->args[2] & FSL_EDMA_MULTI_FIFO;
 
-		chan = dma_get_slave_channel(chan);
 		chan->device->privatecnt++;
 		return chan;
 	}
-- 
2.53.0

