Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874248;
	b=A1x+11lLCce/34EcbqNHjURpYUNRx4oEDC4ZQ9aWLiDaxDzoBhT8UCd6791Ku2Hu4kkY
	 Ynq8nuIvR3bQTZXHbjaDVm5ucjVSk7l7FUYxVMNRMte55XWDAqfc6zed+O3GBqHrajXgu
	 8dpGZDxxNVZhR5UjM86W5fGc99ye6utI4M+JkGMuNXwaKSZwoZ7X5QyRtVJmqt8ZgpDmo
	 Qn7zyDERCBqUihWbCSDnvKHFoGAY1vyX9ntwNQ5XYjkDJxwfjjGA0O0Sb7DwibpgOJbC0
	 m7LYj2Rb/oBtxyoSsFD0QPI/LH2/aIwi1lZwgMTAXe/gYCxyDKlSDlfJ6zPNt4ol2hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874248;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=kH0h7YYwYN4jv8YE0JPsT6nSQWHgWXXMp1aOKAQ3cNA=;
	b=OHhw0/E3yJN+Roqr3n6fmk1qUA7yxw7mRtDvn791Y8Q6pqbZ+/A86ruz5J/ii14DDhEX
	 dYeSRlk0MDRm/zhIvWOEtkcV+El1ffI7vatRS6RYVd7VD2cQuprHbnc0KO6kBS2u8jw6A
	 CpCiiOdXpiK6+c3Kp6jfruCIXwHx9xeeUSN+AAW93BopIRZCD1NpWlfyzCg+bzxUajzGx
	 /eFUM4Hub3QbVRu0EWKGboc6AcAZ06Am+3gNqq/mRFNYOv3ow95XFVKUguhHUk+temVLN
	 t0LSk4sIBjssldAXX6kPBKFB7rcyCo7/hapEKXTvXb7QvojErjHIhs+mq1IWpqvgw8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isc3j6ev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DB060987C6;
	Mon, 21 Dec 2026 17:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isc3j6ev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6002A1F000D9;
	Mon, 21 Dec 2026 17:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874248;
	bh=kH0h7YYwYN4jv8YE0JPsT6nSQWHgWXXMp1aOKAQ3cNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=isc3j6evN2twzfT+uXcjAGdyyVQC0+2YZW9lic3uiUIsemilCJ5TkVtjEOwkNNd6M
	 IG7B5tLDKTxx7Ixma6ql6Q8h3neuOFj4gNBDNh8RMq2CUHfgijU8+dDebUUZOMqFqq
	 E7Fs5BSEtOQhvznYwvzUBGVzQTEV0QNHMFXlRYYlkjgz3KbkW7RjQYMN+iJMUuW6hT
	 0QHxrneS3M3SZ4ofdhB4Vhyc9Hx+RvhyFi4BiOCPv2ffMZENwiSSYmPo3dP9YnNQG4
	 YcxauV+aiyouRCYVNn9eaDVxaVmDJeGXUjI0dSDP9k8aOU4GHEFQIL4sJRtrSJ8ySW
	 aerciM9ud0LNQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] wifi: ieee80211: fix FTM bufferable check
Date: Mon, 21 Dec 2026 11:57:56 -0500
Message-ID: <20261221171316.1184659-561-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 94fe252cd763c3e09399dea3fd28e555090599f5 ]

The FTM action frames don't have a protected dual, in
fact their numbers are assigned otherwise. Remove the
wrong check.

