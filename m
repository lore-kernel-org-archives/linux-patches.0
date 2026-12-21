Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873505;
	b=xVjDDdC/DHEVb2xqo27gC/GQsWgIiaPt3YzpkiafnOVUWn9w1ySykfkDF3GpNDXQkfq9
	 Q4OJ7hGBPq9izKf7l1GYYHHnZjfLzV9KOmgJJcSqCMC7MFWn2SJCEiP2CidZ7S+86mwlG
	 pss0jB/Yz00veJsQTYC9FsWneALv0dGmeaoIincvl29RuCClZscbNniRqzBRcP/2TzGVT
	 IV0gY2KUN21VrsNI6+L0MzVUj0htzUpfUiRu1HfnRxyys7NWaeZ7l/PSQ94guRGFkrU+K
	 jzaNtd20fo4guyADibPi+6IC1sPUMsXRc++kX5YiwxMkKircpc7DwYmuQka7dLFt6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=zKHkY5wIZgI2ZGj69hegJ0b64PUUzmtfB5fW5iIPoEI=;
	b=dUqD1qNBn8zmuxw01D00rjNRNc3X0ExSpdLDeySeWvjaHPx5Z7ZcVvHn2u9cHdqzgFT0
	 ci9tbx16GuagKaNOqDzyB821qANcrh0wj4xzaE/YzQoLFyFvwYNjIcZYHhx88qlBEfoqx
	 y8CP0wlpSOTVBA5WScS7h/TNkJa9cpQWu8/3VOSuTvtC7hhIzLjFwtcnc31k2NIQA/qj4
	 SQwPSK0Bk9iFFxq6vVvgR77x2uvCqn0X0vGsFD/sht57MrpHuFM+jOfaXflBqv64D6UH4
	 Do6kTr3shp59hU3XxgWX+vKvxym/5NEg8f0OKw+b91mZiUP8g46z5vUfGUZ9f9jpKPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gVLjV/fG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAC760894E9;
	Mon, 21 Dec 2026 17:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVLjV/fG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3574E1F000DA;
	Mon, 21 Dec 2026 17:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873505;
	bh=zKHkY5wIZgI2ZGj69hegJ0b64PUUzmtfB5fW5iIPoEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gVLjV/fG7oB/I2kTYWF7d0pFfjyCHrCveaVR/8sN8QknCCxzGP4SlgHJjdYI0rCgl
	 p0HbJrF2ZeZ2jrsNT32bw0fNz+cD/ej6R73pSVbueuzvF08jSzAvMWBQLErx7YmBq0
	 +m/J0vDE8Wd03EwjiRL1kcVECibhnvraPYDv5/cWX4M6KrExqajj8WK29AUEqrbm/u
	 bWJc2c8PLIYkKUsUnCcv2/lVWMhpKDJslyV+RDlt9I9BxJx5jq8Lm57jb81keGNxE9
	 M9rfzv0vhFv3fSSeYy31iimfkAyn2LKAMmi/5LgoIpZHyWE3NC0Dcj2GdkFuvz27tL
	 AZoSy4Onw7w3g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ching-Te Ku <ku920601@realtek.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: coex: fix BT scoreboard update for non-C2H paths
Date: Mon, 21 Dec 2026 11:51:21 -0500
Message-ID: <20261221171316.1184659-166-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Ching-Te Ku <ku920601@realtek.com>

[ Upstream commit d6c34b67ad5c16159037ee0a7cbde814af7e0275 ]

The scoreboard update function was changed to always read from
scbd_c2h, which is populated only by BTF_EVNT_BT_SCBD C2H events from
the BT firmware. This caused two problems.

First, calling _update_bt_scbd at the NTFY_INIT notification with
scbd_c2h still zero would set bt->enable.now to 0, overwriting the
bt-on assumption that _ntfy_init_coex establishes for all chips. Remove
the NTFY_INIT call to preserve that default.

Second, chips whose BT firmware does not send BTF_EVNT_BT_SCBD events
have scbd_c2h stuck at zero indefinitely, making scoreboard updates
non-functional. Restore a hardware register read path by adding
_read_scbd() and an is_c2h flag to _update_bt_scbd. The
NTFY_RADIO_STATE path passes is_c2h=false to read the hardware
scoreboard register directly, ensuring correct BT state even without
C2H support. Pass BTC_ALL_BT so both BT devices are refreshed on
dual-BT chips.

Signed-off-by: Ching-Te Ku <ku920601@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260923071354.50864-5-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: **YES** for 7.3.6. This is a small fix for a coexistence
regression that v7.3 introduced. It applies cleanly and needs nothing
else first.

