Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875285;
	b=Otvw8PB2yDnzacATxwQvigPBt5+NKHw7+K4MeHARvNeBfj6Red/IrEDL0xISuo85L3db
	 +n6blkAjhbtwdBGG/cveWa67ER9EOEWZrSbOImG1qsIQ1Uhy8chLmPY4iunFrnZ6JR/js
	 jkYl0Y0HjxdD7wyyRC0Zzuzv2kMDFsd4drw45Pm97RscM7I/TjL49p/ZjCy5bbm+qd0sn
	 xlbEJgZBQrqHgVeEq6JiDt43p+l+md2H34K+sfxisBXpPClxhDgMydR46vX49pGp+gwzi
	 gm7NrfOgp99fwiANUPHOhbCv7Y/aw+P7fP8sd6WmsVpIoSJbd1WC2l2h2lUCoM0fcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sMDglsUbKOPKVR0tKFiwHQnO+FNNPt9P5tXIojeLh3w=;
	b=FNdF5Adj75saZfbFcVUiFzzb065BVQqp2yTFFmh6BvedXdpALuqh4IuEPGIy0Udwiwc0
	 Btj1zKMTxJ42PT2XRkZ3GPXzPFga0VAvn643AP/pSrE6vbR9X1AAtPnC8+Uso6BfdrZJS
	 cAznzx8pizxz+ruOxjCUEjU9+M6KitIYsHVbio4k6N3dmPfLcrQQ1H/ri4qjnUOLO/CpV
	 CtkyKG3lXOVxwoEHELTb3PvXFoZHlQtv8EIZCBg8ZraMxX/kYx6Zac1vCSqxrp5t2hqQ5
	 Gl/4uSvRuDInLPf/OuvltQmcIPxSpbIbLbEOqJrupsFxWTngLAi1NM9ZhtapKjeaU9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaTT0QwL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAD3619A0E5;
	Mon, 21 Dec 2026 17:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaTT0QwL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4569C1F00AC4;
	Mon, 21 Dec 2026 17:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875285;
	bh=sMDglsUbKOPKVR0tKFiwHQnO+FNNPt9P5tXIojeLh3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EaTT0QwLPvj5zaR+VcXKTPUlabpk+Kdr0CwZDbTQ2WSxjaGITHwTqXU2FBHWKPjbR
	 XGlkiwNdy3Yd7DVMmRofgeuAQdLOwkkFgNOoLHiwvpwmRowsfSHuHz3n/903IhAsC6
	 0kcbDZ3RM4vGp5yiWngsbbrMiNVbS623HVSCpSwtxc7733UkyN01Fz5UH+mSvFJcKn
	 zIWRYgs89lr5fuQN4KGRxHNuEYGdSyI6YNtq6mmmNUStS4PDP3Qh/PPcckPOzBiLGj
	 E1eDO8LOhTaTpFFknh2yfDwnlfgl7aQkU0r+2AgD0/Vz+DpeinlGtTQ77e5emh60pN
	 0VdaWFyiMdixg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: mac80211_hwsim: fix potential channel crash
Date: Mon, 21 Dec 2026 12:07:31 -0500
Message-ID: <20261221171316.1184659-1136-sashal@kernel.org>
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

[ Upstream commit abc142dab56c649ec11ec3615f2b3b6f50478de5 ]

If wmediumd is used together with a hwsim radio that has
channel contexts enabled, the channel pointer can be NULL.

Track the frequency so we don't need it at that point,
avoiding the crash but still reporting the right freq.

Link: https://patch.msgid.link/20260911154632.44cf5d8492c2.I9448bd3cea76eb90554ae73fc77e0a3092ff1271@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `abc142dab56c` to the checked-out **Linux v7.3.6** tree. Its
transmit-status handler can pass a NULL radio-wide channel to the
monitor even though the frame was transmitted on a valid channel. The
patch saves the frequency with the frame, so both the frame report and
its ACK report use the correct value. It applies cleanly, and the
patched driver compiled against this checkout. [Local completion
handler](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6444)

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 | **Record:** Subsystem `wifi: mac80211_hwsim`. Action `fix`. The
claimed intent is to prevent a channel-related crash during monitoring.
|
| 1.2 | **Record:** The complete trailer list is `Signed-off-by:
Johannes Berg <johannes.berg@intel.com>` and one `Link:` to the
[original submission](https://patch.msgid.link/20260911154632.44cf5d8492
c2.I9448bd3cea76eb90554ae73fc77e0a3092ff1271@changeid). |
| 1.3 | **Record:** The author identifies wmediumd operating with a
channel-context radio, a potentially NULL channel pointer, and a crash.
The proposed fix tracks the transmit frequency. The message gives no
affected release, crash trace, or test result. |
| 1.4 | **Record:** This is an explicit crash fix. Tracking frequency
also preserves the information the monitor needs to report the frame
correctly. |

