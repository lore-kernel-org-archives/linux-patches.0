Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874528;
	b=RrySqE1ia8B2DdO7Kg7uSBiRMjTxcuFhZ6sp3i/cMNoutvmLSP04Q3CHjMHIZI7DDq8R
	 2Z+qr8FpoUwHQOiof4IypwWLlRBSzM56OpKdkmqjNyH2XKXeYQNGbl+2Zy+z7rfI4Vfdy
	 h9egeYStpXwiTPv75UI8N/2DKDFrEuXvhdsuM1ZAquNPsRWdIddTcgMRvrp2OwwmxFTy2
	 q7hHVGm3Gz8HDasiWKIov8u//5G7m8e3D9+yj70NEDXy57TsM1zLMb5X8Ts6sDXiUHFZg
	 lvfJO0Q3gyrBfgQ1ajJegT0j2arYbURD6qW6a2xTk0pQxMsefGgwwyw8r4bX/7bXprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=BuUIpmN/L/J7Q2bYtMC2mo9RAEKsBNbDoFk5h18/kME=;
	b=FvwNrY69DBhTrdaAqstZdXzZy7WQZM1fq1654qgIBIXOaCdFtIoaRWGe7dLfF+eGL18O
	 ueJsttuupaWEGRrozH3GlxniX7qtRqqx8Q9Z/+amrpFgRX4mxCkpRf5lhTuat9sr8cMWe
	 gsOKPYopNnKTBVfHBShvrc9JR7GYpT85MpOBeIjU7PuvCj27j6BrrTcogPu45zdBjm9ee
	 bvMTzuj2A7ivCJ80DpImQx55CxM0X207fOC3KExETxjNgHGIoiqvzl6tiRCKs36lGeVkW
	 tVXl5Y5dGzc8I0kaYEfru9qtCqT/NKEJlAm22kC5X4GP9JP/WJuo1heeAFV3tUfYzZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnmxwMWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E9C607F8EA;
	Mon, 21 Dec 2026 17:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnmxwMWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555D11F000DD;
	Mon, 21 Dec 2026 17:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874528;
	bh=BuUIpmN/L/J7Q2bYtMC2mo9RAEKsBNbDoFk5h18/kME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OnmxwMWPwehAefnA9SQ8dIufBKcrIWanq8bZ3NXNH4C6bnONvi8gTieJkZaD3Ym2l
	 7LWK2P7HPLCp6iV7xs7d5osHHP3orUymhQjDr4qVedY8ngU6a1+duJO4RX1VYSz25a
	 hZ6OvetB5TRPJCYt5jJv6veucpwgP+mmqUodumUCkh6Lt5n943Jfu8fomqzeyn8ojy
	 tBulfUXTF51mUAMqoWOUgoBCgqjKEQDbPySzRhlFsoLpGeaFYr+iIxhejXydFZDzlD
	 1wwnI6S8L0EJwG2K2bs8FDa50NROZw9sP9ZOXkWolrX9ITlFAhNHurx+PUvPk3SzfS
	 0rE0JUg81/j/Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chih-Kang Chang <gary.chang@realtek.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: rtw89: wow: check AOAC report key index
Date: Mon, 21 Dec 2026 12:00:34 -0500
Message-ID: <20261221171316.1184659-719-sashal@kernel.org>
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

From: Chih-Kang Chang <gary.chang@realtek.com>

[ Upstream commit cab0aec92072f99cb6a529b6fb1ef71542620f3b ]

Check the key index reported by firmware before updating the GTK RX IV
information in the AOAC report.

The key index is obtained from the firmware C2H register and is used
to select the GTK RX IV entry. Make sure the reported index is within
the available GTK RX IV entries before processing the report.

Signed-off-by: Chih-Kang Chang <gary.chang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260923072741.54118-4-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: **YES** for 7.3.6. The patch adds a 3-line bounds check
on a firmware-reported key index. Without it, an index of 4 or more
writes past the end of an array inside `struct rtw89_dev`. No crash has
ever been reported: an LLM tool found it, and only bad firmware can
trigger it.

## Phase 1: Commit message
- **1.1** Subsystem `wifi: rtw89: wow:`. Verb "check", meaning a missing
  bounds check is added on the key index reported by firmware.
- **1.2** Tags: two Signed-off-by (Chih-Kang Chang as author, Ping-Ke
  Shih as the rtw89 maintainer) and a Link: to
  `20260923072741.54118-4-pkshih@realtek.com`. There is no Reported-by,
  Tested-by, Fixes: or Cc: stable.
