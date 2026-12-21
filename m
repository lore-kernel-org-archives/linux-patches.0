Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874344;
	b=Zzhz5XYwkmL0yXV62aOYdco6vTlN/sq89mG/DbpjLjYjQ5+TXkcmbjSCz5z8AGjZFKeO
	 xvu1pgOhDMC2gM2BdSWwf2kqrrIs7IEhrlngO+V/tg3Yld9qDa+/MzCtObXEGwmgqXMPd
	 nHKrd0UZOsV7psL6wKdAJ1KfLd0fN4S97S/UjUfArdhYDA4aLbCuJCKEiYph6D4VdYDAf
	 iQfnZNOAFq6UMt0UNx4l5osbJuako/1m4muT36/cKB2RkeewsNm/IaTn7D0CP/Xvfd7iq
	 Qlcf3y9cWXMFm5wg5oDOHhsoTT1evFIQCwyIlzrAHI436RhBQZKW0nl/3B09rWAXBDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ddSq+Km3oSe5aNUrAaIkwlbj1wsLWzNIfgKR2OO2fs8=;
	b=xamK88/tHhAa/wr9IgLjwFg6mESxkVPMXCbQislgmczMSN8VrypkK8ENoOlB8O0Fvwkb
	 3VFJMkH8FRUBrUmjcfIWmc96X6KQQxAC2Ku96uMm8e6X3wL+aPt2W1l7OIwDp4UfgpjoJ
	 jSigfrkMwPIIV+ZWSymQXVYUfe/kQ2YIQBLkPs1HuN7bc4qDFu3P9XlKYueEbuW5EDo5B
	 fkaIX88GCIFPAA1uu3mkNcfmYgjSY5MA7rMG9Euoe0u6jLuxVcchAzw/K5asB0zeuxgdl
	 AtDjpmBXTC0wNzZl7XRt4Pp+jZXt1xwldCIfG/5dduypLQ7p+caYB8BwWvTWU2LLCfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzEMeaVg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8E3609CB1E;
	Mon, 21 Dec 2026 17:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzEMeaVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5AF1F000DD;
	Mon, 21 Dec 2026 17:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874344;
	bh=ddSq+Km3oSe5aNUrAaIkwlbj1wsLWzNIfgKR2OO2fs8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EzEMeaVg+/pY8zQ/lFDoysUv59qI/JBUfAE3pvzxjg1MKRjy4uxwgqQ8+HOASIMlD
	 aApDU/6FJxIqpBo2L2aVM3E+8acBQahTNFZv92eNDbr2sKTQ4rsldOcX39JKY4q8yH
	 F1Vdrc1KeG82HRDxs42M4xUhLvUZcrW4r+6eIOxoJNb04EsnznoZDrZaQFP6ve3m9Y
	 v4e5+XM7XgEPNTQn7NKz+9p4P8P1qtOIDLj0R2BHHsujiTiB6wsMs9mET4J1p5LhBn
	 Lt8Li9gA3TQsyHXL96sHmb7/b5md6me/ROcznoHOm2GvH99J+W889xduW5qgYwz/IG
	 omvsJe0WHdPBw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Aaron Kling <webgeek1234@gmail.com>,
	Thierry Reding <treding@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	robh+dt@kernel.org,
	krzysztof.kozlowski+dt@linaro.org,
	thierry.reding@gmail.com,
	jonathanh@nvidia.com,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] arm64: tegra: Enable DMA Support on Tegra194 QSPI
Date: Mon, 21 Dec 2026 11:58:45 -0500
Message-ID: <20261221171316.1184659-610-sashal@kernel.org>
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

From: Aaron Kling <webgeek1234@gmail.com>

[ Upstream commit 9263ab9369b26dd8b8f210e114084640bf9bf5b1 ]

Without dma enabled pio mode is used and flash storage such as the one
on the p3668 module times out and cannot complete any transfers. In some
cases, these timeouts cause hangs and cbb faults.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Tegra194 QSPI nodes in this 7.3.6 tree still have no DMA channels,
so the SPI NOR on the Jetson Xavier NX board stays in PIO and times out.
The driver change this device-tree update depends on is already present,
and the four-line addition matches the hardware description that landed
upstream.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [arm64: tegra / device tree] [Enable] [DMA on both Tegra194 QSPI
controllers]. The verb is “enable,” but the body describes a hardware
failure, not a new feature.

