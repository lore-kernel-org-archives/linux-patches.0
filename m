Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873594;
	b=01M5Rce9KHq3pvuI8rJv9wyvCaXd1zV52WNG0UYzwitjPegFi42U3J/yYOc4dFKkCrsW
	 yF41lTVurXsjGgLLNh90H6Sxidjy1Q4D529U0MuzGuq8kHxXcBx2PxkoE5Le+YS0b0qRK
	 14SGsl7aj7ojmKW5TSUvgB7Rltj2m7uC1AnrUo/laRlTEl8bN+E/HXH9e9mdUUpp62k3T
	 cdHE+ag7+dXR7KSyP7Bh7bMgbvu5TyE69UIbcddf2GPN2L95lQ1CzwM+DcTkokQkj7059
	 mWScqqF4yue2QX1KgO7eLV0Tm9z8RaigMU+tBKsW9mffPlD57+1sL7TO5JHTQIJg5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cVAmzNcoOUydQf+j8lTDCZzaKpF+cWGDKEvFs4lllo0=;
	b=tJ3nFtDUQq+E6ccMDmAeJQpMCnHXKOR3Mr4wcwnVxX78+zg/NGzcCZB3NwdaZjD6qEb4
	 9SAsy4l/EgaqEiYXqeDhT1+viqZna+1I+Ac64R5GTXNvaRz1JscpPC8F7OFwSpPiBcnGe
	 Q/gyfE3DZLv/t5K+mV4MkY0xyLbOthyQUtWJ5/csmTQ9Vi/ME54mVKgVCxx7fCwJdU0GE
	 vR/LYPQesAS1JKMHo9UPzCmSHjjr9Ber9tF51aMFK7OgS4zv3l8C/lqqHNAA3PeJtQiQ6
	 y2K7LWkpb6yu4YIbp8IUA4stjfxP1jRQKm9IqoiYEIfev4gkdSIWPGR/42BFgbeRY2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQ819vfL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FC7606DA59;
	Mon, 21 Dec 2026 17:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQ819vfL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB6E1F000D9;
	Mon, 21 Dec 2026 17:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873594;
	bh=cVAmzNcoOUydQf+j8lTDCZzaKpF+cWGDKEvFs4lllo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BQ819vfLEGhXS4OTF8OeILNSNny6w4SnTAZ4WnrSsxCWmMp4C2smfsPh0raxnVaHp
	 RUapEWoMeri8DeOL94v1ESPZw5B01beZrEeHy3qULurWKKj1VgTZ8Y+fKamMgKRhwg
	 IqNP+4KevjBSRHhyca/fHIjnrxe0FSBS1ioqE2IdI2lDheEoGo2RWPa/hDVku3Gx5d
	 yFio6SZKBLXkxrX6qtLixbECBEDaYhQ5hef54D9f2+m0jkmpO+EgX+OdUAcqtr0EsY
	 8UN3K1APtKfxEel1agUm+iNpubolP5dMt7vTOzG9j3Ako60VjdZZ/ZI04nQhZncPbt
	 UrT3JL8RF2QGw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: mac80211: handle shorter S1G TIM when parsing elements
Date: Mon, 21 Dec 2026 11:52:08 -0500
Message-ID: <20261221171316.1184659-213-sashal@kernel.org>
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

From: Lachlan Hodges <lachlan.hodges@morsemicro.com>

[ Upstream commit 8662a5ecd6f991d81772f33d0fbec3050901c2f6 ]

An S1G TIM, unlike the regular TIM, can exclude both the bitmap
control and the PVB. As a result it's minimum length is actually 2.
Fix this by allowing a shorter TIM for S1G connections.

