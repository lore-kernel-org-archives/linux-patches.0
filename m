Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874155;
	b=KEHew5BM/l7qygjmuKsq1klKdx9ktY1hJpg8bI9IiEQ42JiJqKN2f3rdzWtBznOsc6Ze
	 N8te5WwQvyBLM38b3sB/0qcsU50syD+Ovop9fxKTq8woj6Yo8K7DkwOSXvdVsk3aWhK6r
	 UAS6e1EoQYnCIEj2VsHHVmaeqV7U1dwQdneYOnL/wH8pjqOY6n9ir06KHEDSAiwUaqmO7
	 IvX0Y2dTLDhHEyzje85UYwL80l6fXvpr9y0DpH1k/JiSSMjsgc/esaoOLc381lIphe06H
	 KwinotyIK8VDXhTXbAK5DJkO1bynRFLOCYU56G9UTCFtQ91kbbqtLdKzVWzp390NOyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=LD3+0EPZM7vKspaPcc7vvml4n4legdt32LZTfOK81Aw=;
	b=ChcZSq/kdBVa8ujsGPD/RO0DP4EdTN24i4+smFtNxYTGFZOXchI4idxhtbDF67/UgKD4
	 RJ8JEjb7X+l7U6WtSDctq0bMkMHyTKY8yP7MwpL+0uRK71zO+onK+mWp5X40NbSfR+6Gu
	 9SHC+eWiPK/kW6R04+i94gqy2trC2S9kwRkBQhsPl10oZDSfPH/Y8Tc9WaNGJtSOZ5u5A
	 QE7mb654FpATD1rPABS0Bhg4cz8P+0TeI7NloOpL2xagrTh6n9++CgPNyvccmzN4SJcCw
	 YCo/nUVd9b3QdV3CUShMfpfJK5u5L6EbZFlB9wiVAzuiU1RVS/DkFcVDb3pgqpyGG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf61VfDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C363A6093EF8;
	Mon, 21 Dec 2026 17:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf61VfDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6A4F1F000DE;
	Mon, 21 Dec 2026 17:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874155;
	bh=LD3+0EPZM7vKspaPcc7vvml4n4legdt32LZTfOK81Aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lf61VfDQ5CN+pgCJK1K6elmpl5EMzsBw7FVCGGW12pysTzGA2qkcvk01vFBMdDfLK
	 zTvVy6LHPArhwJoX6SkjEpkfqECf1SQ32zDAGCDNbTDp0njFN6zCzOHmao0hcLgbEo
	 0kt0GYnUo/DwSckvHZVvGT24RD1t6JPD0B75cpqhUHdEjcMfD4RFL0NPJXGQl7XOjf
	 Cowbg3CZ1VxrvPNWv0rp/WSVmhbxZN4L6JcIpVZTtHmN501tzh9DXx0YOBtyIl1EAo
	 25Vgrcaj6nqDhca3QaEck5/XAGPQi7jKBPAIkD7T8uMuG4EJId0QrcwrLJfw33GhT8
	 F2ak/9b7BlmVg==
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
Subject: [PATCH AUTOSEL 7.3] dmaengine: switchtec-dma: fix chan_status_irq cleanup on create() error
Date: Mon, 21 Dec 2026 11:57:03 -0500
Message-ID: <20261221171316.1184659-508-sashal@kernel.org>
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

[ Upstream commit 268f9159ebf38a7ed134e5008e705d8ff99e1c20 ]

chan_status_irq stores an MSI-X vector index, but err_exit freed it
with plain free_irq() instead of pci_free_irq(), which would free the
wrong Linux IRQ. The guard also treated a valid vector index of 0 as
unset, skipping the free entirely in that case and leaving the handler
registered against soon-to-be-freed swdma_dev.

