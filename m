Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873246;
	b=h0IAs1aiZUYFDxIo9cgk1pyNsf+xMmeJVl5fZerWHBswRR8RI88LVqXw2dk3c705h3PQ
	 j8dIVZHT488Ggs8ArC7FFn6dKDFreS0cvyxo5Ry4PQFrkt9RflUCU8HWnPKLmF0g09tQG
	 qbnaKA808zUr+YqjKIs3BBaDGyY19RtUTas83IonldcfGR9z1JK/4Up7eiFdRZwUmGfES
	 HhM2D7+2gO9sLc/glnzxwHdjAdDBdtgYus/eSzd+80NnlJx+ZWwtT8sun56XUCLLP8RV4
	 QDdnQzQqkaPS513Tcl2/6f0pgdV25OBypsPRQhvA5NvnFTdUQzXOs1aNDYqZ6S3y8pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7+Fgh5V1Zm5xAHsjdNRKB3n2t/OI7UtdLoO8qwOWxJc=;
	b=BKdgjyQ2zuvj8syC3H4byKT/LfB0kJYivR4JOoxEix5V+f7ewu6ah52Qjk1toiN1Kkvx
	 At6/76o14TPXm2wMn+i3XC9gKIdqqcKvPGfVdAIzNfqawS/KY+b87n4+2oZ1vrYJ5WQOo
	 yy8uA1gl32DTolqLmb1uzvV5nKbvQWWHIkkwLDnoRqHp3Vuth+C65XMkYwO0/BN26fOyd
	 5AJs+EgxHVvcyd+TY8KrZJZD3mK77ItHQ2pn35dR7avekgkI7VxCeS6Yvz6PwiTsv91sY
	 qY0LB8rEsZb6DyzQ9LKCWq2mXAXZm+ldQ0ar5GkQXM1OFz93jKFrNJSY21m2TTOBpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4BQZ8SS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1507C60A2608;
	Mon, 21 Dec 2026 17:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4BQZ8SS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3955C1F000E7;
	Mon, 21 Dec 2026 17:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873245;
	bh=7+Fgh5V1Zm5xAHsjdNRKB3n2t/OI7UtdLoO8qwOWxJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T4BQZ8SSOHjPvJTrW5CyHU35/uGEln3+qHHhsJTXqinxi74iHXEHvjVgnQyQRlW8y
	 E3nTT19XNVpuVlAV9ca7J49CA0Kn+f8VaKC/ujjGYErT0hW4chxeiF+SRuqU1t9Tk7
	 Bln/uZgWwYpeyaO39ANQP/uBZs46887qQ5Rsk+KJbqpkHUi/nbdZ1LqUnELUpxDFGJ
	 /dPJsB7cJA34KhLC2rDB5+yP6ngu3t9UK7izfJ7w1Ynye1OhBJ7gYz78/vVTT5iFxc
	 +e+30vqOoXyPIMYO1aaVEle4NzCgbhZZCB6/h3cBJ1yom+btcSOHKEs0RuL7BuZnX/
	 51KoQaO4zWAJQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: 8922d: bypass RX IQK when scan
Date: Mon, 21 Dec 2026 11:49:02 -0500
Message-ID: <20261221171316.1184659-27-sashal@kernel.org>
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

From: Ping-Ke Shih <pkshih@realtek.com>

[ Upstream commit 942dce611ce022eef5842a43cb31cdb4b9a7afac ]

Similar to TX IQK, when connected to an AP and a scan is triggered,
the FW may fail to receive frames because switching channels may load an
uninitialized RX IQK table. Therefore, bypass RXIQK during scanning
to avoid using invalid calibration values.

Link: https://patch.msgid.link/20260902052958.50371-10-pkshih@realtek.com
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree, Linux 7.3.6.
It is the receive-side counterpart of the TX IQK scan bypass already in
this tree, and it stops RTL8922D from receiving with an uninitialized RX
IQ calibration table while a scan is in progress.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1**
Record: [wifi: rtw89: 8922d] [bypass] [skip RX IQK while scanning on
RTL8922D]. The verb is "bypass"; the body describes a firmware receive
failure, so this is a bug fix.

