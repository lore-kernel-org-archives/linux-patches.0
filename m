Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874004;
	b=xZCjEX+yWooFSeWeebeVXdo3qY4Qja5coyjYkBrnk9iCRbdLBB9ENcMIpxLx6/OmS7gX
	 vvw3h8Yqqnrh1kUtDyvyC1dcGQOBN01DNd7wAgmuKLrFLIz0yiSCEBbpNWqfA9hf8zkg8
	 aAjdZk3aS1CARQK11sL6CBfbGgTQD+G3fupPZWGN2RQhFk5QWstaTm614wRMCbIsAnjJ4
	 zS7ka9cKnfJWQRwCW9kb6UINmk0OR3nEf8bEVqID15AXc785gUoiwB00gL0EMHC+oxRkB
	 pav2cqoegAhFAiQzQ/VZafN5dIOccnwBLuAXZ0RsMlMt7xcMAymj5pfNLWxOPET8jCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=u0QQgXrUTkYn5LVdxBaz8VxrIc249wWoVhQLtB15qYo=;
	b=jEzKqryNMpgzlU3w+Ab5BCkxtOisOr3u8GdaihUGBIzqMcpcl9uV5AXRluLGvK2rzgHF
	 j0RhIPsA6C1YZvEXOvk7krPxBDhNjbQXN9mA5HniKn110scS4uZDh7WMK35tbeBpMe8WJ
	 52nEeYHmswtWcPnRcOCasslo1HdJMGIGX9pZMGrdM/X97Cwe+7p/CRR048uS80xMmiN9W
	 TBVFvwW5lH75UaO1bN+EGR08E3XYmObMlVHiDcGZS96ZBO/7BMjLH1q6T9jDteLsfu2fc
	 7LG1JZ/c83dxDoug1CumWXn/1Lr3gHLZqddsSBcqySN/eMYaRg+DmwJ3aUzgaByJB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1RLC59z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D24F60D51FF;
	Mon, 21 Dec 2026 17:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1RLC59z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701461F000E8;
	Mon, 21 Dec 2026 17:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874004;
	bh=u0QQgXrUTkYn5LVdxBaz8VxrIc249wWoVhQLtB15qYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l1RLC59zp5TnOLXo+bQXhYA+F8fUEKp+6+dmvTYmzDWmuxCVBBj3HKpTQFqWd75nQ
	 aOLyTZuVGQgJwOF7yrDTM7ysIsQNHGIf/1aHRa+ZNA5SVAeew5+La7ov2f7vHxq7uj
	 2DVuYxlV2+O841Na0pifOz1/KhgCT/PaQDOItFeD6FIU24gJlQxqk6gAZxYqLfrbyo
	 u9FF8dEXToA8USUBB4T2oNvVC5lO2/CIOF4kCLsisT40J5zQK0Qdlnaf7/JnwUk5tQ
	 ybSHUp9LQe+iE8md6b7sOC4A5vK3RTsR/SrPEiHx7zdfIAdJMERP6aylGB7VNRvjUk
	 7mNJWQlkLe1Ng==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	peppe.cavallaro@st.com,
	alexandre.torgue@foss.st.com,
	joabreu@synopsys.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	wens@csie.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: stmmac: sun8i: reset the MAC after PHY initialization
Date: Mon, 21 Dec 2026 11:55:43 -0500
Message-ID: <20261221171316.1184659-428-sashal@kernel.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

[ Upstream commit fee9c17671b6fc008398ad389434eeb134e028fe ]

The MAC software reset needs a running receive clock from the PHY.
Resetting the MAC at the end of probe therefore fails when the PHY driver
has not been loaded or its probe has deferred on a missing supplier. The
failure removes the MAC and its MDIO bus, so loading the missing driver
later cannot recover the interface without reprobing the MAC.

