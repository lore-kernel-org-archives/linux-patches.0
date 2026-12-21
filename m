Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873882;
	b=XplAxbmwbcjhHzjGNAXilYBOGzWRqMrfVGymMlHyqRaQT6l6aUN2k+8IRYbEPMi8hCei
	 FcaYaynbHdHQ9Vau+jYzkMs/FuLmlp9/iHAzzluNPsWs4oB6GaQfuN9/AZ52dhQzGZqhI
	 o8pw80UqGdcW3aMfsj7Hixw9iYtAKCxywe1tyY7YhUbztumuDs/o0b8b6qpNNKjnyKc18
	 YYXmg80glGyfBwnQW4GcK/cwkYA+kqBUdGwanAegCG0yjd5QvIrjoYxIdGVqeMaZS7AmD
	 jzPiY/HDeDOJup27snp7/Hgk68rCYpFroouE+38bCC0qWoBvHD+PrdMy3R49sCiVSVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=FjPQ4oS81aSHd6Tf4wsJS+IEzHrqXcWbSeFIWgLYYcs=;
	b=4ke3MfGQwbJq8pI4hfqlj3h0MWb1Vn2UeYP3EcMEjwexL10m2g1VBM+9CZ4r9HDRfzVO
	 zcH2Bl8FXvO8qviM9Q0T+TulttR+T8pRh5UJ8m+W418dpcgtHXT6MbbWAG5sKwW9qWqSU
	 Nsu7uj2QmxboWkSLIXVnpAvt0crxSbxzachnO+MwuW93BmOsNGyFIgIk7TaYnFs3NIcq3
	 se6RgdrKYNW3nE528d38Nd6igOjl9yEz7eTehHFpzk/DjAE9+8Jvfx7PNVUa4CL6A256K
	 j9NkqgWnQLEsgriJJ+h4TJb5EDML1z6W825aGnvMAOfWlO/IiA7ysvX9Gyx9C/wKMoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8j6mI+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E162E6087909;
	Mon, 21 Dec 2026 17:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8j6mI+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4831F000E8;
	Mon, 21 Dec 2026 17:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873881;
	bh=FjPQ4oS81aSHd6Tf4wsJS+IEzHrqXcWbSeFIWgLYYcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L8j6mI+i7HMQjToPwYaoUEZADEfwygY+Iz2HCcb2voVS/fW7xkJV5VAqS2/sEpwfw
	 KQtj6ydrJ05By0Dy8q/2BL/zSMPvJmIgdOcr5NgY5CkVpLhpgk+RDXHjnD7bfU2KI3
	 FY1X813t9GjQLKrYOvOTUlmqH5Rv+/kUivT4r2dbWjqN7KGu8VzDWxyUh8NeCEzCVn
	 yxVK38t9MzWZCnz1VL9PpaqOVTgay8bVhE+HsshKx6LE4a/zhHl1uOXObpTtfjQEfM
	 ulYPZ8BPG0Kt0XCeZW+YLNZi0wVjeBhaCrCZBa/OTzJFBWP4eq3vcPCYkwKsbmnKBH
	 g8ILzSUSxXhwg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ilan Peer <ilan.peer@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: iwlwifi: support net detect match info version 3
Date: Mon, 21 Dec 2026 11:54:46 -0500
Message-ID: <20261221171316.1184659-371-sashal@kernel.org>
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

[ Upstream commit 74f2ced8acb48cea939a13732e472a2e344ab7f9 ]

Since API 77, firmware reports scan offload profile matches using
SCAN_OFFLOAD_PROFILE_MATCH_RESULTS_S_VER_3, which has more channels (16
byte instead of 7).
Somehow we missed this change, and the driver only handles the 5- and
7-byte layouts, so on such firmware it misparsed the match (reading band
as energy) and could not recover matches beyond the first 56 channels.

Add the version 3 match structure and select it based on the
SCAN_OFFLOAD_PROFILES_QUERY_CMD notification version (in MVM, in MLD,
this is the only version supported).

In MVM, while walking the matched-channels bitmap, bound the channel
index with IWL_FW_CHECK so firmware that sets a bit beyond n_nd_channels
can no longer trigger an out-of-bounds read of nd_channels[].

Reviewed-by: Ilan Peer <ilan.peer@intel.com>
Link: https://patch.msgid.link/20260923160318.07738ca44b54.I58162891250af9f46220fd01db667460e6dd621b@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Should "wifi: iwlwifi: support net detect match info version 3" go to
stable? Analysis for the local tree (v7.3.6)

