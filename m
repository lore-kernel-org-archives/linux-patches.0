Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875324;
	b=T+Iv2lOu7DXVgzfEhRlVoWrBzPXIJOGd4Rz2+QFeqkLbK9n6HBA0tw2eg6URNOsAG3B8
	 j/AmcuJvQvBv1Etz5R7s8yXAU+rhlx7hAdl6Vxwj/96seHhoYqhxR93qnKPHiv7N9XJ33
	 Y/cNUNrgUa7irIIpvIIBryo/5kTqYc8VpLDuBs3Jlq59FtDngn6pP+S5mJk43lFtXrhzn
	 b/AHptBTn+WeIRcmyh8cJWBu4LWrXmaO7OcOmTOxlXXifxKRC/AYpunKLXBmHBZQ9tDsJ
	 PVK8tiLbLVyXBxlP+exyU54slSBSKdVtxO/ikI689JRSp4Q/lVYKtLfvnAhzWByn41Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tMQ+iEbe9jynq+MgagEh9DbZzvGc98J5qnOv5253otc=;
	b=xIb/BHGs6+GmW+ghsJ9jOEoMqIJHp/ZQuEtcRg/JuahNNtx3OsazdcOyUx3vCUaZ/pjB
	 Um2zfF2rUTGGFczaPKgjrijUCcYanCGQyBvh09nDb4b9Yr1utpFLsGndgRtlJ8lMWCrUN
	 TdIyd/kUZLvUmG2yrZTISm8uWWrJFS2Oms5IqHP/zDV4+ONO7lxdk3mVItsrUdM2r7CVZ
	 d5lneEp1r3XV3yIwury2CI07rhxWND0HjpD68NrzGdx2IkQXXDrYRm2vAYZ3P7lcTML2g
	 cDWFBagjDaq7PzSpEi9MDwZYc64rqA8KGRDecq4HjJsWNxr/ypNeaJb6yDoCrnP56Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFmEHtFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9D7608D3ED;
	Mon, 21 Dec 2026 17:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFmEHtFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D575D1F000D9;
	Mon, 21 Dec 2026 17:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875324;
	bh=tMQ+iEbe9jynq+MgagEh9DbZzvGc98J5qnOv5253otc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AFmEHtFgERNcGUwBp2zM5gRjOJrIjuVgkXJuuUBiGl1wKLPN3tFhbRmPmhJQPoahv
	 Ha1j6SPfTJ7FOERF4ZP+fpgZKPPg49KK/VRJ/r0kKSx8xtXsvx2tQKG1SNPlnkuKlr
	 1lzV1KggrW6iMAnkhM6GOK9VK2C7uxPgAnsPny8ZzDMgmLtG6tg8LG2anBJ9hbRof4
	 cICeDLKH7zJnB5i802ZIIBKTemsEW0b1npfWLOtrtcFJQLJSDZ6pirhpd502Oit6Cg
	 0/4Y04+RrmtfqzLNVCEk0oA3s9N5EQJ9ckMlRPyBa0k6uXr+1RfYZuRqe5ptIKLlED
	 02RFkpgxBiMcg==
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
Subject: [PATCH AUTOSEL 7.3-6.6] wifi: iwlwifi: mvm: validate mpdu len before relying on it
Date: Mon, 21 Dec 2026 12:07:52 -0500
Message-ID: <20261221171316.1184659-1157-sashal@kernel.org>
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

[ Upstream commit ce9a74d575297ec9d937194bd63a16548ce1892c ]

iwl_mvm_rx_mpdu_mq path only checks that the mpdu_len fits into the pkt
len, but it doesn't validate len itself before dereferencing parts of
the mpdu: the header, the padding, and the mic_crc_len.

Check that the mpdu len covers the hdrlen, the padding (if exists) and
the mic_crc_len.

Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Link: https://patch.msgid.link/20260923160318.fbf29ec27bc0.I4bb0dbd739ff1ddf969e51bbd68c42ca9e4e0634@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The commit should go to 7.3.6. It closes a length underflow in the
iwlwifi mvm receive path that can make an skb point about 64 KB past the
end of the receive page. The patch is small and applies cleanly here.
The bad length has to come from the firmware, and no crash has been
reported.

## Phase 1: Commit message

**1.1 Subject.** Prefix is `wifi: iwlwifi: mvm:`, verb is "validate".
Record: [iwlwifi mvm RX] [validate] [check the firmware-reported MPDU
length before reading the header, padding and MIC/CRC based on it].

**1.2 Tags.** Record: Reviewed-by Johannes Berg (Intel, iwlwifi
maintainer). Link to patch.msgid.link (`...fbf29ec27bc0...@changeid`).
Signed-off-by Miri Korenblit (iwlwifi maintainer and the author). There
is no Reported-by, Tested-by, Fixes or Cc: stable, and no syzbot tag.