### Phase 2 — Diff and correctness

| Step | Record: finding |
|---|---|
| 2.1 | **Record:** One file,
`drivers/net/wireless/virtual/mac80211_hwsim_main.c`, with 14 insertions
and 12 deletions across six functions. The ordinary three-line-context
diff contains 92 changed and context lines. |
| 2.2 | **Record:** Hunks 1–4 change `mac80211_hwsim_monitor_rx()` and
`mac80211_hwsim_monitor_ack()` to accept a frequency and write it into
their radiotap headers. Hunk 5 saves `channel->center_freq` in the
original skb’s `rate_driver_data[1]`. Hunks 6–7 update the synchronous
RX and ACK callers to pass their transmit channel’s frequency. Hunks
8–11 declare and recover the saved frequency in the completion handler,
move the skb control-block lookup ahead of status clearing, and pass the
value to both monitor calls. |
| 2.3 | **Record:** The bug is a NULL dereference on the normal
completion path. Channel-context TX can select `chanctx_conf->def.chan`
while `data->channel` is NULL. Completion currently passes
`data2->channel` to helpers that dereference it when the monitor is
running. The frame-report call occurs before the ACK decision, so the
crash does not require an acknowledged frame. |
| 2.4 | **Record:** The fix records the same `u32` frequency already
sent in `HWSIM_ATTR_FREQ`. Slot 0 retains the cookie. Slot 1 has room in
the existing driver-private array, and completion copies it to a local
variable before `ieee80211_tx_info_clear_status()` wipes the array. Both
radiotap fields retain their existing little-endian encoding. Regression
risk is low. [TX frequency](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:1708) · [TX
control-block layout](/home/sasha/linux-cve/include/net/mac80211.h:1417)
· [Status clearing](/home/sasha/linux-cve/include/net/mac80211.h:1518) |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 | **Record:** Blame identifies two origins. `e75129031f1c` moved
frame monitoring into deferred completion, first present in v7.2. The
ACK call dates to `c0e30763f7ef`, first present in v3.13, whose
rationale assumed wmediumd lacked multichannel support. `361c3e0485c7`,
first present in v3.15, allowed a **single-channel** radio to use
channel contexts. All three changes are ancestors of this checkout. |
| 3.2 | **Record:** The candidate has no `Fixes:` trailer. The
originating diffs and release ancestry above were checked directly. |
| 3.3 | **Record:** Local file history includes `f15350104130` for TX-
status link reporting, `3dc723ac78a6` for TX-info length validation, and
`87840d4a3a21` for receive handling during stop. The current completion
handler still contains both radio-wide channel uses. |
| 3.4 | **Record:** Johannes Berg is the listed maintainer for this
driver and a regular contributor. His local history includes
`87840d4a3a21` and `847f7ead7bdc` in hwsim.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:15661) |
| 3.5 | **Record:** The private storage, cookie handling, pending queue,
and both monitor helpers exist locally. The candidate works as the first
patch of its series and applies independently. |

### Phase 4 — Mailing-list evidence

| Step | Record: finding |
|---|---|
| 4.1 | **Record:** `b4 dig` matched the exact patch ID. It found v1,
posted September 11, 2026, as patch 1/2. The retrieved thread contains
the two submissions and no review replies, objections, revision
requests, or stable nominations. [Original
thread](https://lore.kernel.org/linux-wireless/20260911154632.44cf5d8492
c2.I9448bd3cea76eb90554ae73fc77e0a3092ff1271@changeid/) |
| 4.2 | **Record:** `b4 dig -w` and the message headers identify `linux-
wireless@vger.kernel.org` and Johannes Berg at his `sipsolutions.net`
and Intel addresses. The maintainer authored the patch. Independent
review is unverified. |
| 4.3 | **Record:** The link leads to the patch submission. The wireless
archive search returned the series. I found no separate incident report,
sanitizer trace, or affected-user count. |
| 4.4 | **Record:** Patch 2/2, `41416127e37e`, changes which skb is
reported and adds a monitor-suppression attribute. Neither is needed to
save and recover the transmit frequency. [Companion submission](https://
patch.msgid.link/20260911154632.c06da6d18055.Iaba24acec4c5765fbad7737641
8b17d1b863791b@changeid) |
| 4.5 | **Record:** Exact-subject and date-limited underlying-bug
searches found no matching stable-list discussion. The broader search
surfaced unrelated hwsim patches. No stable-specific endorsement or
objection was verified. |

