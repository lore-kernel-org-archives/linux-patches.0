Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874397;
	b=tXqteYtXS8LfcCzIgM+guSR2tfu4l96S8H8C0yfOuDG08pV+Dx/vFW8VC5VCVP6cxx6e
	 jeGvp4qmWkbrk7OOXhgTR7wF4ADfAUTr8OZOTxvC0Mm6Ui+fL+4U2lCvrrqS0n34qKeQK
	 IeV2KUXuGVBWIf9UwUp2h+PIUnuXra7bE/3mfpaK42PTCfRTZBKul044t1G0kGNTBMFBq
	 002AZLnHi7YFHb4qbSKkP4kzhDg7R/0JFYbQ3mncm/ZobTqDdS+E48K3dJfKmdsKUf4zc
	 Q/uuQGOO9Nzcv1/4JZzLH7wLjxHHbUmpFZyKcgOishK9hpxTKg0LH8vOdjzGMnOECfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=BG7NzjjJTIjBu6+Tp7ssEuf7PHCAsx3PD1ExCLD6NMY=;
	b=S3giZ8zYhTikDF2eBu894qKIEuia6VeJeLLsXvk0O1FrlfSFq2pGENIoSd91YetvZ1fM
	 cMSj21hupRHFCuAwUN0QQRW910qjsgtltxgvBPkpsoYV5NJjyweiMAMTjtePpcQXZ/A9V
	 nh+Snm6bASAnYZJXP2xlL7/ZOX8mNiklwEN3t7xScW8rqUcfDOsqjrMaAiXuZkDHOU4+c
	 WlYVeustKov+sJXfpHar3xt/UbE00iI/NbnebAPnfdklHAlKX3yEPabnbr7gL9HUn3MS1
	 cxn0qCU+7PQA5enFT9Yf0WldB8WpD7POT5QZJKrANapOs21AFhFdLLmHRAAdxnNuoYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7fTM+Fn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D68F607B8F7;
	Mon, 21 Dec 2026 17:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7fTM+Fn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0661F000DD;
	Mon, 21 Dec 2026 17:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874397;
	bh=BG7NzjjJTIjBu6+Tp7ssEuf7PHCAsx3PD1ExCLD6NMY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T7fTM+Fn3qcuu+hxdxyaA6/k5u7SuA3dfQIbUP5pYHXJSxKbTx8BjVremgFDrO6IG
	 B92HSD3bkrVscqd53eGyHCGEYRlrDg6/x1alohLcVm274ESmcKR6zG+OtQoU61SRup
	 HK93u7qo0GuBfOyRqaN5NjW1Fxihb6xfceq4PPjI2Q2iJv9lF8R8r1RQqn+5xY9X7/
	 oWAUC2i1gG3ycG9Jt5DtI/07Sr/K2eO/rsvI/9zN2IXUQ9ByvO+OFGpeh0itqkRG8T
	 IipPOCr5fjUOqAe9aEVH5GdmNnIDyJNuykka3R15AuP80M4dz5CqmlvzJ0dvYCs09J
	 pLk7gpd99UP6w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Richard Zhu <hongxing.zhu@nxp.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sasha Levin <sashal@kernel.org>,
	l.stach@pengutronix.de,
	lpieralisi@kernel.org,
	shawnguo@kernel.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] PCI: imx6: Update MPLLB bandwidth to improve i.MX95 Gen3 PCIe stability
Date: Mon, 21 Dec 2026 11:59:14 -0500
Message-ID: <20261221171316.1184659-639-sashal@kernel.org>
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

From: Richard Zhu <hongxing.zhu@nxp.com>

[ Upstream commit 5a642c81b31bbd426edceb071ba50839c225220a ]

Poor bandwidth margins are observed during i.MX95 Gen3 PCIe tests with the
default MPLLB_BANDWIDTH value (120). The margins worsened across voltage
and temperature (VT) variations and different test matrices, potentially
causing link stability issues.