**Step 1.2**
Record: Tags present:
- `Link:
  https://patch.msgid.link/20260902052958.50371-10-pkshih@realtek.com`
  (lore: `[PATCH rtw-next v2 09/14]`)
- `Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>` (rtw89 maintainer)

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`,
or `Cc: stable`. Absence of those tags is expected for this review and
is not a negative signal. No syzbot report.

**Step 1.3**
Record: While associated, a scan can make firmware fail to receive
frames because a channel switch loads an uninitialized RX IQK table. The
fix disables RX IQK for the scan and restores it afterward, same
approach as the existing TX IQK bypass. No stack trace, no version
range, no reproduction steps beyond "connected, then scan".

**Step 1.4**
Record: Not a hidden fix. The message states the failure (firmware
cannot receive) and the mechanism (uninitialized RX IQK table).

## PHASE 2: DIFF ANALYSIS

**Step 2.1**
Record: Three files, about 69 insertions.
- `phy.c`: store firmware IQK RX-fail flags while parsing the existing
  C2H report.
- `reg.h`: `B_CFIR_CTRL_RXKIDX0_EN` (bit 0), `B_CFIR_CTRL_RXKIDX1_EN`
  (bit 16), `R_RX_IQC_A_BE4` (0x3813c), `R_RX_IQC_B_BE4` (0x3823c).
- `rtw8922d.c`: new `__rtw8922d_rxiqk_disable()` and
  `__rtw8922d_rxiqk_enable()`, called from `rtw8922d_rfk_scan()`.

Scope: single-driver hardware workaround, plus a two-line state update
in the shared C2H parser.

**Step 2.2**
Record:
- `rtw8922d_rfk_scan(start=true)` previously disabled TSSI and TX IQK
  only. After the change it also clears the RX CFIR enable bit for the
  current table index and writes RX IQC `0x40000002`.
- `rtw8922d_rfk_scan(start=false)` restores TSSI and TX IQK, then re-
  enables RX IQK (IQC `0x40000000`) unless `iqk_rx_fail[0][path]` is
  set.
- Table index comes from `rtwdev->rfk_mcc.data[path].table_idx` (0, 1,
  or the page-1 fallback). The TX path in this tree reads `B_KTBL0_IDX0`
  from the register instead; both sources exist here.
- The C2H IQK report parser, which already prints `iqk->iqk_rx_fail[i]`,
  now copies that flag into `rtwdev->iqk.iqk_rx_fail[0][i]`. That
  assignment is not inside `rtw89_debug()`, so it runs even when RFK
  debug is off.

**Step 2.3**
Record: Hardware workaround / logic fix. Channel changes during scan can
select an RX IQK table that was never calibrated. Leaving RX IQK enabled
makes firmware drop received frames. Bypass matches the TX IQK
workaround already in `rtw8922d_rfk_scan()`.

**Step 2.4**
Record: The change follows the in-tree TX IQK disable/enable shape and
only touches the 8922D scan hook plus the fail flag that the new enable
path reads. Register constants are vendor programming, same style as the
TX path's `0x40000002`. Regression risk is low: other chips are
unaffected except that an IQK C2H whose length matches `struct
rtw89_c2h_rf_iqk_rpt_log` will refresh `iqk_rx_fail[0]`. A length
mismatch takes the existing `goto out` and does not write the flag. No
new userspace API, no lock, no data-structure size change.

## PHASE 3: GIT HISTORY

**Step 3.1**
Record: `rtw8922d_rfk_scan()` was added in `2ef4363f138825` (Ping-Ke
Shih, 2026-03-30) and only disabled TSSI. TX IQK bypass was added in
`89833570775ad` (Chih-Kang Chang, committed 2026-07-24) with the message
"the FW may fail to transmit probe request because switching channels
may load an uninitialized TXIQK table." `git blame` shows that function
body is still the code this patch edits. `git merge-base --is-ancestor
89833570775ad HEAD` succeeds.

**Step 3.2**
Record: No `Fixes:` tag. The missing half is the RX path next to the
July TX fix. Not applicable as a SHA lookup.

**Step 3.3**
Record: Recent `rtw8922d.c` history in this tree is chip tuning and the
TX IQK scan bypass. `git log --grep='RX IQK' --
drivers/net/wireless/realtek/rtw89/` and `--grep='rxiqk'` found no RX-
IQK scan bypass. This patch is one message in a 14-patch rtw-next
series. The other messages change BB wrapper, thermal, P2P, and
regulatory behavior. This diff does not call anything those patches add.

**Step 3.4**
Record: Ping-Ke Shih is the rtw89 maintainer and authored this patch.
The TX analogue in the same function was written by Chih-Kang Chang and
committed by Shih. `git log --author='Ping-Ke Shih' --
drivers/net/wireless/realtek/rtw89/` shows ongoing 8922D maintenance
already merged here, including `86c3125c75d79` which enables
`CONFIG_RTW89_8922DE`.

**Step 3.5**
Record: Standalone relative to the 14-patch series. Symbols it uses are
already in this tree: `R_NCTL_CFG_BE4`, `B_NCTL_CFG_BE4_SPAGE`,
`R_CFIR_CTRL_A_BE4`, `rtwdev->rfk_mcc.data[].table_idx` (written by
`rtw8922d_chlk_reload_sel_tbl()`), `iqk_rx_fail[][]`, and
`rtw8922d_rfk_scan()`. The series base `81510c3d6f21` is in the object
store but is not an ancestor of HEAD. `git grep` of `rtw8922d_rfk_scan`
at that base is the same function as in 7.3.6, at the same lines. `git
log HEAD..81510c3d6f21 -- drivers/net/wireless/realtek/rtw89/rtw8922d.c`
is empty. No prerequisite commit is missing.

## PHASE 4: MAILING LIST

**Step 4.1**
Record: Lore thread is
https://lore.kernel.org/all/20260902052958.50371-10-pkshih@realtek.com/
(submitted 2026-09-02 as v2 09/14). Cover letter:
https://lore.kernel.org/all/20260902052958.50371-1-pkshih@realtek.com/.
v2 only changed patch 1's USB PID (`0x892D` to `0x895D`). No NAK and no
review comment on this patch. Cover letter groups patches 4–10 as
"update hardware settings"; the patch body itself describes the receive
failure. `b4 dig` was not used because the candidate hash is not in this
checkout; the msgid was fetched directly.

**Step 4.2**
Record: To `linux-wireless@vger.kernel.org`, Cc Realtek contributors
(Hsiao, Huang, Chen, Huang, Yang). The author is the subsystem
maintainer. No separate maintainer Ack on this message.

**Step 4.3**
Record: No `Reported-by` and no bugzilla or syzbot link. Severity comes
from the maintainer's description and from the already-merged TX twin,
not from an external report. A lore search URL for later follow-ups
returned HTTP 403, so later fixes of this patch were not confirmed on
the list.

**Step 4.4**
Record: Series mates are capability and P2P work. This patch's context
is the existing TSSI/TX IQK scan hook. It does not need the rest of the
series.

**Step 4.5**
Record: No stable nomination in the thread. No stable-list discussion
was retrieved.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1**
Record: Functions touched: `rtw89_phy_c2h_rfk_rpt_log()`, new
`__rtw8922d_rxiqk_disable()`, new `__rtw8922d_rxiqk_enable()`,
`rtw8922d_rfk_scan()`.

**Step 5.2**
Record:
- `rtw8922d_rfk_scan` is `chip->ops->rfk_scan` (`rtw8922d.c` around line
  3630), invoked by `rtw89_chip_rfk_scan()`.
- Callers: `rtw89_core_scan_start()` and `rtw89_core_scan_complete()` in
  `core.c`.
- Those run from `rtw89_ops_sw_scan_start()` (`mac80211.c`) and
  `rtw89_hw_scan` (`fw.c`). Both are normal scan entry points.
- The C2H parser runs from `rtw89_phy_c2h_rfk_log()` on
  `RTW89_RF_RPT_LOG` for IQK. `rtw89_phy_c2h_chk_atomic()` treats IQK
  log as atomic, so the new store can run in that handler context. It
  only writes a bool in driver state.

**Step 5.3**
Record: The new helpers call `rtw89_phy_write32_clr/set/mask` on CFIR
and RX IQC registers. Enable skips a path when
`iqk_info->iqk_rx_fail[0][path]` is true. `table_idx` is maintained per
path in `rtw8922d_rfk.c` and can be 0, 1, or 2; the `else` branch covers
index 2 via `B_NCTL_CFG_BE4_SPAGE`.

**Step 5.4**
Record: Reachable from userspace. Software scan and hardware scan while
connected both call `rtw89_core_scan_start()` before channel changes.
`rtw8922d_rfk_init()` zeroes `rfk_mcc`, and channel lock later sets
`table_idx`. `ieee80211_alloc_hw()` (`net/mac80211/main.c`) allocates
the `rtw89_dev` private area, so `iqk_rx_fail` starts clear and enable
restores RX IQK unless a report said calibration failed.

**Step 5.5**
Record: The same scan function already bypasses TX IQK for the same
reason. No other 8922D RX IQK bypass exists in this tree. Older chips
(8852a/b/c, 8851b) program `iqk_rx_fail` inside their own RFK files;
they do not use `rtw8922d_rfk_scan()`.

## PHASE 6: LOCAL TREE

**Step 6.1**
Record: This checkout is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`, tag date 2026-11-23).
`drivers/net/wireless/realtek/rtw89/rtw8922d.c` exists.
`CONFIG_RTW89_8922DE` selects `RTW89_8922D` and builds `rtw8922d.o` and
`rtw8922d_rfk.o`. The scan hook still lacks RX IQK bypass. 8922D support
has been in the tree since 2026-03-30, and the PCI adapter Kconfig since
2026-08-02, both before v7.3 (2026-10-18). The bug is present here.

