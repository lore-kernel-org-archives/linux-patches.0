Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873662;
	b=AYtOWHmwY6q1E0MKI3dRhnbvzLGoamRw7XIPBbd9jrEPXrkcT54Y06sDODh6sraL3Gdz
	 VshSb8Twi6PtWhagon/EXxTi4pQrL/ErTetSn9SSrlYnl3aKzPwxOx+oJ5KmCpYTGVzdy
	 6tth9F30PJg4FnHk/DoCFCG9gsX3m8m957tvKCF5gW0USYipGjnwPiL9yxvTlbVw4EXSN
	 gsMczKJPgaOH47LNhsHsRexiDbexFLK4oZyI9EUjuCvD0IPBPzJkdR/VXzh90aXxkrb/T
	 SIQmJOQRQVGM5da+ixnHwpcbwa2c/cse8kwbhD4M4gmefPlJqJaP+FWn4sIZb3WYqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lC0RClzqwlscD7FpqdquHMoPlQLhIS7Uyqz1bhWz5x8=;
	b=JL31j+w78Hz+U4t1h7ZwlTnG/bxUAlf1ywtcutDV/XgkDN0HKITLcp6CKmhse1ZKsp8D
	 ZZvUyoU3rrsQwurezyFcmQpRoa0pqAQ9SWxBs3x8uSV2Ds7PfjskzwWsiDMbVaM+L1p4t
	 YMymBLE60ysB6ovaJWkrrpsZI1HeVRQ1aHQtdN/DaIS0W+uZoywL1ihDbx8YoHGs/wySh
	 Gw+nIqxftrk9Z3kkgxBw3rZ8tk6hRNGVsMWjQXY7F56O+AlFd9z28RTBb6W0HFnJ7ttPy
	 74qqdexbgIglKR6TNWwMcrOZGFew5NsZ/A0kDhCom0mjexle3HPb11dc2qOBJM3OEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDoEC5Y9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCA8607C892;
	Mon, 21 Dec 2026 17:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDoEC5Y9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 918D91F000E8;
	Mon, 21 Dec 2026 17:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873661;
	bh=lC0RClzqwlscD7FpqdquHMoPlQLhIS7Uyqz1bhWz5x8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FDoEC5Y9OPjVk9wtIF2YpsEYsm2raJ/tqPJ9J+w9t1vuGmOtvaR/PeiuLIJKKiH30
	 gibxpPZfVJy0iH1RLdCXXGbBTot2DTOgkyJH7fyBoN421NvWAyXJislGcSyGc0a+oO
	 I7rwE3vo1p2xEnP6A/L51bOle4BAwa4chaxb05VqviJBelELPQXloD6YwYX2sc1Ad6
	 fxY+ajc5iDKPf9qQPYp09OBxIzPNOPWhdJoTEC6Ek0eezCraO8+4SI6BPhEMWb19hi
	 4Xiz7QGEW3132ptx4vjkQKfH/RxWYxKRj9hE/P+NMHEViygh3AHZz7AJqEX41vAXMI
	 lo0ZPgvL/GUCA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jan Hoffmann <jan@3e8.eu>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux@armlinux.org.uk,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: sfp: add quirk for XikeStor SKT-2.5G-100M
Date: Mon, 21 Dec 2026 11:52:48 -0500
Message-ID: <20261221171316.1184659-253-sashal@kernel.org>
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

From: Jan Hoffmann <jan@3e8.eu>

[ Upstream commit a9e94a7faa5691ca4fc48e27eebb5d42fde00e2a ]

This 2.5G copper SFP module contains a RTL8221B-VB-CG PHY which can be
accessed using Rollball protocol.

Add a SFP quirk to enable Rollball protocol. It includes a small delay
to avoid unnecessary attempts at reading PHY registers before the
module is ready.

Note: The RTL8221B PHY in this module becomes stuck in a broken state
after attempting to read some registers on MMD 30 while it has already
established a link (this is a general issue with this PHY which happens
when it is configured for rate adaptation mode). This includes the
registers 2/3/8 which are read by "get_phy_c45_ids" during PHY probing.
However, the PHY takes about 4 seconds to establish a link after reset,
so in practice any host that supports TX_DISABLE should be unaffected,
as that puts the PHY into reset.

