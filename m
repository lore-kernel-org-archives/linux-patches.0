Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873737;
	b=fjO410BaIjtQcn9vmeQk8/D9eq0zp29gC79Un1jYlGRBeszuW3UYZedgEhntlSsLUvFQ
	 xS7aPgZB0weG/yoT1vioqUPs3Pqu3E1NoFFpaJ23zFWlu9Lt5l39RlV+cab5vIUlHPKJ2
	 mbW+PnT8Pmbk7YzvFD3anfcd6+t/itNjGgM0D2GWAAvzyrRF/Q3IWc6UY9KbIFa5twugC
	 aopMHXRga0WVAeVEsXJHzYAJXoHsBV/0mPGrflr0RPqRuApJGrZ9mpbB16U2kqfwUVjeC
	 dKrorUDJsLnQv7dlQtRfTDDcmMwVP2htmvjmp62vcrrMir/zJdqjeWXvcJY5GGbH8vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=MC9Jd1GhxiqEQKTHbpTStSJBuOKxlJ+Z4y/8eEL4XSc=;
	b=JziWIxN/NNM1GZaN7WTOpNJWelvRrlankEyuZ26CZdSXj8I9jYhdXb5Gwzit0yXagXqz
	 kuwBqtWbZLxezRKsPqgqHZTOsJrGdg9c7ocMivohvSt+0/hjGFD/g/7nFK8Be6MjeFuj2
	 AO0W/Lz1eGmkMc+HE1VFG+Cq/lYuQTm0zewG7ZQJLk0e5La2+86JrC5vtvAipH3/ZUoGw
	 kH5fKIDJRHXSLZfLF5FMjK4eKh2Ft9F9UO1fY6l88+jC+CejMidOcZnqlFHY4mWtiBBk6
	 q9zvUHlAEDNGp9qpqG7itz7Li4oJn7xIH2b4iqHxgc2BclVJ+2gf3eS6vMjHH+xAseg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lM3+jXXK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0941606F65A;
	Mon, 21 Dec 2026 17:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lM3+jXXK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280B21F00AE8;
	Mon, 21 Dec 2026 17:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873737;
	bh=MC9Jd1GhxiqEQKTHbpTStSJBuOKxlJ+Z4y/8eEL4XSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lM3+jXXK30Hocvo6VwovvBDcFwEaNvjWsaMBRNAKf0NKJv9SWCrr/eQoh+GvPFtQV
	 o117v5zW3NusL/BGETSrgrv0R0tUgAXVWFe47wtqotiMiBkVJUOG6BZ2Lx+XVzYAmX
	 mgIYc/E76Iy/YCxRKdU5fbvm1SMirjZjf5BBpj78RGdplYt2AlCCX94Xd+4OCaQyUI
	 i9caVXBVt4EGIwow9VxLh9yuTtE4c5XOZtSGfHxZ1ZtbdlvURugUbDcZwZc+IaXcxN
	 DSGYx/AAZXynYzA0b1ZDWMUl2DF0dg+CnA5BiXdrZjispT8OATQBiVCiiwxpxZ3AwA
	 88s8OXhtcYOAg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: iwlwifi: mld: fake a valid NSS field when needed
Date: Mon, 21 Dec 2026 11:53:30 -0500
Message-ID: <20261221171316.1184659-295-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

[ Upstream commit c56b0989065999bb99d331d9fb35f50f1da1cc71 ]

We hit a WARNING in mac80211 in sniffer that complains that
rx_status->nss is 0. This happens on frames that the firmware doesn't
really understand and when that happens, somehow the STBC bit is set.
The driver divides the number of antennas by 2 to get the NSS with STBC
set because each stream requires 2 antennas. Since NSTS=1, NSS end up
being 0.

Since we don't have devices with more than 2 antennas, just consider
that when we receive STBC traffic, we have one spatial stream.

Since this problem has been seen on HE traffic only, don't apply this
logic on VHT / HT code paths.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Link: https://patch.msgid.link/20260930121740.2589668e377b.Ib41003bd4e10f0fe6d7f4aa1038291be330c3175@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: wifi: iwlwifi: mld: fake a valid NSS field when needed
(mainline-bound c56b098906599, in linux-next)

### Phase 1: Commit message
- **1.1** Subsystem is `wifi: iwlwifi: mld`. The verb is "fake a valid",
  which means it works around invalid firmware/PHY data. It stops the
  driver from reporting `nss = 0` for HE frames.
