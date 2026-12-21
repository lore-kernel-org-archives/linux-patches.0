Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875104;
	b=gP4dMCIQdR0cDYIkLjHl6YvsQS3nPTEwMIvCV26/lmCic43qC8oAmy3x3sux5p05LZ70
	 1A54jgLBGFWHc50OVs5LuFLq9zeTjnuGGok5nECOsUvRMOCqSF0iPWQOj22iEBsSiAeiQ
	 SGGPX+KEpCkAdYda3u3a946DM0fIDUv7xbF36v1WNTzdrexQLHcv3xe9XoSLUikWw7rnr
	 HlxxKy7opAQ1j8LsMmtewuEfygk8ds6TNssdhoYbgyKAo/6c2/aEc3snUuq4aTfDY68Oz
	 c9EviutYcXBA20nD0NE8+FUaZg0nFoAmLoSZqM2amW9J3+6tM+f0d3IVb/4nWizt+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ilr9pxDRvXncEya6IqxLaARmENm61M5VUVIkOSzlMtw=;
	b=M5VEVMIUJU2dF2C+T9cWeQofwAejMRhqE5GJceeSSu4M0HfDHx0mbcnhfRkwSTrjRN1h
	 wtvoxNlMHjmIDxdvw2GQtVM2ATf3oW8yMlS7kH5FGbHlqRC9Jjwe1fpQ8YMtnV8zQuSGY
	 n80S0XwOOluj6lLApj9sL5ACr+tFIiGjhPZ4jG5LlC1cc3a4RgL8wNsE+13A48wA8iKNm
	 OVWeoxx5Y6DSD8BdrMsGuD8zezvhLQMHqDA6rWTKWbBmrN10Agbcsq9DA78gYQnZ1JW0y
	 smXbRnRuyMypJFDKnPg+HGt7vK8Hh8E6iE8kcc2BZJ1zDX6Ee8gLeaLT7vMk3nSfs/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WU1ftt/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E2860CC0B1;
	Mon, 21 Dec 2026 17:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WU1ftt/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334041F000E8;
	Mon, 21 Dec 2026 17:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875104;
	bh=ilr9pxDRvXncEya6IqxLaARmENm61M5VUVIkOSzlMtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WU1ftt/vM74Zu9oeoc/TXU2QrbAe/ANEX9CbdkseCU241MCEaZUqW1QO7zAmSFuOk
	 ZtoCxfH39FH6Let09DwPSN77xU6KY0MGpk0um6F21XM1b2ng4Ln844jL6kcFrn5TZa
	 D+JkpKc0UGBeXT+hackfRJrwtjMcI1QtZXvgDF4rvVbAJj2JiAcNlxeToDZNU/fKEI
	 UxHzNVBkBMJwLMWSGppV5LzLAhIUAcBgM2GjpE+NHV04HOkNjnibO8lAzzZlEeoDbX
	 //t9lpc7BO7nWFjvFnC+8OUrn9opveVzWsQTosE3yOilha4YnydL0Y0zoYzTLNG+uU
	 UzshHAWNpGcgA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] dmaengine: bestcomm: use devm_platform_get_and_ioremap_resource() to simplify code
Date: Mon, 21 Dec 2026 12:05:58 -0500
Message-ID: <20261221171316.1184659-1043-sashal@kernel.org>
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

[ Upstream commit 0a8dda0a15d3926422d286567f945a05328a4ac6 ]

Replace the open-coded resource lookup, request_mem_region, ioremap and
the manual iounmap/release_mem_region cleanup in probe/remove with the
managed devm_platform_get_and_ioremap_resource() helper. This removes the
now-unused error-unmap/release paths and simplifies probing.