Signed-off-by: Jan Hoffmann <jan@3e8.eu>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20260920192632.72729-2-jan@3e8.eu
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `a9e94a7faa56` to the checked-out **Linux v7.3.6** tree
(`1a0388846138`). The tree already supports both the RollBall transport
and the RTL8221B-VB-CG PHY. What it lacks is the EEPROM match that
connects them for this particular module. The patch applies cleanly, the
patched SFP object compiles, and a focused test verified the match and
both timing settings.

The main limitation is hardware-specific. On a host that can reset the
module through `TX_DISABLE`, the one-second initial wait leaves time to
probe before the author’s observed link-up time of about four seconds.
If the PHY already has link when probed, it can still enter a state that
requires a hardware reset. [Author’s hardware observations](https://lore
.kernel.org/netdev/64e712bb-4c2a-4738-9f99-7c8496e2d4d9@3e8.eu/)

### Phase 1 — Commit message forensics

- **1.1 Record:** The subsystem is `net: sfp`, the action is `add`, and
  the intent is to select the correct PHY access protocol and startup
  delay for the XikeStor SKT-2.5G-100M.
- **1.2 Record:** The complete trailers, in order, are `Signed-off-by:
  Jan Hoffmann <jan@3e8.eu>`, `Reviewed-by: Andrew Lunn
  <andrew@lunn.ch>`, `Link:
  https://patch.msgid.link/20260920192632.72729-2-jan@3e8.eu`, and
  `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or `Cc` trailers.
  [Original submission](https://patch.msgid.link/20260920192632.72729-2-
  jan@3e8.eu)
- **1.3 Record:** The author identifies two hardware behaviors. The
  module takes time to respond to RollBall commands, and its rate-
  adapting PHY can get stuck if Clause 45 discovery reads certain MMD 30
  registers after link-up. The message names no affected kernel release
  and reports no kernel crash. [Original
  submission](https://lists.openwall.net/netdev/2026/09/20/260)
- **1.4 Record:** This is an explicit hardware workaround. Its practical
  benefit is PHY discovery and management on the named module. The
  evidence establishes that benefit without assuming that all packet
  forwarding failed before the patch.

### Phase 2 — Diff analysis

- **2.1 Record:** Only `drivers/net/phy/sfp.c` changes, with 15
  insertions and zero deletions. One hunk adds
  `sfp_fixup_xikestor_2_5g()`. The other adds one entry to
  `sfp_quirks[]`. No existing function body changes.
- **2.2 Record:** Before the patch, the XikeStor identifier matches no
  quirk. Generic EEPROM decoding can select ordinary Clause 45, Marvell
  Clause 22, or no MDIO transport. After the patch, the matching module
  selects `MDIO_I2C_ROLLBALL`, waits 1,000 ms after TX enable before the
  first probe opportunity, and uses a 1,000 ms retry interval on
  `-ENODEV`. Both generic timing defaults are 50 ms. [Protocol
  selection](/home/sasha/linux-cve/drivers/net/phy/sfp.c:2661) · [Probe
  timing](/home/sasha/linux-cve/drivers/net/phy/sfp.c:2894)
- **2.3 Record:** The bug category is hardware interoperability. The
  generic path cannot select the module’s RollBall transport. The new
  callback sets the transport and timing on the existing per-socket
  `struct sfp`. [RollBall helper](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:412)
- **2.4 Record:** The vendor and part must both match after EEPROM
  padding is trimmed. The callback adds no allocation, locking, or
  direct register access. The material risk is confined to the matching
  hardware, where enabling PHY discovery can expose the documented post-
  link PHY fault. [Quirk matcher](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:642) · [Hardware discussion](https://lore.ke
  rnel.org/netdev/64e712bb-4c2a-4738-9f99-7c8496e2d4d9@3e8.eu/)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the generic protocol choice to
  `e85b1347ace6`, present by v6.1-rc1. The configurable RollBall retry
  interval (`2f3ce7a56c6e`) and per-module initial wait (`e9301af385e7`)
  were present by v6.8-rc1. These dates establish the machinery’s
  provenance. A first affected release for this particular product could
  not be established.
- **3.2 Record:** No `Fixes` target exists to follow. The evidence
  identifies a missing product entry, with no identified commit that
  removed working XikeStor support.
- **3.3 Record:** Local history includes the HORACO RollBall quirk
  (`1bb028baab54`) and the revert of an early bridge probe
  (`b521003c27eb`). The revert documents genuine RollBall modules
  failing discovery when probed too early. The XikeStor change fits the
  existing per-module timing mechanism and stands alone.
- **3.4 Record:** Hoffmann previously contributed the ZOERAX SFP quirk
  (`911e2c050963`) and a Realtek 2.5G PHY in-band capability fix
  (`8744b63e8a9a`). `MAINTAINERS` identifies Russell King as SFP
  maintainer and reviewer Andrew Lunn as an Ethernet PHY Library
  maintainer. [SFP maintainership](/home/sasha/linux-
  cve/MAINTAINERS:24913) · [PHY maintainership](/home/sasha/linux-
  cve/MAINTAINERS:9760)
- **3.5 Record:** Every required code element exists locally, including
  the RollBall helper, timing fields, exact-match macro, MDIO-over-I²C
  implementation, and Realtek Clause 45 PHY match. No prerequisite
  cherry-pick was identified. [MDIO transport](/home/sasha/linux-
  cve/drivers/net/mdio/mdio-i2c.c:487) · [Realtek PHY
  match](/home/sasha/linux-
  cve/drivers/net/phy/realtek/realtek_main.c:2825)

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the submission by patch ID. It found
  one revision, v1, and a six-message thread. Lunn gave `Reviewed-by`
  and asked whether the broader fault could be fixed in the PHY driver.
  Hoffmann explained that the problematic access occurs during
  identification, before driver attachment. The thread contains no NAK,
  replacement revision, or stable nomination. [Review](https://lore.kern
  el.org/netdev/b4a42595-295e-456b-82a0-91076f72407d@lunn.ch/) ·
  [Author’s reply](https://lore.kernel.org/netdev/64e712bb-4c2a-4738-
  9f99-7c8496e2d4d9@3e8.eu/)
- **4.2 Record:** `b4 dig -w` confirmed that King, Lunn, Heiner
  Kallweit, David S. Miller, Eric Dumazet, Jakub Kicinski, Paolo Abeni,
  `netdev`, and `linux-kernel` were included. Lunn supplied the review.
  [Submission headers](https://lists.openwall.net/netdev/2026/09/20/260)
- **4.3 Record:** The commit link leads to the submission. The author’s
  follow-up supplies firsthand hardware evidence: affected reads
  returned `0xdead`, and hardware reset was needed for recovery. The
  thread establishes one experimenter. An independent tester and the
  number of affected installations remain unverified. [Hardware
  report](https://lists.openwall.net/linux-kernel/2026/09/22/2886)
- **4.4 Record:** This was a single-patch submission. The discussion
  references a separate OpenWrt workaround that changes generic PHY
  identification. The XikeStor callback has no dependency on that
  change. [OpenWrt change](https://github.com/openwrt/openwrt/commit/88d
  cd8c303b688b344c8f22c24df6a49f6b6b707)
- **4.5 Record:** I found no stable-specific discussion through searches
  for the part number or the RTL8221B/MMD 30 issue. The stable archive
  returned HTTP 404 for those queries and returned two messages for a
  known v7.3.6 control query. This establishes a search result, not an
  exhaustive absence of discussion.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `sfp_fixup_xikestor_2_5g()` is the sole new function.
  Its only reference in the patched driver is the XikeStor table entry.
- **5.2 Record:** `sfp_sm_module()` calls `sfp_sm_mod_probe()` on the
  module-probe timeout. That function looks up the EEPROM identifiers
  and invokes `quirk->fixup(sfp)` under `st_mutex`. This is module
  initialization in timed work. [Module probe](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:2773) · [Callback
  dispatch](/home/sasha/linux-cve/drivers/net/phy/sfp.c:2686)
- **5.3 Record:** The callback calls `sfp_fixup_rollball()` and
  `msecs_to_jiffies()`. Later, `sfp_sm_probe_for_phy()` uses logical PHY
  address 17 and Clause 45 for RollBall. `get_phy_device()` invokes
  `get_phy_c45_ids()` before `sfp_sm_probe_phy()` registers and attaches
  the PHY. Local code confirms that vendor-MMD discovery can read
  register 8 and then ID registers 2 and 3. [SFP
  probe](/home/sasha/linux-cve/drivers/net/phy/sfp.c:2105) · [Clause 45
  discovery](/home/sasha/linux-cve/drivers/net/phy/phy_device.c:955)
- **5.4 Record:** A module present at socket probe or detected by the
  threaded IRQ or poller enters the insertion state machine. With the
  network device up, TX enable and the timer lead to PHY discovery. One
  verified administrative path is `mvneta_open()` → `mvneta_start_dev()`
  → `phylink_start()` → `sfp_upstream_start()` → `sfp_start()`.
  [Insertion detection](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:3186) · [Interface open](/home/sasha/linux-
  cve/drivers/net/ethernet/marvell/mvneta.c:4584) · [Socket
  start](/home/sasha/linux-cve/drivers/net/phy/sfp-bus.c:541)
- **5.5 Record:** Turris modules use the existing RollBall helper. FS
  modules use a four-second initial wait. The XikeStor-specific one-
  second setting accounts for the author’s observation that this PHY can
  already have link at around four seconds. [Sibling
  quirks](/home/sasha/linux-cve/drivers/net/phy/sfp.c:540) · [Author’s
  timing observations](https://lore.kernel.org/netdev/64e712bb-4c2a-
  4738-9f99-7c8496e2d4d9@3e8.eu/)

### Phase 6 — Local-tree applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, consistent with
  the Makefile. Both the `HEAD` and working-copy versions of `sfp.c`
  have blob ID `2ec91466acdf3a4dc7caaaf580377668fda68893`, exactly the
  candidate’s parent blob. The target tree therefore has the precise
  pre-fix behavior.
- **6.2 Record:** `git apply --check --verbose` passed without
  adjustments. The patched `sfp.o` compiled against the checkout’s
  prepared v7.3.6 x86-64 headers with SFP-related build defines enabled.
  `nm` confirmed the new callback in the object.
- **6.3 Record:** The local table, scoped history searches, and a
  baseline lookup test found no equivalent XikeStor fix. The existing
  RTL8221B-VB-CG PHY driver supports the chip once discovered. Transport
  selection happens earlier. [Local quirk table](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:635) · [Realtek driver](/home/sasha/linux-
  cve/drivers/net/phy/realtek/realtek_main.c:3265)

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, with hardware-specific reach. The code
  belongs to networking’s SFP socket and Ethernet PHY support.
- **7.2 Record:** The last 20 local `drivers/net/phy` commits show
  active maintenance across PHY drivers, phylink, and SFP. The `sfp.c`
  history includes device quirks, timing changes, and resource fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users have the matching copper SFP, kernel
  SFP cage support, and a host I²C adapter capable of RollBall
  transfers. The local MDIO implementation requires full I²C
  functionality for this protocol. [SFP
  configuration](/home/sasha/linux-cve/drivers/net/phy/Kconfig:73) ·
  [Adapter capability check](/home/sasha/linux-
  cve/drivers/net/mdio/mdio-i2c.c:445)
- **8.2 Record:** The missing transport selection matters during
  ordinary initialization of that module. The separate PHY fault is
  timing-dependent and requires the relevant link and PHY mode.
  Administrative interface-up is reachable through rtnetlink with
  `CAP_NET_ADMIN`. No unprivileged software-only trigger was verified.
  [Rtnetlink permission check](/home/sasha/linux-
  cve/net/core/rtnetlink.c:7068) · [PHY conditions](https://lore.kernel.
  org/netdev/64e712bb-4c2a-4738-9f99-7c8496e2d4d9@3e8.eu/)
- **8.3 Record:** **MEDIUM** for loss of PHY discovery and management on
  the affected module. A post-link probe can have a more serious device-
  local consequence requiring hardware reset. A kernel crash, data
  corruption, security impact, or universal loss of connectivity was not
  established.
- **8.4 Record:** **High benefit for this module, low overall regression
  risk.** The exact match confines the protocol and timing changes. The
  principal residual risk is on a matching host that cannot reset the
  PHY through `TX_DISABLE`, or where discovery otherwise occurs after
  link-up. The one-second wait gives the normal reset path time to
  probe. It provides no hard deadline.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the verified missing
  transport selection, the author’s hardware observations, PHY
  maintainer review, exact device match, identical source preimage,
  successful object build, and passing lookup and timing tests. The
  concern is the documented post-link PHY fault. Runtime behavior on
  this checkout with physical XikeStor hardware, especially without
  `TX_DISABLE`, and the size of the affected population remain
  unverified.
- **9.2 Record:** The six requested stable criteria are assessed below.
  The checked-out rules explicitly include hardware quirks. [Local
  stable-kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Reviewed implementation,
author’s hardware observations, local object build, and focused
behavioral test. Local testing covered software behavior only. |
| Fixes a real user-affecting bug | PASS | The baseline lookup misses
the module, and none of the generic branches selects its RollBall
transport. |
| Important issue | PASS | Device-specific loss of PHY management
qualifies under the hardware-quirk rule. |
| Small and contained | PASS | One file, 15 added lines, 33 diff lines
including standard context and headers. |
| No new feature or API | PASS | Reuses an existing transport, PHY
driver, timer fields, and quirk interface. |
| Applies to the local tree | PASS | Identical preimage, clean
application check, successful object compilation. |

- **9.3 Record:** The applicable exception is a vendor- and model-
  specific hardware workaround in an existing driver.
- **9.4 Record:** The verified management benefit and exact scope
  justify the backport to v7.3.6. The broader PHY identification issue
  remains relevant to hosts that cannot establish the expected reset
  timing.

### Verification

- **Phase 1:** Located the original commit by a path-limited subject
  search on local `origin/master` and read its complete message. The
  older local `master` search had no match. Confirmed mainline ancestry
  with `git merge-base --is-ancestor`.
- **Phase 2:** Checked `git show --numstat`, both diff hunks, context-
  inclusive size, and `git show --check`. Read the defaults, helpers,
  matcher, and timer consumers in the checkout.
- **Phase 3:** Ran line-limited `git blame`, release-tag ancestry
  checks, path-limited file and author histories, and helper-name
  searches. Read the related bridge-probe revert, earlier device quirks,
  and `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and
  read all six messages. Checked the linked OpenWrt change, list-scoped
  searches, and the positive control. Direct lore web and Atom requests
  failed to retrieve the pages. The b4 mailbox and public list mirrors
  supplied the original discussion.
