Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874679;
	b=KEBeb7zD+3/WF44SlcRsQZ8k8J4loYc3NvgY5C1zQ3G2edX9aInISPJdEQy8uapI1lhu
	 EnmTtKOMj0HubTSDNbvm4i3WgsYXLg3Y30TrHMhUZ+9e9EugYys00xKJPTwzSCOnceKMK
	 C+NLWGxJYQrXEgvitVavcRtk2naHfZpinxAjwmtLelZX4Y1TIPJySscWm2ga1MkSXIhHb
	 wvcq/52wBKjanUtM8WuGIJzh7JRCwPDwPYJBYhV1ZiW3IhPl1/xnMnoEZhETpi2L5asDM
	 3SozATrNM/WT9fv8jnV0swE8LrP2GVIHfIu5C2W4xNIRUNL841D/mTFNGpzScqSAAnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874679;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QjlsykFXo6GTONCNhbLPwyoVOone9a93XbTceb2aeVw=;
	b=3ESx3UpcyY2rLEGO/vQgJ4jICK0/4GU+xtMLDxr20E22wcvJg81ztgOxhzKddOGW0CWp
	 hw4wzWalWjI7gMy0UErNVEkUMsNiZee6U+16jbqJto2roFXwF37oZtXpyfb0bt3chXPkN
	 5MKnZLI37vk67+MOrGYlOzEwiSuPTw9isUcPtN8UFf0YtWcjsfiGexUN/i9XQENN4yu3t
	 a09qeiCrrdoG7PEe1ZCNeSPm+zlyhrXwwqqoI8bkBsg0rySSoTMxWkGS5Sm+/hR/d1yxb
	 Amnme/ZslOyzRlcDPjO1RhlCGv33HCjAzI8hfhTUqgL3fKBYXmFmzrGo4Z0KP/e/YEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqisCK0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F90260B5052;
	Mon, 21 Dec 2026 17:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqisCK0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60D71F000D9;
	Mon, 21 Dec 2026 17:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874679;
	bh=QjlsykFXo6GTONCNhbLPwyoVOone9a93XbTceb2aeVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EqisCK0EKsd/1SkVnv5hoEaO3FoWREY6j4oAhOVT3XqHNorisTgu7YoF0qXHpVfaA
	 bW1nB4kpAFuoUZLOGAIesL/ju/dM9K09xPxHrIK6EQYxcTxljyyCebWLmgvz1FnJio
	 vEvOCuPFjTlKF/ZdY5mpKjG1JOvE9SG41NCG90WmHiaJl1YUhcL3qRTm3lPTgG5rYv
	 k/scjC4ffDVrfkr9iYp7qO24zfwiAvKMPZEsRH22v7/LY4NOzpsDD/rWGuupvhWaJf
	 VK4gbqYu03tb4AtELtuswqno7fYuKS4FyrpImdiAkg4hMR47z5fGxqnUyfeZv2qZJQ
	 qlgGaohx3gpkA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	f.fainelli@gmail.com,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] net: phy: broadcom: enable jumbo frames on BCM54xx
Date: Mon, 21 Dec 2026 12:01:57 -0500
Message-ID: <20261221171316.1184659-802-sashal@kernel.org>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

[ Upstream commit 3c8abdbe345be37aedadddf931df214d706bb973 ]

Jumbo packets need two bits that default to off, extended packet length in
the auxiliary control register and PCS transmit FIFO elasticity in the
extended control register. The latter raises the transmit limit from 4.5
KB to 9 KB at the cost of 16 ns of 1000BASE-T transmit latency, and the
two together take copper mode to 10 KB.

Without them such frames are lost on a 100M link while the same frames
pass at 1G. On a Raspberry Pi CM5, which uses a BCM54210PE, 9142 byte
frames at 100M are lost 20 out of 20 with the MAC counting every one
as transmitted. The same frames over the same path at 1G arrive intact.

