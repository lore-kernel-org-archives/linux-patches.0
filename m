Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874855;
	b=UJScus91WTm+g5dHhekEsDkiRhr5J/HRdtjQASYx+NWB5KxD/K9u1v8gGf5OS/ndzsGX
	 8ha2G2f8v0VOcnqYDeyPkO+ZGGPdeLf1k0CIgPB26m0Rh0b2vNggAT2er2b6pNGJlGlGW
	 GlqYQQiB3ebqrpbJCj2FhQixqhlLhbFVT6Qca5IqADjDdif49ojimy2Qk1OKvaduEH4oK
	 2N6Sgle0y4s4JChFeufO0WlVQTUyozJ8c6a/ZBAnKNc0VkQ1iAtyOVaJEmGfZmc+P1FBF
	 sipfX9iRy4PbH2+XJbdqrcnMQPvzIvoLl78pehl2JeqZz1mgtkQV+7nXyY2wKlLbTqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hnbCQrn0HBHgVv5nUjYXY8GLPuTAtLGG3Yq8NDB+6Bs=;
	b=R7bujCVz5uAF9T9rUkjaM1NCht4H3xVMgmNVim1LddAqLvhoZ5QlmhsjirJNwJ0oLoQP
	 rT2F12Z36aSwzZdhvW84uM4fDQmpyxMpnfPYxr5iY1WgFFopnDir7oSA3iwsIC9zrnm9w
	 tLBL/wEv14Q9ugudHJjVEtppJHz69YXl32h4o9wECQV7QiGRDBu4osUdMlcXPFYb8ZVvN
	 Es7sHjXJscfew1RdwcBXY8OXBYfuw+FOW67m1MZvE3918MhQDYSQZpmJ28h0wwY24wdYd
	 2O3Iw94MRjxQIoQaRPntDrX3caemwfytqDVOavAtCt/mR7ARFsl8bDiIKz4NMOQofAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FArYCddc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEA560BE4DA;
	Mon, 21 Dec 2026 17:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FArYCddc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7E781F000DA;
	Mon, 21 Dec 2026 17:40:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874855;
	bh=hnbCQrn0HBHgVv5nUjYXY8GLPuTAtLGG3Yq8NDB+6Bs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FArYCddcY9S/DiqCOg+w7QzptaYrlMfCXoluIR1q80+mAfNQnSz+SdqPDxQxRbN04
	 /go89/jkEXA9O3GB0ePvrQdpECaqpSEHEw3VjPB+K47bZ3LIRmrB3yESBfaS4Fwuq7
	 0bbHEv+fKLNXZqxsZM2hFZNvat/pt0661AKQLOxPZHg1K1UWhFoRSy6y6jkoo8SiNd
	 07h3U5hJFLdjVQ8dudj1mhRjcInWIRnmQzK8awHnxgp5cBJo7Rp7P7URUZaBreXYzJ
	 8LixfV4pkFqvuVu0RHzEEJ3IWRpjudSYsjO2C/SAOW4sHeUpZfh3w8ZxBoBynR4RmQ
	 WTOrPxKOZYdKA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Avraham Stern <avraham.stern@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: iwlwifi: mld: config TLC only after attaching station to a link
Date: Mon, 21 Dec 2026 12:03:35 -0500
Message-ID: <20261221171316.1184659-900-sashal@kernel.org>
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

From: Avraham Stern <avraham.stern@intel.com>

[ Upstream commit 0a0e3d4923e03f0acb058b8839835f316265c09d ]

When a NAN link is activated, the TLC config command was sent for all
the NAN stations. The TLC config was sent on all phys used by NAN.
However, when a new NAN channel is added when there is already a NAN
station (e.g. during schedule update), the station is not yet
attached to the link of this phy (until the new schedule is
applied by firmware). Sending a TLC command for the station on the
new phy at this stage results in an assert because in firmware the
station is not yet attached with the phy of this channel.
Fix it by sending the TLC command only after configuring the station
for the new phy.

Signed-off-by: Avraham Stern <avraham.stern@intel.com>
Link: https://patch.msgid.link/20260921233730.24cefdd72e7d.Ib32c29716c805531f881c61d13931f5b3d7084a9@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "wifi: iwlwifi: mld: config TLC only after attaching station to
a link" go to the local v7.3.6 tree?

