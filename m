Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875230;
	b=yH8AXWXwNQppIQMtQePZB+wjYIbQfrocy8T36/vaX3BG7CZt9FnuEFCBmRimx4lPiewl
	 bUeAdwmXj3dxhCH5xepcT1MmAKNIWz6/VzEImoZ3c+6NattCAjk8HX3ppD7JQ00TL31P9
	 iLxV90/939uCfaI75eS3yXYebMYHvbXIrKWjIFYrIN+caguB40sR0RW8Uk5Fky/0Iv+AJ
	 eGP8Uy9bsX8SgpTCGRolWAbSIiMvpoRVM3sZQL72NaVXbE7fTONhPdOIiNDasHZt93SOr
	 Ig8PhW1m7YwRfq/22pG3yrsS4soTWQgxCjMqIPqE/U4Uzh7tM4jduQvz1/ZlmHOMrIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875230;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=W8NTI2mEdVDpiyFRkAKyPtzXl6I4qCh5oOhsZCTIcz4=;
	b=iFE5ANOsCq7TuLX52gYW6UWiZtgZkvx+2F8j0M7CLIjtHDYlhNSi64au/8orYKz7kuTr
	 nE0Pnu3qY+F7rcpZ3lS8uNfnL7/xwNHeCY1nKnpy9jBtJncWUl05N5AD8Gwr5+7j21Vtl
	 kYTTtSiDHWgoRFCkHoZyPUF+0aB5gpaco8I6eRkBjr3R+Ga69bmlPxeJC/ST9OKwiQCcf
	 N+QReQipJ6S/gudjCKqx3rwS5CSOr2x5gED2hheTzvtuzVKGQMjCmmCrbKjL9W1dFpYOv
	 /j5nIjA2QBoOVGeVZP7hFTAVMEdtVjm3G7EQ5JLZeIAu1ZeLcaeF9CjYcRr3r+lMqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQgHnmS7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4647060D1479;
	Mon, 21 Dec 2026 17:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQgHnmS7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B14061F000E4;
	Mon, 21 Dec 2026 17:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875229;
	bh=W8NTI2mEdVDpiyFRkAKyPtzXl6I4qCh5oOhsZCTIcz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IQgHnmS78qDFliiFbOZhwK0BPw9+LHAUjA84UwyCZMUS7lvTWWKt1yBTMCj/s5NdI
	 oJoAe0sNoSrHfEcFpyh/uV7XshbCBVA2ebKQxfL+WusBtiK72+DyhhgkbX7rQ2rDv+
	 mKJcnk3fmtaFw/HaRK1QpLCNBkoIJSqieJyYaYO6ao/Z5IQ085hTuUcBN+KljT31bs
	 PE6v9JRvGLSv/Ibgfgw3q0Fb5muTVCMI3PjkTOpAonXomauGI6xk79efMl7VxHFj02
	 qjN+B0Z75D6SOUIDLmQRMmDOOxO28gzkYsh63gz1ZfAnquG/LYiKJRm+of2MS2NLmb
	 I1KKueJe5+eNA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Richard Nunley <richard.w.nunley@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] Bluetooth: btusb: Add Realtek RTL8821CE device 13d3:3558
Date: Mon, 21 Dec 2026 12:07:05 -0500
Message-ID: <20261221171316.1184659-1110-sashal@kernel.org>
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

From: Richard Nunley <richard.w.nunley@gmail.com>

[ Upstream commit ac043b566ac3e7e27a58a6c9a3411e59466a0658 ]

The IMC Networks Bluetooth controller with USB ID 13d3:3558 uses an
RTL8821CE. Without BTUSB_REALTEK, btusb uses generic initialization and
does not load the controller firmware. BLE connections then fail before
pairing with HCI error 0x3e.

Add the device ID to the RTL8821CE table. This enables loading
rtl_bt/rtl8821c_fw.bin and rtl_bt/rtl8821c_config.bin, after which a
BLE HID keyboard pairs successfully.

Signed-off-by: Richard Nunley <richard.w.nunley@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Recommendation: YES.** This is a new USB device ID added to an
existing driver, which the stable rules allow. It's two lines, it fixes
a controller that doesn't work for its users, and it applies cleanly to
the local 7.3.6 tree.

### Phase 1: Commit message
- **1.1 Subject.** Record: subsystem `Bluetooth: btusb:`; verb "Add";
  adds USB ID 13d3:3558 (IMC Networks, Realtek RTL8821CE) to the
  RTL8821CE table.
- **1.2 Tags.** Record: SoB from Richard Nunley (author) and Luiz
  Augusto von Dentz (Bluetooth maintainer, who committed it). There are
  no Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Link: tags.
