Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874577;
	b=3nv/YY5oGlWtcdKssBjwIzLns7jtA0Pg1qbSGt2Lt+d3BroRPvZEi1uKkAPOibbthWiv
	 f4fe5AYSlxEoTzGbAVk1xX4qdWrthMUWJpalVAuGYIGxE5hyPenMxe2+2kFVfzfEHd/V5
	 G22+s3cm2b7hhdLoK232NEAa6/L9ko6wfx5nB24yD9hmpURqZmT5s6pRy65gO240OLyqy
	 eUmj2X95Db0oC/H9p7phq80SIBeRPmDzNkoQZgl1oS2X1b3XQ0VGBfTrUt6D9BEUTPflh
	 d2soNduWkRhfL978rag8DqR2xknXuYYqX3UzGkRzzDzppB5uF5rtvw3bhXJdH+cQ7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SRuJeKkRtyjKE1UHJOG4mcW9fUc6bEofyrg4vc7CpbY=;
	b=ol0H5LPJWpBHgtadaw7x1m3ha1Y3vJTxfVejXnG8yPleS4nKuQhjZypNZYzX+6Jrge9+
	 CL5sr1UOxe2pvIZHTREkrANEnZREdpwVcP/Cbhn+x3glNcEMC1tQ5BWEnW90x/jUdj/+8
	 lI6clWkI8qjz/RxotCeQzHpEeMuGRUC+xo2tKxChsFJkal/h0XfoVFbtJ6Asvj3NP/tsS
	 ZvjV7eDUexV0LQgVDFf7RuXcCT3OSoFd2RbRGple6Cg8gex0QtBOEpxS7K1+3kgCTWuTH
	 8tvNzavKgol81s1n7TXOyHylH4SATIf8wYgFQtKALP4ypp6pK9HttluTrkJMtxabU0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4E8W2NQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F958612CC78;
	Mon, 21 Dec 2026 17:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4E8W2NQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F73A1F000DD;
	Mon, 21 Dec 2026 17:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874576;
	bh=SRuJeKkRtyjKE1UHJOG4mcW9fUc6bEofyrg4vc7CpbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B4E8W2NQlo47PZaWW23Nfbo0wSMdWDmC2cbMKS6G3J5cCXmqyP4onp10b8RzNKaUG
	 x6HMMfHbb3Jj+oLBMNONn1ny55yQgsQp7iM4DrLKFU84Hyx8H8VETXZ4zyQde6snU2
	 zLABMe1ibEqDQBKf77PJk/d9NZq9L3Sddg39994uSre9/WUtTJ4R/0gsqKfiIt73Dg
	 H5sNLgnirRyqOW/rGb5iSjjWX4bCD/YNJ5++QZNZsjBy67q9S+bPmOoYGhSoe8gHTd
	 Wi8fSf/Ax6gAzTb2RazpdBK91DQ1tGRf7UsMmUuYXvXdKbvBsX28I1ezTB56kD4PIQ
	 MOMLP7e37vgpg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ayala Beker <ayala.beker@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: iwlwifi: mld: remove NAN keys before removing internal stations
Date: Mon, 21 Dec 2026 12:01:00 -0500
Message-ID: <20261221171316.1184659-745-sashal@kernel.org>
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

From: Ayala Beker <ayala.beker@intel.com>

[ Upstream commit 1fd7d929549476c6190b9a0d0a7057fd33a4277a ]

FW expects all keys to be removed before removing a station.
On NAN teardown, iwl_mld_stop_nan() removed the NAN
internal stations while their IGTK/BIGTK were still in FW.
mac80211 frees NAN keys only after drv_stop_nan() returns, so
they are available while NAN is still up.

Remove the NAN group keys before deleting the NAN internal stations.

Signed-off-by: Ayala Beker <ayala.beker@intel.com>
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260921233731.6d541e506ee4.Idaed08b15314b26abb4dc9f4a8a41e61a021597e@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# wifi: iwlwifi: mld: remove NAN keys before removing internal stations

I recommend backporting this to v7.3.6. In this tree, every NAN shutdown
with group keys installed hits a kernel WARN and leaves the driver's
IGTK count wrong. The fix is small, self-contained and applies cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Record: `wifi: iwlwifi: mld:`; the verb is "remove …
  before". It fixes the order of NAN teardown.
