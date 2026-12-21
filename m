Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874078;
	b=owPGuwqqVBQhPc6sXvBeNMHSLdA+K/MaTTql66020u8cf1x0XYJYUNQfx1a2J3Dk90H3
	 RkQk0+B3OK0J+StyyoEECsEA1VSoiGi5kfzPBBLrhz6hdtzClXHNpbFifWavV7t/wkv9F
	 +n0AYheDNSZxELxRQ3E6jwxC7PPvTGinNBYN70Vg5d6waNwhTyd9aM9RGB9SHA1woXuiP
	 6c2IAoD7FhyyS5B+Tnrhmas25ulJR6seDVseIqwScLxC2pbOza6Y9C11V77En23A8dxW9
	 UVmYaFaFRLtkBe4IYijOGsyp/471uLoHx1rHftofVonaodObkM0yWIa+sE8HWDCteGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=bYFJr3DHmxikxG5rnFZTez5zHMza5ln5QZ3EiMoUBoU=;
	b=FHZCFtAbS3Ruvih2fJQHtLDzo5QvpOwmABsc0jt3+vmQn/DUJyO+KYWGQM03Cr+Jk35P
	 EL+iulrdWW2lZQBRKGV7DyYIY6NyC+45mvSFUl6R4fKmvNMMIjkhw0R1cgNGUQSAUEt8V
	 68PGnzFcwXLu3k7Hh96nPZVwxo0YzMEAQ4S1OFgiAN6x3uCp7Bq4ShcNECigCvbs+Ni9r
	 w6W3CuV2J8TDfn2uBTdFNvhvsPfJuRJf/RpMUwruQEZEM8RO0uAL2pOsuP9cvf54s70V/
	 fZKZDiPOMBUBZFg+TzkPi6RDak6PAgZ6KK6J0UFWuukUu+tdaMoMzpZN4y65LLNOVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q6hYsMg/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3A460E0E59;
	Mon, 21 Dec 2026 17:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6hYsMg/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1438A1F000D9;
	Mon, 21 Dec 2026 17:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874078;
	bh=bYFJr3DHmxikxG5rnFZTez5zHMza5ln5QZ3EiMoUBoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q6hYsMg/gyTBVHlj4xKbCBB0TpECNBH35ZhtQH7BZ11BV2o16hN3BmYDTFW/2+yeM
	 wmrqiHYLTHT2RPNqtjVMJNHleEG+uPazBdU1J9jMiQvUBL7/IlraSGv1ZbecCl1Ddt
	 bgQICrrqwI9+dCrHXi/MSeKk/KktJf/4VrZu02oXU2Q1V66JgU+KgKvoZarTIRLg07
	 pJKeYgLlXzYrJ7vc/yugG+ugRyrlg8IMc4UJ2V13d7PwVN8xPoFJF5ghv7eIEJ4lwM
	 LK+HgHyCcb4p1LS4JaauFfeayy1qXz5MYSIRut+6+ygvNSUDnCp0IdeHOLgm9T31Hw
	 SZw1E7VeLmFZw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kim Wooseok <5mghybrid@khu.ac.kr>,
	Nicolai Buchwitz <nb@tipi-net.de>,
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
Subject: [PATCH AUTOSEL 7.3-6.1] net: macb: Enable RX timestamping for specific PTPv1 filters
Date: Mon, 21 Dec 2026 11:56:22 -0500
Message-ID: <20261221171316.1184659-467-sashal@kernel.org>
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

From: Kim Wooseok <5mghybrid@khu.ac.kr>

[ Upstream commit 059a5a238c22c11e29e55fe6908e4b73cb763ad5 ]

Selecting a PTPv1 Sync or Delay_Req filter in gem_set_hwtst() returns
success, but leaves rx_bd_control at its initial value of
TSTAMP_DISABLED. The requested filter therefore appears to have been
applied, even though received packets have no hardware timestamps.

The PTPv1 event case already enables timestamping for all frames, so
use that path for Sync and Delay_Req as well. This enables timestamping
for both requests and returns HWTSTAMP_FILTER_ALL to tell the caller
which filter was actually applied.

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Théo Lebrun <theo.lebrun@bootlin.com>
Tested-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Kim Wooseok <5mghybrid@khu.ac.kr>
Link: https://patch.msgid.link/20260923-macb-hwtstamp-rework-v2-2-75c909b2676d@khu.ac.kr
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `059a5a238c22` to the checked-out **Linux v7.3.6** tree. The
driver accepts two PTPv1 receive filters, reports success, and programs
the hardware with RX timestamping disabled. The author reproduced that
failure on a Raspberry Pi 5. I verified that the upstream change applies
cleanly with a three-way merge and that the resulting driver object
builds. Neither neighboring commit in the series is required.