One process note first: a stray `git apply` in one of my commands wrote
the fix into the linux-cve worktree's `coex.c`. Its patch-id matched
d6c34b67ad5c exactly, and I restored the file with `git checkout`.
Tracked files in that worktree are clean again.

## Phase 1: Commit message forensics
- **1.1** Record: [wifi: rtw89: coex] [fix] the BT scoreboard update
  gets its value only from C2H events. This breaks the init and radio-
  state paths.
- **1.2** Record: Signed-off-by Ching-Te Ku (Realtek coex developer) and
  Ping-Ke Shih (rtw89 maintainer). Link:
  patch.msgid.link/20260923071354.50864-5-pkshih@realtek.com. There is
  no Reported-by, Tested-by, Fixes: or Cc: stable tag.
- **1.3** Record: The message describes two bugs:
  - At NTFY_INIT, `scbd_c2h` is still 0, so the update sets
    `bt->enable.now = 0` and overwrites the "BT on" default.
  - On chips whose BT firmware does not send BTF_EVNT_BT_SCBD,
    `scbd_c2h` stays at 0, so scoreboard updates never work.

  The fix brings back a hardware register read (`_read_scbd`) for the
radio-state path and removes the INIT call.
- **1.4** Record: This is an explicit fix for a regression in the 7.3
  refactor.

## Phase 2: Diff analysis
- **2.1** Record: one file, `coex.c`, +21/-7. It adds `_read_scbd()`,
  gives `_update_bt_scbd()` an `is_c2h` argument, updates its 3 callers,
  and changes one condition in `_run_coex()`. Surgical.
- **2.2** Record:
  - Both C2H callers pass `true`, so their behaviour is unchanged.
  - `_run_coex` no longer calls the update at NTFY_INIT.
  - At NTFY_RADIO_STATE it now reads the hardware register
    (`chip->btc_sb.n[id].get`) for BTC_ALL_BT instead of the cached
    `scbd_c2h`.
  - The old code also passed `false`, which is 0 (BTC_BT_1ST), as the
    bid. The new code passes BTC_ALL_BT, which loops over both BT
    devices on dual-BT chips.
- **2.3** Record: Logic/regression fix. In 7.3, BT state comes from a
  stale or zero cache.
  - A zero value sets `bt0.enable.now = 0`.
  - `_run_coex` then takes `_action_bt_off()`, which does `_set_ant(...,
    BTC_ANT_WONLY)` and sets policy OFF_BT. The antenna goes to WiFi
    only and coex protection for an active BT link is dropped.
- **2.4** Record: The fix is obviously correct. It restores the v7.2
  behaviour, where `_update_bt_scbd` read the same register through
  `rtw89_mac_get_sb()`. Regression risk is low.

## Phase 3: Git history
- **3.1** Record (git blame):
  - The `val = bt->scbd_c2h` line comes from 36f90091ee57, "Update
    scoreboard related logic for dual Bluetooth" (+370/-201).
  - The NTFY_INIT/RADIO_STATE call comes from 04e91bb237a4.
  - Both are in v7.3 (`merge-base --is-ancestor`).
  - v7.2 read the hardware register (checked with `git show
    v7.2:...coex.c`).
- **3.2** Record: there is no Fixes: tag. The effective culprit is
  36f90091ee57, which is in this tree.
- **3.3** Record: this is patch 4/7 of "coex: update to support newer
  firmware especially RTL8852C". The other six patches are features or
  IO offload, and this fix does not depend on them.
- **3.4** Record: the author does most of the rtw89 coex work and is the
  author of the culprit commit. The patch came through the maintainer.