**Step 1.2**
Tags present:
- `Signed-off-by: Aaron Kling <webgeek1234@gmail.com>` (author)
- `Signed-off-by: Thierry Reding <treding@nvidia.com>` (Tegra
  maintainer, applied the patch)

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`,
`Link:`, or `Cc: stable`. Absence of `Fixes:` and `Cc: stable` is
expected for this review. No syzbot report.

**Step 1.3**
Record: Without `dmas` / `dma-names`, the controller stays in PIO. SPI
NOR on the p3668 module (Jetson Xavier NX) cannot finish transfers: they
time out, and some timeouts hang the machine with CBB (control-backbone)
faults. Root cause given by the author: PIO is used because DMA was
never described in the SoC dtsi. No kernel version range is stated in
the message.

The v2 cover letter (25 May 2026) adds that this is specifically the SPI
NOR on Xavier NX, that reads and writes work once DMA is enabled, and
that the companion driver change is required because enabling DMA
against the SPI device’s address space produces MMU faults.

**Step 1.4**
Record: This is a device-tree bug fix written as “enable.” The DMA
engine and the `rx`/`tx` names already exist in the driver and in the
binding. The patch only fills in the missing hardware description.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `arch/arm64/boot/dts/nvidia/tegra194.dtsi`, +4/−0. Two
hunks, both in `spi@3270000` (QSPI0) and `spi@3300000` (QSPI1). Scope:
single-file device-tree property addition.

**Step 2.2**
Before: each QSPI node has clocks, resets, and `status = "disabled"`,
and no DMA. After: both nodes also have

- QSPI0: `dmas = <&gpcdma 5>, <&gpcdma 5>;` `dma-names = "rx", "tx";`
- QSPI1: `dmas = <&gpcdma 6>, <&gpcdma 6>;` `dma-names = "rx", "tx";`

Same channel for rx and tx, which is the pattern already used by the I2C
and UART nodes in this file. Nodes stay disabled until a board enables
them.

**Step 2.3**
Record: [Device-tree hardware description fix] [missing DMA request
lines force PIO]. Category (h): hardware description, not a lock,
refcount, or memory-safety change in C.

**Step 2.4**
The change is four lines and matches
`Documentation/devicetree/bindings/spi/nvidia,tegra210-quad.yaml`:
`dmas` is optional, `dma-names` must be `"rx", "tx"`, and `iommus` is
forbidden on `nvidia,tegra194-qspi`. v1 had also added `iommus` and
`dma-coherent` on the QSPI nodes; v2 dropped those, which is what the
binding requires. Channels 5 and 6 are not used by any other `gpcdma`
client in this dtsi, and `dma-channel-mask = <0xfffffffe>` on `gpcdma`
only excludes channel 0. Regression risk is limited to Tegra194 boards
that enable QSPI and then issue transfers larger than the 64-word FIFO;
those transfers move from PIO to GPCDMA. The in-tree board that enables
QSPI is the one the patch fixes.

## Phase 3: Git history

**Step 3.1**
Record: QSPI0 was added without DMA by `96ded827a2e8da` (“arm64: tegra:
Add QSPI nodes on Tegra194”, 27 Jan 2021) and is an ancestor of HEAD.
QSPI1’s current node text is from the 2022 sort commit `79ed18d9ece474`.
The missing properties have been absent since the nodes were introduced.

**Step 3.2**
No `Fixes:` tag. Not applicable. The omission dates to the node addition
above, not to a later regression.

**Step 3.3**
Recent `tegra194.dtsi` history is unrelated (SMMU, PCIe ASPM, UART DMA,
GIC cells). `git log --grep='Tegra194 QSPI' --` those paths is empty:
this fix is not already in the tree. It is patch 2/2 of “Enable DMA
Support on Tegra194 QSPI.” Patch 1/2 is already here (next step).

**Step 3.4**
Aaron Kling is a recurring Tegra device-tree contributor in this tree
(display SMMU, Tegra210 OPP/NVDEC, Jetson Nano), not the subsystem
maintainer. Thierry Reding is the binding maintainer and applied this
patch on 18 Aug 2026 (“Applied now, thanks”).

**Step 3.5**
Dependency: `f469138a77ac5` (“spi: tegra210-quad: Allocate DMA memory
for DMA engine”, author date 25 May 2026, committed 1 Jun 2026) is an
ancestor of HEAD. It is the same series’ patch 1/2 (`Suggested-by:
Thierry Reding`). It points `dma_alloc_coherent()` / map / unmap at
`dmaengine_get_dma_device()` so mappings use the GPCDMA device, which
already has `iommus = <&smmu TEGRA194_SID_GPCDMA_0>` and `dma-coherent`.
The cover letter states that enabling DMA without that change causes MMU
faults. That prerequisite is already in this tree, so the device-tree
patch stands alone here.

`nvidia,tegra194-qspi` uses `tegra186_qspi_soc_data`, where `has_ext_dma
= true`. `tegra_qspi_init_dma()` calls `dma_request_chan(dev, "rx")` and
`"tx"`. With no `dmas` property that returns an error other than
`-EPROBE_DEFER`, the driver logs “falling back to PIO” and leaves
`use_dma` false. Transfers then take
`tegra_qspi_start_cpu_based_transfer()`. Timeouts hit
`wait_for_completion_timeout()`, `WARN_ON_ONCE`, “transfer timeout”, a
PIO stop, and `tegra_qspi_reset()`.

## Phase 4: Mailing list

`b4 dig` was not run: this commit is not in the local history and the
review packet did not include a SHA. Lore returned HTTP 403. The thread
was read from the openwall archive.

**Step 4.1**
Record: v2 cover https://lists.openwall.net/linux-kernel/2026/05/25/310,
patch 2/2 at `.../309`, message id `20260525-tegra194-qspi-
iommu-v2-2-a11c53f804b2@gmail.com`. v1 (15 May 2026) was a 3-patch
series that also added `iommus` and `dma-coherent` on the QSPI nodes. v2
dropped the binding patches and those properties and added the driver
change. Thierry applied v2 unchanged on 18 Aug 2026. No NAK on v2. The
applied text matches v2 and current mainline `tegra194.dtsi` (QSPI0 has
`dmas = <&gpcdma 5>, <&gpcdma 5>`). No reviewer `Cc: stable` was found
in the messages that were retrieved.

**Step 4.2**
To/Cc included Thierry Reding, Jonathan Hunter (Tegra maintainers), the
original QSPI driver author Sowjanya Komatineni, Mark Brown (SPI), and
the devicetree, linux-tegra, and linux-spi lists.

**Step 4.3**
No separate bugzilla or syzbot report. The cover letter is the bug
report: every SPI NOR transfer on Xavier NX times out, and some CBB
faults lock the unit. The author says the same series was tested on
Tegra194 (cover letter says p3518; the patch text says p3668) and on
Tegra210 / p3450. p3518 is not a board file in this tree. The in-tree
Xavier NX devkit is `tegra194-p3509-0000+p3668-0000.dts`, which includes
`tegra194-p3509-0000.dtsi` and sets `spi@3270000` okay with a
`jedec,spi-nor` flash at 102 MHz, quad width.

**Step 4.4**
The series is two patches. Patch 1 is already in 7.3.6. Patch 2 is the
change under review. v1’s extra IOMMU properties were intentionally not
part of what was applied.

**Step 4.5**
No stable-list discussion was retrieved (lore 403). Nothing in the
thread says the patch was rejected for stable.

## Phase 5: Code semantic analysis

**Step 5.1**
No C function is modified. The properties are consumed by
`tegra_qspi_init_dma()` and, once `use_dma` is set, by
`tegra_qspi_start_transfer_one()` (`use_dma && total_fifo_words >
QSPI_FIFO_DEPTH`, FIFO depth 64).

**Step 5.2**
`tegra_qspi_init_dma()` is called only from probe. QSPI0 is enabled by
the p3509 carrier dtsi, which the Xavier NX developer-kit dts includes.
QSPI1 is not enabled by any Tegra194 board dts in this tree. Both
controllers are `status = "disabled"` in the SoC dtsi, so other Tegra194
boards are unaffected until they enable the node.

**Step 5.3**
Probe requests the `"rx"` and `"tx"` channels from `&gpcdma`. The GPCDMA
node is `dma-coherent` and sits on `TEGRA194_SID_GPCDMA_0`. After the
driver fix already in this tree, coherent allocations and maps use that
DMA engine device.

**Step 5.4**
Reachable whenever the QSPI driver probes and a SPI NOR (or other
client) transfers. On the Xavier NX devkit that is normal boot and any
flash access, not a debug-only path. An unprivileged user who can read
that MTD/block device can exercise it; the failure also happens during
normal system use of the module flash.

**Step 5.5**
Other Tegra194 peripherals in the same dtsi already use `dmas = <&gpcdma
N>, <&gpcdma N>` with `dma-names = "rx", "tx"`. Tegra234 QSPI is a
different design (`has_ext_dma = false`, internal DMA, `iommus` on the
controller) and is out of scope. No second Tegra194 QSPI node was left
without the same properties; both controllers are updated.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`, `PATCHLEVEL =
3`, `SUBLEVEL = 6`). Both QSPI nodes exist and still have no `dmas` /
`dma-names` (QSPI0 at lines 916–927, QSPI1 at 1006–1017). The bug is
present. The nodes have been in the tree since the 5.12 era.