- **1.3 Body.** Record:
  - Without `BTUSB_REALTEK`, btusb uses generic initialization and never
    loads the RTL8821C firmware or config.
  - BLE connections then fail before pairing with HCI error 0x3e.
  - The author says a BLE HID keyboard pairs once the ID is added, so
    this was tested on real hardware.
- **1.4 Hidden fix?** Record: no hidden fix. It is openly a device ID
  addition that enables already-supported hardware.

### Phase 2: Diff
- **2.1 Changes.** Record: `drivers/bluetooth/btusb.c` (`btusb_main.c`
  in this tree), +2/−0, one entry in the `quirks_table[]` array. One
  file, surgical.
- **2.2 Code flow.** Record:
  - **Before:** 13d3:3558 matches only btusb's generic class entry
    (wireless class 0xe0/0x01/0x01), so `hdev->setup` is not set to the
    Realtek setup routine and no firmware is downloaded.
  - **After:** `driver_info = BTUSB_REALTEK | BTUSB_WIDEBAND_SPEECH`.
    Probe then sets `hdev->setup = btusb_setup_realtek` and `recv_event
    = btusb_recv_event_realtek` (local tree, `btusb_main.c:4274` and
    `:4453`), and btrtl loads `rtl_bt/rtl8821c_fw.bin`.
- **2.3 Bug category.** Record: (h) hardware enablement through a device
  ID table entry.
- **2.4 Quality.** Record: obviously correct. It copies the sibling
  entries 13d3:3529 and 13d3:3533 exactly. It only affects devices with
  this VID:PID, so the regression risk is effectively zero.

### Phase 3: Git history
- **3.1 Blame.** Record:
  - The RTL8821CE table section exists here with 13d3:3529
    (`1eec3b95b5ce7`, around v6.3) and 13d3:3533 (`525459da4bd62`,
    around v6.19).
  - RTL8821C support is in `btrtl.c` (`CHIP_ID_8821C`,
    `rtl_bt/rtl8821c_fw`).
- **3.2 Fixes: tag.** Record: none; not applicable to a device ID
  addition.
- **3.3 File history.** Record:
  - In this tree, `btusb.c` was renamed to `btusb_main.c` by
    `10ed5a995f9f8`, the stable backport of upstream `be58267a34ae`,
    taken as a Stable-dep of `df5e35f1663a`.
  - Upstream, this patch was made against the pre-rename `btusb.c`.
    `origin/master` now also has `btusb_main.c`.
  - The patch is standalone, not part of a series.
- **3.4 Author.** Record: first-time contributor. The patch was applied
  by Luiz von Dentz, the Bluetooth maintainer.
- **3.5 Dependencies.** Record: none beyond the existing `BTUSB_REALTEK`
  and btrtl 8821C support, which are both here.

### Phase 4: Mailing list
- **4.1 Thread.** Record: `b4 dig` matched by patch-id to <https://patch
  .msgid.link/20260809-master-v1-1-c62bc61debdd@gmail.com>. There was
  only a v1. The thread has the patch, the BlueZ CI bot report and the
  patchwork "applied to bluetooth-next" notice.
- **4.2 Reviewers.** Record: no reviewer comments, NAKs or stable
  nominations. The CI bot passed CheckPatch, BuildKernel, BuildKernel32,
  CheckAllWarning and CheckSparse. Only GitLint failed, which is commit-
  message style.
- **4.3 Bug report.** Record: no separate report. The author is the
  affected user.
- **4.4 Series.** Record: none; single patch.
- **4.5 Stable list.** Record: a `lei` search of lore for "13d3:3558"
  found nothing.

### Phase 5: Code semantics
- **5.1 Functions.** Record: no function changed, only a table entry.
- **5.2–5.4 Callers and reachability.** Record: `quirks_table` is used
  by `btusb_probe()` (USB device enumeration). Plugging in or booting
  with this module activates the Realtek setup path.
- **5.5 Similar patterns.** Record: dozens of identical Realtek VID:PID
  entries in the same table, including both siblings in this exact
  section.

### Phase 6: Local tree
- **6.1 Code present?** Record: the tree is v7.3.6. The RTL8821CE
  section is at `btusb_main.c:525-529`, and 0x3558 is not present yet.
- **6.2 Apply.** Record:
  - Rewriting the path from `btusb.c` to `btusb_main.c` makes `git apply
    --check` pass cleanly.
  - Cherry-pick rename detection should handle this as well.
- **6.3 Already fixed?** Record: no. 0x3558 does not appear anywhere in
  the file.

### Phase 7: Subsystem
- **7.1 Subsystem.** Record: Bluetooth USB driver, IMPORTANT. Realtek
  combo cards are common in laptops.
