Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874650;
	b=Vkt7Uo27zX4zqyEh7Mo5438b/d/PTZpg3FgWfGot20MQ7lS7Qqfbu3xhTtUaDXhFDGNh
	 zYr2F4WgfF0aKKUlgoghTZ42NJCc/0nH2CvEKSvLGKmfWF3XW75gZkQYovH56vIVX1NRX
	 yptqmsaMVoW4LuW8c5IEWAT9xW63DKWdg4UyQ4mJGy4Sw3AgXMpkcuNa4LuC9+YUC2N7F
	 nbqkmaSm8lUVwdumDd01h2ePofZeLsSqzV0ndttGIRNPEYrBJFJP7aTbtuC1ik8xprMWS
	 DazNzw3qexXnYxpn0sX8/+B8U4T16nrlf4dkjqJGsPBiuBMHoCqa92eHmXou986UOig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HpYRCpmdPt9Y3X13+5WowJRrCjaJjHQ4KxzL6/O4nPI=;
	b=obunWs0NeG2fyl/3ZT1y4aD4qc++AdV3e1NkUAdHczvIit7bHTlxclkQxshSMX2+8SVP
	 ZrK71AleFbb328hBJxSW8tmYH+zdcXGg2FP0kiwBP26rcKqAwXEvLM6GLiHqgrd8DA0nb
	 cC8Ysbo/F1t1qMzyqR9nn4Yx4u4rkNl6dv3IXnV1IOe5yVaJzg8dsAiztXh0wdFY86mKv
	 /Dk0rM7pOks3yQ85HlwDCBP0Qm8VXUdz0Nxibg/bz44nAzi0M79uU7tUtiF5ft9l7xEiP
	 /+JGRcebV0ZrKnyXOEWxU+lZrmXsWlKROr6FVx4gmFRkQrCeSHbhFnmvA2R8lRbe7Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezHj4FF0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EAA6137BAC;
	Mon, 21 Dec 2026 17:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezHj4FF0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529021F000D9;
	Mon, 21 Dec 2026 17:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874650;
	bh=HpYRCpmdPt9Y3X13+5WowJRrCjaJjHQ4KxzL6/O4nPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ezHj4FF0US3Wu9yweJmHIPIozxRl57IJ6sbMQI2BsYaEyf0O7JLPkVj3x4zO+/T3o
	 nlWs79ga/XWzUdLD0jkNwIi4aBDq1PNwOUMK65+EZy5Kj9ULiVgFHU3+V5ip2Yxz5u
	 O7EHhjzZjBhcCX4jOKKASc3ch6sPyQvkoEj+8DrFvb/c+ZexxDLBueVPWPaHSdNpJu
	 lhlprBF83O/ZyBh3LbExLiU+2RjBiX3AHUTsHMs0yvwk4vyN+y0NabJ8I5+bHUwcDg
	 cAfPm4wJpwk2/GmS7K7P1ix4cJz1q+ngObvE/jHYjaGz13nT4P113/kzQBIS8ujcS7
	 o0D4F1CwGZaRQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	gregory.greenman@intel.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: iwlwifi: mld: don't use bss_conf in NAN
Date: Mon, 21 Dec 2026 12:01:40 -0500
Message-ID: <20261221171316.1184659-785-sashal@kernel.org>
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

From: Miri Korenblit <miriam.rachel.korenblit@intel.com>

[ Upstream commit c4286559de5af81ada13d948e3cdc567f764b255 ]

When we receive the TLC notif, we try to fetch the band from the vif
link. However, in NAN we don't have the bss_conf (link_conf[0] is
technically pointing to vif::bss_conf, but it doesn't point to a
channel).

For now we don't have a way to fetch the channel used by this TLC
instance (a NAN station can have multiple), but in the future we will
have a TLC object in the driver and then we will have a phy id in it.

For now, just take either the minimum between both lmacs or the only
existing one.

Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Link: https://patch.msgid.link/20260921233730.18fefde9f26d.I8bc0c16de230f3bd45b80101db0936f1e4aea516@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: wifi: iwlwifi: mld: don't use bss_conf in NAN (upstream
c4286559de5af)

### Phase 1: Commit message
- **1.1** Subsystem is `wifi: iwlwifi: mld`. The verb is "don't use",
  which is an avoid-pattern. The stated intent is to stop deriving the
  band from `bss_conf` for NAN stations in the TLC notification path.
- **1.2** Tags: Reviewed-by Johannes Berg (wireless maintainer), a Link
  to patch.msgid, and SoB from Miri Korenblit (iwlwifi maintainer, also
  the author). There is no Reported-by, Fixes, Cc: stable or Tested-by.