- **3.5** Record: it needs only `btc_sb.n[].get`, `rtw89_read32` and
  `BTC_ALL_BT`, all present in 7.3.6. `git apply --check` succeeds with
  offsets only, and after a test apply on a copy of the file all three
  call sites match the new signature.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig` found the [PATCH rtw-next 4/7] thread. The
  only reply is Ping-Ke's "7 patch(es) applied" note: no review
  comments, no NAKs, and no stable nomination.
- **4.2** Record: posted to linux-wireless and applied by the
  maintainer.
- **4.3** Record: b4 also pulled in a related lore thread, "BT connect
  state differs between scoreboard and bt_info on RTL8851B" (Maxim
  Skokov, 2026-09-15, kernel 7.3.0-rc1).
  - The reporter sees WiFi authentication timeouts while A2DP plays, and
    coex state flipping at NTFY_RADIO_STATE.
  - They note that scoreboard state lost at driver reload is never
    restored, because BT firmware only sends an update when something
    changes.
  - Ping-Ke replied "We found the problem recently" and attached a test
    patch; going by the thread, it is this fix.
  - The reporter confirmed that "the hardware read works". The remaining
    connect-bit flapping is a separate BT firmware question.
  - So the reporter does not show that this fix cured their symptom.
- **4.4** Record: the patch is standalone within its series.
- **4.5** Record: a lore subject search found no stable discussion. The
  only other hit is the net 7.4 pull.

## Phase 5: Code semantics
- **5.1** Record: functions touched are `_update_bt_scbd`, `_read_scbd`
  (new), `_run_coex`, `btc_fw_event` and `rtw89_btc_c2h_handle`.
- **5.2** Record: `rtw89_btc_ntfy_init` is called from `core.c:6695` on
  every core start (interface up or resume).
  `rtw89_btc_ntfy_radio_state` is called from `core.c` on start/stop and
  from `ps.c:139/158` on every LPS enter and leave, which is frequent.
- **5.3** Record: `_reset_btc_var(BTC_RESET_BTINFO)` memsets `bt0` when
  BT re-enables, which also zeroes `scbd_c2h`. The next radio-state run
  then reads 0 and marks BT off again.
- **5.4** Record: reached by normal WiFi operation (power save
  transitions, interface up) on any rtw89 chip, since all seven set
  `.scbd = 0x1`. No special privilege is needed.
- **5.5** Record: n/a.

## Phase 6: Local tree
- **6.1** Record: the tree is v7.3.6 and the buggy code is present
  (`coex.c:7841`, `8476`).
- **6.2** Record: applies cleanly with offsets. The only 7.3.y change to
  `coex.c` since v7.3 is 9c749a763bee0, which does not conflict.
- **6.3** Record: nothing equivalent is in the tree, and no upstream
  commit references d6c34b67ad5c as a fix-of-fix.

## Phase 7: Subsystem
- **7.1** Record: rtw89 WiFi driver. IMPORTANT: the RTL8852BE/CE, 8851BE
  and 8922AE WiFi+BT combo cards are common in laptops.
- **7.2** Record: coex code is actively developed and the 7.3 refactor
  was large.

## Phase 8: Impact and risk
- **8.1** Record: users of an rtw89 combo card with BT in use.
- **8.2** Record: triggered on every interface start and on power-save
  transitions while BT is on. Whether a given chip's BT firmware sends
  the scoreboard C2H changes how long the wrong state lasts.
- **8.3** Record: MEDIUM-HIGH functional regression. Coex treats active
  BT as off and puts the antenna in WiFi-only mode, giving BT audio
  dropouts and WiFi/BT interference. No crash and no data corruption.
- **8.4** Record: benefit is medium (fixes a coex regression on common
  hardware in this exact series). Risk is low (28 lines, restores a
  register read v7.2 already did).

## Phase 9: Synthesis
- **For:**
  - It fixes a 7.3-only regression that is present in this tree, and the
    mechanism can be checked by reading the code.
  - It is small, standalone, from the vendor, and applies cleanly.
  - It restores the v7.2 behaviour, and the tester confirmed the
    hardware read works.
- **Against:**
  - The failure is functional, not a crash.
  - There is no Tested-by showing a user symptom disappears.
  - It is one patch out of a feature series.
- **Unresolved:** I did not verify which chips' BT firmware never sends
  BTF_EVNT_BT_SCBD.
- **Stable rules checklist:**
  1. Obviously correct: PASS
  2. Real bug: PASS
  3. Important: PASS (a functional regression of BT/WiFi coexistence)
  4. Small: PASS
  5. No new features: PASS
  6. Applies: PASS
- **Exception category:** none.

## Verification
- [Phase 1] Read the commit message and tags. No Reported-by, Fixes: or
  stable tag.
- [Phase 2] Read the diff and confirmed `_action_bt_off()` sets
  BTC_ANT_WONLY when `bt0.enable.now == 0` (`coex.c:8509`).
- [Phase 3] `git blame`: the culprit lines are from 36f90091ee57 and
  04e91bb237a4, both ancestors of v7.3 and present here. v7.2's
  `_update_bt_scbd` used `_read_scbd()`.
- [Phase 3] The upstream fix is d6c34b67ad5c on origin/master
  (v7.4-rc4+). No follow-up commit references it.
- [Phase 4] `b4 dig`: found the series thread with no objections. A lei
  query found the RTL8851B report thread and the test patch exchange.
- [Phase 5] Callers: `core.c:6695` (init); `core.c:6718/6739` and
  `ps.c:139/158` (radio state). The `_reset_btc_var` memset zeroes
  `scbd_c2h`.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` succeeds. The
  patch-id of the test-applied diff matched the upstream commit, and the
  file was then restored.
