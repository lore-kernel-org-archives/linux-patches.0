Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873288;
	b=VeLyN6CjQn04aCulb3QCvOXxBEeCpaS4r99++ZL5vf1W6Pp0HWEU6IrA3VZGo91SyehM
	 USwSsKbSeUecWkjtAc21Is1LCG78h2ZJFU6g48tIIhXD0WaW2qM4N/7D2cpj5JZq2/H/O
	 7LXblzAB+oiL5Mq3NJOeIbmGtO7l8+gWjsA5OOVI2e9xfO/GNBht4mt0QF7ZaUGg3GSNp
	 okq4Y5i15/MhiNH50CWPkBM0LayWF2T6W33hXp5do+RbQ3uKzxj6xmXpUCb1Wb8HOOF9R
	 jzl+lvknTjnieC8BOg0Ko+ODBg7Ny7/+3LClMEGTP/F6o2xtS486W+IO6XZxtP9zKvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=l6dPe3RR6aDrU3hBos/XJ38C10DiKCqtOkSjruRb8jk=;
	b=by178ttUNDN1tx9d0YdiVmgpDEf28+0N8z7x94v0fgud7xkFP1ID/XuTobgCi9S+axtF
	 wG1LKd0HMmK7oV/5o3YCFJDh3rY2EhxaYqarTFcXY+KpQZdXLT6j6JMQvZDI81+JSwuJ7
	 AbfJG3khG2lT278Y2VsMFA4yTbAzq/czEMFjxGn1MES7V1ceHYcXSF8ebHeheXmnWivsN
	 cHuMPIfvGMbuiE1YyKYv0eJtNQnvSHVzkdXMJ5tQBEUnf/Sui+LKMNgAl10Jju8hJf+wx
	 lH2NjpJdf4gu8jBsb+TJV0ukU4TLrdaICanSg4755SHQr5zo+ZQbOlODEMBzQS195Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDTFrVwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5BB606A6AD;
	Mon, 21 Dec 2026 17:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDTFrVwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12A761F00AEA;
	Mon, 21 Dec 2026 17:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873288;
	bh=l6dPe3RR6aDrU3hBos/XJ38C10DiKCqtOkSjruRb8jk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bDTFrVwTR5il6lmTWkGhO7rFUV1GEZ1NDwRMpxmEsERdlKzaOgbSzK2VBx+z+36Wn
	 JMU++VoMoMZz+cDhiDvQ94kAEIry2uhonVIhhc3bJcKnV+Yx8wMv2CM/nBK34TB+gd
	 GzAMmd6nn9V8YC8E+X9l27+MfU8Dwi2DbaJLOgPJogzCTo5pxeGe8pXMopedUUsVnY
	 yXBkYFrD2wcD7hvekf7NDSvR4l5Cj2rS/hjNuYjfO/AxD65UqSX3k2T6yEVualfku4
	 pssdMs7rbwuHBloGqrY1i8DgI2Bk/ZksTCp7sUQyTOsNmlHFI8r9W+CIUHq8vdd4zK
	 32uYnMflrrniA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: nl80211: defer AP beacon regulatory check to start_ap
Date: Mon, 21 Dec 2026 11:49:24 -0500
Message-ID: <20261221171316.1184659-49-sashal@kernel.org>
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

From: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>

[ Upstream commit 4b7ad021a981c2e1c6b7b65ab8f03d24a7173042 ]

Defer the cfg80211_reg_can_beacon_relax() check
from __nl80211_set_channel() for AP and P2P-GO.

At __nl80211_set_channel() stage AP type is not fully known
before start_ap, so this early check incorrectly rejects valid
VLP AP bring-up. start_ap has the required AP context and already
performs the regulatory validation, so start checking after start_ap.

This way, VLP APs can be brought up. Also handle the CSA scenario by
running regulatory beaconing validation during channel switch and
preserving/updating AP reg_power across CSA completion.

Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Link: https://patch.msgid.link/20260921224731.67fbc8a28a2c.I5633284cb4c82ffb4e4e32e6f2dcc9a71fd5b06a@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: wifi: nl80211: defer AP beacon regulatory check to start_ap
(upstream 4b7ad021a981c, v7.4-rc1)

