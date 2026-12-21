Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875301;
	b=ppKl6+5/x8jl4qvB/o1s3MHoUnt4OOMpg4Q7NVwDBbrPeV/VvwW7ZitPaI5p0sCG/5hW
	 Xf9D3RH3mdyuqi3X/+Ec/c28M1yYQHX6E2jr/Ffb9v9bhm/OXj40pA74MUFmYSuol/63N
	 DEeRweXG8Da7+RR5bjUgnye+AD2RQrlZTEQlOF07g0atx0mxhNy5RilZTWjQCHWX8v2Mv
	 mD9HwcJgvBe++MvZCrPdDlrX+XRXO/+kgMiHqIX4JLQNXOge4v3axJ41z799j6KVTX45o
	 kRqIDm1/4LYtq0Jj38+8MGssQhEOQ2B/4jqFtgn2tzEo5eZLhpXXfV9QKpyGQG4q80Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=XTSJSeI/vi790PzYwWfzun6jSLr+dxbQ3s2BFMNbxUU=;
	b=DgpdK1OqAJvntNwDkv2TmozgK7L+J4p2LTRhBrkPiRZJjS6S/TYClmV1vFFAJ+c3TUrD
	 xV/s8XqQwyVimsqTdlCHiWYjaZmQR6NzXAW9EUAETkwbrMu25zxw/ZnjQjiz6R/awOknr
	 haAxo2yWjN++xspOWPZsjEKP+b3savZssn2RS02CeneQkMfAU+sD7l/O20VQSn5GeEot1
	 5jNfzE/yJt54u1NSL7kmkfgX80zDXgovbMu0+cecj4JsRhPfwdWLNgzq5EiGX5/JDWdYY
	 CWYp1O2OftabG7Dbnl87xOOF/tSqG4weAyNjBDN6AWMilzQ4LGv49sIeAsJWSmYphqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oz3vGPD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0D660D56DD;
	Mon, 21 Dec 2026 17:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oz3vGPD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36A451F000D9;
	Mon, 21 Dec 2026 17:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875301;
	bh=XTSJSeI/vi790PzYwWfzun6jSLr+dxbQ3s2BFMNbxUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oz3vGPD1cB6LJIWdoRlo3imiMbBwmhQ5FhGfTUqzy4U47nXKkDQXyZN8qhE3qMckQ
	 nQ78xF0TB/OwCmXAE5nrSpY47Eh7LDSycM59WdlVlUjc98KQPw8T6q03cNzDWllt/F
	 8OI1q5sQ/tMjn5An5BC5lG4e5wf7+e0sWC9zq49L2Tf0/NCRyV4XMSHb3yfbRp/0PN
	 3yXWIAih/R70tAO2KoFas6PKDhvkdktfg7s7rmmKagm473XGMTm01CHhaAHwIePDDF
	 u+JOXeJzabCFPwMFh4wDqbfrYe3y+UOUx4aUVDVkH1srdHGgb3zhVUSs3k7ApZ431N
	 GNPioUB7wxaFQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Alen=20Ti=C5=A1ljar?= <alen.tisljar@gmail.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ASoC: amd: yc: Add DMI quirk for HP 255R G10 (board 8D22)
Date: Mon, 21 Dec 2026 12:07:39 -0500
Message-ID: <20261221171316.1184659-1144-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Alen Tišljar <alen.tisljar@gmail.com>

[ Upstream commit b4378764a58960a016a42506992eac86d4d4eaf9 ]

The HP 255R 15.6 inch G10 Notebook PC (board 8D22, Ryzen 7 7735U)
has an internal DMIC connected to the ACP6x. Without a quirk entry
the acp6x machine driver doesn't register a card and the internal
microphone doesn't work.

Add a DMI entry for the board to enable it.

Signed-off-by: Alen Tišljar <alen.tisljar@gmail.com>
Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Link: https://patch.msgid.link/20261124182329.20428-1-alen.tisljar@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The HP 255R G10 board 8D22 quirk belongs in this 7.3.6 tree. It is a
seven-line DMI match in the existing Yellow Carp machine driver, and
without it that laptop’s internal microphone never comes up.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ASoC: amd: yc] [Add] [DMI quirk so the HP 255R
G10, board 8D22, gets an ACP6x DMIC card].

**Step 1.2:** Record:
- Author Signed-off-by: Alen Tišljar \<alen.tisljar@gmail.com\>
- Reviewed-by: Vijendar Mukunda \<Vijendar.Mukunda@amd.com\> (AMD ACP
  machine-driver author)
- Link:
  https://patch.msgid.link/20261124182329.20428-1-alen.tisljar@gmail.com
