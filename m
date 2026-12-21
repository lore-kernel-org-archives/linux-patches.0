Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874076;
	b=tfg/rzMVOBsv8VJO44pUJ1AB8mn9f4Szil1orCEwSB2wG4WlAUl8ntYLdCAEFSqFv9I4
	 1zOCt0R1+0e12O2toHbH+rrobvI7RM9lEKRdvf0ZZ4r2PclWSJfXTuTdzbSx1nPxcJxos
	 Swg0M1qtnQl9do8xJRBw6baTiIg1/y3eJIVlaVcan6K//MuXkdl9+7jIQVF7ciW/oFuX1
	 Tu3MyQxF5gT/x3NtEhCS8cINlW/L/GrYwOnXrKrnLhmcjG2uC0+MnSGhw0G3MOPaHtaY3
	 uqnEbCPZci/iT1LOBbXjraVuAxXWy9UQ2jZjnVgLfzfWYzrEnZdDeOO4jkABEJrxJDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=u+TiyTX2X6CZInCJry1DuUY6z8v2Xl8z7aH+6f0ZWio=;
	b=r6jdxcQ/7V+ZCvxKQd6yQfn3uxH6f/tAEiLj5JszeZbKI5VzNe6+vSn7Im81gUXsG3cW
	 PbTMdyb4JqDhGWeRSR2o4TZU2iT00Hj3z6R9Uc7IKusCo7VxBCSGpJHNYzQWWYrSF2ueU
	 Bcyvd+VadA19KxvvHZjfQ115eJCPZUGSR+XoszG1ykIkTzXLcOYj82aLKGTj7zbuo/VjP
	 rzNO4Bx/Fjk2AmS4RoYzUMHNN2ZjUJAs7a9LM9iXy1EZaRZ1aTTRpzx/DNZtKwJboLQ7W
	 XuO2Twe7eDOWQyrJOuDNA8WmEuOyAp22znrV8IpDnm4pMUepoMhltSVOU/KaFxT/DZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOva8N5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA60606C8B9;
	Mon, 21 Dec 2026 17:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOva8N5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5761E1F000DA;
	Mon, 21 Dec 2026 17:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874076;
	bh=u+TiyTX2X6CZInCJry1DuUY6z8v2Xl8z7aH+6f0ZWio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VOva8N5JAYWMo9A73Xt7Ns5iMRQRnYbUE65Xdh2bgmbLnlRy1wjWi0XAiwXEDL5cB
	 MkIH3pQL/TCzZCxIABbfRluO8bs78E4zQCaulez21QiJOeuFlnKiSEDblVDmyG9NP2
	 m9zI1Iexc70/W+zwY8veHRGuD1b5HI+ZZfmiqJkQSHJRduRqRzGSKQYH7qlTQ2tpcG
	 U+oc9QXi/3RHOVld8PvDb36q6sYvxe/6aZLkiR8ULvRC9G3W12DhWBzuhuUn5HOpCa
	 M1p8RjmElNdC17n8/tX6PwZ1KB5ORFID7AqXweGN/jMJbCcQizYZnE792jl2isLqbE
	 cgf7xXX+ZNBow==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andrey Starostin <ndrstrstn@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23
Date: Mon, 21 Dec 2026 11:56:21 -0500
Message-ID: <20261221171316.1184659-466-sashal@kernel.org>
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

From: Andrey Starostin <ndrstrstn@gmail.com>

[ Upstream commit 846c8076334f9b3da56a0c2e1e5e48f69a5976b6 ]

The Acer Extensa 215-23 has an internal digital microphone connected to
the AMD ACP6x audio coprocessor, but its BIOS does not expose the DMIC
through ACPI (_WOV / AcpDmicConnected). acp6x_probe() therefore falls
back to the DMI quirk table, finds no match and returns -ENODEV, so no
DMIC sound card is created and the internal microphone is unusable.

Add a DMI entry for this model.