Suggested-by: Johannes Berg <johannes@sipsolutions.net>
Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Link: https://patch.msgid.link/20261008030939.474493-2-lachlan.hodges@morsemicro.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `8662a5ecd6f9` to the checked-out **v7.3.6** tree. Its access-
point code emits valid two- and three-byte S1G traffic indication maps
(TIMs), yet its station parser rejects both. The managed-station beacon
path already supplies S1G mode, so this commit independently restores
the advertised delivery traffic indication message (DTIM) count and
period. The separate scan-cache warning also needs companion commit
`44f2345f476cf`. [Local transmitter](/home/sasha/linux-
cve/net/mac80211/tx.c:5230) · [Local parser](/home/sasha/linux-
cve/net/mac80211/parse.c:447) · [Managed-station
caller](/home/sasha/linux-cve/net/mac80211/mlme.c:8130) · [Companion
submission](https://lore.kernel.org/linux-
wireless/20261008030939.474493-3-lachlan.hodges@morsemicro.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `wifi: mac80211`, verb `handle`. Accept the shorter TIM
format on S1G connections. |
| 1.2 Tags | `Suggested-by: Johannes Berg <johannes@sipsolutions.net>` ·
`Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>` · `Link:
https://patch.msgid.link/20261008030939.474493-2-
lachlan.hodges@morsemicro.com` · `Signed-off-by: Johannes Berg
<johannes.berg@intel.com>`. These are all four trailers. |
| 1.3 Body | S1G permits omission of both bitmap control and the partial
virtual bitmap (PVB). The remaining DTIM count and period occupy two
bytes. The author identifies the wrong minimum length. The message gives
no affected release, crash trace, or hardware test result. |
| 1.4 Hidden fix | Explicit protocol-correctness fix. The body says what
valid input the parser rejects and why. [Original
submission](https://lore.kernel.org/linux-
wireless/20261008030939.474493-2-lachlan.hodges@morsemicro.com/) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `net/mac80211/parse.c`, **+5/−2**. One hunk
in `_ieee802_11_parse_elems_full()`, confined to `WLAN_EID_TIM`. |
| 2.2 Before and after | Previously, every mode required four payload
bytes. The patch admits lengths 2 and 3 in S1G mode. Lengths 0 and 1
still produce `IEEE80211_PARSE_ERR_BAD_ELEM_SIZE`. Every other mode
retains the four-byte minimum. Successful parsing records the TIM
pointer and its actual length. |
| 2.3 Mechanism | The parser used the size of the **non-S1G** wire
format for S1G. A false size error prevents
`ieee802_11_parse_elems_full()` from copying either DTIM field from an
otherwise valid TIM. [TIM layout](/home/sasha/linux-
cve/include/linux/ieee80211.h:919) · [DTIM
extraction](/home/sasha/linux-cve/net/mac80211/parse.c:1164) |
| 2.4 Quality | The relaxed check matches the fields the parser reads.
The S1G bitmap reader returns before bitmap access at length 2. At
length 3 its bitmap start equals the element end, so its block loop
reads nothing. The patched parser compiled, and the focused boundary
test passed. [S1G bitmap reader](/home/sasha/linux-
cve/include/linux/ieee80211-s1g.h:537) · [Bounded block
loop](/home/sasha/linux-cve/include/linux/ieee80211-s1g.h:402) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame initially identifies `9d0480a7c05b`, which moved the
parser into `parse.c`. Following the line through its older locations
reaches `e7ec86f54e51`, which installed the generic `sizeof` check. The
S1G mismatch became reachable when `09a740ce352e` routed S1G station
beacons through that parser, first released in **v5.10**. |
| 3.2 Fixes target | No `Fixes:` trailer. The introduction point above
comes from blame, the S1G receive diff, and release ancestry. |
| 3.3 Related changes | The local tree contains `ee6360945483` for S1G
TIM encoding and `af72b5946d49` for emitting bitmap control with
buffered multicast traffic. They corroborate the two short forms. Recent
parser history showed no replacement for the receive-side size check. |
| 3.4 Author | Lachlan Hodges is a recurring S1G contributor. His local
history includes `af72b5946d49` and `5dc6975566f5` on S1G beacon
reception. `MAINTAINERS` names Johannes Berg, who suggested and signed
this patch. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:15661) |
| 3.5 Prerequisites | The local tree has the mode enum, parser
parameter, and managed-station caller needed by this hunk. Patch 2,
`44f2345f476cf`, supplies the mode to an additional caller in `scan.c`.
Patch 1 works independently for managed-station parsing. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID.
`b4 dig -a` found v1, posted October 8, 2026, as patch 1 of 2. The
matched mailbox contained the cover letter and both patches. It
contained no reviewer objection, revision request, or stable nomination.
[Series cover](https://lore.kernel.org/linux-
wireless/20261008030939.474493-1-lachlan.hodges@morsemicro.com/) |
| 4.2 Recipients | `b4 dig -w` listed Lachlan Hodges, Johannes Berg,
`linux-wireless@vger.kernel.org`, and `arien.judge@morsemicro.com`.
Berg’s maintainer sign-off is present in the commit. No `Reviewed-by:`
or `Tested-by:` trailer was recorded. |
| 4.3 Report | Patch 2 contains the author’s before-and-after
association log. The station reported a valid beacon as **“corrupt
beacon”**. The diagnostic disappeared with the series. The log shows an
association attempt and does not establish an association failure.
Independent reporter count and hardware prevalence are unverified.
[Author’s report](https://lore.kernel.org/linux-
wireless/20261008030939.474493-3-lachlan.hodges@morsemicro.com/) |
| 4.4 Series context | `ieee80211_inform_bss()` uses a wrapper that sets
`IEEE80211_CONN_MODE_HIGHEST`. Patch 2 derives the mode from the BSS
channel band. This explains why the scan diagnostic requires both
changes even though patch 1 corrects the managed-station path by itself.
[Scan caller](/home/sasha/linux-cve/net/mac80211/scan.c:79) ·
[Wrapper](/home/sasha/linux-cve/net/mac80211/ieee80211_i.h:2538) |
| 4.5 Stable discussion | Scoped stable-list searches for the subject
and for S1G, TIM, beacon, and corruption terms returned no matches. No
stable-specific objection or nomination was found in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `_ieee802_11_parse_elems_full()` is the sole modified
function. |
| 5.2 Callers | Its direct caller is `ieee802_11_parse_elems_full()`,
which invokes it for the outer elements and, when present, an overriding
profile. `ieee80211_rx_mgmt_beacon()` calls that wrapper with
`link->u.mgd.conn.mode`. [Parser calls](/home/sasha/linux-
cve/net/mac80211/parse.c:1143) · [Beacon caller](/home/sasha/linux-
cve/net/mac80211/mlme.c:8172) |
| 5.3 Callees and consumers | The changed TIM case calls no functions.
It records a pointer and length or a size error. The wrapper then copies
DTIM count and period. The station’s buffered-traffic check takes the
recorded length, as does the mesh caller. [DTIM
extraction](/home/sasha/linux-cve/net/mac80211/parse.c:1164) · [Station
consumer](/home/sasha/linux-cve/net/mac80211/mlme.c:8264) · [Mesh
consumer](/home/sasha/linux-cve/net/mac80211/mesh_ps.c:588) |
| 5.4 Reachability | An incoming S1G beacon goes through
`ieee80211_rx_h_ext()`, queued interface work, station extension-frame
dispatch, and `ieee80211_rx_mgmt_beacon()`. A station waiting for a
beacon before association copies a nonzero parsed DTIM period into its
managed-link state. The first-beacon configuration path also consumes
the parsed period and can fall back to 1 when it is missing. [RX
queue](/home/sasha/linux-cve/net/mac80211/rx.c:4145) · [Station
dispatch](/home/sasha/linux-cve/net/mac80211/mlme.c:8905) · [DTIM
update](/home/sasha/linux-cve/net/mac80211/mlme.c:8178) ·
[Fallback](/home/sasha/linux-cve/net/mac80211/mlme.c:8367) |
| 5.5 Similar patterns | The separate cached-beacon helper
`ieee80211_get_dtim()` already accepts two bytes to read these exact
fields. The local AP encoder writes count and period, omits both
optional fields when there is no buffered traffic, and emits only bitmap
control for multicast-only indication. [Cached-beacon
reader](/home/sasha/linux-cve/net/mac80211/mlme.c:6848) · [S1G
encoder](/home/sasha/linux-cve/net/mac80211/tx.c:5230) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and bug | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138e`. The Makefile independently reports 7.3.6. The local TIM
case still applies the four-byte minimum unconditionally.
[Makefile](/home/sasha/linux-cve/Makefile:2) · [Target
line](/home/sasha/linux-cve/net/mac80211/parse.c:448) |
| 6.2 Application | `git apply --check --verbose` succeeded with a four-
line offset. Applying to a temporary copy with zero fuzz also succeeded,
and the complete patched `parse.c` compiled with the checkout’s x86-64
build flags. No backport edit was required. |
| 6.3 Equivalent fixes | The two-byte check in `ieee80211_get_dtim()`
covers its own cached-IE path. The general parser retains the bug. The
companion scan change is absent from `HEAD` and also passed a separate
dry run. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — mac80211 station management and
beacon parsing. The changed behavior is confined to S1G mode. |
| 7.2 Activity | The latest 20 file-scoped and subsystem-scoped commits
show active maintenance, including beacon parsing, multi-link handling,
RX fixes, and power-management work. The four-byte test predates that
activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Stations using `CONFIG_MAC80211` on an S1G connection
whose AP sends a short TIM. |
| 8.2 Trigger | Ordinary beacon reception is sufficient. The checked-out
AP encoder produces a two-byte TIM with no buffered traffic and a three-
byte TIM for multicast-only indication. No timing race or local syscall
is required. Deployment frequency and a separate unprivileged local
trigger are unverified. |
| 8.3 Severity | **MEDIUM** — the receiver rejects valid protocol data
and can use a fallback DTIM period instead of the advertised value. DTIM
period is a power-save configuration input. The source and mailing-list
evidence establish neither packet loss nor a crash. [Power-save
consumer](/home/sasha/linux-cve/net/mac80211/mlme.c:3852) |
| 8.4 Risk versus benefit | **Meaningful benefit for affected stations,
low regression risk.** The only newly accepted mode/length combinations
are S1G at 2 and 3 bytes. The local transmitter generates both, and the
affected readers respect their lengths. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence weighed | **For inclusion:** local TX/RX disagreement,
reachable managed-station consumer, maintainer involvement, clean
application, successful object build and boundary test. **Limit:** patch
1 alone leaves the scan-cache warning. **Unverified:** independent
hardware testing, deployment prevalence, and any effect on packet
delivery. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** Source
inspection, compiled parser, focused test. **2. Real bug — PASS.** Local
TX emits data local RX rejects. **3. Important issue — PASS.** Incorrect
DTIM handling affects station power-save configuration and meets the
local rules’ functional-bug criterion. **4. Small and contained —
PASS.** One case, +5/−2. **5. No new feature or API — PASS.** Existing
S1G format. **6. Applies locally — PASS.** Zero-fuzz application and
successful compilation. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 Exceptions | None needed. This is a receive-side correctness fix
for an existing protocol. |
| 9.4 Decision | Include `8662a5ecd6f9` in v7.3.6. Its managed-station
benefit stands independently. Include `44f2345f476cf` alongside it to
address the documented scan-cache symptom as well. |

### Verification

- **Phase 1:** Matched the supplied message and all trailers against
  `git show 8662a5ecd6f9`. The local `master` search had no match; a
  file-scoped search of the upstream release-candidate history located
  the commit.
- **Phase 2:** Checked `git show --numstat`, the complete diff, the
  packed TIM definition, and both bitmap readers. Compiled a temporary
  copy of the complete patched parser. A separate executable tested the
  actual extracted old and new TIM cases and DTIM-copy code across **7
  modes × 256 lengths × 2 implementations = 3,584 cases**. It verified
  the error, pointer, length, count, and period. All passed. The initial
  compile used incomplete flags; the successful run used flags from the
  checkout’s generated Kbuild command.
- **Phase 3:** Followed `git blame` across the parser moves, inspected
  the original validation and S1G receive commits, and used `git merge-
  base --is-ancestor` to bracket the S1G introduction and confirm local
  ancestry. Checked recent file history, author history, related TX
  commits, and `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the cover
  letter and both patches from the matched mailbox. Direct web access to
  lore failed. Scoped `lei` queries succeeded after correcting temporary
  storage and query options. A wireless-list control query returned the
  original submission; the stable-list queries returned no matches.
