Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874938;
	b=GIIPjEdFf1Io9rtLTbWj45hZPcpWGNDehQ72axaF+yhHt5AMPuMqot/x+qxpiwMYg4Td
	 FpAEpzXEQWFMM5yImJLxDr/4Bu6JrePBiEZ6rSLWAg4TFNyxGd9DeuG8Jl8g7GhoeVajq
	 0OoLn85n7CE+kxU38Tjmp4Av18rGCLVaxFmgg2ceQ3UZtKCDKhuLwMT74DWTsnc6XNhW+
	 IGVSPB9iU15K39bkuvFSM0VLsMi6ie7yiErTA8/s4zkKGIriWp7fVfQ00xKBjlfY8M7Q/
	 Yy5V69xVd2Nhbi/l7Rau2r09jZLaz3xMxZV/GInPyak8PvADDBn/SR/btOm7jlpsMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7sf/8MHq8h0yZfxv1Nh4p0/c2W2m4SWSqjuA4Q1JleE=;
	b=1cr+R1uVAzDhz/m8iXlM7bXj/20s7YZdavz5AQxF3X1+xCoR2kxo+PKqLBOVkk4w5+qM
	 XCbQT1GvQxQlFollY8PnKRjf4kH2bHNHZ/gktMYS9ygRJk9g5RO4YKu205rdCvLAzDkJj
	 zaDsASW74kMcfEJ772+n7UIebZ/0nnSctGcTT8OLMRzPpOy13to4of+yaWs5UpWHY/E5J
	 YYJP85NRuhDfLmDGRHzs+oBhBmfbg0A54/R5l5RDXexIzCoWDpB/11XL2VwQaY4UD6O+U
	 mAKHoll9h4niulqDaGr40jmbA+6UIiHHCxGZGMRFn+64m/am6MEltOGngLSVOKiOU1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ol5lJDdE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD47E6085E0E;
	Mon, 21 Dec 2026 17:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ol5lJDdE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 337081F000DE;
	Mon, 21 Dec 2026 17:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874938;
	bh=7sf/8MHq8h0yZfxv1Nh4p0/c2W2m4SWSqjuA4Q1JleE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ol5lJDdE5dSySVUijBcG6PqNNNURSNte87k43l2/eERoX66uLsX/NPXWklRmnTshj
	 eY38fmZO4CO3iuyudN1OFiUFG70o30ufnhAzp506qS/8sRC8LYsck3vhKcsqysqkgA
	 8pUM0epNMU4MVGJbS+Hbl4E2WQGaKFJ2n1KNs4OmxDz08MOIXvUlAa6z1rD/40FAzU
	 H6cY6hzv7+aGjILvWk85Vsk/IrR6XYBJEnYQpbf+TNrWGAzGqooUZVDZveEVXS0MR1
	 PVU2/AsUjlmQTcSLCvECC2nVb1XszNhT68u8uphX16f0AaKbe/Hqg5eIN/e99MQlnC
	 Qcfr62jYrlciA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rouven Czerwinski <rouven.czerwinski@linaro.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lxu@maxlinear.com,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: phy: mxl-gpy: add 2.5G for MXL86211C
Date: Mon, 21 Dec 2026 12:04:23 -0500
Message-ID: <20261221171316.1184659-948-sashal@kernel.org>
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

From: Rouven Czerwinski <rouven.czerwinski@linaro.org>

[ Upstream commit 83cfac9d70cbc502c763f6ef259fb18f9d27081f ]

The MXL86211C also supports 2.5G via 2500BASEX, switch the config init
to indicate support for that mode. Datasheet checks indicate that the
2.5G speed indication is the same between GPY211 & MXL86211C.

The same should be true for MXL86252 & MXL86282, those are not modified
for a lack of testing hardware.

