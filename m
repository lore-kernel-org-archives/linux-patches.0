Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875135;
	b=oWJkJr+cpTPiNcuqlVLODu5G41pW1yhfXdJyd726jENhopbDq/BydP8QPKX3Xoegnn0t
	 cjD+VaBOv+elXt0JkEHQDrsuPi8eQaWyZenu5LoVwS3ph00rPnlweQaBvULA4Wlccn97Z
	 kIL94Vf5ue/zatnA4cAEaBCBGi/DqPQGIwWSYyHKNqhw0RcOdqYqLwhURPCgkhPdXShZ4
	 8K6NEj9lCAkS6oFGWkPxHvz2YW0V5nQnA/BKWdLy9iyvCTM55RiQkJi95lSTz5VlJ7gc8
	 AS8Qwsq0eJ8PAcoC4YOkGOAMwGCDeO5R2W9addjz17fPMe1lf7fCELZaooKV0jvSnjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=LhQITs6aa+2lKAW4SRstpI0yvcdKK/ZpjCKBh93xKLg=;
	b=EJ/Ii0GyL3rroaPXjCOnWWk44FZSmzkTV/LFUAWVyZoNXATgsU1HedMAazZGIagFMo0j
	 AFM3kUyQ+3To5Bfh/FLK2sSDzjISZ4GooOykN9902fLGC2wZQtJ0mOH3xkaVmlVlI9Dvu
	 ee899JYrH6U4gpO+8BOrL2sO9kbhp+69tPJS3sH0UE4L7gypCp5G3+1VpfACqkJg1L2n2
	 8a8B/LTmSXwUHp99O3a2SJPtSBTJYEuQ5iW8GmPmj/aixRMIH+fXhRFWU54EMDBNCo85a
	 rsbcWNJ6zr1f6hxDBbmqhv33gxPpjMlein23QcWAmjxIDPSwJqMeSIuJ1xjAq4fn8xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tks9Jl0g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C9660CD559;
	Mon, 21 Dec 2026 17:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tks9Jl0g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D021A1F000DA;
	Mon, 21 Dec 2026 17:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875135;
	bh=LhQITs6aa+2lKAW4SRstpI0yvcdKK/ZpjCKBh93xKLg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tks9Jl0gRZfy1ds3ywuil2zOxCMYMP41K5Ea8V3FfWxi7Io4WtaYaDFOs37ccUklL
	 BBGJSO/ghnm+nljH0exj6ZgTVJcBDxwz0y6xdW4/CzEkUFHG6m4EojMwd2rDXG2og8
	 iJiO9aXhG8GzRNrdxHLwM4RwfzyIOaRc1n8pC/9Igad5DMQu9w3avRlrws0Ty1bBBp
	 IpSaE/fizv9+ZVqCh9Nkz+TWM94pdtFYgQEBAsRyJB7hm5LbfjKQMJBqKktVvZcbo6
	 ZwAJRKKthSLU4PXgAATAaJYLTgPQx4+flSUO0FN8GzOEhqjcGj3xy86k594EzP0Y0h
	 2Qe2EDu8D7emw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ching-Te Ku <ku920601@realtek.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: coex: fix SET_H2C_MACRO not sent for BTC_FEAT_H2C_MACRO chips
Date: Mon, 21 Dec 2026 12:06:16 -0500
Message-ID: <20261221171316.1184659-1061-sashal@kernel.org>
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

From: Ching-Te Ku <ku920601@realtek.com>

[ Upstream commit a4eb406f1705b21cd689f482ba49a185e61ae187 ]

For chips with BTC_FEAT_H2C_MACRO (e.g. RTL8922D), _send_fw_cmd
buffers each BTC H2C command as a TLV entry into hbuf, then falls
through to the shared rtw89_fw_h2c_raw_with_hdr call. The else-
branch was missing the reassignment of h2c_func, buf, and len to
SET_H2C_MACRO and hbuf before that shared send, causing each
command to be delivered directly rather than through the MAC FW
macro mechanism 8922D requires. Add the three assignments and
reset hbuf after the macro is sent.

