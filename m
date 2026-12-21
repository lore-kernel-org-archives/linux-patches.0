Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875191;
	b=mo/W1pxVRbG85zaD4z49BVgXuhrky5L402BNiSfkLtkN5PiC+meAND7grRJq7iYKg8S2
	 NMKYnghVhwiYklSkbu8lqNz24P8tDLfknNQgMtGn3J8tBHb28UoCrbF54zohf1+VtOqza
	 VHxDeU4d6R/BHWo2vZp7D6JezfwQX6AXL0qnKYrp1VP7dKlxv9xKA45J0s1/Fi1pvn9dd
	 B3m2NFx9FYyfBK6yflW7/mKIu9EAtgQ4/gp5+MxIK9UWRBrEqD6q/9igXA4n6Ja2GVsfJ
	 tf4SKnrob6pxiaf+cUZsaAV3JfN2B/h6bd4DynX1m6M0uuan+8ToPbZe2Xr1sgfauBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NFg9GzjHzNRwLI6EbBiOifw3YQwtlv2WOozfQqjLqEQ=;
	b=jUXt7Ug2Tx9raUxEU0U41dJsOCPNmc0omnogJH+6EejubGBhEBd1SsSzhBFsau/Sqg+N
	 D7WQ99WxSo8KzRab8ZFoK6/NPSFhsM3yHBdvO/S0DrYyfOTSA1zsYVEQXjYGoKsNSABNa
	 gd1rL0o3H/LsKHfvYKmdfzlQPE5Z87v3Dc1Z16VSj9uKQWDiHfRtN6FxuCUlsm4Uz4yIA
	 FD15nLyOrCozH1zstBuzNYN3RSQ1+P+AwY69GIemWdyG+Da4RB3mdlUe8C2oVi3VcIPrY
	 PV0Bjk8SSiuXCd2KOR+kybV263ATPT3iWg/Y0I6ke0+AmmPV3eK8fYXE+XkthLVPmWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UznQm0pQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3A2608B3CB;
	Mon, 21 Dec 2026 17:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UznQm0pQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F551F000D9;
	Mon, 21 Dec 2026 17:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875190;
	bh=NFg9GzjHzNRwLI6EbBiOifw3YQwtlv2WOozfQqjLqEQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UznQm0pQ8Q8zIRpNKmrw3JpStVgZpNXhjXGmfbAW1aQx95AalgM2Mwq6FcW8rhgQM
	 9v7CnV7vuxm54ahLPnjkYqePxOlWDANfMfGMhOok3fzJ+5vY5RHM3R/fprz0vwlVGF
	 B50birHUBlkwZdZYeTmO0jafASsnZTR4bYH9QY0zX21f4trMwOHXjPN8hBsxcYr+oQ
	 kNWjxA0DlHr1HWFhB2KEtOtaq68W3BvqgRuqrbvzQ9E2McdnJ0RQFD4BUb86jf9L3j
	 S8x/5LBw/FkEByuaXfHMGRpPNPMBVsxB+BFPv17zJKqYMU/a4N9XAz2NnQc2ESAWQz
	 vvGvGm4o5sDbw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ilan Peer <ilan.peer@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: cfg80211: do not use NAN beacons to update the BSS table
Date: Mon, 21 Dec 2026 12:06:46 -0500
Message-ID: <20261221171316.1184659-1091-sashal@kernel.org>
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

From: Ilan Peer <ilan.peer@intel.com>

[ Upstream commit 41da18108d25fb487c503c9a63b72cc543a9e72a ]

As NAN beacons have a different structure compared to beacons
defined in the IEEE802.11 specification, e.g., they do not contain
a SSID element etc., they cannot be used to update the BSS table.

Add a utility function to check if a frame is a NAN beacon and
use it do return early in cfg80211_inform_bss_frame_data().

Signed-off-by: Ilan Peer <ilan.peer@intel.com>
Link: https://patch.msgid.link/20261005084458.3666739-5-ilan.peer@intel.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `41da18108d25` to the checked-out v7.3.6 tree.** An ordinary
mac80211 receiver can put a neighboring Wi-Fi Aware (NAN) cluster into
the scan cache, and `NL80211_CMD_GET_SCAN` can then report that cluster
as a wireless network. The fix prevents that incorrect result without
requiring the rest of the NAN Instant Communication series. It applied
cleanly, the patched scan code compiled, and the classifier passed 52
focused tests.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` confirmed the `wifi: cfg80211:` prefix and
  the action “do not use.” The stated intent is to exclude NAN beacons
  from BSS table updates.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ilan Peer
  <ilan.peer@intel.com>`, the `Link` to the submission, and `Signed-off-
  by: Johannes Berg <johannes.berg@intel.com>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc`
  trailers. [Original submission](https://patch.msgid.link/2026100508445
  8.3666739-5-ilan.peer@intel.com)
