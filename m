Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874672;
	b=c7VS2XuLR1bS5MH+/GTve8eK3+HOXR7GG+JkDr4vtDaEge6v6uojLoPYr4LEcEq5Y4hE
	 VdANoZjSDTnXRE7Q0V36t6W0OM1MXMe29fswv5ce8o2SvwBgj7ZbFw5BnuWcsii/SlQN+
	 IF530iNr+oiy5BRnPKBJLqfZ790UOYn3yPtlROZY1OFjPixNZiLWMJKAKGRkm0ZPraWq3
	 CSgauUCf6506VaO/NY2HSJCkTst+g2Do8rQd+h6ivIZ7FkKIpc4+hknhxmxR7It8I683b
	 LOo1BfRlfrK6fjoOL1R7e1Oxk7K/tP8JHcDt8dokSY1thNPrLJenuhZE33GZwScMImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KH4JvUpv7i3WdiO+PmFsYhelRlz5yENo7XruS/JZ89k=;
	b=twfnP7HMhBsdzLP/d/qbbSAKtyCEH8Dw18vrDhsNp1XGsPV16nJww9AurlSBPKzg7Qv2
	 YDPHyePl6NU4yt0LlPQ5hA9aVrbBdUcVJmOQDeUjlqdxPZEdSBZpPA1a/nfrC6yHGZpHl
	 2HdTupBetT6D3ULMlH05RrpSuz2rlEwWTYVIpFI/D6MPvwUhZewAh0AD8PKUlXO+IjtRn
	 16LfjqXNpKLHTQt/Y+btPskvsdsaaYXTCIgQlGhz4rcGJBvlLlIcahmLdEdAZkSr83vS6
	 XFLHv8CTnmTOSdX7cTNpq8uIs+a10l5pe/ryhKIfFmroj9Pc6ZXYTG+1LhvvaCedSQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRZeljqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439B8613B505;
	Mon, 21 Dec 2026 17:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRZeljqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C933B1F000DD;
	Mon, 21 Dec 2026 17:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874671;
	bh=KH4JvUpv7i3WdiO+PmFsYhelRlz5yENo7XruS/JZ89k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YRZeljqzsEP7nLILr1Vm+FpqHU/+fs/K9d9MTl2eH8PhtCac9kJv4T4msy6fFxMpi
	 tCghsrL8iVJej53QUnVVs+r40tscpbuW4KvLXAjqPUesVU2/w9gaj8Iw+lIM9r4phF
	 4YNg8biHdMLs+CtUJohDT/JlfC278YjQeTTYg1Rf454dDI71KAueWSYyQ/UCWKrP7f
	 5qv7RAJ15NTl/3ALBHuuf8uAo7YxYTDRI/Dn2cY2NdK5kd1CDHe4L8RczBiJEYBy+z
	 D7Shxlvmr5SCTRSrivWHNzaMxmG81+dF3PEUUVhYSdsl4f4nV+pab5na3AN3ACqA/B
	 Ki+f45KwHSqkw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Quentin Strydom <qstrydom0@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] Bluetooth: btusb: add ASUS 0b05:1868 to QCA Rome quirks
Date: Mon, 21 Dec 2026 12:01:53 -0500
Message-ID: <20261221171316.1184659-798-sashal@kernel.org>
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

From: Quentin Strydom <qstrydom0@gmail.com>

[ Upstream commit d54601f21faf1ab5728e98e2102c3f738be0c177 ]

The Bluetooth controller with USB ID 0b05:1868 found on ASUS
systems uses a Qualcomm QCA Rome chipset, but is currently matched
only by the generic Bluetooth USB entry.

Without BTUSB_QCA_ROME, the driver does not load the QCA rampatch and
NVM firmware. BLE scanning also repeatedly reports:

    Bluetooth: hci0: unexpected event for opcode 0x2005

Mark the device as BTUSB_QCA_ROME with wideband speech support, in
line with the other QCA Rome USB IDs.

With the quirk applied, btusb loads:

    qca/rampatch_usb_00000302.bin
    qca/nvm_usb_00000302.bin

and the unexpected LE Set Random Address completion events are no
longer observed.

Tested-on: ASUS USB 0b05:1868, QCA Rome 0x302

Signed-off-by: Quentin Strydom <qstrydom0@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The analysis is done: the patch applies cleanly to 7.3.6, and the device
ID it adds lands in code that is already in the tree. Writing up the
result now.

## Analysis: Bluetooth: btusb: add ASUS 0b05:1868 to QCA Rome quirks

**Phase 1: Commit message**
- Record: Subsystem `Bluetooth: btusb`, verb "add", adds a USB ID to the
  QCA Rome quirk list.
- Record: Tags are the author's SoB (Quentin Strydom) and the
  maintainer's SoB (Luiz Augusto von Dentz). There is also an informal
  `Tested-on: ASUS USB 0b05:1868, QCA Rome 0x302` line. There are no
  Reported-by, Link or Fixes tags.
- Record: Without the quirk the controller binds only through the
  generic btusb class entry. The QCA rampatch/NVM firmware never loads,
  and BLE scanning keeps logging `unexpected event for opcode 0x2005`.
  With the quirk, `qca/rampatch_usb_00000302.bin` and
  `qca/nvm_usb_00000302.bin` load and the errors stop.
- Record: Not a disguised fix. It is plainly a device-ID/quirk addition
  that makes existing hardware work properly.

**Phase 2: Diff**
- Record: Two lines added to `quirks_table[]` in
  `drivers/bluetooth/btusb_main.c`: `{ USB_DEVICE(0x0b05, 0x1868),
  .driver_info = BTUSB_QCA_ROME | BTUSB_WIDEBAND_SPEECH }`. No code
  logic changes.
