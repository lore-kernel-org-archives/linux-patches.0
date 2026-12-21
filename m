Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874945;
	b=Z4/ZI3IsqPiUUCWP24bbMjrmUJcelNrk9KfoKv+RnhMRibryhtveWVkwfDFaDkrbY/9T
	 e5tniF/xHvd2btBcL1LEkhlk4GjjJEzdpnofhoZPzG0aVwEbn/mbwPdaFZV0hFNFU6lNW
	 zdWOov4Kjg2jYxQtpiyh8bwUXVxJiiAb7Gk65fvg0fpbrQTHmvx5xFNgOpO/jmLDT8G3b
	 TW+05KmNS2A2uE4ngNUJtIvyNUFAOIDZn+TTggSawlKxVws0fJty0qfq7SD2eQ7SiDGFd
	 xmKA/8uLE9shnHqLK66trfAN2fbXgeCkBYInvSsHHTfMo7ewnqW6Mu8cLDXpzty2/jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=C9dzy3r9N6h0kn6SGf8hwY5kwnjk0G4pBDTTRMl+EI4=;
	b=VFh5iu/KouseDG7Cq0AUZxdV3XC7cPiNmwHOu6n9FU4CYNHLTUvfH09ewHGhJ/iKOemx
	 kSOXDSLW4I/E6HPQSWwE1D2bfIedAKravQht5T0w1dWR9voHObcYGJ+VJfjpKKNMGjLVK
	 1oPVGGVLZft9aMKJ9woGarnY8YFtRz4JVeP4xZU8HB9Q8GiwPiNu/xDG22HnxUS+M9tWL
	 BbQYJ6T1JHqPKSDPkDGrl1/GMTXYnog3ZNcFikA89VU+vPdRmRy/kjSUv2fX6+ERP+qB6
	 VjSsnCBrSo9NPP9z78Z82K4pCHaV6XosprZQpWL3uCdtehpAs1R1ZJyK3E7rfIZBs6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY1IOavQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052ED60C3717;
	Mon, 21 Dec 2026 17:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY1IOavQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8301F000D9;
	Mon, 21 Dec 2026 17:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874944;
	bh=C9dzy3r9N6h0kn6SGf8hwY5kwnjk0G4pBDTTRMl+EI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OY1IOavQ7paMcLMJI/+J7lQStiq9Hx29RnnnVUWX9BWOtnxQZ1ZEmT886sd39vFTH
	 0NLSIdlMmGYfFrOaKzW3Ujv3SDlT8DT41y/qpIE08ABFFYtGBanwWo0OGs1c0Olw9T
	 GZVDvLodrK7s7zRwHgGLo/93Sp1dOugdUO68cz9aBzPXmIUgQNrAlZHNEK3XZBdzjn
	 vj0fNBV8f16yQUfqRVh575Hvu1+1toXkbmylCRnTlNPQM/mCmZTzajz8ClHZSRo1iE
	 x3BVrPXE9f9TUzCWcwwi1Lev9Oo75BATFRbPTWIOiTYRIZKO8OawJkzs5xu28spRmg
	 uJwBykJQVkm5w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konstantin Nazarov <qwertyuiopyyy@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] Bluetooth: btusb: add ASUS 0b05:1825 to QCA Rome quirks
Date: Mon, 21 Dec 2026 12:04:27 -0500
Message-ID: <20261221171316.1184659-952-sashal@kernel.org>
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

From: Konstantin Nazarov <qwertyuiopyyy@gmail.com>

[ Upstream commit cfa67a1dbfd9425044f6eef037a114b2d108f436 ]

The Bluetooth controller with USB ID 0b05:1825 found on ASUS
systems uses a Qualcomm QCA Rome chipset, but is currently matched
only by the generic Bluetooth USB entry.

Without BTUSB_QCA_ROME, the driver does not load the QCA rampatch and
NVM firmware. BLE scanning also repeatedly reports:

    Bluetooth: hci0: unexpected event for opcode 0x2005

Mark the device as BTUSB_QCA_ROME with wideband speech support, in
line with the other QCA Rome USB IDs.

Similar issue but with different device id. After patching bluetooth is
working fine, no unexpected events in log.

Link: https://lore.kernel.org/linux-bluetooth/20260928143655.22223-1-qstrydom0@gmail.com

Tested-on: Qualcomm Atheros QCA6174 SoC integrated in motherboard
ASUS Z170I PRO GAMING, USB device id: 0b05:1825

Signed-off-by: Konstantin Nazarov <qwertyuiopyyy@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I've finished checking, and the scratch files are cleaned up. Here is
the analysis.