Perform the software reset in the DMA reset callback instead. The stmmac
core calls it during hardware setup after attaching and initializing the
PHY, and resumes a suspended PHY before reopening or resuming the MAC.
Mask interrupts before requesting the reset and retain the existing
DMA and interrupt-register clearing even if the reset times out. Return
reset errors through the normal hardware-setup error path.

Remove the unconditional reset from probe. Keep the separate H3 MDIO-mux
reset after switching the mux and powering the selected PHY, since it is
needed to latch the selected interface before MDIO accesses.

Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Link: https://patch.msgid.link/20260927-submit-h616-emac1-v1-v6-1-e64971f4e414@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6. It fixes a confirmed loss of
Ethernet on existing boards in this tree, the patch is 26+/27− in one
file and applies cleanly, and the stmmac core change it depends on is
already here.

The main evidence is an independent report. In August 2026 Pedro Santos
posted a net patch with the same approach and a concrete failure on an
Orange Pi Zero 3 (H618 + YT8531 PHY). After an ifdown and a warm reboot,
the PHY comes back still powered down, so it sends no receive clock. The
MAC reset at probe never completes, probe fails with -ETIMEDOUT, and the
interface never appears. He saw the reset bit still set after 10
seconds, so a longer timeout would not help. That board's device tree is
in this tree, and its MAC takes the probe-time reset path this commit
removes.

## Phase 1: Commit message
- **1.1 Record:** subsystem `net: stmmac: sun8i:`. The verb is "reset …
  after"; the intent is to move the MAC soft reset from probe to the DMA
  reset callback, which runs once the PHY is up. This is a bug fix in
  practice.
- **1.2 Record:** Tested-by and Reviewed-by from Maxime Chevallier
  (Bootlin, stmmac reviewer), author's SoB, `Link:` to the v6 posting,
  SoB from Jakub Kicinski. No Reported-by, no `Fixes:`, no Cc: stable.
  The posted v5 and v6 both had `Fixes: 9f93ac8d4085 ("net-next: stmmac:
  Add dwmac-sun8i")`. That tag is gone from the applied commit, so it
  was dropped when Jakub applied it.
- **1.3 Record:** The MAC soft reset needs a running receive clock from
  the PHY. If that clock is missing when probe runs, the reset times out
  and probe fails. The MAC and its MDIO bus are torn down and nothing
  ever retries.
- **1.4 Record:** It is a real fix, but it arrived as patch 1/3 of a
  series adding a new SoC variant (H616 EMAC1).

## Phase 2: Diff analysis
- **2.1 Record:** one file, about 26 lines added and 27 removed.
  Touched: `sun8i_dwmac_reset()` (signature changed to take `ioaddr`),
  `sun8i_dwmac_dma_reset()`, `mdio_mux_syscon_switch_fn()` and
  `sun8i_dwmac_probe()`. A surgical change.
- **2.2 Record:**
  - `sun8i_dwmac_dma_reset()` used to only clear registers and return 0.
    It now masks interrupts, does the real soft reset, still clears DMA
    and interrupt state even on timeout, and returns the reset result.
  - The unconditional reset in the probe `else` branch (variants without
    an internal PHY) is removed.
  - The mux-switch reset stays, now with its own error print.
- **2.3 Record:** hardware sequencing bug. The reset ran before anything
  guaranteed the PHY's receive clock. It now runs from
  `stmmac_hw_setup()` → `stmmac_init_dma_engine()` → `stmmac_reset()`,
  after the PHY has been attached and resumed.
- **2.4 Record:** The logic is easy to check. One side effect: the sun8i
  reset callback can now return an error on open, resume and MTU change,
  where before it never failed.

## Phase 3: Git history
- **3.1 Record:** blame shows the reset helper and the DMA reset
  callback came from 9f93ac8d4085 (v4.13). The probe-time `else` reset
  came from 634db83b82658 (2017, v4.15). The behaviour has been the same
  in every tree since.
