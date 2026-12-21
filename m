Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873852;
	b=0+4tjtoZg/BQ0KmzodHC0+VvpC4PDvVl3tBkCg9tsjQzH7yroPwhYvdEBd2Q0uEcQVJ/
	 tUPfT8GxIQdW9P1JT4isST5iwTwwGr1KRWDDbz1SESu8G+KBCH+1VdcrY6dlUpjwe0lre
	 dIIHalqWL386aib+VXr0rr2MVVQwxZktfpNht1gjZvfWM8lunqnYg1Uhk/QEN17XsmiXa
	 ai0bdBsdepKTYskTX/eTc3bR/bx9qszcrlMNEgyab+kaHjSNz6KOrMpb+WmR5tj1sh0/J
	 yPZh2jbJd4/lb+BqSLEQIzD9dLt8OTq72bugYWsVXu2TlIqtG9+BT4Y+ESSFQpoGRYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5PqmRz4jfoj1riH3tInsnK3b5gmJmmUi/n+2zWc2Sis=;
	b=Z5A22KPAS0igIZ4t7T0IQ5pIiOWSh1qzI92FX33s7dCa6Jr5kNXKCB8Iz3tMsxf4Q7Zz
	 2ruWgIR+lTOBwBTxYCRPaxq21IVIPppnZZ5Rycqt3EgqQLQgrdYYSrVkND5zcABQbthUF
	 WIqJ7OjCp5L6e2Ebtsqpn10yIGO4AAKfLP/o7yUgEboNbXL5lbCAmBt6OVU9IRPm6/sKp
	 2b0D7yXDvXuA67sH2IV6Y00n4Y46wsnUCpqZb59EPe0oeDPtJgL5kyV414pdxdTCXXRjZ
	 2bIWi+SBSLvuMRcC+BnVzQF5HekfJte4B2TSf/uq2broOLWeebevPOF0jzeTZOxXg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V0/Lhvkh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A0060C2184;
	Mon, 21 Dec 2026 17:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0/Lhvkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4568D1F000DA;
	Mon, 21 Dec 2026 17:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873852;
	bh=5PqmRz4jfoj1riH3tInsnK3b5gmJmmUi/n+2zWc2Sis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V0/LhvkhP/9uenp9jyoAYExYd9dNNEK8K2dCoP6wOei4FlV//jlB0vB82QVPSWLcn
	 CMX98e9LWcXTIRyadcJP3pt5tbk+0xIUwkbjBJZapCMqH5CT9gHV0V+psx8e3GPb1R
	 lZUv7/458sPekvQXPbSjevqVA4drPYXWY4tl1wTS3M4hdKuEksEJ4lA4/PDD9TV/QM
	 MNSMNyw0gNyhNYlbmjIBUwJKW0yH5kuml1zFCXk7AejjXHo2zrx2cKmY274tV+aZI2
	 jHshafrJhkp37FxaRxiZH8HD6juM/7+uTgzjx27Qm0Vnn3tsSCWrnz16zpFQV37t8h
	 8PybWeKAYmFXA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nikolai Burov <nikolai.burov@jolla.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	chunfeng.yun@mediatek.com,
	kishon@kernel.org,
	matthias.bgg@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] phy: mediatek: xsphy: clear U2 DTM0 force bits during init
Date: Mon, 21 Dec 2026 11:54:33 -0500
Message-ID: <20261221171316.1184659-358-sashal@kernel.org>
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

From: Nikolai Burov <nikolai.burov@jolla.com>

[ Upstream commit 02df7fe1297d35d33c9841f345f61bf10f969300 ]

On mobile SoCs, the USB PHY is completely powered off during bootup.
As a result, various bits in the DTM0 register are set that prevent
the USB 2.0 PHY from functioning. Clear them as part of the
initialization sequence.

