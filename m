Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875183;
	b=bTSuYpz3n2Hqwss7KMdc4JriCwmMXl5AKtWZ28AvnDT1s4hZ/Z7wjnzWiRpZnXBPFULk
	 cEB1FgBYJYT0nRF3EVOu+ZsoBxaw1w1MWEmUkEie9M3oCTSK5xqjKLQWW9V5JKCqy4btV
	 haQmI+riFcHp11wBu9DnB92yUGVGusTEGTWCGEJ6pZoW9MivVA2ikCn6Kg+t9kHDyyJQy
	 Kc13wuW4YgjTKVfp4l7DJpNngOkB5B+ewZTZwnjF+KaBKtUua1HZ6HRkoVT/LqeamXqHB
	 F1oHlFsYNK7VwzbYbt6FQ8xKxKECyDPe0nm/nt11tH5wUlgkQVPn2WiPEka0NWlB1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=TMbsnsaxNVbvvW1AvoB4fj6pzc+7z+f3Mtksz6vEAvM=;
	b=PIAJzEVwYNEhodfgpSctcGvEz7aqU/x0SehsVWYSn9yXGI49GxcJopET4CUvkIm03ve1
	 ojSLSy470rJD6rPgHOgUQiNYMVi+bhXDm66o+BlRJaPYEO/CoefukMP0AlSBlAk5FLwyB
	 n7tfhmhxXYy729533z1RX8fbffLwu1m8mrAgkA9ki+SJjDH57ki0/rdvIQkDul4/Om4VF
	 Vo3OX8zbzrsFJF/fm8Z2WGCuZyxnKU0d7sMZdTgUQISR8odNDTjg1WgOu1qUaMcdZgVUw
	 dPTMKbhljAoAjABT0HD5wymmQoDVyzTS/kd7DayaARvKJLnHpw3yRdozGD6gSAVhQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FY8/igy+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACE76189286;
	Mon, 21 Dec 2026 17:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FY8/igy+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8E21F000D9;
	Mon, 21 Dec 2026 17:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875183;
	bh=TMbsnsaxNVbvvW1AvoB4fj6pzc+7z+f3Mtksz6vEAvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FY8/igy+3buIU52WD/L4r02zl/hb0wTbXJa82EaJ/0L3ILyE26FRNmXGMv3L5McLx
	 0AEga7NlAj3LMdALmuISobqqUwH6dztorHX/5yYp/nfOOruI7q80sS4ohLW+Cpx1IO
	 diUsc5bblxMHym/vCQ7XDrnHXascX5MByXt0sPY6BrKSBhhtvAgvW4tLuFTD8hSH1X
	 ylzDSRHYp/NElVmgz1gL+FPIhizLqdz09Z51zzqfpoRkqP6p9KPqfvBCzXQJHAZTby
	 BziZ10g1zQVWVWKZgHSF2C8aCkcM+8m6jz3MAoECGNqGbeIhXoFxW3riR6Dq7eAzVO
	 cTbPEFl4I89mQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: bui duc phuc <phucduc.bui@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Suraj Gupta <suraj.gupta2@amd.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	radhey.shyam.pandey@xilinx.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	michal.simek@xilinx.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: xilinx: axienet: Fix IRQ error handling
Date: Mon, 21 Dec 2026 12:06:42 -0500
Message-ID: <20261221171316.1184659-1087-sashal@kernel.org>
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

From: bui duc phuc <phucduc.bui@gmail.com>

[ Upstream commit bb2b71024976a39ed57d66bad8f9ca7e93bc3f33 ]

irq_of_parse_and_map() returns 0 when parsing or mapping an IRQ fails,
while platform_get_irq() returns a negative error code on failure.

