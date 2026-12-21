Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874253;
	b=H36e2guDEXF2+6l9Js3nVVY5EL9nnokORagDHIJOJoPaVVBV/y4pYjvZMz+tIqDtRC3Q
	 q4GKLsbk3VNzG0YL9uqBWm954Owhni4mkpoJrMHE9IKxy+Es2Na4MUy5cgsJ9KDWm4h7u
	 lv0D2bCbcT3LKmslCFdC9ArzmBDsRnl2xUW6kRuysqRO0UPJUMlsibGJT0GhVWagsOi0K
	 xdnvlUukykcGU5ObjpAx/Xo7+x71YibHI7OzPUzvG7kgiU744S5VAu+GFqgpGuPTI90nR
	 LX5p7VmUBaITwSkjnudK2GfdXxgBFvTLpzbljpJ/QE9ZAKpT5XB5ec90bRS0aZcVSOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=CP4BZuUgPPEdHc3woy1+qBUWyhaqBviR8Et3v8ojqqg=;
	b=ymWqKpdoX4ZyuVe04GG8hXYugUiFwrbGwpnKhZmsownCaAsEZDc+Sh22SDh42oE2EAHy
	 eWf4pcQm/ufn70B+MgbCM5b6kUspvp8H9iOInL0yTk3bpTZdNEU9Vd/w26NejKoASRXwV
	 /lgrnuDqvZNTZrnl9v6XlBFxiRb71wIqVkcaI36X44ATcsBPbqL6mxqSCr5INw5G59+9A
	 dGKvjkoQgtua3WkLYwZZlMVwJxsmiesgpywqtDauMelSKYM1xfFXq8SMPPsgZaGWZEm/q
	 i2iMBjwxVBDeE5c1QMrnMUfzZFpQsjGzoZyephgTzXVAWDrWhKq18onphycMVWcCaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ji+7AMEI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75136098ADF;
	Mon, 21 Dec 2026 17:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ji+7AMEI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 659F21F00AE8;
	Mon, 21 Dec 2026 17:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874253;
	bh=CP4BZuUgPPEdHc3woy1+qBUWyhaqBviR8Et3v8ojqqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ji+7AMEII63tv1LijHBquLkFJdszo8zhaQxI0+tH9w5NNEGjX5nSYasKBfAUAOtWP
	 zkf4QlHIoT3OEWqnZlsPE0AA4ZYqrXR0xweIBaLOfz+6bK39uni/qIF4AolG8XhsI/
	 ii32f5t9MgERbfu6TAT30VfABMVOdrN+XIcqxzyQI70x0DrZxCJbBOhFcquHrbOAgK
	 SOZqWbuIiCoXmpXnyaRaL6mjcUf6SnoLV1f1d2NBSL67e5Pmovz4KHH1odnD9FzENp
	 ozy/pS9ZA8DMXvKVkdCIE8O9EcBEXNwtLC8KA8/Bh7Mm8FAHcUFhcvWTNP5onjLzes
	 XywnAN/ITyqng==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Catherine L <catherine.l@intel.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] Bluetooth: btusb: Add support for Intel Otter Peak2 (OrP2)
Date: Mon, 21 Dec 2026 11:57:59 -0500
Message-ID: <20261221171316.1184659-564-sashal@kernel.org>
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

From: Catherine L <catherine.l@intel.com>

[ Upstream commit 69bf0c2b348ff9da580cba5b6a15d0c125a449f3 ]

$ lsusb
Bus 003 Device 003: ID 8087:0043 Intel Corp.

$ cat /sys/kernel/debug/usb/devices
T:  Bus=03 Lev=01 Prnt=01 Port=09 Cnt=02 Dev#=  3 Spd=12   MxCh= 0
D:  Ver= 2.01 Cls=e0(wlcon) Sub=01 Prot=01 MxPS=64 #Cfgs=  1
P:  Vendor=8087 ProdID=0043 Rev= 0.00
C:* #Ifs= 2 Cfg#= 1 Atr=e0 MxPwr=100mA
I:* If#= 0 Alt= 0 #EPs= 3 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=81(I) Atr=03(Int.) MxPS=  64 Ivl=1ms
E:  Ad=02(O) Atr=02(Bulk) MxPS=  64 Ivl=0ms
E:  Ad=82(I) Atr=02(Bulk) MxPS=  64 Ivl=0ms
I:* If#= 1 Alt= 0 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=03(O) Atr=01(Isoc) MxPS=   0 Ivl=1ms
E:  Ad=83(I) Atr=01(Isoc) MxPS=   0 Ivl=1ms

Signed-off-by: Catherine L <catherine.l@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This should be backported to 7.3.y. It adds one USB ID to an existing
Intel table, and without it Intel Otter Peak 2 Bluetooth doesn't work at
all on this tree.

**What it fixes.** In 7.3.6, `8087:0043` has no explicit entry, so it
matches the catch-all Intel entry with `BTUSB_IGNORE`
(`drivers/bluetooth/btusb_main.c:521-522`). `btusb_probe()` then returns
`-ENODEV` (`btusb_main.c:4212-4213`). The patch adds the ID with
`BTUSB_INTEL_COMBINED`, the same flags as its neighbours, so the
existing Intel setup path picks the device up.

**Phase 1: commit message**
- Record: subsystem `Bluetooth: btusb:`; verb "Add support"; adds Intel
  Otter Peak2 USB ID 8087:0043.
- Record: tags are the author's SoB and the Bluetooth maintainer's SoB
  (Luiz von Dentz). No Reported-by, Tested-by, Link, Fixes or Cc:
  stable.
- Record: the body is only `lsusb` and the debugfs USB device dump,
  which shows `Driver=btusb` bound, so it was run on real hardware. The
  interface list shows only alternate setting 0, so the device does not
  use the newer Bulk Serialization Mode.
