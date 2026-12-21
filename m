Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874987;
	b=jHteTyHsjxPGtAsayITNRTMjJZstFqqcjn9kUFxFMhQvW/uhC5BIPkMiUyRz1giJbACz
	 Qga3U52TwB3RLJfNeQFZkJTmZjjrQOmg0OyCrdJrY7wSaIhU7zTV5xDukmouCB99EQuqf
	 OwRM3ZDB0kU5nZyx43Bg552fMllhH+ffRCMgxLoF0QBJtXoWGhSf8Z2IFMr08eQd81mC+
	 Hha51/1QEM2zJns6RGybxKkT/KD3leHYEYqtqIrprkRtJa1Xbub1HZTX7Aq7lHLoDyPYO
	 E2puWPcRgEXw8kKdBRor4WseNVTFIZs9zkKXgxKLnz/5ATCXO1qPiNqCHDQw1/Hj5cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yYArGpYeDtntzHo2M8LMlO+cR0K8zQVxou0CIWrYUdk=;
	b=DTQV5tsqWuLcDc6IM89A7+eRTAgQagwDBJCbnaS3/2mhGwGpcEasIqyXU/dikr7dnown
	 ZmB2zT54T62WpXVMTFt/r/XeLzcxkUpFdT7DgGfTUGlGO/zjx36ohncfOgva09PT4H5Js
	 Mk4f81KaTxuHUtP8CQj+/aODPkv/1SK0Z823iRl3Txd8Q/zpIJN2V4tpKTpLFN+oNfNBq
	 0dRje7hF/32RXJ93ZQ7WaGKDCzCkJCTToPGvXlx5DdGLD1jMXactz7VSqYy/LmMkscw2p
	 2DgQ4fZxwpcGxYzcVMaSbLlblK9ynMRyZ7W7idLOLfEgvEFK1V7DTt5nSzWxiWcfc1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMlF27F3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E257760C62AB;
	Mon, 21 Dec 2026 17:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMlF27F3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2711F000DB;
	Mon, 21 Dec 2026 17:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874986;
	bh=yYArGpYeDtntzHo2M8LMlO+cR0K8zQVxou0CIWrYUdk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JMlF27F363GXLF5qdUfHhcxdWsWVFZdeeBaikIaDmNrzfH4RHwv4Wae4ion1RmIs1
	 KU4xusXej8mA3iv4vJDk3eZsuPDMifyy6QBHwHVwd94mHWdmn+uDCIrldO47yborD9
	 gnYzdyGGExIQgJcMgoBEY/4Ovlb6vUpWhp1UQV5qdU0Zj+/ZOIlkD3n12UoIwUajL2
	 yn1msuWsuJ/q+/aYJ4xiHZrIbvUnM120S9dIZPiYWjnntN5IBQfCt65jtmuUE49ncp
	 0P8NAzXNIz/401WTJlP2X065IFSMqwAx0G+JZXT+NOKQiwkHR8lkVyZKv8A23ROPT9
	 Jo6Nk6y490Y9g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] spi: use dmaengine_get_dma_device() for DMA mapping
Date: Mon, 21 Dec 2026 12:04:52 -0500
Message-ID: <20261221171316.1184659-977-sashal@kernel.org>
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

From: Peng Fan <peng.fan@nxp.com>

[ Upstream commit cb5a15943d7d9c78cc5bef86ee080010c1029c70 ]

Replace chan->device->dev with dmaengine_get_dma_device(chan) in the
SPI core (spi.c) and SPI mem (spi-mem.c) DMA mapping helpers so that
DMA mapping goes through the correct device when the DMA controller
has per-channel IOMMU domains (chan_dma_dev=true).

