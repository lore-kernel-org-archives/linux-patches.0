Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874953;
	b=ZwrazlgznZxc1v+Z9i3D4rYwniNXsdMRFcTuIBiolRMVqTTwcSPBYvMj7TxDThn0IAdU
	 Tj24cX920ne2WA9PPYvq++68nuc2CVZgiksMjOoK8FNSpq3DoA7Lbh9svgtApXkoqC4xK
	 orUeJovcu+kEryW/+7IeREaiuUs1a22QoJ6RJASOwri0v+MPhiP+qJlIrVOGaUJ7gVUUp
	 ab5ZMms8wpSLxo9frRKL5Q26YxFf7stgKtyHAqU5XjOpdsVK9Cj0lRDqTsr3eJOcGc5hR
	 tFafjB01/scu2KtiJBDTJ6NCtMs4FoD4xcARweXwWshT+gkJSoOLXYJsFkKZ5sJwcYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=h9+As3ChVZakucW3yDQE5LjDcf42kCzy6NxfNG/nqm0=;
	b=rijmFgb9dlZCY66lZ1iGcXdmVhLyLwLdo4OS9SsPuhU21nzeaw4ISdEhuOnhh3sA8e4D
	 yXCHzJDR9zWk0GsgWfG3sSNPYEJD/FahfJedRjhFh1IdTPoFGgTxq2slKTwHppfqaMrJR
	 GtR+NP6DOy5eIcT+l/8DTphopnuGVhst2cURVNFeJQaY5SIwNSeCY4z1aZVMQ/uGr/EB+
	 vbCYEtM84T6/IbYnVWri0cBBBNwUZanpyNp92xw+U0e9fv7W99H4OvwDMk9ZmgoKqMeWW
	 WiqoleO1dx1SxI/mod7ECAB4VV3njPePimqKIdEiMovLzh9SsHjVUENwC0iXYQ5N2Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsHT2p5f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0134261664AD;
	Mon, 21 Dec 2026 17:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsHT2p5f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68D371F000DA;
	Mon, 21 Dec 2026 17:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874952;
	bh=h9+As3ChVZakucW3yDQE5LjDcf42kCzy6NxfNG/nqm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TsHT2p5fzgupJG9VkcYAxuXuvlRXl4OgrRxdux+cQInPV9KdnKVqbzuLyaNyr7qhj
	 OSWhmn8Z54D6ViEkAWBkVgPZd5nh7wHBa1x15eCrId1nQLI9FqOqpIOstCapfLFvmc
	 Bi0XJC8LuZZB78BUzdS/hGxM5hjpfw3UPioRCTzPtXcl/du7Z+V3JsSuL3NtjakwcJ
	 Kf7qJCu74tmeruGY3HyZCpD7/R7DpCxjTUsUFFqIyb2iI2GMSDFSjbpzd3gvXl8oV2
	 tWYzd2ysa5iTbz4TxmW7AHLG6JqWpqGkKzsKZObQ251RzDuTxhjfUACAgf6or6qmpL
	 z1E+tEFcCWAdA==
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: rtw89: wow: check AOAC report C2H event length
Date: Mon, 21 Dec 2026 12:04:32 -0500
Message-ID: <20261221171316.1184659-957-sashal@kernel.org>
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

[ Upstream commit 39884f761fe68b58f1f2b35d2abef855f006a986 ]

The AOAC report C2H event contains fixed-size fields including GTK
and IGTK. The received C2H skb may contain less data than the expected
AOAC report size.

Check the skb length before processing the AOAC report to ensure the
complete report is available.

Signed-off-by: Chih-Kang Chang <gary.chang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260923072741.54118-3-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# wifi: rtw89: wow: check AOAC report C2H event length (upstream
39884f761fe68) for v7.3.6

**Verdict: YES.** It is a small, standalone bounds check for code that
has been in this tree since v6.10, it applies cleanly, and it closes an
out-of-bounds read.

## Phase 1: Commit message
- **1.1 Subject:** `wifi: rtw89: wow:`, verb "check". It adds a missing
  length check before parsing the AOAC report the firmware sends back.
- **1.2 Tags:** author Chih-Kang Chang (Realtek). Signed-off-by Ping-Ke
  Shih, the rtw89 maintainer. Link is
  `20260923072741.54118-3-pkshih@realtek.com`. There is no Reported-by,
  Tested-by, Fixes: or Cc: stable.
- **1.3 Body:** the report struct has fixed-size fields (GTK, IGTK and
  others), but the received skb may be shorter. The cover letter says
  this is "out-of-bound checking reported by LLM tool". No crash or user
  report is cited.