- Record: this is a new-device-ID patch, not a disguised bug fix.

**Phase 2: diff**
- Record: one line added to `quirks_table[]` in btusb; no code logic
  changes.
- Record: before the patch the device is ignored by btusb. After it, the
  device goes through `btintel_configure_setup()` and the Intel
  send/reset hooks (`btusb_main.c:4360-4378`).
- Record: falls under the hardware ID exception. The line is obviously
  correct and only affects this one device.

**Phase 3: git history**
- Record: upstream commit is 69bf0c2b348ff, released in v7.4-rc1 and not
  in v7.3. The surrounding Intel table, including the 0x0040 Lizard Peak
  2 entry, already exists in this tree.
- Record: there is a follow-up, 5ba2dc0439c62 ("annotate Intel Otter
  Peak 2 USB ID"). It carries a `Fixes:` tag but only moves the line and
  rewrites the comment, so it is optional.
- Record: no prerequisites. The only non-merge btintel commit between
  v7.3 and the OrP2 commit is a btintel_pcie change, which doesn't touch
  the USB path. The other btintel deltas reached the OrP2 base through
  netdev merges, and 7.3.6 already has all of them plus one more
  (`btintel: Zero version data before parsing TLVs`).
- Record: Bulk Serialization Mode (c2163c83e76b9) came just before this
  commit but isn't needed, because the device has no alternate setting
  1.
- Record: the author is an Intel Bluetooth contributor with other
  btintel/btintel_pcie ID patches.

**Phase 4: mailing list**
- Record: v1 → v2, both 2026-09-02; v2 is what was applied. Paul
  Menzel's review was only about ordering, the comment and the author
  name format; Luiz insisted on the 80-column limit. No objections to
  the change itself, and it was applied to bluetooth-next by the
  maintainer.
- Record: no stable discussion found on lore. The only hit for "Otter
  Peak" on the stable list was an unrelated Qualcomm "otter" device
  tree.

**Phase 5: code paths**
- Record: the only path is `btusb_probe()`, then the Intel combined
  setup in `btintel`, when this device is enumerated. Nothing else is
  affected.

**Phase 6: this tree**
- Record: `git describe` gives v7.3.6. In this tree `btusb.c` has been
  renamed to `btusb_main.c` (10ed5a995f9f8, carried as a dependency of
  another backport). With the path adjusted, the patch applies cleanly
  (`git apply --check`, hunk at offset -2). `git am -3` rename detection
  should handle it as well.
- Record: no equivalent change is already in this tree.

**Phases 7–8: impact and risk**
- Record: peripheral driver area, but these are Intel Bluetooth chips on
  Wildcat Lake laptops.
- Record: the trigger is every boot on that hardware. Without the patch
  Bluetooth is missing entirely; with it the risk is close to zero,
  since only devices with this exact VID:PID are affected.

**Phase 9: stable rules**
1. Obviously correct and tested: PASS (one table line, run on hardware).
2. Real user-facing problem: PASS (Bluetooth unusable on OrP2).
3. Importance: PASS under the device-ID exception.
4. Small: PASS (1 line).
5. No new features or APIs: PASS (device ID only).
6. Applies to this tree: PASS once the path is adjusted to
   `btusb_main.c`.

**Verification**
- [Phase 1] Read 69bf0c2b348ff in origin/master: one-line table
  addition; tags as above.
- [Phase 2] `btusb_main.c:521-522` (Intel catch-all with `BTUSB_IGNORE`)
  and `:4212` (`return -ENODEV`) confirm the device is currently
  rejected.
- [Phase 3] `git merge-base --is-ancestor`: the commit is in v7.4-rc1,
  not in v7.3.
- [Phase 3] `git log v7.3..69bf0c2b348ff` on the btintel/btusb files
  shows no needed prerequisites. `git diff v7.3 HEAD` vs `git diff v7.3
  69bf0c2b348ff` on btintel shows HEAD is a superset.
- [Phase 3] Read 5ba2dc0439c62: cosmetic reorder and comment only.
- [Phase 4] `b4 dig -a`: v1 and v2 found; read the v2 thread and the v1
  reviews; patchwork-bot confirms it was applied to bluetooth-next.
- [Phase 4] lei search of linux-bluetooth and stable for "Otter Peak":
  no objections and no stable thread.
- [Phase 6] `git apply --check` with the path rewritten: applies
  cleanly.
- UNVERIFIED: which Intel hardware variant OrP2 reports. The patch was
  run against a btintel USB setup path that 7.3.6 already fully
  contains, so this tree should handle it the same way.

I left the lore download directory `/tmp/orp2-dig` in place because a
safety check blocked removing it. You can run `rm -r /tmp/orp2-dig`
yourself.

**YES**

 drivers/bluetooth/btusb_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index f7a7e96a50131..700339f9538b5 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -504,6 +504,7 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x0037), .driver_info = BTUSB_INTEL_COMBINED },
 	{ USB_DEVICE(0x8087, 0x0038), .driver_info = BTUSB_INTEL_COMBINED },
 	{ USB_DEVICE(0x8087, 0x0039), .driver_info = BTUSB_INTEL_COMBINED },
+	{ USB_DEVICE(0x8087, 0x0043), .driver_info = BTUSB_INTEL_COMBINED }, /* Otter Peak 2 */
 	{ USB_DEVICE(0x8087, 0x0040), .driver_info = BTUSB_INTEL_COMBINED }, /* Lizard Peak 2 */
 	{ USB_DEVICE(0x8087, 0x07da), .driver_info = BTUSB_CSR },
 	{ USB_DEVICE(0x8087, 0x07dc), .driver_info = BTUSB_INTEL_COMBINED |
-- 
2.53.0