Fix a resource size mismatch between allocating and freeing where
request_mem_region() and release_mem_region() hopefully use the same size
but is not guarenteed.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260915072853.58587-1-rosenp@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0a8dda0a15d3` to the checked-out Linux 7.3.6 tree.** Four
in-tree MPC5200 hardware descriptions reserve `0x80` bytes for BestComm.
The driver tries to release `0x84` bytes on removal and on two probe
failure paths. The kernel requires an exact range match, so the
reservation survives cleanup and a subsequent probe fails with `-EBUSY`.
I verified the size on a PowerPC build, tested the release behavior with
a synthetic resource, and compile-tested the backport. [Local
driver](/home/sasha/linux-cve/drivers/dma/bestcomm/bestcomm.c:413) ·
[Resource release implementation](/home/sasha/linux-
cve/kernel/resource.c:1409)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `dmaengine: bestcomm`. Action verb `use`. The
stated intent is to simplify probe and removal with
`devm_platform_get_and_ioremap_resource()`. |
| 1.2 Tags | `Signed-off-by: Rosen Penev <rosenp@gmail.com>`, `Reviewed-
by: Frank Li <Frank.Li@nxp.com>`, `Link:
https://patch.msgid.link/20260915072853.58587-1-rosenp@gmail.com`,
`Signed-off-by: Vinod Koul <vkoul@kernel.org>`. These are all the
trailers. |
| 1.3 Body | The author identifies different sources for the reservation
and release lengths. The message gives no affected version, field
report, stack trace, or reproduction. The local code establishes the
failed-release and reprobe consequences. |
| 1.4 Hidden fix | The simplification also repairs a resource leak. The
mismatch described as possible in the message is present in the checked-
out board descriptions. |