Testing with MPLLB_BANDWIDTH value of 140 (0x8c) shows significant
improvement in bandwidth margins across all VT conditions and test
scenarios.

Implement PHY register write helper function and configure:

  - MPLLB_BW_OVRD_IN = 140 (0x8c) for improved bandwidth margin

  - MPLLB_BW_OVRD_EN to enable the override

This ensures robust PCIe Gen3 performance across all operating conditions.

Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
[mani: added regmap_read() to flush IMX95_PCIE_PHY_CR_PARA_SEL update]
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260803034319.992323-1-hongxing.zhu@oss.nxp.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5a642c81b31b` to the checked-out v7.3.6 tree.** This tree
uses the affected i.MX95 PHY initialization path for both root-port and
endpoint operation. NXP measured poor Gen3 bandwidth margin at the
hardware default of 120 and improved margin at 140 across the voltage
and temperature conditions tested. The patch applies cleanly, and the
patched arm64 driver compiles with both modes enabled. The evidence
establishes a hardware margin problem. Field link-drop frequency remains
unknown. [Upstream commit](https://git.kernel.org/linus/5a642c81b31bbd42
6edceb071ba50839c225220a) · [Author’s test report](https://patch.msgid.l
ink/20260803034319.992323-1-hongxing.zhu@oss.nxp.com)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `PCI: imx6:`, action `Update`. The stated
  intent is to improve i.MX95 Gen3 PCIe link stability by changing the
  PHY’s MPLLB bandwidth setting.
- **1.2 Record:** `Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>`,
  `Signed-off-by: Manivannan Sadhasivam
  <manivannan.sadhasivam@oss.qualcomm.com>`, `Signed-off-by: Bjorn
  Helgaas <bhelgaas@google.com>`, and `Reviewed-by: Frank Li
  <Frank.Li@nxp.com>`. The maintainer annotation credits Sadhasivam with
  adding the register readback. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailers. The sole `Link`
  points to the [v5 submission](https://patch.msgid.link/20260803034319.
  992323-1-hongxing.zhu@oss.nxp.com).
- **1.3 Record:** Gen3 testing exposed poor margin at 120, worsening
  with voltage and temperature variation. Zhu reported improvement at
  140 across all tested conditions and confirmed that the IC designers
  recommended that value. The message identifies possible link
  instability without reporting a particular outage, crash, or affected
  kernel release. [Author’s explanation](https://lore.kernel.org/r/GV2PR
  04MB12019E9D17DCA17033C81373E8CC92@GV2PR04MB12019.eurprd04.prod.outloo
  k.com)
- **1.4 Record:** “Improve” describes a hardware workaround. The
  measured quantity was PHY bandwidth margin. The submission makes no
  throughput claim.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/pci/controller/dwc/pci-imx6.c`,
  **38 insertions, zero deletions**. The patch adds register definitions
  and the private helper `imx95_pcie_phy_write()`, then modifies
  `imx95_pcie_init_phy()`. [Committed diff](https://git.kernel.org/linus
  /5a642c81b31bbd426edceb071ba50839c225220a)
- **2.2 Record:** The definitions identify the indirect address and data
  registers and the two MPLLB registers. The helper enables indirect
  access, sets the 16-bit address, and writes the data. Previously, the
  initializer selected the parallel PHY interface and returned. It now
  reads the selector register back, waits 200 µs once, writes `0x008c`
  to PHY register `0x2005`, then writes `BIT(10)` to `0x2004` to enable
  the override.
- **2.3 Record:** Hardware configuration workaround. The existing driver
  leaves MPLLB at the silicon default. The fix programs the tested value
  before enabling it. Zhu explained that the delay after interface
  selection is required for PHY writes to take effect. [Timing discussio
  n](https://lore.kernel.org/r/GV2PR04MB120191536F2B3F4B093719D418CC92@G
  V2PR04MB12019.eurprd04.prod.outlook.com)