## Verification

### Phase 1 · Commit message

- **1.1 Record:** The subject prefix is `net: macb:` and the action verb
  is `Enable`. The claimed intent is to supply hardware RX timestamps
  for the existing PTPv1 Sync and Delay_Req filters.
- **1.2 Record:** `git show` confirmed the following trailers. The
  commit message has no `Fixes:`, `Reported-by:`, `Acked-by:`, or stable
  `Cc:` trailer. The original submission’s `Fixes:` target is verified
  in step 3.2. [Original
  submission](https://patch.msgid.link/20260923-macb-hwtstamp-
  rework-v2-2-75c909b2676d@khu.ac.kr)

  | Trailer | Value |
  |---|---|
  | `Reviewed-by` | Nicolai Buchwitz `<nb@tipi-net.de>` |
  | `Reviewed-by` | Théo Lebrun `<theo.lebrun@bootlin.com>` |
  | `Tested-by` | Nicolai Buchwitz `<nb@tipi-net.de>` |
  | `Signed-off-by` | Kim Wooseok `<5mghybrid@khu.ac.kr>` |
  | `Link` | [September 23 netdev
  submission](https://patch.msgid.link/20260923-macb-hwtstamp-
  rework-v2-2-75c909b2676d@khu.ac.kr) |
  | `Signed-off-by` | Jakub Kicinski `<kuba@kernel.org>` |

- **1.3 Record:** The body describes a successful configuration request
  followed by received packets with no hardware timestamps. It
  identifies the cause as two `break` statements that leave
  `rx_bd_control` at `TSTAMP_DISABLED`. The body specifies no affected
  release. The packet test appears in the mailing-list discussion.
- **1.4 Record:** The word *Enable* understates the defect. Both filter
  values already exist in the UAPI, pass core validation, and have
  explicit cases in the local driver. Applications can already request
  them and receive a false confirmation. [UAPI filter
  definitions](/home/sasha/linux-
  cve/include/uapi/linux/net_tstamp.h:160) · [Core
  validation](/home/sasha/linux-cve/net/core/dev_ioctl.c:214)

### Phase 2 · Diff

- **2.1 Record:** `git show --numstat` reports one file,
  `drivers/net/ethernet/cadence/macb_ptp.c`, with **2 additions and 4
  deletions**. Both hunks change `gem_set_hwtst()`.
- **2.2 Record:** The first hunk removes the two cases that immediately
  exit the RX switch. The second places their labels above
  `HWTSTAMP_FILTER_PTP_V1_L4_EVENT` and `HWTSTAMP_FILTER_ALL`. On the
  successful configuration path, both requests now select
  `TSTAMP_ALL_FRAMES` and report `HWTSTAMP_FILTER_ALL`. [Local switch
  and register-programming call](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_ptp.c:438)
- **2.3 Record:** This is a configuration correctness bug. The local
  setter caches the requested filter, writes the disabled RX mode
  through `gem_ptp_set_ts_mode()`, and returns zero. The getter then
  returns that cached configuration. This accounts for both the missing
  timestamp and the misleading readback. [Register writer and
  getter](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_ptp.c:377)
- **2.4 Record:** The fix reuses the driver’s existing all-frame mode
  and changes only which arm handles these two inputs. The broader
  filter is intentional. The timestamping API permits a driver to
  timestamp a superset of the requested packets and requires it to
  report the effective filter. [Timestamping
  contract](/home/sasha/linux-
  cve/Documentation/networking/timestamping.rst:559)

### Phase 3 · Git history

- **3.1 Record:** `git blame -L 438,465` attributes both empty cases and
  the working all-frame fallback to `ab91f0a9b5f4` (`net: macb: Add
  hardware PTP support`). Ancestry checks found that commit in
  `v4.13-rc1` and local `HEAD`, and outside `v4.12`. The defect dates to
  the v4.13 development cycle.
