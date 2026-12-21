Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874477;
	b=1M2oKAwj5JGKsJ/KTLQLaELKpR/AKBt5fwqm/xbdp2UXXjObV9UkVkY95lh5NTb2+IsF
	 Vsdp89ACq1LIqDOSAbN0IV87OcQIDxdeVwMBoNRjp1hSaXeKtimnLBzBjz3PpXJKzIMTG
	 Hmnimd49ZG9Cl28iHGRIUxoxMFozzQVVsO4SeGhU97SFrad6oUIei3rSMVQPdACxWpR39
	 GDqbkksiRswbYfZJFSa2SC5Zl849UvIQz90Xoeohn5GKzQ0tT1rxkrU6nR2YOMVQDmErE
	 VEvtawFW+WjBj61NLnqQD0WsIkk2jdTFTwu0fFXbj4SZlX5B6WaPk4t7q57Y5R+L1NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IIT2ukz08VTRg+8hbAqG5N/r+GaecwCXe2iqECVidls=;
	b=VpTPPi1StXUA6wpBmza36uss81iYh+GJl3LgzTD8MiYcfZQsDhOYmXDEiVF2KN1H2k5W
	 xUhOzXvlMCwjOe/YiVI2xlfolqyLshrA071u9sjizi49tys4SUjqQuBJANivI4cjC9gMG
	 IGRFy4ClwPo0iq5j/u9UjzZB6NgLHEvXGkaDvpDdAJE7k3HwMhVjlN6xIHffW8A4Pk8uG
	 DtsK8nxR9lMckC5J1z1Gooz7+Myw1cb5J4uwSJSTUuIOjcENhc3tANEAEowUO6huz/qTy
	 y3sut5Jxdci8wv8CGfAsAo+s5u91fgSqmcWYOAcESD4AtnUlEcbzlnSguThajnDdMTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFPXSOid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E93611D7E7;
	Mon, 21 Dec 2026 17:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFPXSOid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF831F000DB;
	Mon, 21 Dec 2026 17:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874477;
	bh=IIT2ukz08VTRg+8hbAqG5N/r+GaecwCXe2iqECVidls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZFPXSOidnmLDih+iVXIE9t1cwUXZ8C5ZtkVe62NS0YUyZsznr3A8YWcgllY+dGbtJ
	 eNaXoYoLHdN4xGg8bWbtF5lokb8zGUpVrUKAu9DDkvRDsdwX5TNC81QILR9rJaCCUV
	 JpNzf18p4YbjLY4Kg+Fqy1qQ9grCmax/Owq6rdf3jW469pjzH67u1a6S6M6aogKymP
	 EIHgJ0HpnJYAIp/WM74kTaH1aM3CtjC2p17v1E2Pw385K4apQrgmVIC9DginYmWaUv
	 71MsDuIaM88/4xkjzYEdez3spXCNhhqxFdctlHAvTtbKChqykGchQ8gYWx36Il4IfZ
	 Rr/O7wU4sLMzA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Aaron Kling <webgeek1234@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] Bluetooth: btbcm: Add entry for BCM4356A3 UART bluetooth
Date: Mon, 21 Dec 2026 12:00:03 -0500
Message-ID: <20261221171316.1184659-688-sashal@kernel.org>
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

From: Aaron Kling <webgeek1234@gmail.com>

[ Upstream commit 371d16580886bafdb1203b0818cdeafd153bbf08 ]

This patch adds the device ID for the bluetooth chip used in the
Nvidia specific Broadcom BCM4356 PCI-E WiFi / UART BT chip.

Startup log:

  Bluetooth: hci0: BCM: chip id 122
  Bluetooth: hci0: BCM: features 0x0f
  Bluetooth: hci0: BCM4356A3
  Bluetooth: hci0: BCM4356A3 (001.004.009) build 0000
  Bluetooth: hci0: BCM4356A3 'brcm/BCM4356A3.nvidia,p2894-2551-b00.hcd' Patch
  Bluetooth: hci0: BCM: features 0x0f
  Bluetooth: hci0: BCM4356A3 37.4MHz Class 1.5 Nvidia mDarcy-0108
  Bluetooth: hci0: BCM4356A3 (001.004.009) build 0109

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I've finished checking; here is the full analysis.

## Phase 1: Commit message forensics

**Step 1.1 (subject).** Record: [Bluetooth: btbcm] [Add] [adds the UART
subversion-table entry for the BCM4356A3 chip so the driver can name it
and load its firmware]

**Step 1.2 (tags).** Record: The only tags are Signed-off-by: Aaron
Kling (author) and Signed-off-by: Luiz Augusto von Dentz (Bluetooth
maintainer, who applied it). There are no Fixes:, Reported-by:, Tested-
by:, Reviewed-by: or Link: tags, which is expected for this pipeline.

**Step 1.3 (body).** Record: The chip is the Nvidia-specific Broadcom
BCM4356 combo part (PCIe Wi-Fi, UART Bluetooth). The startup log shows
lmp_subver 001.004.009 (0x2409) and firmware
`brcm/BCM4356A3.nvidia,p2894-2551-b00.hcd` loading once the entry
exists. The symptom without the entry is not stated in the message;
Phase 2 works it out from the code.

