Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874218;
	b=lUs6jSHITmI03VE853lDtvZMhYSvcoaRf8UXXWtxC6Rf6IMgXTQXVmk0ysRB2wzS4M0J
	 /HTCCeuM8F4ITNfqK2z6wpEtnWvCYTPYJUWNt8J6OHTNA1aLT7J4pIwen24/nTrMSlvaN
	 BKijvy0ZsRkzTt55JgAIfbZnvxWLg6Tnak0Wl9Y726S48FwUwiqvs/AE6jNuJodo2LiVr
	 xQHzLWfmCkjO62mR41yvlZZsCT8pt0bGz3iI87ZQ0jTx5/HWylturGtVjXog7A6mBjQpw
	 tATl63scZlZ1aTIdA3SWrPwNW/T757toVtjLsKryrnn0PyrLL00ZA9hx1KZVf3WaHIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=/2H6Syl/kLymkdG+Ed3yCVcESj21/DTwwruY6iz05U8=;
	b=XBFE5VFc5UDlmS8vuaz3dWgbR0qLDOcTBt1t6MIXFLTyt0jxTpLUtqCI8cq47lBcpHaA
	 QxwLaooP6aHMaUEpMC2tKvtCBMzkezZ6p5uzsKsJpryYOpqTK/formwBOUZGjZ+AWaoRX
	 Gu+G52y34PYcpGzra8zQNH78DCPWFleuxzkPoN+vMnuBXGiYscO3tq9nfu4Fqe4r4vb/E
	 1JtfT72FlrsqW6ZmBBIss2xX3bmxRGRdTfuuIRSaBNWnvcqP+ocYDq5zdPZj8jY0/ruyD
	 t76g09NswugQRNt+2FG1JkwWsR1wGoHfQKfZBJQ8cKj0QWv8303assxq4QWIraw16LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fSRnq/1M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA28E6079606;
	Mon, 21 Dec 2026 17:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSRnq/1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902DC1F000D9;
	Mon, 21 Dec 2026 17:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874218;
	bh=/2H6Syl/kLymkdG+Ed3yCVcESj21/DTwwruY6iz05U8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fSRnq/1MOxJdy9X98cvRoZi71iflV0CRU7mEIc1Zt+v6y4b6qeBWoR+mq54RbJwzu
	 RJqoOYXkVFK9l7AerblY8AHmmQ80GW755P9cVffHmQFMPVp9WLPFdEBeP8CA4t9inC
	 KpGVKkXCGtyEa7yAoLcO/naDjLBFwlnilwKpNcr7zXUB7mgR5ITkKzwGx6y0Kuo7WY
	 d2DdboKU/n5JlBuG1Ab8YeEyBB9LsdiedYE6mJPBsQntahNYw2F/zXgMNjrqX+FqNB
	 PDONg9L+vZX7YaynxnjbSvZIcmSVd29RpzNOvKxOrU3qNeM/cn9pvJRDboS4xmasig
	 xaNo9F6asvRcA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ilya Pavlukhin <i.pavluhin@ya.ru>,
	"Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ACPI: scan: Add CLSA0102 to the serial bus ignore list
Date: Mon, 21 Dec 2026 11:57:40 -0500
Message-ID: <20261221171316.1184659-545-sashal@kernel.org>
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

From: Ilya Pavlukhin <i.pavluhin@ya.ru>

[ Upstream commit e4f960371ffdc387b0b559143f09357af342dcdc ]

The Lenovo Yoga Slim 7 Carbon 14ACN6 (82L0) describes the two CS35L41
amplifiers of its bass speakers as a single ACPI node, HID CLSA0102,
with two I2cSerialBusV2 resources (0x40 and 0x41), like CLSA0100 and
CLSA0101 on the Legion 7. Skip the default I2C enumeration so that
serial-multi-instantiate can create a client for each amplifier.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=215632
Assisted-by: Claude Opus 5
Signed-off-by: Ilya Pavlukhin <i.pavluhin@ya.ru>
Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20260920092808.17234-2-i.pavluhin@ya.ru
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I've finished the review. The answer for 7.3.6 is YES, as long as the
other three patches of the series go in with it.

## Summary

**Tree:** `git describe HEAD` = v7.3.6, and `make kernelversion` =
7.3.6.

**What it is:** Patch 1 of a 4-patch series that makes the bass speakers
work on the Lenovo Yoga Slim 7 Carbon 14ACN6 (82L0). Right now only the
tweeters play on that laptop (bugzilla 215632). The firmware puts both
CS35L41 amplifiers into one ACPI node, HID CLSA0102, with two I2C
resources. That is the same layout as CLSA0100/CLSA0101 on the Legion 7.
This patch adds CLSA0102 to `ignore_serial_bus_ids`, so the ACPI core no
longer creates a single default I2C client for the node and serial-
multi-instantiate can create one client per amplifier.