**1.3 Body.** Record: `iwl_mvm_rx_mpdu_mq()` only checks `mpdu_len +
desc_size <= pkt_len`. It never checks that `mpdu_len` covers the 802.11
header, the 2-byte pad or `mic_crc_len` before using them. The message
gives no symptom, stack trace or version information.

**1.4 Hidden fix?** Record: yes. A missing bounds check on device input
is a memory-safety bug class (Phase 2 shows the concrete OOB).

## Phase 2: Diff analysis

**2.1 Inventory.** Record: one file, `mvm/rxmq.c`, +20/-6. Functions
touched: `iwl_mvm_create_skb()` and `iwl_mvm_rx_mpdu_mq()`. Single-file
surgical change.

**2.2 Code flow, hunk by hunk.** Record:
- **`iwl_mvm_create_skb()`, before:** `len` is a `u16`, and with
  `IWL_RX_MPDU_MFLG2_PAD` set the code does `len -= 2` unconditionally.
- **`iwl_mvm_create_skb()`, after:** it computes `pad_len` first. It
  returns `-EINVAL` unless `len >= hdrlen + crypt_len + pad_len +
  mic_crc_len`. Only then does it subtract. The old `len > mic_crc_len`
  guard is dropped because the new check implies it.
- **`iwl_mvm_rx_mpdu_mq()`, before:** `hdr->frame_control` and the rest
  of the header were read without checking `len`.
- **`iwl_mvm_rx_mpdu_mq()`, after:** it drops the frame if `len < 2`
  (before reading `frame_control`) or `len < ieee80211_hdrlen(fc)`. Both
  checks run before `alloc_skb()`, so nothing leaks.
- **TCM check:** the now-redundant `len >= sizeof(*hdr)` is removed.
  `hdrlen` (at least 10 bytes) covers `addr1` and `frame_control`.

**2.3 Bug mechanism.** Record: an integer underflow leading to an out-
of-bounds skb fragment. I traced it through the local code:
- With PAD set and `mpdu_len` of 0 or 1, `len` wraps to about 65534.
- Because `len` exceeds the tailroom, `headlen = hdrlen + crypt_len +
  8`, so the `headlen < hdrlen` check passes.
- `fraglen = len - headlen` comes out near 65K, and `skb_add_rx_frag(...
  rxb_steal_page(rxb), offset, fraglen ...)` builds a fragment that runs
  far past the RX page.
- The result is an OOB read of adjacent memory when mac80211 or a socket
  consumes the skb: an info leak or a crash.

For other short lengths, `headlen < hdrlen` already returned `-EINVAL`.
In those cases the problem is only that header reads in `rx_mpdu_mq` use
stale RX-buffer bytes; those reads stay inside the RB.

**2.4 Fix quality.** Record: obviously correct, and valid frames always
satisfy the new inequality. `IWL_FW_CHECK` is only a rate-limited
`IWL_ERR` (`fw/dbg.h:339`). There are two small behaviour changes:
- In monitor mode with `RX_INCLUDES_FCS`, truncated frames shorter than
  the header plus FCS are now dropped with a rate-limited error instead
  of being passed up.
- TCM work may be scheduled for 24–29 byte data frames, at most once per
  `MVM_TCM_PERIOD`.

Regression risk is very low.

## Phase 3: Git history

**3.1 Blame.** Record: the PAD subtraction comes from
4b40571eaf423b/1e5b7750315a8c (2016–2018), the "FW lied" check from
b8aba27cdc0ea6 (2020), and the `len > mic_crc_len` guard from
7b41a99ce2d49 (2023). The bug has been present since 4.x and exists in
every stable tree.

**3.2 Fixes: tag.** Record: none, so nothing to follow.

**3.3 File history.** Record: upstream ce9a74d575297 (it is in
origin/master and in next-20261014). The only later change to this file
is ea8d93d704dfa, which is unrelated. The fix stands alone.

**3.4 Author.** Record: Miri Korenblit maintains iwlwifi.

**3.5 Dependencies.** Record: none. `IWL_FW_CHECK(mvm, ...)` is already
used four times in the local rxmq.c.

## Phase 4: Mailing list

**4.1 Original thread.** Record: `b4 dig` found it as patch 09/15 of
"[PATCH iwlwifi-next 00/15] wifi: iwlwifi: updates - 2026-09-23" (cover
letter: "Features, cleanups and fixes"). Only v1 exists. The mbox has 16
messages and no replies: no NAK, no discussion, no stable nomination.

