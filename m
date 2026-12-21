Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874448;
	b=whOXZNSRxITGdwwCy3qrFti4FIUwp4cF9LoQ/6b1yeBlxjaSytjs48+u7ZQS1lIUoSJM
	 MCJNIetwxteoG6REwXwbAqr5VRdFpDen9+eRYJtFpa1M2HpJ4+3WXRq7nfsdG/F8jCeIw
	 0ihUorbNcfvgyen80ZDxlXLHXeXYZT5oXzrYQmSVDp83e/Sl/B5IUD56oo/csP1N62ZJK
	 zw8D/CHUdgUds6VwGfLIDr/lMeofpMBUfE2gsoyEnrl3x97tocx7gERz0bYcv8iM94DvM
	 5ZqRZlnfeHNejbFuI1+gRO6kB1wSq4+5qw5w8LsrvB2gWDPYVCmf91gpp2/qejFUU7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KUgiohq5BGB8MQsnknW20dxggQpDTbFKHdccThas4ac=;
	b=AbxkPm6bnUwdnqLjNMKp/H+EuRgpuBpNQ64Vkri+3PZUlfnC3cYe5dhJ9ljvjpXmAuC8
	 6UEpnYcY1NXK8rtQBkzCfcC85UfM04MCrDR77SGcj/fQQqSZvZxKFLOHF6LnleLeghNRK
	 z44yKeGbIVZFEWEGZC59rCl3oaAcJITPtgPduYblELdD/YggJY+K2LI+nhhfyecXzxToU
	 rYsba+0gqlyPv7XYotb0JPELVGurA7eR3bh6jprjXGzXr55PQW+XvQzD1Ww8UvwOT5XbO
	 YfQdQhVQxlTqsCDWT0rf/9+YIWFqKi5xofBDdnQ0B6rHr3zN7EEQ7NYwUGU4Msgm+9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bz8478eT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98202606F16D;
	Mon, 21 Dec 2026 17:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bz8478eT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207B61F000DA;
	Mon, 21 Dec 2026 17:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874448;
	bh=KUgiohq5BGB8MQsnknW20dxggQpDTbFKHdccThas4ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bz8478eTcC8mVaf9tRUF44TOnGwBjUOLbvYvw/NdM5arYKHPMoTu/qoKANiY2hDcU
	 ddOS0rt7Y5WtpvFpRMvdCMtphtGuZ22YlMKd2JbEpwf9utmWA7dMc7FRewrpHlYQ57
	 10u/cvJ+tKkc23kAuq1VzuFmFZTocgbdeaDxfX3Grmau2pe5+uhLOYDaxO9BcwCzON
	 rZ4CEt26MKaXsEda6MU14Wgr/jWxjcfrPuEeQhzOsAulFK0Ibc3vqvOWtrUn3Qcrp8
	 5QmcJCW0mBw57ytXGCjnzi5N9la6pB1hcXIrROS0wIsQUnR0EihF/hW8zj1CN1BF5R
	 bTrsQ5OGOyhHQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>,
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
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: mac80211: use the AP address as RA for a 4-addr MLO station
Date: Mon, 21 Dec 2026 11:59:44 -0500
Message-ID: <20261221171316.1184659-669-sashal@kernel.org>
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

From: Felix Fietkau <nbd@nbd.name>

[ Upstream commit b6f009284138884c4b07bbef7b07d780aa9b5daf ]

In 4-address mode, ieee80211_build_hdr() and ieee80211_check_fast_xmit()
set A1 to sdata->deflink.u.mgd.bssid, which is not valid for an MLO
connection.

Use sdata->vif.cfg.ap_addr instead, like the 3-address case does.