**Step 1.4 (hidden fix?).** Record: This is a hardware-enablement table
entry, the btbcm equivalent of a device ID. It is not a disguised bug
fix, but it does fix "this controller never gets its firmware patch
loaded under the standard name".

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `drivers/bluetooth/btbcm.c`, with +1/−0.
It changes only the `bcm_uart_subver_table[]` static data. Scope: a
single-line table addition.

**Step 2.2.** Record: `btbcm_initialize()` (btbcm.c:565) reads
`lmp_subver` and looks it up in `bcm_uart_subver_table` for UART buses.
- **Before:** 0x2409 is not in the table, so `hw_name` is NULL. The only
  firmware names tried are `brcm/BCM.<board>.hcd` and `brcm/BCM.hcd`. If
  neither exists, the driver logs "BCM: firmware Patch file not found"
  and the controller keeps running its ROM firmware ("build 0000").
- **After:** `hw_name = "BCM4356A3"`. It tries
  `brcm/BCM4356A3.<board>.hcd` and `brcm/BCM4356A3.hcd` first, then
  still falls back to the two generic names.

**Step 2.3.** Record: Category (h), a hardware ID-table addition. It
maps the chip's subversion to its name so the chip-specific firmware
patch file gets found.

**Step 2.4.** Record: The change is obviously correct. 0x2409 does not
appear anywhere else in the file, so it cannot collide with an existing
entry. The generic fallback names stay in the search list, so anyone who
had renamed firmware to `BCM.hcd` keeps working. Regression risk is
essentially zero.

## Phase 3: Git history

**Step 3.1.** Record: The table and lookup logic have been in btbcm for
many years. The most recent change to the table in this tree is
04c217a7fc8f2 ("Add entry for BCM4343A2"), merged for v7.1 and present
here. The diff inserts the new line right after it.

**Step 3.2.** Record: There is no Fixes: tag. The "bug" is a missing
table entry for hardware that predates this tree.

**Step 3.3.** Record: In linux-next, btbcm.c has 371d16580886b (this
commit) on top of c5b9532d041b0 ("Add Synaptics 4384 chip support").
That commit added the BCM4384A0/B0 entries, which appear only as
trailing context in the shown diff and are not needed. The patch is
standalone.

**Step 3.4.** Record: The author is an external contributor
(Tegra/Shield community). It was applied by the subsystem maintainer.