**4.2 Reviewers.** Record: Johannes Berg reviewed it, and it went to
linux-wireless.

**4.3 Bug report.** Record: none exists.

**4.4 Related patches.** Record: sibling 14/15 "validate BAID from FW"
is the same kind of hardening but is independent.

**4.5 Stable list.** Record: the `lei` query returned nothing; I treat
this check as unverified.

## Phase 5: Semantic analysis

**5.1 Functions.** Record: `iwl_mvm_rx_mpdu_mq` and
`iwl_mvm_create_skb`.

**5.2 Callers.** Record: `iwl_mvm_rx_mpdu_mq()` is called from
`ops.c:1805` (default queue) and `ops.c:2143` (RSS queues). That makes
it the hot RX path for every received frame on MQ-capable mvm devices
(9000/22000/AX210-class and later).

**5.3 Callees.** Record: `create_skb` puts the header into the skb head
and attaches the rest of the RX page with `skb_add_rx_frag()`.

**5.4 Reachability.** Record: the bad length comes from the firmware's
description of a received frame. Monitor mode passes CRC-failed frames
(`MAC_FILTER_IN_CRC32`, `mac-ctxt.c:749`). Whether a frame sent over the
air can make the firmware report `mpdu_len < 2` with PAD set is
unverified.

**5.5 Similar patterns.** Record: the newer iwlmld driver
(`mld/rx.c:1555`) has the identical unchecked `len -= 2`, still unfixed
in origin/master. That is not relevant to this mvm commit.

## Phase 6: Local tree

**6.1 Buggy code present?** Record: yes. The tree is v7.3.6 and the
buggy code is at `mvm/rxmq.c:102-114` and `:2156-2165`.

**6.2 Backport difficulty.** Record: clean apply (`git apply --check`
passes). The local file differs from the upstream parent by only 3
unrelated lines.

**6.3 Earlier fix already here?** Record: none.

## Phase 7: Subsystem

**7.1 Criticality.** Record: Intel Wi-Fi driver. Peripheral in the
abstract, but this driver ships in a very large share of laptops.

**7.2 Activity.** Record: very active, and the code being fixed is
mature.

## Phase 8: Impact and risk

**8.1 Who is affected.** Record: mvm-driven Intel Wi-Fi users.

**8.2 Trigger.** Record: firmware has to report an inconsistent
`mpdu_len`, through a firmware bug or a malformed frame. It is not
triggerable from local userspace, and remote triggerability is
unverified.

**8.3 Severity.** Record: an OOB read past the RX page (info leak or
oops). High if triggered.

**8.4 Risk vs benefit.** Record: benefit is moderate (hardening against
a real memory-safety outcome). Risk is very low (+20/-6, only drops
malformed frames).

## Phase 9: Synthesis

**9.1 Evidence.**
- **For:**
  - A concrete u16 underflow leading to an OOB skb fragment.
  - The buggy code is long-standing.
  - The fix is small, maintainer-authored and reviewed, and applies
    cleanly with no dependencies.
  - Stable has repeatedly taken the same class of mvm firmware-input
    validation patches. Examples from ~/stable-queue: `validate-tx_cmd-
    response-layout` (6.1.191, 6.6.160, 6.12.111, 6.18.53), `validate-
    sta_id-in-ba-window-status`, `validate-mac_link_id-in-session-pro`,
    `validate-sar-geo-response-payload-s` (6.6/6.12/6.18/7.1), and `use-
    iwl_fw_check-for-link-id-check` (6.6.51, 6.10.10).
- **Against:**
  - No crash was reported.
  - It was posted in a -next series.
  - The trigger depends on firmware behaviour.
- **Unresolved:** whether a frame received over the air can make the
  firmware produce a tiny `mpdu_len`.

**9.2 Stable rules.**
1. Correct: PASS.
2. Real bug: PASS (verified underflow leading to OOB).
3. Important: PASS (memory safety).
4. Small: PASS.
5. No new features: PASS.
6. Applies: PASS.

**9.3 Exception category.** Record: none applies.

**9.4 Decision.** The underflow and its OOB result are verified in this
tree, the fix is tiny and leaves valid traffic alone, and it matches
iwlwifi validation fixes stable has already taken.

## Verification
- [Phase 1] Parsed tags from `git show ce9a74d575297`: Reviewed-by
  Johannes Berg, no reporter.
- [Phase 2] Traced `iwl_mvm_create_skb` locally (lines 91–185): with PAD
  set and len below 2, `u16 len` wraps, `fraglen` is about 65K, and
  `skb_add_rx_frag` attaches a fragment that runs past the page.
- [Phase 2] `IWL_FW_CHECK` definition (`fw/dbg.h:339`): logging only, no
  side effects.