- **Phase 5:** Used scoped source searches and read the RX queue,
  interface worker, station dispatch, mode assignment, parser calls,
  error propagation, DTIM consumers, cached-beacon reader, and S1G
  encoder.
- **Phase 6:** Checked `git describe HEAD`, the Makefile, the actual
  target lines, relevant ancestry, both patch dry runs, zero-fuzz
  application in scratch space, and the final diff. The reviewed
  checkout files were untouched. Initial sandbox startup failed because
  `/tmp` had exhausted its inodes; the checkout checks subsequently
  completed.
- **Phases 7–9:** Checked `CONFIG_MAC80211`, the latest 20 subsystem
  commits, the AP emission conditions, the DTIM fallback and power-save
  assignment, and the checkout’s stable rules. The runtime test covered
  the extracted parser logic. No end-to-end radio test was performed.

**YES**

 net/mac80211/parse.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/parse.c b/net/mac80211/parse.c
index 4388ea0ec0507..0a240670c658f 100644
--- a/net/mac80211/parse.c
+++ b/net/mac80211/parse.c
@@ -445,12 +445,15 @@ _ieee802_11_parse_elems_full(struct ieee80211_elems_parse_params *params,
 					IEEE80211_PARSE_ERR_BAD_ELEM_SIZE;
 			break;
 		case WLAN_EID_TIM:
-			if (elen >= sizeof(struct ieee80211_tim_ie)) {
+			if ((params->mode == IEEE80211_CONN_MODE_S1G &&
+			     elen >= 2 /* control/PVB are optional */) ||
+			    elen >= sizeof(struct ieee80211_tim_ie)) {
 				elems->tim = (void *)pos;
 				elems->tim_len = elen;
-			} else
+			} else {
 				elem_parse_failed =
 					IEEE80211_PARSE_ERR_BAD_ELEM_SIZE;
+			}
 			break;
 		case WLAN_EID_VENDOR_SPECIFIC:
 			if (elems_parse->skip_vendor)
-- 
2.53.0

