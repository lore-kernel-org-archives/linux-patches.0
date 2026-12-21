Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873373;
	b=sJui7dUJ3XmKKRLUVeUJW3KY6yHFrAiK+YDaXyeHPJL84WbNNaLbTPS+/JTjvzfgN5ix
	 34yZABKDkc/5Kr1FR9vdWREmIZZ/E0/5fx+5k+SHW8+q8skh6q5h/0xfX5Y+Bqj6u3dLG
	 ixDnRuheis5cl34IyjQPslIBBYwl2h5GuQCI/OCDnmbVcsKfZ9VA3Jd7WlwH7LlikybVv
	 3SRZ7Twf3nidvdRc0V6DCjajs3XB9FGDDMyumWe//Orj0qKQqPU3TtFvUauNP2mJLYrD3
	 yBeaDVomu7YQcvCmuxFQdK9ylxCobQn/+fzk/iFC3CVyILZtt/1JSfSIcgwaZw6jr+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=VuVtBhdqVt+K5WEXsDL2kyEtfW0Ku4ngaWkU52nBWmU=;
	b=tGXehRCE0Q7L6W5XksaHqqEcSyELHZx5iMAvGDK6/N7oVupWXNPYlZTRNdMJHdqQRAgI
	 uSebbGYzN+XkAGLnTlEimUBQSDGqB4GuQfu8owXTWGAg+em3jzJb8MBmG/L122Toj5Dgj
	 rmvYStaSCmXaeepiETwP/+Fmj0NWsqB2rumISHD1wUWBJBwtEA9HFXj1ZAZsy+/TvHPWy
	 ODwVAPUgcGwamAwrVNu92z5VakoQ8EffhXDeDf88Lo8BWn6Bg3IqY6YcAUnQBcBvCXv4Q
	 tAhxjH5mTNkhZjwUv8EdPPh+rJ8tzVlaBSPBur/gDV9fitqmVwoItPQ67XZN2MKvVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZD1ybroa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297C1606CB91;
	Mon, 21 Dec 2026 17:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZD1ybroa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06611F000D9;
	Mon, 21 Dec 2026 17:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873372;
	bh=VuVtBhdqVt+K5WEXsDL2kyEtfW0Ku4ngaWkU52nBWmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZD1ybroaCXIwMhGXjLZr+PI5Q1yuofSTyfTtxo1F6HkGzTKatar0u/h32/VYt3kS6
	 dnvF7lRZuCmgmSpVwf1jXEBT8KhXvwLXnxaqNnSaMtmUd7ETMOU6+ar0tfM02rlpGE
	 EisQy76gMkJWIz/Av2dmHeVgnHHZ7WjT3F2z4ffVeg+r/SYsDc+tLFrhpNxzKAcG5f
	 8U9/JT1MWQq3wvwXCz6S79dwuX0ix3dZpnwMQdMOuVbxPqIJl5dVuqiTMa3hBvyhAm
	 ZtLpNT1+YyhLooIzzPqi8gzQHMn0Moi6Pu0IYzdqvxZs9alK3GbgJA2v/RDZ3n6gGy
	 zE4UVDUVDIcsQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Logan Gunthorpe <logang@deltatee.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] dmaengine: switchtec-dma: fix use-after-free of swdma_dev in remove()
Date: Mon, 21 Dec 2026 11:50:11 -0500
Message-ID: <20261221171316.1184659-96-sashal@kernel.org>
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

From: Logan Gunthorpe <logang@deltatee.com>

[ Upstream commit 9f744689c49defa61238836829202d1473da2ea5 ]

dma_async_device_unregister() can drop the last reference on dma_dev
and free swdma_dev synchronously via switchtec_dma_release(), but
switchtec_dma_remove() then uses swdma_dev->bar for iounmap().

Cache bar in a local variable before the unregister call.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/dmaengine/20260717223431.625EE1F000E9@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Logan Gunthorpe <logang@deltatee.com>
Link: https://patch.msgid.link/20260902062153.31048-8-logang@deltatee.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9f744689c49de` to the checked-out Linux v7.3.6 tree.** When
unregister drops the last DMA-device reference, the release callback
frees `swdma_dev` before `switchtec_dma_remove()` reads its BAR pointer.
Saving that pointer while the object is still alive fixes the invalid
read and preserves the PCI cleanup order. The patch applies cleanly, the
patched driver object builds, and a focused callback test passed. [Local
removal path](/home/sasha/linux-cve/drivers/dma/switchtec_dma.c:1368) ·
[Local release callback](/home/sasha/linux-
cve/drivers/dma/switchtec_dma.c:1228)

