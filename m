Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875266;
	b=y37niPsEoI96y5FEo6t1M6oEuZ207RtiXAX+/2NgdigHfNl0f8nLmS2/ZVwfuEWLYami
	 EyMSr2fnpenwS2c0Tyb2De9OvGdcOwfeJsDoptfkkAjsQgUp8JhQzKRdXZASLfGK+bzz/
	 FOOJG3NQ3p7aZnC0A+Aa2cJGtC2NMgKLytgk1BB+0t2v4teFPV/a+GjbiYUZ82NRSg65x
	 kJzDRiVzQtcrRFKdf27qzhLcBvUKY3iWiXavR5mwbkhNNVGIFfsNTSfXUvmi9x5LAxpCv
	 3S1C06mC32zwIYQG79vQdaGlBvObJA9zIkrTtECFC/9GuyxfGzG4BLOGHRa+byx3lAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875266;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=0spWi6LJJmaF3iqtaxmG48clr+lgMEaQ34rgFXMO2Ec=;
	b=KHH0JoGHLHyS8SYxthvrqp+P0btG2larelpWBI29OmssIh0ZLxoRFIkYZ39PoQLZBgT+
	 nrPpoIH728iTuP99/mtVzPZIOtJ0Vl2qhaPoi/ug2B+GjORm2FZ078TqIDoK48wFJjVD/
	 y6FU6SS0JcAzlix9RCWvls3AmnrYYo91jlHW8SkTjgZPNzoUSfbtOp+WkuAq0hFRvPq3b
	 u097EVLPBL/+mHaMBpOrmNT26uI7goVQTkOPSHdE22WiM16mzqenLF6ad76FuUwlcGrAE
	 MtqTLUhmpfRiFFdzvOX9adCAtRW1xXTvXlQsbvRVpx92nPmBO/tCDVziEPB+Kl0e9qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GsUKTNS/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA30606BA4C;
	Mon, 21 Dec 2026 17:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsUKTNS/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D22C1F000E4;
	Mon, 21 Dec 2026 17:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875265;
	bh=0spWi6LJJmaF3iqtaxmG48clr+lgMEaQ34rgFXMO2Ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GsUKTNS/C+0qA/+iIhusilkUTmTpptPoFkOWnWWCexP8zuir96rtu3QAaMlHagEN1
	 Z9n6ivR0O1MIwCVjBEqRSBuM2RWagwCqLaf0Xccu7pquomKO6x1CpFmfminudRODHJ
	 xQFutOZ3IZ/fG+INbKRSX7SrgiBEnBecefj0oFUEONaNtDJNjX3ZSDHk72OOZ4zvSP
	 ElMRwSttAZiMbKI0OWwhF4wIxBGjUCX0wN+hmegJ/dK/mxFdhf1FMW8+3CdEVw9h3b
	 q/Rg+qKP+ZTE3LIOukySekWW/+flTurqG3U9hRnF5H7LdAQzfFF6yVPLOYWflZA1/m
	 Ff4bv+utaD0+g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nathan Whitehorn <nwhitehorn@pa.msu.edu>,
	=?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	nicolas.ferre@microchip.com,
	claudiu.beznea@microchip.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: macb: Poll for link state changes when using the internal PCS.
Date: Mon, 21 Dec 2026 12:07:22 -0500
Message-ID: <20261221171316.1184659-1127-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Nathan Whitehorn <nwhitehorn@pa.msu.edu>

[ Upstream commit 456a389f594a1a46a2913cf082579a9ceec481eb ]

When used with an offboard transceiver (e.g. an SFP), link state needs
to be measured at the PCS rather than an onboard PHY. Poll the link
state when the PCS is active to allow the kernel to detect link state
changes in this case.