Link: https://patch.msgid.link/20260916120232.d3c05305173e.I3855653e49311b0752b9fcdf9d5c6373408a14da@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `94fe252cd763` to the checked-out v7.3.6 tree.** The local
kernel misclassifies two Protected Dual action codes as non-bufferable
Fine Timing Measurement (FTM) frames. That decision makes mac80211
bypass a sleeping station’s transmit buffer. On the MT7603 power-save
loopback path, it can cause the driver to discard the frame. The
upstream patch applies cleanly, and testing the compiled helper
confirmed that only the intended classifications change.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: ieee80211`. Action verb `fix`. The
  stated intent is to restrict the FTM buffering exception to Public
  action frames.
- **1.2 Record:** The complete trailers are `Link:` to the [original
  patch submission](https://patch.msgid.link/20260916120232.d3c05305173e
  .I3855653e49311b0752b9fcdf9d5c6373408a14da@changeid) and `Signed-off-
  by: Johannes Berg <johannes.berg@intel.com>`. There are no other
  trailers.
- **1.3 Record:** Berg explains that FTM Request and Response have no
  protected dual and that their numeric values have other assignments in
  that category. The message gives no affected version, incident report,
  reproducer, or crash trace.
- **1.4 Record:** This is an explicit protocol-correctness fix. The
  removed condition determines how callers handle a frame.

### Phase 2 — Diff analysis

- **2.1 Record:** One hunk changes `ieee80211_is_bufferable_mmpdu()` in
  `include/linux/ieee80211.h`, with one insertion and two deletions.
- **2.2 Record:** Before the patch, both Public category 4 and Protected
  Dual category 9 reached the FTM action-code comparison. After the
  patch, only Public frames reach it. For a sufficiently long Action
  frame, the complete behavior change is:

  | Category | Action code | v7.3.6 | With patch |
  |---|---:|---|---|
  | Public | 32 or 33 | Non-bufferable | Non-bufferable |
  | Protected Dual | 32 or 33 | Non-bufferable | Bufferable |

- **2.3 Record:** The bug is a category-dependent interpretation error.
  The code used the Public meanings of action codes 32 and 33 while
  examining a different category. The IEEE assigned-numbers database
  confirms the two Public assignments. [IEEE 802.11 assigned-numbers
  database, `PublicActionFrames`
  sheet](https://mentor.ieee.org/802.11/dcn/11/11-11-0270-81-0000-ana-
  database.xls)
- **2.4 Record:** The change is surgical. I compiled the original and
  patched helpers against the local headers and compared 16,777,216
  inputs. Exactly four results differed: the two affected action codes,
  each with the frame-control Protected bit clear and set. All results
  matched expectations, including frames one byte short of the action-
  code boundary.

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the category condition to
  `2c9abe653bc5`, “wifi: ieee80211: correctly mark FTM frames non-
  bufferable.” Its diff introduced both the intended Public FTM
  exception and the erroneous Protected Dual check. Ancestry checks
  place its first mainline release at v6.4 and confirm it is in local
  `HEAD`.
- **3.2 Record:** The candidate has no `Fixes:` trailer to follow. I
  inspected the blame-identified introducing commit directly.
- **3.3 Record:** Local header history includes `08e6183ed256`, which
  moved the action-code field, and `ac798f757d64`, which changed
  association-frame transmit queue handling. Neither corrected this
  predicate. The candidate is a standalone patch.
- **3.4 Record:** `MAINTAINERS` lists Johannes Berg for both 802.11 and
  mac80211. His path-limited history includes the original FTM buffering
  change and other mac80211 transmit fixes. He authored and committed
  this correction. [802.11 maintainership](/home/sasha/linux-
  cve/MAINTAINERS:112)
- **3.5 Record:** No missing prerequisite surfaced. The local header is
  byte-for-byte identical to the candidate’s parent header, and the diff
  uses only existing fields and constants.

### Phase 4 — Mailing list and external research

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. `b4
  dig -a` found only v1. The retrieved thread contained one message, the
  patch itself, with no reviewer reply, objection, or stable nomination.
  [Original submission](https://patch.msgid.link/20260916120232.d3c05305
  173e.I3855653e49311b0752b9fcdf9d5c6373408a14da@changeid)
- **4.2 Record:** `b4 dig -w` and the message headers identify Berg as
  sender, `linux-wireless@vger.kernel.org` as recipient, and Berg’s
  Intel address on Cc. The appropriate subsystem list received it. No
  independent reviewer is recorded.
- **4.3 Record:** The link leads to the patch. I found no separate user
  or syzbot bug report establishing field incidence. Syzbot **CI**
  independently records passing patched KASAN build, boot, and fuzz
  checks, with no findings. [CI results for this patch](https://ci.syzbo
  t.org/series/611f4d51-cd20-4bcd-b772-55fe9c3f4371)
- **4.4 Record:** The submission contains one patch. The broader archive
  search also found the older series that introduced FTM buffering,
  which the local tree already contains.
- **4.5 Record:** No stable-specific technical discussion surfaced in
  the broader archive search. Direct stable-inbox queries returned HTTP
  403 or 404, so I could not independently verify the absence of a
  separate discussion.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The only modified function is
  `ieee80211_is_bufferable_mmpdu()`. [Local
  implementation](/home/sasha/linux-cve/include/linux/ieee80211.h:2401)
- **5.2 Record:** A checkout-wide `git grep` found eight call sites in
  seven functions:

  | Local caller | How it uses the result |
  |---|---|
  | mac80211 `ieee80211_tx_h_unicast_ps_buf` | Sets
  `IEEE80211_TX_CTL_NO_PS_BUFFER` and bypasses the sleeping station’s
  queue on a false result. |
  | mac80211 `ieee80211_get_txq` | Uses the result at two sites when
  choosing a station or interface management transmit queue. |
  | iwlwifi `iwl_mvm_get_ctrl_vif_queue` and `iwl_mld_get_tx_queue_id` |
  Uses the classification in AP/ad-hoc transmit queue selection. |
  | mt76 `mt76_txq_schedule_pending_wcid` | Uses the classification when
  selecting `MT_TXQ_PSD`. |
  | MT7603 `mt7603_rx_loopback_skb` | A false result reaches
  `dev_kfree_skb()`. A bufferable management frame proceeds to the
  station’s power-save queue. |
  | Morse Micro `mm81x_tx_h_fill_info` | Uses a false result to set the
  firmware no-power-save-buffer flag. |

- **5.3 Record:** The helper reads frame control, checks management
  subtype and minimum length, then reads category and action code. It
  performs no allocation, locking, I/O, or packet mutation. [Helper and
  guards](/home/sasha/linux-cve/include/linux/ieee80211.h:2401)
- **5.4 Record:** I traced an on-channel userspace management
  transmission from `NL80211_CMD_FRAME` through
  `cfg80211_mlme_mgmt_tx()`, mac80211’s `ieee80211_mgmt_tx()`, and the
  transmit handlers to `ieee80211_tx_h_unicast_ps_buf()`. For an AP
  sending this category, the path checks for a known destination
  station. The netlink operation requires `CAP_NET_ADMIN` in the
  applicable namespace. [Netlink operation](/home/sasha/linux-
  cve/net/wireless/nl80211.c:20205) · [AP station
  check](/home/sasha/linux-cve/net/mac80211/offchannel.c:865) · [Power-
  save decision](/home/sasha/linux-cve/net/mac80211/tx.c:443)
- **5.5 Record:** Two sibling helpers corroborate the correction.
  `ieee80211_is_protected_dual_of_public_action()` explicitly excludes
  both FTM codes, and `ieee80211_is_ftm()` requires a Public action
  frame. [Protected-dual check](/home/sasha/linux-
  cve/include/linux/ieee80211.h:2511) · [FTM response
  check](/home/sasha/linux-cve/include/linux/ieee80211.h:2714)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. The faulty comparison is present
  at [ieee80211.h line 2424](/home/sasha/linux-
  cve/include/linux/ieee80211.h:2424).
- **6.2 Record:** `git apply --check --verbose` succeeded. Local `HEAD`
  and the upstream parent both have header blob
  `26e67403886542ae03a6fc810ecd377f8ce3e089`. I also compiled the local
  `net/mac80211/tx.c` with each header successfully. No backport
  adjustment is needed.
- **6.3 Record:** The local predicate, its active callers, and the path-
  limited history show that this tree still makes the erroneous
  buffering decision.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT.** The affected code is shared 802.11
  management-frame handling used by mac80211 and multiple wireless
  drivers. [mac80211 configuration](/home/sasha/linux-
  cve/net/mac80211/Kconfig:2)
- **7.2 Record:** The latest 20 local `net/mac80211/` commits show
  active maintenance, including transmit queue scheduling, encryption
  tailroom, and transmit-status fixes. Blame independently establishes
  that this particular condition dates to 2023.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is Wi-Fi configurations that
  transmit these Protected Dual actions through a caller that uses the
  buffering decision. An AP delivering management traffic to a power-
  saving station is a verified example.
- **8.2 Record:** Misclassification requires a complete Action header
  with category 9 and code 32 or 33. The mac80211 buffer bypass
  additionally requires a station in a relevant power-save state. Field
  frequency and an unprivileged trigger are unverified.
- **8.3 Record:** **MEDIUM.** The verified consequences are incorrect
  queue handling and, on the MT7603 loopback branch, disposal of an
  affected management frame. This is a functional delivery failure. I
  found no evidence of a crash, corruption, or security impact. [MT7603
  classification and drop path](/home/sasha/linux-
  cve/drivers/net/wireless/mediatek/mt76/mt7603/dma.c:81)
- **8.4 Record:** **Targeted benefit, very low regression risk.** The
  patch restores buffering eligibility where callers can use it. The
  compiled comparison bounds the behavior change to two category/action
  combinations, and the local transmit code builds with the correction.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the live local bug,
  a concrete frame-discard path, agreement with sibling helpers, an
  exact preimage match, focused test coverage, and passing upstream CI.
  The limiting evidence is narrow exposure and no verified hardware
  incident or affected-user count.
- **9.2 Record:** Applying the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Sibling helpers, compiled
  classification test, and passing CI agree. |
  | Fixes a real bug affecting users | PASS | A reachable transmit
  decision bypasses buffering, and a driver path discards the frame. |
  | Important issue | PASS | Preventable management-frame loss meets the
  rule for a real functional problem. Severity is medium. |
  | Small and contained | PASS | One condition in one helper, `+1/−2`. |
  | No new feature or API | PASS | Only the category predicate changes.
  |
  | Applies to this tree | PASS | Exact preimage match, clean apply
  check, and successful caller compilation. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary correctness fix.
- **9.4 Record:** The verified delivery consequence and tightly bounded
  change justify backporting it to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | `git show` verified the subject, author, body, and two trailers. |
| 2 | `git show --numstat -p`, header inspection, and the IEEE Public
action table verified the hunk and constants. The compiled comparison
covered all category/code byte pairs, all frame type/subtype
combinations, both Protected-bit states, and lengths at and immediately
below the action-code boundary. All 16,777,216 cases passed after
correcting the temporary harness’s include path. |
| 3 | Line-limited `git blame`, `git show`, tag ancestry checks, and
path-limited file and author logs verified the introducing commit, first
release, later field move, and author history. `git merge-base --is-
ancestor` confirmed the correction is in mainline. |
| 4 | `b4 dig -c`, `-a`, and `-w` verified patch identity, revision, and
recipients. The first mbox download returned HTTP 503. A retry
succeeded, and parsing it yielded one message. Broader archive searches
and the patch-specific CI page supplied the remaining review and test
evidence. Direct stable-list search remained inconclusive. |
| 5 | Full-tree symbol search and inspection of each caller verified the
eight sites. Reading nl80211, cfg80211, mac80211, and generic-netlink
permission handling verified the transmit path and capability check. |
| 6 | `git describe`, Makefile inspection, blob comparison, `git apply
--check`, and compilation of both versions of the local mac80211
transmit object verified the target and clean applicability. |
| 7 | `MAINTAINERS`, Kconfig, and the 20-entry subsystem log verified
ownership, configuration scope, and maintenance activity. |
| 8 | Reading both the mac80211 power-save branch and the MT7603
queue/free branches verified the consequences. Over-the-air behavior on
hardware and deployment frequency remain unverified. |
| 9 | Compared the verified behavior, scope, tests, and local
applicability with `Documentation/process/stable-kernel-rules.rst`. |

**YES**

 include/linux/ieee80211.h | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/include/linux/ieee80211.h b/include/linux/ieee80211.h
index 26e6740388654..7fbc51f873ff1 100644
--- a/include/linux/ieee80211.h
+++ b/include/linux/ieee80211.h
@@ -2421,8 +2421,7 @@ static inline bool ieee80211_is_bufferable_mmpdu(struct sk_buff *skb)
 
 	/* action frame - additionally check for non-bufferable FTM */
 
-	if (mgmt->u.action.category != WLAN_CATEGORY_PUBLIC &&
-	    mgmt->u.action.category != WLAN_CATEGORY_PROTECTED_DUAL_OF_ACTION)
+	if (mgmt->u.action.category != WLAN_CATEGORY_PUBLIC)
 		return true;
 
 	if (mgmt->u.action.action_code == WLAN_PUB_ACTION_FTM_REQUEST ||
-- 
2.53.0