- **1.2 Tags.** Record:
  - Signed-off-by: Ayala Beker (Intel).
  - Reviewed-by: Emmanuel Grumbach (senior iwlwifi developer).
  - Signed-off-by: Miri Korenblit (iwlwifi maintainer).
  - Link: the patch's msgid.
  - There is no Fixes:, Reported-by:, Tested-by: or Cc: stable tag.
- **1.3 Body.** Record:
  - The firmware expects keys to be removed before their station.
  - `iwl_mld_stop_nan()` removed the NAN internal stations while their
    IGTK/BIGTK were still in firmware.
  - mac80211 frees NAN keys only after `drv_stop_nan()` returns.
  - The message does not say what the firmware does when the order is
    wrong.
- **1.4 Hidden fix?** Record: yes. It is a teardown-ordering bug. Phase
  2 shows driver-side consequences the message does not mention.

## Phase 2: Diff analysis

- **2.1 Scope.** Record: one file, +17/−0. It adds a `#include "key.h"`
  and a new iterator `iwl_mld_remove_nan_keys_iter()`, plus one
  `ieee80211_iter_keys()` call in `iwl_mld_stop_nan()`. It is a surgical
  single-file fix.
- **2.2 Before and after.** Record:
  - **Before:** after the NAN_CFG_CMD remove, the driver flushes the
    queues and removes the bcast and mgmt stations while vif-level keys
    are still in firmware.
  - **After:** every vif-level key (`sta == NULL`) that is still in
    firmware is removed first. `iwl_mld_remove_key()` sends the firmware
    removal, clears `nan.tx_igtk`, decrements `num_igtks` and sets
    `hw_key_idx = STA_KEY_IDX_INVALID`.
- **2.3 Mechanism.** Record: an ordering/state bug. I traced it in this
  tree:
  - `ieee80211_stop_nan()` (net/mac80211/cfg.c:338) calls
    `drv_stop_nan()`, then `ieee80211_sdata_stop()`. That calls
    `ieee80211_do_stop()`, whose NAN case calls `ieee80211_free_keys()`
    (iface.c:664).
  - Freeing a key calls `drv_set_key(DISABLE_KEY)`, which reaches
    `iwl_mld_set_key_remove()`. `hw_key_idx` is still valid, so
    `iwl_mld_remove_key()` runs.
  - `iwl_mld_get_key_sta_mask()` (key.c:86-101) then hits
    `WARN_ON(bcast_sta.sta_id == IWL_INVALID_STA || mgmt_sta.sta_id ==
    IWL_INVALID_STA)`. The stations were already removed and reset to
    `IWL_INVALID_STA` by `iwl_mld_init_internal_sta()`.
  - The function returns 0, so `iwl_mld_remove_key()` returns early.
    `mld->num_igtks` is never decremented and the firmware removal is
    never sent.
  - Result: one WARN per teardown with a NAN IGTK/BIGTK installed, plus
    a leaked `num_igtks` count.
  - `num_mcast_key_entries` defaults to 2 (iwl-drv.c:1668). Once the
    count reaches that limit, `iwl_mld_add_key()` returns `-EOPNOTSUPP`
    for every later IGTK, on any interface.
  - `nan.tx_igtk` does not dangle: mac80211 zeroes `drv_priv` after
    `drv_remove_interface` (iface.c:767). So I am not claiming a use-
    after-free.
- **2.4 Quality.** Record: obviously correct.
  - `ieee80211_iter_keys()` requires the wiphy lock, and `stop_nan`
    holds it (`lockdep_assert_wiphy`).
  - Station keys are skipped.
  - The later DISABLE_KEY sees `STA_KEY_IDX_INVALID` and stops at the
    "We already removed it" check.
  - BIGTK tracking (`iwl_mld_track_bigtk`) still runs on the DISABLE
    path.
  - Regression risk is very low and confined to NAN teardown.

## Phase 3: Git history

- **3.1 Blame.** Record: the NAN key-to-station mapping in key.c:86-101
  comes entirely from 927c7e8473897 ("set correct key mask for NAN").
  The station-based teardown in nan.c:302 comes from 59a26553f1a03. Both
  are in v7.2 and therefore in v7.3.
- **3.2 Fixes: tag.** Record: none. The bug arises from combining the
  two commits above, which are in this tree.
