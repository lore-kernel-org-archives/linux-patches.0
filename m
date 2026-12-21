Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875348;
	b=U74/4L0+zz3A5WEQtTkW0y5bXBZgdmZtY721ougUoZPYB9EnB0PYJcRB8IQLoU7Vx/4Q
	 fpzVM0UFK5J158EpDVsgemeT+1c9pNj7EnOzFLEMMeVpy6Q4tPILTLU0JKa46Uwh3iGcY
	 BvubwK6dyh0WwmbE2Db4OW/7c8krMU2OrA19oejqElWFJzsZyVslo9CfHsV+nLuXQB27v
	 q4v5mOOZNi+hf7NxoYO+IsCv1Yiu2gVK44tNeysdhRvjoMImozQk6sW08VWOAZIC018nl
	 KwgKz7Ysah/ajJ/9Ua0JY2uk0rlUYBnWjFfIevMnh2oHQEHEeIfADQc6YSjI/QsZLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3vsBgKJOJdXKWoQuQi8nom6x/RIeMnkRtCeS8qv53Gw=;
	b=s9gC0j8q55F4q9HOu6L8bRQJu/a4bXy6R7s9iFatIRmq76K9OYgQyPGIQu4vrs4OZy4P
	 9C2umKpZXpAdo5/fyhcvBeI4dha7Xdjbs9RAy15p/ksirMM4M/LkKInYb3XCRCOvLVGxs
	 WJ8fp42vBPCBxvRKNk5AVkSgI9ENkoXZ4q4QBzTOboH1FM8nG3wRcq9BcHk/itMH9bhUo
	 /4xNSoJM+ESYUOWQuvXpk1CIa6KQqCGir2cXaIoexfoMtHN4qzo+EmjEpTekImsQw9P5C
	 t5Ip25Fwe+mHA/kiHkL8F97lFsd7CnYHBee3SW03QXbHRWPUjK9RLeX51FQqYQGoIjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaJZIaqa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FD9608DFC6;
	Mon, 21 Dec 2026 17:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaJZIaqa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6EB61F00ACA;
	Mon, 21 Dec 2026 17:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875347;
	bh=3vsBgKJOJdXKWoQuQi8nom6x/RIeMnkRtCeS8qv53Gw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LaJZIaqai2baOTRRUTCiBdQp3uydCXNRThXAnnX2EnG+nZ+zOz/7Y+AUxKADPjMib
	 7S16PMIhnk6JYcH4ncw3jRkUby0/HwF1KT+1OFSEiqFdZdgbEYVxxEesAM2aSo8fIq
	 jriiTIAFtXtXuUpIX5kARIBkhg/5tF+zzsrOuBniYooJ2ZNnh/mQOJ2jp8rw4s4jjP
	 BdpVl7Kk788YMNw5bnYpOl/TvlAKFWZDpkxkExv8W2sN1ioXaOFwhnr+uo8LyLSmGU
	 qdB/9qi6XOMgWF91qUtFOvbFsbCZ50zDp2S8iRG61eMnP7H1GObEXik4iafPX3xZKe
	 wOn6x+Av2VwfQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Clark Wallace <clark.wallace@me.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P
Date: Mon, 21 Dec 2026 12:08:06 -0500
Message-ID: <20261221171316.1184659-1171-sashal@kernel.org>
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

From: Clark Wallace <clark.wallace@me.com>

[ Upstream commit 13ad872349939d516e1ffd3d7d81ff7fb6b9b91e ]

The Acer Aspire Go 14 AG14-21P has its internal microphone connected to
the ACP as a digital microphone, but the BIOS does not advertise it via
the AcpDmicConnected ACPI property, so the acp6x machine driver does not
register a card and the internal microphone is missing.

Add a DMI quirk for it, like the existing entry for the Aspire AG14-22P.

Tested on an AG14-21P (board Dove_MDU, BIOS V1.04) with the v7.3.4
driver plus this entry: the acp6x card registers and the internal
microphone records speech on both channels.

The quirk entry and this changelog were prepared with an AI coding
assistant (Claude). I reviewed the change and tested it on the hardware.

Signed-off-by: Clark Wallace <clark.wallace@me.com>
Link: https://patch.msgid.link/20261214234318.9483-1-clark.wallace@me.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Acer Aspire AG14-21P internal microphone stays disabled on this
7.3.6 tree because the ACP6x machine driver never registers a card when
the BIOS omits `AcpDmicConnected`. Adding the existing-style DMI quirk
fixes that, and the same seven-line change applies cleanly here.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [ASoC: amd: yc] [Add] [DMI quirk so the Acer
Aspire AG14-21P internal digital mic is registered by the existing acp6x
machine driver].