- **Phase 5:** Semcode was unavailable. Traced callers and callees in
  the SFP driver, sfp-bus, phylink, mvneta, MDIO-over-I²C, and PHY core.
  Checked the register numbers against the local UAPI headers.
- **Phase 6:** Verified the tag, Makefile version, source blobs, clean
  application, and prepared-header release. Compiled a temporary patched
  object and inspected its symbols. A host-side test exercised the
  actual baseline and patched tables, matcher, and relevant callbacks,
  with hardware I/O absent and timer conversion stubbed. It passed for
  space- and NUL-padded IDs, wrong vendor, shorter and longer part
  numbers, the existing Turris entry, and both XikeStor timing values.
  The checkout’s `sfp.c` remained unchanged.
- **Phases 7–9:** Checked the latest 20 subsystem commits, Kconfig
  dependencies, adapter capability checks, interface-up permissions,
  hardware evidence, and local stable rules. Initial sandbox launches
  failed because `/tmp` had exhausted its inodes. The repository checks
  were rerun successfully. No physical-module test or independent end-
  to-end result was verified.

**YES**

 drivers/net/phy/sfp.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index 2ec91466acdf3..6bbb02117217a 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -432,6 +432,19 @@ static void sfp_fixup_rollball_wait4s(struct sfp *sfp)
 	sfp->module_t_wait = msecs_to_jiffies(4000);
 }
 
