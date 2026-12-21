Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873440;
	b=K/ms3LDljPfjLIFLUdfYHSo7TLJV8gIUxwKvBNqSAa8ydXvQRHTkvfSyNRmQKr2W5ofY
	 NuC6ryKgecYGmPCUMJqN8kmJlBvHn1/0AIDmp4DY6qiezap5iNOgGexKiOMmPJughHSrV
	 H9RKCHR6MzV6R2gU45y/jCN6hcZi/JebKFw5JDMeniUjJhTQKgxnrJS42Y1JFi3zyLo9P
	 gwd6bFl00Lu9Herw4M4DyiW5hrZFp80ygd6JQHY52xQzq4QfjB0LL5FdVNlc1IrAjDJi5
	 gj/Q/cWRN4UU8RrwJ3/DaXIsbSFl2HGd3WQLxqoar468Y52nVyElQ6BU/knCJmDXXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mERD1mbyFw2Ahm4oGAsIID0O00oYCUFI6BjeHVSl7vs=;
	b=e3s5UD8+EIhjbtvmlbICCq/jbrj8IRHQZxSikUgvCeOCW6xhMemJ3je+2pHWoC14CQJl
	 FLwrCZH4QeGvbp+oD8zG3+A4nEkRj5Ov8Wp3PqWZwZu/htOqUIrNQUzHfQYhUjHdLJLPK
	 AYpylqup3QGdrXf2OaVqwWjUa8z4hllMmlLo5Z3b1Y4HRymJTYx3c7tnHAi4PvOJWPkJP
	 dXNYORbfgoU6n2qMfNt/YXPnYHWSN6hnvt1iO7zcX0QhVsk10bq6TYwMejd7EvLTlTQ2U
	 mwuVGFgn9zwlYHMNlAIScNBNmIstXrv7E8OohHga4dnF9SUodAnVzJP5yOeECNd5g1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PT8xCDXD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8FE606F9CB;
	Mon, 21 Dec 2026 17:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PT8xCDXD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8071F008B3;
	Mon, 21 Dec 2026 17:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873439;
	bh=mERD1mbyFw2Ahm4oGAsIID0O00oYCUFI6BjeHVSl7vs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PT8xCDXDWlKB5st2NCaX8wrXyezZYe2XmRUdqJKaMCYktj+TXL2OmUPTrYcB7OGN1
	 T0VgW7u82g4xaQIJdVXmdsBysjCu+Nzv4K8ha3FoS7HTfE/eanzDvTbFfS2v3icsAE
	 OsPoaZqEKcC3AOE04At++tV1p9LbypZsulpuqGB1pAvQmcswDPEtqNJjVtMlV990EV
	 a/67lRNSz+L9PCPn+3OVbUBdgvEGdIB4LEct5iNYGdEVsI7fP6zZf2cdMxDXSiVHR1
	 Om3G9gF2YWFLTARWB/mFj62rJPTO7+ttdd4bx2YWn8ieXj+yxMyW1ODy9XFcLp0o8M
	 VBhN/1qKWv8og==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Manikanta Maddireddy <mmaddireddy@nvidia.com>,
	Thierry Reding <treding@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	robh+dt@kernel.org,
	krzysztof.kozlowski+dt@linaro.org,
	thierry.reding@gmail.com,
	jonathanh@nvidia.com,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] arm64: tegra: Use iommus for PCIe endpoint controllers
Date: Mon, 21 Dec 2026 11:50:44 -0500
Message-ID: <20261221171316.1184659-129-sashal@kernel.org>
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

From: Manikanta Maddireddy <mmaddireddy@nvidia.com>

[ Upstream commit ee0dab4e823de3df0b7c3e1d2d5d7742fa376244 ]

Tegra PCIe endpoint controllers are platform devices and issue DMA as SoC
masters. Attach them directly to the SMMU with an iommus property so the
platform device gets an IOMMU fwspec and domain during probe.

