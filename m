Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873697;
	b=nSI5NlwVh4zam1b+qz0YhF0lx0dLB8rYNBoyVNitTT/ifH2JqXB76TRS6jWW8RtUImmK
	 jcLGfpZh+dn0+CmQgtwdhmQ1MAP6Ch1o5HzzIUR48fjz/M+MxCe1b+Vo749zZMfxgJrRL
	 QRndCAwKDPI2icJKmbA75Q3fe6reIu2hU2keS658a8C8X9iDaMfUUVWZpMjWXeKPFmkaW
	 hu8ghOUtMLyarAeBzUUJIvNwHRWgprhBCcdi/wTa23NeaGjB49OCSgDWlcYhor7xcy8Mz
	 tSpKJDLYwWoxV+A8uz0DvXX22vMdWabQZy86Wie91Pn4I1tvtY5YIICAOClLkJ1repg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WknFbDyjQ9NeQ4hgpLwRH3gFCseIs6BZSkRkTpO9QOQ=;
	b=ATjj2Fof5OZc5iS+Dqh4J31JdFnkqbPnGdWEGNSooM0qeoQkdV56MQJbW31rVb6Tv2HT
	 LDpx8DZGEJjgmMZz9B2ZqHgICAfp2CO0UmtL0zReTKkljSAjsFqIXfwK+aSvOaJpbMKhv
	 PruXGUyA3cGYcNxaZZnuu/VZxtVoHE3xaEW5Rn5TT4352Hl7ztoM/L5NoQJZqLxue+zuc
	 kpx5L7y3TSoK3febpXm43s+QhIDMwR/IRBZ9ksFa17PxKezHCBCpGNZ1MpGb01OF8SLGJ
	 KY+vgzyTsJ8BS6L/Q2pmAIlRy22Hw9/+zxTG/TWjBI2996NSARnCnGXv+Q6jqibO3bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIKhAmgT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AF6606EB3F;
	Mon, 21 Dec 2026 17:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIKhAmgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921581F000E4;
	Mon, 21 Dec 2026 17:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873696;
	bh=WknFbDyjQ9NeQ4hgpLwRH3gFCseIs6BZSkRkTpO9QOQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eIKhAmgTKZWPhQr2i2nvw2/aA18uaWbht4c4v4OewiMUIhujo7FtEeWjeHNMD0Rfz
	 ESLrDS0e0M5qXJIOCqCkGNGe6j26eOHSCSfA6dikgy/6RVoTK55Hou4PiFXUEjriKh
	 EqtKfpBWRo69uPuUDQ4zt00O8exNnATKyXpOTjM+nI1WeAD23Ww1jhw3ZaDFR6mAmz
	 qqhJdH1oWNsQOCS/JoKfRPWSDPdMqfuw6uNjJK4Xs5fXpKk1oReQJXsOfa1/zdm0pe
	 smEdpQgtaUABv2FN+99d4TSY8bQw2hVRR15YFcrC4XRFPEcvF0UhB7io9rOjuK+VAT
	 15Y+tqdu/uB+g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrew@lunn.ch,
	f.fainelli@gmail.com,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: dsa: mxl-gsw1xx: force internal PHYs into a known reset state
Date: Mon, 21 Dec 2026 11:53:06 -0500
Message-ID: <20261221171316.1184659-271-sashal@kernel.org>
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

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

[ Upstream commit 82e2c7db0830d67d335ed4d1174fb2a9a2becb34 ]

When bootstrapped with PS_NOWAIT = 0 the internal PHYs stay held in
reset, so the driver only worked with PS_NOWAIT = 1 where they are
released automatically.

Add a ->setup() hook, run before the MDIO bus is registered so PHY IDs
are readable during the bus scan, that programs the RST_REQ PHY reset
lines: release the PHYs of used ports and hold all other internal PHYs
in reset. Driving both directions yields the same state regardless of
the PS_NOWAIT bootstrap and keeps unused PHYs from staying powered.

