Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873470;
	b=Uxif1nEoj0AO5ztJou1cS/0i4JusXEHKCLLEOAvo6XBgeGeYPu+flOEqNPVNZ35619go
	 b+oN6SBwg1+E2nA3ntjEdvaLS8Ua3Q2Ysj7XjF+Rc6uEYN4LYWjvxqHIp/5DneWywpEP2
	 ixyz0lELRUMVyaOAVLB/e1atHLeTqyeOEcrxQNEehbFgSSI0Bo1hC0k+dbskkk2KrO72f
	 stsfqB2YsVeD20kyXRU81srf+eYRudQF0Im6N0s4SbdmSR2BOQMZiXJdLPfoxwzm+fxp7
	 rZRCmHczlzi6y6YE5CcdZS+NLWE9AJZXAlIad1W9hOCYUCzcHvL7d0leAJLmACrg7ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=D5U1dfU4h1UX5mG19JcZNZ1QbCM0p4dteOnH2iWmvFs=;
	b=h1Zq0HApZWlQ/sbGucrp0PFVALpp+ZfMVW0DH5gE/+OHyLOorwVlGEKvkA4s1MEUyFxO
	 0uehzGj5BU+DYGfKawuEwEYbsfR4RGJRZbTneVRo2ac9dyLr5CdGqG5Xxjahbfe20Dnan
	 DKZVtYRZVg9+u5MhRYyCXeCqdxK6q1L7qmFFebebP2XWcoI7WHSgjyvDD53tvkT81+lea
	 k/MK81t4ZjwWM2Ig+jcI6lTdaAptAll0iChzaiT5aPNq1TExKnx0A2B90ts4UmnfliMbR
	 9k5gZr0wf5VkY0GgeM8VTm1vw2dc8i4ZkUY1PQtln42GPGXN0TadTwa6wW0/nbSBd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTAoFvQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F88560839CF;
	Mon, 21 Dec 2026 17:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTAoFvQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20FAD1F00AE8;
	Mon, 21 Dec 2026 17:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873470;
	bh=D5U1dfU4h1UX5mG19JcZNZ1QbCM0p4dteOnH2iWmvFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mTAoFvQvs7whlssB671NBFcpuMU6a6neEfEIkxaycNIADPQNty2c9ZvhB1URhsAfJ
	 kWLttrNAwgCOIB9IxLPvp9hA5HkJdT3JS1hmkvk0g5WikafDAGPBPIM6WalFFp4VoT
	 FXd+vOv98v0+dyxwuZ8Cy0s37ifgtj14IEY6e8mFTjqxAHuL9Jahuyzhu0p1SPUW/w
	 3zGAS5A00rjNNjuHd40OwG2/SOdKLPvNULaFqfowBgipLFxJHAt6jxl361rMvJAfWI
	 1fz6LwUcf8nr/jEU8WT0BTuXb2cMCLA/ho4mmrlEWH/XFxWrxK9SUbpILDYEk125H3
	 Ear2oB0ZU42wQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Marco Scardovi <scardracs@disroot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: asus-armoury: add power limits quirk for G533QS
Date: Mon, 21 Dec 2026 11:51:01 -0500
Message-ID: <20261221171316.1184659-146-sashal@kernel.org>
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

From: Marco Scardovi <scardracs@disroot.org>

[ Upstream commit eb588e8506d0a8736d9176cccdf6b42af3a12c99 ]

Add a power limits quirk entry for the ASUS G533QS laptop. The limits
are extracted from the device's ThrottleGear XML configuration.

Signed-off-by: Marco Scardovi <scardracs@disroot.org>
Link: https://patch.msgid.link/20261021070948.19916-7-scardracs@disroot.org
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "platform/x86: asus-armoury: add power limits quirk for G533QS"
go to 7.3.y?

**Answer: yes.** The commit adds one 13-line entry to a lookup table of
per-laptop power limits; the entry only matches the ASUS G533QS. With
it, the CPU power-limit settings (`ppt_pl1_spl` and `ppt_pl2_sppt`) work
on that laptop. Without it, the driver creates those settings in sysfs
but every read or write fails with `-ENODEV`. It qualifies under
stable's device-ID/quirk exception. It applies to 7.3.6 with a fuzz of 1
line.

The local tree is v7.3.6. The upstream commit is `eb588e8506d0a`, found
in all-next and platform-next.

## Phase 1: Commit message

- **Step 1.1 Record:** Subsystem is `platform/x86: asus-armoury:`. The
  verb is "add … quirk". It adds per-model power-limit data for the ASUS
  G533QS.
- **Step 1.2 Record:**
  - Tags: author SoB from Marco Scardovi; `Link: https://patch.msgid.lin
    k/20261021070948.19916-7-scardracs@disroot.org`; Reviewed-by and SoB
    from Ilpo Järvinen, the pdx86 maintainer.
  - There are no Reported-by, Tested-by or Fixes: tags.