### Phase 1 · Commit message

- **1.1 Record:** Subsystem `dmaengine: switchtec-dma`. Action `fix`.
  The stated intent is to prevent a use-after-free during PCI driver
  removal.
- **1.2 Record:** The complete trailers, in order, are `Reported-by:
  Sashiko <sashiko-bot@kernel.org>`, the report `Link`, `Reviewed-by:
  Frank Li <Frank.Li@nxp.com>`, `Signed-off-by: Logan Gunthorpe
  <logang@deltatee.com>`, the submission `Link`, and `Signed-off-by:
  Vinod Koul <vkoul@kernel.org>`. There is no `Fixes`, `Tested-by`,
  `Acked-by`, or stable `Cc` trailer. [Report link](https://lore.kernel.
  org/dmaengine/20260717223431.625EE1F000E9@smtp.kernel.org) ·
  [Submission link](https://patch.msgid.link/20260902062153.31048-8-
  logang@deltatee.com)
- **1.3 Record:** The message identifies both the last-reference release
  and the subsequent read of `swdma_dev->bar` for `iounmap()`. It gives
  no affected version, crash trace, or observed user symptom.
- **1.4 Record:** The fix is explicit. Its significance is that
  evaluating the argument to `iounmap()` already reads freed memory,
  even if the old pointer value happens to survive.

### Phase 2 · Diff

- **2.1 Record:** One file, `drivers/dma/switchtec_dma.c`, two
  insertions and one deletion. Both hunks modify
  `switchtec_dma_remove()`.
- **2.2 Record:** The first hunk saves `swdma_dev->bar` at function
  entry. The second passes that saved value to `iounmap()` after
  unregister. Both affect normal removal of a bound device.
- **2.3 Record:** This is an object-lifetime bug. The DMA device is
  embedded in `swdma_dev`. Its release callback frees that allocation.
  The BAR mapping was obtained separately with `ioremap()`, and the
  release callback does not unmap it. [Object layout](/home/sasha/linux-
  cve/drivers/dma/switchtec_dma.c:173) · [Release and mapping
  setup](/home/sasha/linux-cve/drivers/dma/switchtec_dma.c:1228)
- **2.4 Record:** The driver assigns the BAR field once. Capturing it
  earlier preserves the mapping address and leaves channel shutdown, IRQ
  cleanup, unmapping, region release, and PCI disable in their original
  order. Regression risk is very low.

### Phase 3 · Git history

- **3.1 Record:** `git blame` attributes both the unregister-then-read
  sequence and `kfree(swdma_dev)` to Kelvin Cao’s `d9587042b50f6`, which
  introduced the driver skeleton. Ancestry checks place it after v7.0
  and in v7.1-rc1. **v7.1 was the first release with the bug.**
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  `d9587042b50f6` independently confirmed that it installed the release
  callback and introduced the faulty ordering. That commit is an
  ancestor of local `HEAD`.
- **3.3 Record:** Local file history includes fixes for descriptor
  double-free, channel-resource leakage, and registration-failure
  cleanup (`8cba9a0fb1627`, `40c59812a3193`, `01b4ef445a756`). The
  removal callback still reads the field after unregister.
- **3.4 Record:** Logan Gunthorpe is a listed Switchtec DMA maintainer
  alongside Kelvin Cao. His path-limited history includes the related
  Switchtec fixes and DMA work on PLX and IOAT. [Switchtec
  maintainers](/home/sasha/linux-cve/MAINTAINERS:26432)
- **3.5 Record:** The patch is independently applicable. For example,
  the local `switchtec_dma_chans_release()` still returns `int`, while
  an earlier series patch makes it `void`. The candidate does not use
  that return value, and it applies and compiles without that change.

### Phase 4 · Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the patch ID to **v6 07/10**. The
  archived submissions show this particular fix first appeared in v2.
  Its three changed lines are identical in v2 through v6. Frank Li
  reviewed v3. The v6 cover letter identifies two *other* patches
  dropped after review. I found no objection to caching the BAR or later
  revision of this fix. [Frank Li’s
  review](https://lore.kernel.org/dmaengine/amfMSVyuqhV4KKgv@lizhi-
  Precision-Tower-5810/) · [v6 cover letter](https://lore.kernel.org/dma
  engine/20260902062153.31048-1-logang@deltatee.com/)
- **4.2 Record:** `b4 dig -w` confirmed the recipients included Vinod
  Koul, Frank Li, Kelvin Cao, and the DMAengine, PCI, and Linux kernel
  lists. Local `MAINTAINERS` identifies Koul as the DMAengine maintainer
  and Li as a reviewer. [DMAengine maintainers](/home/sasha/linux-
  cve/MAINTAINERS:7700)
