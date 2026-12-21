Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874934;
	b=ab1AD1L0zc1kCGGHYfxAw9+nwvCZFXHlYVp5q6ehSyPxOUsxaD4sVycYAGQRKxzryiQ3
	 YwsS/EWKMQZykuUCw01WNOUZzCSGSLCv7NN7Q9uXrm1wmLIMK/Jll5trLAYinCQUS406I
	 YDB8gFEWhdM+Q9qZu5nDtw6VKdOoJfC3LfRawIdLBaIjPoCXjRlhh7+UdOOvkzMmkcNv4
	 Efe03fzC5fH+ytk8wfp1/fQVMMg0W7704QXUzr3yS8BTbyrST/Q7TJIGG6xe5MVTVfMcA
	 pU1VVpfd2Hyy0rrT5GA6NpekX/Wth2yg2XGKjE3BhGg2S0Kgma+XmWkstSvtmuhzKBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=T2VIPhfHtzJavdcTZ3HJyt+/HIdmzkBzKEZeLkierY4=;
	b=uK+wzy3McDVT8CshXozT4WrzVBz0nUkwl4cgolM717nPruQHSXxP34fJ85qYs8voZAVk
	 ALUQot+/5Oe/coyiX9qcK8O7fQTLkKwnj6N1U0JjHsiN5//CZE7wURDHrNxHdpZi1Sc0s
	 tjUsg++MrnQEVYUdRIFUpxICQPExwm+bJLrCexf1Baq5mUPasG0BK9POqu/LK1p72ZwIS
	 3rg0yvryqYS9m6S22kARyjoAGPsMVni9j3mlC9cKfOeFJrSaUXkIEjibnY8Q/rDFxAxfH
	 63XNwmEKEdZApnKjk9WCm9o3ZZ2ty7MDGQI5SYzNy3KBQbhe0HBM+bb93jleAheTERw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu44r9+2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74B061635A5;
	Mon, 21 Dec 2026 17:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu44r9+2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF311F000D9;
	Mon, 21 Dec 2026 17:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874934;
	bh=T2VIPhfHtzJavdcTZ3HJyt+/HIdmzkBzKEZeLkierY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pu44r9+2bLtXbQ3pF5OaP3Qe27XKtYhYe52juQhQeFE+jEUN8QiP6q7fVwNzfGBo7
	 9YFWMSMJ2VH5QBwLvd+qb9Dla78H6KcgFFyJt6hpWMnrNnoOxvqM7/m6O7fqyKS9LH
	 O2pNBweB3yzCbQQ1AJLocA97+G5v5gC12K0dYKedTajzLEe2d53i/Esg6flnne7zvp
	 YEGI3hDlolNilk2i7NBETUd4clOqkPwPyrPsJtDfBcinJqDD+WzS2XvcIehY6FeznE
	 4qWCvyfSnX6aTA/AAFyqRr/7qa6l9ulVcpbzgmiGFdGIfwWGDcfT4Xgsgc2Q0txwLD
	 NzMGAAOPETCDQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chris Lu <chris.lu@mediatek.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	matthias.bgg@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] Bluetooth: btmtk: Route firmware debug event to the diag channel
Date: Mon, 21 Dec 2026 12:04:21 -0500
Message-ID: <20261221171316.1184659-946-sashal@kernel.org>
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

From: Chris Lu <chris.lu@mediatek.com>

[ Upstream commit 13095bb5ce1f3b5d720de252e1410d178cf1155b ]

MediaTek controllers may emit a firmware debug event on the ACL channel
using the reserved handle 0x0efd, which shows up in the ACL header as
0x2efd once the start fragment flag is included.

Neither btmtk_usb_recv_acl() nor btmtksdio_recv_acl() recognizes it, so
the packet is passed to the HCI core, which has no connection with that
handle and complains:

  Bluetooth: hci0: ACL packet for unknown connection handle 3837

Handle it the same way as the existing firmware debug logging packets and
forward it to the diagnostic channel instead.

Confirmed with MTK internally that this event's wire format is fixed:
firmware always sends it as a single ACL_START packet and never splits
it into a continuation (ACL_CONT, which would show up as 0x1efd). Add a
comment above the switch spelling that out for this and the other
vendor-reserved handles already handled here (0xfc6f, 0x05ff, 0x05fe),
so review tooling doesn't keep flagging the apparent lack of a matching
continuation case.

Verified on MT7922: under the condition that triggers this firmware
debug event, it is now routed to the diag channel instead of reaching
the host as an unknown ACL packet.

