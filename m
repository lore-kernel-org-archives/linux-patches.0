Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874093;
	b=w8hmzI6F1KvSWl2jRj7OoafXJqk+0r6cs/AkqNS0AmybkPFIv/DEvoyRhXW8wIYBoEjG
	 hmjL9U7NJhjmLhMfrLWsUShrB5Kg/yhjXF3xZuYwDCLUmXwvYrAPf/vkaJg/TyAzkVHqQ
	 e9kuJsHbZyuaLqkyvA+t/I8hpz/z1RAfDC+gxjKNKmeWMS/lzTOtjDkwRSSetGQgLbmDj
	 nFaYxReKSVQenanp4ADpV09Q7NTtEzsAhjggvS1oo6Vk3mThRkal2pKvvBp52z7mA24Tp
	 T1yFTi7ndDskudT2o+hUdSqq1DNj08vaJpcGdyy2E5HHbMf86Dpr8+pfiloyVrvepyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=St1OQtVtgk2kF8TtorXfS/6NavnPFz2/0cIFoPXQtwg=;
	b=5I/rf5k9Abd9qbykF8Z9g5MtVWnwJRcXv2x8QXNh5hZZ2N2srN8X2wVPPf8b+Kx2uhlf
	 z0dLsSGwYenjO87MUkwAKyg0AApzzm/qKhV48xWl/banUrHmSTbHCmZEhy+FikScM+HNX
	 RoU7V9uGodLWt2KhBcRTs8PGOsbx69vvKZKMO8MFyhgqEYhRaJG0YWHirsx92UQPH8tbg
	 Zp1IMzsxF4WmbvRz6yTbplj/Q8R5bhnvCAusjQFasQGAfG/oowTzy3FadC09cgtDkP7L+
	 JdRWrLGmBpZ4O0ftKeE8CPCvk4opEp92qn5gk/o/xjJmP0Pgs4OOtQDb79uKuKK9MaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAJQWscx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A576609087C;
	Mon, 21 Dec 2026 17:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAJQWscx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F001F000E7;
	Mon, 21 Dec 2026 17:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874093;
	bh=St1OQtVtgk2kF8TtorXfS/6NavnPFz2/0cIFoPXQtwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OAJQWscxpzZaltCfdAF7lnJumblVMMtrvtQ/J4j7+e7rEWBB5BlJc8ltNbZEv0J+t
	 IoRiqnuRMlJbrBauGKX+burCfAv9dK4yWP9LmsqARbn3CxR9MAVh6RPmmYnwsxsaPY
	 IzjALxlBFwJkKiDg3UCZ4WyZgwulxdPSvLtcqhfoKpbvs3KlVj8ampgotVWzvwvRri
	 0REkqQVpBg8Aiw1OyrMEsioTHXz+6zFlIFQjoRkujhLhxx0e/YiHysPIWz3AtzhAlm
	 aDxvrzPB3CbuGLX3FrGdj9JHzh29qmKskBSvyr/MUHQEH/WbsZjGa6dqWIu3x2Pzin
	 k/YQ2vtqfStLg==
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: 8922d: correct selection of CCK rate circuit
Date: Mon, 21 Dec 2026 11:56:31 -0500
Message-ID: <20261221171316.1184659-476-sashal@kernel.org>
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

[ Upstream commit 571bae72c68ac060ba6d22245a17933f604d1833 ]

The RTL8922D has single one shared CCK rate circuit. When operating on
0+2 mode, the selection should be on RTW89_PHY_1. For 1+1 operating mode,
select RTW89_PHY_1 only if PHY0 isn't on 2GHz band but PHY1 does.

Also, change the operating mode of debugging value from decimal to
hexadecimal to be easier to read.

Link: https://patch.msgid.link/20260902052958.50371-11-pkshih@realtek.com
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The RTL8922D CCK-circuit select in this 7.3.6 tree points the chip’s
only CCK path at the wrong PHY in 0+2 mode. That is a real 2.4 GHz
functional bug, and the fix applies cleanly here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [wifi: rtw89: 8922d] [correct] [CCK rate-circuit PHY select for
RTL8922D]. The verb is a correctness fix, not a feature add.

**Step 1.2**
Record:
- Link:
  https://patch.msgid.link/20260902052958.50371-11-pkshih@realtek.com
- Signed-off-by: Ping-Ke Shih <pkshih@realtek.com> (rtw89 maintainer)
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
  stable. Absence of Fixes/Cc stable is expected for this review and is
  not a negative signal.