- **1.3** When a TLC notification arrives, the driver reads the band
  from the vif link. A NAN vif has no usable `bss_conf`: `link_conf[0]`
  points at `vif->bss_conf`, but that has no channel. The fix takes the
  minimum over both LMACs, or uses the only LMAC.
- **1.4** This is a hidden bug fix. The old path always hits a `WARN_ON`
  for NAN data stations (shown in Phase 2).

### Phase 2: Diff
- **2.1** One file, `mld/tlc.c`, +7/−2 lines, in
  `iwl_mld_get_amsdu_size_of_tid()`. It is a surgical single-file
  change.
- **2.2** Before: any station with `valid_links <= 1` takes the "one
  link" branch and reads `vif->link_conf[link_id]->chanreq.oper.chan`.
  After: `NL80211_IFTYPE_NAN_DATA` vifs skip that branch. They fall
  through to the CDB branch (minimum of the 5G and 2.4G LMAC TXF sizes)
  or, without CDB, to the single-LMAC branch.
- **2.3** Category: logic error that triggers a `WARN_ON` plus a
  possibly wrong FIFO limit.
  - NAN data peers are non-MLD, so `valid_links` is 0 and the single-
    link branch is taken.
  - `link_conf[0]` is `&vif->bss_conf`, which is non-NULL.
  - mac80211 never sets `bss_conf.chanreq` for NAN_DATA. NAN channels
    live in `nan_channel->chanreq` in `net/mac80211/nan.c`, and `chan.c`
    treats NAN_DATA as an invalid case for link channel use.
  - Result: `WARN_ON(!link->chanreq.oper.chan)` fires on every A-MSDU
    TLC notification for a NAN data peer. The band then defaults to 2
    GHz, which picks the 2.4G LMAC FIFO size even if the NAN data link
    runs on 5 GHz.
- **2.4** The fix is obviously correct. Taking the minimum across LMACs
  is the conservative choice and already exists in the driver for MLO.
  It is gated on the vif type, so non-NAN paths are unchanged.
  Regression risk is very low.

### Phase 3: Git history
- **3.1** The blamed lines come from d1e879ec600f9 (the original iwlmld
  driver). The bug became reachable with bc2f28ead224b "add TLC support
  for NAN stations". That commit is in v7.2 and v7.3 but not v7.1.
  NAN_DATA itself was added in 0e8ec738a71ee.
- **3.2** There is no Fixes: tag. The effective trigger is the NAN-
  station TLC support, which is present in this tree.