- **2.4 Record:** The implementation matches that sequence and is
  confined to i.MX95 initialization. Its concrete costs are a 200 µs
  busy-wait per initialization and additional MMIO accesses. The helper
  does not propagate register-access errors. An automated reviewer
  questioned the separate enable and address updates. Zhu explicitly
  confirmed that the hardware access procedure requires those two steps.
  [Author’s response](https://lore.kernel.org/r/GV2PR04MB12019A317C069FC
  97540B6F758CFF2@GV2PR04MB12019.eurprd04.prod.outlook.com)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the parallel-interface selection and
  root-port callback to `f5c04da3a12b0`. Commit `b7d67c6130ee0` wired
  the same initializer into endpoint mode. Both first appeared in the
  v6.9 development cycle and are ancestors of local `HEAD`. This dates
  the driver path that leaves the default in use.
- **3.2 Record:** There is no `Fixes` target. Inspection of
  `f5c04da3a12b0` independently confirms that the original i.MX95
  initializer selected the interface without programming MPLLB.
- **3.3 Record:** Recent local changes include i.MX95 runtime PM
  (`c2b9620359b75`), reference-clock sequencing (`0c26b1c34d12d`,
  `9dda3f83ba677`), and a change to the position of clock enable
  (`c9dc7d730319a`). The nearby probe resource and NULL-clock-name fixes
  do not implement the override.
- **3.4 Record:** `MAINTAINERS` names Richard Zhu as an i.MX PCIe driver
  maintainer. His path-limited history includes the i.MX95 reference-
  clock and runtime-PM changes above. Frank Li, who reviewed this fix,
  authored the original root-port and endpoint support. [Driver
  maintainers](/home/sasha/linux-cve/MAINTAINERS:20887)