**Local tree:** v7.3.6 (`git describe HEAD`, Makefile 7.3.6). The commit
is not in HEAD.

### Phase 1: Commit message forensics
- **1.1 Subject:** the subsystem is `wifi: nl80211`. The verb is
  "defer". The stated intent is to move the AP/P2P-GO regulatory
  beaconing check out of SET_CHANNEL so that valid VLP APs can start.
- **1.2 Tags:**
  - Author: Pagadala Yesu Anjaneyulu (Intel).
  - Reviewed-by: Johannes Berg, the wireless maintainer.
  - SoB: Miri Korenblit (iwlwifi maintainer) and Johannes Berg.
  - Link: a patch.msgid.link URL.
  - No Fixes:, no Reported-by:, no Cc: stable. The missing tags are
    expected for this review and carry no weight.
- **1.3 Body:** `__nl80211_set_channel()` checks regulatory without
  knowing the AP's 6 GHz power type, so it "incorrectly rejects valid
  VLP AP bring-up". The commit also fixes the CSA path and keeps the
  AP's `reg_power` across CSA completion.
- **1.4 Hidden fix?** This is an explicit functional bug fix. A feature
  that exists in the tree (VLP AP permission) is rejected or broken on
  three paths.

### Phase 2: Diff analysis
- **2.1 Scope:** 4 files, +39/−12.
  - `cfg80211.h`: two enum fields added to `wdev->links[].ap`.
  - `ap.c`: the whole `ap` struct is memset on stop.
  - `nl80211.c`: changes in `__nl80211_set_channel`, `nl80211_start_ap`,
    `nl80211_set_beacon`, `nl80211_channel_switch` and
    `cfg80211_ch_switch_notify`.
  - `reg.c`: `reg_wdev_chan_valid` changed.
  - The change is contained within cfg80211.
- **2.2 Hunk by hunk:**
  - **set_channel:**
    - Before: an AP that has not started was checked with `reg_power`
      UNSET. On a channel marked NO_IR but with ALLOW_6GHZ_VLP_AP, the
      check fails and returns -EINVAL.
    - After: an AP that has not started only records `preset_chandef`. A
      running AP doing a width change is checked with its stored
      `reg_power`.
  - **start_ap and set_beacon:** after a successful driver call, the
    computed `reg_power` is stored.
  - **channel_switch:** checks with the power type taken from
    `beacon_after` instead of UNSET, then stores it in `csa_reg_power`.
  - **ch_switch_notify:** commits `csa_reg_power` into `reg_power`.
  - **reg_wdev_chan_valid:**
    - Before: a running VLP AP was rechecked without its power type, so
      it failed, and `reg_leave_invalid_chans_wk()` →
      `cfg80211_leave_locked()` tore it down.
    - After: the stored `reg_power` is used.
- **2.3 Bug category:** a logic/correctness bug in regulatory
  validation. The power type that the VLP permission depends on was not
  passed on three paths (set_channel, CSA, and the recheck after a
  regulatory change).
- **2.4 Fix quality:** `cfg80211_reg_check_beaconing()` (`chan.c`) uses
  `reg_power` only to add `IEEE80211_CHAN_ALLOW_6GHZ_VLP_AP` as a
  permitting flag. So when the power type is UNSET, the behaviour is the
  same as the old `cfg80211_reg_can_beacon_relax()`.
  - Mesh and IBSS CSA: `beacon_after` is zeroed (`memset(&params…)`),
    and `cfg80211_get_6ghz_power_type(NULL, 0)` returns UNSET.
  - The check removed for an AP that has not started still runs:
    `nl80211_start_ap` already validates `params->chandef` (local line
    7373) on every route, including the preset and
    `nl80211_get_ap_channel`.
  - No driver or mac80211 code reads `preset_chandef` (`git grep` was
    empty).
  - Regression risk is low.