**Step 6.2**
Record: Clean apply expected. `phy.c` blob `c78107e922063` is the parent
blob in the candidate diff. `rtw8922d_rfk_scan()` and the end of
`__rtw8922d_txiqk_enable()` match the hunk context. `reg.h` around
`R_CFIR_CTRL_A_BE4` matches the hunk context. Line numbers in the
submitted series are higher only because earlier patches in that series
added lines above this function; those lines are not required.

**Step 6.3**
Record: No earlier RX IQK scan fix in this tree. The TX IQK fix is
present and is the pattern this patch extends, not a replacement for it.

## PHASE 7: SUBSYSTEM

**Step 7.1**
Record: Subsystem is the Realtek rtw89 Wi-Fi driver, RTL8922D/8922DE
(Wi-Fi 7 PCIe). Criticality: IMPORTANT for users of that adapter,
peripheral for everyone else.

**Step 7.2**
Record: Actively maintained in this tree (power, coexistence, TX shape,
the TX IQK scan fix). The RX gap was left when the TX workaround landed.

## PHASE 8: IMPACT AND RISK

**Step 8.1**
Record: Driver-specific. Anyone with `CONFIG_RTW89_8922DE` who scans
while associated.

**Step 8.2**
Record: Trigger is an ordinary scan while connected (background scan,
roaming, `iw scan`). Unprivileged users who can request a scan can hit
it. It is not a memory-safety bug and not tied to a privilege boundary.

