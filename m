Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874043;
	b=iCYqPq4hignQYbFzBMXCxcBPdlbhvEOUnxkKdeQiFsEbCsaS5J1A0GnW+RnMY3yPPQYe
	 JXFLP7n/ZHGRM4RRLmnW9Z/oNCFNrTiEUdVU2BXdxNdsJe591ZnYKOTTKOCD1xYakhYba
	 dw0YjK/mQccTyJS4TUFfO8eC3zuoE45MCSyCHlMvti9rx82jCbqomcXyiCu2UGMC2LyJW
	 pthr1AXR9lJkozZXzudeJNxRINgjlr+287rmJC8V3dARqwMC3F1dukoUZL9aAQN8yalPA
	 13LIcY+m3hTDCT3om8iMm6+h/b1oCXU1Rio4/Sr51SWgFIYA3pLJx51KKEU2kFxTnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=JCZHRG9L8u1yAjII6VACHrIZS+gu5oY7CYpJ5BpDFXc=;
	b=4TmAuP0zViIlM+ud5SJvJ3TKAYZbq20AxXaWv9bqB+u5GfGf/YC48iDRMbHC5bpP19cq
	 gycJ5CC/MzUKpIB7aujv84L+7lfkKJdyYNF19N3R5tmJYx3FzdFfNPPYeoqKoVxHqBO51
	 qi2yivCD3eFS088k9R+C4tEBBiQpiKmiyydGvZm1sykfXTB4EfUN7DstLqJweRlLuRtqj
	 zVODlNRghEPoNFuqhSm0y7lYdgc3YAbUJJ+fZPiercjH2RVjsB1N0YNAheguxhAfpeRcJ
	 xcIKyjEjVzVsCGJt+HuTKGDrurBuN2Q2Z1WjIFG/8u02qCf8iWMPl/zkawkwoX8sMzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jvsmz/kO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D8E60DBD49;
	Mon, 21 Dec 2026 17:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jvsmz/kO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65891F000E4;
	Mon, 21 Dec 2026 17:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874043;
	bh=JCZHRG9L8u1yAjII6VACHrIZS+gu5oY7CYpJ5BpDFXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jvsmz/kOLzc4dRNiHA8ZdSajm0+zytVoAdNu4T+EN4AlHdxhequAEniOcWpI+AzDJ
	 bFHBwgWPVKN9HihncDH4jSy+u/QsUaTgrvVExoZtagxCdCwEiviAMjZpFvC02snctg
	 cq4ARNFrG0EXiWNK0m7vU7h9PO3VEv+WGTGwAllUcjCdWy5s6BMGnz33aQCtn9dsKs
	 u7qoOWlFxDi5iDmZNTpzw5zi6EfyY/wTiIAwGOH/8XQzix6RZI6ixl9ze+ZylpAdRQ
	 3LNgBiwNqLvB98g9+pzQpB9dgRpU7phzbM/cs4E4diqEqhQI6ecyPoF01NSOS9LCO/
	 rG57/89aW5BaA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jeff Chen <jeff.chen_1@nxp.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	amitkarwar@gmail.com,
	ganapathi017@gmail.com,
	sharvari.harisangam@nxp.com,
	huxinming820@gmail.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: mwifiex: validate GET_HW_SPEC TLV lengths before parsing
Date: Mon, 21 Dec 2026 11:56:03 -0500
Message-ID: <20261221171316.1184659-448-sashal@kernel.org>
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

From: Jeff Chen <jeff.chen_1@nxp.com>

[ Upstream commit fbcdcc450c47b2dbc0e3c790a40071e7485bb68c ]

Validate TLV lengths before accessing TLV payloads in
mwifiex_ret_get_hw_spec().

Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Link: https://patch.msgid.link/20261012123624.3147417-3-jeff.chen_1@oss.nxp.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Verdict for v7.3.6: YES.** The patch fixes a parser that can walk out
of bounds without limit on a malformed firmware response. It is 12
lines, applies cleanly, and its companion patch 1/2 is already in 7.3.6.