Initialize chan_status_irq to -1 and use the value being non-negative
to signal when to free it with pci_free_irq().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/dmaengine/20260717223431.625EE1F000E9@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Logan Gunthorpe <logang@deltatee.com>
Link: https://patch.msgid.link/20260902062153.31048-6-logang@deltatee.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `268f9159ebf38` to the checked-out Linux `v7.3.6` tree.** A
failed Switchtec probe can free `swdma_dev` while its threaded IRQ
handler is still registered. The patch fixes both the vector-zero case
and the mismatch between a PCI vector index and a Linux IRQ number. It
applies cleanly and the patched driver compiles.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `dmaengine: switchtec-dma`. **Action** `fix`. The
stated intent is to release the channel-status IRQ correctly when
`switchtec_dma_create()` fails. |
| 1.2 | `Reported-by: Sashiko <sashiko-bot@kernel.org>`. `Reviewed-by:
Frank Li <Frank.Li@nxp.com>`. `Signed-off-by: Logan Gunthorpe
<logang@deltatee.com>` and `Signed-off-by: Vinod Koul
<vkoul@kernel.org>`. Two `Link:` trailers point to the [original report]
(https://lore.kernel.org/dmaengine/20260717223431.625EE1F000E9@smtp.kern
el.org/) and the [patch submission](https://patch.msgid.link/20260902062
153.31048-6-logang@deltatee.com). The commit has no `Fixes:`, `Tested-
by:`, `Acked-by:`, or stable `Cc:` trailer. |
| 1.3 | The body describes two cleanup failures. A valid vector index of
zero skips cleanup entirely. A nonzero index is passed directly to
`free_irq()`, which expects a Linux IRQ number. The body identifies the
stale handler and its soon-to-be-freed argument. It supplies no affected
version, crash trace, or runtime reproduction. |
| 1.4 | This is an explicit bug fix. The cleanup determines whether a
registered handler can outlive the object it accesses. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/dma/switchtec_dma.c`, **4 insertions and 2
deletions**. Both hunks are in `switchtec_dma_create()`. |
| 2.2 | The first hunk initializes the signed `chan_status_irq` field to
`-1` after allocation. Successful IRQ registration subsequently stores
the hardware vector index. The second hunk changes `err_exit` to release
every recorded index `>= 0` through `pci_free_irq(pdev, index,
swdma_dev)`. Failures before registration skip the release. |
| 2.3 | **IRQ resource leak with possible use-after-free.**
`pci_request_irq()` registers the handler on `pci_irq_vector(pdev,
index)`. The old cleanup skipped index zero and could look up the wrong
IRQ descriptor for other indices. The IRQ core also matches `dev_id`, so
a wrong-number lookup can leave the real handler installed. |
| 2.4 | The PCI release helper uses the same translation and cookie as
registration, waits for executing handlers, and frees the allocated IRQ
name. The driver already uses this helper on normal removal. Regression
risk is low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the request, saved index, faulty guard, and
`free_irq()` call to Kelvin Cao’s `30eba9df76adf`, “Implement hardware
initialization and cleanup.” Ancestry checks place its first mainline
release in **v7.1** and confirm it is an ancestor of local `HEAD`. |
| 3.2 | There is no `Fixes:` target. Inspection of the blame-identified
commit establishes where the mismatch originated. |
| 3.3 | Local history includes `01b4ef445a756`, which frees channel
allocations on registration failure. Its diff leaves the faulty status-
IRQ release in place. The candidate belongs to a series and fixes a
distinct resource. |
| 3.4 | `MAINTAINERS` lists author Logan Gunthorpe as a Switchtec DMA
maintainer and Frank Li as a DMAengine reviewer. Logan’s local history
includes fixes for this driver’s descriptor double-free and resource
leaks. |
| 3.5 | The preceding upstream commit `50bf400915d30` changes a channel-
release helper’s return type. The candidate uses no part of that change.
Its required field, PCI helpers, and error label all exist locally. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the commit by patch ID to **v6 05/10**.
Archived messages show this particular fix in v2 through v6. Frank Li
reviewed v3. The v6 cover says the retained patches were unchanged from
v5. The reviewed thread contains no objection or stable nomination for
this fix. [Frank Li’s
review](https://lore.kernel.org/dmaengine/amfFzMyBpD5sQw6u@lizhi-
Precision-Tower-5810/) · [v6 cover](https://lore.kernel.org/dmaengine/20
260902062153.31048-1-logang@deltatee.com/) |
| 4.2 | `b4 dig -w` confirmed that the submission included DMAengine
maintainer Vinod Koul, reviewer Frank Li, Switchtec DMA co-maintainer
Kelvin Cao, and the DMAengine, PCI, and kernel mailing lists. |
| 4.3 | Sashiko flagged the mismatched IRQ and vector-zero case as high
severity during code review. The report identifies a possible stale
handler. It supplies no observed crash or affected-user count. A later
automated reply also questioned vector teardown. The local probe caller
explicitly calls `pci_free_irq_vectors()` after create fails. [Original
report](https://lore.kernel.org/dmaengine/20260717223431.625EE1F000E9@sm
tp.kernel.org/) · [v6 review reply](https://lore.kernel.org/dmaengine/20
260902063456.2C11B1F000E9@smtp.kernel.org/) |
| 4.4 | Follow-up `5b4c561554b2f`, **v6 06/10**, releases the status IRQ
before freeing individual channels. That closes an earlier window during
channel teardown. The candidate independently fixes the handler
surviving the final `kfree(swdma_dev)`. The follow-up also passes an
apply check on top of the candidate locally. [Follow-up submission](http
s://lore.kernel.org/dmaengine/20260902062153.31048-7-
logang@deltatee.com/) |
| 4.5 | Separate stable-list discussion remains **unverified**. Direct
stable archive searches returned HTTP 403, and the web search found no
matching discussion. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | `switchtec_dma_create()` is the only modified function. |
| 5.2 | Its sole caller is `switchtec_dma_probe()`, the driver’s PCI
`.probe` callback. Creation runs during device binding. The registered
status callback runs in an IRQ thread. |
| 5.3 | Create allocates MSI-X vectors, reads the status-vector index,
and calls `pci_request_irq()`. The handler uses its `swdma_dev` cookie
to traverse `dma_dev->channels`. The error exit unmaps the BAR and frees
that same `swdma_dev`. |
| 5.4 | The verified path is PCI device probe → `switchtec_dma_probe()`
→ `switchtec_dma_create()` → post-registration error cleanup. Manual
driver binding is owner-write-only in sysfs. No direct unprivileged
trigger was established. |
| 5.5 | Both normal status-IRQ removal and per-channel IRQ cleanup use
`pci_free_irq()` with the saved vector and matching cookie. The create-
error call is the inconsistent one. |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, at `1a0388846138e`.
The faulty guard and raw `free_irq()` call are present at the [local
error exit](/home/sasha/linux-cve/drivers/dma/switchtec_dma.c:1326). |
| 6.2 | `git apply --check --verbose` accepted both upstream hunks with
a one-line offset each. No edits or prerequisite patches were needed. A
temporary patched copy compiled to an x86-64 driver object against this
checkout. |
| 6.3 | Local file history, the IRQ-related history search, and
inspection of the current function found no equivalent repair. The
earlier channel-allocation fix leaves the mismatch intact. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** in reach. This is the DMAengine driver for
matching Switchtec PCI functions. `CONFIG_SWITCHTEC_DMA` controls its
build. |
| 7.2 | The subsystem is active. The latest 20 local `drivers/dma`
changes include fixes for probe cleanup, IRQ handling, and channel
validation. The Switchtec file itself has received several targeted
fixes since its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure is hardware- and configuration-specific. It requires a
matching PCI device and an enabled Switchtec DMA driver. |
| 8.2 | Registration of the status IRQ must succeed before a later probe
step fails. Verified exits include zero configured channels, failed
channel enumeration, and failed DMAengine registration. Clean probes
bypass the faulty exit. Field frequency is unverified. |
| 8.3 | **HIGH** severity. Vector zero deterministically skips release
on those exits. A mismatched nonzero index can also leave the handler
registered. An executing handler can then access freed device state. A
field crash was not verified. |
| 8.4 | **High benefit for affected systems, low regression risk.** The
patch restores IRQ ownership on a failed probe with two localized
changes. Its remaining limitation is the earlier channel-teardown window
addressed by `5b4c561554b2f`. |

### Phase 9 — Decision

**9.1 — Record:** The local ownership mismatch, IRQ handler’s use of the
freed object, established PCI helper pairing, maintainer review, clean
application, and local tests favor backporting. Exposure is limited to
failed probes on matching hardware. Hardware runtime behavior and field
incidence remain unverified.

**9.2 — Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matched request/release
semantics, successful driver compilation, and four passing isolated
cleanup tests. Hardware runtime testing remains unverified. |
| Fixes a real bug | PASS | The checked-out error path skips a valid
registration or looks up an IRQ using the wrong identifier. |
| Important issue | PASS | A registered threaded handler can retain a
pointer to freed kernel memory. |
| Small and contained | PASS | Two hunks, one function, `+4/−2`. |
| No new feature or API | PASS | Uses the existing signed field and PCI
IRQ helper. |
| Applies to the local tree | PASS | The exact upstream diff passed the
apply check and compiled locally. |

**9.3 — Record:** No exception is needed. This qualifies as a driver
lifetime fix.

**9.4 — Record:** The candidate corrects a verified failure on `v7.3.6`
independently of the follow-up that moves IRQ release earlier in
teardown.

### Verification

- **Phase 1:** Located the commit by a path-limited subject search and
  checked its full message, authorship, and trailers with `git show`.
- **Phase 2:** Checked `git show --numstat --patch`, the local create
  and remove paths, the PCI helper implementations, and IRQ-core
  `dev_id` matching. [PCI IRQ helpers](/home/sasha/linux-
  cve/drivers/pci/irq.c:37) · [Vector translation](/home/sasha/linux-
  cve/drivers/pci/msi/api.c:311) · [IRQ action
  matching](/home/sasha/linux-cve/kernel/irq/manage.c:1890)
- **Phase 3:** Ran line-limited blame, `git show` on the introducing and
  neighboring commits, and path-limited file and author history. `git
  merge-base --is-ancestor` excluded the introduction from `v7.0` and
  confirmed it in `v7.1-rc1`, `v7.1`, and `HEAD`. [Driver
  maintainers](/home/sasha/linux-cve/MAINTAINERS:26432)
- **Phase 4:** The first bounded `b4 dig` timed out. The retry and `-w`
  completed. `-a` timed out, so I verified the revisions from archived
  message headers and the v6 cover. Direct web and raw-message requests
  encountered errors, but the downloaded thread mailbox and `b4` archive
  contained the patch, original report, reviewer reply, and series
  discussion. Stable-list history remains unverified.
- **Phase 5:** Semcode was unavailable. Scoped searches and source
  inspection verified the caller, PCI probe dispatch, threaded handler,
  sibling cleanup paths, and bind permissions. [Probe
  dispatch](/home/sasha/linux-cve/drivers/pci/pci-driver.c:354) ·
  [Status handler](/home/sasha/linux-
  cve/drivers/dma/switchtec_dma.c:840) · [Bind
  permissions](/home/sasha/linux-cve/drivers/base/bus.c:277)
- **Phase 6:** Checked the exact tag, Makefile version, file history,
  and clean patch application. Applied the candidate only to a temporary
  copy and compiled `switchtec_dma.o`. The local `.config` has the
  driver disabled, so the build explicitly targeted that object. The
  tracked driver remained unchanged.
- **Phase 7:** Checked the driver’s Kconfig, Makefile entry, PCI match
  table, maintainer entries, and the latest 20 DMA subsystem commits.
  [Driver configuration](/home/sasha/linux-cve/drivers/dma/Kconfig:590)
  · [PCI driver registration](/home/sasha/linux-
  cve/drivers/dma/switchtec_dma.c:1457)
- **Phase 8:** Traced all post-registration error exits. Tested the
  patched initialization, saved index, guard, and helper arguments with
  a mock release function. The unregistered case made zero calls.
  Registered indices `0`, `7`, and `65535` each made one call with the
  expected device, index, and cookie. [Local registration and failure
  paths](/home/sasha/linux-cve/drivers/dma/switchtec_dma.c:1266)
- **Phase 9:** Compared the verified scope and behavior with the
  checkout’s stable rules and inspected the exact follow-up diff to
  distinguish the two lifetime fixes. [Local stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7)

**YES**

 drivers/dma/switchtec_dma.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index 1708e7ff840dd..fecbc6cee7c49 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1250,6 +1250,8 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 	if (!swdma_dev)
 		return -ENOMEM;
 
+	swdma_dev->chan_status_irq = -1;
+
 	swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
 				 pci_resource_len(pdev, 0));
 
@@ -1324,8 +1326,8 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 	switchtec_dma_chans_free(swdma_dev);
 
 err_exit:
-	if (swdma_dev->chan_status_irq)
-		free_irq(swdma_dev->chan_status_irq, swdma_dev);
+	if (swdma_dev->chan_status_irq >= 0)
+		pci_free_irq(pdev, swdma_dev->chan_status_irq, swdma_dev);
 
 	iounmap(swdma_dev->bar);
 	kfree(swdma_dev);
-- 
2.53.0