- Signed-off-by: Mark Brown \<broonie@kernel.org\>
- No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable tag.
  Absence of Fixes:/Cc: stable is expected for this review.

**Step 1.3:** Record: On the HP 255R 15.6 inch G10 (board 8D22, Ryzen 7
7735U) the internal digital mic is wired to ACP6x. With no matching
quirk, `acp6x_probe()` leaves the card unset and returns `-ENODEV`, so
the internal microphone does not work. The change adds a board-name
match that points at the existing `acp6x_card`. No kernel version range
is named in the message.

**Step 1.4:** Record: This is a hardware quirk, not a disguised cleanup.
The subject’s “Add” is the usual wording for a DMI enablement entry.

## Phase 2: Diff analysis

**Step 2.1:** Record: `sound/soc/amd/yc/acp6x-mach.c`, +7/−0. One new
element in `yc_acp_quirk_table[]`. Single-file, surgical.

**Step 2.2:** Record: Before, the table jumps from HP board `8A22` to HP
board `8A3E`. After, a new entry between them matches `DMI_BOARD_VENDOR`
`"HP"` and `DMI_BOARD_NAME` `"8D22"` and sets `.driver_data =
&acp6x_card`. The affected path is platform probe of `acp_yc_mach`, when
`dmi_first_match()` walks the table.

**Step 2.3:** Record: [Hardware quirk] The machine driver only registers
the DMIC card when ACPI says the mic is connected or a DMI entry
matches. Board 8D22 matches neither the existing HP board-name rows nor
the older product-name row (that row requires board vendor `"Hewlett-
Packard"`). `dmi_matches()` requires every slot to match, and it uses
`strstr`. `"HP"` and `"Hewlett-Packard"` do not contain each other, so
the September product-name entry does not cover a board whose vendor
string is `"HP"`. The new row uses the same vendor string as the other
HP board entries already in this file (20 of them on the v7.3.6 tag).

**Step 2.4:** Record: The fix is the same pattern as the surrounding
entries, reviewed by the driver author and applied by the ASoC
maintainer. It does not change other boards. A machine that already got
`acp6x_card` from ACPI is assigned the same pointer again. Regression
risk is limited to systems whose board vendor contains `"HP"` and whose
board name contains `"8D22"`.

## Phase 3: Git history

**Step 3.1:** Record: The insertion site is the HP board-name block.
Neighbor `8A22` comes from `205efd4619b860` (2023-03-17, Ge-org
Brohammer) and `8A3E` from `d1cf5d30b43f1a` (2023-09-02, Shubh). The
Yellow Carp machine driver itself is `fa991481b8b22` (2021-10-18). That
history is in this tree. `8D22` is absent from tag v7.3.6.

**Step 3.2:** Record: No Fixes: tag. Nothing to follow. The missing
behavior is “no table entry,” not a single buggy commit.

**Step 3.3:** Record: The file is a long series of one-entry DMI quirks.
Relevant prior entry already in v7.3.6: `00aef6b609bf2` (“ASoC: amd: yc:
Add DMI entry for HP 255R G10 laptop”), which matches vendor `"Hewlett-
Packard"` plus product name `"HP 255R 15.6 inch G10 Notebook PC"`. This
patch is a separate match key, not a second copy of that row. `8D22`
appears once. Standalone: not “patch X/Y”.

**Step 3.4:** Record: Alen Tišljar has this one commit under
`sound/soc/amd/yc/`. Vijendar Mukunda wrote the driver (`fa991481b8b22`,
`a80d7edadfa16`) and gave Reviewed-by. Mark Brown applied it.