- **7.2 Activity.** Record: very active. ID additions like this go to
  stable routinely.

### Phase 8: Impact and risk
- **8.1 Who is affected.** Record: owners of the IMC Networks 13d3:3558
  module, typically AzureWave/IMC RTL8821CE combo cards in laptops.
- **8.2 Trigger.** Record: every boot or probe on that hardware.
- **8.3 Failure mode.** Record: firmware is never loaded, and BLE
  connect and pairing fails with HCI 0x3e. Severity is MEDIUM: Bluetooth
  is unusable on that device, but nothing crashes.
- **8.4 Benefit vs. risk.** Record: high benefit for the affected
  hardware and near-zero risk, since the entry only matches this
  VID:PID.

### Phase 9: Synthesis
- **For:**
  - It falls under the device ID exception.
  - It's 2 lines and identical to its neighbors.
  - The author tested it on real hardware.
  - The maintainer applied it.
  - Driver support and firmware handling are already in this tree.
  - It applies cleanly.
- **Against:** nothing, apart from the trivial path change caused by the
  rename.
- **Unresolved:** none that affect the decision.
- **Stable rules checklist:**
  1. Correct and tested: PASS. The author tested on hardware and CI
     built it.
  2. Real bug: PASS. The controller is unusable for BLE without the
     entry.
  3. Important: PASS under the device ID and hardware enablement
     exception.
  4. Small: PASS, +2 lines.
  5. No new features or APIs: PASS. It's an ID in an existing driver.
  6. Applies to the local tree: PASS, cleanly against `btusb_main.c`.
- **Exception category:** new device ID for an existing driver.

### Verification
- [Phase 1] Read upstream commit `ac043b566ac3e` on `origin/master`:
  author Richard Nunley, committer SoB Luiz von Dentz, no other tags.
- [Phase 2] Diff is +2 lines in `quirks_table`, the same flags as
  13d3:3529/3533. Confirmed the `BTUSB_REALTEK` probe path sets
  `btusb_setup_realtek` and `btusb_recv_event_realtek`
  (`btusb_main.c:4274`, `:4453`).
- [Phase 2] The only 0x13d3 wildcard entry is
  `USB_VENDOR_AND_INTERFACE_INFO(0x13d3, 0xff, ...)` for Broadcom
  (`btusb_main.c:169-170`). It doesn't match a class-0xe0 Realtek
  device, so without this entry the device gets the generic path.
- [Phase 3] `git describe --contains`: 13d3:3529 entry `1eec3b95b5ce7`
  is from the 6.3 cycle, and 13d3:3533 entry `525459da4bd62` is from
  6.19.
- [Phase 3] `10ed5a995f9f8` (backport of `be58267a34ae`) renamed
  `btusb.c` to `btusb_main.c` in this tree.
- [Phase 3] `btrtl.c` has `CHIP_ID_8821C`, `rtl_bt/rtl8821c_fw` and
  `MODULE_FIRMWARE("rtl_bt/rtl8821c_fw.bin")`.
- [Phase 4] `b4 dig -a`: single v1 at
  patch.msgid.link/20260809-master-v1-1-c62bc61debdd@gmail.com.
- [Phase 4] Thread mbox: BlueZ CI build checks pass (GitLint failed,
  which is style only); patchwork-bot says "applied to
  bluetooth/bluetooth-next.git"; no NAKs or reviewer comments.
- [Phase 4] `lei` lore search for 13d3:3558: no other discussions found.
- [Phase 6] `git describe HEAD` = v7.3.6. The RTL8821CE table is present
  at `btusb_main.c:525`, and 0x3558 is absent.
- [Phase 6] Path-rewritten `git apply --check` against `btusb_main.c`:
  applies cleanly.
- UNVERIFIED: the HCI 0x3e failure and successful keyboard pairing come
  from the author's commit message. I couldn't test them, and they don't
  affect the decision because ID additions qualify on their own.

**YES**

 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 2cc28d4af2dbc..dc12898cf4fd3 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -527,6 +527,8 @@ static const struct usb_device_id quirks_table[] = {
 						     BTUSB_WIDEBAND_SPEECH },
 	{ USB_DEVICE(0x13d3, 0x3533), .driver_info = BTUSB_REALTEK |
 						     BTUSB_WIDEBAND_SPEECH },
+	{ USB_DEVICE(0x13d3, 0x3558), .driver_info = BTUSB_REALTEK |
+						     BTUSB_WIDEBAND_SPEECH },
 
 	/* Realtek 8822CE Bluetooth devices */
 	{ USB_DEVICE(0x0bda, 0xb00c), .driver_info = BTUSB_REALTEK |
-- 
2.53.0