Set both, which bcm_phy_enable_jumbo() already does for bcm7xxx. The
frames then arrive and the payloads check out byte for byte.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20260914094703.1093504-1-nb@tipi-net.de
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `3c8abdbe345b` to the checked-out **Linux
v7.3.6** tree. On a Raspberry Pi CM5, the MAC counted all 20 test frames
as transmitted at 100 Mb/s, yet none of the 9,142-byte frames arrived.
Enabling the two PHY settings restored delivery with byte-for-byte
payload verification. The local driver has the same omission, the patch
applies cleanly, and the patched driver compiles. The main risk is that
the change reaches 17 PHY driver entries, while the hardware test covers
one model. [Original hardware
report](https://patch.msgid.link/20260914094703.1093504-1-nb@tipi-
net.de)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `net: phy: broadcom`. Action `enable`. The
  stated intent is to configure BCM54xx PHYs to pass jumbo frames.
- **1.2 Record:** The four trailers are `Signed-off-by: Nicolai Buchwitz
  <nb@tipi-net.de>`, `Reviewed-by: Florian Fainelli
  <florian.fainelli@broadcom.com>`, `Link:
  https://patch.msgid.link/20260914094703.1093504-1-nb@tipi-net.de`, and
  `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or `Cc` trailers. The
  author describes his hardware test in the body.
  [Commit](https://git.kernel.org/netdev/net-next/c/3c8abdbe345b)
- **1.3 Record:** On the CM5’s BCM54210PE, the same frames traversed the
  same path at 1 Gb/s and were lost at 100 Mb/s. The author attributes
  the loss to two settings that default off, extended packet length and
  transmit FIFO elasticity. The report gives no test kernel version.
  [Original
  submission](https://patch.msgid.link/20260914094703.1093504-1-nb@tipi-
  net.de)
- **1.4 Record:** The subject reads like hardware enablement, but the
  controlled link-speed comparison and successful payload check
  establish a packet-delivery bug on an existing driver. [Original
  submission](https://patch.msgid.link/20260914094703.1093504-1-nb@tipi-
  net.de)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/net/phy/broadcom.c`, one hunk, **7
  additions and 0 deletions**. Only `bcm54xx_config_init()` changes.
- **2.2 Record:** Previously, initialization proceeded from PTP setup
  directly to reading wake-on-LAN interrupt status. The patch calls
  `bcm_phy_enable_jumbo()` between them. Success continues to the
  existing status read. A negative helper return exits initialization
  with that error. [Local initialization path](/home/sasha/linux-
  cve/drivers/net/phy/broadcom.c:538)
- **2.3 Record:** This corrects hardware configuration. The helper reads
  the auxiliary-control shadow and sets `EXT_PKT_LEN` while retaining
  the value read. It then sets `FIFOE` in the extended-control register.
  The author distinguishes the FIFO bit’s 9 KB transmit limit from the
  10 KB copper-mode limit with both settings enabled. [Local
  helper](/home/sasha/linux-cve/drivers/net/phy/bcm-phy-lib.c:627) ·
  [Author’s register explanation](https://lore.kernel.org/netdev/073f278
  30fa5e448448cb9cf9de132d3@tipi-net.de/)
- **2.4 Record:** The fix reuses an existing helper and follows the
  initializer’s error-handling convention. Its material costs are the
  reported extra **16 ns of 1000BASE-T transmit latency**, unconditional
  programming across the shared initializer, and a new way for a
  reported MDIO error to fail initialization. [Local
  helper](/home/sasha/linux-cve/drivers/net/phy/bcm-phy-lib.c:627) ·
  [Review discussion](https://lore.kernel.org/netdev/073f27830fa5e448448
  cb9cf9de132d3@tipi-net.de/)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the shared initializer to `c4b41c9f0773`,
  first released in v2.6.20. More specifically, `0fc9ae107669` attached
  BCM54210E to that initializer in v4.11 without configuring jumbo
  frames. That dates the driver omission for this model. The first
  kernel on which anyone observed the CM5 failure is unknown.
- **3.2 Record:** No `Fixes` target was supplied. I inspected the
  BCM54210E introduction directly and verified it is an ancestor of
  local `HEAD`.