### Phase 5 — Call paths

| Step | Record: finding |
|---|---|
| 5.1 | **Record:** The six modified functions are
`mac80211_hwsim_monitor_rx`, `mac80211_hwsim_monitor_ack`,
`mac80211_hwsim_tx_frame_nl`, `mac80211_hwsim_tx_frame_no_nl`,
`mac80211_hwsim_tx`, and `hwsim_tx_info_frame_received_nl`. |
| 5.2 | **Record:** `monitor_rx` is called by `tx_frame_no_nl` and the
completion handler. `monitor_ack` is called by `tx` and the completion
handler. Both `tx_frame_*` functions are called by `tx` and
`mac80211_hwsim_tx_frame`. `tx` is a mac80211 driver callback and is
called by `ieee80211_hwsim_wake_tx_queue`. Generic netlink and the
virtio receive dispatcher both call the completion handler. |
| 5.3 | **Record:** The netlink TX helper sends the frame description
and queues the original skb. Completion unlinks the cookie-matched skb
under the pending-queue lock, reports it to the monitor, and calls
`ieee80211_tx_status_irqsafe()`. The monitor helpers allocate or copy a
report skb and deliver it through `netif_rx()`. |
| 5.4 | **Record:** The userspace path is reachable during ordinary
wmediumd operation. Radio creation permits channel contexts with one
channel, while wmediumd registration checks the channel count.
Consequently, registration can succeed for a radio whose transmit path
uses a context-specific channel. [Radio
configuration](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6838) ·
[Registration check](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6611) |
| 5.5 | **Record:** The synchronous path already uses the frame’s
selected channel. The sibling cloned-frame receive handler separately
handles channel contexts and checks for a missing channel before its
fallback frequency dereference. [Cloned-frame
handler](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6488) |

### Phase 6 — Applicability to the checkout