- **1.4 Hidden fix?** It is an explicit out-of-bounds read fix (category
  6).

## Phase 2: Diff
- **2.1 Scope:** one file (`mac.c`), +8 lines, one function,
  `rtw89_mac_c2h_wow_aoac_rpt()`. Surgical.
- **2.2 Before:** the handler casts `skb->data` to `struct
  rtw89_c2h_wow_aoac_report` and copies every field without checking the
  length.
  - **After:** if `skb->len < sizeof(*c2h)`, it warns, sets `data.err =
    true`, and jumps straight to `rtw89_complete_cond()`.
- **2.3 Mechanism:** the struct is 156 bytes (8-byte `c2h_hdr` + 148
  bytes of payload). Both the PCI path (`pci.c:369`) and the USB path
  (`usb.c:474`) allocate the C2H skb with exactly `desc_info->pkt_size`.
  A short report therefore makes the memcpy/le64 reads run past the skb
  data. The garbage lands in `rtw_wow->aoac_rpt`, which on WoWLAN resume
  is pushed to mac80211 as PTK/GTK/IGTK sequence counters and GTK/IGTK
  key material (`wow.c:395-441`).
  - The dispatcher (`rtw89_mac_c2h_handle`, `mac.c:6235`) calls this
    handler for any WOW/AOAC C2H, not only when the driver asked for
    one.
- **2.4 Quality and risk:** obviously correct. On failure, `data.err`
  turns into `-EFAULT` in `rtw89_wait_for_cond_eval()` (`core.c:6583`).
  `rtw89_wow_get_aoac_rpt()` then logs an error and skips the key
  update, and resume continues. The success path is unchanged. The
  struct layout has not changed since it was created (`git log -L` on
  the struct shows only ff53fce5c78ba), so a correct full-length report
  always passes the check.

## Phase 3: History
- **3.1 Blame:** the handler comes from ff53fce5c78ba (22 lines),
  940cd99625de8 (IGTK) and d9dd3ac77cf7c (wait condition). All three are
  v6.10 / v6.12 era and all are in this tree.
- **3.2 Fixes:** no Fixes: tag. The effective origin is ff53fce5c78ba,
  which is present here.
- **3.3 Series:** this is patch 2/3 of "add out-of-bound checking and
  reset map for hw_reconfig flow".
  - 1/3 (533c404af22c5, SER link map) is unrelated.
  - 3/3 (cab0aec92072f, key-index check in `wow.c`) is a separate,
    independent sibling.
  - This patch is standalone.
- **3.4 Author:** a regular Realtek rtw89 contributor, mostly WoW work;
  it was applied by the maintainer.
- **3.5 Dependencies:** none. `rtw89_warn` and
  `rtw89_completion_data.err` already exist here (`mac.c` mlo handler).

## Phase 4: Mailing list
- **4.1** `b4 dig` matches `[PATCH rtw-next 2/3]` at
  https://patch.msgid.link/20260923072741.54118-3-pkshih@realtek.com.
  There was a single revision (v1). The only reply is the maintainer's
  "3 patch(es) applied to rtw-next" (2026-09-30). There were no
  objections and no stable nomination.
- **4.2** Sent to linux-wireless by the maintainer.
- **4.3** There is no bug report; per the cover letter it was found by
  an LLM tool.
- **4.4** The siblings are covered in 3.3.
- **4.5** A lei search on lore for the subject found no stable
  discussion.

## Phase 5: Semantics
- **Call chain:** RX (PCI NAPI or USB) → `rtw89_core_rx_process_report`
  → `rtw89_fw_c2h_irqsafe` → `c2h_work` → `rtw89_fw_c2h_cmd_handle` →
  `rtw89_mac_c2h_handle` → this handler.
- **Who controls the input:** the firmware or device does; userspace
  does not, directly. On USB, a malicious or broken device could send a
  short report.
- **Similar patterns:** upstream fixed several sibling rtw89 out-of-
  bounds reads in the same cycle (0a53612e780cd, 4b639de3bd853,
  cfa33d16a4187). A similar rtw89 PHY-status length check was assigned
  CVE-2026-97500.

## Phase 6: This tree
- `git describe` gives v7.3.6. The buggy code is present
  (`mac.c:5890-5916`).
- `git apply --check` applies cleanly, with hunks at offset -1.
- No equivalent fix is present. 7.3.y already carries comparable rtw89
  hardening: 05900047061ff ("cap firmware section_num before parsing")
  and 1d8cd3c8de8ca (the WoW AKM IE length fix).

## Phase 7: Subsystem
This is a Wi-Fi driver for common Realtek 802.11ax/be laptop chips and
USB dongles: important but peripheral. The driver is under active
development.