- **Step 1.3 Record:** The limits come from ASUS's own ThrottleGear XML
  configuration for this machine. The message gives no crash or symptom
  description.
- **Step 1.4 Record:** This is not a hidden code fix. It is a per-model
  hardware table entry, the same class as a device ID or quirk. What it
  changes for users: the power-limit settings on a G533QS go from broken
  (`-ENODEV`) to working.

## Phase 2: Diff analysis

- **Step 2.1 Record:**
  - One file changes, `drivers/platform/x86/asus-armoury.h`, with 13
    lines added and none removed.
  - It is a data-only insertion into the `power_limits[]` table. No
    functions change.
- **Step 2.2 Record:**
  - Before: `dmi_first_match(power_limits)` finds no entry for a G533QS.
    `init_rog_tunables()` logs "No matching power limits found for this
    system" and leaves the tunables unset (NULL).
    - `asus_fw_attr_add()` still creates the power-limit attribute
      groups when the firmware reports them, because `should_create`
      stays true.
    - Their show/store functions then return `-ENODEV` (the
      `__ROG_TUNABLE_*` macros check `if (!tunables …) return -ENODEV`).
  - After: the table matches. The AC tunables get min 15 / max 80 for
    PL1 and PL2, and the attributes become usable within those bounds.
- **Step 2.3 Record:** Category (h), a hardware workaround / DMI quirk
  table entry.
- **Step 2.4 Record:**
  - The change is obviously correct and uses only struct fields that
    already exist in 7.3 (`ppt_pl1_spl_*`, `ppt_pl2_sppt_*`).
  - `init_rog_tunables()` only stores values in memory and does not
    write to firmware at boot. Nothing changes on the machine until
    userspace writes a value.
  - No other table entry is a substring of "G533QS", and no entry
    contains it, so no other machine's matching changes.
  - Regression risk is effectively nil.

## Phase 3: Git history

- **Step 3.1 Record:** The table and driver come from `f99eb098090e4`
  ("move existing tunings to asus-armoury module"), first released in
  v6.19. Both are present in 7.3.
- **Step 3.2 Record:** There is no Fixes: tag to follow.
- **Step 3.3 Record:**
  - This is patch 6/7 in a v4 series of independent per-model entries:
    G713QR, FA608PM, FA608UH, FA608UP, GA402NV, G533QS, GU605CM.
  - Earlier post-7.3 entries (GA401IHR, G713QR) appear only as trailing
    context lines. They are not functional prerequisites.
- **Step 3.4 Record:** The author is a regular contributor to this
  driver, with four commits including `100c0e14fdbb2`, which is already
  in 7.3.6. The maintainer reviewed and applied the patch.
- **Step 3.5 Record:** There are no code dependencies; the entry stands
  on its own.

## Phase 4: Mailing list