- Lore shows this as `[PATCH rtw-next v2 10/14]` in the series “update
  RTL8922D capabilities and settings, and enable P2P device”. The msgid
  `-11` is patch 10 of 14 (cover is `-1`).

**Step 1.3**
Record: RTL8922D has one shared CCK rate circuit. In 0+2 mode it must be
`RTW89_PHY_1`. In 1+1 mode it must be `RTW89_PHY_1` only when PHY0 is
not on 2.4 GHz and PHY1 is. A debug print of `mlo_dbcc_mode` changes
from `%d` to `0x%x`. No stack trace, oops, or user report. The author
states the hardware rule, not a crash symptom. No kernel version range
is given.

**Step 1.4**
Record: Not a hidden bug fix. The subject says “correct selection”, and
the 0+2 path is an outright wrong PHY index. The `%d` to `0x%x` change
is cosmetic: mode values are packed (`MLO_MODE_FOR_BB0_BB1_RF`) and
`DBCC_LEGACY` is `0xffffffff`, so decimal is unreadable. That line has
no runtime effect.

## Phase 2: Diff analysis

**Step 2.1**
Record: Two files, about +4/−3.
- `drivers/net/wireless/realtek/rtw89/chan.c`:
  `rtw89_entity_recalc_mlo_dbcc_mode()` debug format only.
- `drivers/net/wireless/realtek/rtw89/rtw8922d.c`: `rtw8922d_ctrl_mlo()`
  PHY select.
Scope: single-driver surgical fix plus one debug string in shared rtw89
channel code.

**Step 2.2**
Record:
- 0+2 (`MLO_0_PLUS_2_1RF`): `B_SYS_DBCC_24G_BAND_SEL_BE4` was written as
  `RTW89_PHY_0`; after, it is `RTW89_PHY_1`. The 2+0 branch stays
  `RTW89_PHY_0`. This runs from `rtw8922d_bb_sethw()` and from
  `rtw8922d_post_set_channel_bb()` on every channel set while DBCC is
  enabled.
- 1+1 and `DBCC_LEGACY`: old test was `chans[1]` on 2.4 GHz, which
  selected PHY1. New test selects PHY1 only when `chans[0]` is not 2.4
  GHz and `chans[1]` is. Otherwise PHY0.
- Debug path: log text only, gated by `RTW89_DBG_STATE`.

**Step 2.3**
Record: Logic/correctness bug in hardware programming, same class as a
chip quirk. `rtw89_get_active_phy_bitmap()` returns only
`BIT(RTW89_PHY_1)` for `MLO_0_PLUS_2_1RF`, so the old 0+2 path attached
the only CCK circuit to the inactive PHY. CCK is the 2.4 GHz 1/2/5.5/11
Mbps set; 5/6 GHz do not use it (`core.c` comments). The 1+1 change
matters when both PHYs are on 2.4 GHz: the old code always handed CCK to
PHY1 if PHY1 was 2.4 GHz, including when PHY0 was also 2.4 GHz. The
common split (PHY0 not 2.4 GHz, PHY1 2.4 GHz) stays PHY1.

**Step 2.4**
Record: The fix is small and matches the stated rule. `rtw89_chan_get()`
returns `&hal->chanctx[idx].chan` and never NULL, and
`rtw89_entity_get_conf()` always fills both `chans[]` (idle indexes
become `RTW89_CHANCTX_0`). Commit `2da590b9ccf52d` documents that those
pointers are non-NULL. Extra dereference of `chans[0]` does not add a
NULL-deref path. No new API, lock, or data structure. Regression surface
is the 0+2 select and the both-on-2.4 GHz 1+1 select. `DBCC_LEGACY` is
only compared in this tree, never assigned, so that arm is unused here.

## Phase 3: Git history

**Step 3.1**
Record: `git blame` on `rtw8922d_ctrl_mlo()`: the 0+2 `PHY_0` write
comes from `347fbc602795f9` (“wifi: rtw89: 8922d: BB hardware pre-/post-
init…”, Ping-Ke Shih, committed 2026-04-02). The 1+1 `chans[1]` test
comes from `2da590b9ccf52d` (Zong-Zhe Yang, 2026-04-29). The debug `%d`
line comes from `5b6247de57d76b` (2025-05-05). Both introducing commits
are ancestors of HEAD.

**Step 3.2**
Record: No Fixes: tag. Not applicable. The bug was introduced with the
8922D MLO BB programming and the later entity-conf helper, both already
in this tree.

