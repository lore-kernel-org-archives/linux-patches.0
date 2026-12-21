Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875306;
	b=B+gv0cGSmongaM6xI+vD2nktBg6EoCPmVTrkZ+uRIdxmrVla2cA08zExXvwKyVD1KU09
	 Eshzu6gjB3sdIBUcy7xsoCTVoeAAOtCzJfVYBIlwSPo1ezytuN9Ry41ZmgLl2Hk/ktwOV
	 zRniSL3sFFDgNSiw6qfWhjs2SYhyyXoMC01KziDn8Jlz+1LJJbFcITKxA7fa6JR85XgT7
	 GykSvbx4GSeBJR0jb5KVce6aiq2yPNrL/zXqVMjjh4mi6AsRHdyVkKgO2NQw92AHT11yQ
	 4Tk0wWD5uHJUgV0WhCN2bDOStS3QvmtaBwMtqnzI7gABGZc7tyq6UyPVUUy0fnauNYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pFwVsfHUQ1uTO67BWtv58adgVCmanoU5pen8VBhIqR0=;
	b=BKDmI2IaCHaFnDzYn+Uvqng7KtmGtj+rLf3dKcX3OU3Xld7jwLSutyYXJbKTmTAQF42v
	 ZbMg3tz+WdytbaN75u94xIRzoRuHN1tSCDfCMK1EBMHEK6ctHU4NcCkEarn4Y3uIXj/v+
	 mnM15Q7SI1X/M4z9K9is2U85z3ahWqn9TvUMMxLs7JQRRWrzOF4Adbft0M9j71MD8EGjk
	 bx3wygOHorRhbfSL/YWccdkrtS7J4aRJAyfrGzlTk9NvqQ3+XJWwkW6uP3U8pGWbsWpbk
	 JxKtnMzTjhvvHC8hPbHa4HZL82S2FAtNs5PEhiWyyWgt3qU+XlJfAGJ6fesW4USwilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrtkPFev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C88619E498;
	Mon, 21 Dec 2026 17:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrtkPFev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45E61F000D9;
	Mon, 21 Dec 2026 17:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875306;
	bh=pFwVsfHUQ1uTO67BWtv58adgVCmanoU5pen8VBhIqR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QrtkPFev1en52I7bshqMaDwkNv1SHiVV++8zDkOfhO/owmcpF9upHkcETLCnz7HbG
	 Zz4ZjqCgTOxd+EUU29JTxe1qsMESJhHVf3J18tMyV37BTSrxVXnJ/XQdlL9mkp7p6u
	 t4CAmN5Eu/0N5rKixpofZKpg84IJzqJPBEBGcooLV0RSdzKgAeRATXubQrQ+jIeASo
	 eDs+GJL+xG6HUpCY3p2t2YFH4fEMOAdiNceTovI3m4Zk4RGXbxSgEQ+AgtTwgfLnG/
	 nKANilclN5U7lhgAUoGDr6EXEYUsAGDcjdw9yIxQexPc0gq+uHq4ZHL9G0jjJRaqxX
	 BXtEpOqY7xDUw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Manish Dharanenthiran <manish.dharanenthiran@oss.qualcomm.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: mac80211: Guard FILS discovery and unsolicited broadcast probe response
Date: Mon, 21 Dec 2026 12:07:42 -0500
Message-ID: <20261221171316.1184659-1147-sashal@kernel.org>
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

From: Manish Dharanenthiran <manish.dharanenthiran@oss.qualcomm.com>

[ Upstream commit bded6f5803dcb83b7ba2153bf9f83535c4066f73 ]

According to IEEE Std 802.11-2024, subclause 11.45.2.1 FILS Discovery
frame transmission, only a transmitting BSS shall transmit a FILS
Discovery frame. Currently, BSS_CHANGED_FILS_DISCOVERY is set
unconditionally for all the BSSs. Hence, add a check to allow setting
the FILS Discovery flag only for a transmitting BSS.