**Short answer: yes.** It is a 5-line-added, 13-line-removed fix in one
file. It stops the iwlwifi firmware from asserting, which forces a
device restart, when a NAN schedule update adds a channel while a NAN
data peer exists. The code it fixes has been in the tree since v7.2-rc1,
and the patch applies cleanly to v7.3.6.

## Phase 1: Commit message

- **Step 1.1 Record:** Subsystem is `wifi: iwlwifi: mld:` (the Intel Wi-
  Fi driver, newer firmware API). The verb is "config … only after",
  which is an ordering fix. The stated intent is to send the rate-
  control (TLC) config for a NAN station only after the firmware has
  attached that station to the new link/PHY.
- **Step 1.2 Record:**
  - Author: Avraham Stern (Intel). Signed-off-by Miri Korenblit, the
    iwlwifi maintainer in MAINTAINERS.
  - Link: patch.msgid.link/20260921233730.24cefdd72e7d…
  - There are no Fixes:, Reported-by:, Tested-by: or Reviewed-by: tags,
    and no Cc: stable.
- **Step 1.3 Record:**
  - When a NAN link is activated, TLC config was sent for every NAN
    data-path (NDI) peer, on every NAN PHY.
  - If a new NAN channel is added while a NAN station already exists
    (for example during a schedule update), the station is not yet
    attached to the new link in the firmware.
  - The TLC command then makes the firmware assert.
  - The symptom is a firmware crash followed by device recovery. No
    kernel version is named.
- **Step 1.4 Record:** This is an open bug fix. The message names the
  firmware assert explicitly.

## Phase 2: The diff

- **Step 2.1 Record:** One file, `mld/nan.c`, +5/−13.
  - `iwl_mld_nan_link_set_active()` loses the TLC loop and a stale TODO
    comment.
  - `iwl_mld_nan_vif_cfg_changed()` gains a conditional
    `iwl_mld_config_tlc()` call.
  - Scope: a surgical change in one file.
- **Step 2.2 Record:**
  - **Before:** in `set_active(true)`, which runs right after
    `iwl_mld_nan_link_add()` and before the station update, TLC config
    was sent for every NDI peer.
  - **After:** TLC config is sent inside the existing `for_each_station`
    loop, right after `iwl_mld_add_modify_sta_cmd()`. That call updates
    the station's `link_mask` to include the new link. It is gated on
    `added_links`, which is the same condition as before.
- **Step 2.3 Record:** This is a logic/ordering bug against the firmware
  protocol.
  - `iwl_mld_get_nan_link_mask()` in `sta.c` builds the station's link
    mask from all valid NAN links. `_iwl_mld_config_tlc_nan` in `tlc.c`
    walks the same valid links that have a chanctx.
  - So before the fix, TLC went out for the new link's PHY before
    STA_CONFIG had attached the station to that link. That is exactly
    the firmware assert the commit describes.
- **Step 2.4 Record:** The fix is obviously correct.
  - It only reorders an existing call to after the station is attached.
  - The removed links already have `fw_id` set to invalid at that point,
    so `for_each_mld_nan_valid_link` skips them.
  - It adds no new locking and no new APIs, and only NAN code paths are
    affected. Regression risk is very low.

## Phase 3: Git history

- **Step 3.1 Record:** `git blame` shows the TLC loop in `set_active`
  came from bc2f28ead224 ("add TLC support for NAN stations"), which
  landed in v7.2-rc1 (`describe --contains`: `v7.2-rc1~143^2~…`). The
  link management (ef9d9c1c1609) and NAN interface support
  (6e373b916a60) also landed in v7.2-rc1.
- **Step 3.2 Record:** There is no Fixes: tag. The effective culprit is
  bc2f28ead224, which is in this tree.