**Step 1.2.** Record: No `Fixes:` tag (expected for this review). No
`Reported-by:`, `Tested-by`, `Reviewed-by`, or `Acked-by`. `Link:
https://patch.msgid.link/20261214234318.9483-1-clark.wallace@me.com`.
`Signed-off-by: Clark Wallace <clark.wallace@me.com>` and `Signed-off-
by: Mark Brown <broonie@kernel.org>`. No `Cc: stable`. The author states
they tested the entry on the hardware. The pipeline `Signed-off-by:
Sasha Levin` and `[ Upstream commit
13ad872349939d516e1ffd3d7d81ff7fb6b9b91e ]` markers were ignored as
selection evidence. The upstream object itself is real: committed by
Mark Brown on 2026-12-15.

**Step 1.3.** Record: On the Aspire Go 14 AG14-21P the internal mic is
wired to the ACP as a DMIC, but the BIOS does not publish
`AcpDmicConnected`, so `acp6x` does not register a card and the mic is
absent. The fix copies the existing Aspire AG14-22P quirk. Tested on
board Dove_MDU, BIOS V1.04, with the v7.3.4 driver plus this entry: the
acp6x card registers and both channels record speech. Root cause given
by the author is a missing DMI match for a BIOS that does not advertise
the mic.

**Step 1.4.** Record: This is a hardware quirk, not a disguised cleanup.
The subject and body both describe a missing microphone and add one DMI
match.

## Phase 2: Diff analysis

**Step 2.1.** Record: `sound/soc/amd/yc/acp6x-mach.c`, +7/−0. One new
element in `yc_acp_quirk_table`. Single-file, surgical.

**Step 2.2.** Record: Before, the table matched Acer `Aspire AG14-22P`
and then other products, with no AG14-21P entry. After, an entry for
vendor `Acer` and product `Aspire AG14-21P` sets `driver_data` to the
existing `acp6x_card`. Affected path is `acp6x_probe()` on that machine
only.

**Step 2.3.** Record: Hardware workaround. `acp6x_probe()` sets the card
from `AcpDmicConnected` and otherwise uses
`dmi_first_match(yc_acp_quirk_table)`. With no match and no ACPI
property, `platform_get_drvdata()` is NULL and probe returns `-ENODEV`,
so no sound card is registered. The new entry makes that match return
`&acp6x_card`. `DMI_MATCH` is a substring match (`strstr` in
`dmi_matches()`); `Aspire AG14-21P` does not match `Aspire AG14-22P`.

**Step 2.4.** Record: Obviously correct and minimal. It uses the same
`driver_data` and match style as the AG14-22P entry already in this
tree. Regression risk is limited to machines whose DMI vendor is Acer
and whose product string contains `Aspire AG14-21P`. A wrong string
would leave the mic missing; it would not change other machines. No new
API, lock, or card structure.

## Phase 3: Git history

