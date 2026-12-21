Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874588;
	b=Unw5HYmqooD1Qgfh60pnj4nIxi7p4Trbk22JCrvEQZWGFsljcARuL43Xu2ANvxWby0kx
	 2WGjC3s8e13Ufdkc9ULLALDicxqOGiNghnHqpoUwdmXlff313+8V1XdldPxiK1vmniuYy
	 6B5CYxKmKhyQjznCKj3hDSA4q8lxy9CGcRGsUwssc6BVXCGOZ/5qc4chiU93eHu4F+THr
	 rjyIJqRvOoZtsedgZXzAQnZw8tmj/XI2asKvq2MX4PJYIA2OOllQQ2zfEaDBaubCuHY4D
	 A89a+R/YGLfU10h7Y2reTywsCNH6c8Jxi3ddqn3kr7OBC1u1xA7JOKarjaYxWyuK+Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vTgF+JmYeQb/fMOHIsmHrV2s4+3SGNj8yDnoHjmLhbI=;
	b=O0Rlle79x0Tyn6GZdDXcxQmqZHY9f1HY/1FLejLaIrgf9UpIC8MKCcAK+YbIDC64zmk7
	 8Sb6NsyxS9KxSS0ru7FG45d2d3cBz+z9bcl/O68zpj7/lqN10EcZOyk5sg+GH4A6efdRm
	 QNMzaPXR9nVH/WGEGB4aMcCWJW84en025XZOa5E3Mo3YbPyPZOWRWnOJojOe6nUO0SMWm
	 H/9H5YsgRCV73Ymdmqi+cGj/2opvuuhqHDW5jvTT6rVS06sJwFZTZAcMH1FYv9wWr/olO
	 03u4NR5J327FmweyU7WfpcnUVQkTcam8Gfwhta9AnSoVspgB6yyWL/9JknwAiTLKoQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgsRFTEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F19612EB20;
	Mon, 21 Dec 2026 17:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgsRFTEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4CBE1F000D9;
	Mon, 21 Dec 2026 17:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874588;
	bh=vTgF+JmYeQb/fMOHIsmHrV2s4+3SGNj8yDnoHjmLhbI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cgsRFTEwrrnEE6vNNk1dBGgp2WHIVnyGOg6X3KihbuNpborZdHilBW7vIrYBV7bMZ
	 YM65hQcsgzfko5LwfSn23czalOMGIULJaTETSkVQbuAzHE2BHXAWa+LPuKwG35pgEb
	 z5n/67QK3HGtOJbhccHPBXgKVTjMuOE9cM47lnvUOvLWOXuaJdFsg/YMDN2SI/inJK
	 Q7vP6zzrT5/5w+mSgR/GVZDBOyzT6X/jfkPUh2HhNkgmPMBBCtmSrE2j/JcKfLZrbD
	 KGWwolzQ5DEwgfkjOMoNZxLJ+T2nuxIAYJll05ZR0sr52/CxPgIT1tFMWk6AR409tb
	 RNe8PC++2qE7Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Samuel Alhovuori <samuel.alhovuori@gmail.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Samuel Alhovuori <samuel.alhovuori@pm.me>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] Bluetooth: btusb: Add device ID for MediaTek MT7925 (13d3:3631)
Date: Mon, 21 Dec 2026 12:01:06 -0500
Message-ID: <20261221171316.1184659-751-sashal@kernel.org>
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

From: Samuel Alhovuori <samuel.alhovuori@gmail.com>

[ Upstream commit cbfada3f0c5de233af6bff5a7dbbd05aaefca962 ]

Add the USB ID 13d3:3631 for the MediaTek MT7925 Bluetooth module
found on AzureWave / Mercusys MA37BE PCIe Wi-Fi 7 cards.

T:  Bus=01 Lev=02 Prnt=04 Port=03 Cnt=03 Dev#=  7 Spd=480  MxCh= 0
D:  Ver= 2.10 Cls=ef(misc ) Sub=02 Prot=01 MxPS=64 #Cfgs=  1
P:  Vendor=13d3 ProdID=3631 Rev= 1.00
S:  Manufacturer=MediaTek Inc.
S:  Product=Wireless_Device

Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>
Signed-off-by: Samuel Alhovuori <samuel.alhovuori@pm.me>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Should 13d3:3631 (MediaTek MT7925 in btusb) go to v7.3.6? Yes

This commit adds one USB ID to btusb's existing MT7925 table. Without
it, the Bluetooth part of AzureWave / Mercusys MA37BE Wi-Fi 7 cards
doesn't bind to btusb, so Bluetooth doesn't work on those cards. The
MT7925 support it depends on is already in this tree, and the hunk
applies here once the file path is adjusted (see Phase 6).

### Phase 1: Commit message
- **1.1 Subject:** `Bluetooth: btusb:`, verb "Add". It adds a device ID
  for the MT7925 module 13d3:3631.
- **1.2 Tags:** Reviewed-by Paul Menzel; author SoB Samuel Alhovuori;
  committer SoB Luiz Augusto von Dentz (Bluetooth maintainer). There is
  no Fixes:, Reported-by:, Cc: stable or Link: tag. That is expected for
  an ID addition.
- **1.3 Body:** The ID belongs to the MediaTek MT7925 BT module on
  AzureWave / Mercusys MA37BE PCIe Wi-Fi 7 cards. The message includes
  the `usb-devices` dump (Vendor=13d3 ProdID=3631, "MediaTek Inc."), so
  the author has the hardware.
- **1.4 Hidden fix?** No. It is a plain device-ID addition, which is one
  of the standard stable exceptions.

### Phase 2: Diff
- **2.1** One file, two lines added, in the `quirks_table[]`
  initializer. No functions are touched.
