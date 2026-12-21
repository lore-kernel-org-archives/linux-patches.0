Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873342;
	b=00EhW1Von0QGzWLAIwX3yQ1GbHdQFRfBoxXtrZ982YK86Np9u9cqtgwAbCz+IJHl7j0h
	 HZSu1/ED176ElilUiEJQchi2R9LSx5yPBQvdzYnQeB5cTWNqi9FG8zeNgEwDHCG1vrDz7
	 NHhQGdiloYpMxTSbn3EMBd9LYo3dfNxtRiF9FEFzpnVvnA9DCzhH08WzGtGb+DpYmxpKu
	 yj+Inqp3ePB98PQXnxukDzUn4Rkh3usqe4Eq7kOJjK+jyVj/lCEjyYelUQQ1hmzHno0/4
	 yvIcUc6zGrGjj1EUq3Yrp2xtt40xXxxWXZ/7hTTdi9Ps/O/wcV7PK38g0E2wEUduS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Igfb91e6TwSvsFAd4YMFSEIDC8HT+HJfjXnrnOll/3Q=;
	b=bvHWiPv+od/4CvZCQBSyi4YOgrSTgTKitZeOLD/QGdpyDyEnVu0RmaDbqiazXHFm+bNT
	 jdHxleHQDD7MBuV/KBDkvZPxZvKvhb/E7xDL20kzCip06/2+wcLbgbJEFx5HybfdFbR6c
	 KIlh9dpGa8GzisDVUV7tEOdn4g7empRbrQ9Kmu4aOJmMCi6Mz4misozTj3XzARM3lFnpP
	 hi+ZREe/15aTESDmikXAwLaueFBN84q5rx665G2Cj2bWkt6uCMHLwkD9WjQZdwPNIT1Zj
	 Pgy1R+QOtxTWkGtCAAldvs6i9J9ae3SlILi3NbPKCbWpcCBf6PYOOBu3kOgw+uwZ6mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSH68s4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E728C60A261A;
	Mon, 21 Dec 2026 17:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSH68s4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83FB1F000E7;
	Mon, 21 Dec 2026 17:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873341;
	bh=Igfb91e6TwSvsFAd4YMFSEIDC8HT+HJfjXnrnOll/3Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LSH68s4HuVRf5GReDTgzqQRNE2UawNdEC/Q6aN8NREKEY7jSRclK5W5oEERAWz16x
	 3OKHdkH9Ng2cdhxmnw0ADixrv7kv+fABksxB6vz9egKtBGaAYpphdOxdF2yl882y4W
	 BLi6PEnid0W9Wuhaqyl1Chg0kWJ7N2LZfsprm7yzJwQjSM/1WDCxsfGV1nJARe4OC+
	 sh4JDiK0AG8z5GFFSApbu8Q1ueTiLVVXYWJtXVX1/x9CKG10JPsB+WlWEG4kLYC9kT
	 G8UQv4lpdAETNYTM9a2CFJhgMbvStF4Gqw3dWsWFPfea35ZkPMeVZQexe4dAZ4BMdl
	 dLdkwMIIfpGRg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: amd: yc: Add DMI quirk for Acer Nitro AN515-46
Date: Mon, 21 Dec 2026 11:49:54 -0500
Message-ID: <20261221171316.1184659-79-sashal@kernel.org>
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

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit 874d50f9be871d1ded0452d3807b04484e7745a6 ]

Add a DMI match entry so the ACP6x sound card is selected on the
Acer Nitro AN515-46.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222239
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261110025236.206625-1-zhangheng@kylinos.cn
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Acer Nitro AN515-46 quirk should be backported to this 7.3.6 tree.
The Yellow Carp ACP6x machine driver is already here, the laptop's ACPI
does not enable the digital mic, and one DMI table entry turns it on.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ASoC: amd: yc] [Add] [DMI quirk so the ACP6x card
is selected on the Acer Nitro AN515-46].

**Step 1.2:** Record:
- Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222239
- Link:
  https://patch.msgid.link/20261110025236.206625-1-zhangheng@kylinos.cn
- Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
- Signed-off-by: Mark Brown <broonie@kernel.org>
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, or Acked-by on the
  upstream commit `874d50f9be871d1ded0452d3807b04484e7745a6`
- Upstream author date 2026-11-10, committed by Mark Brown 2026-11-30