Similarly, IEEE Std 802.11-2024, subclause 26.17.2.3.2 AP behavior for
fast passive scanning, mentions that unsolicited broadcast probe
response frame shall be transmitted only by a transmitting BSS. Hence,
add a check to allow setting the BSS_CHANGED_UNSOL_BCAST_PROBE_RESP only
for a transmitting BSS.

Currently in user-space there is no restriction on sending this for
non-transmitting BSS, thus it may send these for those BSSs as well.
While this is not a valid configuration, returning an error here could
be fatal because failing 'start_ap' or 'update_ap' operation would result
in failure of bringing up those BSSs. Thus, to maintain the compatibility
with existing user-space, ignore the config for non-transmitting BSS silently.

Signed-off-by: Manish Dharanenthiran <manish.dharanenthiran@oss.qualcomm.com>
Link: https://patch.msgid.link/20261001-fils-v3-1-55c5628f9d1d@oss.qualcomm.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bded6f5803dc` to the checked-out v7.3.6 tree.** This tree
accepts discovery-frame settings for a nontransmitting BSS, and its
ath11k driver can pass the resulting template and interval to firmware
for that BSS. The maintainer confirmed that hostapd sends these
settings. The patch corrects the driver configuration while allowing the
AP operation to succeed. Both hunks apply cleanly, the patched file
compiles, and focused tests passed. [Maintainer’s
review](https://lore.kernel.org/linux-wireless/a1a5fa095dabb37ef67137bf1
fb3ce2eb7e8d84e.camel@sipsolutions.net/) · [ath11k firmware
configuration](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath11k/mac.c:3319)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` identified the subsystem as `wifi:
  mac80211` and the action as “Guard.” The stated intent is to restrict
  FILS Discovery and unsolicited broadcast Probe Response configuration
  to a transmitting BSS.
- **1.2 Record:** The complete trailers are `Signed-off-by: Manish
  Dharanenthiran <manish.dharanenthiran@oss.qualcomm.com>`, the `Link`
  to the v3 submission, and `Signed-off-by: Johannes Berg
  <johannes.berg@intel.com>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc` trailers. [Linked subm
  ission](https://patch.msgid.link/20261001-fils-v3-1-
  55c5628f9d1d@oss.qualcomm.com)
- **1.3 Record:** The author cites IEEE 802.11-2024 clauses 11.45.2.1
  and 26.17.2.3.2. The reported defect is that mac80211 accepts updates
  without checking the BSS role. The AP-start failure described in the
  message is the consequence of *returning an error* to existing
  userspace. The author did not report an existing outage, crash, packet
  capture, or affected kernel version. [Original
  submission](https://lore.kernel.org/linux-
  wireless/20261001-fils-v3-1-55c5628f9d1d@oss.qualcomm.com/)
- **1.4 Record:** This is an explicit correctness fix. The two guards
  change which settings reach a driver.

### Phase 2 — Diff

- **2.1 Record:** `git show --numstat` reports one file,
  `net/mac80211/cfg.c`, with 18 insertions and 2 deletions. Sixteen
  added lines are comments. The two executable changes extend existing
  early-return conditions. [FILS helper](/home/sasha/linux-
  cve/net/mac80211/cfg.c:1136) · [Probe-response
  helper](/home/sasha/linux-cve/net/mac80211/cfg.c:1172)
- **2.2 Record:** In `ieee80211_set_fils_discovery()`, an update
  previously wrote the minimum and maximum intervals, replaced or
  cleared the template, and set `BSS_CHANGED_FILS_DISCOVERY`. In
  `ieee80211_set_unsol_bcast_probe_resp()`, it wrote the probe-response
  interval, replaced or cleared its template, and set
  `BSS_CHANGED_UNSOL_BCAST_PROBE_RESP`. With the patch, each helper
  returns success before any of those operations when
  `link_conf->nontransmitted` is set.
- **2.3 Record:** The bug is a missing BSS-role check on the normal
  configuration path. The existing `params->update` check tells the
  helper whether userspace supplied an update. It cannot establish
  whether that update belongs on this BSS.
- **2.4 Record:** The guard uses an existing per-link field. AP start
  assigns the role before calling either helper, and AP stop clears the
  templates, intervals, and role. The patch adds no lock, allocation,
  error return, or interface. These facts support a low regression-risk
  assessment. [Role assignment](/home/sasha/linux-
  cve/net/mac80211/cfg.c:165) · [AP start](/home/sasha/linux-
  cve/net/mac80211/cfg.c:1824) · [AP stop](/home/sasha/linux-
  cve/net/mac80211/cfg.c:2086)

### Phase 3 — Git history

- **3.1 Record:** Targeted `git blame`, `git show`, and release-tag
  ancestry checks date the two discovery helpers to `295b02c4be74` and
  `632189a0180f` in v5.10. Commit `171964252189` added mac80211’s
  nontransmitting AP role in v5.16. I checked the v5.16 source directly:
  AP start could set both discovery flags from the requested intervals
  without checking that role. That dates the combination underlying this
  bug. The current `params->update` checks came later in `3b1c256eb4ae`.
- **3.2 Record:** There is no `Fixes` target to follow. `git merge-base
  --is-ancestor` confirmed that the feature and role-introduction
  commits are ancestors of local `HEAD`.
- **3.3 Record:** The path-limited file history showed related fixes for
  template allocation failures (`286e52a799fa`, `1d067abcd370`) and AP-
  stop interval cleanup (`607844761454`). They address different paths.
  The candidate is a standalone patch.
- **3.4 Record:** Author-filtered history showed prior ath12k
  contributions by Manish Dharanenthiran, including `784f7dabf5d3` and
  `aecb569d7fb6`. The candidate was his only `net/mac80211` commit found
  through the candidate revision. `MAINTAINERS` identifies Johannes Berg
  as the mac80211 maintainer. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:15661)
- **3.5 Record:** Searches of the helper and flag history, followed by
  inspection of their local declarations and callers, found every
  required field and function in this checkout. The clean application
  and compilation in phase 6 confirm that no prerequisite backport is
  needed.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c bded6f5803dc` matched v3 by exact patch ID.
  `b4 dig -a` found v1 on August 20, v2 on September 18, and v3 on
  October 1, 2026. I read all three threads. Berg initially asked why
  the kernel should accept the request. After the author explained the
  compatibility issue, Berg asked for that rationale in the patch and
  specifically identified hostapd as sending the erroneous settings. The
  revisions clarified the comments and commit message. V3 was the latest
  match. [V1 discussion](https://lore.kernel.org/linux-
  wireless/20260820-fils-v1-1-56df490f5bb6@oss.qualcomm.com/) · [V2
  discussion](https://lore.kernel.org/linux-
  wireless/20260918-fils-v2-1-44e41f714f18@oss.qualcomm.com/) · [V3
  submission](https://lore.kernel.org/linux-
  wireless/20261001-fils-v3-1-55c5628f9d1d@oss.qualcomm.com/)