### Phase 2 — Diff and mechanism

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/dma/bestcomm/bestcomm.c`, with 10
additions and 35 deletions. The modified functions are
`mpc52xx_bcom_probe()` and `mpc52xx_bcom_remove()`. |
| 2.2 Hunks | **1.** Drops the unused OF address header. **2.** Obtains,
reserves, and maps memory resource 0 before taking the OF node reference
or initializing SRAM. **3.** Stores the returned mapping and physical
base, replacing the manual acquisition block, and redirects engine-init
failure to the existing cleanup. **4.** Deletes the manual probe-error
unmap and release. **5.** Deletes the manual remove-time unmap and
release. |
| 2.3 Mechanism | **MMIO reservation leak.** `__release_region()`
compares both endpoints. Releasing 132 bytes cannot remove the 128-byte
reservation. It emits `Trying to free nonexistent resource` and leaves
the range busy. The managed helper reserves the DT length and records
that same start and length for release. [Resource
manager](/home/sasha/linux-cve/kernel/resource.c:1409) · [Managed
reservation](/home/sasha/linux-cve/kernel/resource.c:1759) |
| 2.4 Quality and risk | The substantive changes are earlier acquisition
and a 128-byte mapping on the checked boards. BestComm’s register
accesses fit that range. Lite5200 resume does access the final
`PTDDebug` word at offset `0x80`, but obtains its own mapping of the
larger register block. Engine shutdown still runs while the driver
mapping is valid. [Register layout](/home/sasha/linux-
cve/arch/powerpc/include/asm/mpc52xx.h:77) · [Suspend
mapping](/home/sasha/linux-
cve/arch/powerpc/platforms/52xx/lite5200_pm.c:71) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The original driver, `2f9ea1bde0d1`, used `sizeof` on both
sides. **`b5961f86802a` introduced the mismatch** by changing only the
request to `resource_size()`. Its message explains that the structure
has an extra undocumented field. Ancestry places the change after v3.8,
in v3.9-rc1, and in local `HEAD`. |
| 3.2 Fixes tag | No `Fixes:` trailer. Blame and the introducing diff
independently identify `b5961f86802a`. |
| 3.3 File history | Local history includes allocator conversions and
platform remove-callback changes. The one source difference between
local `HEAD` and the candidate’s parent is an error-path `bcom_eng =
NULL` added by `140ebb6d10559`. |
| 3.4 Author | Path-limited history shows Rosen Penev is a repeat DMA
contributor, including BestComm ATA and `gen_bd` changes. The local
maintainer file lists Vinod Koul as DMA maintainer and Frank Li as
reviewer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:7700) |
| 3.5 Prerequisites | The platform helper and its devres implementation
exist locally. The pointer reset is an independent fix. The MMIO change
builds and applies through a three-way merge without importing it. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v5 by patch ID. `-a`
found two postings under the final subject. Searching the earlier
subject located v1–v3; the September 9 posting identifies itself as v4
in its changelog. Vinod requested a rebase when that posting failed to
apply. Frank reviewed v5, and the maintainer’s reply identifies the
exact upstream commit. No outstanding objection appeared in the v5
thread. [Earlier review]‌(https://lore.kernel.org/all/20260909232623.893
21-1-rosenp@gmail.com/T/) · [v5 thread](https://lore.kernel.org/all/2026
0915072853.58587-1-rosenp@gmail.com/T/) |
| 4.2 Reviewers | `b4 dig -w` identified Rosen Penev, Vinod Koul, Frank
Li, `dmaengine@vger.kernel.org`, and `linux-kernel@vger.kernel.org`.
Frank supplied the review trailer. |
| 4.3 Bug report | The commit link leads to the patch. Earlier
correspondence discussed the size mismatch. I found no independent
hardware failure report, affected-user count, or hardware test result.
[Early discussion](https://lore.kernel.org/all/20260823044900.11466-1-
rosenp@gmail.com/T/) |
| 4.4 Series | An earlier proposal bundled IRQ handling. Frank requested
that it be split out. The final submission is one patch and changes no
IRQ handling. [Original proposal and review](https://lore.kernel.org/all
/20260817004500.59251-1-rosenp@gmail.com/T/) |
| 4.5 Stable discussion | The stable-list search found discussions about
BestComm engine-pointer publication and SRAM allocation. I found no
nomination or objection specific to this MMIO mismatch in the results or
review threads. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The diff changes the platform probe and remove
callbacks. `bcom_engine_cleanup()` appears as hunk context. |
| 5.2 Callers | `mpc52xx_bcom_of_platform_driver` registers both
callbacks. The platform bus invokes them through `platform_probe()` and
`platform_remove()` during binding and detachment. [Driver
registration](/home/sasha/linux-cve/drivers/dma/bestcomm/bestcomm.c:487)
· [Platform dispatch](/home/sasha/linux-
cve/drivers/base/platform.c:1481) |
| 5.3 Callees | Probe initializes SRAM and the engine. Engine SRAM
allocation can return `-ENOMEM` after register reservation. Remove stops
the tasks and cleans up SRAM. The driver core releases managed resources
after remove and during failed-probe cleanup. [Engine
initialization](/home/sasha/linux-
cve/drivers/dma/bestcomm/bestcomm.c:274) · [Driver-core
cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594) |
| 5.4 Reachability | MPC52xx platform population creates the OF device
and translates its `reg` property into a platform resource.
Administrative sysfs unbind/rebind reaches the callbacks.
`CONFIG_DEBUG_TEST_DRIVER_REMOVE` also performs probe/remove/probe
automatically when enabled. [Platform population](/home/sasha/linux-
cve/arch/powerpc/platforms/52xx/mpc52xx_common.c:99) · [OF
resources](/home/sasha/linux-cve/drivers/of/platform.c:97) · [Driver-
core reprobe](/home/sasha/linux-cve/drivers/base/dd.c:740) |
| 5.5 Similar code | The sibling SRAM allocator already releases the
requested DT length on both its error and normal cleanup paths. The two
mismatched releases are in the BestComm register handling. [SRAM
resource handling](/home/sasha/linux-cve/drivers/dma/bestcomm/sram.c:67)
|

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local bug | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`; the Makefile agrees. The driver contains both faulty
releases. `charon.dts`, `lite5200.dts`, `tqm5200.dts`, and
`mpc5200b.dtsi` each specify `reg = <0x1200 0x80>`. PowerPC compile-time
assertions confirmed `sizeof(struct mpc52xx_sdma) == 0x84` and
`offsetof(…, PTDDebug) == 0x80`. [MPC5200B device
tree](/home/sasha/linux-cve/arch/powerpc/boot/dts/mpc5200b.dtsi:168) |
| 6.2 Backport difficulty | **Minor context difference.** Default `git
apply --check` failed on the absent pointer-reset line. `git apply -C2`
and an independent three-way file merge produced the same backport. I
compared that result with upstream and compiled it using
`mpc5200_defconfig`. |
| 6.3 Existing fixes | The local driver still requests the DT length and
releases the structure length at both sites. File history and direct
inspection found no equivalent fix. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in kernel-wide scope, but important
on MPC5200. Its on-chip FEC Ethernet driver depends on BestComm and
acquires both RX and TX DMA tasks during probe. [BestComm
Kconfig](/home/sasha/linux-cve/drivers/dma/bestcomm/Kconfig:6) · [FEC
probe](/home/sasha/linux-
cve/drivers/net/ethernet/freescale/fec_mpc52xx.c:872) |
| 7.2 Activity | The latest 20 path-limited commits show active
maintenance across DMA. Local BestComm history is comparatively sparse,
and its register-release expressions survived the intervening changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Platform- and configuration-specific.
`CONFIG_PPC_BESTCOMM` depends on `PPC_MPC52xx`, and the in-tree
`mpc5200_defconfig` enables it. |
| 8.2 Trigger | Driver removal, a failed register mapping after
successful reservation, or engine initialization failure after mapping.
On the verified DT sizes, the mismatch is deterministic once cleanup is
reached. The sysfs bind/unbind attributes have mode `0200`. I verified
no ordinary unprivileged trigger. [Sysfs handlers](/home/sasha/linux-
cve/drivers/base/bus.c:235) |
| 8.3 Severity | **HIGH for device availability.** A subsequent probe
encounters its own stale reservation and returns `-EBUSY`, preventing
BestComm from coming back. The evidence establishes loss of the DMA
engine on reprobe. |
| 8.4 Trade-off | **High benefit on affected systems, low regression
risk.** The change restores recovery after a failed bind or detach. The
earlier acquisition and shorter mapping are confined to this driver, and
the only identified user of the trailing register has a separate
mapping. |