Assisted-by: LLM
Signed-off-by: Andrey Starostin <ndrstrstn@gmail.com>
Link: https://patch.msgid.link/20261207165042.19853-1-ndrstrstn@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Acer Extensa 215-23 quirk belongs in this tree. The Yellow Carp DMIC
driver is already here, the internal microphone stays dead without a DMI
match, and the change is a seven-line table entry that the reporter
tested on 7.3.6.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ASoC: amd: yc] [Add] [DMI quirk so the Acer
Extensa 215-23 internal DMIC is created].

**Step 1.2:** Tags on the upstream commit
`846c8076334f9b3da56a0c2e1e5e48f69a5976b6`:
- Author: Andrey Starostin `<ndrstrstn@gmail.com>`
- Committer: Mark Brown `<broonie@kernel.org>` (ASoC maintainer)
- `Assisted-by: LLM`
- `Signed-off-by: Andrey Starostin`
- `Link:
  https://patch.msgid.link/20261207165042.19853-1-ndrstrstn@gmail.com`
- `Signed-off-by: Mark Brown`
- No `Fixes:`, no `Reported-by:`, no `Cc: stable`, no `Tested-by`
  trailer. The absence of `Fixes:` and `Cc: stable` is expected for a
  commit in this review. The hardware test is in the mail, below the
  `---` line.

**Step 1.3:** Record: The laptop’s digital mic is wired to the AMD ACP6x
coprocessor. The BIOS does not publish it through ACPI (`_WOV` /
`AcpDmicConnected`). `acp6x_probe()` consults `yc_acp_quirk_table`,
misses, and returns `-ENODEV`, so no `acp6x` card is registered and the
internal microphone is unusable. The fix adds one DMI row. No version
range is named in the message body. The root cause is a missing quirk,
not a logic error in the probe.

**Step 1.4:** Record: This is a hardware quirk, not a disguised cleanup.
The subject and body describe a real device that does not work.

## Phase 2: Diff analysis

**Step 2.1:** Record: `sound/soc/amd/yc/acp6x-mach.c`, +7/0. One new
element in `yc_acp_quirk_table`. Single-file, surgical.

**Step 2.2:** Record: Before, an Acer system whose `product_name` is
`Extensa 215-23` does not match the table. After, that vendor/product
pair sets `driver_data` to `&acp6x_card`, the same card pointer every
other row uses. The path affected is `acp6x_probe()`’s DMI fallback
during platform probe.

**Step 2.3:** Record: [Hardware workaround / DMI quirk].
`DMI_MATCH(DMI_SYS_VENDOR, "Acer")` plus `DMI_MATCH(DMI_PRODUCT_NAME,
"Extensa 215-23")`. `DMI_MATCH` stores a substring
(`include/linux/device-id/dmi.h`); `dmi_matches()` uses `strstr()`
(`drivers/firmware/dmi_scan.c`). That is the same matching the rest of
this table already uses.

**Step 2.4:** Record: Obviously correct and minimal. It does not change
locking, APIs, or the probe’s control flow. A hit only assigns the
existing card and lets registration proceed. Mismatch risk is limited to
Acer boards whose product string contains `Extensa 215-23`. The reporter
published the machine’s DMI strings (`sys_vendor: Acer`, `product_name:
Extensa 215-23`, `board_vendor: MDC`, `board_name: HerbagEX_MDU`) and
confirmed capture works.

## Phase 3: Git history

**Step 3.1:** Record: The driver and quirk table were introduced by
`fa991481b8b22` (`ASoC: amd: add YC machine driver using dmic`,
2021-10-18), named `tags/5.16-rc-ksmbd-fixes~49^2~2^2^2~43^2~1`. `git
blame` shows the surrounding Acer/Lecoo rows come from later quirk
additions. The Extensa lines in this checkout are from the candidate
commit `0b5e4dbe853d8`. They are absent from its parent `c3b949eeb28a`
and from tag `v7.3.6`.

**Step 3.2:** Record: No `Fixes:` tag. Nothing to follow. The behavior
being corrected is the original “no DMI match means `-ENODEV`” probe,
which is still the behavior in `v7.3.6`.