**Step 3.3**
Record: Recent `rtw8922d.c` history is more 8922D bring-up (power, TX
shape, EMLSR, thermal). `git log --grep="CCK rate circuit" --
drivers/net/wireless/realtek/rtw89/` is empty, so this fix is not
already in the tree. The change is standalone relative to that history.
It was submitted as 10/14, but the hunk context matches this tree
without the other series patches.

**Step 3.4**
Record: Ping-Ke Shih is the rtw89 maintainer and the author of the
original 8922D BB init. Recent commits on `rtw8922d.c` are his ongoing
8922D work.

**Step 3.5**
Record: No prerequisite commit is named. `rtw89_entity_get_conf()`,
`MLO_0_PLUS_2_1RF`, and `B_SYS_DBCC_24G_BAND_SEL_BE4` already exist. The
patch can apply on its own. Series base `81510c3d6f21` is in the object
store but is not an ancestor of HEAD; that does not block this hunk,
because the pre-change lines are already present.

## Phase 4: Mailing list

**Step 4.1**
Record:
https://lore.kernel.org/all/20260902052958.50371-11-pkshih@realtek.com/
(Wed, 2 Sep 2026). Cover:
https://lore.kernel.org/all/20260902052958.50371-1-pkshih@realtek.com/.
v2 of a 14-patch rtw-next series. v2 note only corrects a USB/PCI PID on
patch 1 (`0x892D` to `0x895D`). No NAK, no review comment, and no stable
nomination on this patch. Cover letter puts patches 4–10, including this
one, under “update hardware settings according to internal development.”

**Step 4.2**
Record: To linux-wireless; Cc Realtek developers (owen.hsiao, echuang,
henchy.chen, phhuang, kevin_yang). No separate maintainer Ack beyond the
author’s own sign-off. `b4 dig` was not used because this tree has no
commit SHA for the fix.

**Step 4.3**
Record: No bugzilla, syzbot, or user report. Severity is from the code,
not from a reporter.

**Step 4.4**
Record: Sibling patches are capability tweaks, RFSI wrapper updates,
scan IQK bypass, and P2P device support. This patch does not depend on
them. Patches 11–14 are new P2P/interface behavior and are not part of
this backport.

**Step 4.5**
Record: No stable-list discussion found. The lore linux-wireless search
URL returned 403, so a second inbox search was not completed. The all-
lore thread itself has no stable discussion.

## Phase 5: Code semantics

**Step 5.1**
Record: `rtw8922d_ctrl_mlo()`, `rtw89_entity_recalc_mlo_dbcc_mode()`.

**Step 5.2**
Record: `rtw8922d_ctrl_mlo()` is static. Callers in this file:
- `rtw8922d_bb_sethw()` during BB init (`chip->ops->bb_sethw`)
- `rtw8922d_post_set_channel_bb()` from `rtw8922d_set_channel_help()` on
  the way out of a channel change, only if `dbcc_en` (true for this BE
  chip)
`rtw89_set_channel()` calls `rtw89_entity_recalc()` then programs both
PHYs. `rtw89_chip_rfk_channel()` can `rtw89_entity_force_hw(phy_idx)`
and then `rtw89_set_channel()`. Forcing PHY1 selects `MLO_0_PLUS_2_1RF`.

**Step 5.3**
Record: `rtw8922d_ctrl_mlo()` writes EMLSR switch registers, optionally
digital power compensation, then `B_SYS_DBCC_24G_BAND_SEL_BE4` (bit 1 of
`R_SYS_DBCC_BE4`) and the ELMSR enable masks.

**Step 5.4**
Record: Reachable from userspace. Association, scan, and channel context
changes call `rtw89_set_channel()`. A normal single link uses link index
0 and becomes `MLO_2_PLUS_0_1RF` (PHY0, already correct). 0+2 is
selected when only link instance 1 is active, or when RFK temporarily
forces PHY1. Those are real MLO/DBCC paths on an 802.11be chip, not
debug-only code. Unprivileged users do not hit this directly; it follows
nl80211 connect/scan on that hardware.

**Step 5.5**
Record: 8922A’s `rtw8922a_ctrl_mlo()` has no
`B_SYS_DBCC_24G_BAND_SEL_BE4`. The shared-CCK mux is 8922D-specific. No
sibling copy of the same wrong select was found.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). The buggy lines are in `rtw8922d_ctrl_mlo()` at
`rtw8922d.c:2433-2443` and the `%d` debug line at `chan.c:530`. The bug
has been in this tree since the April 2026 commits above, which predate
Linux 7.3 (2026-10-18).