### Phase 9 — Synthesis and stable criteria

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** concrete board sizes, exact-match release
semantics, blocked reprobe, a reviewed single-file fix, a passing
resource test, and a successful target build. **Against:** platform-
limited impact, changed acquisition order and mapping length, and a
minor patch-context difference. **Unresolved:** hardware runtime
behavior and field incidence. |
| 9.2 Stable checklist | **1. Correct and tested — PASS.** Target
compile, layout assertions, and synthetic release test passed. **2. Real
bug — PASS.** Shipped DT descriptions disagree with the release length.
**3. Important issue — PASS.** A leaked reservation blocks driver
recovery. **4. Small and contained — PASS.** One file, +10/−35. **5. No
new feature or API — PASS.** Uses an existing helper. **6. Applicable
locally — PASS.** Verified three-way result and compiled it. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10) |
| 9.3 Exception | No exception is needed. This qualifies as a functional
resource-management fix. |
| 9.4 Decision basis | The deciding evidence is that Linux 7.3.6
demonstrably retains the busy range and has all the code needed to
release it correctly. |

### Verification

- **Phase 1:** Read the upstream Git object, full message, author, and
  trailers. Matched it to the supplied diff and confirmed upstream
  ancestry.
- **Phase 2:** Inspected all five hunks and `--numstat`. Traced request,
  map, release, and busy-conflict handling through
  `drivers/base/platform.c`, `lib/devres.c`, `include/linux/ioport.h`,
  and `kernel/resource.c`.
- **Phase 3:** Ran line-limited blame, inspected the original driver and
  `b5961f86802a`, checked release-tag and `HEAD` ancestry, and compared
  local and upstream file histories. Author searches and `MAINTAINERS`
  established contributor and reviewer roles.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `b4 mbox`. Direct web
  fetches were inaccessible or returned HTTP 403. b4 retrieved the
  review threads. After correcting an archive-client initialization
  error, the earlier-subject and stable-list searches succeeded. Two
  narrower bug-report queries returned HTTP 404, so the absence of a
  field report remains unverified.
- **Phase 5:** No semcode tool was available. Traced callbacks, OF
  resource creation, devres cleanup, debug reprobe, sysfs permissions,
  sibling SRAM releases, and the independent Lite5200 suspend mapping
  directly in source.
- **Phase 6:** Checked the tag, Makefile, four DT declarations, both
  release sites, and patch applicability. Compared the three-way merge
  byte-for-byte with the tested backport. Two partial build snapshots
  lacked build-system inputs. The completed snapshot produced a 32-bit
  big-endian PowerPC object and passed both layout assertions. The
  checkout’s driver file had no working-tree changes.
- **Phase 7:** Checked the driver and FEC Kconfig entries, MPC5200
  defconfig, FEC probe, and the latest 20 path-limited commits for DMA
  and BestComm.
