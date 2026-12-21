Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875174;
	b=jEaZ7k5hqWOUiCtDtc4OwSx6p86KzLaZVG0mnKA/KNpFBtj6u0+kSyPn/Jf5rMufzbOr
	 EJ5vkXPP1iV7H5sYjwkT3J8icmP95SlDcJxwnpLcyu8sJ2hfr9PsYLiHpxr74ARMTV/gs
	 6vdFsk1c7Yu0+7MFEIZRSUcLWTqv2jRHWmrViJanH0Fcm06SGclbdouYnmc4zFQtoy5C8
	 0OJWvzXuZg7/IydI2GxXKuSVO7ExrlUp5i6mQMrcZsswM2PZUSFli5xjWjRN6v+hX/1k6
	 JGkmXkrvB3B8PP8Tk8hf/px4o3m2ejHENUeqDPVQgXyFWfHecLOfMh6xpuMMd6jENkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=wIGPeCrJwyhrbEzzoS0rnvZ5ZCwwnE+Q7U12ARo4c2A=;
	b=zySpDPhE5kooGCLeC7gjGWzezCcpmfuF08MRAewGSapUGnXZ7q8iadWahGn2cA3ht7mw
	 wiY4NvpfmcV6/NZDdbF3EbZU/FAAOh/FuwWrAEMqxkw5WbFVpVG6h7lYHF6Znpgc6nLWI
	 7lmBEtlfWLj/TdIz+PPPlcz2fgnH9DYG4/g8hnMe5tyETQbGRC4zqk0NN6FDkRJe7nBcy
	 gtgagrDnfnisJONvZQTgYXH2xxOIX4jnGNTzdaRmyO9pfIsFnuDzNcQM0f+2xCmPBwKtW
	 4p6O90YYJ8JARKPGwdHsCl+s2AXLj6ck3Jh6qHJhApySgZSvsY2UfvBFHngmxekwuqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZG8XzQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81583608A8CE;
	Mon, 21 Dec 2026 17:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZG8XzQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 587991F000DA;
	Mon, 21 Dec 2026 17:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875174;
	bh=wIGPeCrJwyhrbEzzoS0rnvZ5ZCwwnE+Q7U12ARo4c2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fZG8XzQZiSDOe75jEBFZr7kh3LQnek/4JN5813QjCaknkLprXZ4ZR5G3TgN4sCOMA
	 9pi4sq/6YnJ8tiEZR1TnTvBaFOcFVsQCMs7wUidw3JiBjv8lZ6Rt95R7uqlgdQCoTK
	 KYEZTuDCo8424eLGEtC38hTSqq3oCxdIXwYl9YN6ZRaNtxcry+Q0tE5G0Pv+mHeWd+
	 gfsZgfF7Peaj0MqqNEQA9IPcntuVDtZlpLD9HxI/GlGZToWQqgfl9Qae74milBQyiF
	 XdjO5MlECavLIpYev+c56+6D5yaW2GXaYT+BJhn9uqAd3b+kJ+xjE0yYN5xYeoKL5R
	 VFtDkdY/tFv9g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Aritra Das <aritra.rohit2003@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] Bluetooth: btusb: Add USB ID 13d3:3556 for RTL8821CE
Date: Mon, 21 Dec 2026 12:06:37 -0500
Message-ID: <20261221171316.1184659-1082-sashal@kernel.org>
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

From: Aritra Das <aritra.rohit2003@gmail.com>

[ Upstream commit 7adde1e5216e984480a7e29f00028951fd7f3dc1 ]

The onboard Realtek RTL8821CE combo card on the ASUS PRIME B550-PLUS
AC-HES presents its Bluetooth function as USB ID 13d3:3556. This ID is
missing from quirks_table, so btusb matches the device only through the
generic Bluetooth class entry in btusb_table and driver_info stays zero.
BTUSB_REALTEK is therefore never set, btrtl never runs, and the
controller keeps executing its on-chip ROM firmware instead of loading
rtl_bt/rtl8821c_fw.bin and rtl_bt/rtl8821c_config.bin.

In that state BLE HID peripherals are unusable. A HHKB Hybrid keyboard
pairs and enumerates as a HID device, then the link drops within 10-30
seconds, repeatedly. The same keyboard is stable on the same host under
other operating systems.

Adding the ID lets btusb run the Realtek setup path:

  Bluetooth: hci0: RTL: examining hci_ver=08 hci_rev=000c lmp_ver=08 lmp_subver=8821
  Bluetooth: hci0: RTL: rom_version status=0 version=1
  Bluetooth: hci0: RTL: loading rtl_bt/rtl8821c_fw.bin
  Bluetooth: hci0: RTL: loading rtl_bt/rtl8821c_config.bin
  Bluetooth: hci0: RTL: cfg_sz 10, total sz 34926
  Bluetooth: hci0: RTL: fw version 0x75b8f098