## Phase 1: Commit message

- **1.1 Subject.** Record: [wifi: mwifiex] [validate] TLV lengths in the
  GET_HW_SPEC response are checked before the payloads are read.
- **1.2 Tags.** Record: only the author's SoB (Jeff Chen, NXP), `Link:`
  to patch 2/2 of the v2 series, and Johannes Berg's SoB as the wireless
  maintainer. No Reported-by, Tested-by, Reviewed-by, Fixes: or Cc:
  stable.
- **1.3 Body.** Record: a single sentence, "Validate TLV lengths before
  accessing TLV payloads in mwifiex_ret_get_hw_spec()". It names no
  symptom and no trigger.
- **1.4 Hidden fix?** Record: yes. It is a hardening patch, but it
  closes a real out-of-bounds read (see 2.3). The cover letter says v2
  split this out of the hotfix patch and made it a generic length check.

## Phase 2: Diff analysis

- **2.1 Scope.** Record: one file (`cmdevt.c`), +12/-0, one function
  (`mwifiex_ret_get_hw_spec()`). A surgical single-file fix.
- **2.2 What each hunk does.** Record:
  - Hunk 1 declares `int tlv_len`.
  - Hunk 2 computes `tlv_len = 4 + tlv->len` and leaves the loop if it
    exceeds `left_len`. The `TLV_TYPE_API_REV` case is skipped if
    `tlv_len < sizeof(hw_spec_api_rev)` (8 bytes).
  - Hunk 3 skips `TLV_TYPE_MAX_CONN` if `tlv_len <
    sizeof(hw_spec_max_conn)` (6 bytes).
- **2.3 Bug mechanism.** Record: out-of-bounds read.
  - The loop is `while (left_len > sizeof(struct
    mwifiex_ie_types_header))`, where `left_len` is an `int` and
    `sizeof` is a `size_t`.
  - Each pass subtracts `tlv->len + 4` without checking it against what
    is left. One TLV whose `len` is larger than the remaining bytes
    makes `left_len` negative.
  - In the comparison the negative value converts to a huge unsigned
    number, so the condition stays true. `parsed_len` keeps growing and
    `tlv` walks far past the response buffer. The likely end is an oops.
  - A second, smaller problem: a short API_REV or MAX_CONN TLV is read
    as the full struct. That reads a few bytes past the TLV.
  - The new check keeps `left_len >= 0`, so the signed/unsigned trap can
    no longer fire.
- **2.4 Fix quality.** Record: obviously correct.
  - The `break` before the switch exits the while loop. The `break`s
    inside the cases only exit the switch, and `parsed_len` then
    advances normally.
  - `hw_spec_fw_hotfix_ver` is also 8 bytes, so the API_REV size check
    covers the hotfix read too.
  - Regression risk is very low. Only malformed TLVs are skipped, and
    the defaults stay in place.

## Phase 3: Git history

- **3.1 Blame.** Record: the TLV loop comes from 7f445d0435017
  ("mwifiex: parse API version from FW"), first in v3.15. 86cffb2c0a59d
  and 982d7287f8dad (both v5.8) extended it. It is old code and present
  in this tree.
- **3.2 Fixes: tag.** Record: none. The real origin is 7f445d0435017,
  which this tree contains.
- **3.3 File history.** Record: the only mwifiex commit in v7.3..HEAD is
  0b1b52851e301 (upstream 958f20d5aa0aa), which is patch 1/2 of this
  same series. This patch sits on top of it, adding the size checks to
  the `FW_HOTFIX_VER_ID` case it created.
- **3.4 Author.** Record: Jeff Chen at NXP, the vendor of the hardware.
  NXP actively maintains mwifiex and nxpwifi.
- **3.5 Dependencies.** Record: the only prerequisite is patch 1/2,
  already here. `git diff fbcdcc450c47b~1 HEAD -- cmdevt.c` is empty and
  `git apply --check` passes. It applies cleanly on its own.

## Phase 4: Mailing list