Signed-off-by: Chris Lu <chris.lu@mediatek.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I have what I need. My recommendation for 7.3.6 is **YES**: it's a two-
line change with no realistic risk, it applies cleanly, and the error
message it silences on popular MediaTek Bluetooth chips has been
reported by many users. It's a borderline call, because the bug causes
log noise and lost debug data, not a crash or corruption. The full
walkthrough follows.

## Phase 1: Commit message

**1.1 Subject.** Subsystem `Bluetooth: btmtk:`; verb "Route" (no "fix").
Intent: send the MediaTek firmware debug event (ACL handle 0x2efd) to
the diag channel instead of the HCI core.

**1.2 Tags.**
- Signed-off-by: Chris Lu (MediaTek, the author) and Luiz Augusto von
  Dentz (Bluetooth maintainer, who applied it).
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Link: or Cc:
  stable. That's expected for a commit under review.

**1.3 Body.**
- MTK firmware sends a debug event on the ACL channel using reserved
  handle 0x0efd (0x2efd with the start-fragment flag).
- Neither `btmtk_usb_recv_acl()` nor `btmtksdio_recv_acl()` recognises
  it, so it reaches the HCI core, which logs `Bluetooth: hci0: ACL
  packet for unknown connection handle 3837`.
- MTK confirms the event is always one ACL_START packet. The new comment
  documents that for all the vendor-reserved handles.
- Verified on MT7922.

Record: symptom is a spurious error-level kernel message, and the
firmware debug data never reaches the diag/monitor channel.

**1.4 Hidden fix?** Yes, in a mild sense: it's quirk-style handling of a
vendor-reserved handle, not a feature.

## Phase 2: Diff

**2.1 Inventory.**
- `drivers/bluetooth/btmtk.c`: +8 lines (7 comment, 1 `case 0x2efd:`) in
  `btmtk_usb_recv_acl()`.
- `drivers/bluetooth/btmtksdio.c`: +8 lines, same shape, in
  `btmtksdio_recv_acl()`.

Record: two files, one real line each, surgical.

**2.2 Flow.**
- Before: handle 0x2efd → `hci_recv_frame()` → `hci_acldata_packet()` →
  `l2cap_recv_acldata()` finds no connection → `kfree_skb` →
  `bt_dev_err(... 3837)`.
- After: handle 0x2efd → `hci_recv_diag()` → marked `HCI_DIAG_PKT` →
  `hci_rx_work` sends it to the monitor (btmon "vendor diag") →
  `default: kfree_skb`.

**2.3 Mechanism.** Category (h), hardware workaround: a missing vendor-
reserved handle in an existing quirk table. It is handled exactly like
0x05ff and 0x05fe.

**2.4 Quality.** Obviously correct and identical to the neighbouring
cases. The only theoretical risk is a real link that the controller
assigns handle 0x0efd. MTK says the handle is reserved, and this path
runs only for MTK controllers (`btusb_main.c:4393`, `btmtksdio.c:489`).

## Phase 3: Git history

- **3.1 Blame.** The `btmtk.c` switch comes from 6dc22ab9f085a (Chris
  Lu, 2024, moved from btusb). The `btmtksdio.c` switch comes from
  db57b625912ab (Sean Wang, 2021). Both are in 7.3.6.
- **3.2 Fixes: tag.** None.
- **3.3 Series.** Patch 1/3 of v2 "firmware debug event routing and WMT
  FUNC_CTRL status fixes". The cover letter calls the three patches
  "independent fixes". Patches 2/3 (78b6abd6c7a75) and 3/3
  (8879e3e0a84a8) carried Fixes: tags and are already in this tree.
- **3.4 Author.** Chris Lu is MediaTek's Bluetooth driver engineer and a
  regular contributor to these files (he also wrote 857bb01373d39 here).
- **3.5 Prerequisites.** None. `git apply --check` of upstream
  13095bb5ce1f3 on v7.3.6 succeeds for both files.

## Phase 4: Mailing list

- **4.1 Revisions.** `b4 dig -a` shows v1 (2026-08-26, standalone, only
  bluez.test.bot replied), v1 as 1/3 (2026-09-11), and v2 1/3
  (2026-09-14, applied). The only v1→v2 change is the comment, added
  after a review question about the missing ACL_CONT case. No NAKs.
- **4.2 Recipients.** marcel, johan.hedberg, luiz.dentz, sean.wang
  (MTK), linux-bluetooth, linux-mediatek, LKML. The patchwork bot
  confirms it was applied to bluetooth-next.