### Phase 3: Git history
- **3.1 Blame:** the set_channel and CSA checks come from 923b352f19d9
  (2015) and 7b0a0e3c3a88 (2022). The bug itself appeared with
  c1d8bd8d777d5 "add regulatory flag to allow VLP AP operation" (v6.11).
  That commit added `reg_power` to the start_ap and set_beacon checks
  but missed set_channel, CSA and `reg_wdev_chan_valid`. iwlwifi has set
  the flag since a9056a3716c5f (v6.11). Both are in 7.3.
- **3.2 Fixes:** none to follow.
- **3.3 Series:** this is patch 1/2. Patch 2/2 (e01f1c70e47ec, which
  rejects color changes that alter the power type) is hardening that
  depends on this one, not the other way round, so this patch stands
  alone.
- **3.4 Author:** an Intel developer with several cfg80211 6 GHz power-
  type commits.
- **3.5 Dependencies:** none. Every helper it uses exists in 7.3:
  `cfg80211_beaconing_check_config`, `cfg80211_get_6ghz_power_type` in
  `core.h`, and the `permit_npca` context.

### Phase 4: Mailing list
- **4.1** `b4 dig`: single version, "[PATCH wireless-next 1/2]",
  2026-09-21. The thread mbox holds only the two patches, with no
  replies, NAKs or stable discussion.
- **4.2** Johannes Berg reviewed and applied it.
- **4.3** There is no bug-report link.
- **4.4** The series context is covered in 3.3.
- **4.5** A lore search shows only a pull-request shortlog, with no
  stable discussion.
- It was sent to wireless-next rather than wireless, so the maintainer
  did not treat it as urgent.

### Phase 5: Semantic analysis
- `__nl80211_set_channel` is reached from NL80211_CMD_SET_CHANNEL and
  from SET_WIPHY with a frequency (local lines 4215 and 4375/4380). Both
  are userspace netlink calls that hostapd uses.
- `reg_wdev_chan_valid` is reached via `reg_check_channels()`. That runs
  from `reg_process_hint`, `reg_process_self_managed_hints` (iwlwifi
  LAR/MCC updates), `update_all_wiphy_regulatory`, indoor hints and
  `regulatory_set_wiphy_regd_sync`. So any regulatory update would tear
  down a running VLP AP.
- Fullmac drivers calling `ch_switch_notify` without nl80211 CSA end up
  with `reg_power` = UNSET, which is identical to the old behaviour.

### Phase 6: Local tree
- **6.1** All the buggy code is present in v7.3.6.
- **6.2** `git apply --check` applies cleanly (offsets only). A targeted
  `make W=1 net/wireless/` with CFG80211, MAC80211 and REG_RELAX_NO_IR
  enabled built `nl80211.o`, `reg.o` and `ap.o` with no warnings or
  errors. The scratch worktree was removed afterwards.
- **6.3** No equivalent fix is in the tree: there is no `reg_power` in
  `wireless_dev`.

### Phase 7: Subsystem
cfg80211 / nl80211, an IMPORTANT subsystem under active development. The
affected users are 6 GHz VLP AP or P2P-GO setups. In-tree, only iwlwifi
sets `ALLOW_6GHZ_VLP_AP`, along with any regdomain carrying
`NL80211_RRF_ALLOW_6GHZ_VLP_AP`.

### Phase 8: Impact and risk
- **8.1 Who is affected:** driver/config-specific (6 GHz VLP AP on
  iwlwifi-class hardware).
- **8.2 Trigger:** normal operation, with no race involved.
  - hostapd sets the channel before START_AP, so the AP cannot start.
    That hostapd does this is the author's claim; I did not check it
    against hostapd source.
  - Any regulatory update kicks off the running VLP AP and all its
    clients.
  - CSA to a VLP channel is rejected.
- **8.3 Severity:** MEDIUM. A supported mode does not work, or is torn
  down. There is no crash, corruption or security impact.
