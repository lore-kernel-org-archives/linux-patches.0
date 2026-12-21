Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875343;
	b=xWm0PJTMGm7Ns81eQApGf3Akzhi9aSDva5Ax/kZvKxloD97gKlmObMJNoE1bEHXcW3Lb
	 tc+CX6qyX1SIeLjkiUKN0Ffl2MpJq/SOYFhzH5jaRr7DZUW86xN13qkk2BEUtnnIlcy9f
	 YMOyaqqgsc4nIjnSznYQAf/DszvJJpsnrwDq/7EkdoahrB6o4HhIwhRIqj7kM95LojAfa
	 Q8eSg44kaW2PzMedj1Y7YF7XG4hTshrP1MiALhNloAZPfMWcWuOGRXyJeZO4bEPatag06
	 coQwKYvG/EUozSNT4VeXWcX08vYZZF+h8BWEyTbmU8nHehq2BNKE0bN2frukVfqRRbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=fM/kPKTHoyfTppyKjWtmVasW0gF3bOVEYhodIJbYtPM=;
	b=OM9M3aoCjai/AkijhgfQ9AkpD7HM4gv7iLTqdtFZyb7fBIzzNgnstNg70Ze7OqhuoTHY
	 hIDJcxAlpb38rbqii8lPhAaEMKwCEBAnvoyi7O8mKRLaHXaZzIVP2ieDlW2lVFwg8By0D
	 BGp30fxBIGZsec/RZ2d+jC+P88+0F/2FjDQGdCL2ab5uvRWn1DVk/dsS+o1aX5/8LYXlW
	 fmhorEe3JDjzWshrnqJwd/54YjZk3VR2rF7S5/B6mAQbzgc+L1jHBtUL3RkeIkrg4z68U
	 WYFOOETmGud1FcgiOgnT4StuG910DYMdZBmoey/R8536TMSnfZQWV8dSXKBiHhm0rFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="glDHQr1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1214861A5D94;
	Mon, 21 Dec 2026 17:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glDHQr1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19161F000D9;
	Mon, 21 Dec 2026 17:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875342;
	bh=fM/kPKTHoyfTppyKjWtmVasW0gF3bOVEYhodIJbYtPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=glDHQr1/jK25iJ4nS64nAdDFcXjLR/1oc6bG5W734AsGUh9ZU+rho7D+awk6IjbO/
	 zuTSTb4yJ0pu8KYzNna82KvwxJXeeTK6RtPDw93xpraEV7wksWx6etG94kOAXDNC6p
	 Qw1avfKmMg13p8u25YMv8EeoYCVM01M7nC38Uvljv+0YCzzDa19YIHA/OGdq5yJ39e
	 SSXTRhhyFCZcRkt1GlgrlivaCtVt453u2MYu8zvj+VTZOPj6DoQJyCc2wi5YIAEzH1
	 56KrpFUxkPcGswhXYHRZ6mHhjdtfej9ENprM4f7pAh+mabs2Yfo8EVxBz+UfQIUBJn
	 Le2g61B1FgEEQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	leoyang.li@nxp.com,
	zw@zh-kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dmaengine: fsldma: kill tasklet before removing channel
Date: Mon, 21 Dec 2026 12:08:03 -0500
Message-ID: <20261221171316.1184659-1168-sashal@kernel.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 32ac4723e5526c44e5a1f3b1586578c17647f2ef ]

Add tasklet_kill() in fsl_dma_chan_remove() to prevent a race where the
tasklet is scheduled by the IRQ handler and runs after the channel has been
freed.

Assisted-by: opencode:big-pickle
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260910202846.48941-1-rosenp@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `32ac4723e5526` to the checked-out **Linux v7.3.6** tree. The
driver frees its IRQ handlers before destroying each DMA channel, but a
handler can have already queued the channel’s tasklet. That tasklet
takes a lock inside the channel and reads a channel register. The one-
line fix waits for it to finish while both the channel and its register
mapping are still valid. The patch applies unchanged, and I compiled the
patched driver for PowerPC. Hardware runtime testing remains unverified.

## Verification

### Phase 1 · Commit message

- **1.1 Record:** Subsystem `dmaengine: fsldma`. Action verb `kill`. The
  stated intent is to drain the channel tasklet before removal.