- **4.3 Bug reports.** `lei` on lore found the exact message on MediaTek
  hardware in many reports:
  - bugzilla 80791, comments 2023–2026 (one titled `must be hidden
    behind "debug"`)
  - bugzilla 220564, "ACL packet for unknown connection handle 3837 and
    sound interruption", MT7925 0489:e111, several reporters
  - bugzilla 221706/221707 (MT7921), where the reporter blamed the
    message as the "root cause"
  - bugzilla 222151 (MT7925), where the reporter notes it "doesn't
    correlate with the failures"
  - an MT7925 HFP report that ties 0x0EFD to firmware diag data

  Frequency ranges from a few per minute to every few minutes. It's
error level and not rate-limited, and it repeatedly sends people looking
at the wrong cause.
- **4.4** Siblings are independent and already in this tree.
- **4.5** No stable-specific discussion found. Lore web search hit an
  anti-bot page; `lei` worked.

## Phase 5: Semantics

- **Callers.** `btmtk_usb_recv_acl` is reached through `data->recv_acl`
  for every MTK USB controller (MT7921/7922/7925 and others), on the RX
  path for every ACL packet. `btmtksdio_recv_acl` is reached through the
  H4 receive table.
- **Callees.** `hci_recv_diag()` (hci_core.c:2953) only queues to `rx_q`
  as a diag packet; `hci_rx_work` copies it to the monitor and frees it.
- **Reachability.** The firmware emits it on its own; no user action is
  needed beyond normal Bluetooth use.