**This patch does nothing useful by itself.** The bass speakers only
work once all four patches are in:
- `e4f960371ffdc` ACPI: scan: Add CLSA0102 to the serial bus ignore list
  (this one, +1)
- `5a0f971766c27` platform/x86: serial-multi-instantiate: Add CLSA0102
  (+1)
- `7cd9f9f4e1f5f` ALSA: hda: cs35l41: Add support for CLSA0102 (+31)
- `2afb053cf1e92` ALSA: hda/realtek: Add quirk for Lenovo Yoga Slim 7
  Carbon 14ACN6 (+28)

Applied alone it is harmless. Today nothing binds the default
`i2c-CLSA0102:00` client, because `cs35l41_hda_i2c`'s ACPI table in
7.3.6 has no CLSA0102. With only this patch, a platform device appears
instead, and nothing binds that either. No other machine is affected.

## Phase walkthrough

**Phase 1: commit message**
- Record: subsystem `ACPI: scan`; verb "Add"; it adds a HID to the
  serial-bus ignore list.
- Record: tags are Link: bugzilla 215632, Assisted-by: Claude Opus 5,
  the author's SoB, Acked-by Rafael J. Wysocki (ACPI maintainer),
  Takashi Iwai's SoB (sound maintainer, who merged the series), and
  Link: patch.msgid. There is no Reported-by, Tested-by, Fixes: or Cc:
  stable.
- Record: the bug is that the bass speakers are silent because the ACPI
  node is wrongly enumerated as a single I2C client. No version is
  named; the hardware simply has no support yet.
- Record: this is not a hidden bug fix. It is a hardware ID/quirk
  addition, which is an exception category for stable.

**Phase 2: diff**
- Record: one file, +1 line, in the `ignore_serial_bus_ids[]` table of
  `acpi_device_enumeration_by_parent()`.
- Record: before, `acpi_device_enumeration_by_parent()` returns true for
  CLSA0102 and the I2C core makes one client from the first resource.
  After, it returns false, a platform device is created, and serial-
  multi-instantiate can bind to it.
- Record: category (h), hardware ID/quirk table entry. The change is
  obviously correct and identical in form to the CLSA0100/0101 entries
  next to it. Regression risk is close to zero because only this one HID
  is affected.

**Phase 3: git history**
- Record: blame shows the CLSA0100 entry came from `d9c01c530cc5e`
  (2022) and CLSA0101 from `87eb04bb87fbd` (2022), so this table has
  carried CLSA entries for years.
- Record: there is no Fixes: tag to follow.
- Record: the series is 4 patches (b4 found a 0/4 cover letter plus 1/4
  to 4/4), all merged for v7.4-rc1. `git describe --contains` puts this
  one at `v7.4-rc1~103^2~36^2~189`.
- Record: the author is an outside contributor with no other commits in
  these files.
- Record: none of the four patches needs anything missing from 7.3.6.
  `git apply --check` passes for all four, and patch 4 only shifts by
  line offsets. Every symbol they use exists in this tree:
  `CS35L41_EXT_BOOST`, `CS35l41_VSPK_SWITCH`, `CS35L41_INTERRUPT`,
  `comp_generic_fixup`, `HDA_CODEC_QUIRK`, and
  `snd_hda_override_conn_list`. Searching mainline found no follow-up
  fix that cites any of the four.

**Phase 4: mailing list**
- Record: `b4 dig` found one revision only, v1 [PATCH 1/4] at
  https://patch.msgid.link/20260920092808.17234-2-i.pavluhin@ya.ru.
- Record: Rafael acked this patch, objecting only to the Assisted-by
  line ("Come on."). Takashi asked Cirrus to confirm before taking the
  series. Stefan Binding (Cirrus) replied "Looks all OK to me" and said
  he would send firmware to linux-firmware. Takashi then applied it.
- Record: the cover letter says it was tested on the real laptop (BIOS
  H5CN42WW) with all four speakers playing. Without the tuned DSP
  firmware, the driver falls back to the default spk-prot firmware.
- Record: there were no NAKs and no stable nomination. I did not search
  the stable list separately, and I did not fetch the bugzilla page.

**Phase 5: code impact**
- Record: `acpi_device_enumeration_by_parent()` has one caller,
  `scan.c:1829`, at ACPI device scan time. The new entry only matters
  when firmware exposes HID CLSA0102.
- Record: the same pattern already exists for CLSA0100/0101 and CSC355x
  in scan.c, serial-multi-instantiate, and the cs35l41 property table.