With the firmware loaded the same keyboard has stayed connected for over
11 hours without a single drop.

Device descriptor:

T:  Bus=01 Lev=01 Prnt=01 Port=04 Cnt=02 Dev#=  2 Spd=12   MxCh= 0
D:  Ver= 1.10 Cls=e0(wlcon) Sub=01 Prot=01 MxPS=64 #Cfgs=  1
P:  Vendor=13d3 ProdID=3556 Rev=01.10
S:  Manufacturer=Realtek
S:  Product=Bluetooth Radio
S:  SerialNumber=00e04c000001
C:  #Ifs= 2 Cfg#= 1 Atr=e0 MxPwr=500mA
I:  If#= 0 Alt= 0 #EPs= 3 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=02(O) Atr=02(Bulk) MxPS=  64 Ivl=0ms
E:  Ad=81(I) Atr=03(Int.) MxPS=  16 Ivl=1ms
E:  Ad=82(I) Atr=02(Bulk) MxPS=  64 Ivl=0ms
I:  If#= 1 Alt= 0 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=03(O) Atr=01(Isoc) MxPS=   0 Ivl=1ms
E:  Ad=83(I) Atr=01(Isoc) MxPS=   0 Ivl=1ms

Signed-off-by: Aritra Das <aritra.rohit2003@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: Bluetooth: btusb: Add USB ID 13d3:3556 for RTL8821CE
(upstream 7adde1e5216e9, in v7.4-rc1)

**Local tree:** v7.3.6. In 7.3.y the btusb driver now lives in
`drivers/bluetooth/btusb_main.c`. The file was renamed by the stable
backport 10ed5a995f9f8, which is upstream be58267a34ae.

### Phase 1: Commit message
- **1.1 Record:** The subsystem is Bluetooth/btusb. The verb is "Add" (a
  device ID). It adds the 13d3:3556 Realtek RTL8821CE ID to
  `quirks_table`.
- **1.2 Record:** The only tags are the author's SoB (Aritra Das) and
  the SoB of the Bluetooth maintainer Luiz von Dentz. There are no
  Fixes:, Reported-by:, Tested-by: or Link: tags.
- **1.3 Record:** Without the ID, the device binds only through the
  generic class entry, so `driver_info` is 0. BTUSB_REALTEK is never
  set, btrtl never runs, and the controller stays on its ROM firmware.
  BLE HID devices then disconnect every 10-30 seconds. With the ID, the
  rtl8821c firmware and config load, and the link stayed up for 11+
  hours. The commit includes dmesg output and the full USB descriptor.
- **1.4 Record:** This is an openly stated hardware enablement fix, not
  a hidden one.

### Phase 2: Diff
- **2.1 Record:** One file, +2 lines, one entry in the `quirks_table`
  initializer. No function changes.
- **2.2 Record:** Before, 13d3:3556 matched only
  `USB_DEVICE_INFO(0xe0,0x01,0x01)` (btusb_main.c:83) with `driver_info`
  0. After, the fallback `usb_match_id(intf, quirks_table)` in
  `btusb_probe()` (btusb_main.c:4204-4210) returns `BTUSB_REALTEK |
  BTUSB_WIDEBAND_SPEECH`, and the Realtek setup path (line 4274) runs.
- **2.3 Record:** Category (h), a device ID addition to an existing
  driver.
- **2.4 Record:** The entry has the same flags as the sibling 8821CE IDs
  0x3529 and 0x3533. The change cannot affect any other device.

### Phase 3: Git history
- **3.1 Record:** The 8821CE block came from 1eec3b95b5ce7 (2022,
  13d3:3529). 0x3533 was added by 525459da4bd62a in 2025. Both are in
  this tree.
- **3.2 Record:** There is no Fixes: tag. This is a missing ID, not a
  regression.
