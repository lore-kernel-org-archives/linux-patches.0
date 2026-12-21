Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874062;
	b=EHUxztO8XEW+tE3XZJPkicVcLEvQqnLLbTG/2CJ8VEArxmML0X10kOGOOgU9U+3YxUlq
	 dkSZP8zJQ+84UKAsV2evfcSvmBpQk2YaeW5+gz9Jr+BHUuWQhiPSbwWzN14A97BkANKnV
	 JZiKGxg3M53uJDPPVGvrQV4pZXhHGJJG+MHbainPsDkUU0+AK11tzz34rDD3eOnqj+EeV
	 dUnKry6SpCDEp984tkEStEqRZCseH52743siJLTT8dM6ucvMqstgsKn+hMTxz/3LyWXzQ
	 NJdptMKdPKjTSBPXEeuILmGJyQ2dAsiCfnbfkdQQQJPXVGSzOYPbhv5OQ7ozDYuI4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9x0ZahV01tpeX2PS+mmSFF27ElZx8PPsXlRixolHTxo=;
	b=oDhfep05aK4CSJbzrTm1hiVttMMqD3MkGBq7mIX7PpBlVgA2jmdtABuz9FSVzsgr5qud
	 bP+OAdsEv6u+fGuMFuLnDQZarGG0Xfx46X9KH2k/SXhz3rp+FZXaVxVB5lL/Oycv0Ulig
	 gpnY2RtzELjWmTvaZ1WyaABRWFTT2lLgF6ftOaOhoflr2oXRSYqOeShhOAkw4jTqapEFB
	 w3apWjosDIMCHV54fcmxq/AyPUp9D0CLSLmPxMidCdzz+VtN07Sa7m4mTYl3PsNvH8H1B
	 TSdl3mfn0acaovZeRYzSzdjPJj5+9+/viPFywQu1tF/oslQRiMz1UsHMAZAI1kKLXjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nixCa711;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A76160768A1;
	Mon, 21 Dec 2026 17:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nixCa711
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7DD1F00AC4;
	Mon, 21 Dec 2026 17:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874062;
	bh=9x0ZahV01tpeX2PS+mmSFF27ElZx8PPsXlRixolHTxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nixCa711ftgau3YWvxONOmHDidHJNK9t3vry9mzJQaiLqQlTfaty6SaTm/6jL/U2l
	 QwW2CfzjKa8eZec+fmTxFxQzGZQCpS0rKjbExUnBjJmUAVWvmP9QtDm7jdCOeoX2E1
	 GSBBn8y9XscfJR7mcGtbSvJ+YPmk6ss2CuZP8CzADNPlh6bxIUl4hA03c77amXNy+j
	 rT3RcIuXJ8HI5WaEPd3HQzp+hUL4OA6WzM5v1nLwTbcnRnuDFDlsHIJYE8OQ7D7Qzf
	 iR6m+jLvz3c7yH9gmYuUlV/MMV5WesV9sm5NHkTarRQVDrEgb+cPizUl3w5iptVs9b
	 Gu0adqEjWy6yg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Liang Haowen <nbg2974@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	benjamin.tissoires@redhat.com
Subject: [PATCH AUTOSEL 7.3-6.1] HID: add ALWAYS_POLL quirk for YJX-CHIP EWEADN wireless receivers
Date: Mon, 21 Dec 2026 11:56:14 -0500
Message-ID: <20261221171316.1184659-459-sashal@kernel.org>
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

From: Liang Haowen <nbg2974@gmail.com>

[ Upstream commit 337cf8a2df1edd95007ce3f6dfad2564c2820e58 ]

The 2.4 GHz receiver in EWEADN G5 wireless mice (YJX-CHIP A8A5:2255)
presents its mouse data on a standard interrupt IN endpoint. usbhid
only submits read URBs for an input device while a userspace consumer
holds it open, so on boot or replug the mouse pointer stays dead until
something opens the node.

The same receiver ships with a number of other EWEADN models (A6, A7,
E7, E9, E11, G2SE A, GS02 Pro, S7, S9SE, X23), so the quirk covers
the whole family.

Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