**Step 8.3**
Record: Failure mode is firmware failing to receive frames because it
applies invalid RX IQ calibration. That is a connectivity failure on a
supported adapter, not an oops. Severity HIGH for that hardware. Stable
rules list a hardware quirk as an accepted class of fix.

**Step 8.4**
Record: Benefit is high for 8922D users: connected scans stop loading an
uninitialized RX IQK table. Risk is low: under 100 lines, confined to
the existing scan hook, same structure as code already shipped in 7.3.6,
no new API. The shared parser write is guarded by the existing report-
length check.

## PHASE 9: SYNTHESIS

**Step 9.1**
For: real receive failure on a chip this tree already supports; same bug
class as `89833570775ad`; small; maintainer-written; scan path is a
normal mac80211 operation; all symbols and the call site exist in 7.3.6;
does not depend on the rest of the 14-patch series.

Against: no external bug report; magic IQC values are vendor constants;
the C2H parser update is shared across chips that emit a same-sized IQK
report; the cover letter describes the series as settings updates.

Unresolved: lore follow-up search returned HTTP 403, so a later fixup of
this exact patch was not confirmed. Nothing in this tree contradicts the
patch.

**Step 9.2**
1. Obviously correct and tested? PASS — mirrors the in-tree TX IQK scan
   bypass; maintainer patch; context matches this tree. No separate
   `Tested-by`.