Signed-off-by: Nathan Whitehorn <nwhitehorn@pa.msu.edu>
Reviewed-by: Théo Lebrun <theo.lebrun@bootlin.com>
Link: https://patch.msgid.link/20260922151429.23272-2-nwhitehorn@pa.msu.edu
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Linux **v7.3.6** at `1a0388846138` already supports reading in-band
SGMII link state from the Cadence GEM’s internal PCS. The driver neither
requests periodic reads nor forwards PCS link-change interrupts to
phylink. If the physical link comes up after the initial check and no
PHY event follows, the kernel can leave a working port marked down.
Commit `456a389f594a` fixes that existing path with one line. It applies
cleanly, and the patched driver object compiled against this checkout.
[Driver initialization](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:1023) · [Phylink polling
condition](/home/sasha/linux-cve/drivers/net/phy/phylink.c:979)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `net: macb:`. **Action** “Poll.” The stated intent
is to detect link transitions at the internal PCS when an offboard
transceiver supplies link state. |
| 1.2 | `Signed-off-by: Nathan Whitehorn <nwhitehorn@pa.msu.edu>` ·
`Reviewed-by: Théo Lebrun <theo.lebrun@bootlin.com>` · `Link:
https://patch.msgid.link/20260922151429.23272-2-nwhitehorn@pa.msu.edu` ·
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. These are all four
trailers. There is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`,
or stable Cc. |
| 1.3 | The body describes missed link-state changes with an offboard
transceiver such as an SFP. It identifies the PCS as the status source
and polling as the remedy. It gives no affected version, crash trace, or
reproducer. |
| 1.4 | This is a functional fix despite the neutral verb. The driver
already knows how to read link status. The missing operation is
arranging another read after initialization. [Original submission](https
://patch.msgid.link/20260922151429.23272-2-nwhitehorn@pa.msu.edu) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `drivers/net/ethernet/cadence/macb_main.c`, **+1/−0**, one hunk
in `macb_mii_probe()`. |
| 2.2 | Before the change, probe installs the SGMII PCS operations and
leaves `poll` false. Afterward it sets `bp->phylink_sgmii_pcs.poll =
true`. Phylink arms its existing timer when this PCS is selected and the
configured link mode is `MLO_AN_INBAND`. |
| 2.3 | **Link-state notification bug.** MACB has a status reader but no
call to `phylink_pcs_change()` or `phylink_mac_change()`. Its existing
`poll_fixed_state` setting is consumed in fixed-link mode. It does not
schedule checks for an in-band link. [PCS reader](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:573) · [Fixed-link timer
condition](/home/sasha/linux-cve/drivers/net/phy/phylink.c:2490) |
| 2.4 | The fix uses the documented PCS flag and existing timer,
workqueue, and status decoder. The direct cost is a periodic wakeup,
nominally once per second while polling. Wake-on-LAN is the material
regression concern, assessed below. [PCS flag](/home/sasha/linux-
cve/include/linux/phylink.h:482) · [Timer callback](/home/sasha/linux-
cve/drivers/net/phy/phylink.c:1759) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame distinguishes two dates. `8876769bf936` introduced the
separate SGMII PCS object in v5.17. `7f44b2acc5a1` introduced functional
SGMII in-band status reporting in v7.1, replacing a callback that always
reported link down. The latter is where the missing notification matters
for the current implementation. |
| 3.2 | There is no `Fixes:` target. I checked the status-reader commit
directly and verified that it is an ancestor of local `HEAD`. |
| 3.3 | `8fab174b78f7` added fixed-link polling. `d3549e2b4818` added
SGMII in-band capability reporting, and `348baefbb635` made in-band
negotiation the SGMII default where applicable. All appear in local
history. The recent file history also contains TX, PTP, and probe-
cleanup fixes. |
| 3.4 | The author-limited Cadence history returned Nathan Whitehorn’s
polling patch and its 1000BASE-X companion. Local `MAINTAINERS` lists
reviewer Théo Lebrun as the MACB maintainer and Conor Dooley as
reviewer. [MACB maintainership](/home/sasha/linux-cve/MAINTAINERS:4304)
|
| 3.5 | The candidate is patch **1/2**. Its immediate upstream child,
`f342b1208f8d`, adds 1000BASE-X selection and autonegotiation support.
That feature is absent locally. The polling change works independently
for the SGMII mode this checkout already selects. [Local PCS
selector](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:952) |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v6 by patch ID. The retrieved threads cover v1
through v6. Andrew Lunn requested a separate polling patch and later
requested clearer wording. Lebrun verified a link interrupt on onboard
SGMII hardware when unmasked and reviewed the polling approach.
Whitehorn deferred interrupt handling. V6 was a rebase without
functional changes. I found no human NAK or stable nomination for the
final polling patch in those threads. [Lunn’s review](https://lore.kerne
l.org/netdev/a060301e-24c4-4f83-8720-ddc3936a9352@lunn.ch/) · [Lebrun’s
review](https://lore.kernel.org/netdev/DKH9MEANKO19.1B5B9Y1V1YEXY@bootli
n.com/) |
| 4.2 | `b4 dig -w` identified `netdev`, Lebrun, Dooley, Charles Perry,
Andrew Lunn, Jakub Kicinski, Paolo Abeni, and Whitehorn. Lebrun supplied
the candidate’s review trailer. |
| 4.3 | Whitehorn reported that link transitions went undetected after
initialization without polling. He reported testing the **series** on
Microchip PolarFire SoC with copper, fiber, and GPON SFPs. I found no
independent count of affected users or separate hardware test of patch 1
on v7.3.6. [Author’s observation](https://lore.kernel.org/netdev/ab0883e
3-fc15-41f7-a851-07bc4697aa42@pa.msu.edu/) · [Test report](https://lore.
kernel.org/netdev/20260922151429.23272-1-nwhitehorn@pa.msu.edu/) |
| 4.4 | Earlier review raised two pertinent questions about patch 1.
Whitehorn explained that he lacked 10G hardware and had scoped the
change to the gigabit PCS. He also acknowledged uncertainty about
polling while Wake-on-LAN is armed. The 1000BASE-X advertisement and
restart revisions concern patch 2. [Polling review](https://lore.kernel.
org/netdev/20260818131419.191979-1-pabeni@redhat.com/) · [Author’s respo
nse](https://lore.kernel.org/netdev/621e5f0f-8fba-4912-8e94-
825bb70ddcdf@pa.msu.edu/) |
| 4.5 | Targeted stable-list searches produced no matching discussion.
Archive requests also returned HTTP errors, so a comprehensive absence
of prior discussion is **unverified**. This does not affect the
technical assessment. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `macb_mii_probe()` is the only modified function. |
| 5.2 | `macb_mii_init()` calls it on both its MDIO-bypass and
registered-bus paths. `macb_probe()` calls `macb_mii_init()` during
platform-device probe. The assignment runs during initialization.
[Direct callers](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:1125) |
| 5.3 | `macb_mii_probe()` initializes the PCS objects and calls
`phylink_create()`. At runtime, the selected callback
`macb_pcs_get_state()` reads `PCSSTS` and `PCSANLPBASE` and passes both
to `phylink_mii_c22_pcs_decode_state()`. |
| 5.4 | Opening the interface reaches `macb_open()` →
`macb_phylink_connect()` → `phylink_start()`. Initial configuration
selects the PCS. With the patch, the timer queues `phylink_resolve()`,
which samples the PCS in active in-band mode and updates carrier on a
transition. A firmware-configured in-band link can start without a PHY
handle. Users can observe carrier through sysfs. [Open
path](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:3206) · [PHY connection
rules](/home/sasha/linux-cve/drivers/net/phy/phylink.c:2303) ·
[Resolver](/home/sasha/linux-cve/drivers/net/phy/phylink.c:1646) ·
[Carrier reporting](/home/sasha/linux-cve/net/core/net-sysfs.c:307) |
| 5.5 | The MediaTek Lynxi PCS uses the same `.poll = true` mechanism.
Within MACB, the 10GBASE-R interface selects the separate USX PCS and
reads a different status register. Its behavior is outside this hunk.
[Lynxi example](/home/sasha/linux-cve/drivers/net/pcs/pcs-mtk-
lynxi.c:350) · [USX reader](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:535) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | Exact local tag **v7.3.6**. The SGMII selector, functional
status reader, in-band configuration, and phylink polling API are
present. The driver’s polling assignment is missing. |
| 6.2 | **Clean apply.** `git apply --check --verbose` accepted the
upstream diff. I applied it to a temporary copy of this checkout’s
driver and built `macb_main.o` successfully with the checkout’s x86-64
build configuration. No backport adjustment was needed. |
| 6.3 | Targeted local history and source searches found fixed-link
polling and the in-band status reader. Neither supplies a periodic in-
band check or a forwarded PCS link interrupt. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT**, hardware-specific Ethernet connectivity.
`CONFIG_MACB` builds the Cadence driver and selects PHYLINK.
[Kconfig](/home/sasha/linux-cve/drivers/net/ethernet/cadence/Kconfig:22)
|
| 7.2 | The latest 20 local Cadence changes show active maintenance
across TX handling, PTP, queue configuration, and probe error paths. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The beneficiaries are users of PCS-capable Cadence GEM hardware
using SGMII in-band status, particularly when no independent PHY event
prompts another sample. |
| 8.2 | A link changes after phylink’s initial sample. In the absence of
another notification, carrier can remain stale until some other event
schedules resolution. Physical disconnect or reconnect suffices on an
affected link. I found no evidence of an unprivileged software-only
trigger or a measured occurrence rate. |
| 8.3 | **HIGH for availability of the affected port.** In particular, a
missed recovery can leave carrier down on a usable link. MACB’s link-up
callback enables RX/TX and wakes the transmit queues. [MAC link-up
path](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:947) |
| 8.4 | **Benefit outweighs risk.** Normal interface shutdown
synchronously deletes the timer. The qualification is that
`macb_suspend()` skips `phylink_stop()` when Wake-on-LAN is enabled.
Polling adds an opportunity for a link transition to run MAC callbacks
during that interval. The control flow is verified. An actual wake
failure is unverified. [Phylink stop](/home/sasha/linux-
cve/drivers/net/phy/phylink.c:2510) · [MACB suspend](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:6149) |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For backporting:** an existing supported mode can miss carrier
transitions, the maintainer reviewed the fix, the author reported
hardware testing of the series, and the exact one-line change applies
and compiles. **Against:** periodic work on affected ports and the Wake-
on-LAN interaction. **Unresolved:** standalone v7.3.6 hardware testing,
Wake-on-LAN results, and field prevalence. |
| 9.2 | **1. Correct and tested — PASS.** The code uses the existing
phylink mechanism, with series-level hardware testing and a local object
build. **2. Real user-visible bug — PASS.** Carrier can remain stale.
**3. Important issue — PASS.** A usable network port can remain down.
**4. Small and contained — PASS.** One driver initialization line. **5.
No new feature or API — PASS.** SGMII status reporting already exists
locally. **6. Applies locally — PASS.** Exact diff checked and compiled.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8) |
| 9.3 | No exception category is needed. This qualifies as a driver
correctness fix. |
| 9.4 | Backport `456a389f594a` on its own to the checked-out tree. Its
benefit here is reliable carrier detection for existing SGMII links. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the Makefile, HEAD, and exact tag. A path-limited subject
search located `456a389f594a`. Read the full Git message and compared
all four trailers with the supplied candidate. |
| 2 | `git show --numstat` and the full diff confirmed one insertion.
Inspected the probe, PCS selector, `.poll` definition, timer gates, and
fixed-link branch. |
| 3 | Line-limited `git blame`, `git show`, tag snapshots, and `git
merge-base --is-ancestor` established the PCS-object and status-reader
history. Path-limited file, author, and subject logs identified related
commits. Inspected the parent relationship and diff of `f342b1208f8d`. |
| 4 | The first `b4 dig` received HTTP 503. A retry matched the exact
patch ID. Ran `b4 dig -a`, `-w`, and `-m`, then read the original, v2,
and v3–v6 discussions. Direct web and stable-archive requests returned
access errors or no matches. An initial standalone b4-library query also
failed without initialized configuration. The configured query recovered
the series results. Stable-list coverage remains incomplete. |
| 5 | Semcode was unavailable. Scoped `git grep`, `rg`, and source reads
traced probe, interface open, PHY attachment, PCS selection, polling,
resolver work, carrier updates, and PHY notifications. Compared fixed-
link, USX, and Lynxi behavior. |
| 6 | Checked local source and history for equivalent fixes. Ran `git
apply --check`, applied the diff under `/tmp`, and compiled the patched
`macb_main.o`. Confirmed the tracked driver and phylink sources match
HEAD. |
| 7 | Read Cadence Kconfig, Makefile, `MAINTAINERS`, and the latest 20
path-limited subsystem commits. |
| 8 | Traced carrier changes to MAC queue and RX/TX control. Inspected
timer teardown, both suspend branches, and the Wake-on-LAN review. The
host had no MACB-driven interface for a local cable or wake test. |
| 9 | Compared those findings with the local stable rules. The
assessment credits the reported hardware test at series scope and the
local test at compile scope. |

**YES**

 drivers/net/ethernet/cadence/macb_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index ab9f6f25cd6a6..f8b16e342a5e2 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -1025,6 +1025,7 @@ static int macb_mii_probe(struct net_device *netdev)
 	struct macb *bp = netdev_priv(netdev);
 
 	bp->phylink_sgmii_pcs.ops = &macb_phylink_pcs_ops;
+	bp->phylink_sgmii_pcs.poll = true;
 	bp->phylink_usx_pcs.ops = &macb_phylink_usx_pcs_ops;
 
 	bp->phylink_config.dev = &netdev->dev;
-- 
2.53.0