- **2.2** Before the change, 13d3:3631 matches no btusb entry with
  `BTUSB_MEDIATEK`, so the MediaTek setup path is never used for this
  device. After the change it matches, gets `BTUSB_MEDIATEK |
  BTUSB_WIDEBAND_SPEECH`, and goes through the MediaTek setup like its
  neighbours 13d3:3630 and 2c7c:7009.
- **2.3** Category (h): a hardware ID table entry.
- **2.4** The flags are the same as every other entry in the MT7925
  block. The only way this can regress anything is that 13d3:3631
  hardware now binds to btusb.

### Phase 3: Git history
- **3.1** In this tree the block sits under the `/* Additional MediaTek
  MT7925 Bluetooth devices */` comment in
  `drivers/bluetooth/btusb_main.c`. The neighbouring IDs 13d3:3630 and
  2c7c:7009 are present, at about lines 827-830.
- **3.2** There is no Fixes: tag to follow.
- **3.3** The commit stands alone; b4 shows a single-patch v2 that is
  not part of a series. Upstream it is cbfada3f0c5de, first in
  next-20261015. It is not in this tree (`merge-base --is-ancestor` says
  NOT-IN-TREE).
- **3.4** The author is an outside contributor. The patch went in
  through the Bluetooth maintainer.
- **3.5** It needs no new code. MT7925 handling already exists in this
  tree's `btmtk.c` (`dev_id == 0x7925` at lines 181, 961 and 1447).

### Phase 4: Mailing list
- **4.1** b4 dig matched it by patch-id to [PATCH v2] (2026-09-05), http
  s://patch.msgid.link/20260905195746.244134-1-samuel.alhovuori@pm.me.
  The patchwork-notify reply confirms it was applied. The committed
  version is the latest revision.
- **4.2** Paul Menzel reviewed it and the Bluetooth maintainer applied
  it.
- **4.3–4.5** There is no bug report to follow. I did not search the
  stable list separately, because ID additions don't need a stable
  discussion.

### Phase 5: Code reach
`quirks_table` is consulted from `btusb_probe()` during USB enumeration.
Only hardware with this VID:PID is affected. No similar missing pattern
is relevant here.

### Phase 6: This tree
- **6.1** `git describe` reports v7.3.6. MT7925 support and the
  surrounding ID block are present.
- **6.2** In this tree the file is `drivers/bluetooth/btusb_main.c`.
  Commit 10ed5a995f9f8 ("Build the driver from multiple source files")
  split it out, and that commit is not in the mainline `master` here.
  Upstream still uses `btusb.c`. With the path rewritten, `git apply
  --check --cached` passes: "Hunk #1 succeeded at 826 (offset -11
  lines)". So the backport is a path adjustment only, with no content
  changes.
- **6.3** The ID is not already present; the only 13d3:363x MediaTek IDs
  are 3630 and 3633.

### Phase 7: Subsystem
This is a Bluetooth USB driver, which is widely used, especially on
laptops and PCIe Wi-Fi/BT combo cards. The MediaTek ID table changes
often.

### Phase 8: Impact and risk
- **Who is affected:** owners of MA37BE / AzureWave MT7925 13d3:3631
  hardware.
- **Trigger:** every boot.
- **Failure without the fix:** Bluetooth doesn't work at all on that
  card. That is a real hardware-enablement problem rather than a crash.
- **Risk:** close to zero. It is a two-line table entry, copied from its
  neighbours, that affects only that VID:PID.

### Phase 9: Verdict
- **For:** it is a device-ID exception, two lines, an existing driver
  and chip family, the hardware is confirmed, and it was reviewed and
  maintainer-applied.
- **Against:** none on technical grounds; it only needs the file path
  adjusted.
- **Stable rules:**
  1. Obviously correct: PASS
  2. Real problem for users: PASS
  3. Important: PASS under the device-ID exception
  4. Small: PASS
  5. No new API: PASS
  6. Applies here: PASS with the path rename

**Verification:**
- [Phase 1] Read the tags in the commit message.
- [Phase 3] Found upstream cbfada3f0c5de in ~/linux (next-20261015);
  confirmed it is not an ancestor of HEAD.
- [Phase 3] Found the MT7925 handling in `btmtk.c` with `git show
  HEAD:drivers/bluetooth/btmtk.c | grep 0x7925`.
- [Phase 4] `b4 dig -a` returned one v2 patch, applied according to the
  patchwork-notify reply.
- [Phase 6] `git describe` gives v7.3.6; btusb.c is absent and
  `btusb_main.c` holds the table (introduced by 10ed5a995f9f8, which is
  not in ~/linux master).
- [Phase 6] Dry-run apply onto `btusb_main.c` succeeded with a -11 line
  offset.
- UNVERIFIED: I did not read the lore review thread itself; the
  Reviewed-by and the maintainer applying it are taken from the tags and
  the patchwork-notify reply.

**YES**

 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 700339f9538b5..afd883ebd9c2e 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -831,6 +831,8 @@ static const struct usb_device_id quirks_table[] = {
 						     BTUSB_WIDEBAND_SPEECH },
 	{ USB_DEVICE(0x13d3, 0x3630), .driver_info = BTUSB_MEDIATEK |
 						     BTUSB_WIDEBAND_SPEECH },
+	{ USB_DEVICE(0x13d3, 0x3631), .driver_info = BTUSB_MEDIATEK |
+						     BTUSB_WIDEBAND_SPEECH },
 	{ USB_DEVICE(0x2c7c, 0x7009), .driver_info = BTUSB_MEDIATEK |
 						     BTUSB_WIDEBAND_SPEECH },
 
-- 
2.53.0