**Step 3.5:** Record: The hunk only needs `yc_acp_quirk_table`,
`acp6x_card`, and `DMI_MATCH`, all present on v7.3.6. It does not depend
on `c1418abd81f5a` (“Fall back to DMI quirk table when _WOV returns 0”),
which is not in the v7.3.6 tag. On v7.3.6, `_WOV` read failure still
reaches the table; `_WOV == 0` still returns `-ENODEV` before the table.
The new row is effective on the same path the existing HP board-name
quirks already use. If this laptop’s BIOS returns `_WOV = 0`, the mic
stays off until that fallback is also present. The ACPI value for this
board was not in the patch mail, so that specific path is unverified.
The entry itself still applies and is correct for the path this tree
already implements.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig` found a single revision, v1,
https://patch.msgid.link/20261124182329.20428-1-alen.tisljar@gmail.com
(2026-11-24). Vijendar Mukunda replied Reviewed-by on 2026-11-25 with no
changes requested. Mark Brown applied it on 2026-11-26 to
`broonie/sound.git for-7.4` as `b4378764a589`. No NAK. No reviewer added
Cc: stable. The applied diff matches v1.

**Step 4.2:** Record: Original recipients included Vijendar Mukunda,
Mark Brown, Mario Limonciello, Venkata Prasad Potturu, Liam Girdwood,
Jaroslav Kysela, Takashi Iwai, linux-sound, and alsa-devel.

**Step 4.3:** Record: No separate bugzilla or syzbot report. The report
is the author’s description of a dead internal mic on this laptop.
v7.3.6 was tagged 2026-11-23, the day before the patch was sent, so it
missed that release.

**Step 4.4:** Record: One-patch series. No companion patches required
for the table entry.

**Step 4.5:** Record: lore.kernel.org/stable search returned HTTP 403.
No stable-list discussion was retrieved.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: Modified function is the data table
`yc_acp_quirk_table`. The consumer is `acp6x_probe()`.

**Step 5.2:** Record: `acp6x_probe` is bound with
`module_platform_driver` to platform device name `acp_yc_mach`.
`snd_acp6x_probe()` in `sound/soc/amd/yc/pci-acp6x.c` registers that
device when the ACP pin config is the PDM/DMIC case (the `default` arm,
after the non-PDM modes). PCI ID is `ACP_DEVICE_ID` `0x15E2` (“Yellow
Carp device check”). This runs at driver probe, not from a syscall hot
path. Config is `SND_SOC_AMD_YC_MACH`, which depends on
`SND_SOC_AMD_ACP6x && ACPI` and `X86 && PCI`.

**Step 5.3:** Record: On a match, probe stores `&acp6x_card`, then
`devm_snd_soc_register_card()`. With no match and no ACPI DMIC flag, it
returns `-ENODEV` and registers nothing. That is the failure the commit
describes.

**Step 5.4:** Record: Reachable on boot for Yellow Carp machines in PDM
mode when the machine driver is built. The author’s report that the
acp6x machine driver is what fails to register the card means this
driver is already binding on that laptop.

**Step 5.5:** Record: The file is a list of the same two-field DMI
pattern. No second `8D22` entry exists. The older 255R product-name row
stays as a different vendor match.

## Phase 6: This tree

**Step 6.1:** Record: Checkout is `v7.3.6-9106-gd1461b6bd0c5b`, Makefile
`7.3.6`, branch `autosel`. Tag v7.3.6 does not contain `8D22`. It does
contain `sound/soc/amd/yc/acp6x-mach.c`, `acp6x_card`, and the HP `8A22`
/ `8A3E` pair the hunk sits between. The driver has been in this lineage
since 2021.

**Step 6.2:** Record: Clean apply. On v7.3.6 the `8A22` block is
immediately followed by the `8A3E` block, which is the patch context. No
rework needed.

**Step 6.3:** Record: No earlier `8D22` fix. The product-name 255R entry
is already in v7.3.6 and matches a different board-vendor string, so it
does not replace this row.

## Phase 7: Subsystem

**Step 7.1:** Record: [sound/soc/amd/yc, ASoC AMD Yellow Carp]
[PERIPHERAL: one x86 laptop family, but a shipping HP notebook and a
driver distros build as a module].

**Step 7.2:** Record: The quirk table is actively extended (many DMI-
only commits on this file). The match mechanism itself has been stable
for years.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and DMI-specific. Users of the HP
255R G10 board 8D22 with `CONFIG_SND_SOC_AMD_YC_MACH`.

**Step 8.2:** Record: Trigger is driver probe on that board. Every boot
on that hardware. Not an unprivileged-user attack surface.

**Step 8.3:** Record: Internal microphone does not exist to userspace
(`-ENODEV`, no card). Severity is a real device failure, not a crash or
data corruption. This is the hardware-quirk class stable already carries
for this driver.

**Step 8.4:** Record: Benefit is high for owners of this laptop (mic
works). Risk is very low: 7 lines, existing card object, one board id,
same pattern as the HP rows already in v7.3.6. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: real missing onboard mic; tiny obvious patch; AMD
driver author reviewed it; ASoC maintainer applied it; identical
precedent already in this tree; context matches v7.3.6; the older 255R
product-name row does not match vendor `"HP"`.

Against: not a crash or security bug; only one laptop board; if that
BIOS returns `_WOV = 0`, v7.3.6 ignores the DMI table until the separate
fallback commit is present. That fallback is not in the v7.3.6 tag. The
new row does not need it to compile, and it works on the `_WOV` failure
path this tree already has.

Unresolved: no `dmidecode` in the thread, so the exact vendor string and
`_WOV` value are the author’s report rather than an attached dump.
Stable-list search could not be fetched (HTTP 403).

**Step 9.2:**
1. Obviously correct and tested? PASS. Same structure as neighboring
   entries; Reviewed-by from the driver author; applied by Mark Brown
   with no revisions.
2. Fixes a real bug that affects users? PASS. Internal mic does not work
   on this laptop without a matching quirk.
3. Important issue? PASS as a hardware quirk: the onboard mic is dead.
   Not a panic or corruption bug.
4. Small and contained? PASS. +7 lines, one file, one table row.
5. No new features or APIs? PASS. No new ABI, module parameter, or card
   type. Reuses `acp6x_card`.
6. Can apply to the local tree? PASS. v7.3.6 has the surrounding `8A22`
   / `8A3E` context and `acp6x_card`, and does not already have `8D22`.

**Step 9.3:** Record: Hardware quirk / DMI workaround for an existing
driver. This is an explicit stable exception.

**Step 9.4:** Backport it. v7.3.6 already has the Yellow Carp DMIC
driver and the HP board-name quirk table; this laptop’s board id is
simply missing, and the older product-name row matches a different
vendor string. The change is seven lines and only affects board 8D22.

Verification:
- [Phase 1] Parsed subject and tags from `git log -1 --format=fuller
  be09340a9fc09`: Reviewed-by Vijendar Mukunda, Link to msgid
  `20261124182329.20428-1`, Mark Brown Signed-off-by. No Fixes:,
  Reported-by:, or Cc: stable.
- [Phase 2] `git show be09340a9fc09`: +7 in `yc_acp_quirk_table`, vendor
  `"HP"`, board `"8D22"`, `.driver_data = &acp6x_card`.
- [Phase 2] Read `acp6x_probe()` in the tree and at tag v7.3.6: no DMI
  match and no ACPI DMIC flag returns `-ENODEV`. v7.3.6 returns
  `-ENODEV` immediately when `_WOV` evaluates to 0; read failure still
  reaches `dmi_first_match()`.
- [Phase 2] Read `dmi_matches()` in `drivers/firmware/dmi_scan.c`: every
  slot must match; non-exact slots use `strstr`. `"HP"` is not a
  substring of `"Hewlett-Packard"`.
- [Phase 3] `git blame -L 756,775 sound/soc/amd/yc/acp6x-mach.c`:
  neighbors from 2023; `8D22` lines from `be09340a9fc09`.
- [Phase 3] `git log --follow --diff-filter=A`: driver added in
  `fa991481b8b22` (2021-10-18). `git merge-base --is-ancestor
  fa991481b8b22 v7.3.6` succeeded.
- [Phase 3] `git show 00aef6b609bf2`: prior 255R entry uses vendor
  `"Hewlett-Packard"` and a product name. `git merge-base --is-ancestor
  00aef6b609bf2 v7.3.6` succeeded. `git grep 8D22 v7.3.6` found nothing.
- [Phase 3] `git merge-base --is-ancestor c1418abd81f5a v7.3.6` failed.
  That `_WOV == 0` fallback is not in the 7.3.6 tag. Quirk hunk does not
  touch `acp6x_probe()`.
- [Phase 4] `b4 dig -c be09340a9fc09`, `-w`, and `-a`: one revision;
  lore URL above; maintainer and alsa lists were on the mail. Mbox
  `/tmp/hp8d22.mbox`: Reviewed-by with no edits; Mark Brown applied it
  to for-7.4.
- [Phase 4] WebFetch of lore.kernel.org/stable returned HTTP 403.
  UNVERIFIED: stable-list discussion.
- [Phase 5] `pci-acp6x.c` registers platform device `acp_yc_mach` from
  `snd_acp6x_probe()` for PDM pin configs. PCI id `0x15E2` in `acp6x.h`.
  Kconfig `SND_SOC_AMD_YC_MACH` depends on ACP6x, ACPI, X86, PCI.
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `VERSION=7 PATCHLEVEL=3 SUBLEVEL=6`. Tag date 2026-11-23. v7.3.6
  source shows `8A22` immediately followed by `8A3E`. `acp6x_card` is at
  line 40 of that tag’s file.
- [Phase 6] `git grep 255R v7.3.6` shows only the Hewlett-Packard
  product-name row.
- [Phase 8] Failure mode verified in probe: missing match returns
  `-ENODEV` and does not call `devm_snd_soc_register_card()`.
  UNVERIFIED: this unit’s raw DMI strings and `_WOV` return value (not
  attached to the mail).

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 2fc16cc62cb8a..5325ecd0515db 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -745,6 +745,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "8A22"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8D22"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