- **4.2 Record:** `b4 dig -w` identified Berg and `linux-
  wireless@vger.kernel.org` among the recipients. His replies establish
  direct review independently of his sign-off.
- **4.3 Record:** The commit link leads to the patch. The archive search
  found the hostapd discussion but no separate incident report,
  affected-user count, or hardware test result. [Author’s compatibility
  explanation](https://lore.kernel.org/linux-
  wireless/ff91a2e3-fd29-46b8-ba63-7cfe0f8c8e26@oss.qualcomm.com/)
- **4.4 Record:** Each revision was a single patch. The author mentioned
  planned hostap changes. The kernel fix works with existing hostapd and
  has no dependency on that work.
- **4.5 Record:** Stable-list searches by subject and by the BSS-role
  and discovery terms found no candidate-specific nomination, objection,
  or reason to withhold the fix. Direct lore web fetches failed, but
  `b4` retrieved the original messages and replies. I could not
  independently verify the full IEEE clause text, so the clause
  attribution above is to the submission.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** Semcode was unavailable. I used the diff, `git grep`,
  and direct source inspection to identify both setters and their
  callers.
- **5.2 Record:** Both setters are called by `ieee80211_start_ap()` and
  `ieee80211_change_beacon()`. The probe-response setter also has
  callers in `__ieee80211_channel_switch()` and
  `ieee80211_color_change()`. The latter already rejects a
  nontransmitting BSS before reaching the setter. These are
  configuration operations. [AP start](/home/sasha/linux-
  cve/net/mac80211/cfg.c:1905) · [Beacon update](/home/sasha/linux-
  cve/net/mac80211/cfg.c:1998) · [Channel switch](/home/sasha/linux-
  cve/net/mac80211/cfg.c:4793) · [Color change](/home/sasha/linux-
  cve/net/mac80211/cfg.c:5774)