**Step 3.5.** Record: There are no dependencies. `git apply --check` of
371d16580886b on v7.3.6 succeeds ("Hunk #1 succeeded at 506 (offset -2
lines)").

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -a` finds v1 (2026-07-17, msgid
20260717-bcm4356a3-bt-v1-1-…) and a RESEND (2026-09-14). On the RESEND,
Luiz asked for a startup log. Aaron supplied one from an "Nvidia SHIELD
TV 2019 Pro", and Luiz asked him to respin with that log in the message.
The committed version carries it. There were no NAKs or technical
objections.

**Step 4.2.** Record: linux-bluetooth and Luiz were on the thread, and
Luiz applied it.

**Step 4.3.** Record: There is no separate bug report. The real-hardware
evidence is the author's boot log.

**Step 4.4.** Record: It is a single patch, not part of a series.

**Step 4.5.** Record: A lore search of stable-list mail found 95
matches. The release announcements include an earlier btbcm table
addition ("Add entry for BCM4335C0 UART bluetooth") shipped in several
stable releases, so this kind of entry has gone to stable before. I
found no stable discussion of this specific commit.

## Phase 5: Semantic analysis

**Step 5.1.** Record: No function changes; only the
`bcm_uart_subver_table` data.

**Step 5.2.** Record: The table is used only in `btbcm_initialize()`
(btbcm.c:613–621), which runs during controller setup for UART Broadcom
devices driven by hci_bcm.

**Step 5.3.** Record: The resulting `hw_name` feeds the log output and
the firmware filename list passed to `firmware_request_nowarn()`.

**Step 5.4.** Record: The path is reachable at device setup when hci_bcm
attaches to a UART controller reporting subver 0x2409. It is not
reachable by unprivileged users and has no security relevance.

**Step 5.5.** Record: There is a long string of identical one-line
additions in this file (BCM4343A2, BCM4373A0, BCM43430B0, BCM4335A0,
BCM4334B0, BCM4359C0, BCM2076B1, …).

## Phase 6: Local tree (v7.3.6)

**Step 6.1.** Record: `git describe` gives v7.3.6. The table and lookup
are present, the 0x2409 entry is absent, and the BCM4356A2/BCM4343A2
neighbours are present. The Shield TV base DT
(`tegra210-p2894-0050-a08.dts`, "nvidia,darcy") exists here, but it has
no Bluetooth node. The p2894-2551-b00 board in the log is not in
mainline, so this hardware is reached through out-of-tree DTs or
btattach.

**Step 6.2.** Record: Applies cleanly (offset −2).

**Step 6.3.** Record: No other fix for this chip exists in the tree.

## Phase 7: Subsystem

**Step 7.1.** Record: drivers/bluetooth (Broadcom UART firmware loader).
PERIPHERAL: it is driver- and hardware-specific.

**Step 7.2.** Record: The file sees moderate activity, and table
additions arrive regularly.

## Phase 8: Impact and risk

**Step 8.1.** Record: Affects only owners of devices with a BCM4356A3
UART Bluetooth controller, such as Nvidia Shield TV 2019 units running
mainline-based kernels.

**Step 8.2.** Record: Triggers on every boot or attach of such a
controller.

**Step 8.3.** Record: Without the entry, the chip-specific firmware
patch is never found under its proper name. Bluetooth runs on unpatched
ROM firmware or needs a non-standard `BCM.hcd` rename. Severity is
MEDIUM as a hardware-enablement issue, not a crash.

**Step 8.4.** Record: Benefit is moderate for a small user population.
Risk is extremely low: a one-line const-table entry with a unique key,
and the old fallback names are still tried. Benefit clearly outweighs
risk.

## Phase 9: Synthesis

**For:**
- It is a one-line hardware ID-table addition to an existing driver, the
  standard "new device ID" exception.
- It was tested on real hardware (boot log in the message) and applied
  by the maintainer after review.
- It applies cleanly and has no dependencies.
- Identical btbcm entries have shipped in stable before.

**Against:**
- The user base is niche, and the mainline DT lacks a Bluetooth node for
  the Shield TV, so most users run out-of-tree DTs or btattach.
- It does not fix a crash.

**Unresolved:** I did not confirm whether the BCM4356A3 firmware file is
shipped in linux-firmware.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (boot log on real hardware).
2. Fixes a real issue: PASS (chip-specific firmware is not loaded
   without the entry).
3. Important issue: covered by the exception category rather than
   severity.
4. Small and contained: PASS (+1 line).
5. No new features or APIs: PASS (ID entry for an existing driver).
6. Applies to the local tree: PASS.

**Exception category:** device ID / hardware enablement entry for an
existing driver.

## Verification
- [Phase 1] Read the commit message of 371d16580886b in linux-
  next/master. Only two SoB tags; the boot log shows subver 001.004.009.
- [Phase 2] Read `btbcm_initialize()` (btbcm.c:565–690). Confirmed the
  lookup, the `hw_name`-based firmware names, the generic fallbacks, and
  the "Patch file not found" error path.
- [Phase 2] `grep 0x2409 drivers/bluetooth/btbcm.c` returned nothing, so
  there is no key collision.
- [Phase 3] `git log -- drivers/bluetooth/btbcm.c` on HEAD and linux-
  next. The only linux-next commit beyond 04c217a7fc8f2, apart from this
  one, is c5b9532d041b0, and it is not needed.
- [Phase 3] `git merge-base --is-ancestor 04c217a7fc8f2 HEAD` succeeded,
  so the BCM4343A2 neighbour line is present.
- [Phase 3/6] `git apply --check` of the format-patch succeeded with
  offset −2.
- [Phase 4] `b4 dig -a`: v1 on 2026-07-17 and a RESEND on 2026-09-14.
- [Phase 4] `b4 dig -m` thread: the maintainer asked for a log, the
  author provided a Shield TV 2019 Pro log, and the maintainer asked for
  a respin including it. No objections.
- [Phase 4] `lei q` on stable-list mail: release announcements include
  "btbcm: Add entry for BCM4335C0 UART bluetooth" as a precedent.
- [Phase 5] Confirmed `bcm_uart_subver_table` has a single user, at
  btbcm.c:613–621.
- [Phase 6] `git describe HEAD` gives v7.3.6.
  `tegra210-p2894-0050-a08.dts` exists with no Bluetooth node, and no
  `p2894-2551` DT is in the tree.
- UNVERIFIED: whether linux-firmware ships BCM4356A3 firmware (it does
  not affect the verdict).

A one-line ID-table entry for an existing driver, tested on real
hardware, applies cleanly, and carries almost no regression risk. It
fits the device-ID exception in the stable rules.

**YES**

 drivers/bluetooth/btbcm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/btbcm.c b/drivers/bluetooth/btbcm.c
index 63c4c788d9c48..065536d4ec762 100644
--- a/drivers/bluetooth/btbcm.c
+++ b/drivers/bluetooth/btbcm.c
@@ -508,6 +508,7 @@ static const struct bcm_subver_table bcm_uart_subver_table[] = {
 	{ 0x6606, "BCM4345C5"	},	/* 003.006.006 */
 	{ 0x230f, "BCM4356A2"	},	/* 001.003.015 */
 	{ 0x2310, "BCM4343A2"	},	/* 001.003.016 */
+	{ 0x2409, "BCM4356A3"	},	/* 001.004.009 */
 	{ 0x220e, "BCM20702A1"  },	/* 001.002.014 */
 	{ 0x420d, "BCM4349B1"	},	/* 002.002.013 */
 	{ 0x420e, "BCM4349B1"	},	/* 002.002.014 */
-- 
2.53.0