- **1.3** The key index is read from the firmware's C2H register and
  used to pick a GTK RX IV entry. The commit checks it is in range
  before use. It does not describe a symptom.
- **1.4** This is a hidden out-of-bounds write fix.

Record: the index from firmware is not validated before it indexes an
array.

## Phase 2: The diff
- **2.1** One file, `wow.c`, 3 lines added in
  `rtw89_wow_get_aoac_rpt_reg()`. Surgical.
- **2.2** Before: `key_idx = u32_get_bits(c2hreg[0], GENMASK(23,16))`,
  so 0 to 255, and then `gtk_rx_iv[key_idx][0..7]` is written. The array
  is `u8 gtk_rx_iv[4][8]` (`core.h`). After: if `key_idx >= 4`, return
  -EINVAL.
- **2.3** Category is out-of-bounds write. An index of 255 writes 8
  bytes about 2 KB past the array. That lands in `rtw89_wow_param`
  (which holds the `wait` completion, `ptk_alg` and other fields) or
  further into `rtw89_dev`.
- **2.4** Obviously correct. The caller `rtw89_wow_get_aoac_rpt()`
  already handles errors: it logs and skips
  `rtw89_wow_update_key_info(false)`, and resume continues. Valid GTK
  key IDs are 0 to 3, so a correct firmware value is never rejected. The
  old code silently corrupted memory in exactly the cases the new check
  rejects.

Record: OOB write fix with essentially no regression risk.

## Phase 3: Git history
- **3.1** git blame: every line of this function comes from
  ff53fce5c78ba2 (May 2024, merged for v6.10). It is an ancestor of
  HEAD.
- **3.2** No Fixes: tag. The effective origin is ff53fce5c78ba2, which
  is in this tree.
- **3.3** It is patch 3/3 of a series. Patch 1/3 (SER link map reset) is
  unrelated. Patch 2/3, 39884f761fe68, adds a C2H skb length check in
  `mac.c`; it is a separate code path and not a prerequisite.
- **3.4** The author is a Realtek rtw89 developer. Ping-Ke Shih, who
  applied it, is the rtw89 maintainer.
- **3.5** No dependencies. `git apply --check` on 7.3.6 succeeds (hunk
  at line 552, offset 6).

Record: standalone; applies cleanly.

## Phase 4: Mailing list
- **4.1** b4 dig found `[PATCH rtw-next 3/3]` (v1 only), cover letter
  "add out-of-bound checking … reported by LLM tool". The only reply is
  Ping-Ke's "3 patch(es) applied to rtw-next". No NAKs and no stable
  discussion.
- **4.2** Posted to linux-wireless by the maintainer.
- **4.3** No bug report exists. It was found by an LLM tool.
- **4.4** Siblings 39884f761fe68, 4b639de3bd853, 0a53612e780cd and
  cfa33d16a4187 are similar rtw89 hardening patches, none in this tree.