- **1.2 Record:** `git show` confirmed all five trailers, in order:
  `Assisted-by: opencode:big-pickle`, `Signed-off-by: Rosen Penev
  <rosenp@gmail.com>`, `Reviewed-by: Frank Li <Frank.Li@nxp.com>`,
  `Link:
  https://patch.msgid.link/20260910202846.48941-1-rosenp@gmail.com`, and
  `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. The candidate carries
  no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailer. [Original submission](https://lore.kernel.org/all/20260910202
  846.48941-1-rosenp@gmail.com/)
- **1.3 Record:** The body describes an IRQ scheduling a tasklet that
  can run after the channel is freed. It gives no affected version,
  observed crash, stack trace, or reproducer. I verified the lifetime
  error against the local code in Phase 5.
- **1.4 Record:** This is an explicit use-after-free fix. The subject
  describes the synchronization operation, and the body identifies the
  object whose lifetime it protects.

### Phase 2 · Diff and correctness

- **2.1 Record:** `git show --numstat` reported **1 insertion, 0
  deletions**, entirely in `drivers/dma/fsldma.c`. The only modified
  function is `fsl_dma_chan_remove()`.
- **2.2 Record:** The existing helper disposes of the IRQ mapping,
  unlinks the channel, unmaps its registers, and frees it. The sole hunk
  inserts `tasklet_kill(&chan->tasklet)` before those operations. It
  covers normal removal and probe-error cleanup. [Channel removal
  helper](/home/sasha/linux-cve/drivers/dma/fsldma.c:1206)
- **2.3 Record:** This is a synchronization bug with a memory-safety
  consequence. `free_irq()` waits for executing IRQ handlers. A tasklet
  already queued by a handler has its own execution state.
  `tasklet_kill()` waits on its scheduled and running states, closing
  that gap. [IRQ teardown](/home/sasha/linux-
  cve/kernel/irq/manage.c:2006) · [Tasklet
  synchronization](/home/sasha/linux-cve/kernel/softirq.c:1045)
- **2.4 Record:** The placement is correct on both callers. Normal
  removal releases the controller or channel IRQs first. On partial per-
  channel IRQ setup failure, the unwind releases previously installed
  handlers before channel cleanup. Neither caller holds
  `chan->desc_lock` across the new wait. The additional cost is confined
  to teardown. [IRQ setup and unwind](/home/sasha/linux-
  cve/drivers/dma/fsldma.c:1050) · [Removal ordering](/home/sasha/linux-
  cve/drivers/dma/fsldma.c:1311)

### Phase 3 · Git history

- **3.1 Record:** Line-range blame attributes the current `kfree(chan)`
  spelling to `a1c0331901806`, a variable rename. Inspecting the older
  source shows that `77cd62e8082b9` introduced the normal removal helper
  with an IRQ release and channel free but no tasklet drain. Ancestry
  checks place that commit in **v2.6.28**, after v2.6.27, and in local
  `HEAD`. The original driver, `173acc7ce8538`, already scheduled a
  channel tasklet in v2.6.25.
- **3.2 Record:** The candidate has no `Fixes` target. A separate
  September submission named `d3f620b2c4fe`, which is in local `HEAD`. I
  checked its parent and found both IRQ tasklet scheduling and undrained
  channel removal already present. That commit reorganized IRQ handling.
  [Separate submission](https://lore.kernel.org/stable/20260923135301.24
  48228-1-qwe.aldo@gmail.com/)
- **3.3 Record:** The path-limited file history and diffs show that
  `59cd818763e8b` converted tasklet initialization, `cbc0ad004c03a`
  disposed of the controller IRQ mapping on removal, and `b202d4e82531a`
  added channel cleanup on probe failure. The immediately preceding
  upstream file change, `eb18901d48197`, changed kernel-doc comments
  only.
- **3.4 Record:** Author-filtered DMA history shows Rosen Penev
  contributed other DMA fixes, including `493949e28a12a`, an analogous
  tasklet fix in `mv_xor`. Local `MAINTAINERS` lists Zhang Wei for
  fsldma, Vinod Koul as DMAengine maintainer, and Frank Li as DMAengine
  reviewer. [DMAengine entry](/home/sasha/linux-cve/MAINTAINERS:7700) ·
  [Freescale DMA entry](/home/sasha/linux-cve/MAINTAINERS:10379)
- **3.5 Record:** File- and function-scoped history, the parent diff,
  and the local build identified no prerequisite. The tasklet member,
  its initialization, and the exported `tasklet_kill()` implementation
  all exist in this tree.

### Phase 4 · Mailing-list evidence

- **4.1 Record:** `b4 dig -c 32ac4723e5526` matched the September 10
  standalone v2 by patch ID. `b4 dig -a` also found June 5, 9, and 10
  versions. Frank Li requested clearer wording and line wrapping and
  supplied `Reviewed-by`. The September thread contains Vinod Koul’s
  upstream application notice. An automated review raised pre-existing
  concerns, including hardware DMA shutdown. I found no human objection
  to the tasklet drain or stable nomination in the matched review
  thread. [Frank Li’s
  review](https://lore.kernel.org/all/aii_d2iifIoDetMW@SMW015318/) ·
  [September thread](https://lore.kernel.org/all/20260910202846.48941-1-
  rosenp@gmail.com/)
- **4.2 Record:** `b4 dig -w` listed Zhang Wei, Vinod Koul, Frank Li,
  and the DMAengine, Linux PowerPC, and Linux kernel lists. Frank Li’s
  review is independently visible in the June thread.
- **4.3 Record:** The commit link leads to the patch submission. The
  retrieved threads contain a source-level diagnosis and an author-
  reported PowerPC LLVM `allmodconfig` series build. I found no hardware
  crash report, sanitizer trace, runtime test result, or affected-user
  count. [Series cover letter](https://lore.kernel.org/all/2026060922192
  6.35538-1-rosenp@gmail.com/)
- **4.4 Record:** The fix was patch 1 in the June cleanup series. The
  September changelog explicitly says the author split it out. Comparing
  the posted diffs confirmed the same one-line change. An early
  description discussed managed allocation, but local v7.3.6 explicitly
  calls `kfree(chan)`. The subsequent allocation conversions are
  unnecessary here. [June patch](https://lore.kernel.org/all/20260605220
  134.43295-2-rosenp@gmail.com/) · [Standalone patch](https://lore.kerne
  l.org/all/20260910202846.48941-1-rosenp@gmail.com/)
- **4.5 Record:** A scoped stable-archive search found two September 23
  postings by Aldo Ariel Panzardo proposing the same line and copying
  stable. They credit Sashiko and supply no runtime trace. The follow-up
  asks whether more testing is needed. I found no technical objection in
  those threads. [Stable-list discussion](https://lore.kernel.org/stable
  /20260923135301.2448228-1-qwe.aldo@gmail.com/)

Direct web access to lore failed, and initial `lei` searches encountered
a full `/tmp` inode table and a timeout. I recovered the discussions
with `b4 dig -m`, `b4 mbox`, and the public-inbox search endpoint. A
separate sanitizer-subject search returned HTTP 404, so the absence of a
report beyond the retrieved threads is unverified.

### Phase 5 · Code semantics and reachability

- **5.1 Record:** Semcode was unavailable. The hunk and `git grep`
  identify `fsl_dma_chan_remove()` as the sole changed function.
- **5.2 Record:** It has exactly two local call sites:
  `fsldma_of_probe()` after IRQ setup fails, and `fsldma_of_remove()`
  during platform-device teardown. Both operate on channels whose
  tasklets were initialized during channel probe.
  [Initialization](/home/sasha/linux-cve/drivers/dma/fsldma.c:1155) ·
  [Probe unwind](/home/sasha/linux-cve/drivers/dma/fsldma.c:1301) ·
  [Normal removal](/home/sasha/linux-cve/drivers/dma/fsldma.c:1323)
- **5.3 Record:** The helper’s existing callees include
  `irq_dispose_mapping()`, `list_del()`, `iounmap()`, and `kfree()`. The
  callback it must outlive, `dma_do_tasklet()`, recovers the enclosing
  channel, takes `chan->desc_lock`, sets `chan->idle`, and calls
  `fsldma_cleanup_descriptors()`. That routine calls `get_cdar()` to
  read the channel’s mapped registers. Both the allocation and the
  mapping therefore matter. [Tasklet callback](/home/sasha/linux-
  cve/drivers/dma/fsldma.c:980) · [Register access](/home/sasha/linux-
  cve/drivers/dma/fsldma.c:75)
- **5.4 Record:** The per-channel IRQ handler schedules the tasklet
  directly. The controller IRQ handler dispatches to that same handler.
  This is the driver’s sole tasklet scheduling site. I also traced
  administrative device unbind through the driver core to the platform
  remove callback. No unprivileged trigger was verified. [IRQ
  scheduling](/home/sasha/linux-cve/drivers/dma/fsldma.c:975) ·
  [Controller dispatch](/home/sasha/linux-cve/drivers/dma/fsldma.c:1019)
  · [Unbind permissions](/home/sasha/linux-cve/drivers/base/bus.c:235) ·
  [Platform callback](/home/sasha/linux-
  cve/drivers/base/platform.c:1518)
- **5.5 Record:** The local `mv_xor` driver uses the same ordering on
  its channel-add unwind: `free_irq()`, then `tasklet_kill()`, then
  resource release. [Sibling DMA driver](/home/sasha/linux-
  cve/drivers/dma/mv_xor.c:1163)

### Phase 6 · Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138e`. The Makefile independently reports `7.3.6`. The
  checked-out removal helper contains the undrained free, and `git
  merge-base --is-ancestor` confirmed the historical removal commit is
  in `HEAD`.