Signed-off-by: Ching-Te Ku <ku920601@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260916072238.62574-2-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a4eb406f1705` to the checked-out v7.3.6 tree.** The RTL8922D
driver enables firmware macro mode during normal interface startup, but
sends eligible coexistence commands with the wrong firmware command ID
and payload. The patch applies cleanly. In a transport test using the
local send function, the original code also dropped the seventh command
after retaining six earlier payloads. The patched code sent all seven
with the required framing and cleared the buffer after each attempt.

### Phase 1 — Commit message

- **1.1 Record:** `wifi: rtw89: coex` is the subsystem. The action is
  `fix`. The stated intent is to send `SET_H2C_MACRO` on chips that
  require it.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ching-Te Ku
  <ku920601@realtek.com>`, `Signed-off-by: Ping-Ke Shih
  <pkshih@realtek.com>`, and `Link:
  https://patch.msgid.link/20260916072238.62574-2-pkshih@realtek.com`.
  There are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`,
  `Acked-by`, or stable Cc trailers. [Original submission](https://patch
  .msgid.link/20260916072238.62574-2-pkshih@realtek.com)
- **1.3 Record:** The author identifies RTL8922D and explains that the
  driver builds a type-length-value entry in `hbuf`, then passes the
  original function ID, buffer, and length to the firmware transport.
  The message gives no affected kernel version, crash trace, or measured
  radio symptom.
- **1.4 Record:** This is an explicit protocol fix. Inspection also
  reveals a second consequence of the missing reset: retained entries
  can make the driver reject a later command before transmission.

### Phase 2 — Diff

- **2.1 Record:** Only `drivers/net/wireless/realtek/rtw89/coex.c`
  changes, with seven lines added and none removed. Only
  `_send_fw_cmd()` changes.
- **2.2 Record:** After appending the entry, the patch selects
  `SET_H2C_MACRO`, `btc->hbuf`, and `btc->hbuf_len` for the send. After
  counting success or failure, it clears the macro buffer on either
  outcome. The direct-send branch returns earlier. [Local send
  path](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:1048)
- **2.3 Record:** This fixes command framing and buffer bookkeeping. On
  v7.3.6, the full-buffer guard increments `cnt_h2c_fail` and returns
  zero without submitting the command. A caller checking only the return
  value can therefore see apparent success. [Buffer-full
  guard](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:1085)
- **2.4 Record:** The transport copies the payload into an skb before
  submitting it, so clearing `hbuf` after the call is safe. Clearing it
  on send failure discards that attempted command, consistent with the
  existing explicit-macro path. The candidate adds no retry, allocation,
  lock, or API. [Firmware transport](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:8979)

### Phase 3 — Git history

- **3.1 Record:** Blame and the introducing diff identify `a67bb858ba4d`
  (“Refine send firmware command function”) as the origin of the faulty
  buffering branch. Ancestry checks place it in the v7.3 development
  cycle, present by v7.3-rc1 and in this checkout.
- **3.2 Record:** There is no `Fixes:` target to follow. The introducing
  commit was identified independently from the changed lines.
- **3.3 Record:** `4406b550ae2d` fixed a duplicate send by returning
  from the direct branch. It is in this tree. The buffered branch still
  falls through with the original arguments.
- **3.4 Record:** Ching-Te Ku authored the introducing change, the
  duplicate-send fix, and other recent coexistence changes.
  `MAINTAINERS` lists the second signer, Ping-Ke Shih, as the rtw89
  maintainer. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:23044)
- **3.5 Record:** All symbols and state used by the candidate exist
  locally. A later change, `c43d4f8796dc`, allows an entry to exactly
  fill `hbuf`. That addresses a separate boundary condition and is
  unnecessary for this framing fix.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched by patch ID. It found one revision,
  v1, posted September 16, 2026 as patch 01/15. The archived reply from
  Ping-Ke Shih records upstream application. The retrieved thread
  contains no objection, revision request, or reviewer stable
  nomination. [Maintainer reply](https://lore.kernel.org/linux-
  wireless/4170fedf-
  ee05-496e-8b9a-f67fb367d33e@RTKEXHMBS05.realtek.com.tw/)
- **4.2 Record:** `b4 dig -w` identified Ping-Ke Shih, `linux-
  wireless@vger.kernel.org`, and Ching-Te Ku. The thread supplies no
  independent test result or formal review trailer.
- **4.3 Record:** The commit link points to the patch submission.
  Archive searches found the posting and maintainer reply, with no
  separate field report or affected-user count.
- **4.4 Record:** The 15-patch series covers RTL8922DE coexistence. This
  first patch uses existing interfaces and builds independently of the
  later report-format, policy, and Bluetooth changes. [Series cover
  letter](https://lore.kernel.org/linux-
  wireless/20260916072238.62574-1-pkshih@realtek.com/)
- **4.5 Record:** Searches of the stable archive for `SET_H2C_MACRO` and
  for `rtw89` with `macro` returned no matching discussion.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `_send_fw_cmd()` is the sole modified function. It
  reuses `_reset_h2c_macro()`, which clears the byte count, entry count,
  and buffer contents.
- **5.2 Record:** There are 14 direct call sites in ten functions:
  `rtw89_btc_fw_set_slots`, `rtw89_btc_fw_en_rpt`, `btc_fw_set_monreg`,
  `_fw_set_policy`, `_fw_set_gpio`, `_set_bt_ignore_wlan_act`,
  `_set_bt_tx_power`, `_set_bt_rx_gain`, `_set_bt_afh_info`, and
  `_sned_h2c_w2bscbd`. The direct-send exceptions determine which
  commands take the affected branch.
- **5.3 Record:** `_send_fw_cmd()` appends the original command ID, two
  length bytes, and the payload. `rtw89_fw_h2c_raw_with_hdr()` copies
  the bytes, constructs the header from the supplied class and function,
  and calls `rtw89_h2c_tx()`. This establishes that the three changed
  arguments control what reaches the transport.
- **5.4 Record:** Opening the first wireless interface reaches mac80211
  `drv_start()`, `rtw89_ops_start()`, `rtw89_core_start()`, and
  `rtw89_btc_ntfy_init()`. Initialization selects macro mode and calls
  `rtw89_btc_fw_set_slots()`, which submits `SET_SLOT_TABLE` through
  `_send_fw_cmd()`. This is a normal startup path. [mac80211 interface
  open](/home/sasha/linux-cve/net/mac80211/iface.c:1468) · [Driver
  startup](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.c:6695) · [Coexistence
  initialization](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:8756)
- **5.5 Record:** The neighboring explicit `SET_H2C_MACRO` branch
  already resets `hbuf` after a transport attempt. Searching the driver
  found no separate flush that repairs the buffered fallthrough.
  [Existing macro reset](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:1063)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports **v7.3.6**, commit
  `1a0388846138`. RTL8922D has `.para_ver = 0x3ff`, which includes
  `BTC_FEAT_H2C_MACRO` at bit 5. The PCI driver and its Kconfig entry
  are present. The current build configuration has rtw89 disabled, but
  this tree supports configurations that enable it. [Chip
  descriptor](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8922d.c:3775) · [Feature
  bit](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.h:268) ·
  [Kconfig](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/Kconfig:175)
- **6.2 Record:** `git apply --check` succeeded. The local send and
  reset functions matched the candidate parent byte-for-byte. Applying
  the patch to a temporary copy produced the upstream fixed functions
  byte-for-byte, and the patched `coex.o` compiled.
- **6.3 Record:** Local file history and direct source inspection found
  no equivalent fix. The earlier duplicate-send change leaves this
  branch exposed.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL**, in the requested criticality scale.
  The change affects Realtek rtw89 Wi-Fi/Bluetooth coexistence on macro-
  enabled hardware.
- **7.2 Record:** The subsystem is actively maintained. The latest 20
  driver changes in this checkout include RTL8922DE build enablement,
  coexistence corrections, firmware handling, and PCI/USB changes.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified affected population is users of
  RTL8922DE/RTL8922DE-VS hardware running its PCI driver. Both variants
  reference the RTL8922D chip descriptor. [PCI
  bindings](/home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/rtw8922de.c:72)
- **8.2 Record:** Normal interface startup on an initialized, powered
  device issues eligible commands. The framing error is deterministic
  and requires no race. Direct invocation by an unprivileged process was
  not established.
- **8.3 Record:** **MEDIUM**, a hardware-functionality failure. The
  observed driver behavior is wrong command framing followed, for a
  buffer-filling sequence, by command loss. In a mock-transport test
  with seven 300-byte payloads, the original function submitted six raw
  commands, counted one failure, and retained 1,818 bytes. The patched
  function submitted seven macros, counted zero failures, and retained
  zero bytes. Radio throughput, audio quality, and firmware behavior on
  physical hardware were not measured.
- **8.4 Record:** The benefit is substantial for affected adapters
  because the command path runs during ordinary startup. Regression risk
  is low. The change is confined to the buffered path, and tests
  exercised macro framing, reset after transport failure, a direct-send
  exception, and non-offload operation.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a reachable local
  defect, demonstrated command loss, a clean standalone application, a
  successful object build, and passing transport tests. The remaining
  uncertainty is the magnitude of the on-device symptom and the absence
  of a reported hardware test.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Exact patched functions passed
  framing and reset tests. The patched object compiled. |
  | Real bug affecting users | PASS | Supported hardware selects this
  path during interface startup. |
  | Important issue | PASS | Required coexistence commands are misframed
  and later commands can be dropped. |
  | Small and contained | PASS | Seven insertions in one function and
  one file. |
  | No new feature or API | PASS | Uses the existing firmware opcode,
  staging buffer, and reset helper. |
  | Applies to this tree | PASS | Clean apply and successful object
  build against the checkout. |

- **9.3 Record:** This is a hardware-specific firmware protocol
  correction. It qualifies under the ordinary functional bug-fix rule
  without requiring an exception.
- **9.4 Record:** Recommend the standalone backport to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject and supplied blob IDs to `a4eb406f1705`. Read
the full Git message, author, committer, and trailers. |
| 2 | Inspected `git show --numstat`, the complete parent function, the
reset helper, and the transport’s skb copy. Confirmed seven insertions
and both success and error paths. |
| 3 | Ran line-limited blame, path-limited file and author histories,
`git show` on the introducing and related fixes, and `git merge-base
--is-ancestor` checks. Confirmed the origin, release boundary, earlier
direct-send fix, and mainline ancestry. |
| 4 | Ran `b4 dig` in patch-match, revision, recipient, and mbox modes.
Read the cover letter, patch subjects, and maintainer reply. Direct web
retrieval failed and HTTP GET returned 403. `b4` retrieved the thread,
and `lei` archive queries verified the submission and searched for
separate bug and stable discussions. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
enumerate callers, trace first-interface startup, inspect the skb copy,
and locate all macro-buffer resets. |
| 6 | Checked `git describe HEAD`, Makefile version, chip flags, PCI
bindings, Kconfig, `.config`, and local history. Ran clean-apply and
exact-function comparisons. Built the patched object in a temporary
directory and verified the driver source remained clean. |
| 7 | Checked the rtw89 `MAINTAINERS` entry and the latest 20 path-
limited driver commits. |
| 8 | Compiled and ran the original and patched send functions with a
mock firmware transport. Checked opcode, both length bytes, payload,
repeated sends, failure cleanup, second-Bluetooth ID preservation, LNA
bypass, and non-offload transmission. Physical-device effects and direct
unprivileged triggering remain unverified. |
| 9 | Compared the verified scope, reachability, test results, and local
applicability against the checkout’s stable rules. |

**YES**

 drivers/net/wireless/realtek/rtw89/coex.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index eb009f8108561..e4abb61c0bacf 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -1102,6 +1102,10 @@ static int _send_fw_cmd(struct rtw89_dev *rtwdev, u8 h2c_class, u8 h2c_func,
 			    "[BTC], %s():Buffer H2C-MACRO cnt=%d/bt%d-func=%s/len=%d\n",
 			    __func__, btc->hbuf_cnt, bid,
 			    id_to_h2c(h2c_func_mask), len);
+
+		h2c_func = SET_H2C_MACRO;
+		buf = btc->hbuf;
+		len = btc->hbuf_len;
 	}
 
 	ret = rtw89_fw_h2c_raw_with_hdr(rtwdev, h2c_class, h2c_func, buf, len,
@@ -1111,6 +1115,9 @@ static int _send_fw_cmd(struct rtw89_dev *rtwdev, u8 h2c_class, u8 h2c_func,
 	else
 		pfwinfo->cnt_h2c++;
 
+	if (h2c_func == SET_H2C_MACRO)
+		_reset_h2c_macro(btc);
+
 	return ret;
 }
 
-- 
2.53.0