- **4.3 Record:** The original July 17 message was a Sashiko automated
  code review. It rated the pre-existing teardown issue **High** and
  identified the synchronous free and subsequent BAR access. It supplied
  no sanitizer trace or hardware failure report. The affected-user count
  is unknown. [Original report](https://lore.kernel.org/dmaengine/202607
  17223431.625EE1F000E9@smtp.kernel.org)
- **4.4 Record:** The ten-patch v6 series also addressed descriptor
  handling, registration failures, and other drivers. The v6 reply to
  this patch raised separate pre-existing concerns. None of the reviewed
  messages identified a prerequisite for the BAR fix. [Series and review
  discussion](https://lore-kernel.gnuweeb.org/linux-
  pci/20260902062833.A931C1F000E9%40smtp.kernel.org/T/)
- **4.5 Record:** Searching the stable archive for `swdma_dev` found no
  candidate-specific technical objection or reviewer nomination in the
  returned material.

### Phase 5 · Code semantics

- **5.1 Record:** `switchtec_dma_remove()` is the only modified
  function.
- **5.2 Record:** It is the `.remove` callback of
  `switchtec_dma_pci_driver`. The PCI core invokes it through
  `pci_device_remove()` during detach. [Driver
  registration](/home/sasha/linux-cve/drivers/dma/switchtec_dma.c:1457)
  · [PCI callback dispatch](/home/sasha/linux-cve/drivers/pci/pci-
  driver.c:521)
- **5.3 Record:** `dma_async_device_unregister()` calls
  `dma_device_put()`. Its `kref_put()` calls `dma_device_release()`
  synchronously when the count reaches zero. The core then invokes
  `switchtec_dma_release()`, which frees `swdma_dev`. The next driver
  statement reads the freed object. This sequence requires no competing
  thread. [DMA unregister](/home/sasha/linux-
  cve/drivers/dma/dmaengine.c:1320) · [DMA release and
  put](/home/sasha/linux-cve/drivers/dma/dmaengine.c:425) · [Last-
  reference callback](/home/sasha/linux-cve/include/linux/kref.h:62)
- **5.4 Record:** Both PCI device removal and administrative driver
  unbind reach the callback. The sysfs `unbind` attribute is root-owned
  and mode `0200` by default. I verified no ordinary unprivileged
  trigger. [PCI device stop](/home/sasha/linux-
  cve/drivers/pci/remove.c:20) · [Driver unbind](/home/sasha/linux-
  cve/drivers/base/bus.c:235)
- **5.5 Record:** The other `iounmap(swdma_dev->bar)` in this driver is
  in creation-error cleanup and precedes `kfree(swdma_dev)`. The
  neighboring PLX DMA removal path uses only `pdev` after DMA
  unregister. [Switchtec error cleanup](/home/sasha/linux-
  cve/drivers/dma/switchtec_dma.c:1326) · [PLX
  teardown](/home/sasha/linux-cve/drivers/dma/plx_dma.c:609)

### Phase 6 · Applicability to this checkout

- **6.1 Record:** `git describe --exact-match HEAD` returned `v7.3.6`,
  commit `1a0388846138e`. The Makefile independently reports 7.3.6. The
  faulty read is present at line 1383. [Local source](/home/sasha/linux-
  cve/drivers/dma/switchtec_dma.c:1381)
- **6.2 Record:** `git apply --check --verbose` accepted both upstream
  hunks at a 12-line offset. I applied the patch without edits to a
  temporary copy of the file from `HEAD` and compiled `switchtec_dma.o`
  against the checkout’s prepared x86-64 build. The checkout’s `.config`
  has this optional driver disabled, so I built the object explicitly.
- **6.3 Record:** File history and the current removal body show no
  equivalent fix. The related channel-cleanup changes still leave the
  BAR load after the potentially final put.

### Phase 7 · Subsystem context

- **7.1 Record:** **PERIPHERAL** under the requested classification.
  This is the driver for DMA functions on supported Switchtec PCIe
  switches. The patch changes no generic DMAengine code. [Driver
  Kconfig](/home/sasha/linux-cve/drivers/dma/Kconfig:590)
- **7.2 Record:** The local `drivers/dma/` history shows active
  maintenance. Its latest 20 entries include teardown, validation, and
  error-handling fixes. The Switchtec-specific history independently
  dates this bug to driver introduction.

### Phase 8 · Impact and risk

- **8.1 Record:** The affected population is systems with
  `CONFIG_SWITCHTEC_DMA` built in or loaded and a matching PCI function
  bound to the driver.