- **4.1 Discussion.** Record: b4 dig found `[PATCH wireless-next v2
  2/2]`, 20261012123624.3147417-3. v2 is the version that was applied.
  All review comments were on 1/2 (Francesco Dolcini on cast style;
  Johannes noting it was already applied). There were no objections to
  2/2 and no NAKs.
- **4.2 Recipients.** Record: linux-wireless, Brian Norris, Johannes
  Berg and Francesco Dolcini, i.e. the mwifiex reviewers.
- **4.3 Bug report.** Record: none. The problem was found by code
  inspection.
- **4.4 Series.** Record: two patches, and 1/2 is already in 7.3.6.
- **4.5 Stable discussion.** Record: none found. As precedent, 7.2.y
  took several sibling mwifiex fixes that validate firmware data the
  same way: "validate scan response extents", "validate action frame
  fixed fields", and "bound the pairwise-cipher OUI walk".

## Phase 5: Code semantics

- **5.1 Function.** Record: `mwifiex_ret_get_hw_spec()`.
- **5.2 Callers.** Record: `mwifiex_process_sta_cmdresp()` in
  `sta_cmdresp.c:1226`, which answers the `HostCmd_CMD_GET_HW_SPEC` that
  `mwifiex_sta_init_cmd()` sends at init (`sta_cmd.c:2406`).
- **5.3 Callees.** Record: it only parses `resp` and stores values in
  `adapter`.
- **5.4 Reachability.** Record: runs once per device init. The input
  comes from the firmware, or from the device in the USB case. `usb.c`
  caps the command skb at 2048 bytes, but `resp->size` and every
  `tlv->len` come from the device. Unprivileged local users cannot reach
  it; a malicious USB device or buggy firmware can.
- **5.5 Similar patterns.** Record: matches the other mwifiex bounds
  fixes listed in 4.5.

## Phase 6: Local tree

- **6.1 Buggy code present?** Record: yes, in `cmdevt.c` lines 1556-1636
  at v7.3.6, and it has been there since v3.15.
- **6.2 Backport difficulty.** Record: applies cleanly; the file is
  identical to the upstream parent.
- **6.3 Related fixes?** Record: the upstream commit fbcdcc450c47b is
  not an ancestor of HEAD, and no other fix for this loop is here.

## Phase 7: Subsystem

- **7.1 Subsystem.** Record: Marvell/NXP WiFi driver (SDIO, PCIe, USB),
  PERIPHERAL but widely used: Chromebooks, i.MX boards, Surface devices.
- **7.2 Activity.** Record: active; it is getting a steady run of
  hardening fixes.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: mwifiex hardware users.
- **8.2 Trigger.** Record: a malformed TLV in the GET_HW_SPEC response,
  from buggy firmware or a malicious USB device. It is not triggerable
  by unprivileged users.
- **8.3 Failure mode.** Record: an out-of-bounds read with no upper
  limit during probe, so a likely oops. Severity HIGH, though the
  trigger is unlikely.
- **8.4 Risk-benefit.** Record: the benefit is moderate (robustness
  against untrusted device input). The risk is very low (12 lines of
  pure bounds checks). The ratio favours backporting.

## Phase 9: Synthesis

**9.1 Evidence.**
- For: a real OOB read (the signed/unsigned loop never ends once
  `left_len` goes negative); a small fix that is obviously correct;
  written by the hardware vendor and applied by the subsystem
  maintainer; its companion 1/2 is already in this tree; applies
  cleanly; 7.2.y took similar mwifiex hardening.
- Against: only firmware or the device can trigger it, and nobody has
  reported hitting it.

**9.2 Stable rules checklist.**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct | PASS |
| 2 | Fixes a real bug | PASS (OOB read) |
| 3 | Important issue | PASS (possible oops on input from a malicious or
buggy device) |
| 4 | Small and contained | PASS (+12 lines) |
| 5 | No new features or APIs | PASS |
| 6 | Applies to the local tree | PASS |

**9.3 Exception category.** Record: none applies; it is a plain bug fix.

## Verification