# Backport analysis: `Bluetooth: btusb: add ASUS 0b05:1825 to QCA Rome
quirks` (upstream cfa67a1dbfd94) for 7.3.6

## Phase 1: Commit message forensics
- **1.1 Subject.** `Bluetooth: btusb:`, verb "add". It adds a USB ID to
  the QCA Rome quirk table. Record: this is a device ID / quirk
  addition.
- **1.2 Tags.**
  - Link: the 0b05:1868 sibling patch on lore.
  - "Tested-on: QCA6174 on ASUS Z170I PRO GAMING, 0b05:1825". This is
    the author's own hardware test.
  - SoB from the author and from Luiz Augusto von Dentz, the Bluetooth
    maintainer.
  - No Reported-by, Fixes:, Cc: stable or Reviewed-by.

  Record: maintainer-applied, tested on real hardware by the submitter.
- **1.3 Body.** The QCA6174 (Rome) controller at 0b05:1825 binds only
  through the generic `USB_DEVICE_INFO(0xe0, 0x01, 0x01)` entry. Without
  the quirk, btusb never loads the rampatch or NVM firmware, and BLE
  scanning keeps logging `unexpected event for opcode 0x2005`. With the
  patch applied, the author says Bluetooth works. Record: the user-
  visible symptom is a controller running without its firmware, with
  broken BLE scanning.
- **1.4 Hidden fix?** It is not hidden. This is an ordinary device ID
  quirk that makes existing hardware work.

## Phase 2: Diff analysis
- **2.1 Scope.** One file, +2 lines. The only change is one new entry in
  the `quirks_table[]` array.
- **2.2 Effect.** `USB_DEVICE(0x0b05, 0x1825)` is added with
  `BTUSB_QCA_ROME | BTUSB_WIDEBAND_SPEECH`, the same flags as every
  other entry in that block.
- **2.3 Category.** (h) Hardware workaround / device ID. At
  `btusb_main.c:4417`, `BTUSB_QCA_ROME` sets:
  - `setup_on_usb = btusb_setup_qca`
  - `shutdown = btusb_shutdown_qca`
  - `set_bdaddr`
  - `reset = btusb_qca_reset`
  - `HCI_QUIRK_SIMULTANEOUS_DISCOVERY`
  - `btusb_check_needs_reset_resume()`
- **2.4 Quality.** The fix is obviously correct, because it is identical
  in form to the neighbouring entries. The only risk is to the device
  with this exact VID:PID.

## Phase 3: Git history
- **3.1 Blame.** QCA Rome support dates from 3267c884cefa8 (2015, "Add
  support for QCA ROME chipset family"), so the infrastructure has been
  in place for a long time. The local tree has the btusb split
  (backported as 10ed5a995f9f8), so `btusb_main.c` exists here.
- **3.2 Fixes: tag.** There is none to follow.
- **3.3 Related commits.** Upstream, d54601f21faf1 "add ASUS 0b05:1868
  to QCA Rome quirks" (2026-09-28) comes immediately before this commit
  in the same table block. That sibling is **not** in 7.3.6, and it is
  not in queue-7.3 or staging-7.3.
- **3.4 Author.** Konstantin Nazarov; this is their only upstream
  commit. Luiz von Dentz (maintainer) applied it.
- **3.5 Dependencies.** There is no functional dependency. The
  dependency is textual: this patch's trailing context is the 0b05:1868
  entry.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` shows three revisions:
  - v1 (2026-09-30): the author withdrew it as "based on the wrong
    tree".
  - v2: the same change, on the right tree.
  - v3 (2026-10-01): style fixes only.

  The committed version is v3, the latest. There were no NAKs and no
review objections.
- **4.2** It went to Marcel Holtmann and Luiz von Dentz plus linux-
  bluetooth, and Luiz applied it. The BlueZ CI on v3 passed every check,
  including CheckPatch, BuildKernel, BuildKernel32, CheckSparse,
  CheckKernelLLVM and IncrementalBuild.
- **4.3** There is no separate bug report; the author is the user who
  hit the problem. The linked 0b05:1868 thread describes the same
  symptom on another ASUS ID, and Luiz applied that one the same day.
- **4.4** This is a standalone patch, not part of a series. The 1868
  patch is an independent sibling.
- **4.5** `lei` found nothing about 0b05:1825 on the stable list.

## Phase 5: Semantic analysis
- **5.1** No functions are modified; only table data changes.
- **5.2–5.4** `quirks_table` is matched in `btusb_probe()` on USB
  enumeration. That path runs whenever the device is present: at every
  boot and on every hotplug.
- **5.5** The same pattern appears for 0b05:1868 and for the other
  `0cf3:*`/`0489:*` Rome IDs. A grep confirms nothing in
  `drivers/bluetooth/` matches 0x1825 yet.

## Phase 6: Local tree (v7.3.6)
- **6.1** The QCA Rome quirk path and the table exist here, and the
  0x1825 entry is missing, so the bug exists in this tree.
- **6.2 Applying the patch.**
  - `git apply --check` and `patch --dry-run` (fuzz 2) both **fail** on
    7.3.6, because the trailing context line `{ USB_DEVICE(0x0b05,
    0x1868), ...` is not present here.
  - On a scratch copy of the 7.3.6 file, applying d54601f21faf1 first
    and then this patch: both apply cleanly in sequence.

  Record: take d54601f21faf1 as a prerequisite (itself a 2-line device
ID addition with the same symptom), or adjust context.
- **6.3** No other fix for this ID is present.