**Short answer: yes.** The title reads like new-feature work. What it
actually fixes is wrong parsing of a firmware structure the tree already
uses. Every firmware this tree loads sends the newer layout, so wake-on-
network-detect (WoWLAN net-detect) results come out garbled. The garbled
bitmap can also send the driver reading past the end of `nd_channels[]`.

Upstream commit is 74f2ced8acb48 (in v7.4-rc1). The local tree is v7.3.6
(`git describe HEAD`, Makefile 7.3.6).

### Phase 1: Commit message
- **1.1 Subject:** `wifi: iwlwifi:`, verb "support". It reads like a
  feature, but the body describes a parsing bug.
- **1.2 Tags:**
  - Reviewed-by: Ilan Peer (Intel; he wrote the original code in 2019
    and 2022).
  - Signed-off-by: Miri Korenblit (iwlwifi maintainer).
  - Link to the msgid.
  - No Reported-by, no Fixes:, no Cc: stable.
- **1.3 Body:** since firmware API 77 the firmware reports matches as
  `SCAN_OFFLOAD_PROFILE_MATCH_RESULTS_S_VER_3`, which adds a `band` byte
  and a 16-byte channel bitmap. The driver only knows the 5-byte and
  7-byte layouts, so it "misparsed the match (reading band as energy)".
  The commit also adds an `IWL_FW_CHECK` bound so `nd_channels[]` can no
  longer be read out of bounds.
- **1.4 Hidden fix:** yes. The real content is a firmware ABI mismatch
  on hardware this tree supports, plus an out-of-bounds read guard.

### Phase 2: The diff
- **2.1 Scope:** 2 files, +93/−24.
  - `fw/api/scan.h`: adds the `_v2` match struct and changes
    `iwl_scan_offload_profile_match` to the v3 layout.
  - `mvm/d3.c`: touches `iwl_mvm_netdetect_query_results`,
    `iwl_mvm_query_num_match_chans`, `iwl_mvm_query_set_freqs`,
    `iwl_mvm_nd_match_info_handler`, and adds the helpers
    `iwl_mvm_nd_match_info_v3` and `iwl_mvm_set_matching_freqs`.
- **2.2 Behaviour change:**
  - MVM picks the v3, v2 or v1 layout from the notification version the
    firmware advertises (≥4 means v3). Older firmware keeps the old
    paths.
  - The channel-bitmap walk is now one shared helper that stops at
    `n_nd_channels`.
  - MLD has no code change. It always uses `struct
    iwl_scan_offload_profile_match` and `sizeof(*notif)`, so it gets the
    right layout and size check from the struct change alone.
- **2.3 Bug mechanism (worked out against this tree's code):**
  - v3 byte offsets: `channel` at 8, `band` at 9, `energy` at 10,
    `matching_feature` at 11, bitmap at 12–27, 28 bytes per entry.
  - The driver's view (old layout): bitmap at 11–17, 18 bytes per entry.
  - So for match 0, bitmap byte 0 is really `matching_feature`, and a
    real channel bit k shows up as bit k+8.
  - For matches 1 and up, the 18-byte stride lands on unrelated bytes.
  - The only existing guard is `if (mvm->n_nd_channels < n_channels)`,
    which compares a popcount. It does not limit the bit index.
  - Example: 3 channels requested, real match on channel 2. The driver
    sees bit 10, the popcount check passes, and it reads
    `mvm->nd_channels[10]` from a 3-entry `kmemdup` array, then
    dereferences `->center_freq`. That is a heap out-of-bounds read
    followed by a dereference of whatever was read, during resume.
  - Even without that, wrong SSIDs and frequencies are reported to
    userspace.
- **2.4 Quality:** mechanical and easy to check. `IWL_FW_CHECK` here
  only logs a rate-limited error (checked `fw/dbg.h`). Low regression
  risk.

### Phase 3: Git history
- **3.1 Blame:** the loop dates from e4fe5d4b10cd8e (2019) and
  5ac54afd4d97 (2022). The MLD code is newer but is in this tree.
- **3.2 Fixes:** no tag. The underlying problem is the firmware ABI
  change at API 77.
- **3.3 Related commits in this tree:**
  - a426d3227c669 "adapt ND match notif sizing to fixed matches array"
    (in v7.2) gives the exact pre-image the patch expects.
  - 744fabc338e87 (a length fix) is also present.
  - No prerequisites are missing.
- **3.4 Author:** iwlwifi maintainer.
- **3.5 Dependencies:** none. Patch 07/15 of an iwlwifi-next batch, but
  self-contained. It only uses `iwl_fw_lookup_notif_ver`, `IWL_FW_CHECK`
  and `LEGACY_GROUP`, all of which exist in this tree.

### Phase 4: Mailing list
- **4.1 / 4.2:** `b4 dig` finds a single revision (v1) in "[PATCH
  iwlwifi-next 00/15] updates - 2026-09-23". The saved thread has 16
  messages: the cover letter plus 15 patches, no replies, no NAKs, no
  stable nomination.