- **1.3 Record:** The author explains that NAN beacons have a different
  element layout and omit the SSID. The reported defect is their use as
  BSS observations. The message gives no crash, reproduction procedure,
  affected release, or user count.
- **1.4 Record:** The fix is explicit. The new helper implements the
  test needed to correct an existing scan result.

### Phase 2 — Diff and code flow

- **2.1 Record:** `git show --numstat --patch` found two hunks.
  `include/linux/ieee80211-nan.h` gains 26 lines for
  `ieee80211_is_nan_beacon()`. `net/wireless/scan.c` gains four lines in
  `cfg80211_inform_bss_frame_data()`. Total scope is 30 additions and
  zero removals.
- **2.2 Record:** The first hunk recognizes a beacon by its subtype, NAN
  cluster BSSID prefix, and first vendor information element. The second
  returns `NULL` on a match, before tracing, parsing, allocation, or
  cache update. Previously the same frame took the ordinary beacon path.
- **2.3 Record:** This is a classification bug. The local cache accepts
  a beacon without an SSID. In particular, `cfg80211_combine_bsses()`
  returns success when the SSID element is absent, allowing its caller
  to proceed to insertion. [Missing-SSID handling](/home/sasha/linux-
  cve/net/wireless/scan.c:1798) · [BSS insertion](/home/sasha/linux-
  cve/net/wireless/scan.c:2126)
- **2.4 Record:** The helper checks that the six bytes it inspects after
  the fixed beacon header are present. It uses unaligned reads and
  requires both the cluster prefix and the NAN vendor type. The
  principal regression risk is dropping a legitimate scan result. The
  existing hwsim receiver uses the same identifying fields, and the
  negative classifier tests passed. [Existing hwsim
  checks](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_nan.c:282)

### Phase 3 — Git history and prerequisites

- **3.1 Record:** Line-limited `git blame`, `git show`, and release-tag
  ancestry checks trace generic frame ingestion to `2a5193119269`, first
  released in v2.6.30, and the current forwarding call to
  `7e899c1d6f0d`, first released in v6.9. A concrete in-tree producer of
  these NAN beacons arrived in `42d3002bc323`, first released in v7.2.
  These dates establish that both paths predate this checkout. The first
  release affected by an external NAN transmitter is unverified.
- **3.2 Record:** No `Fixes` target was supplied. The blame results
  establish history without attributing the protocol oversight to a
  particular refactor.
- **3.3 Record:** The path-limited 20-commit history includes hidden-BSS
  ownership and grouping fixes, stale-entry handling, S1G processing,
  and NAN header definitions. The candidate belongs to a series, but the
  local scan path already exists independently.
- **3.4 Record:** Author-limited history shows Ilan Peer previously
  implemented cfg80211 NAN cluster-ID storage (`1884e2594b08`) and
  action-frame support (`78e3bd0133f1`). `MAINTAINERS` lists Johannes
  Berg, the committing maintainer, and the linux-wireless list.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:112)