2. Fixes a real bug that affects users? PASS — associated scan can make
   firmware drop received frames on RTL8922D.
3. Important? PASS — hardware quirk that breaks RX during a routine
   scan. Not a crash or security bug.
4. Small and contained? PASS — about 69 lines, three files, one driver
   op.
5. No new features or APIs? PASS — bypass of existing calibration, no
   new interface.
6. Applies to this tree? PASS — buggy scan hook, registers,
   `rfk_mcc.table_idx`, and `iqk_rx_fail` are all present.

**Step 9.3**
Record: Hardware quirk/workaround for an existing driver. Not a new
device ID, not a new driver, not a documentation or build fix.

**Step 9.4**
The 7.3.6 tree has RTL8922DE and already bypasses TX IQK on scan because
an uninitialized TX table breaks probe requests. RX was left enabled, so
the same channel switch still applies an uninitialized RX IQK table and
firmware stops receiving. This patch fills that gap with a contained
workaround that applies here without the rest of the rtw-next series.

Verification:
- [Phase 1] Parsed subject and body from the candidate commit; tags are
  Link and Signed-off-by Ping-Ke Shih only
- [Phase 1] Lore message `20260902052958.50371-10` matches the diff (69
  insertions, same three files)
- [Phase 2] Read `rtw8922d_rfk_scan()` at lines 2825–2836: TSSI and TX
  IQK only; no RX IQK bypass
- [Phase 2] Read `__rtw8922d_txiqk_disable/enable` at 2768–2823: same
  CFIR kidx pattern and IQC value `0x40000002`
- [Phase 2] Read `phy.c` `rtw89_phy_c2h_rfk_rpt_log()` at 3576–3594:
  prints `iqk_rx_fail` and does not store it
- [Phase 2] Read `reg.h` 11062–11078: TX CFIR/IQC defines present; RX
  KIDX and `R_RX_IQC_*_BE4` absent
- [Phase 2] Confirmed `R_NCTL_CFG_BE4` and `B_NCTL_CFG_BE4_SPAGE` in
  `reg.h`
- [Phase 3] `git blame` 2768–2836: TX bypass is `89833570775ad`; scan
  hook origin is `2ef4363f138825`
- [Phase 3] `git merge-base --is-ancestor 89833570775ad HEAD` succeeded
- [Phase 3] `git log --grep='RX IQK'` and `--grep='rxiqk'` under
  `rtw89/` found no existing RX scan bypass
- [Phase 3] `git log HEAD..81510c3d6f21 -- rtw8922d.c` is empty; base
  `rfk_scan` matches this tree line-for-line
- [Phase 3] `git merge-base --is-ancestor 81510c3d6f21 HEAD` failed;
  base exists but is not in 7.3.6 history
- [Phase 4] Fetched lore patch and cover letter; v2 delta is only patch
  1 PID; no NAK on this patch
- [Phase 4] UNVERIFIED: later lore follow-ups (search URL returned HTTP
  403)
- [Phase 5] Call chain: `mac80211.c:1249` and `fw.c:10454` →
  `rtw89_core_scan_start` → `rtw89_chip_rfk_scan` → `rtw8922d_rfk_scan`
- [Phase 5] `rtw8922d_chlk_reload_sel_tbl()` stores
  `rfk_mcc[path].table_idx`; `rtw8922d_rfk_init()` zeroes `rfk_mcc`
- [Phase 5] `iqk_rx_fail` is `bool
  [RTW89_IQK_CHS_NR][RTW89_IQK_PATH_NR]` in `core.h`; C2H field is `bool
  iqk_rx_fail[2]` in `fw.h`