**Step 3.1.** Record: `yc_acp_quirk_table` was introduced by
`fa991481b8b22a` (2021-10-18, "ASoC: amd: add YC machine driver using
dmic"), which is an ancestor of `v7.3.6`. The AG14-22P entry was added
by `a9df7939a2c5e3` (2026-07-23) and is also an ancestor of `v7.3.6`.
The missing AG14-21P match is a hole in that long-standing table.

**Step 3.2.** Record: No `Fixes:` tag. The analogous bug is the BIOS not
advertising the mic; the mechanism the quirk plugs into has been in this
driver since 2021.

**Step 3.3.** Record: Recent history of this file is a long series of
independent DMI entries (HP, MSI, Lenovo, Xiaomi, Acer Extensa,
AG14-22P). This commit is standalone, not "patch X/Y". The Extensa
215-23 entry sits next to it only in later context; it is not a
prerequisite. `patch --dry-run` of upstream `13ad87234993` applies
cleanly onto the `v7.3.6` file.

**Step 3.4.** Record: Clark Wallace has this one change under
`sound/soc/amd/`. Mark Brown, the ASoC maintainer, committed it
upstream. Vijendar Mukunda is the driver author and was on the original
patch.

**Step 3.5.** Record: No prerequisite commit. `acp6x_card`,
`yc_acp_quirk_table`, and the DMI check in `acp6x_probe()` are in
`v7.3.6`. On `v7.3.6`, a successful `_WOV` evaluation that returns 0
still returns `-ENODEV` before the DMI table (`c1418abd81f5a`, the `_WOV
== 0` fallback, is not in `v7.3.6`). The author tested this exact entry
on the v7.3.4 driver and the card registered, so this laptop reaches the
DMI table with the 7.3.y probe. The later `_WOV` fallback is not
required for this machine.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig` found a single revision:
https://patch.msgid.link/20261214234318.9483-1-clark.wallace@me.com
(2026-12-14). The saved thread has two messages: the submission, and
Mark Brown's apply reply (2026-12-15) to `for-7.4` as commit
`13ad87234993`. No NAK, no requested changes, no reviewer `Cc: stable`.

**Step 4.2.** Record: Recipients were Clark Wallace, Mark Brown,
Vijendar Mukunda, Liam Girdwood, Venkata Prasad Potturu, Jaroslav
Kysela, Takashi Iwai, and linux-sound.

**Step 4.3.** Record: No separate bugzilla or syzbot report. The report
is the patch itself, with a named board and BIOS and a positive
microphone test.

**Step 4.4.** Record: One-patch series. No companion patches.

**Step 4.5.** Record: lore.kernel.org returned 403 to both WebFetch and
curl, so the stable-list archive was not readable. The submission thread
itself contains no stable discussion. UNVERIFIED whether anyone later
asked stable@ for this commit.

Upstream `13ad87234993` is an ancestor of `v7.4` (released 2026-12-20)
and of `origin/master`. It is not an ancestor of `v7.4-rc7`, `v7.3`, or
`v7.3.6`.

## Phase 5: Call chain

**Step 5.1.** Record: The diff adds a table entry only. The consumer is
`acp6x_probe()`.

**Step 5.2.** Record: `acp6x_probe()` is the probe of platform driver
`acp_yc_mach` (`module_platform_driver`). `snd_acp6x_probe()` in
`sound/soc/amd/yc/pci-acp6x.c` registers that platform device when the
ACP pin config selects PDM mode. Same registration is present at
`v7.3.6` (`pci-acp6x.c:250`). This runs at PCI probe on Yellow Carp /
Rembrandt / Raphael ACP6x hardware, not from a general syscall.

**Step 5.3.** Record: `acp6x_probe()` reads ACPI `AcpDmicConnected` and
`_WOV`, calls `dmi_first_match()`, then `devm_snd_soc_register_card()`.

**Step 5.4.** Record: Reachable on every boot of an AG14-21P whose ACP
comes up in PDM mode and whose `SND_SOC_AMD_YC_MACH` module is loaded
(`depends on SND_SOC_AMD_ACP6x && ACPI`, which depends on `X86 && PCI`).
An unprivileged user does not trigger it through a syscall. The owner of
this laptop hits it at boot.

**Step 5.5.** Record: The file is a large table of the same pattern.
`AG14-21P` appears only in this new entry. `v7.3.6` has no `AG14-21P`
string under `sound/` or `drivers/`.

## Phase 6: This tree

**Step 6.1.** Record: This checkout is `v7.3.6-9106-gd1461b6bd0c5b`
(`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`, branch `autosel`). `v7.3.6`
has `sound/soc/amd/yc/acp6x-mach.c`, `yc_acp_quirk_table`, the AG14-22P
entry, and the probe path that returns `-ENODEV` when neither ACPI nor
DMI supplies a card. `v7.3.6` has no `Aspire AG14-21P` match. The bug
has been present for every 7.3.y kernel that has this driver.

**Step 6.2.** Record: Clean apply. `patch --dry-run` of `13ad87234993`
onto `v7.3.6:sound/soc/amd/yc/acp6x-mach.c` succeeded. The three lines
of trailing context are the start of the next `acp6x_card` entry, which
is the same shape in `v7.3.6`.

**Step 6.3.** Record: No other AG14-21P fix in `v7.3.6`. The AG14-22P
quirk is the sibling pattern and is already in this tree.

## Phase 7: Subsystem

**Step 7.1.** Record: ASoC AMD Yellow Carp machine driver
(`sound/soc/amd/yc/`). Important to owners of these laptops, peripheral
relative to the whole kernel. The stable rules list a hardware quirk as
a backportable bug class.

**Step 7.2.** Record: The quirk table is actively extended; the driver
core dates to 2021 and is stable. This change does not alter that core.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and platform-specific. Users of
the Acer Aspire Go 14 AG14-21P with `CONFIG_SND_SOC_AMD_YC_MACH`.

**Step 8.2.** Record: Every boot on that hardware when the ACP is in PDM
mode. Not an unprivileged-user security trigger. The author reproduced
the missing mic and the fix on v7.3.4, which is this same series.

**Step 8.3.** Record: The internal microphone is missing because probe
returns `-ENODEV` and no card is registered. Severity is a real device
failure on that laptop (hardware quirk), not a panic or data corruption.

**Step 8.4.** Record: Benefit is high for owners of this laptop and zero
for everyone else. Risk is very low: seven lines, one specific DMI
match, existing card object, hardware-tested, maintainer-applied,
already in mainline v7.4. Benefit outweighs risk.

## Phase 9: Decision

Evidence for backporting: real missing microphone; the failure path is
in this tree; the change matches a quirk already shipped in `v7.3.6`;
author tested speech capture on v7.3.4; Mark Brown applied it; it is in
mainline v7.4; it applies cleanly to `v7.3.6`; stable rules explicitly
accept hardware quirks; size is far under 100 lines; no new feature or
API.

Evidence against: the user population is one laptop model; there is no
separate bug tracker entry and no explicit stable nomination. Those do
not outweigh a tested, contained hardware quirk.

Unresolved: the stable-list archive could not be fetched (HTTP 403).

Stable checklist:

1. Obviously correct and tested: PASS. One table entry, same shape as
   AG14-22P, tested on Dove_MDU BIOS V1.04, applied by the ASoC
   maintainer.
2. Fixes a real bug that affects users: PASS. Internal mic does not
   exist until the card is registered.
3. Important issue: PASS. `Documentation/process/stable-kernel-
   rules.rst` lists a hardware quirk alongside oops, hang, corruption,
   and build errors.
4. Small and contained: PASS. +7 lines, one file, one table slot.
5. No new features or APIs: PASS. Reuses `acp6x_card`.
6. Applies to this tree: PASS. Dry-run against the `v7.3.6` file
   succeeded, and that file already has the quirk table and the probe
   path this entry uses.

Exception category: hardware quirk for an existing driver.

Verification:

- [Phase 1] Parsed the upstream message of `13ad87234993`: Link, two
  Signed-off-by lines, hardware test on AG14-21P / Dove_MDU / BIOS V1.04
  / v7.3.4, no Fixes or Cc stable.
- [Phase 2] Diff is +7 lines in `yc_acp_quirk_table` only. Probe at
  lines 1018–1073 returns `-ENODEV` when `dmi_first_match()` fails and
  ACPI did not set a card.
- [Phase 2] `include/linux/device-id/dmi.h` defines `DMI_MATCH` as a
  substring; `drivers/firmware/dmi_scan.c` uses `strstr`.
- [Phase 3] `git blame` shows the table from `fa991481b8b22a`
  (2021-10-18) and AG14-22P from `a9df7939a2c5e3`. Both are ancestors of
  `v7.3.6`.
- [Phase 3] `c1418abd81f5a` (`_WOV == 0` fallback) is not an ancestor of
  `v7.3.6`. Author's v7.3.4 test shows this laptop still reaches the DMI
  table without it.
- [Phase 3] `git log --oneline --author='Clark Wallace' --
  sound/soc/amd/` shows only this change.
- [Phase 4] `b4 dig -c 13ad87234993`, `-a`, and `-w`: single v1,
  maintainer and linux-sound included. Mbox has Mark Brown's "Applied to
  for-7.4" reply and no NAK.
- [Phase 4] `git merge-base --is-ancestor 13ad87234993 v7.4` succeeded.
  It failed for `v7.4-rc7` and `v7.3.6`.
- [Phase 4] WebFetch and curl against lore.kernel.org returned 403.
  Stable-list discussion UNVERIFIED.
- [Phase 5] `snd_acp6x_probe()` registers `acp_yc_mach`; `acp6x_probe()`
  consumes the table. `SND_SOC_AMD_YC_MACH` depends on
  `SND_SOC_AMD_ACP6x && ACPI`.
- [Phase 6] `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
  Makefile is 7.3.6. `git grep AG14-21P v7.3.6` found nothing. `patch
  --dry-run` of the upstream diff onto the v7.3.6 file exited 0.
- [Phase 8] Failure mode is `acp6x_probe()` returning `-ENODEV`, so the
  internal microphone never appears.

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index d2faa67c472b6..51dfc554dc035 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -52,6 +52,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire AG14-22P"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire AG14-21P"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