- **8.2 Record:** The trigger is device teardown when unregister drops
  the last reference. An idle bound device can meet that condition.
  Registration initializes the reference count to one, and this driver
  sets `DMA_PRIVATE`, so registration skips automatic public-channel
  references. Frequency in deployed systems is unknown. [DMA
  registration](/home/sasha/linux-cve/drivers/dma/dmaengine.c:1245)
- **8.3 Record:** **HIGH** severity. The verified failure is a kernel
  heap use-after-free while obtaining the address to unmap. A particular
  crash, incorrect unmap, or security outcome was not established.
- **8.4 Record:** **High benefit for affected systems, very low
  regression risk.** The patch removes a reachable invalid read with one
  local pointer and preserves teardown order. A test of the patched
  callback confirmed that `iounmap()` received the original address both
  when mock unregister retained the BAR field and when it cleared it.

### Phase 9 · Stable decision

- **9.1 Record:** Evidence for backporting includes the verified last-
  reference path, the bug’s presence in v7.3.6, subsystem review, clean
  application, successful compilation, and passing callback test. The
  scope of impact is limited to matching hardware during teardown.
  Physical-device behavior and field incidence remain unverified.
- **9.2 Record:** Applying the requested criteria to this checkout
  yields the following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The BAR is captured while its
owner is live. The object build and both mock callback cases passed.
Hardware teardown was not tested. |
| Fixes a real bug | PASS | The local final-reference callback frees the
object before its field is read. |
| Important issue | PASS | Reachable kernel heap use-after-free during
device removal. |
| Small and contained | PASS | Two insertions, one deletion, one
function. |
| No new feature or API | PASS | Adds one local variable. |
| Applies to this tree | PASS | Both upstream hunks applied without
edits and the patched object compiled. |

- **9.3 Record:** No exception category is needed. This is a driver
  memory-safety fix.
- **9.4 Record:** Backport the upstream change as written to this tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the full commit with `git show -s`. Verified subject, body,
author, and all trailers against the supplied candidate. |
| 2 | Checked `git show --numstat`, both diff hunks, the embedded DMA
device, BAR assignment, release callback, and unmap sites. Confirmed the
sole behavioral change is when the address is read. |
| 3 | Used line-limited `git blame`, inspected `d9587042b50f6`, checked
ancestry against release tags and `HEAD`, and read file- and author-
limited history. The older local `master` search returned no match. The
path-limited `origin/master` history identified the upstream commit. |
| 4 | Ran `b4 dig`, `-a`, and `-w`. The first lookup printed the
matching URL before timeout. The `-a` attempts timed out, and direct
archive pages returned access or fetch errors. `-w` completed. Recovered
the v6 thread as an mbox and used archive queries to verify the original
report, individual v2–v6 diffs, Frank Li’s review, and the stable-list
search. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace PCI detach, DMA reference handling, synchronous release, and
both drivers’ teardown paths. Checked default sysfs ownership and
permissions. |
| 6 | Checked the exact release tag, Makefile, local file history, and
current source. Ran the apply check, applied the candidate to a
temporary copy of `HEAD`, and built an x86-64 ELF driver object.
Verified the tracked driver file remained identical to `HEAD`. |
| 7 | Read both relevant `MAINTAINERS` entries, driver Kconfig and
Makefile selection, PCI registration, and the latest 20 path-limited DMA
subsystem commits. |
| 8 | Checked initial reference ownership and `DMA_PRIVATE` handling.
Ran the extracted patched callback against two mock unregister
behaviors. Both assertions on BAR identity and cleanup order passed. |
| 9 | Compared the verified findings with the checked-out stable rules.
**Unverified:** physical-device teardown, field failure rate, and any
observed crash or exploit. The decision rests on the local lifetime
violation. |

**YES**

 drivers/dma/switchtec_dma.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index fecbc6cee7c49..f037a4f59670e 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1370,6 +1370,7 @@ static int switchtec_dma_probe(struct pci_dev *pdev,
 static void switchtec_dma_remove(struct pci_dev *pdev)
 {
 	struct switchtec_dma_dev *swdma_dev = pci_get_drvdata(pdev);
+	void __iomem *bar = swdma_dev->bar;
 
 	switchtec_dma_chans_release(pdev, swdma_dev);
 
@@ -1382,7 +1383,7 @@ static void switchtec_dma_remove(struct pci_dev *pdev)
 
 	dma_async_device_unregister(&swdma_dev->dma_dev);
 
-	iounmap(swdma_dev->bar);
+	iounmap(bar);
 	pci_release_mem_regions(pdev);
 	pci_disable_device(pdev);
 }
-- 
2.53.0