Assisted-by: Claude:claude-opus-4-6
Signed-off-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260916-spi-dma-v1-1-2b30657d373d@nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `cb5a15943d7d` to the checked-out **v7.3.6** tree. Its SPI code
still maps buffers through the DMA controller device even when the
channel has its own mapping device. On hardware with a separate IOMMU
domain for that channel, the resulting DMA address need not be valid for
the transfer. The patch applies cleanly, both changed files compiled,
and a before-and-after test verified the device chosen for mapping and
unmapping. [SPI message mapping](/home/sasha/linux-
cve/drivers/spi/spi.c:1449) · [DMAengine device
selection](/home/sasha/linux-cve/include/linux/dmaengine.h:1806)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `spi`, action `use`. The stated intent is to
use the DMAengine channel’s mapping device for SPI messages and SPI-
memory operations. |
| 1.2 Tags | `Assisted-by: Claude:claude-opus-4-6` · `Signed-off-by:
Peng Fan <peng.fan@nxp.com>` · `Reviewed-by: Frank Li
<Frank.Li@nxp.com>` · `Link: https://patch.msgid.link/20260916-spi-
dma-v1-1-2b30657d373d@nxp.com` · `Signed-off-by: Mark Brown
<broonie@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
`Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies the root cause and the condition that
exposes it. SPI reads `chan->device->dev` directly, bypassing channel-
specific mapping when `chan_dma_dev` is set. The message gives no
affected release, observed fault, reproducer, or crash trace. |
| 1.4 Hidden fix | The neutral verb “use” describes a correctness fix.
The old and new expressions return different devices on a supported
DMAengine configuration. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/spi/spi-mem.c` +4/−4 and `drivers/spi/spi.c`
+2/−2. Six assignments change across three functions in one subsystem. |
| 2.2 Hunk behavior | `spi_controller_dma_map_mem_op_data()` selects the
channel’s mapping device for outgoing TX or incoming RX.
`spi_controller_dma_unmap_mem_op_data()` makes the identical directional
selection on completion. `__spi_map_msg()` resolves TX and RX
independently before mapping transfers. Its saved devices are
subsequently used for synchronization, normal unmap, and partial-failure
cleanup. |
| 2.3 Mechanism | DMA mapping takes a `struct device *`. The IOMMU
scatterlist mapper looks up the domain for that device and installs the
mapping there. Passing the controller device can therefore leave the
buffer unmapped in the channel’s domain. [IOMMU scatterlist
mapping](/home/sasha/linux-cve/drivers/iommu/dma-iommu.c:1412) |
| 2.4 Quality | The helper returns the channel device when
`chan_dma_dev` is set and the original controller device otherwise. The
SPI core’s `dma_map_dev` and parent fallbacks, and SPI-memory’s parent
fallback, retain their existing precedence. Regression risk is low. The
OMAP ordering caveat is recorded below. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Core blame points to the
`master`-to-`controller` rename `8caab75fd2c2`. Following the expression
backward found `3fc25421f55e`, first released in v3.17. SPI-memory
inherited the choice in `c36ff266dc82`, first released in v4.18. The
relevant semantic change came later: `ab650ef6d548` introduced per-
channel device selection in v5.11. Tegra’s per-channel IOMMU
implementation, `321c0a15f027`, first appeared in v7.2 and is in this
checkout. |
| 3.2 `Fixes` target | No trailer to follow. Direct ancestry checks
confirmed the original core and SPI-memory code, the DMAengine helper,
and the Tegra provider change are ancestors of local `HEAD`. |
| 3.3 Related history | `367cea239fc9` corrected partial-map cleanup,
`af6aaacd42f7` cleared cached devices on unmap, and `9b81a87c5244` added
KUnit coverage. These address mapping lifetime and ownership. The six
assignments under review still select the controller device. |
| 3.4 Author | Path-limited history shows prior SPI contributions by
Peng Fan, including `cc1273dfac26` and `2d9a744685bc`. The local
`MAINTAINERS` entry names Mark Brown as SPI maintainer. [SPI maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:25838) |
| 3.5 Prerequisites | Both files already include `<linux/dmaengine.h>`.
The local helper implements the required semantics, and the patch
applies independently. The subsequent upstream file-history search found
no follow-up mentioning this helper or per-channel IOMMU in the searched
commit messages. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. `-a`
found one revision, v1. Frank Li reviewed it. Mark Brown raised a
specific concern about OMAP McSPI using different channels per chip
select, then accepted the patch upstream. The five-message thread
contains no NAK or stable nomination.
[Submission](https://patch.msgid.link/20260916-spi-
dma-v1-1-2b30657d373d@nxp.com) · [Brown’s review
comment](https://lore.kernel.org/r/fb9f84f1-15cc-44d5-93bc-
dd19e6ab9690@sirena.org.uk) |
| 4.2 Recipients | `b4 dig -w` identified Peng Fan’s two addresses, Mark
Brown, Frank Li, `imx@lists.linux.dev`, `linux-spi@vger.kernel.org`, and
`linux-kernel@vger.kernel.org`. Li’s two replies carry the same review
and count as one reviewer. |
| 4.3 Bug report | The commit link leads to the patch submission. The
thread and targeted archive search supplied no separate incident report,
hardware test result, or affected-user count. |
| 4.4 Series | The archive returned one standalone patch. The maintainer
acknowledgment identifies it as `[1/1]`. |
| 4.5 Stable discussion | Searches of the stable archive by subject,
helper name, and `chan_dma_dev` returned no matching discussion. A
control query on the same endpoint retrieved the v7.3.6 release
discussion. This establishes the search result only. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `__spi_map_msg()`,
`spi_controller_dma_map_mem_op_data()`, and
`spi_controller_dma_unmap_mem_op_data()`. |
| 5.2 Callers | `spi_map_msg()` calls `__spi_map_msg()` from the
transfer pump. Four KUnit cases also call it. Both SPI-memory helpers
are called by `atmel_qspi_dma_transfer()`, `atcspi_dma_trans()`,
`stm32_ospi_tx_dma()`, `stm32_qspi_tx_dma()`, and
`ti_qspi_exec_mem_op()`. |
| 5.3 Callees | Core mapping reaches `spi_map_buf_attrs()` and
`dma_map_sgtable()`. SPI-memory goes through `spi_map_buf()` and
`spi_unmap_buf()`. The core retains a separate mapping device for each
direction. The DMAengine client documentation explicitly prescribes this
helper for scatterlist mapping. [DMAengine client
contract](/home/sasha/linux-cve/Documentation/driver-
api/dmaengine/client.rst:130) |
| 5.4 Reachability | An authorized `spidev` caller can reach the core
path through `SPI_IOC_MESSAGE`, `spidev_message()`, `spi_sync()`, the
transfer pump, and `spi_map_msg()`. For SPI-memory, `spi_mem_exec_op()`
can dispatch to `atcspi_exec_mem_op()`, which calls `atcspi_dma_trans()`
for eligible transfers. That function passes the mapped scatterlist to
the selected DMA channel. [spidev dispatch](/home/sasha/linux-
cve/drivers/spi/spidev.c:494) · [ATCSPI DMA transfer](/home/sasha/linux-
cve/drivers/spi/spi-atcspi200.c:304) |
| 5.5 Similar patterns | Tegra Quad SPI already uses
`dmaengine_get_dma_device()` separately for RX and TX. Driver-private
direct accesses also exist, including in `spi-ep93xx.c`. Their exposure
would require a separate provider and call-path analysis. [Tegra Quad
SPI](/home/sasha/linux-cve/drivers/spi/spi-tegra210-quad.c:787) |

### Phase 6 — Local tree

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. All six old assignments are present. The local Tegra
GPCDMA driver configures the channel device’s IOMMU, sets
`chan_dma_dev`, and programs the channel stream ID. The Tegra264 device
tree supplies `iommu-map`. TI K3 also uses the flag for channel-specific
coherency. [Tegra provider](/home/sasha/linux-
cve/drivers/dma/tegra186-gpc-dma.c:1547) · [Tegra264 device
tree](/home/sasha/linux-cve/arch/arm64/boot/dts/nvidia/tegra264.dtsi:99)
· [TI K3 provider](/home/sasha/linux-cve/drivers/dma/ti/k3-udma.c:423) |
| 6.2 Applicability | `git apply --check --verbose` succeeded. The
`spi.c` hunk moved by nine lines. Both patched translation units
compiled to x86-64 objects with SPI and SPI-memory enabled for the
check. |
| 6.3 Equivalent fix | Direct inspection of the assignments and the
related local history found no equivalent local fix. The earlier cleanup
changes use whichever devices SPI selected. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** These are shared SPI message and SPI-
memory paths. Exposure depends on the controller’s DMA configuration. |
| 7.2 Activity | The last 20 local `drivers/spi/` commits include OMAP
DMA setup, Meson DMA unmap, and Tegra chip-select fixes. The subsystem
is actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Platform- and configuration-specific. The affected
path requires SPI DMA and a channel whose DMA mapping device differs
from the controller device. |
| 8.2 Trigger | An ordinary DMA-eligible message or SPI-memory data
operation is sufficient under that configuration. Device selection is
deterministic. A process with access to a suitable spidev node can
submit a message. Deployment permissions and field frequency are
unverified. |
| 8.3 Severity | **HIGH for affected I/O.** Selecting the wrong device
can produce a DMA address that the active channel cannot use, causing
the transfer to fail. The wrong device was demonstrated locally. A
physical IOMMU fault, corruption, or system crash was not observed. |
| 8.4 Trade-off | High benefit for affected transfers and low regression
risk. One limitation is concrete: OMAP’s `omap2_mcspi_can_dma()` assigns
channels for the current chip select, while `__spi_map_msg()` reads the
controller’s channel pointers before calling `can_dma()` in its transfer
loop. This patch cannot correct a stale channel pointer on entry. The
review and source establish the ordering concern, but no new OMAP
regression was demonstrated. [OMAP channel selection](/home/sasha/linux-
cve/drivers/spi/spi-omap2-mcspi.c:1438) · [SPI mapping
order](/home/sasha/linux-cve/drivers/spi/spi.c:1458) |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the local DMAengine
contract, a provider that implements per-channel domains, six verified
wrong-device selections in the source, and a clean standalone
correction. The limits are the OMAP channel-publication order, the
absence of a field report, and the lack of an end-to-end hardware test.

**9.2 Record:** Assessment against the requested stable criteria. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The helper implements the
documented contract. Both files compiled, and the before-and-after test
exercised both directions and both fallback policies. |
| Fixes a real bug | PASS | The local functions demonstrably pass the
wrong device when a channel advertises its own mapping device. |
| Important issue | PASS | The wrong mapping domain can prevent SPI DMA
I/O from completing successfully. |
| Small and contained | PASS | Six assignment replacements in three SPI
functions. |
| No new feature or API | PASS | Uses an existing inline helper. |
| Applies to the local tree | PASS | Clean application and successful
object builds against this checkout. |

**9.3 Record:** No exception is needed. This is a runtime DMA
correctness fix.

**9.4 Record:** The demonstrated device-selection error and the narrow
correction justify backporting to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject on `origin/master`, read the full commit and
trailers with `git show`, and verified upstream ancestry with `git
merge-base --is-ancestor`. |
| 2 | Inspected `git show --numstat` and every hunk. Read the local
helper, both fallback paths, cached device uses, DMA mapping
implementation, and IOMMU domain lookup. |
| 3 | Ran line-limited blame, path-limited expression and message
searches, recent file history, and author history. Read the origin and
provider commits. Checked adjacent release tags by ancestry to establish
the first releases cited above. |
| 4 | Ran `b4 dig` with `-a`, `-w`, and `-m` and read all five archived
messages. Direct HTML access failed, including HTTP 403 responses. The
b4 mailbox supplied the thread. After initializing b4’s search
configuration, the all-list query returned that same thread. The stable
endpoint returned 404 for the candidate queries and results for control
queries. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to trace the message pump, spidev dispatch, the five SPI-
memory callers, DMAengine registration, map/sync/unmap, and comparable
driver code. |
| 6 | Verified `HEAD`, Makefile version, prerequisite ancestry, local
assignments, and DMA-provider configuration. Ran the clean-application
check and compiled temporary patched copies of both files. The sandbox
initially failed because `/tmp` had exhausted its inodes. The checks
completed using a temporary directory in the checkout, which was
removed. A final diff confirmed the reviewed sources match `HEAD`. |
| 7 | Read the SPI `MAINTAINERS` entry and the 20 most recent path-
limited subsystem commits. |
| 8 | Compiled and ran the actual changed function bodies and local
DMAengine helper with instrumented mapping calls. Tested absent,
ordinary, and per-channel devices independently for TX and RX, with and
without `dma_map_dev`. **Before:** wrong map/unmap device in 10/18
message cases and 12/36 directional SPI-memory cases. **After:** 0/18
and 0/36. Inspected OMAP’s callback ordering separately. |
| 9 | Compared those results with the local stable rules.
**Unverified:** physical DMA execution, a field incident or affected-
user count, and runtime behavior when switching OMAP chip selects. The
verdict rests on the verified mapping-device error. |

**YES**

 drivers/spi/spi-mem.c | 8 ++++----
 drivers/spi/spi.c     | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 5f973ebfb8b6e..189d3c332c314 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -46,9 +46,9 @@ int spi_controller_dma_map_mem_op_data(struct spi_controller *ctlr,
 		return -EINVAL;
 
 	if (op->data.dir == SPI_MEM_DATA_OUT && ctlr->dma_tx)
-		dmadev = ctlr->dma_tx->device->dev;
+		dmadev = dmaengine_get_dma_device(ctlr->dma_tx);
 	else if (op->data.dir == SPI_MEM_DATA_IN && ctlr->dma_rx)
-		dmadev = ctlr->dma_rx->device->dev;
+		dmadev = dmaengine_get_dma_device(ctlr->dma_rx);
 	else
 		dmadev = ctlr->dev.parent;
 
@@ -92,9 +92,9 @@ void spi_controller_dma_unmap_mem_op_data(struct spi_controller *ctlr,
 		return;
 
 	if (op->data.dir == SPI_MEM_DATA_OUT && ctlr->dma_tx)
-		dmadev = ctlr->dma_tx->device->dev;
+		dmadev = dmaengine_get_dma_device(ctlr->dma_tx);
 	else if (op->data.dir == SPI_MEM_DATA_IN && ctlr->dma_rx)
-		dmadev = ctlr->dma_rx->device->dev;
+		dmadev = dmaengine_get_dma_device(ctlr->dma_rx);
 	else
 		dmadev = ctlr->dev.parent;
 
diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index c0bce20bac564..17bf07182358f 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -1456,14 +1456,14 @@ int __spi_map_msg(struct spi_controller *ctlr, struct spi_message *msg)
 		return 0;
 
 	if (ctlr->dma_tx)
-		tx_dev = ctlr->dma_tx->device->dev;
+		tx_dev = dmaengine_get_dma_device(ctlr->dma_tx);
 	else if (ctlr->dma_map_dev)
 		tx_dev = ctlr->dma_map_dev;
 	else
 		tx_dev = ctlr->dev.parent;
 
 	if (ctlr->dma_rx)
-		rx_dev = ctlr->dma_rx->device->dev;
+		rx_dev = dmaengine_get_dma_device(ctlr->dma_rx);
 	else if (ctlr->dma_map_dev)
 		rx_dev = ctlr->dma_map_dev;
 	else
-- 
2.53.0