- **3.2 Record:** The applied commit has no `Fixes:`. The posted target,
  9f93ac8d4085, is in this tree.
- **3.3 Record:** Mainline is fee9c17671b6f, patch 1/3; patches 2 and 3
  add the H616 EMAC1 binding and variant. Nothing in this fix depends on
  them.
  - The one prerequisite that matters is 06232cb44bc8e, which resumes
    the PHY before hardware setup on reopen. It is an ancestor of this
    tree's HEAD.
  - Without it, an MTU change on a running interface would hit the reset
    while the PHY is powered down.
- **3.4 Record:** James Hilliard is an active stmmac contributor. His
  separate series of stmmac core error-path fixes, which grew to 19
  patches, mostly did not land.
- **3.5 Record:** It applies standalone. The upstream parent and v7.3.6
  differ in this file only in an unrelated `get_ephy_nodes()` hunk.

## Phase 4: Mailing list
- **4.1 Record:** b4 dig shows v1–v6. Changes in v3–v5:
  - v3: the reset move was added.
  - v4: the timeout handling was kept.
  - v5: Maxime asked for the generic core fixes to go to net separately;
    the `Fixes:` tag was added.
  - v6: tags only. No NAKs.
- **4.2 Record:** It went to the netdev maintainers, Chen-Yu Tsai,
  Jernej Skrabec, Samuel Holland, Corentin Labbe, linux-sunxi and
  netdev. Maxime tested on H2+.
- **4.3 Record:** Pedro Santos, 2026-08-22, "[PATCH net] net: stmmac:
  dwmac-sun8i: reset the EMAC when opening, not when probing":
  - Same approach, same `Fixes:` tag.
  - Reproduces the Orange Pi Zero 3 failure with BMCR and
    EMAC_BASIC_CTL1 readings.
  - Tested over 5 warm reboots and a cold boot.
  - Paolo Abeni forwarded an AI review with Medium concerns (100 ms
    timeout, comment placement). No v2 was posted. This mainline commit
    supersedes it.
- **4.4 Record:** The review bot raised three points on v6:
  - H3/H5 boards using an external PHY are still exposed through the
    mux-switch reset.
  - The 100 ms timeout may be tight right after the PHY resumes.
  - A failed reopen after an MTU change can double-free DMA rings in the
    stmmac core.

  The double free is a core bug that already existed. It was unreachable
on sun8i only because this reset never failed. Other stmmac variants
whose DMA reset can time out (dwmac1000, dwmac4) are already exposed to
it.
- **4.5 Record:** No stable-specific discussion found. No regression
  reports since the commit was merged; the only later hits are the net
  pull for 7.4.

## Phase 5: Code semantics
- **5.1 Record:** `sun8i_dwmac_dma_reset`, `sun8i_dwmac_reset`,
  `mdio_mux_syscon_switch_fn`, `sun8i_dwmac_probe`.
- **5.2 Record:** `.reset` reaches `stmmac_reset()` (hwif.c:100), called
  from `stmmac_init_dma_engine()` (stmmac_main.c:3286), which is called
  from `stmmac_hw_setup()`. That in turn runs from `__stmmac_open()`
  (open, MTU change, XDP) and `stmmac_resume()`.
- **5.3 Record:** In this tree, `phylink_prepare_resume()` runs before
  `stmmac_hw_setup()` in both `__stmmac_open()` and `stmmac_resume()`,
  and stmmac sets `mac_requires_rxc` (stmmac_main.c:1387).
- **5.4 Record:** Reached on every boot or probe of the affected boards.
  The warm-reboot case only needs a normal ifdown followed by a reboot.
- **5.5 Record:** Other stmmac variants already do their soft reset
  inside this callback, not at probe.

## Phase 6: This tree
- **6.1 Record:** The tree is v7.3.6. The probe-time reset is present at
  lines 1220–1223. `sun50i-h618-orangepi-zero3.dts` is present, and
  `sun50i-h616.dtsi` gives emac0 the `allwinner,sun50i-a64-emac`
  fallback (no internal PHY), so it takes the reset path being removed.