- **3.3 Related commits.** Record: the patch is 15/15 of an iwlwifi-next
  batch, but it only uses existing helpers (`iwl_mld_remove_key`,
  `ieee80211_iter_keys`, `STA_KEY_IDX_INVALID`). It is standalone. There
  are no later nan.c changes or follow-up "Fixes: 1fd7d9295494" commits
  in an/linus-next.
- **3.4 Author.** Record: Ayala Beker is a regular Intel iwlwifi
  contributor. The patch was reviewed by Grumbach and applied by the
  maintainer.
- **3.5 Dependencies.** Record: none. All symbols exist in v7.3.6 with
  matching signatures (key.c:260, mac80211.h:6922).

## Phase 4: Mailing list

- **4.1** Record: `b4 dig -a` shows a single v1, posted as [PATCH
  iwlwifi-next 15/15] on 2026-09-21.
- **4.2** Record: the posted thread has 16 messages, the cover letter
  plus 15 patches, and no replies. So there was no NAK, no review
  discussion and no stable nomination.
- **4.3** Record: there is no bug report. The message describes a
  firmware expectation.
- **4.4** Record: the other patches in the series are unrelated. This
  one does not depend on them.
- **4.5** Record: my lei search of the stable list returned unrelated
  results (query problem), so stable discussion is UNVERIFIED.

## Phase 5: Code semantics

- **5.1** Record: functions involved are `iwl_mld_stop_nan()` and the
  new `iwl_mld_remove_nan_keys_iter()`.
- **5.2 Callers.** Record: `.stop_nan` is reached from
  `nl80211_stop_nan` (a userspace NL80211_CMD_STOP_NAN) and from
  cfg80211 teardown paths (core.c:435/1501/1612). It is also reached
  from mac80211's own `start_nan` error path (cfg.c:444).
- **5.3** Record: callees are `iwl_mld_remove_key()`, which leads to
  `iwl_mld_remove_key_from_fw()`.
- **5.4** Record: the path is reachable from userspace on any machine
  whose firmware passes `iwl_mld_nan_supported()`. It needs a NAN
  session with an IGTK/BIGTK installed (`keyidx` 4/5 maps to the mgmt
  station, 6/7 to the bcast station) and newer firmware that uses NAN
  stations.
- **5.5** Record: AP mode already does the same thing in
  `iwl_mld_remove_ap_keys()` (key.c:346-365), which removes group keys
  before the broadcast/multicast stations.

## Phase 6: This tree (v7.3.6)

- **6.1** Record: the buggy code is present. `iwl_mld_stop_nan()` is
  identical to the patch's pre-image (nan.c:282-314).
- **6.2** Record: `git apply --check` of the upstream patch succeeds
  cleanly.
- **6.3** Record: no earlier or alternative fix is present.

## Phase 7: Subsystem

- **7.1** Record: iwlwifi MLD driver, Wi-Fi Aware/NAN feature. IMPORTANT
  driver, narrow feature.
- **7.2** Record: very active area. NAN support has landed steadily from
  v7.2 on.

## Phase 8: Impact and risk

- **8.1** Record: affects Intel MLD hardware with NAN-capable firmware
  that uses NAN stations.
- **8.2** Record: triggered on every NAN stop or NAN interface teardown
  after group keys were installed. Starting and stopping NAN is a
  userspace action.
- **8.3** Record:
  - A WARN splat on each teardown, which is a crash with
    `panic_on_warn`.
  - A permanently leaked `num_igtks` slot each time, which ends hardware
    IGTK installs until the driver reloads.
  - Station removal with keys still installed, against the firmware's
    stated contract. The firmware's exact reaction is UNVERIFIED.
  - Overall severity is MEDIUM.
- **8.4** Record: benefit is moderate for NAN users. Risk is very low:
  17 lines, the same pattern as the AP teardown, and only on the
  teardown path.

## Phase 9: Synthesis

**For backporting:**
- Real, reachable bug in the tree's own v7.2/v7.3 NAN code.
- Verified WARN and state leak on each affected teardown.
- Violates the firmware's stated key/station ordering.
- Tiny, obviously correct fix, reviewed and applied by the maintainer.
- Applies cleanly with no dependencies.