- **5.3 Record:** The setters call `kzalloc()` and `memcpy()` for a
  supplied template, publish or clear the RCU pointer, and retire the
  old template with `kfree_rcu()`. The guards precede all of this work
  and the change-bit assignment.
- **5.4 Record:** I traced `NL80211_CMD_START_AP` and
  `NL80211_CMD_SET_BEACON` through attribute parsing, the cfg80211
  callbacks, the setters, and `ieee80211_link_info_change_notify()` to
  the driver. In ath11k, either change bit invokes
  `ath11k_mac_fils_discovery()`. Given a nonzero interval and a valid
  template, it can upload the template and issue `WMI_ENABLE_FILS_CMDID`
  using that virtual device’s ID. This verifies a concrete firmware-
  command path. Actual transmission over the air remains unverified.
  [nl80211 parsers](/home/sasha/linux-cve/net/wireless/nl80211.c:6895) ·
  [Driver dispatch](/home/sasha/linux-cve/net/mac80211/driver-ops.c:493)
  · [ath11k flag handling](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath11k/mac.c:3863) · [WMI
  command](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath11k/wmi.c:4063)
- **5.5 Record:** The mt7915 and mt7996 discovery-offload functions
  already skip nontransmitting BSSes. That limits the benefit on those
  drivers and corroborates the intended behavior. [mt7915
  guard](/home/sasha/linux-
  cve/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c:1994) · [mt7996
  guard](/home/sasha/linux-
  cve/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c:3290)

