Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874888;
	b=zbd9/EeQwOTHj8fEDWzu1spu+M396Vvbluh2GTYzUS2+RLZ9jr9p5cz6MiPKIa1Z36um
	 bQUz93vRPN2Rs28VmF1uLosbW3TemG1+SmprX3k7bzU9ZfOADlbgEBGGSryaadarCWCCr
	 7uRoeJG2cKV1olxfCLjDQhXowErPfMlahvwsY9U5AfrDzRnjpfNMM4sfNM4U/B9spd/La
	 vHUwH1IbveRz+cBjPnf7vYrXBdSPLT1BIjtObQqocxhL+CBaOf3DQKmVfhYGViUwgpgM6
	 +zkyWvrxUD+2uGJvLR97KeJVdrAvJPqyaNwTt41jfJPHiAXFM50VnyS1cd//cbqiWXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ahKNnQ0kiIXBQzuPaG87a4qdo1bZtDo93matYa3IOdc=;
	b=wpS2hHFG2dP+EvpFCw1LEfHuiEJhMnS1p4lBYNoq0FcJUNroXN1oEewq3R3odbBv3DYy
	 8ZqV3p9/Wru/BRyb9ZbZcnQhd/OOI53zUpCK/U7M06pWBQqcKwlrQmBX71e70z4b4thjb
	 tu32oozDXIxXXUsuFOwNlndyQsd7g8RxFOiAosmW0jDLjzdrnCO/zwgGJPxIhQkpF3FNh
	 846PcTWrzEMq2AkCNdKdeaqJSmFaEzK6Yprn/WVJuvVXM6snSM8NB0v2wxFMYD/PcwNUK
	 z742AHxrm7Bl0qFR9FEpx6Auy3s6KGKd9pxMLjQZASo+ScmPUC8IAEmjzC4/ST2z7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGHcacHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067E860C0449;
	Mon, 21 Dec 2026 17:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGHcacHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78E01F000DA;
	Mon, 21 Dec 2026 17:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874887;
	bh=ahKNnQ0kiIXBQzuPaG87a4qdo1bZtDo93matYa3IOdc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BGHcacHYwBPkztcjTYNPNH0CcJzX6tdgSdKM+kanvugC13S5VnCLQg00+OkjOkDnk
	 ubBhZOHgwLAUxliYfCoZH6Uhs/8KONo4whWYGj9eKlVp+rWi696YObkITaT3TDNDV/
	 uvAUJ/oIlLEg07BkNuY5PBT/GFUYwvtwQlcbc8G8aQM0UnZnIH+w8s9sZ6n1XX+Bsh
	 OQg/RjrKDyOXp7WV+DgdGFqEZhYgBGV6vhYcBP57OMVV6UvkfDcmBsRy2E07kaBEvD
	 8ww/IQ62apuk4F701/vadSjj0yNkfSpkHK+b5bAdM3gnSJOionQdg6cZ+myvoqCcuj
	 PwBoQKSHfs5yw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Aksh Garg <a-garg7@ti.com>,
	Sasha Levin <sashal@kernel.org>,
	lpieralisi@kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] PCI: keystone: Remove device links to PHY
Date: Mon, 21 Dec 2026 12:03:54 -0500
Message-ID: <20261221171316.1184659-919-sashal@kernel.org>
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

From: "vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>

[ Upstream commit 0e279797d044f1afc962bff4a76a02711525c3bc ]

This is a partial revert of the device link pieces from commit
49229238ab47 ("PCI: keystone: Cleanup PHY handling").

The trouble with this is that a PHY consumer driver dereferences fields
from struct phy, which will become no longer possible.