- **6.2 Record:** `git apply --check --index` passed on the exact
  upstream diff. Comparing the local file with the candidate’s parent
  showed only unrelated kernel-doc differences. In an isolated copy of
  local `HEAD`, I applied the patch and built `drivers/dma/fsldma.o`
  with LLVM and `corenet64_smp_defconfig`, with `CONFIG_FSL_DMA=y`.
  `file` confirmed a 64-bit PowerPC object, and `llvm-nm` confirmed its
  reference to `tasklet_kill`. Earlier build attempts encountered
  incomplete temporary source snapshots and an unsupported `8540` CPU
  option on a different configuration. The CoreNet build completed
  successfully. Final status showed no driver changes or temporary
  review files left in the checkout.
- **6.3 Record:** The candidate is not an ancestor of local `HEAD`. More
  importantly, direct inspection, path-scoped history searches, and both
  call paths found no equivalent tasklet drain in the local driver.

### Phase 7 · Subsystem context

- **7.1 Record:** **PERIPHERAL**, specific to the Freescale Elo-family
  DMA controller driver. `CONFIG_FSL_DMA` depends on `FSL_SOC`. Its
  device table matches `fsl,elo-dma`, `fsl,eloplus-dma`, and
  `fsl,elo3-dma`. [Kconfig](/home/sasha/linux-
  cve/drivers/dma/Kconfig:207) · [Device matches](/home/sasha/linux-
  cve/drivers/dma/fsldma.c:1393)