The endpoint controllers supported by the Tegra194/234 PCIe driver expose a
single endpoint function. They do not need iommu-map or iommu-map-mask
properties because there is no endpoint function/device ID mapping to
express. Those properties also do not attach the endpoint controller
platform device itself to the SMMU.

Use direct iommus properties for the Tegra194 and Tegra234 PCIe endpoint
nodes and remove the unnecessary iommu-map properties from those nodes.

Signed-off-by: Manikanta Maddireddy <mmaddireddy@nvidia.com>
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: arm64: tegra: Use iommus for PCIe endpoint
controllers (ee0dab4e823de)

**Recommendation: YES.** On v7.3.6, a Tegra194 or Tegra234 PCIe
controller run in endpoint mode is never attached to the SMMU. Its DMA
has no stream mapping, and the default SMMU setting aborts such traffic.
This seven-line DT change restores the attachment, and it only touches
nodes that are disabled by default.

## Phase 1: Commit message
- **1.1 Record:** Subsystem `arm64: tegra:` (DT). The verb is "Use"; the
  stated intent is to attach the PCIe endpoint controller platform
  devices to the SMMU with `iommus`.
- **1.2 Record:** The only tags are the author's SoB (Manikanta
  Maddireddy, NVIDIA PCIe developer) and Thierry Reding's SoB (Tegra
  maintainer). There is no Fixes:, Reported-by:, Reviewed-by:, Tested-
  by: or Link:.
- **1.3 Record:** The endpoint controllers are platform devices that
  issue DMA as SoC masters. `iommu-map`/`iommu-map-mask` "do not attach
  the endpoint controller platform device itself to the SMMU", so the
  device never gets an IOMMU fwspec or domain. The message names no
  symptom.
- **1.4 Record:** This is a hidden bug fix. The DT has described these
  devices wrongly since v5.17 (T194) and since the Tegra234 PCIe nodes
  were added in ec142c44b0261 (T234), as Phase 3 shows.

## Phase 2: Diff
- **2.1 Record:** Two files: `tegra194.dtsi` (+3/−6) and `tegra234.dtsi`
  (+4/−8). It changes 7 `pcie-ep@*` nodes, 3 on T194 and 4 on T234. Each
  node drops 2 lines and gains 1.
- **2.2 Record:** Before: `iommu-map = <0x0 &smmu SID 0x1000>; iommu-
  map-mask = <0x0>;`. After: `iommus = <&smmu SID>;` with the same SID
  and SMMU instance.
- **2.3 Record:** Hardware-description fix, a missing IOMMU binding for
  a DMA master. In `drivers/iommu/of_iommu.c:136`, `iommu-map` is only
  consulted for `dev_is_pci()` devices. Platform devices go through
  `of_iommu_configure_device()`, which reads `iommus`. So the EP
  platform device gets no fwspec.
  - Without a fwspec, `tegra_dev_iommu_get_stream_id()` returns false.
    `tegra186_mc_probe_device()` then never programs the MC stream-ID
    override for the PCIEx clients, and the SMMU has no stream-match
    entry for them.
  - `ARM_SMMU_DISABLE_BYPASS_BY_DEFAULT` defaults to y, so that DMA is
    aborted ("Blocked unknown Stream ID"). This covers host writes into
    EPF BAR buffers and the EP's eDMA.
- **2.4 Record:** The fix is obviously correct: same SIDs, same SMMU
  instances, and the same pattern every other Tegra platform device
  uses. It is minimal. The risk is confined to EP mode, which is off by
  default.

## Phase 3: Git history
- **3.1 Record:** On T194, ba02920c51deb (v5.14, which carried a
  `Fixes:` tag) added `iommus` plus `iommu-map` to all PCIe nodes,
  endpoint nodes included. Its message said that without them "by
  default the ARM SMMU will fault". 1ff75059077c0 (v5.17) then removed
  `iommus` from all 9 nodes, reasoning that "the iommus property is not
  needed since we use iommu-map". That holds for the root-port nodes but
  not for the endpoint nodes, so EP has been broken since v5.17. On
  T234, the endpoint nodes never had `iommus` (ec142c44b0261 introduced
  the `iommu-map` form).