**Step 1.3:** Record: The internal ACP6x DMIC is not created on the Acer
Nitro AN515-46, so capture falls back to the muffled ALC287 analog mic.
The author states the fix is a DMI match that selects `acp6x_card`. Bug
222239 was filed against 7.2.15-300.fc45 on an AN515-46 (Ryzen 7 6800H,
AMD ACP `[1022:15e2]` rev 60) with `product_name=Nitro AN515-46`,
`board_vendor=RB`, `board_name=Jimny_RBH`. Zhang Heng wrote that the
acpidump shows this machine needs the quirk.

**Step 1.4:** Record: This is not a hidden bug fix. It is an explicit
hardware-quirk addition.

## Phase 2: Diff analysis

**Step 2.1:** Record: `sound/soc/amd/yc/acp6x-mach.c`, +7/−0. One new
element in `yc_acp_quirk_table`. Single-file, surgical.

**Step 2.2:** Record: Before, `dmi_first_match()` skips this laptop and
`acp6x_probe()` returns `-ENODEV` when ACPI also does not set the card.
After, board vendor `RB` plus product name `Nitro AN515-46` sets driver
data to `&acp6x_card`, and the probe registers the DMIC card. Normal
probe path only; other machines are unchanged.

**Step 2.3:** Record: Hardware quirk. `DMI_MATCH` is a substring match
(`strstr` in `dmi_matches()`). The pair matches the reporter's DMI
strings and follows the existing `RB` + `Nitro ANV15-41` / `Nitro
AN17-41` entries. Those product names do not overlap `Nitro AN515-46`.

**Step 2.4:** Record: Obviously correct and minimal. A non-match leaves
the bug in place; it does not change other laptops. No new API, lock, or
data structure. The bugzilla draft matched `DMI_PRODUCT_NAME` against
`Jimny_RBH` (that is the board name). The committed patch uses `Nitro
AN515-46`, which is the product name the reporter published.

## Phase 3: Git history

**Step 3.1:** Record: The machine driver dates to `fa991481b8b22`
(2021-10-18, "ASoC: amd: add YC machine driver using dmic"), which is in
`v7.3.6`. The surrounding Swift SFA16-41 and IRBIS 15NBC1011 entries are
in `v7.3.6` at the insertion point. `git blame` attributes the new entry
to `3c3bb5b9f99cc` (Zhang Heng, 2026-11-10).

**Step 3.2:** Record: No Fixes: tag. Nothing to follow.

**Step 3.3:** Record: The file is a long series of one-entry DMI quirks.
This patch is standalone, not "patch X/Y". The same author also wrote
`c1418abd81f5a` ("Fall back to DMI quirk table when `_WOV` returns 0").
That change is not in the `v7.3.6` tag. It is not required for this
laptop (Phase 5).

**Step 3.4:** Record: Zhang Heng is a regular contributor of `yc` DMI
quirks. Mark Brown, the ASoC maintainer, applied the patch.

**Step 3.5:** Record: The patch only needs `yc_acp_quirk_table`,
`acp6x_card`, and the existing `check_dmi_entry` path. All three are in
`v7.3.6`. It applies at the Swift SFA16-41 / IRBIS boundary with no
context drift.

## Phase 4: Mailing list and bug report

**Step 4.1:** Record: `b4 dig` found a single v1,
https://patch.msgid.link/20261110025236.206625-1-zhangheng@kylinos.cn.
The saved thread has the submission and Mark Brown's apply message only.
He applied it to `broonie/sound.git for-7.4` as commit `874d50f9be87`.
No NAK, no requested changes, no stable nomination in the thread.

**Step 4.2:** Record: Recipients were Mark Brown, `linux-
sound@vger.kernel.org`, and `linux-kernel@vger.kernel.org`.

**Step 4.3:** Record: Bug 222239, status NEW, importance P3, one
reporter (AstomKhan, 2026-11-06). Modules `snd_acp6x_pdm_dma`,
`snd_soc_dmic`, and `snd_soc_acp6x_mach` load with use count 0; `arecord
-l` shows only ALC287 analog. Zhang's 2026-11-10 comment says the
attached acpidump confirms a DMI entry is required. No user Tested-by
after the final strings.

**Step 4.4:** Record: Not part of a multi-patch series.