- **6.2 Record:** `git apply --check` is clean (offset −4).
- **6.3 Record:** No equivalent fix is in this tree.

## Phase 7: Subsystem
- **7.1 Record:** Ethernet driver for Allwinner SoCs
  (`drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c`). It is used on
  many popular SBCs (Orange Pi, Pine64, BigTreeTech and others).
- **7.2 Record:** stmmac is actively developed. The sun8i glue code
  changes rarely.

## Phase 8: Impact and risk
- **8.1 Record:** Allwinner boards using dwmac-sun8i, mainly those with
  an external PHY.
- **8.2 Record:** Triggered by a warm reboot after ifdown on boards with
  no PHY reset line, or a PHY that is not clocking at probe time.
  Deterministic on the affected boards.
- **8.3 Record:** No Ethernet until the next cold boot. Severity HIGH
  for those users.
- **8.4 Record:** Benefit is high. Risk is low to medium: the reset now
  runs on every open and resume, and a timeout there now fails hardware
  setup. It has been in mainline since v7.4-rc1 with no follow-up fixes
  or reverts.

## Phase 9: Synthesis
- **For:**
  - Documented failure on existing hardware.
  - Small, single file, clean apply.
  - Tested by Maxime on H2+ and, for the identical approach, by Pedro on
    H618.
  - Reviewed by the stmmac reviewer.
  - The author meant it as a fix (`Fixes:` was in the posting).
  - The prerequisite 06232cb44bc8e is present.
  - No regressions reported.
- **Against:**
  - It went in through net-next and the `Fixes:` tag was dropped when it
    was applied.
  - It changes when the reset happens, and makes the already-broken core
    error path after a failed MTU-change reopen reachable on sun8i.
  - The H3/H5 mux-switch reset path is still exposed.
- **9.2 stable rules:**
  1. Obviously correct and tested: PASS.
  2. Fixes a real bug: PASS.
  3. Important: PASS (lost network interface).
  4. Small: PASS.
  5. No new feature or API: PASS.
  6. Applies to this tree: PASS.
- **9.3 Record:** It works like a hardware-sequencing workaround; no
  formal exception category applies.

## Verification
- [Phase 1] Read the commit in ~/linux (fee9c17671b6f); confirmed the v6
  posting carried a `Fixes:` tag that the applied commit lacks.
- [Phase 2] Read the 7.3.6 code: the probe `else` reset is at lines
  1220–1223, and `sun8i_dwmac_dma_reset()` returns 0 unconditionally.
- [Phase 3] `git blame`: 9f93ac8d4085 (v4.13) and 634db83b82658. `git
  merge-base --is-ancestor 06232cb44bc8e HEAD`: present. `git describe
  --contains fee9c17671b6f`: v7.4-rc1. No later commits to this file in
  mainline or next-20261127 that fix or revert it.
- [Phase 4] `b4 dig -a`: v1–v6. Read the v5 and v6 threads (Maxime's
  tags and his request to move the core fixes to net, the review-bot
  findings). Read Pedro Santos's 2026-08-22 patch and Paolo's reply via
  lei. A lore search found no regression reports since October.
- [Phase 5] Confirmed the call chain `stmmac_reset()` →
  `stmmac_init_dma_engine()` → `stmmac_hw_setup()` from
  `__stmmac_open()` and `stmmac_resume()`, with
  `phylink_prepare_resume()` before it in both.
- [Phase 6] `git apply --check` is clean. Confirmed the Orange Pi Zero 3
  device tree is present and its emac0 uses the a64 fallback (no
  internal PHY).
- UNVERIFIED: not compile-tested (a clean apply using only symbols
  already in the file). Not tested on hardware. Whether 100 ms is enough
  for every PHY right after it resumes is unknown; the testers above saw
  no problem.