+static void sfp_fixup_xikestor_2_5g(struct sfp *sfp)
+{
+	sfp_fixup_rollball(sfp);
+
+	/* This module does not immediately respond to Rollball commands. Add
+	 * a small delay to avoid unnecessary PHY access attempts. Note that
+	 * the delay should not be too long, as the RTL8221B-VB-CG PHY inside
+	 * breaks when reading some registers from MMD 30 if it has already
+	 * established a link (which takes about 4 seconds after reset).
+	 */
+	sfp->module_t_wait = msecs_to_jiffies(1000);
+}
+
 static void sfp_fixup_fs_10gt(struct sfp *sfp)
 {
 	sfp_fixup_10gbaset_30m(sfp);
@@ -636,6 +649,8 @@ static const struct sfp_quirk sfp_quirks[] = {
 	SFP_QUIRK_F("Turris", "RTSFP-10", sfp_fixup_rollball),
 	SFP_QUIRK_F("Turris", "RTSFP-10G", sfp_fixup_rollball),
 
+	SFP_QUIRK_F("XikeStor", "SKT-2.5G-100M", sfp_fixup_xikestor_2_5g),
+
 	SFP_QUIRK_S("ZOERAX", "SFP-2.5G-T", sfp_quirk_oem_2_5g),
 };
 
-- 
2.53.0