**Step 4.5:** Record: No stable-list discussion in the thread. Lore web
fetch returned 403; the mbox from `b4 dig -m` is the discussion that was
available.

## Phase 5: Code semantics

**Step 5.1:** Record: `yc_acp_quirk_table` only. The probe that consumes
it is `acp6x_probe()`.

**Step 5.2:** Record: `yc_acp_quirk_table` is used only from
`acp6x_probe()` via `dmi_first_match()`. `acp6x_probe()` is the probe of
platform device `acp_yc_mach`, registered from `snd_acp6x_probe()` in
`sound/soc/amd/yc/pci-acp6x.c` when the PCI revision is 0x60, 0x6f, or
0x62 and the pin config selects PDM mode. The bug report's device is rev
60, which this PCI probe accepts. This runs at device enumeration on
boot.

**Step 5.3:** Record: On match, the probe sets platform driver data to
`&acp6x_card` and calls `devm_snd_soc_register_card()`.

**Step 5.4:** Record: Reachable on this laptop whenever the ACP6x PCI
driver binds. The acpidump shows why the quirk is the path that works:

- `\_SB.PCI0.GP17.ACP._WOV` exists and returns `\F5WV`.
- `\F5WV` is a `Name` initialized to `0x01` in `ssdt5` and is not
  written by any other table, so `_WOV` returns 1.
- `AcpDmicConnected` does not appear in any extracted table, so
  `is_dmic_enable` stays false.

In `v7.3.6`, a successful non-zero `_WOV` does not return early. With
`AcpDmicConnected` absent, the probe falls through to the DMI table and
returns `-ENODEV` when nothing matches. This entry is what makes `card`
non-NULL. The separate `_WOV == 0` fallback is a different path; this
machine's `_WOV` returns 1.

**Step 5.5:** Record: `v7.3.6` already has the same shape of entry for
`RB` / `Nitro ANV15-41` and `RB` / `Nitro AN17-41`. No existing string
matches `Nitro AN515-46`.

## Phase 6: This tree

**Step 6.1:** Record: Local tree is `v7.3.6-9106-gd1461b6bd0c5b`,
Makefile `7.3.6`. `sound/soc/amd/yc/acp6x-mach.c` and `acp6x_probe()`
exist in tag `v7.3.6`. `git merge-base --is-ancestor
874d50f9be871d1ded0452d3807b04484e7745a6 v7.3.6` is false, and `v7.3.6`
has no `Nitro AN515-46` entry. The bug is present on this baseline. The
reporter hit it on 7.2.15, which uses the same probe logic.

**Step 6.2:** Record: Clean apply. The pre- and post-context lines
(Swift SFA16-41, then IRBIS 15NBC1011) are unchanged in `v7.3.6`.

**Step 6.3:** Record: No other commit in `v7.3.6` adds this product.
`git log --grep='Nitro AN515-46' -- sound/soc/amd/yc/acp6x-mach.c` shows
only this change.

## Phase 7: Subsystem

**Step 7.1:** Record: `sound/soc/amd` machine driver. Driver-specific.
Importance is the laptop's internal microphone, not a core kernel path.

**Step 7.2:** Record: The quirk table is actively extended; `v7.3.6`
already carries many equivalent entries, and the driver itself has been
in-tree since 2021. `CONFIG_SND_SOC_AMD_YC_MACH` depends on
`SND_SOC_AMD_ACP6x` and `ACPI` (`X86 && PCI`). Fedora's 7.2 kernel built
it.

## Phase 8: Impact and risk

**Step 8.1:** Record: Users of the Acer Nitro AN515-46 (board vendor
`RB`). Every other machine keeps its current behavior.

**Step 8.2:** Record: Trigger is boot-time probe on that DMI identity.
Not an unprivileged syscall attack. The reporter's machine hits it on
every boot: DMIC card absent, only the analog mic is listed.

**Step 8.3:** Record: Missing internal digital microphone. Severity
MEDIUM (broken audio function on that laptop; the analog mic still
enumerates). No oops, leak, or corruption. This is the hardware-quirk
exception: a one-entry workaround so existing driver code binds to
broken/incomplete BIOS data.