- **4.3 Bug report:** none; the bug was found internally.
- **4.4 Series:** the other patches in the batch are unrelated.
- **4.5 Stable list:** a lei search returned only unrelated hits, so I
  found no stable discussion. That check is inconclusive.

### Phase 5: Code impact
- **Callers:** `iwl_mvm_query_netdetect_reasons` and the D3 notification
  handler on resume. On MLD, `iwl_mld_netdetect_match_info_handler` and
  `iwl_mld_set_netdetect_info`.
- **Reachability:** suspend with nl80211 WoWLAN net-detect configured,
  then a wake caused by a match. Setting this up needs CAP_NET_ADMIN.
- **Firmware actually sends v3:** I parsed the
  `IWL_UCODE_TLV_CMD_VERSIONS` records in three linux-firmware blobs.
  All of them report `SCAN_OFFLOAD_PROFILES_QUERY_CMD` (0x56) with
  notif_ver 5, which selects v3 under this patch:
  - `iwlwifi-cc-a0-77` (AX200, API 77)
  - `iwlwifi-ty-a0-gf-a0-89` (AX210, API 89)
  - `iwlwifi-bz-b0-fm-c0-c101` (BZ, used by MLD)
- **This tree only loads v3 firmware:** the API minimums are 22000/JF
  77, AX210 89, HR/GF 100, and BZ/SC/DR use core firmware. So every
  modern device this tree drives is affected.
- **Similar pattern:** MLD has its own bytes-vs-bits quirk in
  `for_each_set_bit(..., sizeof(...))`. This patch does not touch it and
  does not make it worse.

### Phase 6: Local tree
- **6.1:** the buggy code is present (`mvm/d3.c:2433–2545`,
  `mld/d3.c:1322–1400`).
- **6.2:** `git apply --check` applies cleanly, with only −2 line
  offsets. In a scratch worktree I built `mvm/d3.o` and `mld/d3.o` with
  W=1 (defconfig plus IWLWIFI/IWLMVM/IWLMLD/PM_SLEEP) and got no
  warnings or errors.
- **6.3:** no other fix for this is in the tree.

### Phase 7: Subsystem
iwlwifi, an important and actively maintained driver used in most Intel
laptops.

### Phase 8: Impact and risk
- **Who is affected:** iwlwifi MVM and MLD users with WoWLAN net-detect
  configured.
- **Trigger:** suspend with net-detect enabled, then a wake on a match.
  Uncommon, but deterministic on the firmware this tree loads.
- **Failure mode:** userspace gets wrong wake-match SSIDs and channels
  (functional bug). An out-of-bounds read of a pointer array followed by
  a dereference can oops on resume. Severity is MEDIUM to HIGH.
- **Risk:** low to medium. About 90 lines, all limited to parsing net-
  detect results, with old firmware keeping its old paths. The one
  change in behaviour is that MLD's minimum notification length rises
  from 164 to 244 bytes. That matches what v3 firmware sends, and the BZ
  firmware advertises v5. Benefit outweighs risk.

### Phase 9: Decision
- **For:**
  - Real firmware-ABI mismatch, confirmed against shipping firmware.
  - Closes a heap out-of-bounds read on resume.
  - Maintainer-authored and reviewed.
  - Self-contained; applies cleanly and compiles here.
- **Against:**
  - Titled "support"; ~117 changed lines (+93/−24).
  - No user bug report.
  - The out-of-bounds read is my own analysis of this tree's code; I did
    not reproduce it.