**Step 6.2**
The surrounding properties (`resets = <&bpmp TEGRA194_RESET_QSPI0/1>;`
then `status = "disabled";`) match the patch context. Expected to apply
cleanly with a line-number offset. `gpcdma` exists with `#dma-cells =
<1>`.

**Step 6.3**
No earlier “Enable DMA Support on Tegra194 QSPI” commit on these files.
The driver half, `f469138a77ac5`, is already an ancestor. Upstream
master already contains these four lines; 7.3.6 does not.

## Phase 7: Subsystem

**Step 7.1**
Record: [arm64 Tegra device tree / SPI] [platform-specific, but the
affected board’s on-module flash does not work]. Not core mm/vfs, and
not a staging driver.

**Step 7.2**
`tegra194.dtsi` is still actively updated in this tree (SMMU, PCIe, UART
DMA, GIC). The QSPI description itself has been stable and incomplete
since 2021.

## Phase 8: Impact and risk

**Step 8.1**
Record: [platform-specific] Tegra194 boards that enable QSPI. In this
tree that is the Jetson Xavier NX developer kit (p3668 module + p3509
carrier) SPI NOR on QSPI0.

**Step 8.2**
Trigger: any transfer while the driver is stuck in PIO because channel
request failed. The author reports every flash transfer times out, not
only a rare race. Not a privilege boundary; it breaks the storage device
and can lock the machine.