Signed-off-by: Felix Fietkau <nbd@nbd.name>
Link: https://patch.msgid.link/20260930084819.3000572-2-nbd@nbd.name
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b6f009284138` to the checked-out v7.3.6 tree.** Both
mac80211 transmit paths can put the wrong receiver address in four-
address data frames from an MLO station. A focused test confirmed the
mismatch in both paths and verified that the two-line fix selects the AP
address for MLO while preserving the BSSID for non-MLO. The patched
transmit object also compiled against this checkout.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `wifi: mac80211:` · `use` · Select the associated AP’s
address as the receiver address (RA) for a four-address MLO station. |
| 1.2 Tags | The commit has three trailers. `Signed-off-by: Felix
Fietkau <nbd@nbd.name>`, `Link:
https://patch.msgid.link/20260930084819.3000572-2-nbd@nbd.name`, and
`Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. The original
email also carried a `Fixes:` trailer, documented in Phase 3. |
| 1.3 Body | The author identifies an incorrect address in A1 of both
the per-packet header and the cached header. The message gives no
affected release, packet capture, crash, or end-user report. |
| 1.4 Hidden fix | This is a protocol correctness fix. The subject says
“use,” but the body identifies the wrong field and the existing three-
address code supplies the correct comparison. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `net/mac80211/tx.c`, with two insertions and
two deletions. Each hunk replaces the source of one `ETH_ALEN` copy. |
| 2.2 Before and after | `ieee80211_build_hdr()` copies
`vif.cfg.ap_addr` into `hdr.addr1` for ordinary four-address station
data. `ieee80211_check_fast_xmit()` makes the same substitution in the
cached header. Both previously copied `deflink.u.mgd.bssid`. |
| 2.3 Mechanism | Association sets `ap_addr` from the AP multi-link
device address for MLO and from the associated BSS’s BSSID otherwise.
MLO setup allocates separate link structures. The embedded default link
therefore cannot supply the connection-wide AP address. |
| 2.4 Quality | The change matches the adjacent three-address branches
and the existing four-address null-frame builder. It preserves the
header layout, other address fields, locking, and allocation behavior.
Regression risk is low. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both default-link reads trace to `bfd8403adddd`, the MLD
data-structure reorganization. Both neighboring three-address reads
trace to `8a9be422f5ff`. Ancestry checks place those changes in v6.0,
together with initial MLO station association support in `81151ce462e5`.
The checkout contains all three. |
| 3.2 Origin of the omission | The committed message has no `Fixes:`
trailer. The original submission names `8a9be422f5ff` (“wifi: mac80211:
tx: use AP address in some places for MLO”). Its diff confirms that it
converted the three-address branches in both functions and left the
four-address branches using the default link. |
| 3.3 Related history | Local commit `26ecca35d1e61` fixes A2 on an AP
transmitting to a non-MLO four-address station. The candidate fixes A1
in the opposite direction. The two local station-side reads still need
correction. |
| 3.4 Author | Felix Fietkau authored the original mac80211 AP/client
four-address support in `f14543ee4d06` and the related AP-side
correction. `MAINTAINERS` lists Johannes Berg, who signed off and
committed this change, as the mac80211 maintainer. |
| 3.5 Prerequisites | The AP address field, its association-time
initialization, and both transmit paths exist locally. The candidate
applies independently of its series companion. |

## Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by patch ID
to v1, patch 2/2, dated September 30, 2026. `b4 dig -a` and a newer-
revision check found one revision of this change. The retrieved thread
contained the two submissions and no review replies, objections, or
stable nomination. [Original submission](https://lore.kernel.org/linux-
wireless/20260930084819.3000572-2-nbd@nbd.name/) |
| 4.2 Recipients | Felix sent the patch to `linux-
wireless@vger.kernel.org` and copied Johannes Berg at
`johannes@sipsolutions.net`. The commit records Berg’s sign-off. There
is no separate `Reviewed-by:` or `Tested-by:` trailer. |
| 4.3 Bug report | The commit link identifies the patch submission. It
contains the address-selection diagnosis. There is no separate reporter,
reproducer, or count of affected users in the retrieved thread. |
| 4.4 Series | Patch 1/2 addressed the AP-side transmitter address.
Felix later reposted that change separately. The station-side
candidate’s two assignments do not use the companion’s AP address-
selection helper. [Original companion](https://lore.kernel.org/linux-
wireless/20260930084819.3000572-1-nbd@nbd.name/) · [Separate
posting](https://lore.kernel.org/linux-
wireless/20261007105249.1234601-1-nbd@nbd.name/) |
| 4.5 Stable discussion | Stable-list searches for the subject phrase
and the four-address/default-link diagnosis returned no matches. [Stable
archive search](https://lore.kernel.org/stable/?q=s%3A%22use+the+AP+addr
ess+as+RA%22) |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `ieee80211_build_hdr()` constructs a header for an
individual frame. `ieee80211_check_fast_xmit()` constructs the reusable
station transmit header. |
| 5.2 Callers | The direct callers of `ieee80211_build_hdr()` are
`__ieee80211_subif_start_xmit()` and `ieee80211_build_data_template()`.
Direct fast-cache callers cover TX preparation, station insertion and
state changes, power-save transitions, key changes, IBSS station
updates, and the interface-wide and device-wide cache refresh functions.
The changed branch selects station interfaces. |
| 5.3 Callees and effects | The normal builder pushes the constructed
header into the skb. The fast builder duplicates its template with
`kmemdup()` and publishes it through `sta->fast_tx`. Fast transmission
copies that template and fills A3 and A4 from the Ethernet frame, so the
cached A1 persists into subsequent packets. |
| 5.4 Reachability | The station network device’s `ndo_start_xmit`
reaches `ieee80211_subif_start_xmit()`, then
`__ieee80211_subif_start_xmit()`. That function looks up the AP by
`vif.cfg.ap_addr`, tries fast TX when eligible, and otherwise calls the
normal builder. Ordinary traffic on a configured interface reaches these
paths. |
| 5.5 Comparable code | Both three-address station branches and
`ieee80211_send_4addr_nullfunc()` already use `vif.cfg.ap_addr` for A1.
A separate default-link lookup exists when toggling four-address mode
after association in `cfg.c`. Its runtime impact was not established
here. |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. Both incorrect reads are present. [Per-packet
A1](/home/sasha/linux-cve/net/mac80211/tx.c:2973) · [Cached
A1](/home/sasha/linux-cve/net/mac80211/tx.c:3323) |
| 6.2 Apply and build | The upstream commit diff applies cleanly with
standard Git context, and the patched `tx.o` compiled. The supplied
20-line-context rendering fails a strict apply at the second hunk
because its trailing AP-VLAN context has changed. Reducing context
succeeds with the exact same two replacements. No code adaptation is
required. |
| 6.3 Equivalent fix | The local history search and direct inspection
found no equivalent station-side fix. The nearby AP-side change accounts
for the context difference. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — mac80211 is shared wireless
networking code. The affected branch serves four-address station traffic
using mac80211 header construction. |
| 7.2 Activity | The latest 20 local mac80211 changes include active
work on TX, encryption, queues, and AP addressing. Blame dates this
particular omission to the original MLO conversion. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of mac80211 MLO stations configured for four-
address traffic, including stations bridging a network behind them. The
local configuration enables `CONFIG_MAC80211`. |
| 8.2 Trigger | Ordinary non-TDLS, non-control-port data on such an
association takes the affected software header path. Enabling four-
address mode through nl80211 requires `CAP_NET_ADMIN` in the relevant
namespace. Once configured, ordinary unprivileged traffic can exercise
it. The wrong selection is deterministic when the two address values
differ. |
| 8.3 Severity | **HIGH for connectivity in the affected
configuration.** The focused test demonstrated an incorrect A1 in both
paths. One concrete packet-loss mechanism follows from the code:
software CCMP authenticates A1, and the receiver drops a frame if
verification against the reconstructed MLD header fails. An over-the-air
loss rate was not measured. |
| 8.4 Trade-off | The benefit is correcting a repeatable error in
ordinary data traffic. The risk is low because the change selects an
existing, initialized field, and the non-MLO checks passed for both
transmit paths. |

## Phase 9 — Synthesis

**9.1 Record:** The local code, association semantics, historical
omission, and before-and-after header test support backporting. The
principal limits are the narrow affected configuration and the lack of
an end-to-end radio test or field report. The wider-context apply
failure is mechanical and was resolved without changing either
replacement.

**9.2 Record:** Applying the requested stable criteria gives the
following results. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Field semantics, patched-object
build, and focused execution of both four-address header blocks. |
| Fixes a real user-facing bug | PASS | Both original blocks produced an
incorrect RA for distinct MLO addresses in the station data path. |
| Important issue | PASS | Incorrect addressing can prevent delivery of
protected data in an existing networking mode. |
| Small and contained | PASS | Two one-line substitutions in one file. |
| No new feature or API | PASS | Uses an existing field for an existing
frame format. |
| Applies to this tree | PASS | Standard-context diff applied and
compiled against v7.3.6. |

**9.3 Record:** No exception category is needed. This is a functional
networking fix.

**9.4 Record:** The verified address error and the low-risk correction
justify backporting to this checkout.

## Verification

| Phase | Verification action and result |
|---|---|
| 1 | Located the matching commit with a path-limited subject search.
`git show -s --format=fuller` confirmed the author, committer, body, and
three trailers. |
| 2 | `git show --numstat` and the contextual diff confirmed the two
replacements. Checked the field definition, association assignments, and
allocation of separate MLO links. [Field definition](/home/sasha/linux-
cve/include/net/mac80211.h:2122) · [Association address
selection](/home/sasha/linux-cve/net/mac80211/mlme.c:10362) · [Link
setup](/home/sasha/linux-cve/net/mac80211/link.c:315) |
| 3 | Ran bounded blame on both sites, inspected the historical diffs
and author history, and checked ancestry with `git merge-base --is-
ancestor`. Path-limited file, function, and subject searches
distinguished the local AP-side fix. Checked the maintainer entry.
[mac80211 maintainership](/home/sasha/linux-cve/MAINTAINERS:15661) |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then `b4 mbox -c`. Read the
two archived messages, including the submission-only `Fixes:` trailer.
Direct web fetches failed, but `b4` retrieved the thread, and direct
archive searches returned the wireless and stable results recorded
above. |
| 5 | Semcode was unavailable. Used `git grep` and function-body
inspection to trace callers, skb construction, cache publication and
use, and the comparable null-frame path. [TX
dispatch](/home/sasha/linux-cve/net/mac80211/tx.c:4530) · [Cached header
use](/home/sasha/linux-cve/net/mac80211/tx.c:3888) · [Four-address null
frame](/home/sasha/linux-cve/net/mac80211/mlme.c:2863) |
| 6 | Verified the tag, HEAD, Makefile version, and both local reads.
Tested standard and extended-context application, applied the patch to a
temporary copy of HEAD’s `tx.c`, and compiled it with Kbuild against
this checkout. The tracked source file has no diff. |
| 7 | Checked the mac80211 Makefile, local configuration, `MAINTAINERS`,
and the last 20 path-limited subsystem commits. |
| 8 | Checked nl80211 mode validation and permissions, the network-
device transmit entry, and the CCMP authentication and receive-drop
paths. A compiled harness executed the two extracted four-address blocks
with controlled addresses. Before the patch, both MLO cases mismatched.
Afterward, both matched. Both non-MLO cases matched before and after.
[Mode validation](/home/sasha/linux-cve/net/wireless/nl80211.c:5001) ·
[TX authentication data](/home/sasha/linux-cve/net/mac80211/wpa.c:357) ·
[RX address translation](/home/sasha/linux-cve/net/mac80211/rx.c:5245) ·
[CCMP verification](/home/sasha/linux-cve/net/mac80211/wpa.c:589) |
| 9 | Compared the evidence with the checkout’s stable rules.
**Unverified** items are end-to-end radio behavior, the number of
affected users, and independent hardware testing. The demonstrated
result is the header correction in both transmit paths. |

**YES**

 net/mac80211/tx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 25a4050450058..65b4cb501ebce 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -2983,7 +2983,7 @@ static struct sk_buff *ieee80211_build_hdr(struct ieee80211_sub_if_data *sdata,
 			fc |= cpu_to_le16(IEEE80211_FCTL_FROMDS |
 					  IEEE80211_FCTL_TODS);
 			/* RA TA DA SA */
-			memcpy(hdr.addr1, sdata->deflink.u.mgd.bssid, ETH_ALEN);
+			memcpy(hdr.addr1, sdata->vif.cfg.ap_addr, ETH_ALEN);
 			memcpy(hdr.addr2, sdata->vif.addr, ETH_ALEN);
 			memcpy(hdr.addr3, skb->data, ETH_ALEN);
 			memcpy(hdr.addr4, skb->data + ETH_ALEN, ETH_ALEN);
@@ -3333,7 +3333,7 @@ void ieee80211_check_fast_xmit(struct sta_info *sta)
 			fc |= cpu_to_le16(IEEE80211_FCTL_FROMDS |
 					  IEEE80211_FCTL_TODS);
 			/* RA TA DA SA */
-			memcpy(hdr->addr1, sdata->deflink.u.mgd.bssid, ETH_ALEN);
+			memcpy(hdr->addr1, sdata->vif.cfg.ap_addr, ETH_ALEN);
 			memcpy(hdr->addr2, sdata->vif.addr, ETH_ALEN);
 			build.da_offs = offsetof(struct ieee80211_hdr, addr3);
 			build.sa_offs = offsetof(struct ieee80211_hdr, addr4);
-- 
2.53.0