- **1.2** Tags:
  - Author: Emmanuel Grumbach (Intel iwlwifi developer).
  - Reviewed-by: Johannes Berg (mac80211/iwlwifi maintainer).
  - Link: to the iwlwifi-next submission.
  - Committed by Miri Korenblit (iwlwifi maintainer).
  - No Reported-by, Fixes:, Tested-by or Cc: stable.
- **1.3** Bug: in sniffer mode, mac80211 hits a WARNING because
  `rx_status->nss` is 0. This happens on HE frames the firmware can't
  decode properly but still flags as STBC. The driver computes `nss =
  nsts >> 1` under STBC, so NSTS=1 gives NSS=0.
- **1.4** This is a plain bug fix: a WARN plus a dropped frame. Nothing
  is hidden behind the wording.

### Phase 2: Diff
- **2.1** One file, `mld/rx.c`, +7/-2. Two functions change:
  `iwl_mld_decode_he_tb_phy_data()` and `iwl_mld_decode_he_phy_data()`.
  It is a surgical, single-file change.
- **2.2** Before: `nss = nsts >> !!STBC`. After: `nss = nsts`, forced to
  1 if STBC is set.
  - For valid HE STBC on these 2-antenna devices (NSTS=2), the old
    result was already 1, so nothing changes.
  - Only NSTS=1 with STBC changes, from 0 to 1.
- **2.3** Category: logic/hardware workaround. It prevents an invalid
  NSS value from reaching mac80211's rate check.
- **2.4** The fix is obviously correct and minimal. It only runs when
  sniffer PHY data is present (`phy_data->ntfy`), and it leaves HT/VHT
  alone. Regression risk is negligible.