- **3.2 Record:** The posted v2 patch names `ab91f0a9b5f4` in `Fixes:`.
  I inspected its diff and the subsequent path-limited history. The
  introducing commit added the disabled initializer and both empty cases
  together. Both cases survive in this checkout. [Posted
  patch](https://patch.msgid.link/20260923-macb-hwtstamp-
  rework-v2-2-75c909b2676d@khu.ac.kr)
- **3.3 Record:** The last 20 local file commits include `202cb220026e`
  converting the setter to `ndo_hwtstamp_set`, `e1406330d70e` changing
  PTP initialization order, and `9ca4ba2425918` fixing timestamp read
  ordering. Inspection of the current switch confirms those changes left
  the two empty cases in place.
- **3.4 Record:** The author-filtered Cadence history showed Kim
  Wooseok’s three commits in this upstream series and no earlier commit
  by that author in the local Cadence history searched. The local
  `MAINTAINERS` file names reviewer Théo Lebrun as the MACB maintainer
  and signatory Jakub Kicinski as a networking-driver maintainer. [MACB
  maintainership](/home/sasha/linux-cve/MAINTAINERS:4304) · [Networking
  drivers](/home/sasha/linux-cve/MAINTAINERS:18896)
- **3.5 Record:** The upstream parent, `381cb968fa89`, reworks
  validation, locking, and register writes. It is outside local `HEAD`.
  The next commit, `7ca3702d40d9`, clears stale `SRTSM` state when
  leaving PTPv2. Inspection of all three diffs and the standalone
  application test in step 6.2 establish that neither is a prerequisite
  for the two case-label moves.

### Phase 4 · Mailing-list evidence

- **4.1 Record:** `b4 dig -c 059a5a238c22` matched the v2 submission by
  exact patch ID. `b4 dig -a` identified net-next v1 on September 22 and
  v2 on September 23. The archive also contains a September 11 `net`
  resend. V2 was the latest matching revision found. Both reviewers
  endorsed this patch. Lebrun’s objection concerned a separate TX-off
  patch, which the author dropped in v2. [V1 review](https://lore.kernel
  .org/netdev/DLM2T3FD87GC.2VFTTSYAIPXOR@bootlin.com/) · [V2 cover
  letter and revision
  notes](https://lore.kernel.org/netdev/20260923-macb-hwtstamp-
  rework-v2-0-75c909b2676d@khu.ac.kr/)
- **4.2 Record:** `b4 dig -w` and the original headers confirm that
  netdev, linux-kernel, MACB maintainer Lebrun, MACB reviewer Conor
  Dooley, original PTP author Rafal Ozieblo, Richard Cochran, Nicolai
  Buchwitz, and the networking maintainers were included. Buchwitz also
  identified his independent test platform as a Raspberry Pi CM5.
  [Series test report](https://lore.kernel.org/netdev/1130cfbd992c343c4c
  c32d08b9bad662@tipi-net.de/)