### Phase 6 — Local applicability and tests

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138ed`. The Makefile independently reports 7.3.6. Both local
  setters still test only `!params->update`. [Local
  version](/home/sasha/linux-cve/Makefile:2) · [First
  guard](/home/sasha/linux-cve/net/mac80211/cfg.c:1145) · [Second
  guard](/home/sasha/linux-cve/net/mac80211/cfg.c:1180)
- **6.2 Record:** `git apply --check --verbose` accepted both hunks with
  a 17-line offset and no edits. I applied the exact patch to a
  temporary copy of the local file and compiled it to `cfg.o` against
  this checkout. I also ran the actual extracted helper bodies through
  16 cases before and 16 after the patch, varying helper, BSS role,
  update bit, and template presence. All assertions passed for return
  values, change flags, intervals, template state, and allocation/free
  behavior. The harness used allocation and RCU stubs. The kernel object
  was compiled but not booted.
- **6.3 Record:** The path-limited history search and direct inspection
  found no equivalent guard in local mac80211. The existing AP-stop
  cleanup and driver-specific guards do not cover the ath11k
  configuration path. A final `git diff` confirmed that the checkout’s
  `cfg.c` was unchanged.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** — mac80211 AP configuration is shared by
  wireless drivers using mac80211. The affected behavior is specific to
  multiple-BSSID AP operation with a supported discovery feature.
  [mac80211 build configuration](/home/sasha/linux-
  cve/net/mac80211/Kconfig:2)
- **7.2 Record:** `git log -20 -- net/mac80211` showed active
  development, including beacon, channel, and AP fixes. The historical
  source inspection in phase 3 establishes that this particular defect
  is longstanding.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is operators of mac80211 APs
  with a nontransmitting BSS and FILS Discovery or unsolicited broadcast
  Probe Response support. For example, ath11k advertises both discovery
  features on 6 GHz-capable radios and exposes multiple-BSSID
  capability. [ath11k capability registration](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath11k/mac.c:10623)
- **8.2 Record:** An AP manager supplies the relevant update for a
  nontransmitting profile. The path is configuration-dependent and
  deterministic. The nl80211 operations require `CAP_NET_ADMIN` in the
  relevant namespace. Deployment frequency is unverified. [nl80211
  command permissions](/home/sasha/linux-
  cve/net/wireless/nl80211.c:19893) · [Capability
  enforcement](/home/sasha/linux-cve/net/netlink/genetlink.c:1186)
- **8.3 Record:** **MEDIUM** severity. The verified failure is that the
  kernel accepts inappropriate per-BSS discovery state and can issue the
  corresponding firmware command. I found no evidence of a crash,
  security impact, client connectivity failure, or on-air transmission
  attributable to this bug.
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  prevents a concrete driver misconfiguration from a documented
  userspace behavior. The tested change affects only updates for the
  nontransmitting role and preserves the successful return that existing
  AP managers depend on.

### Phase 9 — Stable rules and decision

**9.1 Record:** The strongest evidence for backporting is the
combination of a confirmed hostapd behavior, a reachable ath11k
firmware-command path, and a two-condition fix that applies and builds
locally. The limiting evidence is that some drivers already guard the
operation and no hardware incident was documented. The decision does not
depend on an assumed firmware response or client failure.

**9.2 Record:** I checked the candidate against the local stable rules,
which include concrete functional defects among eligible fixes. [Stable
kernel rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Role established before use,
patched object compiled, focused before-and-after tests passed. |
| Fixes a real bug affecting users | PASS | Hostapd supplies the
settings, and local mac80211 passes them toward drivers for the wrong
BSS role. |
| Important issue | PASS | Medium-severity AP configuration defect with
a verified path to firmware programming. |
| Small and contained | PASS | One file, two changed conditions, 18
insertions and 2 deletions including comments. |
| No new feature or API | PASS | Uses an existing role field and the
existing success return. |
| Applies to the local tree | PASS | Both hunks applied without
modification to v7.3.6. |

**9.3 Record:** No exception category is needed. This qualifies as a
functional bug fix.

**9.4 Record:** Backport the commit as written to this checkout.

**YES**

 net/mac80211/cfg.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 50b1ab7cf3842..070c421a41974 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -1158,7 +1158,15 @@ static int ieee80211_set_fils_discovery(struct ieee80211_sub_if_data *sdata,
 	struct fils_discovery_data *new, *old = NULL;
 	struct ieee80211_fils_discovery *fd;
 
-	if (!params->update)
+	/*
+	 * This configuration is only applicable to transmitting BSSes.
+	 *
+	 * Current user-space version may also set this for non-transmitting
+	 * BSSes. While this is not a valid configuration, to maintain the
+	 * compatibility with the existing user-space ignore the configuration
+	 * for non-transmitting BSS silently.
+	 */
+	if (!params->update || link_conf->nontransmitted)
 		return 0;
 
 	fd = &link_conf->fils_discovery;
@@ -1193,7 +1201,15 @@ ieee80211_set_unsol_bcast_probe_resp(struct ieee80211_sub_if_data *sdata,
 {
 	struct unsol_bcast_probe_resp_data *new, *old = NULL;
 
-	if (!params->update)
+	/*
+	 * This configuration is only applicable to transmitting BSSes.
+	 *
+	 * Current user-space version may also set this for non-transmitting
+	 * BSSes. While this is not a valid configuration, to maintain the
+	 * compatibility with the existing user-space ignore the configuration
+	 * for non-transmitting BSS silently.
+	 */
+	if (!params->update || link_conf->nontransmitted)
 		return 0;
 
 	link_conf->unsol_bcast_probe_resp_interval = params->interval;
-- 
2.53.0