**Step 6.2**
Record: Clean apply with line offset. The pre-change statements match
the patch context. Lore’s copy sits ~40 lines lower because rtw-next had
moved; the statements are the same.

**Step 6.3**
Record: No earlier fix for this select is in the tree.

## Phase 7: Subsystem

**Step 7.1**
Record: `drivers/net/wireless` Realtek rtw89, chip RTL8922D (PCI IDs
`0x892D`, `0x882D`, `0x895D` in `rtw8922de.c`). Criticality: IMPORTANT
for owners of that 802.11be NIC, peripheral for everyone else.

**Step 7.2**
Record: Actively developed. The file’s recent history is still 8922D
bring-up, but the wrong select is in code that already shipped in 7.3,
not in code added after this branch.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. RTL8922D/8922DE only. Other rtw89 chips do not
use this mux. The debug format change is global to rtw89 but log-only.

**Step 8.2**
Record: Every channel program and BB init while `mlo_dbcc_mode` is 0+2,
and 1+1 when the 2.4 GHz assignment is wrong. 0+2 is the steady state
when only the second link is up, and a transient state when RFK forces
PHY1. Not an unprivileged memory-safety bug. Trigger is normal Wi-Fi use
on that mode, not a rare error path.

**Step 8.3**
Record: Failure mode is wrong RF/baseband routing for CCK, not an oops.
On 2.4 GHz in 0+2, 1/2/5.5/11 Mbps and the mandatory basic rates are
attached to PHY0 while `rtw89_get_active_phy_bitmap()` says only PHY1 is
active. That breaks CCK TX/RX on the link that is actually up. Severity:
HIGH for affected 8922D links, not CRITICAL (no panic, corruption, or
privilege boundary).

**Step 8.4**
Record: Benefit is high for 8922D 2.4 GHz operation in 0+2 and for 1+1
when both PHYs are 2.4 GHz. Risk is low: a one-bit PHY index and a
tighter boolean, no locking or API change. The common 1+1 split (5/6 GHz
on PHY0, 2.4 GHz on PHY1) does not change.

## Phase 9: Synthesis

**Step 9.1**
For: wrong PHY in a supported MLO mode; CCK is required on 2.4 GHz; code
is already in 7.3.6; patch is tiny, maintainer-written, and matches the
hardware rule; NULL-safe; applies cleanly; no dependency on the rest of
the 14-patch series.
Against: no user report or stable tag; cover letter calls patches 4–10
internal hardware-setting updates; the debug format change is not a bug
fix; 0+2 is not the single-link default (that path is already PHY0).
Unresolved: no independent Tested-by; could not confirm a mainline SHA
from this checkout (the change is not an ancestor of HEAD). That does
not change the technical defect in this tree.

**Step 9.2**
1. Obviously correct and tested? PASS. The 0+2 index matches
   `rtw89_get_active_phy_bitmap()`. Testing evidence is the maintainer’s
   sign-off only.
2. Fixes a real bug that affects users? PASS. Mis-programmed CCK mux on
   a shipping PCI Wi-Fi chip.
3. Important? PASS. Not a crash, but 2.4 GHz basic-rate TX/RX on the
   active PHY. “Oh, that’s not good” hardware programming, same bucket
   as a chip workaround.
4. Small and contained? PASS. About four lines of logic plus a debug
   format.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Identical pre-change code.

**Step 9.3**
Record: Not a new device ID, DT, or build fix. It is a hardware-
workaround-style correction of an existing driver’s register
programming.

**Step 9.4**
Backport it to this 7.3.6 tree. The 0+2 path programs the only CCK
circuit onto the PHY that the driver itself treats as inactive. The 1+1
adjustment only changes the both-on-2.4 GHz case, which the same rule
requires. Leave the rest of the 14-patch series (P2P enablement and the
other setting updates) out; this hunk stands alone.

Verification:
- [Phase 1] Parsed subject and tags from the provided commit; only Link
  and author Signed-off-by.
- [Phase 2] Read `rtw8922d_ctrl_mlo()` at lines 2414–2458 and the debug
  line at `chan.c:530`; diff matches the tree.
- [Phase 2] `rtw89_chan_get()` returns an embedded `chan`;
  `rtw89_entity_get_conf()` always assigns both `chans[]`.