Signed-off-by: Liang Haowen <nbg2974@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for this tree (v7.3.6). This is a standard hardware-
quirk addition: two `#define`s plus one quirk-table entry that turns on
always-poll for one USB receiver (A8A5:2255). It changes nothing for any
other device.

## Phase 1: Commit message
- **1.1** Record: subsystem `HID` (quirks); verb "add"; adds the always-
  poll quirk for the YJX-CHIP EWEADN 2.4 GHz mouse receiver.
- **1.2** Record: two SoBs (author Liang Haowen; Jiri Kosina, HID
  maintainer). No Fixes:, Reported-by:, Tested-by: or Link: tags. The
  Cc: lines go to the HID maintainers and lists, not to stable.
- **1.3** Record: the bug is that the receiver's pointer "stays dead" on
  boot or replug until something opens the input node. The message names
  one receiver shared by about ten EWEADN mouse models. No affected
  kernel versions are mentioned.
- **1.4** Record: this is a hardware workaround in the quirk exception
  category, not a hidden code fix.

## Phase 2: Diff
- **2.1** Record: `hid-ids.h` +3 (vendor 0xa8a5, product 0x2255) and
  `hid-quirks.c` +2 (one `hid_quirks[]` entry), 5 lines in total. No
  functions change; it is table data only.
- **2.2** Record: before the patch, usbhid starts the interrupt-IN URB
  only from `usbhid_open()`. After it, this device matches
  `HID_QUIRK_ALWAYS_POLL`, so `usbhid_start()` (`drivers/hid/usbhid/hid-
  core.c:1194`) starts polling at probe time and `usbhid_close()` never
  stops it.
- **2.3** Record: category (h), a hardware quirk-table entry.
- **2.4** Record: the change is obviously correct and the same pattern
  as dozens of existing entries. The cost is limited to the matching
  device: it stays polled and can't autosuspend. No other device is
  affected.

## Phase 3: Git history
- **3.1** Record: the quirk table and the ALWAYS_POLL machinery have
  been in usbhid for many releases, and this tree has many ALWAYS_POLL
  entries (e.g. `hid-quirks.c:28,31,32,38,219`). There is no buggy
  commit; the device simply isn't listed.
- **3.2** Record: there is no Fixes: tag to follow.
- **3.3** Record: recent history of `hid-quirks.c` in this tree includes
  several sibling ALWAYS_POLL backports already taken into 7.3.y:
  eea6b9207e9af (Anne Pro 2, "commit cbc13a78a89d upstream"), plus
  cdb669a3b8f84, 2884e21b18613, bfff246b3a31c and 07466fc91c555. The
  patch is standalone.
- **3.4** Record: this is the author's first HID commit and it is a one-
  off contribution. The HID maintainer applied it.