A single 300ms settle delay is applied only when at least one PHY is
released.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Link: https://patch.msgid.link/20260929125143.2890583-1-alexander.sverdlin@siemens.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `82e2c7db0830` to the checked-out v7.3.6 tree.** Its GSW1xx
driver registers the MDIO bus while the internal PHYs can still be held
in reset. On a board strapped with `PS_NOWAIT=0`, that prevents
discovery of the PHYs used by its Ethernet ports. The patch supplies the
reset sequence the hardware requires, applies cleanly, and builds
against this checkout. The main cost is a 300 ms wait during switch
setup on working `PS_NOWAIT=1` boards that use an internal PHY. [Local
switch setup](/home/sasha/linux-
cve/drivers/net/dsa/lantiq/lantiq_gswip_common.c:690) · [MaxLinear
GSW141 datasheet, boot
procedure](https://www.maxlinear.com/ds/617911_gsw141_ds_rev1.13.pdf)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `net: dsa: mxl-gsw1xx`. The verb is *force*.
  The intent is to establish the required internal-PHY reset state
  before MDIO discovery.
- **1.2 Record:** The complete trailers are `Signed-off-by: Alexander
  Sverdlin <alexander.sverdlin@siemens.com>`, `Link: https://patch.msgid
  .link/20260929125143.2890583-1-alexander.sverdlin@siemens.com`, and
  `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. There are no
  reporter, tester, reviewer, acknowledgment, `Fixes`, or stable
  trailers. [Original submission](https://patch.msgid.link/2026092912514
  3.2890583-1-alexander.sverdlin@siemens.com)
- **1.3 Record:** The author describes two bootstrap settings. With
  `PS_NOWAIT=1`, the hardware releases the PHYs automatically. With
  `PS_NOWAIT=0`, the host must release them. The existing driver omits
  that step, leaving PHY IDs unreadable during discovery. The message
  gives no affected kernel version, crash trace, or measured power
  saving. [Author’s submission](https://lkml.iu.edu/2609.3/12579.html)
- **1.4 Record:** This is an explicit hardware-initialization fix.
  Holding unused PHYs in reset is a secondary benefit. Restoring the
  used ports is the reason to backport it.

### Phase 2 — Diff

- **2.1 Record:** Four files under `drivers/net/dsa/lantiq/`, **49
  insertions and zero deletions**. `lantiq_gswip.h` gains 2 lines,
  `lantiq_gswip_common.c` gains 10, `mxl-gsw1xx.c` gains 35, and `mxl-
  gsw1xx.h` gains 2. The executable changes are in `gswip_setup()` and
  the new `gsw1xx_setup()`.
- **2.2 Record:** The eight hunks add an optional private callback,
  invoke it after disabling MDIO auto-polling and before registering the
  bus, implement the callback, install it in four variant descriptors,
  and define the per-port reset bit. A register-access error returns
  from setup before discovery proceeds. [Upstream commit and
  diff](https://git.kernel.org/netdev/net-next/c/82e2c7db0830)
- **2.3 Record:** This fixes an initialization-order bug. `phy_mask`
  selects the internal-port reset bits. Within that mask, `~active_mask`
  clears reset for used ports and asserts it for unused ports. The
  variant capability functions stop the loop before the first external
  port. The SGMII shell reset at bit 5 is outside both resulting masks.
  [Local capability functions](/home/sasha/linux-
  cve/drivers/net/dsa/lantiq/mxl-gsw1xx.c:530) · [Regmap mask
  semantics](/home/sasha/linux-cve/drivers/base/regmap/regmap.c:3270)
- **2.4 Record:** The change is contained to switch setup. One timing
  detail matters for stable: after a successful register update, the
  code sleeps whenever `active_mask` is nonzero, even if the selected
  PHYs were already out of reset. I also checked the two-PHY GSW120/125
  variants. With their physically absent ports 2 and 3 unused, the patch
  sets both corresponding bits to one, as both datasheets require.
  [GSW120 reset
  register](https://www.maxlinear.com/ds/617931_gsw120_ds_rev1.8.pdf) ·
  [GSW125 reset
  register](https://www.maxlinear.com/ds/620247_gsw125_ds_rev1.3.pdf)

### Phase 3 — Git history

- **3.1 Record:** Blame and the original source trace the omission to
  `22335939ec90`, which introduced the GSW1xx driver. Its shell-reset
  operations addressed SGMII only. Ancestry checks place the driver in
  v6.19-rc1 and v6.19, and outside v6.18. It is an ancestor of this
  checkout.
- **3.2 Record:** There is no `Fixes:` target to follow. I inspected the
  driver-introduction commit directly and verified its membership in
  `HEAD`.
- **3.3 Record:** Relevant local history includes `322a1e6f3d68` for the
  common/MMIO split, `6d6228402249` for the capability switch
  statements, and `afe813fd89ec` for GSW150 support. All the structures
  used by the patch exist locally. The submission is a single patch.
- **3.4 Record:** Sverdlin previously implemented this driver’s R(G)MII
  slew-rate configuration in `dbf24ab58fec` and tested the original
  driver. That earlier test applies to the driver introduction. Hauke
  Mehrtens is the listed driver maintainer. [Local MAINTAINERS
  entry](/home/sasha/linux-cve/MAINTAINERS:14725)
- **3.5 Record:** The patch has no missing prerequisite. The exact
  upstream diff applied to v7.3.6, and the resulting driver objects
  compiled.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched v5 by patch ID. `-a` found v3–v5
  under the final subject, and the changelog and downloaded threads
  supplied v1 and v2. Andrew Lunn commented on v1. Daniel Golle
  requested consistent reset state across strap settings, identified
  unused ports missed by v3, and conditionally reviewed v4. V5 corrected
  variant detection and included used DSA cascade ports. Sverdlin
  explicitly omitted Golle’s v4 `Reviewed-by` after changing the loop.
  V5 was the latest revision found. [V5
  changelog](https://lkml.iu.edu/2609.3/12579.html) · [V4 discussion](ht
  tps://lore.kernel.org/netdev/20260922104124.311334-1-
  alexander.sverdlin@siemens.com/T/)
- **4.2 Record:** `b4 dig -w` confirmed that Golle, Mehrtens, DSA
  maintainers Lunn and Vladimir Oltean, networking maintainers including
  Kicinski, Russell King, `netdev`, and `linux-kernel` received the
  patch. The v5 thread contains the submission and application
  notification. It supplies no independent hardware-test result.
- **4.3 Record:** The commit links to the patch discussion. Sverdlin
  reported the limitation himself and believed he was the only person
  affected. An earlier message from Rasmus Villemoes independently
  documents observing `PS_NOWAIT=0` hardware, but concerns SerDes
  polarity. I found no second report of this specific PHY-discovery
  failure. [Sverdlin’s
  account](https://lists.openwall.net/netdev/2026/09/25/170) ·
  [Villemoes’s
  observation](https://lore.kernel.org/netdev/878qfivctr.fsf@prevas.dk/)
- **4.4 Record:** V1–v5 are revisions of one patch. No companion patch
  is required.
- **4.5 Record:** **The author deliberately targeted net-next.** He said
  the released driver worked on tested `PS_NOWAIT=1` hardware and viewed
  `PS_NOWAIT=0` as extending board support. An automated v3 review also
  raised the effect on working configurations. I found no stable-list
  nomination or maintainer veto. The author’s objection is the strongest
  evidence against backporting. [Author’s stable-suitability
  explanation](https://lists.openwall.net/netdev/2026/09/25/170)

### Phase 5 — Code semantics

- **5.1 Record:** The modified function is `gswip_setup()`. The added
  function is `gsw1xx_setup()`. The existing capability functions supply
  the variant-specific port layout.
- **5.2 Record:** The MDIO driver’s `gsw1xx_probe()` calls
  `gswip_probe_common()`, which registers the DSA switch. DSA parses the
  available firmware ports and assigns port roles before calling
  `ds->ops->setup()`. Consequently, the new callback can distinguish a
  used port from an absent or disabled one at this point. [Driver
  probe](/home/sasha/linux-cve/drivers/net/dsa/lantiq/mxl-gsw1xx.c:778)
  · [DSA probe ordering](/home/sasha/linux-cve/net/dsa/dsa.c:1534)
- **5.3 Record:** The callback queries `phylink_get_caps()`, checks
  `dsa_is_unused_port()`, calls `regmap_update_bits()` once, and
  conditionally calls `msleep(300)`. The shared capability function
  marks indices 0–3 internal. The GSW150 function marks 0–4 internal.
  [Port capabilities](/home/sasha/linux-cve/drivers/net/dsa/lantiq/mxl-
  gsw1xx.c:539) · [DSA unused-port test](/home/sasha/linux-
  cve/include/net/dsa.h:557)
- **5.4 Record:** For a DT-described Clause 22 PHY without a supplied
  ID, `gswip_mdio()` registers the bus, firmware-node PHY registration
  calls `get_phy_device()`, and `get_phy_c22_id()` reads
  `MII_PHYSID1/2`. The MDIO parser can report a missing PHY and
  continue. The dependent user port can then fail PHY attachment before
  its netdevice is registered. The verified impact is loss of the
  affected ports. [MDIO setup](/home/sasha/linux-
  cve/drivers/net/dsa/lantiq/lantiq_gswip_common.c:187) · [PHY ID
  reads](/home/sasha/linux-cve/drivers/net/phy/phy_device.c:1002) ·
  [User-port setup](/home/sasha/linux-cve/net/dsa/user.c:2821)
- **5.5 Record:** The sibling Lantiq GPHY firmware path already waits
  300 ms before MDIO communication and documents reports of failed PHY
  detection without a delay. The existing GSW1xx shell-reset writers
  target the separate SGMII bit. [Sibling driver
  delay](/home/sasha/linux-
  cve/drivers/net/dsa/lantiq/lantiq_gswip.c:296)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The Makefile agrees. The checkout goes directly from
  disabling auto-polling to configuring the MDIO clock and registering
  the bus. [Local setup sequence](/home/sasha/linux-
  cve/drivers/net/dsa/lantiq/lantiq_gswip_common.c:690)
- **6.2 Record:** `git apply --check --verbose` succeeded for all four
  files. Five hunks in `mxl-gsw1xx.c` had a one-line offset. No edits
  were needed. In a temporary patched copy, Kbuild compiled the
  MaxLinear driver, shared GSWIP code, and sibling Lantiq driver.
- **6.3 Record:** The candidate is outside `HEAD` ancestry. Path-limited
  history and direct inspection found no equivalent internal-PHY reset
  fix in the checkout.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** in scope. This is a hardware-specific
  Ethernet switch driver under `drivers/net/dsa/lantiq/`. Only the four
  GSW1xx variant descriptors install the callback.
- **7.2 Record:** The local subsystem history shows ongoing maintenance,
  including GSW150 support, chip-ID validation, SerDes fixes, and an
  MDIO flow-control register correction. The missing PHY reset dates to
  the original driver.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is boards using
  `CONFIG_NET_DSA_MXL_GSW1XX` with used internal PHYs. The local
  binding’s GSW125 example describes two LAN ports that depend on those
  PHYs. [Driver configuration](/home/sasha/linux-
  cve/drivers/net/dsa/lantiq/Kconfig:14) · [GSW125 binding
  example](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/net/dsa/lantiq,gswip.yaml:300)
- **8.2 Record:** The trigger is switch initialization with
  `PS_NOWAIT=0` and PHY reset still asserted. It is determined by
  hardware state at probe. I found no ordinary unprivileged packet or
  syscall trigger. Deployment frequency is unknown.
- **8.3 Record:** **HIGH for the affected board.** Its configured
  internal Ethernet ports can be unusable. The evidence establishes a
  connectivity failure, with no reported system crash, corruption, or
  security impact.
- **8.4 Record:** **High benefit on affected boards, low regression
  risk.** The register update has a bounded mask, and the code runs at
  setup. The measurable trade-off is the requested 300 ms sleep on each
  successful setup that uses an internal PHY, including already-working
  boards. Physical timing and power savings were not measured here.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the vendor-
  documented reset requirement, the missing operation in v7.3.6, loss of
  usable ports, clean applicability, and successful build and logic
  tests. Evidence against includes the author’s narrow assessment of
  demand, the added delay on working boards, and the lack of a v5
  hardware-test report. The number of affected deployments remains
  unknown.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:6)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Reset polarity and ordering
match the datasheet. The objects compiled and 34,816 simulated setup
cases passed. Physical-switch validation remains unverified. |
| Fixes a real user-visible bug | PASS | The existing MDIO path needs a
responding PHY to discover the device and attach the port. |
| Important issue | PASS | Affected boards lose the use of their
internal Ethernet ports. |
| Small and contained | PASS | 49 added lines across four related driver
files, 97 lines counting ordinary diff context. |
| No new feature or public API | PASS | An optional driver-private
callback programs an existing register on already-matched switch models.
|
| Applies to this tree | PASS | Exact upstream patch applied and
compiled against v7.3.6. |

- **9.3 Record:** The applicable category is hardware-specific
  initialization for an existing driver.
- **9.4 Record:** I give the documented loss of Ethernet service more
  weight than the uncertain deployment count. The author identified a
  real limitation, the hardware manual assigns the missing operation to
  the host, and this checkout contains the code that omits it.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `git describe HEAD`, Makefile version,
and commit trailers. Located the exact candidate by a path-limited
subject search. The matching project-memory directory had no memory
index. |
| 2 | Read the complete upstream diff, counted files, hunks and lines,
inspected regmap’s mask operation, and checked the GSW120/125 register
specifications. `git diff --check` passed. |
| 3 | Ran bounded blame on all four affected files, inspected the
original driver and GSW150 commits, checked release and `HEAD` ancestry,
and searched file, author, and function history with path limits. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. Retrieved and read all five
revision threads. Direct Lore HTML requests failed with HTTP 403, and an
auxiliary search returned 503. The `b4` mailboxes recovered the
discussion. A stable-list-filtered archive query found no match, and a
control query returned known stable-list mail. |
| 5 | Semcode was unavailable. Traced callers and callees in the local
DSA, OF-MDIO, PHY, regmap, and driver sources. Checked port-role
initialization, PHY-ID discovery, and the sibling delay. |
| 6 | Ran a clean-apply check, applied the patch in a temporary copy,
built all three driver objects, and verified the MaxLinear object
contains `gsw1xx_setup`. The checkout’s driver files remained clean. |
| 7 | Checked Kconfig, hardware match tables, `MAINTAINERS`, and the
last 20 path-limited subsystem commits. |
| 8 | Ran the actual setup and capability function bodies with simulated
port state, register I/O, errors, and sleep. All 34,816 cases passed,
including reset already released, all internal ports unused,
preservation of other bits, and register failure. No GSW1xx device was
available for a physical test. |
| 9 | Compared the verified behavior, author’s objection, and test
limits against the local stable rules. Hardware timing, power
consumption, and deployment count remain unverified. |

**YES**

 drivers/net/dsa/lantiq/lantiq_gswip.h        |  2 ++
 drivers/net/dsa/lantiq/lantiq_gswip_common.c | 10 ++++++
 drivers/net/dsa/lantiq/mxl-gsw1xx.c          | 35 ++++++++++++++++++++
 drivers/net/dsa/lantiq/mxl-gsw1xx.h          |  2 ++
 4 files changed, 49 insertions(+)

diff --git a/drivers/net/dsa/lantiq/lantiq_gswip.h b/drivers/net/dsa/lantiq/lantiq_gswip.h
index 0b75be14dc109..4f95877c59d1d 100644
--- a/drivers/net/dsa/lantiq/lantiq_gswip.h
+++ b/drivers/net/dsa/lantiq/lantiq_gswip.h
@@ -261,6 +261,8 @@ struct gswip_hw_info {
 	const struct gswip_pce_microcode (*pce_microcode)[];
 	size_t pce_microcode_size;
 	enum dsa_tag_protocol tag_protocol;
+
+	int (*setup)(struct dsa_switch *ds);
 	void (*phylink_get_caps)(struct dsa_switch *ds, int port,
 				 struct phylink_config *config);
 	struct phylink_pcs *(*mac_select_pcs)(struct phylink_config *config,
diff --git a/drivers/net/dsa/lantiq/lantiq_gswip_common.c b/drivers/net/dsa/lantiq/lantiq_gswip_common.c
index 0e8eedf64d3a3..61624f251aeb3 100644
--- a/drivers/net/dsa/lantiq/lantiq_gswip_common.c
+++ b/drivers/net/dsa/lantiq/lantiq_gswip_common.c
@@ -689,6 +689,16 @@ static int gswip_setup(struct dsa_switch *ds)
 	 */
 	regmap_write(priv->mdio, GSWIP_MDIO_MDC_CFG0, 0x0);
 
+	/* GSW1xx will wake up the PHYs here, so it makes sense that it happens
+	 * after the auto-polling deactivation above, but before the MDIO bus
+	 * registration below
+	 */
+	if (priv->hw_info->setup) {
+		err = priv->hw_info->setup(ds);
+		if (err)
+			return err;
+	}
+
 	/* Configure the MDIO Clock 2.5 MHz */
 	regmap_write_bits(priv->mdio, GSWIP_MDIO_MDC_CFG1, 0xff, 0x09);
 
diff --git a/drivers/net/dsa/lantiq/mxl-gsw1xx.c b/drivers/net/dsa/lantiq/mxl-gsw1xx.c
index a1104b2f92a92..13fc0b3ec76da 100644
--- a/drivers/net/dsa/lantiq/mxl-gsw1xx.c
+++ b/drivers/net/dsa/lantiq/mxl-gsw1xx.c
@@ -588,6 +588,37 @@ static void gsw150_phylink_get_caps(struct dsa_switch *ds, int port,
 	gsw1xx_phylink_get_lpi_caps(config);
 }
 
+static int gsw1xx_setup(struct dsa_switch *ds)
+{
+	struct gsw1xx_priv *priv = container_of(ds->priv, struct gsw1xx_priv, gswip);
+	struct gswip_priv *gswip_priv = ds->priv;
+	u32 active_mask = 0;
+	u32 phy_mask = 0;
+	int port, ret;
+
+	for (port = 0; port < gswip_priv->hw_info->max_ports; port++) {
+		struct phylink_config cfg = {};
+
+		gswip_priv->hw_info->phylink_get_caps(ds, port, &cfg);
+		if (!test_bit(PHY_INTERFACE_MODE_INTERNAL, cfg.supported_interfaces))
+			break;
+
+		phy_mask |= GSW1XX_RST_REQ_PHY(port);
+
+		if (!dsa_is_unused_port(ds, port))
+			active_mask |= GSW1XX_RST_REQ_PHY(port);
+	}
+
+	ret = regmap_update_bits(priv->shell, GSW1XX_SHELL_RST_REQ, phy_mask, ~active_mask);
+	if (ret)
+		return ret;
+
+	if (active_mask)
+		msleep(300);
+
+	return 0;
+}
+
 static struct phylink_pcs *gsw1xx_phylink_mac_select_pcs(struct phylink_config *config,
 							 phy_interface_t interface)
 {
@@ -829,6 +860,7 @@ static const struct gswip_hw_info gsw12x_data = {
 		[GSW1XX_MII_PORT] = GSWIP_MII_PCDU0,
 		[GSW1XX_MII_PORT + 1 ... GSWIP_MAX_PORTS - 1] = -1,
 	},
+	.setup			= gsw1xx_setup,
 	.mac_select_pcs		= gsw1xx_phylink_mac_select_pcs,
 	.phylink_get_caps	= &gsw1xx_phylink_get_caps,
 	.supports_2500m		= true,
@@ -851,6 +883,7 @@ static const struct gswip_hw_info gsw140_data = {
 		[GSW1XX_MII_PORT] = GSWIP_MII_PCDU0,
 		[GSW1XX_MII_PORT + 1 ... GSWIP_MAX_PORTS - 1] = -1,
 	},
+	.setup			= gsw1xx_setup,
 	.mac_select_pcs		= gsw1xx_phylink_mac_select_pcs,
 	.phylink_get_caps	= &gsw1xx_phylink_get_caps,
 	.supports_2500m		= true,
@@ -873,6 +906,7 @@ static const struct gswip_hw_info gsw141_data = {
 		[GSW1XX_MII_PORT] = GSWIP_MII_PCDU0,
 		[GSW1XX_MII_PORT + 1 ... GSWIP_MAX_PORTS - 1] = -1,
 	},
+	.setup			= gsw1xx_setup,
 	.mac_select_pcs		= gsw1xx_phylink_mac_select_pcs,
 	.phylink_get_caps	= gsw1xx_phylink_get_caps,
 	.port_setup		= gsw1xx_port_setup,
@@ -894,6 +928,7 @@ static const struct gswip_hw_info gsw150_data = {
 		[5] = 1,
 		[6] = 11,
 	},
+	.setup			= gsw1xx_setup,
 	.phylink_get_caps	= gsw150_phylink_get_caps,
 	/* There is only a single RGMII_SLEW_CFG register in GSW150 and it is
 	 * unknown if RGMII slew configuration affects both RGMII ports
diff --git a/drivers/net/dsa/lantiq/mxl-gsw1xx.h b/drivers/net/dsa/lantiq/mxl-gsw1xx.h
index caa8f1008587a..81bc00eabbfb3 100644
--- a/drivers/net/dsa/lantiq/mxl-gsw1xx.h
+++ b/drivers/net/dsa/lantiq/mxl-gsw1xx.h
@@ -110,6 +110,8 @@
 #define GSW1XX_SHELL_BASE			0xfa00
 #define  GSW1XX_SHELL_RST_REQ			0x01
 #define   GSW1XX_RST_REQ_SGMII_SHELL		BIT(5)
+/* Valid only for internal-PHY ports (vary per switch type) */
+#define   GSW1XX_RST_REQ_PHY(p)			BIT(p)
 #define  GSW1XX_SHELL_MANU_ID			0x10
 #define   GSW1XX_SHELL_MANU_ID_PNUML		GENMASK(15, 12)
 #define   GSW1XX_SHELL_MANU_ID_MANID		GENMASK(11, 1)
-- 
2.53.0