**Phase 6: local tree**
- Record: the ignore list, the serial-multi-instantiate table, the
  CLSA010x handling in `cs35l41_hda_i2c`, and the cs35l41 property table
  all exist in 7.3.6.
- Record: there is a lot of unrelated churn in scan.c between 7.3.6 and
  mainline, but none of it touches this table, and the patch applies
  cleanly.
- Record: no CLSA0102 support exists in this tree yet.

**Phase 7: subsystem**
- Record: ACPI device enumeration (core code), but the change only
  affects one laptop model. Peripheral impact.

**Phase 8: risk and benefit**
- Record: only owners of the Yoga Slim 7 Carbon 14ACN6 are affected. The
  trigger is boot-time enumeration on that machine.
- Record: the current failure is that two of four speakers are silent, a
  real but non-crash hardware problem. Medium severity.
- Record: benefit is moderate (working audio on a shipping laptop). Risk
  is very low: all four patches are HID-gated or codec-SSID-gated, 61
  lines in total.

**Phase 9: synthesis**
- For: it is a device ID/quirk addition to existing drivers, a one-line
  table entry, acked by the ACPI maintainer, checked by Cirrus, merged
  by the sound maintainer, tested on real hardware, and the whole series
  applies cleanly to 7.3.6.
- Against: it is useless without patches 2 to 4. It also carries no
  stable tag, which is expected for this kind of review.
- Stable rules:
  1. Obviously correct and tested: PASS.
  2. Fixes a real problem users hit: PASS (silent speakers).
  3. Important issue: PASS, under the hardware enablement/quirk
     exception.
  4. Small and contained: PASS (+1 here, +61 for the series).
  5. No new features or APIs: PASS (HID entry only).
  6. Applies to the local tree: PASS.
- Exception category: device ID / hardware quirk.

**Decision:** backport it, but only as the full series. It must be
queued together with `5a0f971766c27`, `7cd9f9f4e1f5f` and
`2afb053cf1e92`. On its own this entry changes nothing a user can see.

## Verification
- [Phase 1] Read the commit message and tags with `git show
  e4f960371ffdc`.
- [Phase 2] Diff is +1 line in `ignore_serial_bus_ids[]`; read
  `scan.c:1740-1800` in this tree.
- [Phase 3] Blamed the table: CLSA0100 from `d9c01c530cc5e`, CLSA0101
  from `87eb04bb87fbd`, both 2022.
- [Phase 3] `git log origin/master --grep=CLSA0102` found the 4-patch
  series; the realtek patch `2afb053cf1e92` was found by author name.
- [Phase 3] `git apply --check` passes for all 4 patches on v7.3.6;
  patch 4 applies with offsets only.
- [Phase 3] Confirmed with `git grep` that `CS35L41_EXT_BOOST`,
  `CS35l41_VSPK_SWITCH`, `CS35L41_INTERRUPT`, `comp_generic_fixup`,
  `HDA_CODEC_QUIRK` and `snd_hda_override_conn_list` exist in HEAD.
- [Phase 3] Searched `e4f960371ffdc..origin/master` for follow-up fixes:
  none.
- [Phase 4] `b4 dig -a` showed a single v1 4-patch series. `b4 dig -m`
  thread: Rafael's ack on 1/4, Takashi asked Cirrus, Stefan Binding said
  "Looks all OK", no NAKs, no stable nomination.
- [Phase 5] `acpi_device_enumeration_by_parent()` has one caller,
  `scan.c:1829`.
- [Phase 6] `git describe HEAD` = v7.3.6. CLSA0100/0101 entries exist in
  scan.c, serial-multi-instantiate, cs35l41_hda_i2c and
  cs35l41_hda_property; CLSA0102 does not.
- [Phase 6] Stable has partly taken the sibling CLSA0101 enablement
  before: `stable/linux-5.19.y` carries `0f31a350fd9a7`, the `[ Upstream
  commit 88392a0dd0ab ]` serial-multi-instantiate part.
- UNVERIFIED: I did not compile the 4-patch series on 7.3.6. Clean apply
  plus all symbols present makes a build failure unlikely, but it was
  not tested.
- UNVERIFIED: I did not read the bugzilla 215632 page or search the
  stable list for this specific series.

**YES**

 drivers/acpi/scan.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index ba2f03854591f..189c8b253435f 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -1832,6 +1832,7 @@ static bool acpi_device_enumeration_by_parent(struct acpi_device *device)
 		/* Non-conforming _HID for Cirrus Logic already released */
 		{"CLSA0100", },
 		{"CLSA0101", },
+		{"CLSA0102", },
 	/*
 	 * Some ACPI devs contain SerialBus resources even though they are not
 	 * attached to a serial bus at all.
-- 
2.53.0