**Step 8.3**
Record: [SPI transfer timeouts, controller reset, and CBB faults that
lock the unit] [CRITICAL for that board: storage unusable and occasional
full-system hang]. Severity is not a universal kernel oops, but it is a
real hang and a dead storage device on a supported devkit.

**Step 8.4**
Benefit: restores the on-module flash and removes the hang on a
supported board, using DMA the driver has implemented for years. Risk:
four device-tree lines, channels free, binding-legal, and the MMU fix
they depend on is already in 7.3.6. Benefit outweighs risk.

## Phase 9: Synthesis

**For backporting**
- Real failure: flash timeouts, hangs, and CBB faults on Xavier NX.
- Device-tree correction for hardware the driver already supports.
  Stable rules allow this class of DT fix.
- Four lines, no new API, no new driver, nodes remain disabled by
  default.
- Maintainer applied it; v2 addressed the v1 IOMMU mistake; mainline has
  the same change.
- The companion driver patch that prevents MMU faults is already in this
  tree.
- Channel IDs do not collide, and the GPCDMA mask allows them.

**Against**
- Only Tegra194 QSPI users are affected, and only one in-tree board
  enables the controller.
- No `Fixes:` or stable tag, and no independent syzbot report. Those are
  not reasons to reject.
- Cover-letter test board name p3518 does not exist in this tree; the
  patch text and the in-tree dts both point at p3668, which is the board
  that enables this flash.

**Unresolved**
- Could not read lore directly (HTTP 403), so review comments beyond the
  v2 changelog, the applied reply, and v1’s diff were not read in full.
- DMA request IDs 5 and 6 were not checked against a Tegra194 TRM. They
  are the IDs the maintainer applied and that mainline carries, and they
  are free in this dtsi.

**Stable rules**
1. Obviously correct and tested? **PASS** — matches the binding and
   existing GPCDMA clients; author tested Tegra194 flash; maintainer
   applied it.
2. Fixes a real bug that affects users? **PASS** — Xavier NX SPI NOR
   timeouts in this tree’s p3509 dtsi.
3. Important? **PASS** — storage does not work; some failures lock the
   machine (CBB).
4. Small and contained? **PASS** — +4 lines, one file.
5. No new features or APIs? **PASS** — describes DMA the driver already
   requests.
6. Applies to this tree? **PASS** — nodes and context match;
   prerequisite `f469138a77ac5` is already present. Backporting the DT
   change onto a tree that lacks that driver commit would fault; that is
   not this tree.

**Exception category:** device-tree fix for existing hardware.

This should be backported to 7.3.6. It makes the QSPI flash on the
Jetson Xavier NX usable and removes the PIO timeouts and CBB hangs, and
the driver change required for those DMA mappings is already in this
tree.

Verification:
- [Phase 1] Parsed subject and body; tags are only the author and
  Thierry Reding sign-offs. No Fixes, Cc stable, or Reported-by.