- **Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct | PASS (reviewed, mechanical) |
| 2. Real bug | PASS (shipping firmware sends v3) |
| 3. Important | PASS (out-of-bounds read and possible oops; wrong data
reported to userspace) |
| 4. Small and contained | PASS (one feature path, two files) |
| 5. No new API | PASS (no user-visible API; firmware structure
definitions only) |
| 6. Applies | PASS (clean, builds) |

- **Exception category:** none formally. It is closest to a firmware-
  compatibility fix.

### Verification
- **[Phase 1]** Read the upstream commit 74f2ced8acb48 message and tags.
  Reviewed-by Ilan Peer; no Reported-by, Fixes: or Cc: stable.
- **[Phase 2]** Worked out the v3 and old byte offsets from `scan.h`.
  The bitmap is shifted by 8 bits for match 0 and the stride is wrong
  for later matches. Confirmed the only guard is the popcount check at
  `mvm/d3.c:2650`.
- **[Phase 3]** `git blame`: the loop is from e4fe5d4b10cd8e (2019) and
  5ac54afd4d97. a426d3227c669 is in v7.2 and v7.3 and gives the matching
  pre-image. 74f2ced8acb48 is in v7.4-rc1.
- **[Phase 4]** `b4 dig -a`: one revision, patch 07/15 of the 2026-09-23
  iwlwifi-next batch. Saved thread has 16 messages and no replies. The
  lei search turned up nothing relevant.
- **[Phase 5]** Firmware TLV parse: AX200-77, AX210-89 and BZ-c101 all
  show 0x56 notif_ver 5. The tree's API minimums are 77, 89 and 100, and
  BZ/SC/DR use core firmware.
- **[Phase 6]** `git apply --check` is clean on v7.3.6. The W=1 build of
  `mvm/d3.o` and `mld/d3.o` with the patch applied succeeded with no
  warnings. Scratch worktree, build output and downloads were removed
  afterwards.
- **[Phase 8]** `IWL_FW_CHECK` is only a rate-limited `IWL_ERR`
  (`fw/dbg.h:336–347`).
- **UNVERIFIED:**
  - The exact v3 payload length MLD firmware sends. I inferred 244 bytes
    from the struct; I did not capture it.
  - That the out-of-bounds read actually leads to an oops in practice.
    This is code analysis only, not reproduced.

**YES**

 .../net/wireless/intel/iwlwifi/fw/api/scan.h  | 28 +++++-
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c   | 89 ++++++++++++++-----
 2 files changed, 93 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/scan.h b/drivers/net/wireless/intel/iwlwifi/fw/api/scan.h
index ee78371082b09..3c5c0a24c9678 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/scan.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/scan.h
@@ -1232,7 +1232,8 @@ struct iwl_umac_scan_complete {
 } __packed; /* SCAN_COMPLETE_NTF_UMAC_API_S_VER_1 */
 
 #define SCAN_OFFLOAD_MATCHING_CHANNELS_LEN_V1 5
-#define SCAN_OFFLOAD_MATCHING_CHANNELS_LEN    7
+#define SCAN_OFFLOAD_MATCHING_CHANNELS_LEN_V2 7
+#define SCAN_OFFLOAD_MATCHING_CHANNELS_LEN    16
 
 /**
  * struct iwl_scan_offload_profile_match_v1 - match information
@@ -1278,11 +1279,31 @@ struct iwl_scan_offload_profiles_query_v1 {
 	struct iwl_scan_offload_profile_match_v1 matches[];
 } __packed; /* SCAN_OFFLOAD_PROFILES_QUERY_RSP_S_VER_2 */
 