**Against:**
- NAN is a niche, recently added feature.
- There is no user report.
- The message does not describe the firmware's reaction.

**Unresolved:** what the firmware does when a station is removed with
keys still attached.

**Stable rules:**
1. Obviously correct: PASS.
2. Real bug: PASS. WARN plus counter leak, verified by code trace.
3. Important: PASS, borderline. WARN on a userspace-triggered path plus
   loss of the IGTK-offload slot.
4. Small: PASS (+17 lines, one file).
5. No new features: PASS.
6. Applies: PASS (clean).

**Exception category:** none.

## Verification

- [Phase 1] Tags parsed from upstream
  1fd7d929549476c6190b9a0d0a7057fd33a4277a: Reviewed-by Grumbach and
  maintainer SoB. No Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Read key.c:60-101, 215-283, 295-335 and
  mac80211.c:2276-2319. Confirmed the WARN path, the skipped
  `num_igtks--`, and the `STA_KEY_IDX_INVALID` early return.
- [Phase 2] Read net/mac80211/cfg.c:338-352 and iface.c:640-686,
  755-768. Confirmed the order: `drv_stop_nan`, then
  `sdata_stop`/`do_stop`, `ieee80211_free_keys`, DISABLE_KEY, and
  finally the `drv_priv` memset.
- [Phase 2] sta.h:228-243 and sta.c:1228-1514: removing an internal
  station resets `sta_id` to `IWL_INVALID_STA`.
- [Phase 2] iwl-drv.c:1668: the default `num_mcast_key_entries` is 2.
- [Phase 3] git blame: key.c NAN mask from 927c7e8473897, teardown line
  from 59a26553f1a03. `merge-base --is-ancestor` shows both in v7.2 and
  v7.3.
- [Phase 3] No follow-up fixes or later nan.c changes after 1fd7d9295494
  in an/linus-next.
- [Phase 4] `b4 dig -a`: single v1, 15/15 of the iwlwifi-next 2026-09-21
  batch. The `b4 mbox` of the thread had 16 messages and no review
  replies.
- [Phase 5] cfg80211 `stop_nan` callers found in nl80211.c:16764 and
  core.c:435/1501/1612.
- [Phase 6] `git describe HEAD` = v7.3.6. `stop_nan` matches the patch
  context. `git apply --check` succeeds.
- UNVERIFIED: the firmware's behaviour when a station is removed with
  keys still attached (assert or silent).
- UNVERIFIED: the real-world impact once `num_igtks` is exhausted (it is
  likely a software BIP fallback, not a failure).
- UNVERIFIED: stable-list discussion, because the lei search was
  inconclusive.

**YES**

 drivers/net/wireless/intel/iwlwifi/mld/nan.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 8853fcb2b4ecd..10df33a238d1a 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -5,6 +5,7 @@
 
 #include "mld.h"
 #include "iface.h"
+#include "key.h"
 #include "link.h"
 #include "mlo.h"
 #include "tlc.h"
@@ -107,6 +108,20 @@ static void iwl_mld_nan_flush(struct iwl_mld *mld, struct ieee80211_vif *vif)
 	iwl_mld_flush_link_sta_txqs(mld, sta->sta_id);
 }
 
+static void iwl_mld_remove_nan_keys_iter(struct ieee80211_hw *hw,
+					 struct ieee80211_vif *vif,
+					 struct ieee80211_sta *sta,
+					 struct ieee80211_key_conf *key,
+					 void *data)
+{
+	struct iwl_mld *mld = data;
+
+	if (sta || key->hw_key_idx == STA_KEY_IDX_INVALID)
+		return;
+
+	iwl_mld_remove_key(mld, vif, NULL, key);
+}
+
 static void iwl_mld_nan_remove_stations(struct iwl_mld *mld,
 					struct ieee80211_vif *vif)
 {
@@ -296,6 +311,8 @@ int iwl_mld_stop_nan(struct ieee80211_hw *hw,
 	if (ret)
 		IWL_ERR(mld, "NAN: Failed to stop NAN. ret=%d\n", ret);
 
+	ieee80211_iter_keys(mld->hw, vif, iwl_mld_remove_nan_keys_iter, mld);
+
 	/* assume that higher layer guarantees that no additional frames are
 	 * added before calling this callback
 	 */
-- 
2.53.0