- [Phase 6] `git describe HEAD` is `v7.3.6`; Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6
- [Phase 6] `phy.c` blob `c78107e922063` matches the candidate diff
  parent; `Kconfig` `RTW89_8922DE` selects `RTW89_8922D`
- [Phase 6] `CONFIG_RTW89_8922D` builds `rtw8922d.o` and
  `rtw8922d_rfk.o`
- [Phase 8] Failure mode taken from the commit text and the in-tree TX
  analogue: uninitialized IQK table, firmware cannot receive. Not a
  crash

**YES**

 drivers/net/wireless/realtek/rtw89/phy.c      |  5 ++
 drivers/net/wireless/realtek/rtw89/reg.h      |  4 ++
 drivers/net/wireless/realtek/rtw89/rtw8922d.c | 60 +++++++++++++++++++
 3 files changed, 69 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/phy.c b/drivers/net/wireless/realtek/rtw89/phy.c
index c78107e922063..3ecf94274c41d 100644
--- a/drivers/net/wireless/realtek/rtw89/phy.c
+++ b/drivers/net/wireless/realtek/rtw89/phy.c
@@ -3574,6 +3574,8 @@ static void rtw89_phy_c2h_rfk_rpt_log(struct rtw89_dev *rtwdev,
 			    "[IQK] iqk->fwk_status = %x\n", iqk->fwk_status);
 
 		for (i = 0; i < 2; i++) {
+			struct rtw89_iqk_info *iqk_info = &rtwdev->iqk;
+
 			rtw89_debug(rtwdev, RTW89_DBG_RFK,
 				    "[IQK] ======== Path %x  ========\n", i);
 			rtw89_debug(rtwdev, RTW89_DBG_RFK, "[IQK] iqk->iqk_band[%d] = %x\n",
@@ -3592,6 +3594,9 @@ static void rtw89_phy_c2h_rfk_rpt_log(struct rtw89_dev *rtwdev,
 				    i, iqk->iqk_tx_fail[i]);
 			rtw89_debug(rtwdev, RTW89_DBG_RFK, "[IQK] iqk->iqk_rx_fail[%d] = %x\n",
 				    i, iqk->iqk_rx_fail[i]);
+
+			iqk_info->iqk_rx_fail[0][i] = iqk->iqk_rx_fail[i];
+
 			for (j = 0; j < 6; j++)
 				rtw89_debug(rtwdev, RTW89_DBG_RFK,
 					    "[IQK] iqk->rftxgain[%d][%d] = %x\n",
diff --git a/drivers/net/wireless/realtek/rtw89/reg.h b/drivers/net/wireless/realtek/rtw89/reg.h
index abeeb61007dce..53d0c8e92831d 100644
--- a/drivers/net/wireless/realtek/rtw89/reg.h
+++ b/drivers/net/wireless/realtek/rtw89/reg.h
@@ -11068,13 +11068,17 @@
 #define B_KTBL0_RST BIT(31)
 #define R_CFIR_CTRL_A_BE4 0x38124
 #define R_CFIR_CTRL_B_BE4 0x38224
+#define B_CFIR_CTRL_RXKIDX0_EN BIT(0)
 #define B_CFIR_CTRL_KIDX0_EN BIT(8)
+#define B_CFIR_CTRL_RXKIDX1_EN BIT(16)
 #define B_CFIR_CTRL_KIDX1_EN BIT(24)
 #define R_TX_IQC_A_BE4 0x38138
 #define R_TX_IQC_B_BE4 0x38238
 #define B_TX_IQC_X GENMASK(31, 20)
 #define B_TX_IQC_Y GENMASK(19, 8)
 #define B_TX_IQC_DPK BIT(3)
+#define R_RX_IQC_A_BE4 0x3813c
+#define R_RX_IQC_B_BE4 0x3823c
 #define R_KTBL1A_BE4 0x38154
 #define R_KTBL1B_BE4 0x38254
 #define B_KTBL1_TBL0 BIT(3)
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922d.c b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
index 142e693c87bfd..bf3a7ce6f95f8 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922d.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
@@ -2822,6 +2822,64 @@ static void __rtw8922d_txiqk_enable(struct rtw89_dev *rtwdev)
 	}
 }
 
+static void __rtw8922d_rxiqk_disable(struct rtw89_dev *rtwdev)
+{
+	struct rtw89_rfk_mcc_info_data *rfk_mcc = rtwdev->rfk_mcc.data;
+	u8 path, kidx;
+
+	for (path = RF_PATH_A; path <= RF_PATH_B; path++) {
+		kidx = rfk_mcc[path].table_idx;
+
+		if (kidx == 0) {
+			rtw89_phy_write32_clr(rtwdev, R_CFIR_CTRL_A_BE4 + (path << 8),
+					      B_CFIR_CTRL_RXKIDX0_EN);
+		} else if (kidx == 1) {
+			rtw89_phy_write32_clr(rtwdev, R_CFIR_CTRL_A_BE4 + (path << 8),
+					      B_CFIR_CTRL_RXKIDX1_EN);
+		} else {
+			rtw89_phy_write32_mask(rtwdev, R_NCTL_CFG_BE4,
+					       B_NCTL_CFG_BE4_SPAGE, 0x1);
+			rtw89_phy_write32_clr(rtwdev, R_CFIR_CTRL_A_BE4 + (path << 8),
+					      B_CFIR_CTRL_RXKIDX0_EN);
+			rtw89_phy_write32_mask(rtwdev, R_NCTL_CFG_BE4,
+					       B_NCTL_CFG_BE4_SPAGE, 0x0);
+		}
+
+		rtw89_phy_write32(rtwdev, R_RX_IQC_A_BE4 + (path << 8), 0x40000002);
+	}
+}
+
+static void __rtw8922d_rxiqk_enable(struct rtw89_dev *rtwdev)
+{
+	struct rtw89_rfk_mcc_info_data *rfk_mcc = rtwdev->rfk_mcc.data;
+	struct rtw89_iqk_info *iqk_info = &rtwdev->iqk;
+	u8 path, kidx;
+
+	for (path = RF_PATH_A; path <= RF_PATH_B; path++) {
+		if (iqk_info->iqk_rx_fail[0][path])
+			continue;
+
+		kidx = rfk_mcc[path].table_idx;
+
+		if (kidx == 0) {
+			rtw89_phy_write32_set(rtwdev, R_CFIR_CTRL_A_BE4 + (path << 8),
+					      B_CFIR_CTRL_RXKIDX0_EN);
+		} else if (kidx == 1) {
+			rtw89_phy_write32_set(rtwdev, R_CFIR_CTRL_A_BE4 + (path << 8),
+					      B_CFIR_CTRL_RXKIDX1_EN);
+		} else {
+			rtw89_phy_write32_mask(rtwdev, R_NCTL_CFG_BE4,
+					       B_NCTL_CFG_BE4_SPAGE, 0x1);
+			rtw89_phy_write32_set(rtwdev, R_CFIR_CTRL_A_BE4 + (path << 8),
+					      B_CFIR_CTRL_RXKIDX0_EN);
+			rtw89_phy_write32_mask(rtwdev, R_NCTL_CFG_BE4,
+					       B_NCTL_CFG_BE4_SPAGE, 0x0);
+		}
+
+		rtw89_phy_write32(rtwdev, R_RX_IQC_A_BE4 + (path << 8), 0x40000000);
+	}
+}
+
 static void rtw8922d_rfk_scan(struct rtw89_dev *rtwdev,
 			      struct rtw89_vif_link *rtwvif_link,
 			      bool start)
@@ -2829,9 +2887,11 @@ static void rtw8922d_rfk_scan(struct rtw89_dev *rtwdev,
 	if (start) {
 		__rtw8922d_tssi_disable(rtwdev, rtwvif_link->phy_idx);
 		__rtw8922d_txiqk_disable(rtwdev);
+		__rtw8922d_rxiqk_disable(rtwdev);
 	} else {
 		__rtw8922d_tssi_enable(rtwdev, rtwvif_link->phy_idx);
 		__rtw8922d_txiqk_enable(rtwdev);
+		__rtw8922d_rxiqk_enable(rtwdev);
 	}
 }
 
-- 
2.53.0