| Step | Record: finding |
|---|---|
| 6.1 | **Record:** `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. Both unsafe arguments are present in this checkout at
lines 6444 and 6474. [Frame report](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6444) · [ACK
report](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6474) |
| 6.2 | **Record:** `git apply --check --index` passed for the upstream
diff. I also applied it to a temporary copy of the exact `HEAD` sources
and compiled the combined x86-64 `mac80211_hwsim.o`. No adaptation was
needed. |
| 6.3 | **Record:** A path-limited history search and direct inspection
found no equivalent local repair. The local driver stores the cookie but
does not save a per-frame frequency for completion. |

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 | **Record:** **PERIPHERAL.** `CONFIG_MAC80211_HWSIM` is the
optional simulated-radio driver used to test the mac80211 networking
stack. Exposure is specific to hosts using that driver. [Driver
Kconfig](/home/sasha/linux-cve/drivers/net/wireless/virtual/Kconfig:1) |
| 7.2 | **Record:** The subsystem is active. The latest 20 local
virtual-wireless changes include fixes to TX status, queue draining,
userspace message validation, and shutdown handling. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 | **Record:** The affected population is hwsim users monitoring
simulated wireless traffic, including test hosts running wmediumd with
channel-context radios. |
| 8.2 | **Record:** A valid TX completion can reach the dereference when
the radio-wide channel is NULL, the monitor is running, and report
allocation succeeds. This follows from the configured state without a
timing race. Wmediumd registration requires `CAP_NET_ADMIN` in the
relevant network namespace’s owning user namespace, and ordinary netlink
completions must match the registered sender. Incident frequency and
independent unprivileged setup are unverified. [Netlink
permissions](/home/sasha/linux-cve/net/netlink/genetlink.c:1186) |
| 8.3 | **Record:** **CRITICAL under the requested oops
classification.** The handler can dereference NULL in kernel context. A
host panic was not observed, and the evidence does not establish
privilege escalation or data corruption. |
| 8.4 | **Record:** Benefit is high for affected test hosts. Risk is low
because the patch carries one scalar through existing per-skb storage,
preserves the cookie and queue locking, and leaves the userspace
interface intact. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is a reachable kernel fault
in local code, correct per-frame frequency reporting, a clean
application, and successful build and focused data-path checks. The
considerations against are limited exposure and the absence of an end-
to-end runtime test. Independent incident frequency and external testing
remain unverified.

| 9.2 Record: stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** The selected TX frequency
survives through completion. The driver compiled, and a focused test
verified frame and ACK frequency reporting across status clearing. |
| Fixes a real user-affecting bug | **PASS.** A supported hwsim
configuration reaches a NULL channel dereference with the monitor
running. |
| Important issue | **PASS.** Kernel oops in the simulated-radio
transmit-status path. |
| Small and contained | **PASS.** One driver file, 26 changed lines, 92
lines including ordinary diff context. |
| No new feature or API | **PASS.** The patch changes driver-private
storage and internal helper arguments. |
| Applies to this tree | **PASS.** Exact upstream diff accepted and
patched driver object built on v7.3.6. |

**9.3 Record:** No exception category is needed. This qualifies as an
ordinary crash fix under the [local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8).

**9.4 Record:** Backport the candidate alone to v7.3.6. The companion
patch is unnecessary for this fix.

### Verification

- **Phase 1:** Located the upstream object by path-limited subject
  search and read its full message and trailers with `git show`. The
  initial searches of local `master` and `HEAD` had no subject match.
  The mainline release-candidate history supplied the exact object.
- **Phase 2:** Read the complete diff, counted its hunks and context,
  and checked the frequency type, radiotap fields, private-array
  capacity, and status-clearing implementation against the checkout.
- **Phase 3:** Ran line-limited `git blame`, inspected the originating
  diffs, checked ancestry against `HEAD` and the bounding release tags,
  and searched path-limited file, author, and function history.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both
  archived messages. Direct HTML retrieval failed, but the public-inbox
  mbox endpoint returned the thread and answered the wireless and stable
  searches.
- **Phase 5:** Traced definitions, callers, pending-queue operations,
  radio configuration, sender checks, and virtio dispatch in the source.
  Semcode was unavailable, so the call review used repository searches
  and direct source reads.
- **Phase 6:** Verified the tag, commit, Makefile version, exact
  application against the index and worktree, and successful build of
  the combined driver object from patched temporary sources. The tracked
  driver files remained untouched.
- **Phase 7:** Checked `MAINTAINERS`, driver Kconfig, hwsim
  documentation, and the latest 20 path-limited subsystem changes.
- **Phase 8:** Checked the monitor-running and allocation guards,
  channel selection, netlink capability check, and registered-sender
  check. A focused userspace test using the local kernel types, the
  patch’s frequency operations, and the actual status-clearing helper
  passed two pairs of frequencies completed in reverse order. Both frame
  and ACK fields retained the expected values.
- **Phase 9:** Compared the results with the checkout’s stable rules.
  **Unverified:** end-to-end wmediumd execution on a booted patched
  kernel, an independently observed crash or panic, and the number of
  affected users.

**YES**

 .../wireless/virtual/mac80211_hwsim_main.c    | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index bcc24eb87107d..7b9843dc233af 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -1337,7 +1337,7 @@ mac80211_hwsim_get_tx_rate(struct ieee80211_hw *hw,
 
 static void mac80211_hwsim_monitor_rx(struct ieee80211_hw *hw,
 				      struct sk_buff *tx_skb,
-				      struct ieee80211_channel *chan)
+				      u32 freq)
 {
 	struct mac80211_hwsim_data *data = hw->priv;
 	struct sk_buff *skb;
@@ -1369,7 +1369,7 @@ static void mac80211_hwsim_monitor_rx(struct ieee80211_hw *hw,
 	hdr->rt_tsft = __mac80211_hwsim_get_tsf(data);
 	hdr->rt_flags = 0;
 	hdr->rt_rate = bitrate / 5;
-	hdr->rt_channel = cpu_to_le16(chan->center_freq);
+	hdr->rt_channel = cpu_to_le16(freq);
 	flags = IEEE80211_CHAN_2GHZ;
 	if (txrate && txrate->flags & IEEE80211_RATE_ERP_G)
 		flags |= IEEE80211_CHAN_OFDM;
@@ -1387,8 +1387,7 @@ static void mac80211_hwsim_monitor_rx(struct ieee80211_hw *hw,
 }
 
 
-static void mac80211_hwsim_monitor_ack(struct ieee80211_channel *chan,
-				       const u8 *addr)
+static void mac80211_hwsim_monitor_ack(u32 freq, const u8 *addr)
 {
 	struct sk_buff *skb;
 	struct hwsim_radiotap_ack_hdr *hdr;
@@ -1410,7 +1409,7 @@ static void mac80211_hwsim_monitor_ack(struct ieee80211_channel *chan,
 					  (1 << IEEE80211_RADIOTAP_CHANNEL));
 	hdr->rt_flags = 0;
 	hdr->pad = 0;
-	hdr->rt_channel = cpu_to_le16(chan->center_freq);
+	hdr->rt_channel = cpu_to_le16(freq);
 	flags = IEEE80211_CHAN_2GHZ;
 	hdr->rt_chbitmask = cpu_to_le16(flags);
 
@@ -1735,6 +1734,9 @@ static void mac80211_hwsim_tx_frame_nl(struct ieee80211_hw *hw,
 	if (nla_put_u64_64bit(skb, HWSIM_ATTR_COOKIE, cookie, HWSIM_ATTR_PAD))
 		goto nla_put_failure;
 
+	/* track the frequency */
+	info->rate_driver_data[1] = (void *)(uintptr_t)channel->center_freq;
+
 	genlmsg_end(skb, msg_head);
 
 	if (hwsim_virtio_enabled) {
@@ -1912,7 +1914,7 @@ static bool mac80211_hwsim_tx_frame_no_nl(struct ieee80211_hw *hw,
 
 	mac80211_hwsim_write_tsf(data, skb, sim_tsf);
 
-	mac80211_hwsim_monitor_rx(hw, skb, chan);
+	mac80211_hwsim_monitor_rx(hw, skb, chan->center_freq);
 
 	memset(&rx_status, 0, sizeof(rx_status));
 	rx_status.flag |= RX_FLAG_MACTIME_START;
@@ -2276,7 +2278,7 @@ static void mac80211_hwsim_tx(struct ieee80211_hw *hw,
 	ack = mac80211_hwsim_tx_frame_no_nl(hw, skb, channel);
 
 	if (ack && skb->len >= 16)
-		mac80211_hwsim_monitor_ack(channel, hdr->addr2);
+		mac80211_hwsim_monitor_ack(channel->center_freq, hdr->addr2);
 
 	ieee80211_tx_info_clear_status(txi);
 
@@ -6397,6 +6399,7 @@ static int hwsim_tx_info_frame_received_nl(struct sk_buff *skb_2,
 	int i;
 	unsigned long flags;
 	bool found = false;
+	u32 freq;
 
 	if (!info->attrs[HWSIM_ATTR_ADDR_TRANSMITTER] ||
 	    !info->attrs[HWSIM_ATTR_FLAGS] ||
@@ -6442,7 +6445,9 @@ static int hwsim_tx_info_frame_received_nl(struct sk_buff *skb_2,
 	if (!found)
 		goto out;
 
-	mac80211_hwsim_monitor_rx(data2->hw, skb, data2->channel);
+	txi = IEEE80211_SKB_CB(skb);
+	freq = (uintptr_t)txi->rate_driver_data[1];
+	mac80211_hwsim_monitor_rx(data2->hw, skb, freq);
 
 	/* Tx info received because the frame was broadcasted on user space,
 	 so we get all the necessary info: tx attempts and skb control buff */
@@ -6451,8 +6456,6 @@ static int hwsim_tx_info_frame_received_nl(struct sk_buff *skb_2,
 		       info->attrs[HWSIM_ATTR_TX_INFO]);
 
 	/* now send back TX status */
-	txi = IEEE80211_SKB_CB(skb);
-
 	ieee80211_tx_info_clear_status(txi);
 
 	for (i = 0; i < IEEE80211_TX_MAX_RATES; i++) {
@@ -6472,8 +6475,7 @@ static int hwsim_tx_info_frame_received_nl(struct sk_buff *skb_2,
 	if (!(hwsim_flags & HWSIM_TX_CTL_NO_ACK) &&
 	   (hwsim_flags & HWSIM_TX_STAT_ACK)) {
 		if (skb->len >= 16)
-			mac80211_hwsim_monitor_ack(data2->channel,
-						   hdr->addr2);
+			mac80211_hwsim_monitor_ack(freq, hdr->addr2);
 		txi->flags |= IEEE80211_TX_STAT_ACK;
 	}
 
-- 
2.53.0