- **Phase 8:** Ran the checkout’s `__release_region()` and
  `devm_region_release()` in an isolated host test with a synthetic
  128-byte busy resource. The 132-byte release warned and retained it.
  The managed callback released it. The `-EBUSY` consequence was
  verified separately in the kernel request path.
- **Phase 9:** Checked the result against the local stable rules.
  **Unverified:** execution on physical MPC5200 hardware, including
  suspend/resume, and the number of affected installations.

**YES**

 drivers/dma/bestcomm/bestcomm.c | 45 ++++++++-------------------------
 1 file changed, 10 insertions(+), 35 deletions(-)

diff --git a/drivers/dma/bestcomm/bestcomm.c b/drivers/dma/bestcomm/bestcomm.c
index 432b43520ddc9..44ff4a42376b1 100644
--- a/drivers/dma/bestcomm/bestcomm.c
+++ b/drivers/dma/bestcomm/bestcomm.c
@@ -13,7 +13,6 @@
 #include <linux/kernel.h>
 #include <linux/slab.h>
 #include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <asm/io.h>
@@ -365,13 +364,19 @@ bcom_engine_cleanup(void)
 static int mpc52xx_bcom_probe(struct platform_device *op)
 {
 	struct device_node *ofn_sram;
-	struct resource res_bcom;
+	struct resource *res_bcom;
+	void __iomem *regs;
 
 	int rv;
 
 	/* Inform user we're ok so far */
 	printk(KERN_INFO "DMA: MPC52xx BestComm driver\n");
 
+	/* Get, reserve & map io */
+	regs = devm_platform_get_and_ioremap_resource(op, 0, &res_bcom);
+	if (IS_ERR(regs))
+		return PTR_ERR(regs);
+
 	/* Get the bestcomm node */
 	of_node_get(op->dev.of_node);
 
@@ -402,35 +407,13 @@ static int mpc52xx_bcom_probe(struct platform_device *op)
 	/* Save the node */
 	bcom_eng->ofnode = op->dev.of_node;
 
-	/* Get, reserve & map io */
-	if (of_address_to_resource(op->dev.of_node, 0, &res_bcom)) {
-		printk(KERN_ERR DRIVER_NAME ": "
-			"Can't get resource\n");
-		rv = -EINVAL;
-		goto error_sramclean;
-	}
-
-	if (!request_mem_region(res_bcom.start, resource_size(&res_bcom),
-				DRIVER_NAME)) {
-		printk(KERN_ERR DRIVER_NAME ": "
-			"Can't request registers region\n");
-		rv = -EBUSY;
-		goto error_sramclean;
-	}
-
-	bcom_eng->regs_base = res_bcom.start;
-	bcom_eng->regs = ioremap(res_bcom.start, sizeof(struct mpc52xx_sdma));
-	if (!bcom_eng->regs) {
-		printk(KERN_ERR DRIVER_NAME ": "
-			"Can't map registers\n");
-		rv = -ENOMEM;
-		goto error_release;
-	}
+	bcom_eng->regs = regs;
+	bcom_eng->regs_base = res_bcom->start;
 
 	/* Now, do the real init */
 	rv = bcom_engine_init();
 	if (rv)
-		goto error_unmap;
+		goto error_sramclean;
 
 	/* Done ! */
 	printk(KERN_INFO "DMA: MPC52xx BestComm engine @%08lx ok !\n",
@@ -439,10 +422,6 @@ static int mpc52xx_bcom_probe(struct platform_device *op)
 	return 0;
 
 	/* Error path */
-error_unmap:
-	iounmap(bcom_eng->regs);
-error_release:
-	release_mem_region(res_bcom.start, sizeof(struct mpc52xx_sdma));
 error_sramclean:
 	kfree(bcom_eng);
 	bcom_sram_cleanup();
@@ -463,10 +442,6 @@ static void mpc52xx_bcom_remove(struct platform_device *op)
 	/* Cleanup SRAM */
 	bcom_sram_cleanup();
 
-	/* Release regs */
-	iounmap(bcom_eng->regs);
-	release_mem_region(bcom_eng->regs_base, sizeof(struct mpc52xx_sdma));
-
 	/* Release the node */
 	of_node_put(bcom_eng->ofnode);
 
-- 
2.53.0