- UNVERIFIED: which chips lack BT scoreboard C2H events, and whether a
  user-reported symptom goes away with this fix alone.

**YES**

 drivers/net/wireless/realtek/rtw89/coex.c | 28 +++++++++++++++++------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index 8962b46dfe91b..28c02be94df90 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -1001,7 +1001,7 @@ static void _run_coex(struct rtw89_dev *rtwdev,
 		      enum btc_reason_and_action reason);
 static void _write_scbd(struct rtw89_dev *rtwdev, u8 bid, u32 val, bool state);
 static u8 _sned_h2c_w2bscbd(struct rtw89_dev *rtwdev, bool force_exec, u8 bid);
-static void _update_bt_scbd(struct rtw89_dev *rtwdev, u8 bid);
+static void _update_bt_scbd(struct rtw89_dev *rtwdev, u8 bid, bool is_c2h);
 static const char *id_to_h2c(u32 id);
 
 static void _reset_h2c_macro(struct rtw89_btc *btc)
@@ -3613,7 +3613,7 @@ void btc_fw_event(struct rtw89_dev *rtwdev, u8 evt_id, void *data, u32 len)
 				    "[BTC], %s() bt%d:c2h->0x%08x, rb->0x%08x\n",
 				    __func__, i, bt->scbd_c2h, bt->scbd_rb);
 			bt->scbd_c2h = bt->scbd_rb;
-			_update_bt_scbd(rtwdev, i);
+			_update_bt_scbd(rtwdev, i, true);
 			btc->dm.scbd_b2w_update = false;
 		}
 	}
@@ -7819,7 +7819,21 @@ static void _update_bt_ctrl_lps(struct rtw89_dev *rtwdev)
 	}
 }
 
-static void _update_bt_scbd(struct rtw89_dev *rtwdev, u8 bid)
+static u32 _read_scbd(struct rtw89_dev *rtwdev, u8 id)
+{
+	const struct rtw89_chip_info *chip = rtwdev->chip;
+	u32 val;
+
+	if (!chip->scbd)
+		return 0;
+
+	val = rtw89_read32(rtwdev, chip->btc_sb.n[id].get);
+	rtw89_debug(rtwdev, RTW89_DBG_BTC,
+		    "[BTC], read scbd bt%d: 0x%08x\n", id, val);
+	return val;
+}
+
+static void _update_bt_scbd(struct rtw89_dev *rtwdev, u8 bid, bool is_c2h)
 {
 	struct rtw89_btc_bt_link_info *bt_2g, *bt_56g;
 	struct rtw89_btc *btc = &rtwdev->btc;
@@ -7852,7 +7866,7 @@ static void _update_bt_scbd(struct rtw89_dev *rtwdev, u8 bid)
 		if (!(rtwdev->chip->para_ver & BTC_FEAT_DUAL_BT) && id == BTC_BT_2ND)
 			break;
 
-		val = bt->scbd_c2h;
+		val = is_c2h ? bt->scbd_c2h : _read_scbd(rtwdev, id);
 
 		if (val == 0xffffffff) {
 			rtw89_debug(rtwdev, RTW89_DBG_BTC,
@@ -8488,8 +8502,8 @@ void _run_coex(struct rtw89_dev *rtwdev, enum btc_reason_and_action reason)
 
 	_update_run_ctrl_info(rtwdev);
 
-	if (reason == BTC_RSN_NTFY_INIT || reason == BTC_RSN_NTFY_RADIO_STATE)
-		_update_bt_scbd(rtwdev, false);
+	if (reason == BTC_RSN_NTFY_RADIO_STATE)
+		_update_bt_scbd(rtwdev, BTC_ALL_BT, false);
 
 	dm->freerun = false;
 	dm->cnt_dm[BTC_DCNT_RUN]++;
@@ -9829,7 +9843,7 @@ void rtw89_btc_c2h_handle(struct rtw89_dev *rtwdev, struct sk_buff *skb,
 		rtw89_debug(rtwdev, RTW89_DBG_BTC,
 			    "[BTC], handle C2H BT%d SCBD with data 0x%08x\n",
 			    bid, bt->scbd_c2h);
-		_update_bt_scbd(rtwdev, bid);
+		_update_bt_scbd(rtwdev, bid, true);
 		_run_coex(rtwdev, BTC_RSN_UPDATE_BT_SCBD);
 		break;
 	case BTF_EVNT_BT_PSD:
-- 
2.53.0