**Step 3.3:** Record: `git log --oneline -30 --
sound/soc/amd/yc/acp6x-mach.c` is a long series of one-model DMI
additions, plus `c1418abd81f5a` (`Fall back to DMI quirk table when _WOV
returns 0`). This patch is a single standalone commit, not “patch X/Y”.
The author’s 7.3.6 test shows this laptop already reaches the DMI table
when the ACPI method read fails, which `v7.3.6` already does (`goto
check_dmi_entry` on `ACPI_FAILURE`). The `_WOV == 0` fallback is not
required for this machine.

**Step 3.4:** Record: Andrey Starostin has this one commit under
`sound/soc/amd/yc/`. He is a user of the hardware. Mark Brown committed
it. AMD ASoC maintainer Vijendar Mukunda was the addressee.

**Step 3.5:** Record: No prerequisite commit. The diff only references
`acp6x_card`, `DMI_MATCH`, and `yc_acp_quirk_table`, all present in
`v7.3.6` and in this checkout. `git merge-base --is-ancestor` shows
upstream `846c8076334f` is in `v7.4`, `v7.4-rc7`, and `next-20261208`
through `next-20261210`. It is not in `v7.4-rc1`, `v7.3.6`, `v7.3.7`, or
`v7.3.10`.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig -c 846c8076334f` found the resend at
https://patch.msgid.link/20261207165042.19853-1-ndrstrstn@gmail.com
(also an earlier submission,
`20260914131610.46732-1-ndrstrstn@gmail.com`). `b4 dig -a` shows one
applied revision: `[PATCH RESEND]` dated 2026-12-07. The body says an
earlier apply to `for-7.3` (`581289734a6d`, 2026-09-15) was dropped when
that branch was rebuilt, and that the author knows of no report against
it. The resend was tested on the laptop on 7.2.3 and 7.3.6: before,
binding `acp_yc_mach.0` failed with `-ENODEV`; after, the log says
`Enabling ACP DMIC support via DMI`, card `acp6x` appears, and
`arecord`/PipeWire record from the internal mic. HDA speaker output
stayed working. Mark Brown applied it to `broonie/sound.git for-7.4` as
`846c8076334f`. No NAK.

**Step 4.2:** Record: `b4 dig -w` recipients: Vijendar Mukunda, Venkata
Prasad Potturu, Mark Brown, Liam Girdwood, `linux-
sound@vger.kernel.org`, `linux-kernel@vger.kernel.org`. That matches
`MAINTAINERS` for `sound/soc/amd/` (Mukunda maintainer, Potturu
reviewer, `linux-sound`).

**Step 4.3:** Record: No separate bugzilla or syzbot report. The
reporter is the affected user. Severity is a dead internal microphone on
this model. WebFetch of lore returned HTTP 403; the thread was read from
the `b4` mbox instead.

**Step 4.4:** Record: One patch, not a series. The September mail is the
same change, resent after it was dropped from `for-7.3`.

**Step 4.5:** Record: No stable-list discussion in the saved thread.
Sashiko’s only note was that `Assisted-by: LLM` fails `checkpatch.pl`
after `Assisted-by` was removed from the process docs. That is a trailer
issue, not a code issue. Tool-use disclosure is also below the `---`
line.

## Phase 5: Code paths

**Step 5.1:** Record: The only modified function-level object is the
static table `yc_acp_quirk_table`. The consumer is `acp6x_probe()`.

**Step 5.2:** Record: `acp6x_probe` is the `.probe` of platform driver
`acp_yc_mach` (`module_platform_driver`). The only caller is device core
on probe. `snd_acp6x_probe()` in `sound/soc/amd/yc/pci-acp6x.c`
registers the `acp_yc_mach` platform device when the ACP PCI revision is
Yellow Carp / Rembrandt (`0x60`, `0x6f`, `0x62`) and the pin config is a
PDM mode (not the HDA-only configs that `break` before device
registration).

**Step 5.3:** Record: On a match, `acp6x_probe()` calls
`dmi_first_match()`, `platform_set_drvdata()`, and
`devm_snd_soc_register_card()`.

**Step 5.4:** Record: Reachable at boot on this laptop when
`CONFIG_SND_SOC_AMD_YC_MACH` is built (`depends on SND_SOC_AMD_ACP6x &&
ACPI`). An unprivileged user does not trigger a fault. The user-visible
result is whether the DMIC card exists. The reporter’s bind/`arecord`
test is that path.

**Step 5.5:** Record: The file is a list of the same `driver_data =
&acp6x_card` plus two `DMI_MATCH` lines. `v7.3.6` already has 127 such
rows; this checkout has 138. One `Extensa 215-23` row. No sibling driver
needs the same string.

## Phase 6: This tree

**Step 6.1:** Record: This checkout is `v7.3.6-9106-gd1461b6bd0c5b`
(`Makefile`: `VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`). `v7.3.6`
is an ancestor of `HEAD`; `v7.3.7`, `v7.3.10`, and `v7.4` are not.
`sound/soc/amd/yc/acp6x-mach.c` and `acp6x_probe()`’s “no card →
`-ENODEV`” path are in `v7.3.6` and in `HEAD`. `Extensa 215-23` is
absent from `v7.3.6` and from `v7.3.10`. The bug has been present for
the whole life of the quirk table.

**Step 6.2:** Record: Clean apply. The hunk inserts one struct after the
Aspire AG14-22P row. The table layout in this tree matches that context.
No API change to reconcile.

**Step 6.3:** Record: No other Extensa 215-23 fix in `v7.3.6` or
`v7.3.10`. `git grep` shows a single match in the current file.

## Phase 7: Subsystem

**Step 7.1:** Record: [sound/soc/amd, Yellow Carp machine driver]
[PERIPHERAL]. It matters to owners of this laptop, not to every system.

**Step 7.2:** Record: Actively extended. The recent history of
`acp6x-mach.c` is almost entirely new DMI rows for other laptops, which
is how this driver enables mics the BIOS hides.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and config-specific
(`CONFIG_SND_SOC_AMD_YC_MACH`). One Acer model.

**Step 8.2:** Record: Every boot on that model, when the ACP6x machine
device is created. The reporter reproduced it by binding
`acp_yc_mach.0`. Not a privilege or memory-safety trigger.

**Step 8.3:** Record: [Internal microphone never appears] [MEDIUM as a
failure mode, and explicitly in the stable rules as a hardware quirk].
No oops, hang, or data corruption.

**Step 8.4:** Record: Benefit is high for users of this laptop (the mic
works) and zero for everyone else. Risk is very low: seven lines, the
same pattern as the existing table, maintainer-applied, and tested on
7.3.6, which is the base of this tree. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: real missing microphone; tested on the hardware on
7.2.3 and 7.3.6; applied by Mark Brown; in mainline `v7.4`; seven lines;
quirk table and `-ENODEV` fallback already in this tree; identical to
quirks this driver has carried for years. Against: narrow user
population; failure is loss of one device rather than a crash; an
earlier copy was once dropped from `for-7.3` during a branch rebuild,
with no functional complaint. The resend is what landed in `v7.4`.
Unresolved: lore could not be fetched directly (HTTP 403); the thread
contents come from `b4`.

**Step 9.2:** Stable checklist:
1. Obviously correct and tested? PASS. Same table pattern; reporter’s
   before/after capture test on 7.3.6; Mark Brown applied it.
2. Fixes a real bug that affects users? PASS. DMIC card is not created;
   mic is unusable.
3. Important issue? PASS as a hardware quirk.
   `Documentation/process/stable-kernel-rules.rst` accepts a real bug or
   “just add a device ID”, and lists a hardware quirk among the problems
   that qualify. Severity of the failure itself is loss of the
   microphone, not a crash.
4. Small and contained? PASS. +7 lines, one file.
5. No new features or APIs? PASS. New match row for an existing card.
6. Can apply to this tree? PASS. Table and probe exist in `v7.3.6` and
   here; context matches.

**Step 9.3:** Record: Hardware quirk for an existing driver. Same class
as the DMI entries already in `yc_acp_quirk_table`.

**Step 9.4:** This tree has the Yellow Carp machine driver and the DMI
fallback that returns `-ENODEV` when the BIOS hides the mic. The entry
is in mainline `v7.4` and not in the 7.3.6–7.3.10 tags. It is the right
fix for this checkout.

Verification:
- [Phase 1] Parsed subject and tags from `git log -1 --format=fuller
  846c8076334f` and the local patch text. No `Fixes:` or `Cc: stable`.
- [Phase 2] `git show 0b5e4dbe853d8` and the supplied diff: +7 lines,
  one `yc_acp_quirk_table` element. Current table read at
  `sound/soc/amd/yc/acp6x-mach.c` lines 47–68 and probe at 1018–1074.
- [Phase 2] `DMI_MATCH` is `{ .slot = a, .substr = b }` in
  `include/linux/device-id/dmi.h`. `dmi_matches()` uses `strstr()` at
  `drivers/firmware/dmi_scan.c:869`.
- [Phase 3] `git blame -L 47,75 sound/soc/amd/yc/acp6x-mach.c`: Extensa
  lines are `0b5e4dbe853d8`. Driver origin `fa991481b8b22` (2021-10-18).
- [Phase 3] `git merge-base --is-ancestor 0b5e4dbe853d8 HEAD` exit 0.
  Parent `c3b949eeb28a` has no `Extensa 215-23`.
- [Phase 3] `git merge-base --is-ancestor 846c8076334f` : in `v7.4` and
  `v7.4-rc7` and `next-20261208`..`next-20261210`; not in `v7.4-rc1`,
  `v7.3.6`, `v7.3.7`, `v7.3.10`, or `HEAD`.
- [Phase 3] `c1418abd81f5a` (`_WOV == 0` fallback) is in `HEAD` and not
  in `v7.3.6`. `v7.3.6` probe already jumps to `check_dmi_entry` on ACPI
  method failure. Author tested the DMI-only change on 7.3.6.
- [Phase 3] `git log --oneline --author="Andrey Starostin" -10 --
  sound/soc/amd/yc/` returns only this commit.
- [Phase 4] `b4 dig -c 846c8076334f`, `-a`, and `-w`. Thread saved with
  `b4 dig -m` and read from `/tmp/extensa-thread.mbox`: test report, DMI
  strings, Mark Brown “Applied to for-7.4”, Sashiko checkpatch note on
  `Assisted-by`.
- [Phase 4] WebFetch of lore.kernel.org returned HTTP 403. Thread
  content is from `b4`, not from WebFetch.
- [Phase 5] `acp6x_probe` is the platform `.probe`. `snd_acp6x_probe()`
  registers `acp_yc_mach` for PDM pin configs (`pci-acp6x.c` around
  lines 162–252). `CONFIG_SND_SOC_AMD_YC_MACH` in
  `sound/soc/amd/Kconfig`.
- [Phase 6] `git describe HEAD` → `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `7.3.6`. `v7.3.6` is an ancestor of `HEAD`; `v7.3.7` and `v7.4` are
  not. `git grep Extensa 215-23` on `v7.3.6` and `v7.3.10`: no match.
  `v7.3.6` quirk count 127 `driver_data` rows; probe returns `-ENODEV`
  when the table misses.
- [Phase 7] `MAINTAINERS` “AMD ASoC DRIVERS”: Vijendar Mukunda, reviewer
  Venkata Prasad Potturu, list `linux-sound`.
- [Phase 8] Failure mode taken from the commit message and the
  reporter’s bind/`arecord` test, not from a crash trace.
- UNVERIFIED: No independent second-user report beyond the author. No
  stable-list thread was readable via WebFetch.

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 2d5772370aaa2..d2faa67c472b6 100644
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
+			DMI_MATCH(DMI_PRODUCT_NAME, "Extensa 215-23"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