## Phase 8: Impact and risk
- **Who is affected:** rtw89 users, through the WoWLAN resume path (the
  handler itself runs on any AOAC C2H).
- **Trigger:** truncated or malformed firmware output, or a malicious
  USB device. Not common.
- **Severity:** MEDIUM. It is an out-of-bounds read past the skb that
  feeds garbage key counters and key material into mac80211 after
  resume.
- **Benefit vs risk:** moderate benefit, very low risk. Eight lines, the
  error path is already handled, and there have been no upstream follow-
  ups or Fixes: since v7.4-rc1.

## Phase 9: Synthesis
**For:**
- A real memory-safety gap (out-of-bounds read) in code that has shipped
  since v6.10.
- Tiny, obviously correct, written by the vendor and applied by the
  maintainer.
- Applies cleanly and has no dependencies.
- Matches sibling hardening already accepted in this tree.

**Against:**
- No observed crash; the issue was found by a tool.
- Needs misbehaving firmware or a malicious device to trigger.

**Stable rules:**
1. Obviously correct: PASS
2. Fixes a real bug: PASS (out-of-bounds read on short input)
3. Important issue: PASS, borderline (memory safety, medium severity)
4. Small and contained: PASS (+8 lines)
5. No new features or APIs: PASS
6. Applies to this tree: PASS

**Exception category:** none applies.

## Verification
- [Phase 1] Read the upstream commit 39884f761fe68 on origin/master.
  Tags as listed above; no Fixes:, Reported-by or Cc: stable.
- [Phase 2] Read `mac.c:5890-5916`, the struct at `fw.h:4276` (156
  bytes), the dispatcher at `mac.c:6204-6254`, and the error propagation
  at `core.c:6545-6586` (`data.err` → `-EFAULT`). Checked the consumers
  in `wow.c` (622-647, 1435-1442, 395-441).
- [Phase 2] Confirmed RX skbs are sized to `pkt_size` (`pci.c:369`,
  `usb.c:474`, `rtw89_alloc_skb_for_rx` in `core.h`).
- [Phase 3] Ran `git blame` and `git describe --contains`: the origin
  commits are from the v6.10 / v6.12 cycles and are in HEAD. The struct
  has not changed since ff53fce5c78ba. Found no follow-up commits
  referencing 39884f761fe6.
- [Phase 3] Identified the series siblings 533c404af22c5 and
  cab0aec92072f and confirmed this patch does not depend on them.
- [Phase 4] `b4 dig -c`, `-a` and `-m`: single v1 submission; the cover
  letter says "reported by LLM tool"; only reply is the maintainer
  applying it. lei search found no stable thread.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check -v`
  succeeded with offset -1. The sibling hardening commits 05900047061ff
  and 1d8cd3c8de8ca are present in v7.3..HEAD.
- UNVERIFIED: whether any shipped Realtek firmware actually emits a
  short AOAC report. I am relying on the vendor's authorship and the
  unchanged struct for the claim that valid reports are never rejected.

**YES**

 drivers/net/wireless/realtek/rtw89/mac.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/mac.c b/drivers/net/wireless/realtek/rtw89/mac.c
index 093291e8854dd..ad849e4b4a50f 100644
--- a/drivers/net/wireless/realtek/rtw89/mac.c
+++ b/drivers/net/wireless/realtek/rtw89/mac.c
@@ -5897,6 +5897,13 @@ rtw89_mac_c2h_wow_aoac_rpt(struct rtw89_dev *rtwdev, struct sk_buff *skb, u32 le
 		(const struct rtw89_c2h_wow_aoac_report *)skb->data;
 	struct rtw89_completion_data data = {};
 
+	if (skb->len < sizeof(*c2h)) {
+		rtw89_warn(rtwdev, "wow: aoac rpt skb len %u is too short\n",
+			   skb->len);
+		data.err = true;
+		goto out;
+	}
+
 	aoac_rpt->rpt_ver = c2h->rpt_ver;
 	aoac_rpt->sec_type = c2h->sec_type;
 	aoac_rpt->key_idx = c2h->key_idx;
@@ -5913,6 +5920,7 @@ rtw89_mac_c2h_wow_aoac_rpt(struct rtw89_dev *rtwdev, struct sk_buff *skb, u32 le
 	aoac_rpt->igtk_ipn = le64_to_cpu(c2h->igtk_ipn);
 	memcpy(aoac_rpt->igtk, c2h->igtk, sizeof(aoac_rpt->igtk));
 
+out:
 	rtw89_complete_cond(wait, RTW89_WOW_WAIT_COND_AOAC, &data);
 }
 
-- 
2.53.0