- **Step 3.3 Record:** In linux-next, the later commits to `nan.c` are
  c4286559de5a ("don't use bss_conf in NAN") and 1fd7d9295494 ("remove
  NAN keys…"). Neither touches these hunks and neither is a
  prerequisite. The fix stands alone.
- **Step 3.4 Record:** The author is a regular iwlwifi contributor,
  including 6f55c4f3ca2b (deferred NAN schedule). The patch was applied
  by the iwlwifi maintainer.
- **Step 3.5 Record:** There are no dependencies. `git apply --check`
  passes on v7.3.6.

## Phase 4: Mailing list

- **Step 4.1 Record:** `b4 dig -a` finds only v1. It is patch 03/15 of
  "[PATCH iwlwifi-next 00/15] wifi: iwlwifi: updates - 2026-09-21". The
  saved thread has 16 messages: the cover letter plus 15 patches, with
  no replies, no NAKs and no stable nomination.
- **Step 4.2 Record:** The series was sent by the maintainer, Miri
  Korenblit, to the iwlwifi-next tree.
- **Step 4.3 Record:** There is no external bug report. Intel found the
  assert internally.
- **Step 4.4 Record:** The other patches in the series are unrelated.
  This one is independent.
- **Step 4.5 Record:** The `lei` lore search returned nothing. Stable-
  list history is unverified.

## Phase 5: Code semantics

- **Step 5.1 Record:** The functions involved are
  `iwl_mld_nan_link_set_active`, `iwl_mld_nan_vif_cfg_changed` and
  `iwl_mld_config_tlc`.
- **Step 5.2 Record:** `iwl_mld_nan_vif_cfg_changed` runs when mac80211
  reports `BSS_CHANGED_NAN_LOCAL_SCHED`, which happens when userspace
  changes the NAN local schedule. `set_active(true)` is called from it
  for every newly added link.
- **Step 5.3 Record:** `iwl_mld_config_tlc` leads to
  `_iwl_mld_config_tlc_nan`, which sends TLC_MNG_CONFIG once per valid
  NAN link chanctx.
- **Step 5.4 Record:** The bug is reachable from userspace through NAN
  schedule configuration on hardware with firmware that supports NAN.
  `iwl_mld_nan_supported()` checks the firmware capability TLVs and
  command versions.
- **Step 5.5 Record:** The only other `iwl_mld_config_tlc` call in
  `nan.c` (around line 952) is a different path, which the patch leaves
  alone.

## Phase 6: The local tree

- **Step 6.1 Record:** The local tree is v7.3.6. The exact buggy code is
  at `drivers/net/wireless/intel/iwlwifi/mld/nan.c:585-592`.
- **Step 6.2 Record:** It applies cleanly.
- **Step 6.3 Record:** Since v7.3 the only iwlwifi/mld change in this
  tree is 13107a8c842e ("include VI packets in low latency detection"),
  which is unrelated. No other fix for this bug is present.

## Phase 7: Subsystem

- **Step 7.1 Record:** This is a wireless driver, IMPORTANT tier. Intel
  Wi-Fi is very common, but the NAN data path is a new, niche feature.
- **Step 7.2 Record:** NAN support in iwlwifi/mld is under very active
  development.

## Phase 8: Impact and risk

- **Step 8.1 Record:** Only iwlwifi/mld users who run NAN with NAN data
  peers, on firmware that advertises NAN, are affected.
- **Step 8.2 Record:**
  - **Trigger:** a NAN schedule update that adds a channel while an NDI
    peer exists. That is a normal operation, not an error path.
  - **Who can trigger it:** it needs NAN control privileges in
    userspace.
- **Step 8.3 Record:** The firmware asserts, which forces a firmware
  dump and NIC restart and drops every Wi-Fi connection on the device.
  Severity is MEDIUM-HIGH, a device-level crash.
- **Step 8.4 Record:** The benefit is moderate, and the risk is very low
  because the change only reorders a call on the NAN path. The trade-off
  favours backporting.

## Phase 9: Synthesis

**Step 9.1 Record:**
- **For:**
  - It fixes a firmware assert in a normal operation.
  - The buggy code is in v7.3.6.
  - It is tiny and self-contained, applies cleanly, and went in through
    the maintainer.
- **Against:**
  - NAN data is a new and niche feature.
  - It was sent to -next rather than -fixes.
  - Nobody has tested it on stable.
- **Unresolved:**
  - How many shipping firmware builds actually enable NAN.
  - Whether anyone discussed it on the stable list.

**Step 9.2 Record:** Stable rules checklist.

| # | Rule | Result | Evidence |
|---|------|--------|----------|
| 1 | Obviously correct | PASS | The order now matches what the firmware
requires |
| 2 | Real bug | PASS | The firmware asserts, per the author |
| 3 | Important | PASS | Firmware crash and device restart |
| 4 | Small | PASS | +5/−13 in one file |
| 5 | No features | PASS | No new code paths |
| 6 | Applies to the local tree | PASS | `git apply --check` is clean |

**Step 9.3 Record:** No exception category applies. It is a plain bug
fix.

**Step 9.4 Record:** This is a fix for a firmware assert in a code path
that ships in this tree, with very low risk. The verdict is YES.

## Verification

- [Phase 1] Read the upstream commit 0a0e3d4923e0 in linux-next/master.
  Tags are only author/maintainer SoBs and a Link:.
- [Phase 2] Read the local `nan.c:573-610` and `:670-880`. The diff
  context matches exactly.
- [Phase 2] Read `tlc.c:640-720`. NAN TLC walks all valid NAN links that
  have a chanctx.
- [Phase 2] Read `sta.c:448-502`. The NAN station `link_mask` is built
  from valid NAN links and is only updated by
  `iwl_mld_add_modify_sta_cmd`.
- [Phase 3] `git blame`: the TLC loop comes from bc2f28ead224, which
  `describe --contains` places in v7.2-rc1.
- [Phase 3] `git log 0a0e3d4923e0..linux-next/master -- nan.c tlc.c`: no
  follow-up fix references this commit.
- [Phase 3] `merge-base --is-ancestor`: the fix is not in HEAD.
- [Phase 4] `b4 dig -a`: v1 only, patch 03/15 of the iwlwifi-next
  series.
- [Phase 4] `b4 dig -m`: 16 messages, no replies.
- [Phase 5] `mac80211.c:371`: NAN is enabled only when
  `iwl_mld_nan_supported()` (`nan.c:19`) finds the firmware
  capabilities.
- [Phase 6] `git describe HEAD` gives v7.3.6.
- [Phase 6] `git apply --check` succeeds.
- [Phase 6] `git log v7.3..HEAD -- mld/` shows one unrelated change.
- [Phase 7] MAINTAINERS lists Miri Korenblit as iwlwifi maintainer.
- UNVERIFIED: the lore/stable search (`lei q`) returned nothing.
- UNVERIFIED: whether public linux-firmware releases enable NAN, which
  decides how many users are exposed.
- UNVERIFIED: the firmware-assert symptom rests on the author's
  description. I did not reproduce it.

**YES**

 drivers/net/wireless/intel/iwlwifi/mld/nan.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index dbe7a54a38b71..8853fcb2b4ecd 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -576,21 +576,11 @@ static int iwl_mld_nan_link_set_active(struct iwl_mld *mld,
 				       bool active)
 {
 	struct iwl_link_config_cmd cmd;
-	struct ieee80211_sta *sta;
 	int ret;
 
 	if (nan_link->active == active)
 		return 0;
 
-	if (active) {
-		for_each_station(sta, mld->hw) {
-			struct iwl_mld_sta *mld_sta = iwl_mld_sta_from_mac80211(sta);
-
-			if (mld_sta->sta_type == STATION_TYPE_NAN_PEER_NDI)
-				iwl_mld_config_tlc(mld, mld_sta->vif, sta);
-		}
-	}
-
 	nan_link->active = active;
 
 	iwl_mld_nan_link_prep_cmd(mld, nan_link, &cmd,
@@ -602,10 +592,8 @@ static int iwl_mld_nan_link_set_active(struct iwl_mld *mld,
 		return ret;
 	}
 
-	if (!active) {
+	if (!active)
 		nan_link->chanctx = NULL;
-		/* TODO: when FW is ready, Update phy in TLC to invalid after */
-	}
 
 	return 0;
 }
@@ -847,6 +835,10 @@ void iwl_mld_nan_vif_cfg_changed(struct iwl_mld *mld,
 			if (mld_sta->sta_type == STATION_TYPE_NAN_PEER_NMI ||
 			    mld_sta->sta_type == STATION_TYPE_NAN_PEER_NDI)
 				iwl_mld_add_modify_sta_cmd(mld, &sta->deflink);
+
+			if (added_links &&
+			    mld_sta->sta_type == STATION_TYPE_NAN_PEER_NDI)
+				iwl_mld_config_tlc(mld, mld_sta->vif, sta);
 		}
 
 		/*
-- 
2.53.0