- **3.3 Record:** Recent local file history includes PHY counter
  preservation on suspend (`32cd651d14fc`) and autonomous EEE handling
  (`bcb3e89fc0ec`). The relevant earlier jumbo change is `ab41ca3455a2`,
  which added the helper and its BCM7xxx caller in v5.7. It is an
  ancestor of this checkout.
- **3.4 Record:** Buchwitz previously implemented BCM54xx autonomous EEE
  handling. Local `MAINTAINERS` lists him for Broadcom GENET and lists
  reviewer Florian Fainelli as the Broadcom Ethernet PHY maintainer.
  [Maintainer entries](/home/sasha/linux-cve/MAINTAINERS:5445)
- **3.5 Record:** The helper is declared and GPL-exported locally.
  `CONFIG_BROADCOM_PHY` selects `BCM_NET_PHYLIB`, and the Makefile
  builds the helper under that symbol. The candidate is standalone on
  this tree. [Kconfig](/home/sasha/linux-
  cve/drivers/net/phy/Kconfig:168) · [Makefile](/home/sasha/linux-
  cve/drivers/net/phy/Makefile:51)

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the exact patch ID. It found one
  revision, a standalone `[PATCH net-next]` dated September 14, 2026. An
  automated reviewer asked about PTP timestamp bias and gating the
  change on MTU. Buchwitz explained that the FIFO precedes egress
  timestamp capture at the MDI and that phylib has no MTU-change hook
  here. Fainelli gave `Reviewed-by`. The five-message thread contains no
  NAK or stable nomination. The PTP explanation was not accompanied by a
  timing measurement. [Original
  patch](https://patch.msgid.link/20260914094703.1093504-1-nb@tipi-
  net.de) · [Author’s reply](https://lore.kernel.org/netdev/073f27830fa5
  e448448cb9cf9de132d3@tipi-net.de/) · [Maintainer
  review](https://lists.openwall.net/netdev/2026/09/16/607)
- **4.2 Record:** `b4 dig -w` confirmed that Fainelli, the Broadcom
  review list, PHY and networking maintainers, `netdev`, and `linux-
  kernel` received the patch. Fainelli supplied the recorded review.
  [Review and
  recipients](https://lists.openwall.net/netdev/2026/09/16/607)
- **4.3 Record:** The author’s submission is the hardware report. The
  archive search for `BCM54210PE` and `9142` returned that thread. I
  found one tested setup and no independent reproduction. Raspberry Pi
  confirms that the CM5 integrates this PHY. [Hardware
  report](https://patch.msgid.link/20260914094703.1093504-1-nb@tipi-
  net.de) · [CM5 datasheet,
  §2.2](https://pip.raspberrypi.com/categories/944-raspberry-pi-compute-
  module-5/documents/RP-008180-DS/cm5-datasheet.pdf?disposition=inline)
- **4.4 Record:** The revision and author searches found no companion
  patch. Buchwitz offered a separate clarification to the existing
  helper comment. The register writes are already implemented. [Author’s
  reply](https://lore.kernel.org/netdev/073f27830fa5e448448cb9cf9de132d3
  @tipi-net.de/)
- **4.5 Record:** The stable-list query returned no match through b4’s
  archive interface. Direct lore web searches returned HTTP 403. I found
  no stable-specific request or objection and assign that absence no
  weight.

### Phase 5 — Code semantics

- **5.1 Record:** `bcm54xx_config_init()` is the sole modified function.
  `bcm_phy_enable_jumbo()` is the existing callee.
- **5.2 Record:** Seventeen local `broadcom_drivers[]` entries register
  the initializer, including BCM54210E. `bcm54xx_resume()` also calls it
  directly, and the BCM54210E entry registers that resume callback.
  [Driver table](/home/sasha/linux-cve/drivers/net/phy/broadcom.c:1492)
  · [Resume call](/home/sasha/linux-cve/drivers/net/phy/broadcom.c:658)
- **5.3 Record:** The new helper call uses `bcm54xx_auxctl_read()`,
  `bcm54xx_auxctl_write()`, and `phy_set_bits()`. These are PHY register
  operations during setup. The patch adds no work to the per-packet
  transmit path. [Helper implementation](/home/sasha/linux-
  cve/drivers/net/phy/bcm-phy-lib.c:627)
- **5.4 Record:** The attach path is `phy_attach_direct()` →
  `phy_init_hw()` → `drv->config_init()` → `bcm54xx_config_init()`. A
  negative callback result propagates through hardware initialization to
  the attach error path. Ordinary network traffic encounters the
  resulting PHY configuration after attachment. [Attach
  path](/home/sasha/linux-cve/drivers/net/phy/phy_device.c:1875) ·
  [Callback dispatch](/home/sasha/linux-
  cve/drivers/net/phy/phy_device.c:1366)
- **5.5 Record:** `bcm7xxx_28nm_config_init()` already calls the same
  helper unconditionally after revision-specific setup. The separate
  `tg3` driver also programs FIFO elasticity, guarded by its device
  jumbo-capability flag. [BCM7xxx precedent](/home/sasha/linux-
  cve/drivers/net/phy/bcm7xxx.c:190) · [tg3
  comparison](/home/sasha/linux-
  cve/drivers/net/ethernet/broadcom/tg3.c:2751)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The Makefile independently reports 7.3.6. The
  BCM54210E entry and helper exist, and the shared initializer omits the
  helper call. [Local initializer](/home/sasha/linux-
  cve/drivers/net/phy/broadcom.c:458)
- **6.2 Record:** Local `HEAD` and the candidate’s parent have the
  **identical `broadcom.c` blob**, `d1a4edb34ad2`. `git apply --check`
  passed. I also applied the patch with zero fuzz to a temporary copy
  and compiled the patched `broadcom.o` and local `bcm-phy-lib.o`
  against the prepared v7.3.6 x86-64 headers. No backport adjustment is
  needed.
- **6.3 Record:** The local initializer, register-symbol search, and
  path-limited jumbo history showed no equivalent fix for this driver.
  The existing BCM7xxx call serves a different initializer.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL**, Broadcom Ethernet PHY drivers. The
  affected code is shared across several driver entries but runs only
  for matching hardware. [Driver registrations](/home/sasha/linux-
  cve/drivers/net/phy/broadcom.c:1475)
- **7.2 Record:** The PHY subsystem is active. The latest 20 local
  commits under `drivers/net/phy/` include November 23 fixes for
  Marvell, Realtek, QCA83xx, and Qualcomm PHYs. The Broadcom initializer
  and helper predate that activity by years.

### Phase 8 — Impact and risk

- **8.1 Record:** The population is driver- and configuration-specific.
  Packet loss was demonstrated on the CM5’s BCM54210PE. The
  unconditional register change has wider reach across the 17 entries
  using the initializer. [Hardware
  report](https://patch.msgid.link/20260914094703.1093504-1-nb@tipi-
  net.de) · [Driver table](/home/sasha/linux-
  cve/drivers/net/phy/broadcom.c:1475)
- **8.2 Record:** The verified trigger is 9,142-byte frames on a 100
  Mb/s link. It happened on every reported trial. Once a suitable MTU is
  configured, ordinary unprivileged UDP traffic can use the interface.
  Changing its MTU through rtnetlink requires `CAP_NET_ADMIN`. The
  report does not identify the test program’s privileges. [UDP socket
  registration](/home/sasha/linux-cve/net/ipv4/af_inet.c:1174) ·
  [Rtnetlink permission check](/home/sasha/linux-
  cve/net/core/rtnetlink.c:7068)
- **8.3 Record:** **HIGH for the demonstrated workload.** All tested
  jumbo frames disappeared despite successful MAC transmit accounting.
  That is a complete delivery failure for that traffic. The report
  documents neither a system crash nor payload corruption. [Hardware
  report](https://patch.msgid.link/20260914094703.1093504-1-nb@tipi-
  net.de)
- **8.4 Record:** **High benefit on affected links, low-to-moderate
  regression risk.** The existing helper and exact file match keep
  integration risk low. The shared callback, the fixed gigabit latency
  cost, and hardware coverage limited to one model account for the
  residual risk. [Helper](/home/sasha/linux-cve/drivers/net/phy/bcm-phy-
  lib.c:627) · [Technical review](https://lore.kernel.org/netdev/073f278
  30fa5e448448cb9cf9de132d3@tipi-net.de/)

### Phase 9 — Synthesis

- **9.1 Record:** The evidence for backporting is reproducible packet
  loss, a same-path speed control, verified payload delivery after the
  fix, maintainer review, an established helper, and a successful local
  apply and compile. The evidence weighing against it is the
  unconditional latency cost and the wider hardware scope. Other models’
  behavior and PTP accuracy were not independently measured.
- **9.2 Record:** The six requested criteria are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Register operations match the
diagnosis. The author verified delivery and payload contents on
hardware. |
| Fixes a real user-visible bug | PASS | The receiving end lost 20 of 20
frames while the sending MAC counted them. |
| Important issue | PASS | Complete, silent loss of the tested traffic
at 100 Mb/s. |
| Small and contained | PASS | Seven added lines in one driver
initializer. |
| No new feature or API | PASS | Uses an existing helper to restore
packet delivery. No userspace interface changes. |
| Applies to the local tree | PASS | Identical preimage, clean
application, and successful object builds. |

- **9.3 Record:** The applicable stable exception is a **hardware-
  specific configuration workaround** for an existing supported PHY. The
  hardware test also satisfies the ordinary real-bug criterion.
- **9.4 Record:** Backport the commit as written to `v7.3.6`. The
  demonstrated delivery failure outweighs the documented latency cost
  and limited cross-model test coverage.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact commit by a path-limited subject search. `git
show` verified its author, body, four trailers, and the reported
measurements. |
| 2 | `git show --numstat --patch` verified the single `+7/−0` hunk.
Read the initializer, helper, register definitions, and error returns. |
| 3 | Ran bounded line-range blames, inspected the introduction commits,
and used ancestry checks against `HEAD` and adjacent release tags. Path-
and author-limited logs, `MAINTAINERS`, Kconfig, and the Makefile
established history, roles, and dependencies. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read all five matched
messages. Direct web access to lore failed, but b4 retrieved the thread.
Its first standalone search attempt required configuration
initialization. The retry found the original report and no stable-list
match. Checked the CM5 datasheet for the PHY identity. |
| 5 | Semcode was unavailable. `git grep`, targeted source reads, and a
count of callback registrations verified the attach/resume paths, 17
entries, helper operations, and sibling precedents. |
| 6 | Checked `git describe`, Makefile version, working-file equality
with `HEAD`, Git blob identity, `git apply --check`, and local file
history. The sandbox and first temporary patch attempt encountered
`/tmp` inode exhaustion. A workspace-temporary retry succeeded. `nm`
confirmed that the patched driver references the symbol defined by the
compiled helper. |
| 7 | Read the Broadcom maintainer entry and latest 20 local PHY-
subsystem commits to establish scope and activity. |
| 8 | Checked socket registration and rtnetlink permissions. Used the
author’s before/after hardware results for severity and the helper and
review exchange for the latency assessment. |
| 9 | Read the checkout’s stable rules and compared them with the
observed failure, exact diff, review, and local build. **Unverified:**
independent CM5 reproduction, runtime results on the other PHYs,
measured PTP accuracy, and the vendor register datasheet itself. The
hardware results and timing explanation are attributed to the author. |

**YES**

 drivers/net/phy/broadcom.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index d1a4edb34ad2e..b515e38755041 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -537,6 +537,13 @@ static int bcm54xx_config_init(struct phy_device *phydev)
 
 	bcm54xx_ptp_config_init(phydev);
 
+	/* Transmit is limited to 4.5 KB without it, see the BCM54210PE
+	 * datasheet section 5.4.12.14.
+	 */
+	err = bcm_phy_enable_jumbo(phydev);
+	if (err < 0)
+		return err;
+
 	/* Acknowledge any left over interrupt and charge the device for
 	 * wake-up.
 	 */
-- 
2.53.0