Signed-off-by: Nikolai Burov <nikolai.burov@jolla.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260711-mt6858-xsphy-poweron-v1-1-dee2fb71c7d5@jolla.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `02df7fe1297d` unchanged to the checked-out Linux v7.3.6
tree.** On affected mobile SoCs, a fully powered-off PHY can start with
six USB 2.0 controls forced, leaving the port unusable. The local driver
never clears those controls. The patch adds one masked register write to
USB 2.0 initialization. It applies cleanly, compiles for arm64, and
passed a register-level test. Recovery on physical hardware remains
unverified. [Original patch
submission](https://lists.openwall.net/linux-kernel/2026/07/11/414)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `phy: mediatek: xsphy`. Action verb `clear`.
  The stated intent is to release USB 2.0 DTM0 overrides during
  initialization.
- **1.2 Record:** The four trailers are `Signed-off-by: Nikolai Burov
  <nikolai.burov@jolla.com>`, `Reviewed-by: Manivannan Sadhasivam
  <manivannan.sadhasivam@oss.qualcomm.com>`, the `Link` below, and
  `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailers.
  [Commit Link trailer](https://patch.msgid.link/20260711-mt6858-xsphy-
  poweron-v1-1-dee2fb71c7d5@jolla.com)
- **1.3 Record:** Burov reports that complete PHY power-off during boot
  leaves DTM0 bits set and prevents USB 2.0 operation. The message
  identifies that starting condition and symptom. It gives no kernel
  version, named board, stack trace, or test result. [Author’s
  report](https://lists.openwall.net/linux-kernel/2026/07/11/414)
- **1.4 Record:** The functional fix is explicit. Clearing the overrides
  addresses a reported loss of USB service on hardware the driver
  already supports.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `drivers/phy/mediatek/phy-mtk-xsphy.c`, with
  13 additions and zero deletions. Two hunks affect register definitions
  and one existing function, `u2_phy_instance_init()`.
- **2.2 Record:** The first hunk defines DTM0 at offset `0x068` in the
  USB 2.0 common bank and names six force bits. The second clears those
  bits before the existing BC1.1 and `INTR_EN` writes. Previously,
  initialization went straight to those two writes. [Local
  initialization function](/home/sasha/linux-
  cve/drivers/phy/mediatek/phy-mtk-xsphy.c:179)
- **2.3 Record:** This is a hardware initialization bug. The mask covers
  data input, D− pulldown, D+ pulldown, transceiver selection, suspend,
  and termination selection. The helper reads DTM0, clears mask
  `0x00be0000`, and writes the result back. [Register
  helper](/home/sasha/linux-cve/drivers/phy/mediatek/phy-mtk-io.h:14)
- **2.4 Record:** The change is contained and uses an existing helper.
  The main regression consideration is that every XS-PHY USB 2.0
  instance executes the write, including boards where firmware already
  cleared the overrides. The mask preserves every other bit in the value
  written.

### Phase 3 — Git history

- **3.1 Record:** Blame and the original source trace the omission to
  `c1eb8f83845b6` (`phy: mediatek: add XS-PHY driver`). The
  initialization function shipped in v4.18. This dates the code
  omission; the first hardware or release on which someone observed the
  symptom is unknown.
- **3.2 Record:** No `Fixes` target was supplied. I inspected the
  driver-introduction commit directly and verified it is an ancestor of
  local `HEAD`.
- **3.3 Record:** `9520bbf3cb2c1` converted the existing register
  accesses to helpers. Later local changes included pericfg type
  switching and an allocation change. None added the DTM0 clear.
  Upstream’s optional USB 2.0 repeater support came **after** this fix.
- **3.4 Record:** The author-filtered history of `drivers/phy/mediatek/`
  returned this patch upstream and no earlier matching commit in local
  `HEAD`. `MAINTAINERS` lists Chunfeng Yun for the MediaTek PHY driver,
  Vinod Koul as generic PHY maintainer, and Manivannan Sadhasivam as a
  generic PHY reviewer. [MediaTek entry](/home/sasha/linux-
  cve/MAINTAINERS:3175) · [Generic PHY entry](/home/sasha/linux-
  cve/MAINTAINERS:10996)
- **3.5 Record:** No missing prerequisite. The target already has the
  register helper, port mapping, type dispatch, and initializer. The
  candidate defines every new register constant it uses.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the original submission by patch ID.
  `-a` found one revision, v1. The retrieved thread contains the patch,
  Sadhasivam’s review, and Koul’s upstream application notice. It
  contains no objection, requested revision, hardware test result, or
  reviewer nomination for stable. [Original
  thread](https://lore.kernel.org/all/20260711-mt6858-xsphy-
  poweron-v1-1-dee2fb71c7d5@jolla.com/)
- **4.2 Record:** `b4 dig -w` confirmed that Chunfeng Yun, Vinod Koul,
  Neil Armstrong, and the Linux PHY, MediaTek, ARM, and kernel lists
  were included. Sadhasivam supplied the explicit review. [Submission
  headers](https://lists.openwall.net/linux-kernel/2026/07/11/414) ·
  [Review reply](https://lists.openwall.net/linux-kernel/2026/09/26/758)
- **4.3 Record:** The `Link` resolves to the patch submission. The
  author describes complete loss of USB 2.0 operation. I found no
  separate earlier report in the targeted archive search. The affected-
  user count is unknown.
- **4.4 Record:** The application reply identifies the patch as `1/1`,
  consistent with the single revision and the standalone diff.
  [Maintainer reply](https://lists.openwall.net/linux-
  kernel/2026/10/03/484)
- **4.5 Record:** The stable archive returned “No results found” for
  `xsphy AND DTM0`. No stable-specific technical objection or nomination
  surfaced in the searches performed.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `u2_phy_instance_init()` is the only function
  modified.
- **5.2 Record:** Its sole caller in XS-PHY is `mtk_phy_init()`, through
  the `PHY_TYPE_USB2` case after `clk_prepare_enable()` succeeds. The
  generic PHY core invokes the driver's `.init` callback with the PHY
  mutex held when `init_count` is zero. [Driver
  dispatch](/home/sasha/linux-cve/drivers/phy/mediatek/phy-mtk-
  xsphy.c:380) · [PHY core](/home/sasha/linux-cve/drivers/phy/phy-
  core.c:225)
- **5.3 Record:** The changed function calls `mtk_phy_clear_bits()` for
  DTM0 and ACR6, then `mtk_phy_set_bits()` for ACR0. Both helpers use
  `readl()` and `writel()`. The new operation needs no allocation,
  delay, or additional lock. [I/O helpers](/home/sasha/linux-
  cve/drivers/phy/mediatek/phy-mtk-io.h:14)
- **5.4 Record:** A concrete local path is `xhci_mtk_probe()` →
  `usb_add_hcd()` → `usb_phy_roothub_init()` → `phy_init()` →
  `mtk_phy_init()` → `u2_phy_instance_init()`. The Banana Pi BPI-R4 Pro
  device tree enables the controller and assigns its rear USB port this
  USB 2.0 XS-PHY. That verifies reachability. A cold-boot failure on
  that board was not established. [Board wiring](/home/sasha/linux-
  cve/arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro.dtsi:498)
  · [Host controller](/home/sasha/linux-cve/drivers/usb/host/xhci-
  mtk.c:639) · [USB core](/home/sasha/linux-
  cve/drivers/usb/core/hcd.c:2815) · [Root-hub PHY
  initialization](/home/sasha/linux-cve/drivers/usb/core/phy.c:150)
- **5.5 Record:** The sibling MediaTek T-PHY driver defines the same six
  bit positions at common-bank offset `0x068` and clears them during USB
  2.0 initialization. Its initialization sequence also handles other
  T-PHY-specific fields. [Bit definitions](/home/sasha/linux-
  cve/drivers/phy/mediatek/phy-mtk-tphy.c:92) · [T-PHY
  initialization](/home/sasha/linux-cve/drivers/phy/mediatek/phy-mtk-
  tphy.c:821)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** Local `HEAD` is `1a0388846138e`, tagged exactly
  `v7.3.6`. The driver still contains the initializer that omits DTM0.
  The candidate is not an ancestor of `HEAD`.
- **6.2 Record:** Clean apply. The target file and upstream parent have
  the identical blob `cc1d66954212a`. `git apply --check` succeeded.
  Applying the diff to a temporary copy produced the exact upstream
  result, `b29220bc55928`.
- **6.3 Record:** The local file history and register-access search
  found no equivalent DTM0 reset in XS-PHY. The nearby DTM1 accesses
  control different fields. [Local register definitions and
  initialization](/home/sasha/linux-cve/drivers/phy/mediatek/phy-mtk-
  xsphy.c:65)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by scope. This is the MediaTek XS-PHY
  driver. Its Kconfig entry explicitly supports USB 2.0 ports and
  selects the generic PHY framework. [Driver Kconfig](/home/sasha/linux-
  cve/drivers/phy/mediatek/Kconfig:52)
- **7.2 Record:** The latest 20 local MediaTek PHY history entries show
  active development, including HDMI PHY fixes. The XS-PHY file itself
  has eight local history entries extending back to its introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using
  `CONFIG_PHY_MTK_XSPHY` with a USB 2.0 port whose force bits are set at
  initialization.
- **8.2 Record:** The reported trigger is PHY initialization after full
  power-off during boot. The traced path runs at controller probe. How
  commonly firmware leaves the bits set is unknown. No unprivileged
  trigger was established.
- **8.3 Record:** **HIGH for the affected port.** The reported
  consequence is loss of USB 2.0 functionality. The report provides no
  evidence of a kernel crash, corruption, or security impact. [Author’s
  report](https://lists.openwall.net/linux-kernel/2026/07/11/414)
- **8.4 Record:** **High benefit on affected hardware, low regression
  risk.** Restoring a nonfunctional port warrants one masked write in
  its initialization path. The main uncertainty is physical behavior
  across XS-PHY variants, since the write applies to every USB 2.0
  instance.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a reported hardware
  failure, the exact pre-fix source in v7.3.6, matching register
  definitions in a sibling driver, PHY review, a clean apply, and
  successful software tests. The outstanding evidence gap is physical
  cold-boot validation and its coverage across boards.
- **9.2 Record:** The six requested criteria are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7).

| Criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS** for the register operation.
Reviewed, arm64 compile-tested, and exercised against simulated
registers. Physical recovery remains unverified. |
| 2. Fixes a real user-visible bug | **PASS**. The author reports that
USB 2.0 fails following the specified power-off condition. |
| 3. Important issue | **PASS**. Complete loss of port functionality is
significant for affected users. |
| 4. Small and contained | **PASS**. One driver, 13 added lines, one new
register operation. |
| 5. No new feature or API | **PASS**. The change corrects
initialization of an existing USB 2.0 PHY. |
| 6. Applies to this tree | **PASS**. Exact preimage, clean application,
matching postimage, successful arm64 object build. |

- **9.3 Record:** The applicable category is a hardware initialization
  workaround for an existing driver.
- **9.4 Record:** Apply the upstream commit verbatim to this checkout.
  There is no prerequisite or adaptation to carry with it.

### Verification

| Phase | Actions performed and results |
|---|---|
| 1 | Checked the Makefile and exact `HEAD` tag. Located the candidate
with a path-limited subject search on `origin/master` and read its
complete Git message and trailers. The local `master` lookup returned no
match. |
| 2 | Inspected both diff hunks, `--numstat`, the register-bank layout,
and both I/O helpers. `git show --check` passed. |
| 3 | Blamed the definition and initializer ranges, read the original
initializer, and checked ancestry against v4.17, v4.18-rc1, v4.18, and
`HEAD`. Ran path-limited file, function-name, and author histories.
Inspected the later repeater commit and both maintainer entries. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`, then read the three-
message mbox. Direct web access to lore failed, so I cross-checked
archived copies and queried the public-inbox mail endpoint. The author
search returned the thread. The earlier-report and stable searches
returned explicit empty results. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to trace the callback, reference clock, root-hub and MTU3
consumers, board wiring, and sibling T-PHY masks. Verified the BPI-R4
Pro device-tree include through its `4e` and `8x` variants. |
| 6 | Compared Git blobs, checked ancestry, ran `git apply --check`, and
hashed the patched temporary copy. Cross-compiled `phy-mtk-xsphy.o` with
`CONFIG_PHY_MTK_XSPHY=y`. Two preliminary builds of the temporary source
subset lacked kernel build inputs. After restoring those inputs from
`HEAD`, the build succeeded and produced an AArch64 object containing
`mtk_phy_init`. |
| 7 | Read Kconfig, the driver Makefile, `MAINTAINERS`, the last 20
MediaTek PHY history entries, and the complete eight-entry local XS-PHY
file history. |
| 8 | Ran the original and patched initializers with their actual bit
helpers against simulated MMIO. Each passed 256 cases covering all 64
combinations of the six force bits against four background patterns.
Compared the full simulated register bank. The baseline retained the
overrides, and the patched initializer cleared exactly the six targeted
bits while preserving the existing ACR operations. |
| 9 | Read the checkout’s stable rules and verified upstream ancestry.
**Unverified:** physical cold-boot recovery, the exact affected board
population, and failure frequency. The recommendation relies on the
author’s documented failure, local applicability, and verified scope of
the fix. |

**YES**

 drivers/phy/mediatek/phy-mtk-xsphy.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/phy-mtk-xsphy.c
index cc1d66954212a..b29220bc55928 100644
--- a/drivers/phy/mediatek/phy-mtk-xsphy.c
+++ b/drivers/phy/mediatek/phy-mtk-xsphy.c
@@ -62,6 +62,14 @@
 #define P2A6_RG_BC11_SW_EN	BIT(23)
 #define P2A6_RG_OTG_VBUSCMP_EN	BIT(20)
 
+#define XSP_U2PHYDTM0		((SSUSB_SIFSLV_U2PHY_COM) + 0x068)
+#define P2D_FORCE_DATAIN	BIT(23)
+#define P2D_FORCE_DM_PULLDOWN	BIT(21)
+#define P2D_FORCE_DP_PULLDOWN	BIT(20)
+#define P2D_FORCE_XCVRSEL	BIT(19)
+#define P2D_FORCE_SUSPENDM	BIT(18)
+#define P2D_FORCE_TERMSEL	BIT(17)
+
 #define XSP_U2PHYDTM1		((SSUSB_SIFSLV_U2PHY_COM) + 0x06C)
 #define P2D_FORCE_IDDIG		BIT(9)
 #define P2D_RG_VBUSVALID	BIT(5)
@@ -181,6 +189,11 @@ static void u2_phy_instance_init(struct mtk_xsphy *xsphy,
 {
 	void __iomem *pbase = inst->port_base;
 
+	mtk_phy_clear_bits(pbase + XSP_U2PHYDTM0,
+			   P2D_FORCE_DATAIN | P2D_FORCE_DM_PULLDOWN |
+			   P2D_FORCE_DP_PULLDOWN | P2D_FORCE_XCVRSEL |
+			   P2D_FORCE_SUSPENDM | P2D_FORCE_TERMSEL);
+
 	/* DP/DM BC1.1 path Disable */
 	mtk_phy_clear_bits(pbase + XSP_USBPHYACR6, P2A6_RG_BC11_SW_EN);
 
-- 
2.53.0