- **7.2 Record:** The last 20 local `drivers/dma/` commits show active
  subsystem maintenance. The fsldma file history shows comparatively
  little recent churn, and blame traces the affected teardown back to
  the driver’s early history.

### Phase 8 · Impact and risk

- **8.1 Record:** The affected population is systems running this driver
  on matching hardware. The CoreNet build verified one configuration
  that enables it.
- **8.2 Record:** The failure requires teardown to overlap a queued or
  running tasklet. Normal removal and partial IRQ-setup unwind provide
  concrete paths. The sysfs unbind attribute has mode `0200`, and module
  removal checks `CAP_SYS_MODULE`. Trigger frequency and unprivileged
  reachability remain unverified. [Driver-core
  permissions](/home/sasha/linux-cve/drivers/base/bus.c:251) · [Module
  removal permission check](/home/sasha/linux-
  cve/kernel/module/main.c:804)
- **8.3 Record:** **HIGH severity.** The callback can access freed
  kernel memory and an unmapped register. A kernel fault is a credible
  consequence of those verified accesses. An actual crash or privilege
  escalation was not established.
- **8.4 Record:** **High benefit for affected systems, low backport
  risk.** The patch closes a channel lifetime error with a wait at two
  teardown sites. It changes no transfer submission path, IRQ fast path,
  hardware programming, or public interface.

### Phase 9 · Stable decision

- **9.1 Record:** The verified evidence for backporting is the live bug
  in v7.3.6, the IRQ shutdown ordering that makes the drain effective,
  the independent code review, clean application, and successful target
  build. The limitations are the hardware-specific scope, unknown
  incidence, and lack of verified runtime testing. The mailing-list
  concern about halting hardware is a separate teardown question.
- **9.2 Record:** I checked the local stable rules, upstream ancestry,
  and `checkpatch.pl`, which reported zero errors and zero warnings.
  [Local stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | IRQ producers are removed before
the drain. The patched local driver compiled for PowerPC. Testing
verified here is build-level. |
| Fixes a real bug affecting users | PASS | The local driver can free a
channel while its scheduled callback still references it. |
| Important issue | PASS | Kernel use-after-free and possible access to
unmapped registers. |
| Small and contained | PASS | One added line in one driver teardown
helper. |
| No new feature or API | PASS | Uses the existing `tasklet_kill()` API.
|
| Applies to this tree | PASS | Exact diff passed the index
applicability check and compiled unchanged. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  memory-safety fix.
- **9.4 Record:** The verified teardown ordering and successful local
  build support taking the single upstream line in v7.3.6.

**YES**

 drivers/dma/fsldma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 6ce0e5668dc2a..5eca8ab235646 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -1207,6 +1207,7 @@ static int fsl_dma_chan_probe(struct fsldma_device *fdev,
 
 static void fsl_dma_chan_remove(struct fsldma_chan *chan)
 {
+	tasklet_kill(&chan->tasklet);
 	irq_dispose_mapping(chan->irq);
 	list_del(&chan->common.device_node);
 	iounmap(chan->regs);
-- 
2.53.0