**YES**

 .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 53 +++++++++----------
 1 file changed, 26 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 48c52eb962335..9598c386bb216 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -269,11 +269,33 @@ static const struct emac_variant emac_variant_h6 = {
 #define SYSCON_ETCS_EXT_GMII	0x1
 #define SYSCON_ETCS_INT_GMII	0x2
 
+static int sun8i_dwmac_reset(void __iomem *ioaddr)
+{
+	u32 v;
+
+	v = readl(ioaddr + EMAC_BASIC_CTL1);
+	writel(v | 0x01, ioaddr + EMAC_BASIC_CTL1);
+
+	/* The timeout was previously set to 10ms, but some board (OrangePI0)
+	 * need more if no cable plugged. 100ms seems OK
+	 */
+	return readl_poll_timeout(ioaddr + EMAC_BASIC_CTL1, v,
+				  !(v & 0x01), 100, 100000);
+}
+
 /* sun8i_dwmac_dma_reset() - reset the EMAC
  * Called from stmmac via stmmac_dma_ops->reset
  */
 static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
 {
+	int ret;
+
+	writel(0, ioaddr + EMAC_INT_EN);
+
+	/* The PHY receive clock must be running for the reset to complete. */
+	ret = sun8i_dwmac_reset(ioaddr);
+
+	/* Leave DMA and interrupts disabled even if the reset timed out. */
 	writel(0, ioaddr + EMAC_RX_CTL1);
 	writel(0, ioaddr + EMAC_TX_CTL1);
 	writel(0, ioaddr + EMAC_RX_FRM_FLT);
@@ -281,7 +303,7 @@ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
 	writel(0, ioaddr + EMAC_TX_DESC_LIST);
 	writel(0, ioaddr + EMAC_INT_EN);
 	writel(0x1FFFFFF, ioaddr + EMAC_INT_STA);
-	return 0;
+	return ret;
 }
 
 /* sun8i_dwmac_dma_init() - initialize the EMAC
@@ -738,27 +760,6 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_TX_FLOW_CTL);
 }
 
-static int sun8i_dwmac_reset(struct stmmac_priv *priv)
-{
-	u32 v;
-	int err;
-
-	v = readl(priv->ioaddr + EMAC_BASIC_CTL1);
-	writel(v | 0x01, priv->ioaddr + EMAC_BASIC_CTL1);
-
-	/* The timeout was previously set to 10ms, but some board (OrangePI0)
-	 * need more if no cable plugged. 100ms seems OK
-	 */
-	err = readl_poll_timeout(priv->ioaddr + EMAC_BASIC_CTL1, v,
-				 !(v & 0x01), 100, 100000);
-
-	if (err) {
-		dev_err(priv->device, "EMAC reset timeout\n");
-		return err;
-	}
-	return 0;
-}
-
 /* Search in mdio-mux node for internal PHY node and get its clk/reset */
 static int get_ephy_nodes(struct stmmac_priv *priv)
 {
@@ -895,7 +896,9 @@ static int mdio_mux_syscon_switch_fn(int current_child, int desired_child,
 		/* After changing syscon value, the MAC need reset or it will
 		 * use the last value (and so the last PHY set).
 		 */
-		ret = sun8i_dwmac_reset(priv);
+		ret = sun8i_dwmac_reset(priv->ioaddr);
+		if (ret)
+			dev_err(priv->device, "EMAC reset timeout\n");
 	}
 	return ret;
 }
@@ -1217,10 +1220,6 @@ static int sun8i_dwmac_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev, "Failed to register mux\n");
 			goto dwmac_mux;
 		}
-	} else {
-		ret = sun8i_dwmac_reset(priv);
-		if (ret)
-			goto dwmac_remove;
 	}
 
 	pm_runtime_put(&pdev->dev);
-- 
2.53.0