- [Phase 1] Cover letter at https://lists.openwall.net/linux-
  kernel/2026/05/25/310: Xavier NX SPI NOR times out and can CBB-fault;
  v2 dropped IOMMU properties and added the driver patch because DMA
  without it causes MMU faults.
- [Phase 2] Diff is +4 lines in `tegra194.dtsi`: QSPI0 GPCDMA 5, QSPI1
  GPCDMA 6, names `rx`/`tx`.
- [Phase 2] Binding `nvidia,tegra210-quad.yaml` allows those
  `dmas`/`dma-names` and sets `iommus: false` for non-Tegra234
  compatibles, including `nvidia,tegra194-qspi`.
- [Phase 2] Grep of `tegra194.dtsi`: channels 5 and 6 are unused;
  `gpcdma` `dma-channel-mask = <0xfffffffe>` excludes only channel 0;
  the node has `iommus = <&smmu TEGRA194_SID_GPCDMA_0>` and `dma-
  coherent`.
- [Phase 3] `git blame`: QSPI0 added by `96ded827a2e8da` (2021-01-27)
  without DMA; ancestor of HEAD.
- [Phase 3] `git merge-base --is-ancestor f469138a77ac5 HEAD` succeeded.
  That commit switches DMA allocations to `dmaengine_get_dma_device()`
  and links to the v2 patch 1/2 message id.
- [Phase 3] `tegra194-qspi` uses `tegra186_qspi_soc_data.has_ext_dma =
  true`. `tegra_qspi_init_dma()` falls back to PIO when
  `dma_request_chan()` fails. `tegra_qspi_start_transfer_one()` uses DMA
  only when `use_dma` is set and the transfer exceeds `QSPI_FIFO_DEPTH`
  (64). Timeout path logs “transfer timeout”, warns, stops PIO/DMA, and
  resets the controller.
- [Phase 4] v2 patch 2/2 text matches the commit under review. Thierry’s
  18 Aug 2026 reply: “Applied now, thanks.” v1 patch 3/3 had extra
  `iommus` and `dma-coherent` that v2 removed.
- [Phase 4] Mainline `tegra194.dtsi` (fetched from torvalds/linux
  master) contains `dmas = <&gpcdma 5>, <&gpcdma 5>` on `spi@3270000`.
  This tree does not.
- [Phase 5] `spi@3270000` is enabled with `jedec,spi-nor` in
  `tegra194-p3509-0000.dtsi`, included by
  `tegra194-p3509-0000+p3668-0000.dts` (Jetson Xavier NX Developer Kit).
  No other Tegra194 board dts enables these nodes.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Local QSPI nodes at the
  cited lines have no DMA properties. `git log --grep='Tegra194 QSPI'`
  on the touched paths is empty.
- [Phase 6] p3518 does not appear under `arch/arm64/boot/dts/nvidia`.
- [Phase 8] Failure mode is from the commit message and cover letter
  (timeouts, hangs, CBB lockups), consistent with the PIO fallback and
  timeout handler in `spi-tegra210-quad.c`.
- UNVERIFIED: full lore thread (HTTP 403) and a TRM citation for GPCDMA
  request IDs 5 and 6. Neither changes the result: the applied v2 text,
  the binding, the free channels, and the in-tree prerequisite were
  checked directly.

**YES**

 arch/arm64/boot/dts/nvidia/tegra194.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/nvidia/tegra194.dtsi b/arch/arm64/boot/dts/nvidia/tegra194.dtsi
index c8d754e60729b..d713d67f2611e 100644
--- a/arch/arm64/boot/dts/nvidia/tegra194.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra194.dtsi
@@ -926,6 +926,8 @@ spi@3270000 {
 				 <&bpmp TEGRA194_CLK_QSPI0_PM>;
 			clock-names = "qspi", "qspi_out";
 			resets = <&bpmp TEGRA194_RESET_QSPI0>;
+			dmas = <&gpcdma 5>, <&gpcdma 5>;
+			dma-names = "rx", "tx";
 			status = "disabled";
 		};
 
@@ -1016,6 +1018,8 @@ spi@3300000 {
 				 <&bpmp TEGRA194_CLK_QSPI1_PM>;
 			clock-names = "qspi", "qspi_out";
 			resets = <&bpmp TEGRA194_RESET_QSPI1>;
+			dmas = <&gpcdma 6>, <&gpcdma 6>;
+			dma-names = "rx", "tx";
 			status = "disabled";
 		};
 
-- 
2.53.0