Handle both failure cases appropriately: return -EINVAL when
irq_of_parse_and_map() fails, and propagate the original error code
returned by platform_get_irq() instead of returning -ENOMEM.

Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
Reviewed-by: Suraj Gupta <suraj.gupta2@amd.com>
Link: https://patch.msgid.link/20260909045450.16176-4-phucduc.bui@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bb2b71024976a` to the checked-out v7.3.6 tree, with a
context adjustment.** When a required DMA interrupt is not ready,
`axienet_probe()` can turn `-EPROBE_DEFER` into `-ENOMEM`. The driver
core can then leave the device unbound instead of retrying, and probe
exits before registering the Ethernet interface. I verified that the
required-IRQ fix applies independently of the other two patches in its
series. [Local probe](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3034) · [Driver-
core retry decision](/home/sasha/linux-cve/drivers/base/dd.c:893) ·
[Checked v7.3.6 backport](/tmp/axienet-irq-
review.V5vXDLfh/candidate-v7.3.6.patch)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `net: xilinx: axienet`. Action `Fix`. The
  stated intent is to return the correct error when either required DMA
  IRQ lookup fails.
- **1.2 Record:** The complete trailers, in order, are `Reviewed-by:
  Simon Horman <horms@kernel.org>`, `Signed-off-by: bui duc phuc
  <phucduc.bui@gmail.com>`, `Reviewed-by: Suraj Gupta
  <suraj.gupta2@amd.com>`, the `Link` below, and `Signed-off-by: Jakub
  Kicinski <kuba@kernel.org>`. There is no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailer. [Commit’s Link traile
  r](https://patch.msgid.link/20260909045450.16176-4-
  phucduc.bui@gmail.com)
- **1.3 Record:** The body identifies two failure conventions.
  `irq_of_parse_and_map()` returns zero, while `platform_get_irq()`
  returns a negative errno. The driver reports `-ENOMEM` for both. The
  message supplies no affected version, hardware report, reproducer, or
  crash trace.
- **1.4 Record:** This is an explicit bug fix. Its less obvious
  consequence is loss of deferred probing. That consequence is
  verifiable in the local IRQ and driver-core implementations. [OF IRQ
  lookup](/home/sasha/linux-cve/drivers/of/irq.c:528) · [Deferred
  probe](/home/sasha/linux-cve/drivers/base/dd.c:893)

### Phase 2 — Diff

- **2.1 Record:** One file,
  `drivers/net/ethernet/xilinx/xilinx_axienet_main.c`, with **6
  insertions and 2 deletions** in one hunk of `axienet_probe()`.
- **2.2 Record:** Previously, either RX or TX IRQ being `<= 0` led to a
  diagnostic and `-ENOMEM`. With the patch, a zero mapping produces the
  diagnostic and `-EINVAL`. A negative RX error is returned first,
  otherwise a negative TX error is returned. Two positive IRQs continue
  to the existing probe sequence.
- **2.3 Record:** This is an error-propagation bug. On the Ethernet-node
  lookup path, `of_irq_get()` explicitly returns `-EPROBE_DEFER` if the
  IRQ domain does not yet exist. `platform_get_irq()` preserves that
  value. The AXI Ethernet check is where it is lost. [OF
  implementation](/home/sasha/linux-cve/drivers/of/irq.c:528) ·
  [Platform IRQ implementation](/home/sasha/linux-
  cve/drivers/base/platform.c:185)
- **2.4 Record:** The fix matches both helper contracts. RX and TX use
  the same helper within each branch, and both fields are signed `int`.
  The change is confined to probe failure handling. The separate-DMA-
  node helper still cannot distinguish an unavailable IRQ domain from
  other mapping failures because it returns zero for both. [IRQ
  fields](/home/sasha/linux-
  cve/drivers/net/ethernet/xilinx/xilinx_axienet.h:611) · [Mapping
  failure](/home/sasha/linux-cve/kernel/irq/irqdomain.c:921)

### Phase 3 — Git history

- **3.1 Record:** The original driver, `8a3b7a252dca9`, already used
  `-ENOMEM` for IRQ mapping failure and first appeared in v3.4. The
  functional deferral bug dates to `28ef9ebdb64c6`, first released in
  v5.3. It introduced `platform_get_irq()` for DMA IRQs on the Ethernet
  node and retained the shared `-ENOMEM` exit. Later blame points to
  `6b1b40f704fc3` for moving the check and `808d077f5b538` for
  converting the error exit to a direct return.