### Phase 3: Git history
- **3.1** Blame: both buggy lines come from 92e87cee465cb ("wifi:
  iwlwifi: mld: update to new sniffer API"). That commit is in v6.19 and
  not in v6.18, so it is in this v7.3.6 tree.
- **3.2** There is no Fixes: tag. The effective culprit is
  92e87cee465cb, which is present here.
- **3.3** The patch is 03/15 of an iwlwifi-next batch ("updates
  -2026-09-30"). The other 14 patches are unrelated trans/io refactors
  and features. This one stands alone.
- **3.4** The author is a long-time iwlwifi developer, and the reviewer
  is the maintainer.
- **3.5** No prerequisites. `git apply --check` of the upstream diff on
  v7.3.6 succeeds cleanly.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` ties the change-id to the 2026-09-30 iwlwifi-next
  series. `lei` found v1 (10:56) and v2 (12:19) of 03/15, and their
  diffs are identical; v2 was a rebased resend. Neither thread (16
  messages each) has any replies, so there were no NAKs or concerns.
- **4.2** Johannes Berg's Reviewed-by is in the commit.
- **4.3** There is no external bug report. The problem was found
  internally by Intel ("We hit a WARNING").
- **4.4** Series context: the other patches in the series are not
  needed.
- **4.5** No stable discussion turned up in the searches.

### Phase 5: Code semantics
- **5.1** Functions: `iwl_mld_decode_he_phy_data()` and
  `iwl_mld_decode_he_tb_phy_data()`.
- **5.2/5.4** Call chain: RX MPDU, then
  `iwl_mld_fill_phy_data_from_mpdu()`. That sets `phy_data->ntfy` only
  when `mld->monitor.phy.valid` is true. The flag is set by the
  `PHY_AIR_SNIFFER_NOTIF` handler (rx.c:2419) and cleared on monitor
  removal (mac80211.c:779). After that comes the HE radiotap decode,
  then `ieee80211_rx_list()`.
- mac80211 (`net/mac80211/rx.c:5643-5649`): for `RX_ENC_HE`,
  `WARN_ONCE(... !status->nss ...)` fires and the frame is dropped
  (`goto drop`).
- Reachability: a monitor interface on iwlmld hardware receiving over-
  the-air HE frames that the firmware misdecodes. No local privileges
  are needed beyond running a sniffer; the frames come from the air.
- **5.5** mvm (`mvm/rxmq.c:2072`) takes NSS from `rate_n_flags` and does
  not have this pattern. VHT in mld does its own `nsts/2` only for
  radiotap `mcs_nss`, which the commit deliberately leaves alone.

### Phase 6: Local tree
- **6.1** The tree is v7.3.6. The buggy lines are at rx.c:555 and
  rx.c:591, so the bug exists here.
- **6.2** The patch applies cleanly.
- **6.3** No earlier fix for this is present in the tree.

### Phase 7: Subsystem
- Wireless driver for Intel's current Wi-Fi 7 hardware (iwlmld).
  Importance: IMPORTANT. The subsystem is very actively developed.

### Phase 8: Impact and risk
- **8.1** Affected: users of iwlmld hardware running monitor/sniffer
  mode.
- **8.2** Trigger: malformed or undecodable HE frames on the air while
  sniffing. It does not depend on timing.
- **8.3** Effect: a kernel WARN (a panic with `panic_on_warn`) plus
  captured frames being dropped. Severity MEDIUM, or HIGH on systems
  that set panic_on_warn.
- **8.4** Benefit is moderate. Risk is very low: 7 lines, monitor-only
  path, no behaviour change for valid frames.

### Phase 9: Synthesis
**For backporting:**
- It fixes a reachable mac80211 WARN plus frame drop.
- The buggy code is present in this tree.
- The fix is tiny, obviously correct and maintainer-reviewed.
- It applies cleanly.

**Against:**
- It only affects sniffer mode.
- It was found internally; there are no user reports.

**Stable rules:**
1. Obviously correct: PASS.
2. Fixes a real bug: PASS.
3. Important issue: PASS (marginal). It is a WARN triggerable from over-
   the-air input.
4. Small: PASS (+7/-2).
5. No new features: PASS.
6. Applies to this tree: PASS (verified).

**Exception category:** effectively a hardware/firmware workaround.

### Verification
- [Phase 1] Read the commit message from linux-next c56b098906599. The
  only tags are Reviewed-by: Johannes Berg, Link:, and the SoBs.
- [Phase 2] Diff is +7/-2 in two HE decode functions. `rate_n_flags` is
  already defined in both.
- [Phase 3] `git blame` shows 92e87cee465cb (Oct 2025). `merge-base`
  places it in v6.19 and not in v6.18. The file history in v7.3.6 has no
  related fix.
- [Phase 3] `git apply --check` of the upstream diff on v7.3.6: applies
  cleanly.
- [Phase 4] `b4 dig -a` plus `lei` found v1 and v2 as 03/15 of the
  iwlwifi-next series. The diffs are identical and neither thread has
  replies.
- [Phase 5] mac80211 rx.c:5643-5649 is `WARN_ONCE` with `!status->nss`,
  followed by `goto drop`, for `RX_ENC_HE`.
- [Phase 5] `phy_data->ntfy` is set only when `monitor.phy.valid`, which
  comes from `PHY_AIR_SNIFFER_NOTIF`.
- [Phase 5] mvm `rxmq.c` takes NSS from `rate_n_flags`, so it does not
  have the bug.
- [Phase 6] `git describe` gives v7.3.6. The buggy lines are at rx.c:555
  and rx.c:591.
- UNVERIFIED: that HE STBC is limited to NSS=1 by the 802.11ax spec. It
  doesn't change the decision: for 2-antenna devices, valid STBC frames
  already gave NSS=1.
- UNVERIFIED: how often real-world sniffer users hit this. No public
  report was found.

**YES**

 drivers/net/wireless/intel/iwlwifi/mld/rx.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index 269439d789f46..9292de1b766d2 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -552,7 +552,10 @@ iwl_mld_decode_he_tb_phy_data(struct iwl_mld_rx_phy_data *phy_data,
 
 	nsts = le32_get_bits(phy_data->ntfy->sigs.he_tb.tb_rx1,
 			     OFDM_UCODE_TRIG_BASE_RX_NSTS) + 1;
-	rx_status->nss = nsts >> !!(rate_n_flags & RATE_MCS_STBC_MSK);
+
+	rx_status->nss = nsts;
+	if (rate_n_flags & RATE_MCS_STBC_MSK)
+		rx_status->nss = 1;
 }
 
 static void
@@ -588,7 +591,9 @@ iwl_mld_decode_he_phy_data(struct iwl_mld_rx_phy_data *phy_data,
 		break;
 	}
 
-	rx_status->nss = nsts >> !!(rate_n_flags & RATE_MCS_STBC_MSK);
+	rx_status->nss = nsts;
+	if (rate_n_flags & RATE_MCS_STBC_MSK)
+		rx_status->nss = 1;
 
 	he->data1 |= cpu_to_le16(IEEE80211_RADIOTAP_HE_DATA1_LDPC_XSYMSEG_KNOWN |
 				 IEEE80211_RADIOTAP_HE_DATA1_DOPPLER_KNOWN);
-- 
2.53.0