Since commit 987351e1ea77 ("phy: core: Add consumer device link support")
from 2019, the PHY core also adds a device link to order PHY provider and
consumer suspend/resume operations. The reverted functionality is from
2018 and is redundant with the PHY core now.

Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Reviewed-by: Aksh Garg <a-garg7@ti.com>
Link: https://patch.msgid.link/20260912161440.1032188-4-vladimir.oltean@nxp.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0e279797d044` to the checked-out `v7.3.6` tree.** Keystone
accepts a lane with no optional PHY, leaves its device-link pointer
`NULL`, and later passes that pointer to `device_link_del()` during
removal. The local implementation dereferences it. The AM654 endpoint
binding even gives an example with no PHY property. The patch eliminates
that teardown fault and a separate link-reference leak on probe failure.
It applies without adjustment and cross-compiles for arm64. [Keystone
removal](/home/sasha/linux-cve/drivers/pci/controller/dwc/pci-
keystone.c:1348) · [Device-link deletion](/home/sasha/linux-
cve/drivers/base/core.c:1019) · [AM654 endpoint
example](/home/sasha/linux-
cve/Documentation/devicetree/bindings/pci/ti,am65-pci-ep.yaml:64)

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 Record: | `PCI: keystone` · `Remove` · Drop the controller’s
private references to PHY device links. |
| 1.2 Record: | `Signed-off-by: Vladimir Oltean
<vladimir.oltean@nxp.com>` and `Signed-off-by: Bjorn Helgaas
<bhelgaas@google.com>`. `Reviewed-by: Aksh Garg <a-garg7@ti.com>`. The
`Link:` trailer points to the [original submission](https://patch.msgid.
link/20260912161440.1032188-4-vladimir.oltean@nxp.com). There are no
`Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
trailers. |
| 1.3 Record: | The author explains that Keystone has accessed `struct
phy` directly since `49229238ab47` and that `987351e1ea77` gave the PHY
core responsibility for suspend/resume ordering. The stated motivation
is a future change to `struct phy`. The message gives no crash trace,
affected release, or field report. |
| 1.4 Record: | There is a hidden fix. Probe explicitly accepts an
absent PHY. Removal assumes every lane acquired a link. The probe-error
loop makes a different incorrect assumption, stopping at the first empty
slot even when earlier slots hold references. |

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 Record: | One file, `drivers/pci/controller/dwc/pci-keystone.c`,
with **4 insertions and 27 deletions**. The changes affect `struct
keystone_pcie`, `ks_pcie_probe()`, and `ks_pcie_remove()`. |
| 2.2 Record: | The six hunks remove the structure member, remove the
probe-local pointer, remove allocation and per-lane link acquisition,
redirect the reset-GPIO error, redirect the PHY-enable error, and remove
manual deletion from both probe unwind and removal. PHY lookup errors
still propagate. |
| 2.3 Record: | **NULL dereference on removal.** `devm_kcalloc()` zeroes
the array and probe skips link creation for an absent PHY. Removal
deletes every slot. **Reference leak on probe failure.** With a
populated lower lane and an empty higher lane, the reverse cleanup loop
stops before dropping the lower lane’s private reference. The PHY core
drops only its own reference. [Probe loop](/home/sasha/linux-
cve/drivers/pci/controller/dwc/pci-keystone.c:1205) · [Error
unwind](/home/sasha/linux-cve/drivers/pci/controller/dwc/pci-
keystone.c:1341) · [Link reference increment](/home/sasha/linux-
cve/drivers/base/core.c:886) |
| 2.4 Record: | The patch removes the faulty bookkeeping at its source.
One behavior change matters for risk assessment. `phy_get()` logs a
debug message and returns the PHY if link creation fails. Keystone
previously made a second attempt and failed probe if that attempt
failed. The patched driver therefore can continue without the ordering
link in that failure case. [PHY core behavior](/home/sasha/linux-
cve/drivers/phy/phy-core.c:820) |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 Record: | Blame identifies `49229238ab47` as the origin of
optional lookup, skipped link slots, and both cleanup loops. Release-tag
ancestry places it first in v4.20. `ffdd27d36265` later changed the
allocator to `devm_kcalloc()` and preserved zero initialization. |
| 3.2 Record: | There is no `Fixes:` trailer. I inspected both commits
cited in the body and verified both are ancestors of local `HEAD`. Core
link management from `987351e1ea77` first appears in v5.6.
`1d7cb11e1090` subsequently made core link-creation failure nonfatal. |
| 3.3 Record: | Recent Keystone history includes module support, probe
error handling, and an OF-node reference fix. The private link loops
survive those changes. The candidate was submitted as patch 3/3 and
changes only Keystone. |
| 3.4 Record: | Oltean is listed as a Lynx SerDes PHY maintainer. His
path-limited PCI history includes the matching DRA7xx change and PHY-
header work. Helgaas is the listed PCI subsystem maintainer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:21116) |
| 3.5 Record: | The functional prerequisite is PHY-core consumer-link
management. It exists locally. Neither sibling PCI patch nor the future
PHY-header change is required to apply or build this one. |

### Phase 4 — Mailing-list evidence

| Step | Record |
|---|---|
| 4.1 Record: | `b4 dig` matched the exact patch ID. `-a` found v1 of
the controller-split series. Its cover letter identifies an earlier
combined v9 submission. Helgaas requested the split to resolve DRA7xx
conflicts. Garg reviewed the split series. An automated review raised
pre-existing PM, IRQ, and DWC teardown concerns. I found no objection to
removing the Keystone PHY links and no later Keystone revision in the
matched discussion. [Cover letter](https://lists.openwall.net/linux-
kernel/2026/09/12/660) · [Review thread](https://kernelthread.org/t/2026
0912161440.1032188-1-vladimir.oltean%40nxp.com) |
| 4.2 Record: | `b4 dig -w` confirmed that Helgaas, Manivannan
Sadhasivam, Garg, TI contributors, and the PCI, ARM, OMAP, and kernel
lists received the submission. Garg supplied the review trailer. |
| 4.3 Record: | The linked message is a patch submission. The retrieved
discussions and bug-report search yielded no Keystone hardware crash
report, sanitizer trace, or affected-user count. |
| 4.4 Record: | Patches 1/3 and 2/3 cover Cadence and DRA7xx. The link-
leak reports cited in the earlier discussion concern DRA7xx. The
evidence for the Keystone defects comes from the local Keystone code.
[Earlier series](https://kernelthread.org/t/20260810124315.433448-1-
vladimir.oltean%40nxp.com) |
| 4.5 Record: | Searches of the stable archive by exact Keystone subject
and by device-link terms returned no matches. I found no stable-specific
nomination or objection in the retrieved material. |

### Phase 5 — Code semantics

| Step | Record |
|---|---|
| 5.1 Record: | The modified functions are `ks_pcie_probe()` and
`ks_pcie_remove()`. No function is added. |
| 5.2 Record: | `ks_pcie_driver` registers both callbacks. The platform
bus invokes them during driver binding and removal. Both host and
endpoint configurations use these callbacks. [Callback
registration](/home/sasha/linux-cve/drivers/pci/controller/dwc/pci-
keystone.c:1362) · [Platform dispatch](/home/sasha/linux-
cve/drivers/base/platform.c:1481) |
| 5.3 Record: | `devm_phy_optional_get()` maps `-ENODEV` to `NULL`. For
a present PHY, `phy_get()` attempts the stateless link and devres later
calls `phy_put()`, which removes the core reference. The PHY power and
exit helpers accept `NULL`. In contrast, `device_link_del()` reaches
`device_link_test()`, which reads `link->flags`. [Optional
lookup](/home/sasha/linux-cve/drivers/phy/phy-core.c:874) · [Core
release](/home/sasha/linux-cve/drivers/phy/phy-core.c:727) · [Flags
access](/home/sasha/linux-cve/include/linux/device.h:1394) |
| 5.4 Record: | Administrative driver detach reaches the removal
callback through the driver core and platform bus. The sysfs unbind
attribute has mode `0200`. `CONFIG_DEBUG_TEST_DRIVER_REMOVE` can also
exercise removal after successful probe. I verified no unprivileged
trigger. [Unbind permissions](/home/sasha/linux-
cve/drivers/base/bus.c:235) · [Debug removal path](/home/sasha/linux-
cve/drivers/base/dd.c:741) |
| 5.5 Record: | The DRA7xx sibling already uses core-managed links in
this checkout. Its PHY lookup is mandatory. Keystone’s optional lookup
is what makes empty slots part of its normal input. [DRA7xx
lookup](/home/sasha/linux-cve/drivers/pci/controller/dwc/pci-
dra7xx.c:736) |

### Phase 6 — Local applicability

| Step | Record |
|---|---|
| 6.1 Record: | `git describe HEAD` returned **`v7.3.6`**, at
`1a0388846138`. The checked-in Keystone source contains both faulty
loops. Its blob matches the upstream patch’s preimage exactly. |
| 6.2 Record: | `git apply --check` passed. Applying the patch to a
temporary copy produced the exact upstream postimage, `bd736a1624bc`.
The patched driver cross-compiled for arm64 with Keystone host,
endpoint, and generic PHY support enabled. |
| 6.3 Record: | The local source and file history show no equivalent
Keystone fix. The related DRA7xx commit changes a different driver. |

### Phase 7 — Subsystem

| Step | Record |
|---|---|
| 7.1 Record: | **PERIPHERAL** in the requested classification. The code
is specific to TI Keystone/AM654 DesignWare PCIe controllers. [Driver
configuration](/home/sasha/linux-
cve/drivers/pci/controller/dwc/Kconfig:525) |
| 7.2 Record: | The path-limited 20-commit history shows active
DesignWare controller maintenance, including recent probe-error, PM, and
reference-leak fixes. Blame establishes that these particular Keystone
loops are longstanding. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 Record: | Affected users need a bound Keystone-family PCIe
controller with an absent optional per-lane PHY. The AM654 endpoint
binding supplies a concrete configuration example. |
| 8.2 Record: | The removal fault follows deterministically when the
callback visits an empty slot. The separate leak requires probe failure
with a populated slot below an empty one. Neither depends on race
timing. Field frequency is unknown. |
| 8.3 Record: | **CRITICAL** under the requested oops classification.
The source establishes a kernel NULL dereference during removal. A
hardware oops, system-wide panic, and exploitability were not verified.
|
| 8.4 Record: | **High benefit on affected configurations, low
regression risk.** The patch removes the invalid deletion and unbalanced
link reference. Normal link creation and release stay with the PHY core.
The residual risk is the nonfatal core link-creation failure described
in step 2.4. |

### Phase 9 — Stable rules and synthesis

| Step | Record |
|---|---|
| 9.1 Record: | **For inclusion:** a documented optional-PHY
configuration, a source-verified removal fault and error-path leak, an
existing core implementation, independent review, a clean apply, and a
successful build. **Against:** narrow hardware scope and the change in
behavior if core link creation fails. **Unresolved:** field incidence
and physical-board removal and suspend/resume testing. |
| 9.2 Record: | **1. Correct and tested — PASS.** The arm64 object
built, and an isolated test of the patched removal and PHY-disable
callbacks passed all six one- and two-lane presence combinations using
stubbed PM and PHY operations. **2. Real bug — PASS.** Optional lookup
can leave a slot empty. **3. Important issue — PASS.** Removal
dereferences that empty slot. **4. Small and contained — PASS.** One
driver, +4/−27. **5. No new feature or API — PASS.** Only private
bookkeeping is removed. **6. Applies locally — PASS.** Exact preimage
and postimage verified. |
| 9.3 Record: | No exception category is needed. This qualifies as a
runtime correctness fix. |
| 9.4 Record: | The removal fault gives this commit standalone stable
value on `v7.3.6`, independent of upstream’s planned PHY API change. |

### Verification

- **Phase 1.** Read the local Makefile, identified the release tag, and
  located the exact non-merge commit by a path-limited subject search.
  Compared its full message and trailers with the supplied text. The
  matching project directory had no `memory/` index.
- **Phase 2.** Checked `git show --numstat` and every diff hunk against
  the complete local probe and removal functions. Read the zeroing
  allocator, optional-PHY lookup, link reference increment, and deletion
  implementation.
- **Phase 3.** Ran line-limited blame, inspected the two cited commits
  and the later PHY-core error-handling change, checked ancestry against
  `HEAD` and release tags, and searched file and author history with
  path limits.
- **Phase 4.** Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Read the 10-message split thread and the 14-message earlier
  thread. Direct web fetches of lore failed, but `b4` recovered the
  correspondence. The archive’s mbox search returned no matching stable
  discussion and returned known messages for control queries.
- **Phase 5.** Semcode was unavailable. Used source searches and
  function bodies to trace platform callbacks, unbind permissions,
  devres cleanup, PHY calls, and the device-link dereference. Checked
  the sibling driver and DT bindings.
- **Phase 6.** Verified the local source hash, clean application, and
  patched hash. The first isolated build attempts lacked supporting
  kernel headers, a syscall table, and vDSO sources. After adding those
  files from the same `HEAD`, the build produced an AArch64 object. Its
  undefined symbols include the expected PHY helpers and no private
  device-link calls.
- **Phases 7–8.** Checked Kconfig, the OF match table, the endpoint
  binding example, the DesignWare directory history, and both cleanup
  loops. Ran the six-layout callback test against the patched functions.
  Physical-board behavior and affected-user counts remain unverified.
- **Phase 9.** Checked the findings against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8). The checkout’s driver source was unchanged by
  verification.

**YES**

 drivers/pci/controller/dwc/pci-keystone.c | 31 +++--------------------
 1 file changed, 4 insertions(+), 27 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-keystone.c b/drivers/pci/controller/dwc/pci-keystone.c
index 602516239a573..bd736a1624bc7 100644
--- a/drivers/pci/controller/dwc/pci-keystone.c
+++ b/drivers/pci/controller/dwc/pci-keystone.c
@@ -129,7 +129,6 @@ struct keystone_pcie {
 	int			num_lanes;
 	u32			num_viewport;
 	struct phy		**phy;
-	struct device_link	**link;
 	struct			device_node *msi_intc_np;
 	struct irq_domain	*intx_irq_domain;
 	struct device_node	*np;
@@ -1131,7 +1130,6 @@ static int ks_pcie_probe(struct platform_device *pdev)
 	enum dw_pcie_device_mode mode;
 	struct dw_pcie *pci;
 	struct keystone_pcie *ks_pcie;
-	struct device_link **link;
 	struct gpio_desc *gpiod;
 	struct resource *res;
 	void __iomem *base;
@@ -1202,31 +1200,17 @@ static int ks_pcie_probe(struct platform_device *pdev)
 	if (!phy)
 		return -ENOMEM;
 
-	link = devm_kcalloc(dev, num_lanes, sizeof(*link), GFP_KERNEL);
-	if (!link)
-		return -ENOMEM;
-
 	for (i = 0; i < num_lanes; i++) {
 		snprintf(name, sizeof(name), "pcie-phy%d", i);
 		phy[i] = devm_phy_optional_get(dev, name);
 		if (IS_ERR(phy[i])) {
 			ret = PTR_ERR(phy[i]);
-			goto err_link;
-		}
-
-		if (!phy[i])
-			continue;
-
-		link[i] = device_link_add(dev, &phy[i]->dev, DL_FLAG_STATELESS);
-		if (!link[i]) {
-			ret = -EINVAL;
-			goto err_link;
+			goto err;
 		}
 	}
 
 	ks_pcie->np = np;
 	ks_pcie->pci = pci;
-	ks_pcie->link = link;
 	ks_pcie->num_lanes = num_lanes;
 	ks_pcie->phy = phy;
 
@@ -1236,7 +1220,7 @@ static int ks_pcie_probe(struct platform_device *pdev)
 		ret = PTR_ERR(gpiod);
 		if (ret != -EPROBE_DEFER)
 			dev_err(dev, "Failed to get reset GPIO\n");
-		goto err_link;
+		goto err;
 	}
 
 	/* Obtain references to the PHYs */
@@ -1251,7 +1235,7 @@ static int ks_pcie_probe(struct platform_device *pdev)
 
 	if (ret) {
 		dev_err(dev, "failed to enable phy\n");
-		goto err_link;
+		goto err;
 	}
 
 	platform_set_drvdata(pdev, ks_pcie);
@@ -1338,25 +1322,18 @@ static int ks_pcie_probe(struct platform_device *pdev)
 	pm_runtime_disable(dev);
 	ks_pcie_disable_phy(ks_pcie);
 
-err_link:
-	while (--i >= 0 && link[i])
-		device_link_del(link[i]);
-
+err:
 	return ret;
 }
 
 static void ks_pcie_remove(struct platform_device *pdev)
 {
 	struct keystone_pcie *ks_pcie = platform_get_drvdata(pdev);
-	struct device_link **link = ks_pcie->link;
-	int num_lanes = ks_pcie->num_lanes;
 	struct device *dev = &pdev->dev;
 
 	pm_runtime_put(dev);
 	pm_runtime_disable(dev);
 	ks_pcie_disable_phy(ks_pcie);
-	while (num_lanes--)
-		device_link_del(link[num_lanes]);
 }
 
 static struct platform_driver ks_pcie_driver = {
-- 
2.53.0