With this change 2.5G negotiates correctly with a Mikrotik
CRS310-8G+2S+IN.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Rouven Czerwinski <rouven.czerwinski@linaro.org>
Link: https://patch.msgid.link/20260924-mainline-rouven-mxl2g5-v2-1-fc8367a4c3ad@linaro.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `83cfac9d70cb` to the checked-out **v7.3.6** tree. Its
MxL86211C driver already recognizes a negotiated 2.5 Gb/s link, but its
initializer omits the MAC-facing interface mode needed for phylink to
validate that speed. The one-line fix applies cleanly, and the author
verified 2.5 Gb/s negotiation with a MikroTik CRS310-8G+2S+IN. [Local
driver entry](/home/sasha/linux-cve/drivers/net/phy/mxl-gpy.c:1405) ·
[Hardware test report](https://lore.kernel.org/netdev/20260924-mainline-
rouven-mxl2g5-v2-1-fc8367a4c3ad@linaro.org/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `net: phy: mxl-gpy`, verb `add`. The stated
  intent is to enable 2.5 Gb/s negotiation on an MxL86211C through
  2500BASE-X.
- **1.2 Record:** The committed trailers are `Reviewed-by: Andrew Lunn
  <andrew@lunn.ch>`, `Signed-off-by: Rouven Czerwinski
  <rouven.czerwinski@linaro.org>`, `Link:
  https://patch.msgid.link/20260924-mainline-rouven-
  mxl2g5-v2-1-fc8367a4c3ad@linaro.org`, and `Signed-off-by: Jakub
  Kicinski <kuba@kernel.org>`. The original v2 email additionally
  carries a `Fixes:` trailer. There is no independent `Tested-by` or
  `Reported-by` in the commit.
  [Commit](https://git.kernel.org/netdev/net-next/c/83cfac9d70cb) ·
  [Posted v2](https://lore.kernel.org/netdev/20260924-mainline-rouven-
  mxl2g5-v2-1-fc8367a4c3ad@linaro.org/)
- **1.3 Record:** The author reports successful 2.5 Gb/s negotiation
  after correcting the initializer. The message identifies the switch
  and explains the compatible speed encoding. It gives neither an
  affected kernel version nor the exact pre-fix link speed.
- **1.4 Record:** Despite the verb `add`, this corrects incomplete
  support for a PHY already bound to the driver. Both the silicon and
  the existing driver status path support 2.5 Gb/s. [MaxLinear product s
  pecification](https://www.maxlinear.com/product/interface/ethernet/eth
  ernet-transceivers-phy/mxl86211c) · [Driver status
  path](/home/sasha/linux-cve/drivers/net/phy/mxl-gpy.c:652)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/net/phy/mxl-gpy.c`, with one
  insertion and one deletion. The sole hunk changes `.config_init` in
  the MxL86211C entry of `gpy_drivers[]`. No function body changes.
- **2.2 Record:** Before the patch, `gpy_config_init()` programs the
  receive-error counter. Afterward, `gpy21x_config_init()` sets the
  `2500BASEX` and `SGMII` bits in `phydev->possible_interfaces`, then
  calls `gpy_config_init()` and returns its result. This is the normal
  PHY initialization path. [Both callbacks](/home/sasha/linux-
  cve/drivers/net/phy/mxl-gpy.c:338)
- **2.3 Record:** The bug is an incomplete declaration of MAC-facing
  interfaces. The driver already decodes 2.5 Gb/s and selects 2500BASE-X
  for that speed. The patch makes that information available earlier,
  when phylink validates supported and advertised link modes. [Speed
  handling](/home/sasha/linux-cve/drivers/net/phy/mxl-gpy.c:585) ·
  [phylink validation](/home/sasha/linux-
  cve/drivers/net/phy/phylink.c:2015)
- **2.4 Record:** Regression risk is low. The wrapper preserves the
  original register write and error return. The material behavior change
  is that phylink now validates the intersection of the declared PHY
  interfaces and the host interfaces. A host declaring neither mode
  would fail that validation. [Interface check](/home/sasha/linux-
  cve/drivers/net/phy/phylink.c:2025)

### Phase 3 — Git history

- **3.1 Record:** `git blame` traces the callback assignment to
  `9d844da693d6`, which introduced the MxL86211C driver entry. Ancestry
  checks place it after v6.18 and in v6.19-rc1, v6.19, and local `HEAD`.
  Its first mainline release was v6.19.
- **3.2 Record:** Although the committed message has no `Fixes:`
  trailer, posted v2 names `9d844da693d6` explicitly. Its diff confirms
  that the model was registered with `gpy_config_init` from the start.
  Subsequent local file history includes SGMII in-band configuration and
  PHY statistics. The original assignment persists. [Introducing commit]
  (https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/co
  mmit/?id=9d844da693d6d0813714d9b5b7a58ac05c4cf7f0)
- **3.3 Record:** The relevant earlier change is `59f95f5da813`, which
  introduced `gpy21x_config_init()` to populate the GPY21x interface
  bitmap. The two posted revisions each contain one patch.
- **3.4 Record:** Rouven Czerwinski authored the change and reported the
  hardware result. A path-limited author search through the candidate
  found only this commit under `drivers/net/phy/`. `MAINTAINERS` lists
  Xu Liang for the MaxLinear driver and reviewer Andrew Lunn as an
  Ethernet PHY Library maintainer. [Driver
  maintainership](/home/sasha/linux-cve/MAINTAINERS:16238) · [PHY
  maintainership](/home/sasha/linux-cve/MAINTAINERS:9760)
- **3.5 Record:** Both the model entry and the helper are ancestors of
  local `HEAD`. The candidate introduces no new symbol and requires no
  companion patch.

### Phase 4 — Mailing-list and hardware evidence

- **4.1 Record:** `b4 dig` matched v1 by patch ID. Its `-a` output
  listed only v1, but retrieving the threads by message ID recovered
  both v1 and v2. They have identical patch IDs. V2 corrected the part
  and switch names and added the `Fixes:` trailer after automated
  review. Andrew Lunn reviewed v1. The retrieved threads contain no code
  objection or NAK. V2 was the latest revision found. [V1
  discussion](https://lore.kernel.org/netdev/20260922-mainline-rouven-
  mxl2g5-v1-1-a0ed53631a5f@linaro.org/) · [V2
  submission](https://lore.kernel.org/netdev/20260924-mainline-rouven-
  mxl2g5-v2-1-fc8367a4c3ad@linaro.org/)
- **4.2 Record:** `b4 dig -w` confirmed that Xu Liang, Andrew Lunn,
  Heiner Kallweit, Russell King, networking maintainers, `netdev`, and
  `linux-kernel` were included. Andrew supplied the recorded review.
  [Review reply](https://lore.kernel.org/netdev/b281721e-fcb3-4302-9bb8-
  589333d9cda8@lunn.ch/)
- **4.3 Record:** The author’s MikroTik test is the firsthand hardware
  result I found. The MaxLinear datasheets independently confirm that
  both chips encode 2.5 Gb/s as `0b100` in `PHY_MIISTAT.SPEED[2:0]`,
  matching the local driver. The number of affected installations is
  unknown. [MxL86211C datasheet](https://mm.digikey.com/Volume0/opasdata
  /d220001/medias/docus/8880/MXL86211C-AQB-T.pdf) · [GPY211 datasheet](h
  ttps://mm.digikey.com/Volume0/opasdata/d220001/medias/docus/8893/61781
  0.pdf)
- **4.4 Record:** This is a standalone change. The author explicitly
  excluded MxL86252 and MxL86282 because testing hardware was
  unavailable. [V2
  submission](https://lore.kernel.org/netdev/20260924-mainline-rouven-
  mxl2g5-v2-1-fc8367a4c3ad@linaro.org/)
- **4.5 Record:** The automated netdev reviewer suggested identifying
  the introducing commit so stable users could receive the fix. No human
  reviewer explicitly nominated it in the retrieved discussion. A
  broader archive search returned the submission and netdev replies.
  Direct stable-list queries failed, so separate stable-list discussion
  remains unverified. [Review discussion](https://lore.kernel.org/netdev
  /179021686449.2160803.8908232708246171616@kernel.org/)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The changed object is `gpy_drivers[]`. The two
  relevant existing functions are `gpy_config_init()` and
  `gpy21x_config_init()`.
- **5.2 Record:** `phy_init_hw()` clears `possible_interfaces`
  immediately before invoking `phydev->drv->config_init()`.
  Consequently, the old callback leaves the bitmap empty.
  `phy_attach_direct()` calls `phy_init_hw()` during attachment.
  [Callback dispatch](/home/sasha/linux-
  cve/drivers/net/phy/phy_device.c:1364) ·
  [Attachment](/home/sasha/linux-cve/drivers/net/phy/phy_device.c:1875)
- **5.3 Record:** With the two bits set, `phylink_validate_phy()`
  validates the modes common to the MAC and PHY. With an empty bitmap it
  uses a fallback whose behavior depends on the starting interface,
  Clause 45 status, and rate matching. The old code therefore does not
  establish a universal 1 Gb/s ceiling on every board. [Validation and
  fallback](/home/sasha/linux-cve/drivers/net/phy/phylink.c:2025)
- **5.4 Record:** One verified administrative bring-up path is
  `stmmac_open()` → `stmmac_init_phy()` → `phylink_fwnode_phy_connect()`
  → `phy_attach_direct()` → `phy_init_hw()`. After attachment, phylink
  calls `phylink_bringup_phy()` and validates the bitmap. This
  establishes ordinary interface-open reachability. The author did not
  identify the test system’s MAC driver. [MAC open](/home/sasha/linux-
  cve/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:4225) · [Attach
  and validate](/home/sasha/linux-cve/drivers/net/phy/phylink.c:2337)
- **5.5 Record:** The GPY211B/C, GPY212B/C, and GPY215B/C entries
  already use the same wrapper. The candidate changes only the tested
  MxL86211C entry. [Sibling entries](/home/sasha/linux-
  cve/drivers/net/phy/mxl-gpy.c:1185)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138e`. The Makefile agrees. The checked-out MxL86211C entry
  still selects the generic initializer. [Local
  assignment](/home/sasha/linux-cve/drivers/net/phy/mxl-gpy.c:1408)
- **6.2 Record:** The entire local driver file has the same Git blob ID,
  `0da2d4e9d8548…`, as the candidate’s parent. `git apply --check
  --verbose` succeeded on the upstream diff. No backport adjustment is
  needed.
- **6.3 Record:** The path-limited history search found the earlier
  GPY21x helper change. Inspection of the MxL86211C entry and the
  bitmap-clearing call confirms the omission is still present in this
  checkout.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this decision. The changed line
  selects a callback for one hardware model within the Ethernet PHY
  subsystem.
- **7.2 Record:** The local PHY subsystem is active. Its latest 20
  commits include November fixes for Marvell, Realtek, and Qualcomm
  PHYs. The latest local change to `mxl-gpy.c` was the March statistics
  commit `05c1fc56d37b`.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users have an MxL86211C bound to
  `CONFIG_MAXLINEAR_GPHY` and a host and link partner capable of using
  the 2.5 Gb/s path. [Driver build selection](/home/sasha/linux-
  cve/drivers/net/phy/Makefile:75)
- **8.2 Record:** The omission occurs during normal initialization of
  this model. Its visible effect depends on the MAC interface
  configuration and link partner. The traced userspace interface-up path
  requires `CAP_NET_ADMIN` in the relevant network namespace. The
  evidence establishes a hardware functionality issue. [Rtnetlink
  capability check](/home/sasha/linux-cve/net/core/rtnetlink.c:7068)
- **8.3 Record:** **MEDIUM severity.** The user-visible failure is loss
  of the PHY’s rated 2.5 Gb/s operation on the reported setup. The exact
  fallback speed was not measured in the published report.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The patch restores a documented operating speed by reusing a
  tested callback. The main verification limit is coverage of other MAC
  and board configurations.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the original faulty
  assignment in `HEAD`, matching register documentation, a successful
  hardware test, PHY maintainer review, existing use of the helper, and
  a clean apply. The principal counterweight is that explicit interface
  validation can reject a host with no common mode. No such regression
  was reported in the retrieved threads. Wider hardware coverage and
  separate stable-list discussion remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Callback semantics and both
  datasheets agree. The author tested negotiation on hardware. |
  | Fixes a real user-visible bug | PASS | The existing driver omitted a
  mode needed for 2.5 Gb/s operation on the reported setup. |
  | Important issue | PASS | Loss of the device’s rated link speed is a
  material hardware functionality failure. |
  | Small and contained | PASS | One callback assignment in one model
  entry, +1/−1. |
  | No new feature or API | PASS | Reuses an existing driver path for a
  documented capability of an already-supported PHY. |
  | Applies to the local tree | PASS | Identical preimage and successful
  `git apply --check`. |

- **9.3 Record:** No exception is needed. This qualifies under the
  ordinary rule for a real hardware bug affecting users.
- **9.4 Record:** Recommend backporting the upstream change unchanged to
  the checked-out v7.3.6 tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, `git describe`, and Makefile
version. Located the candidate with a range- and path-limited subject
search. Read its full message and trailers. |
| 2 | Inspected `git show --numstat --patch`, the driver table, and both
initializer bodies. Confirmed one changed assignment and preservation of
the original register write and return value. |
| 3 | Blamed the entry and wrapper, inspected both introducing commits,
checked release and `HEAD` ancestry, and searched file history, callback
history, author history, and `MAINTAINERS`. |
| 4 | Ran `b4 dig`, `-a`, and `-w`, retrieved both threads with `b4 mbox
-c`, read the replies, and compared patch IDs. Searched by part number,
switch, author, and stable list. Direct web archive reads failed,
including HTTP 403 on retry. An initial uninitialized b4 library query
was corrected. The broader search succeeded, while stable-only queries
remained unavailable. Compared both vendor register tables with the
driver constants. |
| 5 | Semcode was unavailable. Used scoped source searches and function
reads to trace callback dispatch, attachment, MAC open, phylink
validation, speed handling, and the six sibling entries. |
| 6 | Compared driver blob IDs, checked for local file changes,
inspected targeted history, checked candidate ancestry, and dry-ran the
upstream patch. The file matched the upstream preimage and the dry run
passed. |
| 7 | Read driver and PHY library maintainer entries and the latest 20
path-limited subsystem commits. |
| 8 | Checked Kconfig, Makefile selection, the rtnetlink privilege
check, and the reported hardware result. I did not independently build
the kernel or repeat the physical link test. |
| 9 | Read the local stable rules and ran `checkpatch.pl` on the commit.
It reported zero errors and zero warnings. The verdict relies on the
verified code, hardware documentation, and reported test. |

**YES**

 drivers/net/phy/mxl-gpy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/mxl-gpy.c b/drivers/net/phy/mxl-gpy.c
index 0da2d4e9d8548..089a1a9e5bc61 100644
--- a/drivers/net/phy/mxl-gpy.c
+++ b/drivers/net/phy/mxl-gpy.c
@@ -1405,7 +1405,7 @@ static struct phy_driver gpy_drivers[] = {
 		PHY_ID_MATCH_MODEL(PHY_ID_MXL86211C),
 		.name		= "Maxlinear Ethernet MxL86211C",
 		.get_features	= genphy_c45_pma_read_abilities,
-		.config_init	= gpy_config_init,
+		.config_init	= gpy21x_config_init,
 		.probe		= gpy_probe,
 		.inband_caps	= gpy_inband_caps,
 		.config_inband	= gpy_config_inband,
-- 
2.53.0