- **Step 4.1 Record:**
  - `b4 dig -a` finds v3 (2026-10-16) and v4 (2026-10-21). The applied
    version is v4.
  - The cover letter (sent in-thread because of a mail-provider problem)
    says v2 fixed grammar, v3 added nv_tgp data for the FA608 entries,
    and v4 fixed indentation and added GU605CM.
  - It also says the models were requested by users in an asusctl issue
    (OpenGamingCollective/asusctl#124).
- **Step 4.2 Record:** Ilpo Järvinen (maintainer) replied that all seven
  were applied, and listed `eb588e8506d0a` for 6/7. Nobody raised
  objections.
- **Step 4.3 Record:** There is no bug report beyond the user requests
  in that asusctl issue.
- **Step 4.4 Record:** The other six patches in the series are
  independent table entries; none is needed for this one.
- **Step 4.5 Record:**
  - No stable-list discussion of asus-armoury table entries turned up,
    and AUTOSEL has never proposed one.
  - The stable-queue shows only two asus-armoury fixes ever released,
    and no table entries.
  - A comparable board-table addition, `hp-wmi: add OMEN board 8A17
    thermal profile support`, did ship in 7.3.6.

## Phase 5: Code semantics

- **Step 5.1 Record:** The data is consumed by `init_rog_tunables()`
  (through `dmi_first_match`), `asus_fw_attr_add()` and
  `has_valid_limit()`, and by the `__ROG_TUNABLE_*` show/store
  functions.
- **Steps 5.2–5.3 Record:** Module init runs `init_rog_tunables()`. The
  table is then read by the firmware-attributes sysfs handlers, which
  validate values against it and then make WMI calls.
- **Step 5.4 Record:** Root reaches it through `/sys/class/firmware-
  attributes/asus-armoury/attributes/ppt_*`. It only applies on a
  G533QS.
- **Step 5.5 Record:** There are dozens of identical sibling entries,
  including G713QR upstream with the same 15/80 values.

## Phase 6: Local tree

- **Step 6.1 Record:** The driver and table are both in v7.3.6. There is
  no existing G533QS entry.
- **Step 6.2 Record:**
  - `git apply --check` fails at the default context because the G713QR
    and GA401IHR context lines are missing in 7.3.
  - `patch -p1 --dry-run` succeeds: "Hunk #1 succeeded at 1217 with fuzz
    1 (offset -10 lines)". That lands between two complete entries,
    which is a valid spot because the table's order does not matter for
    distinct strings.
- **Step 6.3 Record:** There is no earlier or alternative fix for this
  machine.

## Phase 7: Subsystem

- **Step 7.1 Record:** platform/x86 (ASUS laptops). Criticality is
  PERIPHERAL: it affects G533QS owners only.
- **Step 7.2 Record:** The driver is very active (about 40 entries added
  since 6.19), and 7.3.6 already carries asus-armoury and asus-wmi
  fixes.

## Phase 8: Impact and risk

- **Step 8.1 Record:** Affected users are owners of this one laptop
  model.
- **Step 8.2 Record:** Every boot on a G533QS is affected: the
  attributes are present but unusable.
- **Step 8.3 Record:** The failure mode is lost functionality (power-
  limit tuning returns `-ENODEV`), not a crash. Severity is LOW-MEDIUM.
- **Step 8.4 Record:**
  - Benefit: power-limit tuning works on hardware the driver already
    supports, which users asked for.
  - Risk: close to zero. The entry is data only, DMI-scoped to one
    model, and makes no firmware writes at init.
  - The ratio is favourable.

## Phase 9: Synthesis

- **Step 9.1 Record:**
  - For backporting: a pure quirk-table entry for existing hardware,
    maintainer-reviewed, user-requested, with values from the vendor's
    config, and comparable to the hp-wmi board entry already in 7.3.6.
  - Against: it is enablement rather than a crash fix, and no earlier
    asus-armoury table entries have gone to stable.
  - Unresolved: no tester confirmed the 15–80 W values on real hardware.
- **Step 9.2 Record:**
  1. Obviously correct and tested: PASS. It is trivial data, though
     there is no Tested-by.
  2. Fixes a real issue for users: PASS. The attributes return `-ENODEV`
     on this model.
  3. Important issue: FAIL on severity alone (no crash or corruption),
     but the quirk exception covers it.
  4. Small and contained: PASS. 13 lines of data.
  5. No new features or APIs: PASS. The sysfs ABI already exists in 7.3;
     only the per-model data is new.
  6. Applies to the local tree: PASS. Fuzz 1, needs a context-only
     adjustment.
- **Step 9.3 Record:** Exception category: hardware quirk / DMI table
  entry for an existing driver.
- **Step 9.4 Record:** YES.

## Verification

- [Phase 1] `git show eb588e8506d0a`: tags are as listed above; Ilpo
  Järvinen gave Reviewed-by and SoB.
- [Phase 2] Read `__ROG_TUNABLE_SHOW/RW` in `asus-armoury.h`: they
  return `-ENODEV` when the tunables are NULL.
- [Phase 2] Read `asus_fw_attr_add()`: the attributes are created when
  there are no AC tunables.
- [Phase 2] Read `init_rog_tunables()`: it logs a warning when nothing
  matches and sets only in-memory values, with no devstate writes.
- [Phase 2] Shell loop over every `DMI_BOARD_NAME` string: no substring
  collision with "G533QS".
- [Phase 3] `git log --diff-filter=A`: the driver came from
  `f99eb098090e4`, in `platform-drivers-x86-v6.19-1`.
- [Phase 3] `git log 5b05bb3f6c571..eb588e8506d0a`: 16 post-7.3 commits;
  this one is self-contained.
- [Phase 4] `b4 dig -a`: v3 and v4 found; v4 is the one applied.
- [Phase 4] `lei` thread fetch: the cover letter cites asusctl#124; the
  maintainer's applied-notice lists `eb588e8506d0a`; there are no
  objections.
- [Phase 4] `lei` searches: no AUTOSEL or stable discussion of asus-
  armoury table entries. `releases/7.3.6` contains the hp-wmi OMEN 8A17
  board entry.
- [Phase 6] `git describe`: v7.3.6. `patch --dry-run`: applies with fuzz
  1 at line 1217. `git apply --check`: fails at the default context.
- UNVERIFIED: whether the 15–80 W PL1/PL2 limits are correct on real
  G533QS hardware (they come from the vendor XML, per the commit
  message).

**YES**

 drivers/platform/x86/asus-armoury.h | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
index 16718eb5af6d4..e324de8c06cf7 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -1120,6 +1120,19 @@ static const struct dmi_system_id power_limits[] = {
 			.requires_fan_curve = true,
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "G533QS"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.ppt_pl1_spl_max = 80,
+				.ppt_pl1_spl_min = 15,
+				.ppt_pl2_sppt_max = 80,
+				.ppt_pl2_sppt_min = 15,
+			},
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "G713QR"),
-- 
2.53.0