- **3.5 Record:** Searches by function and subject, inspection of the
  local headers, and the isolated build found no missing prerequisite.
  Later series patch `37c7e192b3c5` reuses this helper in hwsim. The
  dependency runs from that later patch to this one.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c 41da18108d25` matched v3 patch 04/11 by
  patch ID. `b4 dig -a` found v2 and v3, and their patch IDs are
  identical. The original seven-patch thread shows Berg requested a
  split, questioned running the classifier on every received frame, and
  asked why a general BSS rule lived in mac80211. Peer moved it to
  cfg80211. The v2 discussion concerned the series base, and v3 was
  rebased. No later revision or outstanding objection to this hunk
  surfaced. [Original review](https://lore.kernel.org/linux-wireless/132
  7040865acb1ef04142b28b7aa6c878c692123.camel@sipsolutions.net/) · [v3
  cover letter](https://lore.kernel.org/linux-
  wireless/20261005084458.3666739-1-ilan.peer@intel.com/)
- **4.2 Record:** `b4 dig -w` identified Ilan Peer, Johannes Berg, and
  `linux-wireless@vger.kernel.org`. Berg’s substantive review is
  documented in the original thread.
- **4.3 Record:** The commit link resolves to the submission. Archive
  searches found patch and pull-request discussions. I found no separate
  user incident, sanitizer report, or affected-user count.
- **4.4 Record:** The retrieved series covers Instant Communication
  configuration, beacon registration and delivery, and hwsim support.
  Patch 04 changes only admission to the existing BSS cache. The split
  requested in review and the standalone build both support taking it
  independently.
- **4.5 Record:** Stable-list and stable-recipient searches returned no
  matching nomination or objection. Direct web access to lore returned
  access errors. I retrieved the threads and ran the archive searches
  through `b4` instead.

### Phase 5 — Callers, callees, and reachability

- **5.1 Record:** Source inspection identified one added function,
  `ieee80211_is_nan_beacon()`, and one changed caller,
  `cfg80211_inform_bss_frame_data()`.
- **5.2 Record:** A source search found direct callers in mac80211 scan
  updates, mac80211 IBSS joining, two wil6210 firmware-event paths, and
  the `cfg80211_inform_bss_frame()` wrapper. WILC1000 and rtl8723bs use
  the wrapper. The mac80211 receive-side caller uses `GFP_ATOMIC` and
  handles a `NULL` result. [mac80211 caller](/home/sasha/linux-
  cve/net/mac80211/scan.c:230) · [Wrapper](/home/sasha/linux-
  cve/include/net/cfg80211.h:8295)
- **5.3 Record:** The helper reads frame fields without allocating or
  taking a lock. On the existing path, `cfg80211_inform_bss_data()`
  calls `cfg80211_inform_single_bss_data()`, which copies the elements
  and calls `__cfg80211_bss_update()` under `bss_lock`. [Cache update
  path](/home/sasha/linux-cve/net/wireless/scan.c:2327)
- **5.4 Record:** I traced beacon reception through
  `ieee80211_scan_rx()` and `ieee80211_bss_info_update()` into cfg80211.
  A broadcast beacon on an enabled channel can take this path with an
  ordinary interface open. The receiver needs no NAN interface. On the
  userspace side, `nl80211_dump_scan()` walks the BSS list, and
  `nl80211_send_bss()` emits the BSSID and information elements. This
  establishes how a spurious entry reaches scan clients. [Receive
  dispatch](/home/sasha/linux-cve/net/mac80211/rx.c:5434) · [Scan
  admission](/home/sasha/linux-cve/net/mac80211/scan.c:277) · [Scan
  dump](/home/sasha/linux-cve/net/wireless/nl80211.c:12584)
- **5.5 Record:** The local hwsim transmitter builds both discovery and
  synchronization beacons with a broadcast destination, cluster BSSID,
  and a leading NAN vendor element, without an SSID. Its receiver
  already recognizes this layout. Drivers that submit decomposed BSS
  data directly bypass the changed full-frame entry point. [Beacon
  construction](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_nan.c:695)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD`, the top-level Makefile, and `git
  show -s HEAD` identify **v7.3.6**, commit `1a0388846138`. Its frame
  handler forwards qualifying beacons without a NAN check. [Local frame
  handler](/home/sasha/linux-cve/net/wireless/scan.c:3319)
- **6.2 Record:** `git apply --check --verbose` accepted both hunks,
  with a one-line offset in `scan.c`. I applied the patch to temporary
  copies and compiled the patched `scan.o` against this checkout’s
  configured x86-64 headers. No source adjustment was needed.
- **6.3 Record:** The path-limited history search and inspection of the
  current code found no equivalent cache filter. `git diff --exit-code
  HEAD` confirmed the two checkout files were unchanged by verification.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**. cfg80211 provides the wireless
  configuration and scan interface. The change affects drivers reporting
  complete beacon frames. [cfg80211 Kconfig](/home/sasha/linux-
  cve/net/wireless/Kconfig:17)
- **7.2 Record:** The most recent 20 commits under `net/wireless/` show
  active maintenance, including scan-cache, regulatory, and NAN fixes.
  The file history and call trace establish that this particular path
  predates the Instant Communication work.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is Wi-Fi users whose driver
  passes received NAN beacons through the full-frame reporting path. A
  neighboring NAN transmitter is sufficient.
- **8.2 Record:** Receipt of a qualifying beacon on the channel is the
  trigger. It requires neither a timing race nor a local process
  starting NAN. `GET_SCAN` exposes cached results without the
  administrative flag required by `TRIGGER_SCAN`. Deployment frequency
  is unverified. [nl80211 command registration](/home/sasha/linux-
  cve/net/wireless/nl80211.c:20028)
