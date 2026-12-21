Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875033;
	b=uDMHwg07tIRpnd4oaGE6fTgFO6y3VP6Ku7s6zhzKTd/NXgeryndcUSo51hayjcVByH7y
	 rbxpFosHgl0d1X4tuNeCaHf1fa0aWTyl/NSyxe6uFkKEPySIBWvdXit1c4hbD41P53sRj
	 ZkpazlgDpuEMRBEW5yfUOaf0T0d0gnMq+P4FvhqTyWlw1Xx7BOB+OmQQZOhPNrWkPJuZB
	 d5p0ih1ha887o9fVmlnVujhkLSA7UKGiHia/LB5tpezbX1m5tFLMBzUDUh2/+xPzqSdbm
	 cz/dAGM6wSdcB9tkoqYzWQyrgrKDK6KnZcwdmCn86vtxFDxJX/dhB10Ot2JmWIlNEVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Km3N6aySCWtAe0G4KHlKivsHlGUO8c8ChELyyCGDzuA=;
	b=VGHKSUYuBLCTuUySTVRh5TCQWt17yhp1Z5bAxyo1FHmqI8UCobR/qRINOa2okX8WE16e
	 BXO1kPSJTmSwXarrsa1OgTlsl1fpe/8WY1MWu0Ebuwk3mjv0s9cEbGBH9QXhnNobowMIz
	 30XC3hkCRBPFmzd8WLJuilVHnhz9DVm0ik/qWDgUpBaJhmfg0pFhsTCSiUenJUrJXDm/c
	 8g4gIlzzO7W+c1v1Se2NMTtZCx3e+UfNEaUz2og/nkOX3S7WPgti06NJ7LYNT3t29Y+CT
	 xmrkUCHD2r891TADLQfMVkpowH63+SxdUnPF2wWlxMWa/XHEW+K0S+l7V5m3JWRLjBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTl13pWF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71E360C8A94;
	Mon, 21 Dec 2026 17:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTl13pWF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6592F1F000D9;
	Mon, 21 Dec 2026 17:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875033;
	bh=Km3N6aySCWtAe0G4KHlKivsHlGUO8c8ChELyyCGDzuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oTl13pWFH+6JtK+K26sdYScrd5VD7eM93lA4wK6yYbwM7jabe5790kCEtqLZIs4H1
	 ehVfc8UbVgMLlE98TTjCwbl1ghwkI9RkR+4jACj5DCZLiolV6e9C06cH/DxDDGMyVe
	 GiC2wj9yRae/x9C24Dw2xVgwDAuzvZcoEKJ7CggMih5JxKFs6z9xgTGodH3VMBLUiO
	 CCAJRO0+Nra0OtxjOvtTL6kVjjaBz0hDEPQuT0PfH2dWRIDwwYpEfbTfqulWM59P+1
	 Y/1G2OkYeMLEaJdfCChgiHkbrROOEXepZ4ZpPYuQig1F2d6b7tcYNnWcX7JJKbsm7Z
	 3yl8Ux6uojIOw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Golla Nagendra <nagendra.golla@amd.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	michal.simek@xilinx.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dmaengine: zynqmp_dma: Reject zero-length memcpy transfers
Date: Mon, 21 Dec 2026 12:05:18 -0500
Message-ID: <20261221171316.1184659-1003-sashal@kernel.org>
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

From: Golla Nagendra <nagendra.golla@amd.com>

[ Upstream commit cc38c812cb819257d37bfc28de613ce8fced3ca7 ]

Zero-length prep_memcpy() needlessly consumed a descriptor slot. Reject
zero-length memcpy at prep time and document the behaviour.

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260814045616.1661199-8-nagendra.golla@amd.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `cc38c812cb819` to the checked-out v7.3.6 tree.** A zero-byte
copy reserves zero descriptors but removes one from the channel’s free
list. When the driver recycles that descriptor, it increments
`desc_free_cnt`, leaving the count one higher than the number of
available entries. A later transfer can therefore pass the capacity
check when the pool cannot satisfy it. The patch prevents that mismatch
before the driver touches the pool. [Preparation](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:855) · [Descriptor
removal](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:418) ·
[Recycling](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:442)

## Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | Subsystem `dmaengine: zynqmp_dma`. Action **Reject**.
Decline zero-length memcpy requests during descriptor preparation. |
| 1.2 Tags | `Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>` ·
`Reviewed-by: Frank Li <Frank.Li@nxp.com>` · `Link: https://patch.msgid.
link/20260814045616.1661199-8-nagendra.golla@amd.com` · `Signed-off-by:
Vinod Koul <vkoul@kernel.org>`. No `Fixes`, `Reported-by`, `Tested-by`,
`Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The author reports that a zero-byte request consumes a
descriptor slot and proposes returning `NULL` at preparation time. The
message gives no affected version, crash trace, reproducer, or field
report. |
| 1.4 Hidden fix | The understated consequence is incorrect pool
accounting. The reservation, removal, and recycling code establish it
independently of the commit message. |

## Phase 2 — Diff analysis

| Step | Record: finding |
|---|---|
| 2.1 Inventory | One file, `drivers/dma/xilinx/zynqmp_dma.c`,
**+5/−1**. Only `zynqmp_dma_prep_memcpy()` and its kernel-doc change. |
| 2.2 Hunks | The documentation hunk specifies that zero length returns
`NULL`. The executable hunk returns before calculating `desc_cnt` or
acquiring the channel lock. Previously the `do … while` loop always
executed its first iteration. |
| 2.3 Mechanism | `DIV_ROUND_UP(0, ZYNQMP_DMA_MAX_TRANS_LEN)` yields
zero. Preparation subtracts zero, then removes one descriptor. Recycling
credits one. The inflated count matters because
`zynqmp_dma_get_descriptor()` uses `list_first_entry()`, whose
documented precondition is a nonempty list. [List
API](/home/sasha/linux-cve/include/linux/list.h:651) |
| 2.4 Quality | The guard addresses the discrepancy at its source. It
adds no lock or allocation and changes only the zero-length case. The
compatibility question was whether clients use an empty copy as a fence.
The author explicitly ruled out that intended use in this driver.
[Author’s reply](https://lkml.rescloud.iu.edu/hypermail/linux/kernel/260
8.0/13220.html) |

## Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame | `b0cc417c1637`, the original driver addition, introduced
the reservation arithmetic, unconditional first iteration, and recycle
increment. Ancestry checks place it after v4.7, in v4.8-rc1 and v4.8,
and in local `HEAD`. |
| 3.2 Introducing change | There is no `Fixes` trailer to follow. I
inspected the blame-identified introduction directly. Its length check
rejected only oversized requests, so zero length took the affected path
from the start. |
| 3.3 Related history | `82474dade7f4` later removed the upper-length
check. Recent local changes address PM rollback, allocation failure, and
probe/remove cleanup. None fixes the zero-length accounting. |
| 3.4 Author | Golla Nagendra is a returning contributor to this driver.
Local history includes the runtime-PM/removal fix `516ba2d8b7aa`.
`MAINTAINERS` lists Vinod Koul as DMAengine maintainer and Frank Li as
reviewer. [DMAengine entry](/home/sasha/linux-cve/MAINTAINERS:7700) |
| 3.5 Dependencies | The candidate introduces no symbol and uses only
the existing `len` argument and `NULL` return convention. Its two hunks
apply directly to local `HEAD` without another series patch. |

## Phase 4 — Mailing-list research

| Step | Record: finding |
|---|---|
| 4.1 Submission and review | `b4 dig` matched by patch ID. The change
was v1 **5/6** on August 6 and v2 **7/8** on August 14. The v2
submission records no change to this patch. Frank Li asked about barrier
semantics in v1 and gave `Reviewed-by` on v2. An automated v1 reply
flagged issues it classified as pre-existing. I found no NAK or stable
nomination for this guard in the retrieved discussion. [v2 submission](h
ttps://patch.msgid.link/20260814045616.1661199-8-nagendra.golla@amd.com)
· [v1 discussion](https://lkml.rescloud.iu.edu/hypermail/linux/kernel/26
08.0/13220.html) · [v2
review](https://lore.kernel.org/r/an9MSn71FMR1Y8q_@SMW015318) |
| 4.2 Recipients | `b4 dig -w` and the original headers identify Vinod
Koul, Frank Li, and Michal Simek as direct recipients. The DMAengine,
Linux ARM kernel, and Linux kernel lists were copied, along with AMD
recipients. |
| 4.3 Bug report | The commit link leads to the patch submission. The
retrieved discussion contains the author’s explanation of expected
caller behavior. It supplies no user count, sanitizer report, or
observed crash attributable to this issue. |
| 4.4 Series | The other v2 patches cover allocation and probe error
paths, comments, whitespace, DMA coherency detection, and register
definitions. The clean local application and build verify that patch 7
stands alone. [Series
discussion](https://lists.infradead.org/pipermail/linux-arm-
kernel/2026-September/1168245.html) |
| 4.5 Stable list | I found no independent stable-specific request or
objection. Direct archive access returned HTTP errors, so exhaustive
stable-list coverage remains **unverified**. |

## Phase 5 — Code semantics

| Step | Record: finding |
|---|---|
| 5.1 Function | `zynqmp_dma_prep_memcpy()` is the sole modified
function. |
| 5.2 Callers | `zynqmp_dma_probe()` installs it as
`device_prep_dma_memcpy`. The generic wrapper forwards `len` unchanged.
`async_memcpy()` and the `dmatest` worker also invoke the device
callback directly. [Registration](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:1102) · [Wrapper](/home/sasha/linux-
cve/include/linux/dmaengine.h:1216) · [Async client](/home/sasha/linux-
cve/crypto/async_tx/async_memcpy.c:61) · [Test
client](/home/sasha/linux-cve/drivers/dma/dmatest.c:795) |
| 5.3 Callees | Preparation removes a software descriptor, configures
the source and destination hardware descriptors, marks the end of the
chain, and returns the async descriptor. Completion cleanup calls
`zynqmp_dma_free_descriptor()`, which returns the entry and increments
the count. [Preparation loop](/home/sasha/linux-
cve/drivers/dma/xilinx/zynqmp_dma.c:866) · [Completion
cleanup](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:625) |
| 5.4 Reachability | A kernel DMAengine client can pass zero through the
wrapper to this driver. The inspected `dmatest` length logic produces a
positive length, so ordinary `dmatest` coverage does not establish
coverage of this case. I did not verify an unprivileged userspace
trigger. [Length selection](/home/sasha/linux-
cve/drivers/dma/dmatest.c:708) |
| 5.5 Similar code | The sibling Xilinx CDMA memcpy implementation
already returns `NULL` for zero length before descriptor allocation.
DesignWare DMA does likewise. [Xilinx CDMA](/home/sasha/linux-
cve/drivers/dma/xilinx/xilinx_dma.c:2223) · [DesignWare
DMA](/home/sasha/linux-cve/drivers/dma/dw/core.c:559) |

## Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The local callback contains the original zero-
reservation, one-removal path. |
| 6.2 Application | `git apply --check --verbose` passed. I applied the
exact diff to a temporary copy of the local source and built the patched
driver object against the checkout’s configured v7.3.6 headers. No
adjustment was required. |
| 6.3 Equivalent fix | Path-limited history and inspection of the
current callback, allocator, and recycler found no equivalent
correction. |

## Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, in the requested classification. The
change is confined to one DMAengine provider. Its local device matches
are `xlnx,zynqmp-dma-1.0` and `amd,versal2-dma-1.0`. [Device
matches](/home/sasha/linux-cve/drivers/dma/xilinx/zynqmp_dma.c:1192) |
| 7.2 Activity | The latest 20 commits under `drivers/dma/xilinx/` show
ongoing descriptor, PM, and error-handling work. Blame establishes that
this particular defect predates those changes. |

## Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Affected population | Clients of this hardware-specific provider
when `CONFIG_XILINX_ZYNQMP_DMA` is enabled and the driver is bound.
[Kconfig](/home/sasha/linux-cve/drivers/dma/Kconfig:720) |
| 8.2 Trigger | A DMA client requests preparation of a zero-byte copy.
The accounting discrepancy requires no race. Production frequency and
unprivileged reachability are unverified. |
| 8.3 Severity | **HIGH potential driver impact.** The count mismatch
follows directly from the code. Under descriptor pressure, the driver
can accept a reservation that the free list cannot satisfy and violate
the list accessor’s precondition. An actual kernel crash or data loss
was not observed in this review. |
| 8.4 Trade-off | **Favorable.** The benefit is preserving correct
descriptor accounting for subsequent transfers on the channel.
Regression risk is low because the guard acts before any pool operation,
and the reviewed driver contract excludes zero-byte fence semantics. |

## Phase 9 — Stable decision

**9.1 Record:** The decisive evidence is the mismatch in v7.3.6, the
allocator’s reliance on an accurate count, and a cleanly applicable
guard. The limits are hardware-specific scope, unknown field frequency,
and lack of a target-hardware run. The verdict does not depend on a
presumed crash or security exposure.

**9.2 Record:** I applied the six requested criteria against the local
stable rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The patched object built. An
isolated test of the patched callback passed zero-length, positive-
length, and insufficient-capacity cases using mocked helpers. |
| Fixes a real bug | PASS | One descriptor is removed against a
reservation of zero. Recycling overstates availability. |
| Important issue | PASS | The inaccurate count defeats the capacity
check protecting a fixed descriptor pool. |
| Small and contained | PASS | One callback and its comment, +5/−1. |
| No new feature or API | PASS | Uses the existing preparation-failure
return value. |
| Applies to the local tree | PASS | The exact diff applied and the
patched object compiled. |

**9.3 Record:** No exception is needed. This is a driver correctness
fix.

**9.4 Record:** Backport the candidate as written to the checked-out
tree.

## Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history and read the full commit message and trailers. The candidate
  is `cc38c812cb819257d37bfc28de613ce8fced3ca7`.
- **Phase 2.** Compared the before/after blobs and checked the commit’s
  numstat. Read preparation, free-list removal, recycling, and the
  documented `list_first_entry()` precondition.
- **Phase 3.** Ran line-limited blame, inspected the original driver and
  `82474dade7f4`, checked introduction ancestry against v4.7, v4.8-rc1,
  v4.8, and `HEAD`, and searched file- and author-limited history.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Direct web and
  mbox retrieval encountered HTTP 403/503 errors. A subsequent archive
  query recovered 39 series messages, including the author’s v1 reply
  and Frank Li’s v2 review. Checked the relevant messages for test
  reports, objections, and nominations. Stable-list and web searches
  yielded no verified stable-specific discussion.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection verified callback registration, client dispatch,
  `dmatest` length selection, completion cleanup, and the sibling-driver
  guards.
- **Phase 6.** Verified the tag and Makefile version, compared local
  code with the candidate’s parent, searched local history for
  equivalent fixes, and ran the clean-apply check. The patched temporary
  source compiled to an x86-64 driver object. The tracked driver file
  remained clean.
- **Phase 7.** Checked `MAINTAINERS`, Kconfig, the driver Makefile,
  device matches, and the latest 20 Xilinx DMA directory commits.
- **Phase 8.** Ran the patched callback with mocked pool and hardware
  helpers. A zero-byte request returned `NULL` with both empty and
  available pools, without locking, fetching a descriptor, or changing
  the count. One-byte, two-descriptor, and insufficient-capacity checks
  also passed.
- **Phase 9.** Compared the verified findings with
  `Documentation/process/stable-kernel-rules.rst`. Target-hardware
  behavior, a field incident, production frequency, and an unprivileged
  trigger remain **unverified**.

**YES**

 drivers/dma/xilinx/zynqmp_dma.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 41620facab31d..c703b83f945d5 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -836,7 +836,8 @@ static void zynqmp_dma_synchronize(struct dma_chan *dchan)
  * @len: Transfer length
  * @flags: transfer ack flags
  *
- * Return: Async transaction descriptor on success and NULL on failure
+ * Return: Async transaction descriptor on success and NULL on failure or
+ *	   zero length transfer
  */
 static struct dma_async_tx_descriptor *zynqmp_dma_prep_memcpy(
 				struct dma_chan *dchan, dma_addr_t dma_dst,
@@ -851,6 +852,9 @@ static struct dma_async_tx_descriptor *zynqmp_dma_prep_memcpy(
 
 	chan = to_chan(dchan);
 
+	if (!len)
+		return NULL;
+
 	desc_cnt = DIV_ROUND_UP(len, ZYNQMP_DMA_MAX_TRANS_LEN);
 
 	spin_lock_irqsave(&chan->lock, irqflags);
-- 
2.53.0