- [Phase 3] `git blame`: code dates from 2016–2023. `git describe
  --contains`: next-20261014. It is in origin/master.
- [Phase 3] `git log ce9a74d575297~1..origin/master -- rxmq.c`: one
  later, unrelated commit.
- [Phase 4] `b4 dig -a` and `-m`: patch 09/15 of an iwlwifi-next series,
  v1 only, 16 messages, no replies, no mention of stable.
- [Phase 4] `lei` search for other mentions of the patch on lore: no
  results (UNVERIFIED).
- [Phase 5] Callers: `ops.c:1805` and `ops.c:2143`.
- [Phase 5] `mld/rx.c:1555` has the same pattern and is still unfixed
  upstream.
- [Phase 6] `git describe`: v7.3.6. `git apply --check`: clean. `git
  diff HEAD ce9a74d575297~1 -- rxmq.c`: 3 unrelated lines differ.
- [Phase 9] ~/stable-queue `releases/`: several iwlwifi mvm "validate FW
  data" patches shipped in 6.1–7.1 stable releases.
- UNVERIFIED: whether a frame sent over the air can trigger the
  underflow.
- UNVERIFIED: whether the patched file compiles. I did not build it; the
  risk is low because the same macro and all identifiers already exist
  in context.

**YES**

 drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c b/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
index 7f0b4f5daa214..436eeefa1004e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
@@ -99,10 +99,14 @@ static int iwl_mvm_create_skb(struct iwl_mvm *mvm, struct sk_buff *skb,
 	u8 mic_crc_len = u8_get_bits(desc->mac_flags1,
 				     IWL_RX_MPDU_MFLG1_MIC_CRC_LEN_MASK) << 1;
 
-	if (desc->mac_flags2 & IWL_RX_MPDU_MFLG2_PAD) {
-		len -= 2;
-		pad_len = 2;
-	}
+	pad_len = desc->mac_flags2 & IWL_RX_MPDU_MFLG2_PAD ? 2 : 0;
+
+	if (IWL_FW_CHECK(mvm, len < hdrlen + crypt_len + pad_len + mic_crc_len,
+			 "invalid len (%d): hdrlen=%u, crypt_len=%u, pad_len=%u, mic_crc_len=%u\n",
+			 len, hdrlen, crypt_len, pad_len, mic_crc_len))
+		return -EINVAL;
+
+	len -= pad_len;
 
 	/*
 	 * For non monitor interface strip the bytes the RADA might not have
@@ -110,7 +114,7 @@ static int iwl_mvm_create_skb(struct iwl_mvm *mvm, struct sk_buff *skb,
 	 * interface cannot exist with other interfaces, this removal is safe
 	 * and sufficient, in monitor mode there's no decryption being done.
 	 */
-	if (len > mic_crc_len && !ieee80211_hw_check(mvm->hw, RX_INCLUDES_FCS))
+	if (!ieee80211_hw_check(mvm->hw, RX_INCLUDES_FCS))
 		len -= mic_crc_len;
 
 	/* If frame is small enough to fit in skb->head, pull it completely.
@@ -2164,7 +2168,17 @@ void iwl_mvm_rx_mpdu_mq(struct iwl_mvm *mvm, struct napi_struct *napi,
 	phy_data.phy_info = le16_to_cpu(desc->phy_info);
 	phy_data.d4 = desc->phy_data4;
 
+	if (IWL_FW_CHECK(mvm, len < sizeof(hdr->frame_control),
+			 "MPDU len (%u) is smaller than frame control\n",
+			 len))
+		return;
+
 	hdr = (void *)(pkt->data + desc_size);
+	if (IWL_FW_CHECK(mvm, len < ieee80211_hdrlen(hdr->frame_control),
+			 "MPDU len (%u) is smaller than header length (%u)\n",
+			 len, ieee80211_hdrlen(hdr->frame_control)))
+		return;
+
 	/* Dont use dev_alloc_skb(), we'll have enough headroom once
 	 * ieee80211_hdr pulled.
 	 */
@@ -2285,7 +2299,7 @@ void iwl_mvm_rx_mpdu_mq(struct iwl_mvm *mvm, struct napi_struct *napi,
 		struct iwl_fw_dbg_trigger_tlv *trig;
 		struct ieee80211_vif *vif = mvmsta->vif;
 
-		if (!mvm->tcm.paused && len >= sizeof(*hdr) &&
+		if (!mvm->tcm.paused &&
 		    !is_multicast_ether_addr(hdr->addr1) &&
 		    ieee80211_is_data(hdr->frame_control) &&
 		    time_after(jiffies, mvm->tcm.ts + MVM_TCM_PERIOD))
-- 
2.53.0