+/**
+ * struct iwl_scan_offload_profile_match_v2 - match information
+ * @bssid: matched bssid
+ * @reserved: reserved
+ * @channel: channel where the match occurred
+ * @energy: energy
+ * @matching_feature: feature matches
+ * @matching_channels: bitmap of channels that matched, referencing
+ *	the channels passed in the scan offload request.
+ */
+struct iwl_scan_offload_profile_match_v2 {
+	u8 bssid[ETH_ALEN];
+	__le16 reserved;
+	u8 channel;
+	u8 energy;
+	u8 matching_feature;
+	u8 matching_channels[SCAN_OFFLOAD_MATCHING_CHANNELS_LEN_V2];
+} __packed; /* SCAN_OFFLOAD_PROFILE_MATCH_RESULTS_S_VER_2 */
+
 /**
  * struct iwl_scan_offload_profile_match - match information
  * @bssid: matched bssid
  * @reserved: reserved
  * @channel: channel where the match occurred
+ * @band: band where the match occurred
  * @energy: energy
  * @matching_feature: feature matches
  * @matching_channels: bitmap of channels that matched, referencing
@@ -1292,10 +1313,11 @@ struct iwl_scan_offload_profile_match {
 	u8 bssid[ETH_ALEN];
 	__le16 reserved;
 	u8 channel;
+	u8 band;
 	u8 energy;
 	u8 matching_feature;
 	u8 matching_channels[SCAN_OFFLOAD_MATCHING_CHANNELS_LEN];
-} __packed; /* SCAN_OFFLOAD_PROFILE_MATCH_RESULTS_S_VER_2 */
+} __packed; /* SCAN_OFFLOAD_PROFILE_MATCH_RESULTS_S_VER_3 */
 
 /**
  * struct iwl_scan_offload_match_info - match results information
@@ -1320,7 +1342,7 @@ struct iwl_scan_offload_match_info {
 	u8 self_recovery;
 	__le16 reserved;
 	struct iwl_scan_offload_profile_match matches[IWL_SCAN_MAX_PROFILES_V2];
-} __packed; /* SCAN_OFFLOAD_PROFILES_QUERY_RSP_S_VER_3 and
+} __packed; /* SCAN_OFFLOAD_PROFILES_QUERY_RSP_S_VER_5 and
 	     * SCAN_OFFLOAD_MATCH_INFO_NOTIFICATION_S_VER_1
 	     */
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
index 6b11fa32ea5c6..c27265926ca45 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
@@ -2438,6 +2438,12 @@ struct iwl_mvm_nd_results {
 	u8 matches[ND_QUERY_BUF_LEN];
 };
 
+static bool iwl_mvm_nd_match_info_v3(struct iwl_mvm *mvm)
+{
+	return iwl_fw_lookup_notif_ver(mvm->fw, LEGACY_GROUP,
+				       SCAN_OFFLOAD_PROFILES_QUERY_CMD, 0) >= 4;
+}
+
 static int
 iwl_mvm_netdetect_query_results(struct iwl_mvm *mvm,
 				struct iwl_mvm_nd_results *results)
@@ -2457,12 +2463,17 @@ iwl_mvm_netdetect_query_results(struct iwl_mvm *mvm,
 		return ret;
 	}
 