- **3.2 Record:** There is no Fixes: tag. The effective regressing
  commit, 1ff75059077c0, is in this tree.
- **3.3 Record:** It is a standalone single patch. There have been no
  follow-ups or reverts in mainline up to v7.4-rc4+ (origin/master).
- **3.4 Record:** The author is NVIDIA's active Tegra PCIe developer,
  with many tegra194 EP and DWC commits in 7.1–7.3 (BAR rework, PERST#
  handling and others), so EP mode is in active use.
- **3.5 Record:** No prerequisites. The SID macros and SMMU labels all
  exist in v7.3.6.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig` finds v1 only, at https://patch.msgid.link/20
  260923071320.1131096-1-mmaddireddy@nvidia.com. The thread mbox has no
  replies (no NAKs, no stable discussion), and the applied version
  matches v1.
- **4.2 Record:** It went to the DT binding maintainers (Rob, Krzysztof,
  Conor), Thierry and Jon Hunter, and the devicetree and linux-tegra
  lists. Thierry applied it.
- **4.3–4.5 Record:** There is no bug report link. I did not search
  lore/stable further. The commit is in v7.4-rc1.

## Phase 5: Code semantics
- **5.1–5.4 Record:** The affected path is `of_dma_configure` →
  `of_iommu_configure` → arm-smmu-nvidia `probe_finalize` →
  `tegra_mc_probe_device`, run at platform-device probe. EPF drivers
  allocate their BAR backing with `dma_alloc_coherent(epc->dev.parent)`,
  which is this platform device, and program the inbound ATU with the
  returned address. With an IOMMU domain, that address is an IOVA the
  SMMU translates. Without one, the transactions are blocked.
- **5.5 Record:** I found no code in v7.3.6 `drivers/pci/endpoint/` or
  the DWC/Tegra EP drivers that uses `iommu-map`, so removing it loses
  nothing.

## Phase 6: This tree
- **6.1 Record:** The tree is v7.3.6. All 7 endpoint nodes carry the
  exact `iommu-map` lines being replaced. Board files (p2972, p3509,
  p3737, p3768) fully describe the endpoint nodes with `status =
  "disabled"`; users enable them with an overlay.
- **6.2 Record:** `git apply --check` applies cleanly (T194 hunks at
  offset −4).
- **6.3 Record:** No other fix for this is present.

## Phase 7: Subsystem
- **7.1 Record:** arm64 DT, NVIDIA Tegra194/234 (Jetson AGX Xavier, Orin
  and IGX). PERIPHERAL, platform-specific.
- **7.2 Record:** Active; the PCIe EP code changed a lot in 7.1–7.3.

## Phase 8: Impact and risk
- **8.1 Record:** Affects only Tegra194/234 users who run a controller
  in PCIe endpoint mode.
- **8.2 Record:** It triggers on any DMA through the EP controller (BAR
  accesses into EPF buffers, eDMA), with the SMMU enabled as it is by
  default. That is deterministic, not a race.
- **8.3 Record:** EP data transfer fails with SMMU aborts and faults.
  The feature does not work: MEDIUM-HIGH.
- **8.4 Record:** The benefit is a working EP mode on supported
  hardware. The risk is very low: 7 lines of DT in disabled-by-default
  nodes, and root-port mode is untouched.

## Phase 9: Synthesis
- **9.1 For:** It corrects a wrong hardware description with a concrete
  fault mechanism, verified in the code (of_iommu, tegra186 MC, arm-smmu
  bypass default). The defect dates to v5.17 and has been present ever
  since, including in this tree. The patch is tiny, applies cleanly and
  needs nothing else. Precedent: ba02920c51deb fixed the same SMMU-fault
  class for these nodes with a `Fixes:` tag.
- **9.1 Against:** No user report, no symptom in the message, no review
  tags, and endpoint nodes are disabled by default.
- **9.1 Unresolved:** I have no runtime confirmation of the SMMU fault
  on v7.3.6. The mechanism is derived from reading the code.
- **9.2 Stable rules:**
  1. Correct: PASS
  2. Real bug: PASS (EP DMA blocked)
  3. Important: PASS (a hardware feature is non-functional)
  4. Small: PASS (7 insertions, 14 deletions)
  5. No new feature: PASS
  6. Applies: PASS
- **9.3 Exception category:** DT fix for an incorrect hardware
  description of existing hardware.
- **9.4 Decision:** YES.

## Verification
- [Phase 1] `git show ee0dab4e823de`: only two SoBs; in v7.4-rc1 (`git
  describe --contains`: v7.4-rc1~162^2^2~4).
- [Phase 2] `drivers/iommu/of_iommu.c:92-96,136`: `iommu-map` is used
  only for PCI devices; platform devices use `iommus`.
- [Phase 2] `include/linux/iommu.h:1622` and
  `drivers/memory/tegra/tegra186.c:126`: the MC SID override needs a
  fwspec.
- [Phase 2] `drivers/iommu/arm/Kconfig:30`:
  `ARM_SMMU_DISABLE_BYPASS_BY_DEFAULT` defaults to y; `arm-smmu.c`
  blocks unknown stream IDs.
- [Phase 3] `git log -S`: ba02920c51deb added `iommus` to the T194 EP
  nodes; 1ff75059077c0 (v5.17) removed `iommus` from all 9 T194 PCIe
  nodes; T234's `iommu-map` came in with ec142c44b0261.
- [Phase 3] No follow-ups or reverts to these files or bindings in
  `ee0dab4e823de..origin/master`.
- [Phase 4] `b4 dig -a` found a single v1. The `-m` mbox holds 1 message
  and no replies.
- [Phase 5] `grep` of `drivers/pci/endpoint`, `pcie-designware-ep.c` and
  `pcie-tegra194.c`: none of them use `iommu-map` or `of_map_id`.
- [Phase 6] `git describe HEAD` = v7.3.6. All 7 target nodes are
  present. `git apply --check` is clean (offset −4 on T194).
- [Phase 6] Board files keep the endpoint nodes `status = "disabled"`.
  The SMMU nodes (`smmu`, `smmu_niso0`, `smmu_niso1`) have no `status`
  line, so they are enabled.
- UNVERIFIED: there is no runtime reproduction of the SMMU fault in EP
  mode on v7.3.6, and I did not check whether dtbs_check accepts
  `iommus` under the EP binding (the binding is unchanged upstream as
  well).

**YES**

 arch/arm64/boot/dts/nvidia/tegra194.dtsi |  9 +++------
 arch/arm64/boot/dts/nvidia/tegra234.dtsi | 12 ++++--------
 2 files changed, 7 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/nvidia/tegra194.dtsi b/arch/arm64/boot/dts/nvidia/tegra194.dtsi
index d713d67f2611e..179865b4a03e1 100644
--- a/arch/arm64/boot/dts/nvidia/tegra194.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra194.dtsi
@@ -2603,8 +2603,7 @@ pcie-ep@14160000 {
 			interconnects = <&mc TEGRA194_MEMORY_CLIENT_PCIE4R &emc>,
 					<&mc TEGRA194_MEMORY_CLIENT_PCIE4W &emc>;
 			interconnect-names = "dma-mem", "write";
-			iommu-map = <0x0 &smmu TEGRA194_SID_PCIE4 0x1000>;
-			iommu-map-mask = <0x0>;
+			iommus = <&smmu TEGRA194_SID_PCIE4>;
 			dma-coherent;
 		};
 
@@ -2696,8 +2695,7 @@ pcie-ep@14180000 {
 			interconnects = <&mc TEGRA194_MEMORY_CLIENT_PCIE0R &emc>,
 					<&mc TEGRA194_MEMORY_CLIENT_PCIE0W &emc>;
 			interconnect-names = "dma-mem", "write";
-			iommu-map = <0x0 &smmu TEGRA194_SID_PCIE0 0x1000>;
-			iommu-map-mask = <0x0>;
+			iommus = <&smmu TEGRA194_SID_PCIE0>;
 			dma-coherent;
 		};
 
@@ -2795,8 +2793,7 @@ pcie-ep@141a0000 {
 			interconnects = <&mc TEGRA194_MEMORY_CLIENT_PCIE5R &emc>,
 					<&mc TEGRA194_MEMORY_CLIENT_PCIE5W &emc>;
 			interconnect-names = "dma-mem", "write";
-			iommu-map = <0x0 &smmu TEGRA194_SID_PCIE5 0x1000>;
-			iommu-map-mask = <0x0>;
+			iommus = <&smmu TEGRA194_SID_PCIE5>;
 			dma-coherent;
 		};
 
diff --git a/arch/arm64/boot/dts/nvidia/tegra234.dtsi b/arch/arm64/boot/dts/nvidia/tegra234.dtsi
index 5e29316a4d759..6fb2ff1253c41 100644
--- a/arch/arm64/boot/dts/nvidia/tegra234.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra234.dtsi
@@ -4694,8 +4694,7 @@ pcie-ep@140e0000 {
 			interconnects = <&mc TEGRA234_MEMORY_CLIENT_PCIE10AR &emc>,
 					<&mc TEGRA234_MEMORY_CLIENT_PCIE10AW &emc>;
 			interconnect-names = "dma-mem", "write";
-			iommu-map = <0x0 &smmu_niso1 TEGRA234_SID_PCIE10 0x1000>;
-			iommu-map-mask = <0x0>;
+			iommus = <&smmu_niso1 TEGRA234_SID_PCIE10>;
 			dma-coherent;
 
 			status = "disabled";
@@ -5099,8 +5098,7 @@ pcie-ep@141a0000 {
 			interconnects = <&mc TEGRA234_MEMORY_CLIENT_PCIE5R &emc>,
 					<&mc TEGRA234_MEMORY_CLIENT_PCIE5W &emc>;
 			interconnect-names = "dma-mem", "write";
-			iommu-map = <0x0 &smmu_niso0 TEGRA234_SID_PCIE5 0x1000>;
-			iommu-map-mask = <0x0>;
+			iommus = <&smmu_niso0 TEGRA234_SID_PCIE5>;
 			dma-coherent;
 
 			status = "disabled";
@@ -5195,8 +5193,7 @@ pcie-ep@141c0000 {
 			interconnects = <&mc TEGRA234_MEMORY_CLIENT_PCIE6AR &emc>,
 					<&mc TEGRA234_MEMORY_CLIENT_PCIE6AW &emc>;
 			interconnect-names = "dma-mem", "write";
-			iommu-map = <0x0 &smmu_niso0 TEGRA234_SID_PCIE6 0x1000>;
-			iommu-map-mask = <0x0>;
+			iommus = <&smmu_niso0 TEGRA234_SID_PCIE6>;
 			dma-coherent;
 
 			status = "disabled";
@@ -5291,8 +5288,7 @@ pcie-ep@141e0000 {
 			interconnects = <&mc TEGRA234_MEMORY_CLIENT_PCIE7AR &emc>,
 					<&mc TEGRA234_MEMORY_CLIENT_PCIE7AW &emc>;
 			interconnect-names = "dma-mem", "write";
-			iommu-map = <0x0 &smmu_niso1 TEGRA234_SID_PCIE7 0x1000>;
-			iommu-map-mask = <0x0>;
+			iommus = <&smmu_niso1 TEGRA234_SID_PCIE7>;
 			dma-coherent;
 
 			status = "disabled";
-- 
2.53.0