**Step 8.4:** Record: Benefit is a working DMIC for this laptop, which
is what bug 222239 asks for. Risk is very low: seven lines, data only,
same pattern as quirks already in this file. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: real user bug with DMI strings and an acpidump;
`_WOV` returns 1 and `AcpDmicConnected` is absent, so the DMI table is
the enabling path in `v7.3.6`; strings match the report; identical to
quirks already shipped in this driver; maintainer applied it; tiny and
machine-specific.

Against: no runtime Tested-by from the reporter, and the failure is a
missing mic rather than a crash. The draft bugzilla patch used the board
name in the product field; the committed patch uses the product name the
reporter gave.

Unresolved: none that affect the verdict. The acpidump return value of
`_WOV` was checked directly.

**Step 9.2:**
1. Obviously correct and tested? PASS. Table entry matches reported DMI;
   maintainer applied it; acpidump confirms the probe reaches the table.
   No separate runtime Tested-by.
2. Fixes a real bug that affects users? PASS. Bug 222239, internal DMIC
   not created.
3. Important issue? PASS as a hardware quirk for non-functional onboard
   audio. Failure severity itself is MEDIUM.
4. Small and contained? PASS. +7 lines, one file.
5. No new features or APIs? PASS. Existing card, new match only.
6. Can apply to this tree? PASS. Context is present in `v7.3.6` and the
   dependency path does not need the `_WOV == 0` fallback.

**Step 9.3:** Record: Hardware quirk / workaround for an existing
driver. That category is stable material.

**Step 9.4:** Backport it. Owners of this Nitro lose the internal
digital mic on 7.3.6, the fix is the same seven-line DMI pattern this
file already uses, and the ACPI tables show the quirk is sufficient on
this baseline.

Verification:
- [Phase 1] Upstream `874d50f9be87`: subject, Closes bug 222239, SOBs
  from Zhang Heng and Mark Brown; no Fixes/Reported-by/Tested-by
- [Phase 2] Diff is +7 in `yc_acp_quirk_table`: `DMI_BOARD_VENDOR "RB"`
  and `DMI_PRODUCT_NAME "Nitro AN515-46"`
- [Phase 2] `dmi_matches()` in `drivers/firmware/dmi_scan.c` uses
  `strstr` unless `exact_match` is set
- [Phase 3] Driver introduced by `fa991481b8b22` (2021-10-18), ancestor
  of `v7.3.6`; insertion context Swift SFA16-41 / 15NBC1011 present in
  `v7.3.6`
- [Phase 3] `c1418abd81f5a` / upstream `cadc502ad7ec` (`_WOV == 0`
  fallback) is not an ancestor of `v7.3.6`
- [Phase 4] `b4 dig -c 874d50f9be87`: single v1; `b4 dig -w`: Brown,
  linux-sound, linux-kernel; mbox contains only the patch and Brown's
  for-7.4 apply
- [Phase 4] Bugzilla 222239: reporter on 7.2.15, DMI strings as cited,
  Zhang confirmed from acpidump; attachment 311416 used product name
  `Jimny_RBH`; committed patch uses `Nitro AN515-46`
- [Phase 5] `acp6x_probe()` calls `dmi_first_match(yc_acp_quirk_table)`;
  `snd_acp6x_probe()` accepts PCI rev 0x60 and registers `acp_yc_mach`
- [Phase 5] `v7.3.6` probe returns `-ENODEV` only when `_WOV` evaluates
  successfully and is 0; otherwise it reaches the DMI table
- [Phase 5] acpidump from attachment 311420, `iasl -d ssdt5.dat`: `_WOV`
  returns `\F5WV`; `Name (F5WV, 0x01)`; `F5WV` occurs only in
  `ssdt5.dat`; no `AcpDmicConnected` in any extracted table
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`; Makefile
  VERSION/PATCHLEVEL/SUBLEVEL = 7.3.6; quirk ancestor check against
  `v7.3.6` failed; `git grep Nitro AN515-46 v7.3.6` found nothing
- [Phase 6] `v7.3.6` already has `RB` / `Nitro ANV15-41` and `RB` /
  `Nitro AN17-41`
- [Phase 7] `CONFIG_SND_SOC_AMD_YC_MACH` depends on `SND_SOC_AMD_ACP6x
  && ACPI`
- [Phase 8] Failure mode is a missing DMIC card on one laptop model,
  triggered at probe

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 5325ecd0515db..2d5772370aaa2 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -682,6 +682,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFA16-41"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN515-46"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