- **3.3 Record:** A sibling commit, ac043b566ac3e ("Add Realtek
  RTL8821CE device 13d3:3558", also in v7.4-rc1), adds the entry that
  this patch uses as trailing context. ac043b566ac3e is not in 7.3.y.
  The candidate has no code dependency on it, only a textual one.
- **3.4 Record:** The author is a one-off contributor. The maintainer
  applied the patch.
- **3.5 Record:** The only dependency is the context issue described in
  Phase 6.

### Phase 4: Mailing list
- **4.1 Record:** `b4 dig -a` found a single v1 (msgid
  20260903170322.47004-1-aritra.rohit2003@gmail.com) and a patchwork-bot
  "applied" notice. There were no later revisions and no objections.
- **4.2-4.5 Record:** `b4 dig -w` and lore were not checked. The
  maintainer SoB shows the right people reviewed it. A two-line ID
  addition does not justify more digging.

### Phase 5: Semantics
- **Record:** No functions change. Only `btusb_probe()` consumes the
  entry, and only when this VID:PID is plugged in.
- **Record:** btrtl.c:192-198 in this tree has the `RTL_ROM_LMP_8821A`,
  rev 0xc, HCI_USB entry with `rtl_bt/rtl8821c_fw` and
  `rtl_bt/rtl8821c_config`. This matches the commit's log
  (lmp_subver=8821, hci_rev=000c), so the Realtek path works here.
- **Record:** 0x3556 does not appear anywhere else in btusb_main.c, so
  there is no conflicting entry.

### Phase 6: Local tree
- **6.1 Record:** The driver, the 8821CE table and the btrtl support all
  exist in this tree. The ID is absent.
- **6.2 Record:** I adjusted the patch path to btusb_main.c and tested
  it:
  - `git apply --check` failed, because the trailing context contains
    the 0x3558 entry that 7.3.y lacks.
  - `patch -p1` with fuzz also failed.
  - Applying ac043b566ac3e first worked, and the candidate then applied
    cleanly with an offset only. The resulting table is 3529, 3533,
    3556, 3558, identical to v7.4-rc5.
  - Otherwise the patch needs a trivial one-line context fixup.
- **6.3 Record:** `presence.sh` reports both 7adde1e5216e9 and
  ac043b566ac3e as ABSENT in pending-7.3.

### Phase 7: Subsystem
- **Record:** This is Bluetooth USB, an IMPORTANT driver that ships on
  many desktop boards and laptops. The subsystem is active, and device
  ID additions to btusb are routinely taken into stable.

### Phase 8: Impact and risk
- **Who is affected:** Owners of this IMC/AzureWave RTL8821CE module,
  such as the ASUS PRIME B550-PLUS AC-HES onboard combo card.
- **Trigger:** Every boot with the device present.
- **Failure mode:** BLE peripherals are unusable because of repeated
  disconnects. This is MEDIUM-HIGH for affected users: their hardware
  does not work properly.
- **Risk:** Very low. It is two lines in an ID table and only affects
  this VID:PID.

### Phase 9: Synthesis
- **Evidence for:** It is a textbook device ID addition to an existing
  driver. The commit documents a real hardware failure and verifies the
  fix. It has the maintainer's SoB and carries essentially no risk.
- **Evidence against:** It does not apply without help in 7.3.y, which
  is purely a context problem.
- **Stable rules checklist:**
  1. Obviously correct: PASS. The entry matches its siblings exactly.
  2. Fixes a real bug: PASS. BLE disconnects were reported with logs.
  3. Important issue: PASS, under the device ID exception.
  4. Small and contained: PASS. +2 lines.
  5. No new features or APIs: PASS. Only a device ID.
  6. Applies to this tree: PASS, either with ac043b566ac3e (13d3:3558,
     itself an equally valid ID backport) queued first, or with a
     trivial context fixup.
- **Exception category:** New device ID for an existing driver.

### Verification
- [Phase 1] Parsed the tags: only the author's and maintainer's SoBs. No
  Reported-by:, Link: or Fixes:.
- [Phase 2] Read `btusb_probe()` (btusb_main.c:4204-4210): the
  `quirks_table` fallback runs only when `driver_info` is 0, which
  confirms the mechanism.
- [Phase 3] `git blame` on the 8821CE block: 1eec3b95b5ce7 (2022) and
  525459da4bd62a (2025), both present.
- [Phase 3] `git merge-base --is-ancestor`: 7adde1e5216e9 and
  ac043b566ac3e are both in v7.4-rc1 and neither is in HEAD.
  10ed5a995f9f8 (the rename) is a 7.3.y stable backport of be58267a34ae.
- [Phase 4] `b4 dig -c -a`: a single v1 and a patchwork "applied"
  notification.
- [Phase 5] btrtl.c:192-198 has the 8821C USB entry with the rtl8821c
  fw/config names.
- [Phase 6] Test-applied in a scratch copy: the patch alone fails on
  context (0x3558). With ac043b566ac3e first, both apply with offsets
  only.
- [Phase 6] `presence.sh`: both commits are ABSENT in pending-7.3.
- UNVERIFIED: the `b4 dig -w` recipient list and the content of the
  BlueZ CI reply.

**Backport note:** Queue ac043b566ac3e (13d3:3558) before this patch, or
fix up the one line of context by hand.

**YES**

 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index dc12898cf4fd3..f7a7e96a50131 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -527,6 +527,8 @@ static const struct usb_device_id quirks_table[] = {
 						     BTUSB_WIDEBAND_SPEECH },
 	{ USB_DEVICE(0x13d3, 0x3533), .driver_info = BTUSB_REALTEK |
 						     BTUSB_WIDEBAND_SPEECH },
+	{ USB_DEVICE(0x13d3, 0x3556), .driver_info = BTUSB_REALTEK |
+						     BTUSB_WIDEBAND_SPEECH },
 	{ USB_DEVICE(0x13d3, 0x3558), .driver_info = BTUSB_REALTEK |
 						     BTUSB_WIDEBAND_SPEECH },
 
-- 
2.53.0