- **4.5** Nothing in `queue-7.3`. A different rtw89 WoW fix ("fix IE
  length passed to cfg80211_find_ie()") went into 7.3.4.

## Phase 5: Code semantics
- **5.1** Function changed: `rtw89_wow_get_aoac_rpt_reg()`.
- **5.2** Its only caller is `rtw89_wow_get_aoac_rpt(rtwdev, false)`,
  which runs during WoWLAN resume (`wow.c:1435`) before interrupts are
  enabled.
- **5.3** Callees: `rtw89_fw_msg_reg()` (H2C/C2H register exchange) and
  `u32_get_bits()`.
- **5.4** Reach: system resume with WoWLAN configured
  (`hw->wiphy->wowlan` is set under CONFIG_PM for 8851B, 8852A, 8852B,
  8852BT and 8852C). A user cannot control the value; only firmware can.
- **5.5** The packet path in `mac.c` copies `gtk_rx_iv` whole and does
  not index by `key_idx`. `rtw89_wow_update_key_info()` indexes
  `gtk_rx_iv` with mac80211's `key->keyidx`, so this was the one
  unchecked use.

## Phase 6: Local tree
- **6.1** Tree is v7.3.6. The vulnerable code is present unchanged.
- **6.2** Clean apply.
- **6.3** No equivalent fix is present.

## Phase 7: Subsystem
Realtek Wi-Fi 6/7 driver (8851B/8852x, common in laptops). IMPORTANT
tier, actively developed.

## Phase 8: Impact and risk
- **8.1** Who is affected: rtw89 users who use WoWLAN.
- **8.2** Trigger: firmware reports a key index of 4 or more during
  resume. Normal firmware should not do this. The register field is 8
  bits wide, so firmware bugs or corrupted register reads are the
  realistic triggers. It is not user-triggerable.
- **8.3** Failure mode: OOB write of 8 bytes into `rtw89_dev`, which can
  corrupt a completion or state flags. Severity is HIGH if it happens,
  but the probability is low.
- **8.4** Benefit low to medium; risk very low (3 lines, error path
  already handled). The trade favours inclusion.

## Phase 9: Synthesis
**For:** it closes a real OOB write on device-supplied data; 3 lines;
obviously correct; maintainer-applied; clean apply; code present since
v6.10.
**Against:** no observed failure; the trigger needs misbehaving
firmware; it was found by a tool.
**Unresolved:** whether any shipped firmware ever reports `key_idx` of 4
or more.

Stable rules checklist:
1. Obviously correct: PASS (a trivial bounds check against
   `ARRAY_SIZE`).
2. Fixes a real bug: PASS (an unchecked index can write out of bounds).
   The trigger is theoretical.
3. Important: PASS, marginally. The failure is memory corruption, but
   its probability is low.
4. Small: PASS (+3 lines).
5. No new features: PASS.
6. Applies: PASS (`git apply --check` succeeded).

Exception category: none. It is a plain hardening fix that bounds a
device-supplied index.

Risk is about as low as a change gets, and it removes a write past the
end of a kernel array. That matches how small bounds checks on device or
firmware supplied indices are usually handled in stable.

## Verification
- [Phase 1] Read the commit message of cab0aec92072f: two SoBs and a
  Link:, no other tags.
- [Phase 2] `core.h`: `u8 gtk_rx_iv[4][8]` in `struct
  rtw89_wow_aoac_report`, which is embedded in `rtw89_wow_param` ahead
  of `wait`. `fw.h:68`: `RTW89_C2HREG_AOAC_RPT_1_W0_KEY_IDX GENMASK(23,
  16)`, so the field ranges 0 to 255.
- [Phase 3] `git blame -L 550,560 wow.c` points at ff53fce5c78ba2, which
  `git describe --contains` places in the v6.10 merge window. `merge-
  base --is-ancestor` confirms it is in HEAD. The fix itself is not in
  HEAD.
- [Phase 3] `git show 39884f761fe68`: sibling patch, a separate `mac.c`
  length check, not a prerequisite.
- [Phase 4] `b4 dig -a`: a single v1 series. The mbox contains only the
  cover letter ("reported by LLM tool") and the maintainer's "applied"
  reply. No stable mention.
- [Phase 4] `~/stable-queue`: no queued rtw89 WoW patch for 7.3.
  `releases/7.3.4` contains the IE length WoW fix.
- [Phase 5] grep: the only caller is `rtw89_wow_get_aoac_rpt(rtwdev,
  false)` at `wow.c:631`, called from the resume path at `wow.c:1435`.
  The error is logged and resume continues.
- [Phase 5] `wowlan_stub` is set for 8851B, 8852A, 8852B, 8852BT and
  8852C, and `wiphy->wowlan` is set under CONFIG_PM.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeds with offset 6.
- UNVERIFIED: whether any real firmware reports `key_idx` of 4 or more.
  No such report was found.
- UNVERIFIED: whether USB-attached rtw89 devices reach this WoW path. It
  does not affect the verdict.

**YES**

 drivers/net/wireless/realtek/rtw89/wow.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/wow.c b/drivers/net/wireless/realtek/rtw89/wow.c
index 178c59692b13f..c3ac4c313fd05 100644
--- a/drivers/net/wireless/realtek/rtw89/wow.c
+++ b/drivers/net/wireless/realtek/rtw89/wow.c
@@ -552,6 +552,9 @@ static int rtw89_wow_get_aoac_rpt_reg(struct rtw89_dev *rtwdev)
 	aoac_rpt->key_idx =
 		u32_get_bits(c2h_info.u.c2hreg[0], RTW89_C2HREG_AOAC_RPT_1_W0_KEY_IDX);
 	key_idx = aoac_rpt->key_idx;
+	if (key_idx >= ARRAY_SIZE(aoac_rpt->gtk_rx_iv))
+		return -EINVAL;
+
 	aoac_rpt->gtk_rx_iv[key_idx][0] =
 		u32_get_bits(c2h_info.u.c2hreg[1], RTW89_C2HREG_AOAC_RPT_1_W1_IV_0);
 	aoac_rpt->gtk_rx_iv[key_idx][1] =
-- 
2.53.0