- **3.5 Record:** I found no missing prerequisite. The callback, MMIO
  regmap and interface selector exist locally. The candidate supplies
  its own private helper and register definitions. Clean application and
  compilation confirm source-level independence.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched v5. The archive contains v1 through
  v5. Review refined register naming, kept interface selection in the
  initializer, moved the delay out of the write helper, and clarified
  the old and new values. Sadhasivam added the readback before the delay
  when applying v5. I found no human NAK or later revision in the
  retrieved discussion. [v1
  submission](https://lists.openwall.net/linux-kernel/2026/07/06/433) ·
  [v5 and maintainer follow-up](https://lkml.iu.edu/2609.1/08188.html)
- **4.2 Record:** `b4 dig -w` returned v4, so I checked the actual v5
  headers. Recipients included Frank Li, Lucas Stach, Lorenzo Pieralisi,
  Krzysztof Wilczyński, Manivannan Sadhasivam, Rob Herring and Bjorn
  Helgaas, plus the PCI, ARM, i.MX and kernel lists. Li supplied the
  formal review. [v5 headers](https://lists.openwall.net/linux-
  kernel/2026/08/03/221)
- **4.3 Record:** The linked message is the author’s hardware test
  report. I found no separate field incident, affected-user count,
  numerical margin measurements, or independent hardware `Tested-by`.
  The observed result is the margin improvement. [Test report](https://p
  atch.msgid.link/20260803034319.992323-1-hongxing.zhu@oss.nxp.com)
- **4.4 Record:** The final submission is a single patch. `b4` also
  surfaced runtime-PM and i.MX6Q/DL boot-hang messages from earlier
  mailings. The final diff and local build establish that those patches
  need not accompany this backport. [Final submission](https://patch.msg
  id.link/20260803034319.992323-1-hongxing.zhu@oss.nxp.com)
- **4.5 Record:** I found no stable nomination or technical objection to
  backporting in the retrieved review. Direct stable-archive queries
  returned HTTP 403, and stable-filtered `b4` queries returned server
  errors. A separate stable-list discussion therefore remains
  unverified.

### Phase 5 — Code semantics

- **5.1 Record:** The affected functions are `imx95_pcie_init_phy()` and
  the new `imx95_pcie_phy_write()`.
- **5.2 Record:** Only the `IMX95` and `IMX95_EP` driver-data entries
  select this initializer. `imx_pcie_host_init()` invokes the callback.
  The new helper has exactly two call sites, both in that initializer.
  [Callback dispatch](/home/sasha/linux-
  cve/drivers/pci/controller/dwc/pci-imx6.c:1435) · [Root-port
  entry](/home/sasha/linux-cve/drivers/pci/controller/dwc/pci-
  imx6.c:2172) · [Endpoint entry](/home/sasha/linux-
  cve/drivers/pci/controller/dwc/pci-imx6.c:2230)
- **5.3 Record:** The helper calls `regmap_update_bits()` twice and
  `regmap_write()` once. The initializer adds `regmap_read()` and
  `udelay()`. The i.MX95 `app` resource uses an MMIO regmap with no
  register cache configured, so the selector readback reaches the
  device. [Regmap setup](/home/sasha/linux-
  cve/drivers/pci/controller/dwc/pci-imx6.c:1915)
- **5.4 Record:** Root-port probe reaches the initializer through
  `dw_pcie_host_init()` and its host `.init` callback. Endpoint probe
  reaches it through `imx_add_pcie_ep()` directly calling
  `imx_pcie_host_init()`. Root-port system resume also repeats
  initialization when `dw_pcie_resume_noirq()` finds the controller
  suspended. These are device-lifecycle paths. I found no direct
  unprivileged syscall trigger. [Probe branches](/home/sasha/linux-
  cve/drivers/pci/controller/dwc/pci-imx6.c:1996) · [Endpoint
  setup](/home/sasha/linux-cve/drivers/pci/controller/dwc/pci-
  imx6.c:1665) · [Resume dispatch](/home/sasha/linux-
  cve/drivers/pci/controller/dwc/pcie-designware-host.c:1297)
- **5.5 Record:** `imx95_pcie_core_reset()` already uses register
  readback before a microsecond delay. The older `pcie_phy_write()` uses
  a different DBI/acknowledgment protocol. I found no equivalent i.MX95
  MPLLB override in the local PCI or Freescale PHY drivers. [Reset
  sequence](/home/sasha/linux-cve/drivers/pci/controller/dwc/pci-
  imx6.c:942) · [Older PHY helper](/home/sasha/linux-
  cve/drivers/pci/controller/dwc/pci-imx6.c:396)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The local initializer selects
  `IMX95_PCIE_PHY_CR_PARA_SEL` and returns without programming MPLLB.
  The i.MX95 device tree sets a Gen3 maximum, and the 19×19 EVK enables
  both root ports. [Local initializer](/home/sasha/linux-
  cve/drivers/pci/controller/dwc/pci-imx6.c:277) · [Gen3
  setting](/home/sasha/linux-
  cve/arch/arm64/boot/dts/freescale/imx95.dtsi:1991) · [EVK
  configuration](/home/sasha/linux-
  cve/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts:586)
- **6.2 Record:** `git apply --check --index` passed without
  adjustments. I applied the exact patch to a temporary copy of the
  local source and cross-compiled `pci-imx6.o` for arm64 with
  `CONFIG_PCI_IMX6_HOST=y` and `CONFIG_PCI_IMX6_EP=y`. I also checked
  the clock-order difference: local `HEAD` runs `.init_phy` before
  `imx_pcie_clk_enable()`, and current mainline contains the fix with
  that same ordering. Hardware operation under this ordering was not
  independently retested here.
- **6.3 Record:** Path-limited message and diff-history searches found
  no earlier or alternate MPLLB fix in this checkout. The separate
  `ERR051624` workaround in the same function sets auxiliary-power
  detection and leaves MPLLB untouched.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by reach. This is the NXP i.MX95
  DesignWare PCIe controller driver. Its affected hardware serves both
  root-port and endpoint roles.
- **7.2 Record:** The subsystem is actively maintained. The last 20
  local DesignWare changes include controller fixes, and the i.MX driver
  history includes recent work on clocks, power management, and probe
  error paths.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is i.MX95 systems using this
  PCIe driver. The workaround executes in both controller roles
  regardless of negotiated speed. The reported test benefit concerns
  Gen3.
- **8.2 Record:** The observed condition was Gen3 operation across
  voltage and temperature variations. Programming occurs during normal
  controller initialization and qualifying root-port resume. The
  likelihood of a field failure at a given operating point is unknown.
- **8.3 Record:** **MEDIUM** severity on the available evidence.
  Inadequate margin was measured and matters to link reliability. The
  record does not establish a crash, data loss, or observed field
  disconnect.
- **8.4 Record:** **Favorable benefit-to-risk ratio.** The affected
  hardware gains a measured margin improvement using the silicon team’s
  recommended setting. Regression exposure is limited to i.MX95
  initialization. Residual risk comes from unconditional programming
  across link speeds, the full write to the override register, and the
  absence of an independent local hardware run.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for inclusion is the measured hardware
  defect, designer-recommended correction, maintainer and reviewer
  scrutiny, affected local code, clean application, and successful arm64
  build. Limitations are the lack of published quantitative margins,
  field failure rate, and independent testing of the final readback-
  inclusive patch on this checkout.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Vendor hardware testing
  supports 140. The committed sequence implements that setting and
  builds locally. |
  | Real bug affecting users | PASS | The driver leaves supported Gen3
  hardware at a setting with measured poor margin. |
  | Important issue | PASS | PCIe link reliability is a hardware-
  correctness issue of medium demonstrated severity. |
  | Small and contained | PASS | 38 added lines in one controller
  driver. |
  | No new feature or public API | PASS | Private register programming
  within an existing callback. |
  | Applies to this tree | PASS | Exact patch applied and the patched
  driver cross-compiled. |

- **9.3 Record:** The applicable exception is a **hardware-specific
  workaround** for an existing supported device.
- **9.4 Record:** The measured margin improvement and narrow
  implementation justify backporting the upstream patch unchanged to
  v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `git describe HEAD`, `HEAD` SHA and
Makefile version. A search of the local `master` branch missed the
candidate. A file-scoped, non-merge search of upstream history found
`5a642c81b31b`. `git show` confirmed the subject, author, body and
trailers. |
| 2 | Compared the supplied blob IDs and inspected the committed diff
and numstat. Both show the register definitions, private writer,
selector readback, one delay and two writes, totaling `+38/−0`. |
| 3 | Ran line-limited blame on the initializer and both callback
entries. Inspected the original support commits, checked their ancestry
against `HEAD` and release tags, and reviewed file- and author-scoped
logs plus `MAINTAINERS`. |
| 4 | Ran `b4 dig` in normal, `-a`, `-w`, and `-m` modes. Some lookups
failed or matched v4. Cross-checked the exact message IDs, retrieved
revision mail, v5 headers, reviewer replies and archive mirrors. The
author explicitly confirmed the two-step address procedure. Direct
stable-archive access remained blocked on retry. |
| 5 | Used `git grep`, `rg` and source inspection to trace both
callbacks through probe and resume. Checked the regmap configuration,
sibling write protocol and reset readback sequence. |
| 6 | Compared candidate-parent, local and current upstream driver code.
Ran scoped searches for the register values and margin fix. Ran the
indexed apply check and built the patched driver in a temporary tree.
Verified the configuration and resulting AArch64 ELF object. The tracked
checkout remained clean. |
| 7 | Read the i.MX PCIe and PCI maintainer entries, driver Kconfig and
Makefile, and the last 20 DesignWare commits. |
| 8 | Cross-checked the scope and trigger against the author’s test
report, driver-data tables, initialization paths, SoC device tree and
enabled EVK root ports. Independent hardware results, quantitative
margins and field incidence remain **unverified**. |
| 9 | Compared those findings against the checked-out stable rules,
including their explicit allowance for hardware quirks. |

**YES**

 drivers/pci/controller/dwc/pci-imx6.c | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
index 9c8f39420b362..6dae9a97afeea 100644
--- a/drivers/pci/controller/dwc/pci-imx6.c
+++ b/drivers/pci/controller/dwc/pci-imx6.c
@@ -80,6 +80,18 @@
 #define IMX95_SID_MASK				GENMASK(5, 0)
 #define IMX95_MAX_LUT				32
 
+#define IMX95_PCIE_PHY_REG_ADDR			0x3008
+#define IMX95_PCIE_PHY_REG_EN			BIT(31)
+#define IMX95_PCIE_PHY_REG_ADDR_MASK		GENMASK(15, 0)
+
+#define IMX95_PCIE_PHY_REG_DATA			0x300c
+
+#define IMX95_PCIE_PHY_MPLLB_OVRD_IN		0x2004
+#define IMX95_PCIE_PHY_MPLLB_OVRD_BW_EN		BIT(10)
+
+#define IMX95_PCIE_PHY_MPLLB_BW_IN		0x2005
+#define IMX95_PCIE_PHY_MPLLB_BW_VAL		0x8c
+
 #define IMX95_PCIE_RST_CTRL			0x3010
 #define IMX95_PCIE_COLD_RST			BIT(0)
 
@@ -274,8 +286,19 @@ static int imx95_pcie_select_ref_clk_src(struct imx_pcie *imx_pcie)
 	return 0;
 }
 
+static void imx95_pcie_phy_write(struct imx_pcie *imx_pcie, int addr, u16 data)
+{
+	regmap_update_bits(imx_pcie->iomuxc_gpr, IMX95_PCIE_PHY_REG_ADDR,
+			   IMX95_PCIE_PHY_REG_EN, IMX95_PCIE_PHY_REG_EN);
+	regmap_update_bits(imx_pcie->iomuxc_gpr, IMX95_PCIE_PHY_REG_ADDR,
+			   IMX95_PCIE_PHY_REG_ADDR_MASK, addr);
+	regmap_write(imx_pcie->iomuxc_gpr, IMX95_PCIE_PHY_REG_DATA, data);
+}
+
 static int imx95_pcie_init_phy(struct imx_pcie *imx_pcie)
 {
+	u32 val;
+
 	/*
 	 * ERR051624: The Controller Without Vaux Cannot Exit L23 Ready
 	 * Through Beacon or PERST# De-assertion
@@ -294,6 +317,21 @@ static int imx95_pcie_init_phy(struct imx_pcie *imx_pcie)
 			IMX95_PCIE_PHY_CR_PARA_SEL,
 			IMX95_PCIE_PHY_CR_PARA_SEL);
 
+	/* Flush the IMX95_PCIE_PHY_CR_PARA_SEL update */
+	regmap_read(imx_pcie->iomuxc_gpr, IMX95_PCIE_SS_RW_REG_0, &val);
+
+	/*
+	 * A delay is required between the assertion of
+	 * IMX95_PCIE_PHY_CR_PARA_SEL and subsequent PHY register write
+	 * operation to ensure values are successfully written.
+	 */
+	udelay(200);
+
+	imx95_pcie_phy_write(imx_pcie, IMX95_PCIE_PHY_MPLLB_BW_IN,
+			     IMX95_PCIE_PHY_MPLLB_BW_VAL);
+	imx95_pcie_phy_write(imx_pcie, IMX95_PCIE_PHY_MPLLB_OVRD_IN,
+			     IMX95_PCIE_PHY_MPLLB_OVRD_BW_EN);
+
 	return 0;
 }
 
-- 
2.53.0