## Phase 7: Subsystem
- **7.1** Bluetooth USB driver. Its importance is in hardware support:
  QCA6174 is a common combo chip on desktop boards.
- **7.2** btusb is actively developed, with ID and quirk additions
  arriving routinely.

## Phase 8: Impact and risk
- **8.1** Affected users: owners of ASUS boards with a 0b05:1825
  QCA6174.
- **8.2** The problem triggers at every boot on that hardware.
- **8.3** Failure mode: no firmware is loaded and BLE scanning is
  broken, with repeated error messages. Severity is MEDIUM to HIGH for
  those users, since Bluetooth does not work properly.
- **8.4** Benefit is high for affected users. Risk is minimal: 2 lines
  of table data that only affect this VID:PID.

## Phase 9: Synthesis
**For:**
- Classic device ID / quirk addition to an existing driver.
- Real-hardware test by the submitter.
- Applied by the maintainer; CI clean.
- Same pattern as the sibling ID.
- Practically zero regression risk.

**Against:**
- It does not apply cleanly to 7.3.6 without the 0b05:1868 sibling
  d54601f21faf1, which is a trivial context dependency.

**Unresolved:** none that affect the decision.

**Stable rules:**
1. Obviously correct and tested: PASS (Tested-on real hardware, CI
   PASS).
2. Fixes a real bug: PASS (the controller is unusable without firmware).
3. Important: PASS under the device-ID/quirk exception.
4. Small: PASS (+2 lines).
5. No new features or APIs: PASS (only a new ID for an existing driver
   path).
6. Applies to the local tree: PASS with prerequisite d54601f21faf1. It
   FAILS standalone.

**Exception category:** device ID addition / hardware quirk.

**Decision:** YES. Backport d54601f21faf1 along with it (before it) so
the patch applies without hand edits. The 1868 patch is itself a valid
backport candidate for the same reason.

## Verification
- [Phase 1] `git show cfa67a1dbfd94`: confirmed the message, tags and
  2-line diffstat. Upstream is in next-20261015 and origin/master.
- [Phase 2] Diff: one `quirks_table[]` entry with `BTUSB_QCA_ROME |
  BTUSB_WIDEBAND_SPEECH`. Read `btusb_main.c:4417-4424` in 7.3.6 to
  confirm what that flag enables.
- [Phase 3] `git log -S BTUSB_QCA_ROME v7.3 --
  drivers/bluetooth/btusb.c`: earliest hit is 3267c884cefa8 (2015).
- [Phase 3] `git log origin/master -- drivers/bluetooth/btusb_main.c`:
  d54601f21faf1 (0b05:1868) comes just before cfa67a1dbfd94.
- [Phase 3] `merge-base --is-ancestor`: neither d54601f21faf1 nor
  cfa67a1dbfd94 is in HEAD. The split is present locally as
  10ed5a995f9f8.
- [Phase 3] Author query: this is Konstantin Nazarov's only upstream
  commit.
- [Phase 4] `b4 dig -a`: v1/v2/v3 found, v3 applied. The v1 withdrawal
  was "wrong tree". v3 changelog: "Fixed code styling issues".
- [Phase 4] `lei` on the v3 thread: BlueZ CI all PASS, no reviewer
  objections.
- [Phase 4] 1868 thread: patchwork-bot shows Luiz applied it to
  bluetooth-next.
- [Phase 4] `lei` search of the stable list for "0b05:1825": no hits.
- [Phase 5] grep: no existing 0x1825 entry in `drivers/bluetooth/`. The
  generic `USB_DEVICE_INFO(0xe0,0x01,0x01)` is at line 83.
- [Phase 6] `git describe`: v7.3.6.
- [Phase 6] `git apply --check` and `patch --dry-run` on 7.3.6: hunk
  FAILED. Applying d54601f21faf1 and then this patch on a scratch copy
  of the 7.3.6 file: both clean.
- [Phase 6] grep of `~/stable-queue` queue-7.3/staging-7.3/releases:
  neither sibling is queued or released.
- UNVERIFIED: the runtime behaviour on the 0b05:1825 hardware. I relied
  on the author's Tested-on statement.

**YES**

 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 7c0362246c46d..67c0c4a971ff7 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -269,6 +269,8 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x0489, 0xe03c), .driver_info = BTUSB_ATH3012 },
 
 	/* QCA ROME chipset */
+	{ USB_DEVICE(0x0b05, 0x1825), .driver_info = BTUSB_QCA_ROME |
+						     BTUSB_WIDEBAND_SPEECH },
 	{ USB_DEVICE(0x0b05, 0x1868), .driver_info = BTUSB_QCA_ROME |
 						     BTUSB_WIDEBAND_SPEECH },
 	{ USB_DEVICE(0x0cf3, 0x535b), .driver_info = BTUSB_QCA_ROME |
-- 
2.53.0