- Record: Before, the device matched the generic entry with no
  driver_info, so no vendor setup ran. After, `btusb_probe()` finds the
  quirk entry and installs `btusb_setup_qca`, `btusb_shutdown_qca`,
  `btusb_qca_reset` and the ath3012 bdaddr hook, as it does for the ~20
  other Rome IDs.
- Record: Category is a hardware ID / quirk table entry. It is obviously
  correct and touches nothing except this one VID:PID.

**Phase 3: Git history**
- Record: The commit is in linux-next as d54601f21faf1 and in bluetooth-
  next as 949dedf5a511. It is not on this tree's mainline ref. It stands
  alone, with no prerequisites and no series.
- Record: The QCA Rome table and `BTUSB_QCA_ROME` handling
  (`btusb_main.c:4417`) are present in this tree. Rome 3.2
  (`0x00000302`) is in `qca_devices_table` (`btusb_main.c:3484`, blamed
  to b40f58b973865, 2020), so the firmware path this ID needs is already
  here.
- Record: No other `0x0b05, 0x1868` entry exists in the tree. The ASUS
  vendor-wide entry (`USB_VENDOR_AND_INTERFACE_INFO(0x0b05, 0xff, 0x01,
  0x01)` → BCM_PATCHRAM) matches only vendor-class interfaces. The
  commit says this device is matched only by the generic Bluetooth
  entry, which is consistent with that vendor-class entry not applying.

**Phase 4: Mailing list**
- Record: `b4 dig` found a single v1 at
  https://patch.msgid.link/20260928143655.22223-1-qstrydom0@gmail.com.
  The BlueZ CI bot passed every check (checkpatch, build, sparse, LLVM,
  32-bit, test runner). The patchwork bot confirms Luiz applied it to
  bluetooth-next. There were no objections and no NAKs.
- Record: A lore search for the device ID found no stable-specific
  discussion.

**Phase 5: Code semantics**
- Record: The entry is used only through `usb_match_id(intf,
  quirks_table)` in `btusb_probe()` when the matched `btusb_table` entry
  has no driver_info. Its effect is limited to devices with VID:PID
  0b05:1868.

**Phase 6: Local tree (v7.3.6)**
- Record: `git apply --check` of d54601f21faf1 on v7.3.6 succeeds; the
  patch applies cleanly. All the infrastructure it relies on is present.

**Phase 7: Subsystem**
- Record: Bluetooth USB driver. This is IMPORTANT-tier, widely used on
  laptops. Quirk-ID additions to btusb go to stable routinely.

**Phase 8: Impact and risk**
- Record: Affects owners of ASUS systems with this QCA Rome module. On
  their machines the controller runs without its rampatch/NVM firmware,
  and LE scanning misbehaves with repeated unexpected-event errors.
- Record: The risk is close to zero. It is two lines of table data, the
  flags match every sibling Rome entry, and it cannot affect any other
  device.

**Phase 9: Synthesis**
- For backporting: a textbook device-ID/quirk addition to an existing
  driver. It is tested on the real hardware, applied by the subsystem
  maintainer, passed CI, and applies cleanly.
- Against: none.
- Stable rules check:
  1. Obviously correct: PASS.
  2. Fixes a real bug: PASS (firmware not loaded, BLE errors).
  3. Important: PASS under the hardware-quirk exception.
  4. Small: PASS (+2 lines).
  5. No new API: PASS.
  6. Applies to this tree: PASS (clean).
- Exception category: device ID / hardware quirk for an existing driver.

**Verification:**
- [Phase 1] Read the full commit message of d54601f21faf1 in linux-
  next/master. Tags are two SoBs plus the `Tested-on:` line.
- [Phase 2] Diff: 2 insertions in `quirks_table[]`,
  `drivers/bluetooth/btusb_main.c`.
- [Phase 3] `grep` of the local tree: the QCA ROME table starts at line
  271. `BTUSB_QCA_ROME` setup is at line 4417 and the `quirks_table`
  match in probe at line 4207. Rome 3.2 `0x00000302` is in
  `qca_devices_table`.
- [Phase 3] `git blame`: the Rome 3.2 table entry dates from
  b40f58b973865 (2020).
- [Phase 3] No existing `0x0b05, 0x1868` entry in the tree.
- [Phase 4] `b4 dig -c`/`-a`/`-m`: single v1. The CI bot reports all
  PASS, and the patchwork bot confirms it was applied by Luiz to
  bluetooth-next (949dedf5a511).
- [Phase 4] `lei q` for the "0b05:1868" string returned no hits, so no
  prior stable discussion was found.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` of the
  upstream patch succeeds.
- UNVERIFIED: that the 0x302 rampatch/NVM firmware files ship in linux-
  firmware (this is the standard Rome 3.2 firmware, and the commit says
  it loads them). Also unverified: the device's USB interface class,
  which the commit asserts.

**YES**

 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index afd883ebd9c2e..7c0362246c46d 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -269,6 +269,8 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x0489, 0xe03c), .driver_info = BTUSB_ATH3012 },
 
 	/* QCA ROME chipset */
+	{ USB_DEVICE(0x0b05, 0x1868), .driver_info = BTUSB_QCA_ROME |
+						     BTUSB_WIDEBAND_SPEECH },
 	{ USB_DEVICE(0x0cf3, 0x535b), .driver_info = BTUSB_QCA_ROME |
 						     BTUSB_WIDEBAND_SPEECH },
 	{ USB_DEVICE(0x0cf3, 0xe007), .driver_info = BTUSB_QCA_ROME |
-- 
2.53.0