- [Phase 1] Read the upstream commit fbcdcc450c47b: only SoB and Link
  tags.
- [Phase 2] Struct sizes from `fw.h`: header 4, `hw_spec_api_rev` 8,
  `hw_spec_fw_hotfix_ver` 8, `hw_spec_max_conn` 6. Confirmed the `int
  left_len` vs `size_t` comparison in the loop.
- [Phase 3] `git describe HEAD` gives v7.3.6. Blame shows the loop from
  7f445d0435017 (v3.15), 86cffb2c0a59d and 982d7287f8dad (v5.8).
- [Phase 3] 0b1b52851e301 in this tree is the backport of 958f20d5aa0aa,
  patch 1/2.
- [Phase 3] `git merge-base --is-ancestor fbcdcc450c47b HEAD`: not
  present.
- [Phase 4] `b4 dig -a` found a single series (v2) at
  patch.msgid.link/20261012123624.3147417-3-jeff.chen_1@oss.nxp.com. The
  thread mbox shows review only on 1/2 and no NAK.
- [Phase 4] `git log v7.2..stable/linux-7.2.y` on mwifiex shows the
  sibling validation fixes were backported.
- [Phase 5] Confirmed the call path through `sta_cmdresp.c:1226` and
  `sta_cmd.c:2406`. Confirmed the USB 2048-byte cap in `usb.c:72`.
- [Phase 6] `git apply --check` is clean, and the `cmdevt.c` diff from
  the upstream parent to HEAD is empty.
- UNVERIFIED: whether any shipped firmware actually sends malformed
  GET_HW_SPEC TLVs.
- UNVERIFIED: a crash was not reproduced; the oops is inferred from
  reading the code.

The fix is small and obviously correct, applies cleanly, and fixes an
out-of-bounds read on data from the firmware or device in code that has
been there since v3.15.

**YES**

 drivers/net/wireless/marvell/mwifiex/cmdevt.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/cmdevt.c b/drivers/net/wireless/marvell/mwifiex/cmdevt.c
index 268a795db4867..6e04d7da62179 100644
--- a/drivers/net/wireless/marvell/mwifiex/cmdevt.c
+++ b/drivers/net/wireless/marvell/mwifiex/cmdevt.c
@@ -1494,6 +1494,7 @@ int mwifiex_ret_get_hw_spec(struct mwifiex_private *priv,
 	struct hw_spec_max_conn *max_conn;
 	u16 resp_size, api_id;
 	int i, left_len, parsed_len = 0;
+	int tlv_len;
 
 	adapter->fw_cap_info = le32_to_cpu(hw_spec->fw_cap_info);
 
@@ -1559,8 +1560,16 @@ int mwifiex_ret_get_hw_spec(struct mwifiex_private *priv,
 		left_len = resp_size - sizeof(struct host_cmd_ds_get_hw_spec);
 		while (left_len > sizeof(struct mwifiex_ie_types_header)) {
 			tlv = (void *)&hw_spec->tlvs + parsed_len;
+			tlv_len = sizeof(*tlv) + le16_to_cpu(tlv->len);
+
+			if (tlv_len > left_len)
+				break;
+
 			switch (le16_to_cpu(tlv->type)) {
 			case TLV_TYPE_API_REV:
+				if (tlv_len < sizeof(struct hw_spec_api_rev))
+					break;
+
 				api_rev = (struct hw_spec_api_rev *)tlv;
 				api_id = le16_to_cpu(api_rev->api_id);
 				switch (api_id) {
@@ -1613,6 +1622,9 @@ int mwifiex_ret_get_hw_spec(struct mwifiex_private *priv,
 				}
 				break;
 			case TLV_TYPE_MAX_CONN:
+				if (tlv_len < sizeof(struct hw_spec_max_conn))
+					break;
+
 				max_conn = (struct hw_spec_max_conn *)tlv;
 				adapter->max_p2p_conn = max_conn->max_p2p_conn;
 				adapter->max_sta_conn = max_conn->max_sta_conn;
-- 
2.53.0