-	if (fw_has_api(&mvm->fw->ucode_capa,
-		       IWL_UCODE_TLV_API_SCAN_OFFLOAD_CHANS)) {
+	if (iwl_mvm_nd_match_info_v3(mvm)) {
 		matches_len = sizeof(struct iwl_scan_offload_profile_match) *
 			max_profiles;
 		query_len = offsetof(struct iwl_scan_offload_match_info,
 				     matches) + matches_len;
+	} else if (fw_has_api(&mvm->fw->ucode_capa,
+			      IWL_UCODE_TLV_API_SCAN_OFFLOAD_CHANS)) {
+		matches_len = sizeof(struct iwl_scan_offload_profile_match_v2) *
+			max_profiles;
+		query_len = offsetof(struct iwl_scan_offload_match_info,
+				     matches) + matches_len;
 	} else {
 		matches_len = sizeof(struct iwl_scan_offload_profile_match_v1) *
 			max_profiles;
@@ -2497,13 +2508,19 @@ static int iwl_mvm_query_num_match_chans(struct iwl_mvm *mvm,
 {
 	int n_chans = 0, i;
 
-	if (fw_has_api(&mvm->fw->ucode_capa,
-		       IWL_UCODE_TLV_API_SCAN_OFFLOAD_CHANS)) {
+	if (iwl_mvm_nd_match_info_v3(mvm)) {
 		struct iwl_scan_offload_profile_match *matches =
 			(void *)results->matches;
 
 		for (i = 0; i < SCAN_OFFLOAD_MATCHING_CHANNELS_LEN; i++)
 			n_chans += hweight8(matches[idx].matching_channels[i]);
+	} else if (fw_has_api(&mvm->fw->ucode_capa,
+			      IWL_UCODE_TLV_API_SCAN_OFFLOAD_CHANS)) {
+		struct iwl_scan_offload_profile_match_v2 *matches =
+			(void *)results->matches;
+
+		for (i = 0; i < SCAN_OFFLOAD_MATCHING_CHANNELS_LEN_V2; i++)
+			n_chans += hweight8(matches[idx].matching_channels[i]);
 	} else {
 		struct iwl_scan_offload_profile_match_v1 *matches =
 			(void *)results->matches;
@@ -2515,34 +2532,58 @@ static int iwl_mvm_query_num_match_chans(struct iwl_mvm *mvm,
 	return n_chans;
 }
 
+static void iwl_mvm_set_matching_freqs(struct iwl_mvm *mvm,
+				       const u8 *matching_channels,
+				       size_t num_bytes,
+				       struct cfg80211_wowlan_nd_match *match)
+{
+	int n_channels = 0;
+
+	for (int i = 0; i < num_bytes * 8; i++) {
+		if (!(matching_channels[i / 8] & BIT(i % 8)))
+			continue;
+		if (IWL_FW_CHECK(mvm, i >= mvm->n_nd_channels,
+				 "FW matched channel bit %d beyond n_nd_channels %d\n",
+				 i, mvm->n_nd_channels))
+			break;
+		match->channels[n_channels++] =
+			mvm->nd_channels[i]->center_freq;
+	}
+	/* We may have ended up with fewer channels than we allocated. */
+	match->n_channels = n_channels;
+}
+
 static void iwl_mvm_query_set_freqs(struct iwl_mvm *mvm,
 				    struct iwl_mvm_nd_results *results,
 				    struct cfg80211_wowlan_nd_match *match,
 				    int idx)
 {
-	int i;
-	int n_channels = 0;
-
-	if (fw_has_api(&mvm->fw->ucode_capa,
-		       IWL_UCODE_TLV_API_SCAN_OFFLOAD_CHANS)) {
+	if (iwl_mvm_nd_match_info_v3(mvm)) {
 		struct iwl_scan_offload_profile_match *matches =
 			 (void *)results->matches;
 
-		for (i = 0; i < SCAN_OFFLOAD_MATCHING_CHANNELS_LEN * 8; i++)
-			if (matches[idx].matching_channels[i / 8] & (BIT(i % 8)))
-				match->channels[n_channels++] =
-					mvm->nd_channels[i]->center_freq;
+		iwl_mvm_set_matching_freqs(mvm,
+					   matches[idx].matching_channels,
+					   sizeof(matches[idx].matching_channels),
+					   match);
+	} else if (fw_has_api(&mvm->fw->ucode_capa,
+			      IWL_UCODE_TLV_API_SCAN_OFFLOAD_CHANS)) {
+		struct iwl_scan_offload_profile_match_v2 *matches =
+			 (void *)results->matches;
+
+		iwl_mvm_set_matching_freqs(mvm,
+					   matches[idx].matching_channels,
+					   sizeof(matches[idx].matching_channels),
+					   match);
 	} else {
 		struct iwl_scan_offload_profile_match_v1 *matches =
 			 (void *)results->matches;
 
-		for (i = 0; i < SCAN_OFFLOAD_MATCHING_CHANNELS_LEN_V1 * 8; i++)
-			if (matches[idx].matching_channels[i / 8] & (BIT(i % 8)))
-				match->channels[n_channels++] =
-					mvm->nd_channels[i]->center_freq;
+		iwl_mvm_set_matching_freqs(mvm,
+					   matches[idx].matching_channels,
+					   sizeof(matches[idx].matching_channels),
+					   match);
 	}
-	/* We may have ended up with fewer channels than we allocated. */
-	match->n_channels = n_channels;
 }
 
 /**
@@ -2815,8 +2856,14 @@ static void iwl_mvm_nd_match_info_handler(struct iwl_mvm *mvm,
 	struct iwl_wowlan_status_data *status = d3_data->status;
 	struct ieee80211_vif *vif = iwl_mvm_get_bss_vif(mvm);
 	struct iwl_mvm_nd_results *results = d3_data->nd_results;
-	size_t i, matches_len = sizeof(struct iwl_scan_offload_profile_match) *
-		iwl_umac_scan_get_max_profiles(mvm->fw);
+	size_t i, matches_len;
+
+	if (iwl_mvm_nd_match_info_v3(mvm))
+		matches_len = sizeof(struct iwl_scan_offload_profile_match) *
+			iwl_umac_scan_get_max_profiles(mvm->fw);
+	else
+		matches_len = sizeof(struct iwl_scan_offload_profile_match_v2) *
+			iwl_umac_scan_get_max_profiles(mvm->fw);
 
 	if (IS_ERR_OR_NULL(vif))
 		return;
-- 
2.53.0