- **3.2 Record:** The committed message has no `Fixes` target. Earlier
  submissions named `28ef9ebdb64c6`. Its diff confirms the introduction,
  and `git merge-base --is-ancestor` confirms it is in local `HEAD`.
  [Earlier submission](https://lore.kernel.org/netdev/20260903073252.339
  250-4-phucduc.bui@gmail.com/)
- **3.3 Record:** The upstream file history places this after
  `90ab44517ee1f`, which propagates optional Ethernet-core IRQ errors,
  and `2d2f18d492218`, which adjusts the optional-IRQ informational
  check. Recent local changes include RX/TX buffer-release fixes. The
  required-IRQ error exit is still present.
- **3.4 Record:** The author’s path-limited upstream history returned
  the three patches in this series. The local `MAINTAINERS` entry names
  Radhey Shyam Pandey as AXI Ethernet maintainer. He explicitly
  identified the earlier revision of patch 3 as a bug fix and reviewed
  it. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:29879) ·
  [Maintainer review](https://lore.kernel.org/netdev/a371aac8-2723-45d1-
  a226-1f523cd3d881@amd.com/)
- **3.5 Record:** Neither companion commit is an ancestor of local
  `HEAD`. The first supplies trailing diff context missing locally.
  Neither supplies a function, field, or behavior needed to correct the
  required RX/TX IRQ returns. The isolated backport passed its
  application and return-code checks.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the commit by patch ID to **v6, patch
  3/3**. The cover letter traces v1 through v6. Required platform IRQ
  propagation appeared in v3, OF failure handling in v4, and `-EINVAL`
  in v5. In v6 the author carried Simon Horman’s review and dropped the
  historical `Fixes` trailer. Gupta had requested the more accurate OF
  errno. Horman agreed that the OF helper’s inability to defer was pre-
  existing. I found no later revision or outstanding NAK in the
  retrieved threads. [Series history](https://lore.kernel.org/netdev/202
  60909045450.16176-1-phucduc.bui@gmail.com/) · [Horman’s review](https:
  //lore.kernel.org/netdev/20260908084944.GN40544@horms.kernel.org/)
- **4.2 Record:** `b4 dig -w` identified Pandey, the networking
  maintainers, Simon Horman, and the `netdev`, `linux-arm-kernel`, and
  `linux-kernel` lists among the original recipients. Horman and Gupta
  reviewed the final change. [Submission](https://lore.kernel.org/netdev
  /20260909045450.16176-4-phucduc.bui@gmail.com/) · [Gupta’s review](htt
  ps://lore.kernel.org/netdev/b2dfea6f-078d-4a8c-9b92-
  db956e6cd18e@amd.com/)
- **4.3 Record:** The author reported manual code inspection and compile
  testing only. I found no board-level failure report or affected-user
  count. A later Smatch report questioned the zero check. After the
  author explained that zero comes from the OF helper, Dan Carpenter
  agreed the code works. [Author’s testing statement](https://lore.kerne
  l.org/netdev/20260909045450.16176-1-phucduc.bui@gmail.com/) · [Smatch
  follow-up](https://lore.kernel.org/oe-kbuild-
  all/arOIr1dTk46HVFFn@stanley.mountain/)
- **4.4 Record:** Patches 1 and 2 concern `eth_irq`, the optional MAC
  interrupt. Patch 3 concerns `rx_irq` and `tx_irq`, the required DMA
  interrupts. The backport can carry patch 3’s behavior alone. [Series
  and patch subjects](https://lore.kernel.org/netdev/20260909045450.1617
  6-1-phucduc.bui@gmail.com/)
- **4.5 Record:** No explicit stable nomination or objection appeared in
  the retrieved review threads. The author left stable suitability to
  the maintainer. A broader stable-list search found AXI Ethernet
  **clock** deferral discussions. The exact-subject archive query
  failed, so an exhaustive absence of stable discussion is unverified.
  [Author’s stable comment](https://lore.kernel.org/netdev/CAABR9nEGBohT
  LYGh9N7z5u2hMAwY3ZpU+zTpxi4_imLat8PgBA@mail.gmail.com/)

### Phase 5 — Code semantics

- **5.1 Record:** `axienet_probe()` is the sole modified function.
- **5.2 Record:** `axienet_driver.probe` registers it as the platform
  driver’s probe callback. `platform_probe()` invokes it during device
  binding. Packet transmission, reception, and interrupt handling do not
  call this check. [Driver registration](/home/sasha/linux-
  cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3274) ·
  [Platform callback](/home/sasha/linux-
  cve/drivers/base/platform.c:1481)
- **5.3 Record:** Without a `dmas` property, probe obtains both required
  IRQs from the referenced DMA node using `irq_of_parse_and_map()`, or
  directly from the Ethernet node using `platform_get_irq()`. Probe
  validates the DMA register mapping before checking the IRQs. Core
  reset and `register_netdev()` come later. [Resource
  selection](/home/sasha/linux-
  cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3003) ·
  [Interface registration](/home/sasha/linux-
  cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3191)
- **5.4 Record:** On the automatic binding path, the driver core calls
  the platform probe and examines its result. `driver_probe_device()`
  queues deferral on `EPROBE_DEFER` in either sign convention. An
  ordinary `ENOMEM` result misses that test. The core also has a best-
  effort supplier mode that can independently convert a probe failure to
  deferral, so loss of the retry is conditional. Userspace can request a
  bind through an owner-writable sysfs attribute. [Core error
  handling](/home/sasha/linux-cve/drivers/base/dd.c:707) · [Retry
  queue](/home/sasha/linux-cve/drivers/base/dd.c:893) · [Bind
  permissions](/home/sasha/linux-cve/drivers/base/bus.c:277)
- **5.5 Record:** The sibling Xilinx EMAC Lite driver already returns a
  negative `platform_get_irq()` result directly. AXI Ethernet’s
  DMAengine branch also propagates optional IRQ errors other than the
  documented absence case. [EMAC Lite](/home/sasha/linux-
  cve/drivers/net/ethernet/xilinx/xilinx_emaclite.c:1113) · [AXI
  DMAengine branch](/home/sasha/linux-
  cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3083)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe --exact-match HEAD` returned **v7.3.6**,
  commit `1a0388846138e`. The local source still returns `-ENOMEM` for
  either nonpositive DMA IRQ. [Local error exit](/home/sasha/linux-
  cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3034)
- **6.2 Record:** The unmodified upstream diff failed `git apply
  --check`, and a three-way file merge reported a conflict. Replacing
  only the matching RX/TX validation block resolves it. The adjusted
  patch passed `git apply --check`, and the adjusted driver source
  compiled to an x86-64 object against this checkout. [Checked
  backport](/tmp/axienet-irq-review.V5vXDLfh/candidate-v7.3.6.patch)
- **6.3 Record:** Local file history and direct source inspection found
  no equivalent required-IRQ fix. The existing error propagation in the
  DMAengine branch handles a different interrupt and cannot correct this
  exit.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** in tree-wide scope. This is the Xilinx
  AXI Ethernet platform driver, selected by `CONFIG_XILINX_AXI_EMAC`.
  [Driver Kconfig](/home/sasha/linux-
  cve/drivers/net/ethernet/xilinx/Kconfig:26)
- **7.2 Record:** The subsystem is active. Its latest 20 local path-
  limited commits include DMA buffer cleanup, descriptor handling, and
  probe changes. The relevant error conversion nevertheless predates
  those changes.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is hardware- and
  configuration-specific. The retry benefit applies to AXI Ethernet
  devices whose required DMA IRQs are obtained from the Ethernet node.
  The separate DMA-node path gains a more accurate failure code.
  [Device-tree binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/net/xlnx,axi-ethernet.yaml:40)
- **8.2 Record:** The functional trigger is probe reaching a required
  platform IRQ lookup before its IRQ domain is ready. This is a device-
  binding condition. I found no ordinary unprivileged network operation
  that triggers it. Its frequency on deployed boards is unverified.
- **8.3 Record:** **HIGH for the affected interface.** Probe exits
  before `register_netdev()`, and a lost retry can leave that interface
  unavailable after the IRQ provider becomes ready. The evidence
  establishes a device availability failure. No crash, corruption, or
  security impact was reported.
- **8.4 Record:** The benefit is restoration of the normal retry
  mechanism for affected devices. Regression risk is low because the
  change is local to failure returns. Eleven isolated before-and-after
  cases passed, covering valid IRQs, zero mappings, deferral on either
  IRQ, other negative errors, and simultaneous failures. These tests
  exercised the return logic without hardware.

### Phase 9 — Synthesis

- **9.1 Record:** The case for backporting is the verified loss of a
  meaningful probe return code, its effect on interface registration,
  maintainer review, and a small, tested adaptation. The limitations are
  hardware-specific reach, no board reproduction, and a minor textual
  conflict. The separate DMA-node helper’s inability to request deferral
  remains a known limitation.
- **9.2 Record:** The six requested stable-rule checks are below. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matches both API contracts.
Author compile-tested, local object compiled, and 11 return-code cases
passed. |
| Fixes a real bug affecting users | PASS | A required IRQ’s deferral
can be lost before the interface registers. |
| Important issue | PASS | An affected Ethernet interface can remain
unavailable after its provider becomes ready. |
| Small and contained | PASS | One hunk, one function, 6 additions and 2
deletions. |
| No new feature or API | PASS | Changes existing probe error returns
only. |
| Can apply to this tree | PASS | The context-adjusted backport passed
`git apply --check`. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver correctness fix.
- **9.4 Record:** Apply the required RX/TX IRQ change with local
  context. Its benefit is independent of the optional MAC IRQ changes.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the commit object with `git show` and checked its subject,
body, author, committer, and all trailers against the supplied message.
|
| 2 | Read the complete diff and `--numstat`, then checked both IRQ
helper implementations and the signed driver fields. Confirmed one hunk
and the two failure conventions. |
| 3 | Ran line-limited blame, inspected the introducing and refactoring
diffs, and checked release-tag and `HEAD` ancestry with `merge-base
--is-ancestor`. File-, subsystem-, and author-limited histories
identified the series and distinguished the functional introduction from
later line movement. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Direct web access failed
and some revision queries returned HTTP errors. Retrieved the revision
threads by message ID with `b4 mbox`, checked for newer revisions, and
read the review and Smatch replies. Stable-list searches were only
partially successful. |
| 5 | Semcode was unavailable. Source searches and function reads traced
the registered callback, IRQ providers, core retry decision, sysfs bind
permissions, interface registration, and sibling handling. |
| 6 | Checked the exact tag, Makefile version, and local driver
contents. Tested the upstream diff and three-way merge, generated the
local-context adaptation, checked its application, and compiled the
adjusted translation unit. The tracked driver source was unchanged by
verification. |
| 7 | Checked `MAINTAINERS`, Kconfig, the driver Makefile, and the
latest 20 local Xilinx Ethernet commits. |
| 8 | Compiled and ran the original and adjusted validation blocks
against 11 IRQ pairs. Read the driver-core supplier override and
deferred-probe queue conditions to bound the impact claim. |
| 9 | Compared the results with the checkout’s stable rules.
**Unverified** items are board-level reproduction, field frequency,
affected-user count, and exhaustive stable-list coverage. |

**YES**

 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index f9b12a7ecb511..612d34350f442 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -3031,10 +3031,14 @@ static int axienet_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev, "could not map DMA regs\n");
 			return PTR_ERR(lp->dma_regs);
 		}
-		if (lp->rx_irq <= 0 || lp->tx_irq <= 0) {
+		if (!lp->rx_irq || !lp->tx_irq) {
 			dev_err(&pdev->dev, "could not determine irqs\n");
-			return -ENOMEM;
+			return -EINVAL;
 		}
+		if (lp->rx_irq < 0)
+			return lp->rx_irq;
+		if (lp->tx_irq < 0)
+			return lp->tx_irq;
 		if (lp->eth_irq < 0 && lp->eth_irq != -ENXIO)
 			return lp->eth_irq;
 
-- 
2.53.0