- **Similar pattern.** Qualcomm 0x2EDC (0b00bee940cb1, "Reclassify
  Qualcomm WCN6855 debug packets"). It is not in the 6.18.y, 6.12.y,
  6.6.y or 6.1.y stable branches, so that precedent was not backported.

## Phase 6: Local tree

- `git describe` gives v7.3.6. Both switch statements exist without
  0x2efd, so the bug is present.
- The patch applies cleanly. The sibling fixes are already here; no
  other fix for 0x2efd exists in the tree.

## Phase 7: Subsystem

Bluetooth driver for very common laptop Wi-Fi/BT combo chips. Importance
is IMPORTANT. The driver is actively maintained, with many recent btmtk
fixes in 7.3.y.

## Phase 8: Impact and risk

- **Who is affected:** users of MediaTek MT79xx Bluetooth (USB and
  SDIO), common in current laptops (Lenovo Legion and others).
- **Trigger:** firmware-initiated during normal use; frequency varies by
  firmware and conditions.
- **Failure mode:** a spurious error-level dmesg line, plus lost diag
  data for btmon. Severity LOW-MEDIUM: no crash and no corruption, but
  widely reported and it misleads debugging.
- **Risk:** extremely low. One `case` label is added, behaviour is
  identical to the existing debug handles, and the rest is a comment.

## Phase 9: Synthesis

**For:**
- Many user reports of the spurious error on popular hardware.
- Quirk-like hardware handling with a one-line functional change.
- Tested by the vendor on MT7922.
- Clean apply; siblings from the same series are already in 7.3.y.
- It also makes the firmware debug data visible to btmon again.

**Against:**
- Cosmetic in effect: the packet was dropped either way.
- No stable nomination from the author or maintainer.
- The comparable Qualcomm fix was not taken into stable.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (vendor-verified, mirrors the
   existing cases).
2. Fixes a real bug that bothers people: PASS (multiple bugzilla
   reports).
3. Important issue: FAIL in the strict sense. It's log noise and lost
   diagnostics, not a crash.
4. Small and contained: PASS (2 functional lines).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS.

**Exception category:** close to a hardware quirk (a vendor-reserved
handle filtered for one chip family).

**Decision:** borderline. The near-zero risk, the many real user reports
on common hardware, and the quirk-like nature outweigh the low severity.

## Verification

- [Phase 1] Read the upstream commit 13095bb5ce1f3 message: no Fixes,
  Reported-by or stable tags.
- [Phase 2] Diff read: one `case 0x2efd:` in each driver, plus a
  comment.
- [Phase 3] `git blame`: the switch statements come from 6dc22ab9f085a
  and db57b625912ab, both in the tree.
- [Phase 3] `git log` on both files: sibling patches 78b6abd6c7a75 and
  8879e3e0a84a8 are already in 7.3.6.
- [Phase 3] `git describe --contains`: first upstream release is
  v7.4-rc1.
- [Phase 3] `git apply --check` on v7.3.6: clean.
- [Phase 4] `b4 dig -a`: v1 (08-26), v1 1/3 (09-11), v2 1/3 (09-14,
  applied); v2 changes only the comment.
- [Phase 4] v1 and v2 thread mboxes: only CI bot replies, no NAKs;
  patchwork bot confirms the bluetooth-next apply; cover letter says the
  three patches are independent.
- [Phase 4] `lei` search found reports of "handle 3837" in bugzilla
  80791, 220564, 221706/221707 and 222151 and in an MT7925 HFP report.
- [Phase 5] `hci_acldata_packet` (hci_core.c:3843) and
  `l2cap_recv_acldata` (l2cap_core.c:7985) confirmed: an unknown handle
  means free plus `bt_dev_err`.
- [Phase 5] `hci_recv_diag` and `hci_rx_work` confirmed: copy to
  monitor, then free.
- [Phase 5] `btmtk_usb_recv_acl` is wired only for MTK devices
  (btusb_main.c:4393).
- [Phase 5] Qualcomm precedent 0b00bee940cb1 is not present in the
  stable 6.18.y, 6.12.y, 6.6.y or 6.1.y branches.
- [Phase 6] `git describe HEAD` gives v7.3.6; the code without 0x2efd is
  present at btmtk.c:1063 and btmtksdio.c:472.
- UNVERIFIED: exact frequency of the event on any given firmware
  version. It's based only on user reports, which range from several per
  minute to roughly every 10 minutes.
- UNVERIFIED: the "sound interruption" in bugzilla 220564 is not caused
  by this. One reporter fixed it with a speaker factory reset, and the
  bugzilla 222151 reporter found the message doesn't correlate with
  their failures, so the fix is not claimed to fix audio.

**YES**

 drivers/bluetooth/btmtk.c     | 8 ++++++++
 drivers/bluetooth/btmtksdio.c | 8 ++++++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/bluetooth/btmtk.c b/drivers/bluetooth/btmtk.c
index ed53e1d8902ca..3ea0d1ef90168 100644
--- a/drivers/bluetooth/btmtk.c
+++ b/drivers/bluetooth/btmtk.c
@@ -1061,6 +1061,13 @@ int btmtk_usb_recv_acl(struct hci_dev *hdev, struct sk_buff *skb)
 	struct btmtk_data *data = hci_get_priv(hdev);
 	u16 handle = le16_to_cpu(hci_acl_hdr(skb)->handle);
 
+	/* The handles below are vendor-reserved values MTK firmware uses to
+	 * tag out-of-band debug/dump data on the ACL channel rather than a
+	 * real connection. Each is always sent as a single, complete
+	 * ACL_START packet, so unlike genuine connection data they never
+	 * arrive fragmented (e.g. 0x2efd is never followed by an ACL_CONT
+	 * continuation, 0x1efd).
+	 */
 	switch (handle) {
 	case 0xfc6f:		/* Firmware dump from device */
 		/* When the firmware hangs, the device can no longer
@@ -1082,6 +1089,7 @@ int btmtk_usb_recv_acl(struct hci_dev *hdev, struct sk_buff *skb)
 		fallthrough;
 	case 0x05ff:		/* Firmware debug logging 1 */
 	case 0x05fe:		/* Firmware debug logging 2 */
+	case 0x2efd:		/* Firmware debug event */
 		return hci_recv_diag(hdev, skb);
 	}
 
diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index 4d996d18652c0..f7bdaebf660d1 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -469,6 +469,13 @@ static int btmtksdio_recv_acl(struct hci_dev *hdev, struct sk_buff *skb)
 	struct btmtksdio_dev *bdev = hci_get_drvdata(hdev);
 	u16 handle = le16_to_cpu(hci_acl_hdr(skb)->handle);
 
+	/* The handles below are vendor-reserved values MTK firmware uses to
+	 * tag out-of-band debug/dump data on the ACL channel rather than a
+	 * real connection. Each is always sent as a single, complete
+	 * ACL_START packet, so unlike genuine connection data they never
+	 * arrive fragmented (e.g. 0x2efd is never followed by an ACL_CONT
+	 * continuation, 0x1efd).
+	 */
 	switch (handle) {
 	case 0xfc6f:
 		/* Firmware dump from device: when the firmware hangs, the
@@ -478,6 +485,7 @@ static int btmtksdio_recv_acl(struct hci_dev *hdev, struct sk_buff *skb)
 		fallthrough;
 	case 0x05ff:
 	case 0x05fe:
+	case 0x2efd:		/* Firmware debug event */
 		/* Firmware debug logging */
 		return hci_recv_diag(hdev, skb);
 	}
-- 
2.53.0