- **3.3** Patch 03/15 of the same pull (0a0e3d4923e03 "config TLC only
  after attaching station to a link") is not in this tree. This fix does
  not depend on it: `git apply --check` succeeds on v7.3.6.
- **3.4** The author is the iwlwifi maintainer.
- **3.5** No prerequisites. `NL80211_IFTYPE_NAN_DATA` and
  `IWL_UCODE_TLV_CAPA_CDB_SUPPORT` both exist here.

### Phase 4: Mailing list
- **4.1** `b4 dig` found it as `[PATCH iwlwifi-next 05/15]` in the
  "iwlwifi updates - 2026-09-21" pull. It is v1 only, and the thread has
  16 messages: cover letter plus 15 patches, with no replies, objections
  or NAKs.
- **4.2** Reviewed by Johannes Berg.
- **4.3** No external bug report. The defect is evident from the code.
- **4.4** The rest of the series is unrelated (fw TLV validation,
  debugfs, DMI match, and so on), so this patch stands alone.
- **4.5** A lore search for stable discussion found nothing relevant.
  The search was noisy, so this is partly unverified.

### Phase 5: Semantics
- `iwl_mld_get_amsdu_size_of_tid()` has one caller,
  `iwl_mld_handle_tlc_notif()`. It runs for each enabled TID whenever
  firmware sets `IWL_TLC_NOTIF_FLAG_AMSDU`.
- NAN data peers get TLC configured through `iwl_mld_config_tlc_nan()`,
  which passes `max_amsdu_len`. So once a NAN data link carries traffic,
  firmware A-MSDU notifications for those peers are expected.
- Reachability: firmware with NAN capability, NAN support advertised by
  `iwl_mld_nan_supported()`, and userspace setting up a NAN data
  interface.

### Phase 6: Local tree (v7.3.6)
- The buggy code is present unchanged, and `iwl_mld_hw_set_nan()`
  advertises `NAN_DATA` when firmware supports it.
- The patch applies cleanly.
- No other fix for this is in the tree.

### Phase 7: Subsystem
iwlwifi mld is an IMPORTANT, widely used Intel Wi-Fi driver. The NAN
part is a newer, actively developed feature area.

### Phase 8: Impact and risk
- **Who:** iwlmld users with NAN-capable firmware who use NAN data
  paths.
- **Trigger:** every A-MSDU rate-scale update for a NAN data peer. The
  `WARN_ON` repeats, and with `panic_on_warn` it crashes the system. It
  can also apply the wrong LMAC TXF limit.
- **Severity:** MEDIUM. Repeated WARN splats, plus a possibly oversized
  A-MSDU limit on 5 GHz (that effect is unverified).
- **Risk:** very low. Seven lines, limited to the NAN_DATA vif type,
  conservative fallback.

### Phase 9: Synthesis
- **For:**
  - It fixes a guaranteed `WARN_ON` in a feature that ships in this
    tree.
  - It is tiny and self-contained.
  - It comes from the maintainer and was reviewed by Johannes Berg.
  - It applies cleanly.
  - It has no effect on non-NAN users.
- **Against:**
  - NAN data is a niche, new feature, and it is firmware-gated.
  - There is no user report.
  - The failure is a WARN rather than a hard crash.
- **Stable rules:**
  1. Correct: PASS.
  2. Real bug: PASS (verified that the WARN path is hit).
  3. Importance: PASS, borderline (WARN_ON trigger / wrong FIFO limit).
  4. Small: PASS.
  5. No new feature: PASS.
  6. Applies: PASS.
- No exception category applies.

On balance this is a low-risk fix for a WARN_ON that will reliably fire
in code shipped in this tree, so it is worth taking.

### Verification
- [Phase 1] Parsed tags: Reviewed-by Johannes Berg, Link, maintainer
  SoB. No Reported-by or Fixes.
- [Phase 2] Read `iwl_mld_get_amsdu_size_of_tid()` and
  `iwl_mld_handle_tlc_notif()` in the local tree. The only caller loops
  over TIDs on the AMSDU flag.
- [Phase 2] `net/mac80211/nan.c` never touches `bss_conf`/`link_conf`.
  NAN channels use `nan_channel->chanreq`, and `chan.c` lists NAN_DATA
  under `WARN_ON` cases for link channel handling. So
  `bss_conf.chanreq.oper.chan` is NULL for NAN_DATA.
- [Phase 2] `iwl_mld_get_lmac_id()` without CDB returns
  `IWL_LMAC_24G_INDEX`, so the non-CDB result is the same as before,
  minus the WARN.
- [Phase 3] `git blame`: the lines come from d1e879ec600f9.
  bc2f28ead224b (NAN TLC) is in v7.2 and v7.3 but not v7.1.
- [Phase 3] 0a0e3d4923e03 is not in HEAD and is not needed. `git apply
  --check` of c4286559de5af succeeds on v7.3.6.
- [Phase 4] `b4 dig`: patch 05/15 of the iwlwifi-next 2026-09-21 series,
  v1 only. The saved thread has 16 messages and no replies.
- [Phase 5] `iwl_mld_config_tlc_nan()` sets up TLC for NAN_DATA peers.
  NAN_DATA is advertised in `mac80211.c` via `iwl_mld_hw_set_nan()`
  behind `iwl_mld_nan_supported()`.
- [Phase 6] `git describe HEAD` = v7.3.6. The code is present and
  identical to the patch context.
- UNVERIFIED: whether a wrong-LMAC A-MSDU limit causes a real TX failure
  on 5 GHz NAN links; how widely NAN-capable firmware is deployed;
  whether any stable-list discussion exists (lore search was
  inconclusive).

**YES**

 drivers/net/wireless/intel/iwlwifi/mld/tlc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
index b6c2fa3664cbc..1f5994f8be262 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
@@ -824,8 +824,13 @@ iwl_mld_get_amsdu_size_of_tid(struct iwl_mld *mld,
 
 	txf = iwl_mld_mac80211_ac_to_fw_tx_fifo(ac);
 
-	/* Only one link: take the lmac according to the band */
-	if (hweight16(sta->valid_links) <= 1) {
+	/*
+	 * Only one link: take the lmac according to the band
+	 * In NAN, we don't have a link_conf.
+	 * TODO: once we have a TLC object, we can know better the band.
+	 */
+	if (hweight16(sta->valid_links) <= 1 &&
+	    vif->type != NL80211_IFTYPE_NAN_DATA) {
 		enum nl80211_band band;
 		struct ieee80211_bss_conf *link =
 			wiphy_dereference(mld->wiphy,
-- 
2.53.0