- **8.3 Record:** **MEDIUM correctness impact.** A scan client can
  receive an entry for a cluster that supplies no BSS. That entry also
  consumes a slot in the bounded cache. At capacity, inserting it can
  expire the oldest eligible entry. I found no evidence of a crash,
  security impact, or observed connection failure. [Cache
  limit](/home/sasha/linux-cve/net/wireless/scan.c:73) · [Eviction
  logic](/home/sasha/linux-cve/net/wireless/scan.c:493)
- **8.4 Record:** **Moderate benefit, low regression risk.** Filtering
  before insertion corrects an externally observable result. Tests
  against the compiled helper covered all 42 shorter-than-minimum
  lengths, both ends of the cluster range, a minimum-length match,
  ordinary SSID-first beacons, probe responses, S1G beacons, and
  mismatched vendor fields. All 52 cases passed.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** Evidence for backporting is the verified receive-to-
  userspace path, an existing in-tree producer, maintainer review of the
  filter placement, clean application, successful compilation, and
  focused tests. The limiting factors are the hardware-dependent
  exposure and moderate severity. **Unverified:** field prevalence and
  end-to-end behavior on a running radio. The user-visible consequence
  was established by tracing the local code.
- **9.2 Record:** I checked the six criteria against the local stable
  rules, which expressly allow real user-visible correctness problems.
  [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matches the existing hwsim
classifier. Patched object compiled and 52 classifier cases passed. |
| Fixes a real user-facing bug | PASS | The local receive path admits
the entry and the scan dump exposes it. |
| Important enough for stable | PASS | Public scan results can contain a
nonexistent network, and the entry competes for bounded cache space. |
| Small and contained | PASS | 30 added lines across two files, with one
filtering call site. |
| No new feature or public API | PASS | Internal predicate and early
return. No userspace interface change. |
| Applies to the local tree | PASS | Clean application and successful
compilation on v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  scan-result correctness fix.
- **9.4 Record:** Backport this commit alone to v7.3.6. The existing
  scan path benefits independently of NAN Instant Communication support.

**YES**

 include/linux/ieee80211-nan.h | 26 ++++++++++++++++++++++++++
 net/wireless/scan.c           |  4 ++++
 2 files changed, 30 insertions(+)

diff --git a/include/linux/ieee80211-nan.h b/include/linux/ieee80211-nan.h
index 455033955e545..b332a94671ba0 100644
--- a/include/linux/ieee80211-nan.h
+++ b/include/linux/ieee80211-nan.h
@@ -74,4 +74,30 @@ struct ieee80211_nan_anchor_master_info {
 	     _attr = (const struct ieee80211_nan_attr *)		\
 		(_attr->data + le16_to_cpu(_attr->length)))
 
+static inline bool ieee80211_is_nan_beacon(const struct ieee80211_mgmt *mgmt,
+					   size_t len)
+{
+	const struct element *elem;
+
+	/* The NAN IE is at least 6 octets */
+	if (len < offsetofend(struct ieee80211_mgmt, u.beacon) + 6)
+		return false;
+
+	if (!ieee80211_is_beacon(mgmt->frame_control))
+		return false;
+
+	/* NAN Cluster IDs range from 50-6F-9A-01-00-00 to 50-6F-9A-01-FF-FF */
+	if (get_unaligned_be32(mgmt->bssid) != ((WLAN_OUI_WFA << 8) | 0x01))
+		return false;
+
+	elem = (const struct element *)mgmt->u.beacon.variable;
+	if (elem->id != WLAN_EID_VENDOR_SPECIFIC ||
+	    elem->datalen < 4 ||
+	    get_unaligned_be32(elem->data) !=
+	    (WLAN_OUI_WFA << 8 | WLAN_OUI_TYPE_WFA_NAN))
+		return false;
+
+	return true;
+}
+
 #endif /* LINUX_IEEE80211_NAN_H */
diff --git a/net/wireless/scan.c b/net/wireless/scan.c
index 319d9624b595d..7e9654fc06663 100644
--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -3340,6 +3340,10 @@ cfg80211_inform_bss_frame_data(struct wiphy *wiphy,
 	if (WARN_ON(!wiphy))
 		return NULL;
 
+	/* NAN beacons are not a BSS, don't add to the BSS table */
+	if (ieee80211_is_nan_beacon(mgmt, len))
+		return NULL;
+
 	BUILD_BUG_ON(offsetof(struct ieee80211_mgmt, u.probe_resp.variable) !=
 		     offsetof(struct ieee80211_mgmt, u.beacon.variable));
 
-- 
2.53.0