- [Phase 2] `MLO_0_PLUS_2_1RF` active bitmap is `BIT(RTW89_PHY_1)`
  (`core.h:9177`).
- [Phase 3] `git blame`: `347fbc602795f9` and `2da590b9ccf52d`; both
  `git merge-base --is-ancestor` of HEAD (exit 0).
- [Phase 3] `git log --grep="CCK rate circuit" --
  drivers/net/wireless/realtek/rtw89/` empty.
- [Phase 4] Fetched lore patch and cover. Series is v2 10/14. No review
  comments on this patch. linux-wireless search URL returned 403.
- [Phase 5] Callers: `rtw8922d_bb_sethw`, `rtw8922d_post_set_channel_bb`
  via `rtw8922d_set_channel_help`; `rtw89_set_channel` and
  `rtw89_chip_rfk_channel` force PHY and recalc mode.
- [Phase 6] `git describe HEAD` = v7.3.6; Makefile `7.3.6`. Buggy code
  present. Series base `81510c3d6f21` is not an ancestor (exit 1).
- [Phase 6] `DBCC_LEGACY` has no assignment in `*.c` under rtw89.
- [Phase 7] PCI IDs `0x892D`, `0x882D`, `0x895D`; `chip_gen =
  RTW89_CHIP_BE`; `dbcc_en` set at init.
- [Phase 8] Default chandef is 2.4 GHz channel 1; CCK is 2.4 GHz-only
  per `core.c`.
- UNVERIFIED: mainline commit SHA after 7.3, and any user report of the
  failure. Neither is required to see the wrong PHY index in this tree.

**YES**

 drivers/net/wireless/realtek/rtw89/chan.c     | 2 +-
 drivers/net/wireless/realtek/rtw89/rtw8922d.c | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/chan.c b/drivers/net/wireless/realtek/rtw89/chan.c
index 6f11335b49687..99b52ca05fe2a 100644
--- a/drivers/net/wireless/realtek/rtw89/chan.c
+++ b/drivers/net/wireless/realtek/rtw89/chan.c
@@ -527,7 +527,7 @@ static void rtw89_entity_recalc_mlo_dbcc_mode(struct rtw89_dev *rtwdev)
 	mode = rtw89_entity_sel_mlo_dbcc_mode(rtwdev, active_hws);
 	rtwdev->mlo_dbcc_mode = mode;
 
-	rtw89_debug(rtwdev, RTW89_DBG_STATE, "recalc mlo dbcc mode to %d\n", mode);
+	rtw89_debug(rtwdev, RTW89_DBG_STATE, "recalc mlo dbcc mode to 0x%x\n", mode);
 }
 
 static void rtw89_entity_recalc_mgnt_roles(struct rtw89_dev *rtwdev)
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922d.c b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
index bf3a7ce6f95f8..5480e342e8acc 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922d.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
@@ -2432,14 +2432,15 @@ static int rtw8922d_ctrl_mlo(struct rtw89_dev *rtwdev, enum rtw89_mlo_dbcc_mode
 		rtw89_write32_mask(rtwdev, reg1, B_BBWRAP_ELMSR_EN_BE4, 0);
 	} else if (mode == MLO_0_PLUS_2_1RF) {
 		rtw89_phy_write32_mask(rtwdev, R_SYS_DBCC_BE4,
-				       B_SYS_DBCC_24G_BAND_SEL_BE4, RTW89_PHY_0);
+				       B_SYS_DBCC_24G_BAND_SEL_BE4, RTW89_PHY_1);
 		rtw89_write32_mask(rtwdev, reg0, B_BBWRAP_ELMSR_EN_BE4, 0);
 		rtw89_write32_mask(rtwdev, reg1, B_BBWRAP_ELMSR_EN_BE4, 0);
 	} else if ((mode == MLO_1_PLUS_1_1RF) || (mode == DBCC_LEGACY)) {
 		struct rtw89_entity_conf conf;
 
 		rtw89_entity_get_conf(rtwdev, &conf);
-		cck_phy_idx = conf.chans[1]->band_type == RTW89_BAND_2G ?
+		cck_phy_idx = conf.chans[0]->band_type != RTW89_BAND_2G &&
+			      conf.chans[1]->band_type == RTW89_BAND_2G ?
 			      RTW89_PHY_1 : RTW89_PHY_0;
 
 		rtw89_phy_write32_mask(rtwdev, R_SYS_DBCC_BE4,
-- 
2.53.0