- **3.5** Record: no dependencies. The macro and `HID_USB_DEVICE()` both
  exist in this tree.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig` found one revision, v1
  (20261012154240.33221-1-nbg2974@gmail.com). Jiri Kosina replied
  "Applied to hid.git#for-7.3/upstream-fixes", which is the fixes
  branch, not the next-release branch. There were no objections and no
  NAKs.
- **4.2** Record: Jiri Kosina, Benjamin Tissoires and linux-input were
  all Cc'd.
- **4.3** Record: there is no linked bug report. The reporter is the
  author, who owns the hardware.
- **4.4** Record: the patch is standalone, not part of a series.
- **4.5** Record: not checked separately. Quirk additions rarely get
  stable-specific discussion.

## Phase 5: Code semantics
- **5.1–5.3** Record: no functions change. The entry is used by
  `hid_lookup_quirk()` during HID device add, and
  `HID_QUIRK_ALWAYS_POLL` is acted on in `usbhid_start`, `usbhid_open`,
  `usbhid_close` and `usbhid_stop`.
- **5.4** Record: the path runs whenever the receiver is enumerated
  (boot or hotplug).
- **5.5** Record: this is a common pattern. `git grep` finds no other
  use of vendor 0xa8a5 under `drivers/hid`, so no other driver claims
  this device.

## Phase 6: Local tree
- **6.1** Record: the tree is v7.3.6. The ID is missing here and the
  ALWAYS_POLL infrastructure is fully present, so the workaround is
  needed and works as-is.
- **6.2** Record: `git apply --check` applies cleanly, with a 1-line
  offset in `hid-ids.h`.
- **6.3** Record: no earlier or other fix for this device exists in the
  tree.

## Phase 7: Subsystem
- **7.1** Record: HID/usbhid, peripheral (one consumer mouse receiver
  family).
- **7.2** Record: the quirk table is active, with a steady flow of
  ALWAYS_POLL additions that are routinely backported.

## Phase 8: Impact and risk
- **8.1** Record: affects owners of EWEADN wireless mice using this
  receiver, which is about ten models.
- **8.2** Record: triggers on every boot or replug.
- **8.3** Record: the mouse doesn't work until something opens the input
  node. Severity is MEDIUM: the hardware is non-functional, but there is
  no crash.
- **8.4** Record: real benefit to affected users and essentially zero
  risk to everyone else.

## Phase 9: Synthesis
- **For:** it falls in the hardware-quirk exception and is 5 lines of
  table data. The maintainer put it on the fixes branch, it applies
  cleanly, and identical sibling quirks are already in 7.3.y.
- **Against:** no independent tester or bug report. The commit's
  explanation is thin. Normally userspace (libinput) opens a mouse node
  anyway, so the real failure is probably that the dongle misbehaves
  when it isn't polled continuously. That is the usual reason for
  ALWAYS_POLL entries, but I haven't verified it for this device.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (the device doesn't work).
  3. Important: PASS under the quirk exception.
  4. Small: PASS (5 lines).
  5. No new features: PASS (quirk/ID exception).
  6. Applies: PASS.
- **Exception category:** hardware quirk.

## Verification
- [Phase 1] Read the full commit message of 337cf8a2df1ed: the tags are
  as listed above.
- [Phase 2] `git show --stat`: 2 files, +5 lines.
- [Phase 3] `git log -- drivers/hid/hid-quirks.c`: sibling ALWAYS_POLL
  backports are present, including eea6b9207e9af with an upstream
  marker.
- [Phase 3] `git describe --contains 337cf8a2df1ed`: `hid-for-
  linus-2026102101~29`, so it reached mainline through a HID fixes pull.
- [Phase 4] `b4 dig -a`: only v1. `b4 dig -m`: Jiri applied it to
  `for-7.3/upstream-fixes`, with no other replies.
- [Phase 5] `grep 0xa8a5 drivers/hid`: no other user.
- [Phase 6] `git describe HEAD`: v7.3.6. `grep YJX`: absent. Read `hid-
  core.c:682-775` and `:1194`: ALWAYS_POLL handling is present. `git
  apply --check`: applies cleanly.
- UNVERIFIED: the exact hardware failure mode beyond the commit's
  wording, and whether the quirk was tested on the other EWEADN models.

**YES**

 drivers/hid/hid-ids.h    | 3 +++
 drivers/hid/hid-quirks.c | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 042421c8399b6..8d3ae72466dca 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1635,6 +1635,9 @@
 #define USB_VENDOR_ID_YEALINK		0x6993
 #define USB_DEVICE_ID_YEALINK_P1K_P4K_B2K	0xb001
 
+#define USB_VENDOR_ID_YJXCHIP		0xa8a5
+#define USB_DEVICE_ID_YJXCHIP_MOUSE	0x2255
+
 #define USB_VENDOR_ID_ZEROPLUS		0x0c12
 
 #define USB_VENDOR_ID_ZYDACRON	0x13EC
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index d15a587f10c55..793db001a62b7 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -223,6 +223,8 @@ static const struct hid_device_id hid_quirks[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_WISEGROUP_LTD2, USB_DEVICE_ID_SMARTJOY_DUAL_PLUS), HID_QUIRK_NOGET | HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_WISEGROUP, USB_DEVICE_ID_QUAD_USB_JOYPAD), HID_QUIRK_NOGET | HID_QUIRK_MULTI_INPUT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_XIN_MO, USB_DEVICE_ID_XIN_MO_DUAL_ARCADE), HID_QUIRK_MULTI_INPUT },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_YJXCHIP, USB_DEVICE_ID_YJXCHIP_MOUSE),
+		HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_LOGITECH_GROUP_AUDIO), HID_QUIRK_NOGET },
 
 	{ 0 }
-- 
2.53.0