- **4.3 Record:** The author reported that on a Raspberry Pi 5, **0 of
  61** packets of the requested type had a hardware timestamp for each
  affected filter before the fix. Afterward, the driver reported `ALL`,
  and **60 of 60 Sync and 60 of 60 Delay_Req** test packets carried
  timestamps. The tests measured raw hardware timestamp presence. The
  report establishes a real hardware failure; the wider affected
  population is unquantified. [Author’s hardware
  results](https://lists.openwall.net/netdev/2026/09/11/136)
- **4.4 Record:** I read the early submission and the v1 and v2 threads.
  Earlier review raised surrounding issues involving NCR locking, PTPv2
  reporting, and resume. The author separately explained why stale
  `SRTSM` does not govern the descriptor timestamps used here. The v2
  series kept rejected-request handling, PTPv1 filter selection, and
  `SRTSM` handling in separate commits. [Author’s response](https://lore
  .kernel.org/netdev/CAH1Bc_yQYJ6cWyYVvfWK0pAgrXW1TMkpzmNxZvAXAKZJdiOqWQ
  @mail.gmail.com/) · [Series
  layout](https://lore.kernel.org/netdev/20260923-macb-hwtstamp-
  rework-v2-0-75c909b2676d@khu.ac.kr/)
- **4.5 Record:** Stable-list searches with `lei` found no subject match
  for MACB and PTPv1. A broader function-and-protocol search returned
  older one-step-sync material. I found no stable-specific nomination or
  objection for this RX fix. A netdev bot’s stable-tag comment concerned
  the separate `SRTSM` patch. Direct web archive requests failed, as did
  the first `b4` mbox fetch. A successful `b4` retry recovered the
  discussion, and `lei` completed the archive searches. [SRTSM discussio
  n](https://lore.kernel.org/netdev/179019787507.2160803.110616126490777
  40296@kernel.org/)

### Phase 5 · Code semantics and reachability

- **5.1 Record:** The diff headers identify `gem_set_hwtst()` as the
  sole modified function. Semcode was unavailable, so I traced
  definitions, operation tables, and call sites with `git grep` and
  `rg`.
- **5.2 Record:** `gem_ptp_info.set_hwtst` points to `gem_set_hwtst()`.
  The driver’s `ndo_hwtstamp_set` callback, `macb_hwtstamp_set()`,
  dispatches through that pointer after checking that the interface is
  running and PTP operations exist. The changed function runs during
  device configuration. [Operation table](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_main.c:3810) · [Driver
  callback](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_main.c:4228)
- **5.3 Record:** In the local setter, `macb_dma_ptp()` checks
  capability and `gem_ptp_set_ts_mode()` writes `RXBDCTRL.RXTSMODE`. On
  receive, `gem_rx()` calls `gem_ptp_do_rxstamp()`. `gem_ptp_rxstamp()`
  attaches a timestamp to the skb when the descriptor has `DMA_RXVALID`.
  [RX register write](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_ptp.c:382) · [Receive
  path](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_main.c:1657) · [Descriptor
  check](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_ptp.c:285)
- **5.4 Record:** Both `SIOCSHWTSTAMP` and ethtool `TSCONFIG_SET` reach
  `dev_set_hwtstamp_phylib()`, which dispatches to the netdevice setter
  for a MAC timestamp provider. The ioctl copies the driver-adjusted
  configuration back to userspace. Both interfaces require
  `CAP_NET_ADMIN` in the applicable namespace. [Ioctl dispatch and
  copyback](/home/sasha/linux-cve/net/core/dev_ioctl.c:397) · [Ioctl
  permission](/home/sasha/linux-cve/net/core/dev_ioctl.c:801) · [Ethtool
  setter](/home/sasha/linux-cve/net/ethtool/tsconfig.c:426) · [Netlink
  permission](/home/sasha/linux-cve/net/ethtool/netlink.c:1539)
- **5.5 Record:** The closest analogue is in the same switch. The
  generic PTPv1 event request already selects all-frame RX timestamping,
  and the PTPv2 cases likewise normalize narrower requests to a
  supported broader filter. `gem_get_ts_info()` advertises `NONE` and
  `ALL` as RX modes. [Local fallback](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_ptp.c:459) · [Advertised
  modes](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_main.c:3781)

### Phase 6 · Checked-out tree and applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The Makefile independently reports `7.3.6`. The
  checked-out file matches `HEAD`, with the two empty cases at lines
  441–444. [Local Makefile](/home/sasha/linux-cve/Makefile:2) ·
  [Affected lines](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb_ptp.c:441)
- **6.2 Record:** Plain `git apply --check` on the upstream diff failed
  because the local switch uses `tstamp_config->rx_filter` and has
  different surrounding register code. **`git apply --cached --3way`
  succeeded** against the exact `HEAD` file in an isolated index. Its
  output was byte-identical to applying the author’s September 11 diff,
  which also passed plain `git apply --check`. All six added or removed
  lines match upstream. I compiled that result as `macb_ptp.o` with
  `W=1` against the local x86-64 build tree, explicitly enabling the
  hardware-timestamp code for the object. The build passed, and `nm`
  confirmed it contains `gem_set_hwtst`. [Earlier source
  patch](https://lists.openwall.net/netdev/2026/09/11/137)
- **6.3 Record:** Local file history and path-limited searches for PTPv1
  and receive-filter fixes found no equivalent correction. The unchanged
  `HEAD` source independently confirms the defect. All application and
  compilation checks used temporary files.

### Phase 7 · Subsystem

- **7.1 Record:** **IMPORTANT, hardware-specific.** The affected
  component is the Cadence MACB/GEM Ethernet driver’s PTP support. Its
  Kconfig ties hardware timestamp support to MACB and the PTP clock
  subsystem. [Driver Kconfig](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/Kconfig:37)
- **7.2 Record:** The latest 20 Cadence commits in the checkout show
  active maintenance, including TX-ring handling, DMA allocation
  cleanup, and PTP read ordering. Blame independently establishes the
  age of this particular defect.

### Phase 8 · Impact and risk

- **8.1 Record:** Affected users run a PTP-capable Cadence GEM with
  `CONFIG_MACB_USE_HWSTAMP`, use the MAC as timestamp provider, and
  request either specific PTPv1 UDP filter. The capability check
  requires `MACB_CAPS_DMA_PTP`. [Capability check](/home/sasha/linux-
  cve/drivers/net/ethernet/cadence/macb.h:1468)
- **8.2 Record:** The trigger is an accepted configuration request on a
  running interface with a supported TX setting. Each affected RX value
  unconditionally takes its empty case. Timing is immaterial. An
  administrator can trigger it; deployment frequency is unverified.
- **8.3 Record:** **MEDIUM severity.** The application loses every
  requested hardware RX timestamp in the reported test while receiving a
  successful configuration result. That is a complete failure of the
  requested operation. The verified impact is timestamp availability.
  [Packet counts and test
  scope](https://lists.openwall.net/netdev/2026/09/11/136)
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The change restores a hardware-tested operation through a mode
  the driver already supports. Its observable trade-off is that other
  frames can also receive timestamps. The caller learns this from the
  returned `HWTSTAMP_FILTER_ALL`.

### Phase 9 · Stable decision

- **9.1 Record:** Evidence for backporting includes the defect in
  `HEAD`, a before-and-after packet test, independent hardware testing,
  driver-maintainer review, a clean three-way application, and a
  successful object build. The limitations are the broader effective
  filter and the context mismatch for plain patch application.
  **Unverified locally:** runtime behavior on physical v7.3.6 hardware
  and deployment prevalence. The hardware results above are the
  submitter’s and tester’s reports.
- **9.2 Record:** I checked the requested criteria against the local
  stable rules, which allow an equivalent upstream fix for a real user-
  visible problem. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Existing fallback, before-and-
  after hardware results, independent test, local object build |
  | Fixes a real user bug | PASS | A successful request yielded zero
  hardware timestamps |
  | Important issue | PASS | Both accepted filter requests completely
  fail their requested function |
  | Small and contained | PASS | One function, one file, +2/−4 |
  | No new feature or API | PASS | Existing filter values, register
  mode, and reporting contract |
  | Applies to this tree | PASS | Clean three-way application,
  independently verified against the earlier diff |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver correctness fix.
- **9.4 Record:** Backport the two case-label moves to v7.3.6. The
  verified three-way result supplies the complete fix for this tree.

**YES**

 drivers/net/ethernet/cadence/macb_ptp.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/cadence/macb_ptp.c b/drivers/net/ethernet/cadence/macb_ptp.c
index 14ae57fa00cba..9565c5eee7ca9 100644
--- a/drivers/net/ethernet/cadence/macb_ptp.c
+++ b/drivers/net/ethernet/cadence/macb_ptp.c
@@ -438,10 +438,6 @@ int gem_set_hwtst(struct net_device *netdev,
 	switch (tstamp_config->rx_filter) {
 	case HWTSTAMP_FILTER_NONE:
 		break;
-	case HWTSTAMP_FILTER_PTP_V1_L4_SYNC:
-		break;
-	case HWTSTAMP_FILTER_PTP_V1_L4_DELAY_REQ:
-		break;
 	case HWTSTAMP_FILTER_PTP_V2_EVENT:
 	case HWTSTAMP_FILTER_PTP_V2_L2_EVENT:
 	case HWTSTAMP_FILTER_PTP_V2_L4_EVENT:
@@ -456,6 +452,8 @@ int gem_set_hwtst(struct net_device *netdev,
 		regval = macb_readl(bp, NCR);
 		macb_writel(bp, NCR, (regval | MACB_BIT(SRTSM)));
 		break;
+	case HWTSTAMP_FILTER_PTP_V1_L4_SYNC:
+	case HWTSTAMP_FILTER_PTP_V1_L4_DELAY_REQ:
 	case HWTSTAMP_FILTER_PTP_V1_L4_EVENT:
 	case HWTSTAMP_FILTER_ALL:
 		rx_bd_control = TSTAMP_ALL_FRAMES;
-- 
2.53.0