- **8.4 Benefit vs risk:**
  - Benefit is moderate: it makes an existing, advertised feature
    usable.
  - Risk is low: the patch either adds the VLP permission when the AP
    advertises VLP, or defers an existing check to START_AP. For
    everyone else the behaviour is unchanged.
  - The struct layout change is internal to the kernel.

### Phase 9: Synthesis
- **For:**
  - A real functional bug present since v6.11, with three concrete
    failure paths.
  - Small and maintainer-reviewed.
  - Applies cleanly and builds.
  - About two months in mainline with no follow-up fixes found (`git log
    4b7ad021a981c..origin/master` over the touched files).
  - Behaviour is unchanged when no VLP power type is set.
- **Against:**
  - Not a crash or security fix; the affected user base is niche.
  - Routed through -next.
  - Adds two struct fields.
  - SET_CHANNEL on an AP that has not started now reports regulatory
    errors at START_AP instead.
- **Stable rules:**
  1. Correct and tested: PASS (traced the logic against chan.c; build
     OK).
  2. Fixes a real bug: PASS.
  3. Important issue: PASS at medium severity (a supported AP mode is
     unusable or torn down; comparable to hardware-enablement fixes).
  4. Small: PASS (+39/−12).
  5. No new feature or API: PASS (the fields are internal; there is no
     uAPI change).
  6. Applies to the local tree: PASS.
- **Exception category:** none strictly. It is close to a hardware-
  enablement fix.

### Verification
- [Phase 1] Read the full upstream commit 4b7ad021a981c with `git show`.
  Tags confirmed as listed; it first appears in v7.4-rc1.
- [Phase 2] Read `cfg80211_reg_check_beaconing()` and
  `_cfg80211_reg_can_beacon()` in `chan.c`: `reg_power` only adds a
  permitting flag.
- [Phase 2] Confirmed that `cfg80211_reg_can_beacon_relax()` equals the
  new config with `reg_power` = 0.
- [Phase 2] Confirmed that `cfg80211_get_6ghz_power_type()` handles
  NULL/0 safely and that CSA `params` is memset.
- [Phase 2] Confirmed that `start_ap` checks regulatory on all chandef
  sources (local line 7373).
- [Phase 3] `git blame`: the checks date from 2015/2022. `git describe
  --contains`: c1d8bd8d777d5 and a9056a3716c5f are v6.11-era and in the
  tree.
- [Phase 3] `git log v7.3..4b7ad021a981c` and
  `4b7ad021a981c..origin/master`: no prerequisites and no follow-up
  "Fixes:" commits.
- [Phase 4] `b4 dig -a`: single revision, 1/2 of wireless-next. `b4 dig
  -m`: no replies. `lei` lore search: no stable discussion.
- [Phase 5] Traced the callers of `__nl80211_set_channel`,
  `reg_wdev_chan_valid` and `cfg80211_ch_switch_notify`. Confirmed
  `reg_leave_invalid_chans_wk` → `cfg80211_leave_locked`.
- [Phase 6] `git apply --check`: clean. Targeted W=1 build of
  `net/wireless`: OK. `git grep preset_chandef` in drivers and mac80211:
  no users.
- UNVERIFIED: hostapd's exact sequence of issuing SET_WIPHY/SET_CHANNEL
  before START_AP (no hostapd source here; this relies on the author's
  statement).
- UNVERIFIED: how many real users run 6 GHz VLP AP on 7.3.

The fix makes an existing VLP AP feature work as designed. It is small,
reviewed by the maintainer, applies and builds cleanly on 7.3.6, and
only relaxes or defers checks in ways that leave non-VLP behaviour
unchanged.

**YES**

 include/net/cfg80211.h |  2 ++
 net/wireless/ap.c      |  7 +++----
 net/wireless/nl80211.c | 33 +++++++++++++++++++++++++++------
 net/wireless/reg.c     |  9 +++++++--
 4 files changed, 39 insertions(+), 12 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 0be755acb79d0..9aa818492c557 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -7356,6 +7356,8 @@ struct wireless_dev {
 		union {
 			struct {
 				unsigned int beacon_interval;
+				enum ieee80211_ap_reg_power reg_power;
+				enum ieee80211_ap_reg_power csa_reg_power;
 				struct cfg80211_chan_def chandef;
 			} ap;
 			struct {
diff --git a/net/wireless/ap.c b/net/wireless/ap.c
index 9a9a870806f50..fa5441987a903 100644
--- a/net/wireless/ap.c
+++ b/net/wireless/ap.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Parts of this file are
- * Copyright (C) 2022-2023 Intel Corporation
+ * Copyright (C) 2022-2023, 2026 Intel Corporation
  */
 #include <linux/ieee80211.h>
 #include <linux/export.h>
@@ -33,9 +33,8 @@ static int ___cfg80211_stop_ap(struct cfg80211_registered_device *rdev,
 	err = rdev_stop_ap(rdev, dev, link_id);
 	if (!err) {
 		wdev->conn_owner_nlportid = 0;
-		wdev->links[link_id].ap.beacon_interval = 0;
-		memset(&wdev->links[link_id].ap.chandef, 0,
-		       sizeof(wdev->links[link_id].ap.chandef));
+		memset(&wdev->links[link_id].ap, 0,
+		       sizeof(wdev->links[link_id].ap));
 		wdev->u.ap.ssid_len = 0;
 		rdev_set_qos_map(rdev, dev, NULL);
 		if (notify)
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index d0c3a5eac9d15..258580298a283 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -4140,12 +4140,17 @@ static int __nl80211_set_channel(struct cfg80211_registered_device *rdev,
 	switch (iftype) {
 	case NL80211_IFTYPE_AP:
 	case NL80211_IFTYPE_P2P_GO:
-		if (!cfg80211_reg_can_beacon_relax(&rdev->wiphy, &chandef,
-						   iftype))
-			return -EINVAL;
 		if (wdev->links[link_id].ap.beacon_interval) {
 			struct ieee80211_channel *cur_chan;
-
+			struct cfg80211_beaconing_check_config config = {
+				.iftype = iftype,
+				.reg_power = wdev->links[link_id].ap.reg_power,
+				.relax = true,
+			};
+
+			if (!cfg80211_reg_check_beaconing(&rdev->wiphy,
+							  &chandef, &config))
+				return -EINVAL;
 			if (!dev || !rdev->ops->set_ap_chanwidth ||
 			    !(rdev->wiphy.features &
 			      NL80211_FEATURE_AP_MODE_CHAN_WIDTH_CHANGE))
@@ -7372,6 +7377,7 @@ static int nl80211_start_ap(struct sk_buff *skb, struct genl_info *info)
 					     params->beacon.tail_len, 0);
 	if (!cfg80211_reg_check_beaconing(&rdev->wiphy, &params->chandef,
 					  &beacon_check)) {
+		GENL_SET_ERR_MSG(info, "Channel rejected by regulatory");
 		err = -EINVAL;
 		goto out;
 	}
@@ -7486,6 +7492,7 @@ static int nl80211_start_ap(struct sk_buff *skb, struct genl_info *info)
 	err = rdev_start_ap(rdev, dev, params);
 	if (!err) {
 		wdev->links[link_id].ap.beacon_interval = params->beacon_interval;
+		wdev->links[link_id].ap.reg_power = beacon_check.reg_power;
 		wdev->links[link_id].ap.chandef = params->chandef;
 		wdev->u.ap.ssid_len = params->ssid_len;
 		memcpy(wdev->u.ap.ssid, params->ssid,
@@ -7578,6 +7585,8 @@ static int nl80211_set_beacon(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	err = rdev_change_beacon(rdev, dev, params);
+	if (!err)
+		wdev->links[link_id].ap.reg_power = beacon_check.reg_power;
 
 out:
 	kfree(params->beacon.mbssid_ies);
@@ -12252,6 +12261,7 @@ static int nl80211_parse_counter_offsets(struct cfg80211_registered_device *rdev
 static int nl80211_channel_switch(struct sk_buff *skb, struct genl_info *info)
 {
 	struct cfg80211_registered_device *rdev = info->user_ptr[0];
+	struct cfg80211_beaconing_check_config beacon_check = {};
 	unsigned int link_id = nl80211_link_id(info->attrs);
 	struct net_device *dev = info->user_ptr[1];
 	struct wireless_dev *wdev = dev->ieee80211_ptr;
@@ -12376,8 +12386,13 @@ static int nl80211_channel_switch(struct sk_buff *skb, struct genl_info *info)
 		goto free;
 
 skip_beacons:
-	if (!cfg80211_reg_can_beacon_relax(&rdev->wiphy, &params.chandef,
-					   wdev->iftype)) {
+	beacon_check.iftype = wdev->iftype;
+	beacon_check.relax = true;
+	beacon_check.reg_power =
+		cfg80211_get_6ghz_power_type(params.beacon_after.tail,
+					     params.beacon_after.tail_len, 0);
+	if (!cfg80211_reg_check_beaconing(&rdev->wiphy, &params.chandef,
+					  &beacon_check)) {
 		err = -EINVAL;
 		goto free;
 	}
@@ -12413,6 +12428,10 @@ static int nl80211_channel_switch(struct sk_buff *skb, struct genl_info *info)
 	params.link_id = link_id;
 	err = rdev_channel_switch(rdev, dev, &params);
 
+	if (!err && (wdev->iftype == NL80211_IFTYPE_AP ||
+		     wdev->iftype == NL80211_IFTYPE_P2P_GO))
+		wdev->links[link_id].ap.csa_reg_power = beacon_check.reg_power;
+
 free:
 	kfree(params.beacon_after.mbssid_ies);
 	kfree(params.beacon_csa.mbssid_ies);
@@ -22654,6 +22673,8 @@ void cfg80211_ch_switch_notify(struct net_device *dev,
 	case NL80211_IFTYPE_AP:
 	case NL80211_IFTYPE_P2P_GO:
 		wdev->links[link_id].ap.chandef = *chandef;
+		wdev->links[link_id].ap.reg_power =
+			wdev->links[link_id].ap.csa_reg_power;
 		break;
 	case NL80211_IFTYPE_ADHOC:
 		wdev->u.ibss.chandef = *chandef;
diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 903e88297ce25..96d63898af798 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -2370,6 +2370,10 @@ static bool reg_wdev_chan_valid(struct wiphy *wiphy, struct wireless_dev *wdev)
 	}
 
 	for (link = 0; link < ARRAY_SIZE(wdev->links); link++) {
+		struct cfg80211_beaconing_check_config config = {
+			.iftype = iftype,
+			.relax = true,
+		};
 		struct ieee80211_channel *chan;
 
 		if (!wdev->valid_links && link > 0)
@@ -2382,6 +2386,7 @@ static bool reg_wdev_chan_valid(struct wiphy *wiphy, struct wireless_dev *wdev)
 			if (!wdev->links[link].ap.beacon_interval)
 				continue;
 			chandef = wdev->links[link].ap.chandef;
+			config.reg_power = wdev->links[link].ap.reg_power;
 			break;
 		case NL80211_IFTYPE_MESH_POINT:
 			if (!wdev->u.mesh.beacon_interval)
@@ -2435,8 +2440,8 @@ static bool reg_wdev_chan_valid(struct wiphy *wiphy, struct wireless_dev *wdev)
 		case NL80211_IFTYPE_P2P_GO:
 		case NL80211_IFTYPE_ADHOC:
 		case NL80211_IFTYPE_MESH_POINT:
-			ret = cfg80211_reg_can_beacon_relax(wiphy, &chandef,
-							    iftype);
+			ret = cfg80211_reg_check_beaconing(wiphy, &chandef,
+							   &config);
 			if (!ret)
 				return ret;
 			break;
-- 
2.53.0

