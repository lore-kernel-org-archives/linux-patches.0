Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873886;
	b=bP0v2cH+U7eQ1IgjuyTfKwP0/8sHsA3XIlzqEg5JqDo4JXcGuYLvX1QzFS+rBbCLlppN
	 dgSvBDPQGhEPr3dqLdwkQf0fLxr6ZPnDqtCzKrARAiBqxvETGH9VdzEI4+wSEU1kWV/BL
	 kBudlQE5l2/F/T4wHdzIjaZD96wVEMp+2Ko2qCkhTR3NxGSnjcfGZW9xCb9CStyrAFPID
	 IhujwK0+/a0wXvYXI5vD94jTahuzRNhBnl2gdCR7/9szK17a+AthPyVTW5Mi6LVR+FvHB
	 gaJsPYpJ/wJVsmjKRLiqugs8P1VavHnbaUSv5dh5TN7gN1fOIVdOCsG5iXF5rekZonw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=wGKacmlV7xGMQaiFDQNQ18XPQyxejXUgOPCYeJzbz50=;
	b=yGXdwTGswE56FNkbrbXyNjuBxXXISMJPLIK4L6UfXmyHkQVpfmdj6i0mtn+597u/YUX8
	 InSl/mqecAea5Mho43zHor+adRRUs1qrgi9TWwhLYIJcyWxgBb0JdKilbZtt1/mF4kM3K
	 mFmQbYBuG03wf0ERfsMwwpWLpLQzsw82eYqli2AvFwmxhE28f/BuEGydpW6ZumDsNV5qB
	 9R0mfyf/232WWcskuTbW3NwCm0rIO/ZlvSEGuT9BD6msDlaKcm6QHxtdWydLpYCdF7wH4
	 CHSbisKDnlHnNQhAPSEk+4W8qVzx0yuOsAG29sQJuYsbNiuQgoHYl6BM1uv0ndmd7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3EXW+TP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595966073502;
	Mon, 21 Dec 2026 17:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3EXW+TP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A271F000DA;
	Mon, 21 Dec 2026 17:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873885;
	bh=wGKacmlV7xGMQaiFDQNQ18XPQyxejXUgOPCYeJzbz50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e3EXW+TPQ44biwZJLy2h3PGEPbwwAgFErUKAzFiSdoNYThJZho+PgHa5fd29ERTMH
	 f2NXGtuiKHYyAhSj8pmWeclVvYlHu3L0vR/mB6k52UhPAsGSxRTzGLMc91v/fnMg/2
	 rDbNJw0EPAfO0hCQOE1qy7TfyhpNWpQJRlSQprjEMWQaOqyrvR+OByNWWybxXa8I6M
	 sKiicEJ9aMMaNhK7GeS71TeMGmYAuvSt9cMDGotxoGHoVt55afTEm3SCHdqi8jH1Up
	 kv77i30+tQMRIaqAJQlPQuYY0e7EVhxgAWQlPKHN6LCACDaPwUSlVBWIPD7sJkcleD
	 9FeSJFkLWenVQ==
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
Subject: [PATCH AUTOSEL 7.3] platform/x86: asus-armoury: add power limits quirk for G614FM
Date: Mon, 21 Dec 2026 11:54:48 -0500
Message-ID: <20261221171316.1184659-373-sashal@kernel.org>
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

[ Upstream commit d7fc7bb66283476ceab2c8e39b03f66842f7d230 ]

Add a power limits quirk entry for the ASUS G614FM laptop.
The limits are extracted from the device's ThrottleGear XML
configuration.

Signed-off-by: Marco Scardovi <scardracs@disroot.org>
Link: https://patch.msgid.link/4d561b599712eeb483c2d1f7c042827c6f8c8719.1789794282.git.scardracs@disroot.org
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# platform/x86: asus-armoury: add power limits quirk for G614FM
(upstream d7fc7bb66283) → 7.3.y

My verdict is YES. This is a pure-data DMI quirk entry for one laptop
model in an existing driver, and it applies cleanly to v7.3.6. Without
the entry, a G614FM shows the PPT tunables in sysfs, but every read and
write of them returns -ENODEV.

## Phase 1: Commit message

**Step 1.1.** Record: [platform/x86: asus-armoury] [add] [a DMI power-
limits table entry for the ASUS G614FM].

**Step 1.2.** Record: Signed-off-by Marco Scardovi (author). Reviewed-by
and Signed-off-by Ilpo Järvinen, the pdx86 maintainer. A Link: to the v2
submission. There is no Fixes:, Reported-by:, Tested-by: or Cc: stable
tag.

**Step 1.3.** Record: the limits come from the laptop's ASUS
ThrottleGear XML. No crash or trace is described. The issue is missing
per-model data, so power tuning does not work on this laptop.

**Step 1.4.** Record: this is not a disguised bug fix. It is a hardware
quirk/ID-style table addition.

## Phase 2: Diff analysis

**Step 2.1.** Record: one file, `drivers/platform/x86/asus-armoury.h`,
+32/-0. The only thing touched is the static `power_limits[]`
`dmi_system_id` table. No function changes.

**Step 2.2.** Record: before, `dmi_first_match(power_limits)` finds
nothing for board "G614FM". `init_rog_tunables()` logs "No matching
power limits found" and returns 0 (`asus-armoury.c:1032-1035`). In that
case `ac_rog_tunables` is NULL, so `asus_fw_attr_add()` still creates
every power attribute whose WMI devstate exists (`asus-armoury.c:977`).
The show/store macros then return -ENODEV whenever `!tunables ||
!tunables->power_limits` (`asus-armoury.h:228`, `:242`, `:261`, `:278`).

After the patch, the table entry supplies the AC/DC min/max/default
values:
- `pl1_spl`, `pl2_sppt` and `pl3_fppt` become writable within those
  bounds.
- `nv_dynamic_boost` and `nv_temp_target` also get bounds.
- Attributes left with a max of 0 (`apu_sppt`, `platform_sppt`,
  `nv_tgp`) are not created, through `has_valid_limit()`.
- `requires_fan_curve = true` gates PPT writes behind an active custom
  fan curve (`armoury_set_devstate()`, `asus-armoury.c:223-235`).

**Step 2.3.** Record: category (h), a hardware quirk / DMI match table
entry.

**Step 2.4.** Record: the entry is a copy of the existing G614FP entry
without the `nv_tgp` fields, and it sits between G614FP and G614FR. Only
the G614FM board matches it. The fan-curve gating and the min/max checks
in `armoury_attr_uint_store` still apply. Regression risk is very low.

## Phase 3: Git history

**Step 3.1.** Record: the table and its consumer came with the driver in
f99eb098090e4 ("move existing tunings to asus-armoury module", v6.19
merge window). The neighbouring G614FP entry is d2723918d51b2.

**Step 3.2.** Record: there is no Fixes: tag. That is expected for a new
table entry.

**Step 3.3.** Record: the file's history is dozens of standalone "add
support for <model>" and "add power limits quirk for <model>" commits.
Upstream, this commit sits on top of c58bd28e12ee1 (GX651AR) and
f03ec815842c4 (GA401IHR). It needs neither one: its context is only the
G513R/G614FP entries, which are already in this tree.

**Step 3.4.** Record: the author has a run of similar single-model quirk
commits upstream: GU605CM, G533QS, GA402NV, FA608UP, FA608UH, FA608PM
and G713QR. The author is a contributor, not the maintainer. The
maintainer reviewed and applied the patch.

**Step 3.5.** Record: no prerequisites. Every struct field it uses
(`ppt_pl*_def`, `nv_*`, `requires_fan_curve`) already exists in `struct
power_limits` / `struct power_data` in this tree (`asus-
armoury.h:310-342`).

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -a` finds two revisions.
- v1 (2026-08-28) used `DMI_EXACT_MATCH`, was placed in the wrong spot
  and was badly indented.
- Ilpo pointed out those problems on 2026-09-18.
- v2 (2026-09-19) switched to `DMI_MATCH`, moved the entry next to the
  other G614 models and added `requires_fan_curve`.
- v2 is the committed version. Ilpo applied it on 2026-10-05 (b4-ty).

There were no NAKs and nobody mentioned stable.

**Step 4.2.** Record: recipients were Ilpo, Hans de Goede, Corentin
Chary, Denis Benato, Luke Jones, platform-driver-x86 and LKML. The right
maintainers were covered.

**Step 4.3.** Record: there is no separate bug report. The data source
is the vendor XML.

**Step 4.4.** Record: a standalone 1/1 patch.

**Step 4.5.** Record: a lore search of the stable list for asus-armoury
found only "fix mini-LED mode get/set on MODE2 devices" (7.0) and
"Prevent disabling dGPU when in use" (7.3). No model entries have been
posted for stable, and nothing argues against them.

## Phase 5: Code semantics

**Step 5.1.** Record: no functions are changed. The data is consumed by
`init_rog_tunables()`, `asus_fw_attr_add()`/`has_valid_limit()` and the
`ASUS_ATTR_GROUP_ROG_TUNABLE` show/store handlers.

**Step 5.2.** Record: `init_rog_tunables()` runs once at module init.
The handlers are reached through the firmware-attributes sysfs files
`/sys/class/firmware-attributes/asus-armoury/attributes/ppt_*`, which
root writes.

**Step 5.3.** Record: the store path calls `armoury_attr_uint_store`
with bounds, which calls `armoury_set_devstate` (fan-curve gate), which
calls `asus_wmi_set_devstate`.

**Step 5.4.** Record: the effect is only reachable on a machine whose
DMI board name contains "G614FM".

**Step 5.5.** Record: no other entry is a prefix of "G614FM". The only
G614 entries are G614FP, G614FR, G614J and G614PR, so `DMI_MATCH`
substring matching does not hit another entry first.

## Phase 6: This tree

**Step 6.1.** Record: `git describe` gives v7.3.6. The driver and table
are present, and there is no G614FM entry.

**Step 6.2.** Record: `git apply --check` of the upstream patch succeeds
(hunk at offset -41). It is a clean apply.

**Step 6.3.** Record: no G614FM handling exists yet. The only asus-
armoury commit in v7.3..HEAD is 100c0e14fdbb2 (the dGPU fix).

## Phase 7: Subsystem

**Step 7.1.** Record: x86 platform driver for ASUS ROG laptops.
Criticality is PERIPHERAL (one laptop model).

**Step 7.2.** Record: very active development, mostly per-model table
additions.

## Phase 8: Impact and risk

**Step 8.1.** Record: owners of the ASUS ROG Strix G16 G614FM.

**Step 8.2.** Record: every boot on that model. Today the user sees PPT
attributes whose reads and writes all fail with -ENODEV. Using them
needs root.

**Step 8.3.** Record: missing hardware functionality (CPU/GPU power
tuning does not work). No crash or corruption. Severity is LOW–MEDIUM,
which is typical for a quirk/ID addition.

**Step 8.4.** Record: the benefit is moderate for affected users. The
risk is negligible: pure data, one DMI match, bounded writes, and fan-
curve gating like the other G614 entries.

## Phase 9: Synthesis

**Step 9.1. Evidence.**
- For:
  - It is an exception-category table addition to an existing driver.
  - It applies cleanly with no dependencies.
  - The maintainer reviewed it, and it went through a review-driven v2.
  - The values mirror the G614FP entry.
  - Only one machine can match it.
- Against:
  - It enables functionality rather than fixing a crash.
  - I found no stable precedent for asus-armoury model entries; earlier
    ones were not backported.
- Unresolved: I could not check that the numbers match the real
  ThrottleGear XML.

**Step 9.2. Stable rules checklist.**
1. Obviously correct and tested: PASS. Data copied from the sibling
   model, maintainer-reviewed. There is no Tested-by.
2. Fixes a real bug that affects users: PASS, in the quirk sense. The
   model's tunables are exposed but unusable.
3. Important issue: FAIL in the strict sense. This rests on the quirk
   exception, not on severity.
4. Small and contained: PASS. 32 data lines in one table.
5. No new features or APIs: PASS. The sysfs interface already exists;
   only per-model data is added.
6. Applies to this tree: PASS. Clean apply was verified.

**Step 9.3.** Record: hardware quirk / DMI ID entry for existing
hardware in an existing driver.

**Step 9.4.** This is an allowed exception (quirk/ID addition), with
negligible regression risk for anyone except G614FM owners, who get
working power tuning.

## Verification
- [Phase 1] Read the upstream commit d7fc7bb662834 on origin/master:
  tags as listed. First appears at next-20261016.
- [Phase 2] Read `init_rog_tunables()`, `asus_fw_attr_add()`,
  `has_valid_limit()`, `armoury_set_devstate()` and the
  `__ROG_TUNABLE_*` macros. Confirmed that an unmatched board gives
  -ENODEV on the power attributes and that the entry adds bounds plus
  fan-curve gating.
- [Phase 3] Driver added by f99eb098090e4 (contained in platform-
  drivers-x86-v6.19-1). The G614FP entry is d2723918d51b2 and is in this
  tree. All struct fields used exist (`asus-armoury.h:310-342`).
- [Phase 4] `b4 dig -a`: v1 on 2026-08-28, v2 on 2026-09-19, v2 applied
  2026-10-05 by Ilpo. Read the thread: review comments were about
  placement and the match macro, no NAKs, no stable discussion.
- [Phase 4] A lei search of the stable list for asus-armoury found only
  two fix backports (mini-LED MODE2 and dGPU) and no model entries.
- [Phase 4] Stable branches 7.0.y, 7.1.y and 7.2.y carry no asus-
  armoury.h changes beyond their base, so there is no precedent for
  model entries.
- [Phase 5] Grepped `DMI_BOARD_NAME "G6…"` entries. Nothing matches
  before the new G614FM entry.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  upstream patch succeeds (offset -41).
- UNVERIFIED: whether the limit values match the vendor's ThrottleGear
  XML, and whether a G614FM user has tested this on real hardware.

**YES**

 drivers/platform/x86/asus-armoury.h | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
index d605af2fdaa10..7134f80c0c427 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -2029,6 +2029,38 @@ static const struct dmi_system_id power_limits[] = {
 			.requires_fan_curve = true,
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "G614FM"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 30,
+				.ppt_pl1_spl_max = 120,
+				.ppt_pl2_sppt_min = 65,
+				.ppt_pl2_sppt_def = 140,
+				.ppt_pl2_sppt_max = 165,
+				.ppt_pl3_fppt_min = 65,
+				.ppt_pl3_fppt_def = 140,
+				.ppt_pl3_fppt_max = 165,
+				.nv_temp_target_min = 75,
+				.nv_temp_target_max = 87,
+				.nv_dynamic_boost_min = 5,
+				.nv_dynamic_boost_max = 15,
+			},
+			.dc_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 25,
+				.ppt_pl1_spl_max = 65,
+				.ppt_pl2_sppt_min = 25,
+				.ppt_pl2_sppt_max = 65,
+				.ppt_pl3_fppt_min = 35,
+				.ppt_pl3_fppt_max = 75,
+				.nv_temp_target_min = 75,
+				.nv_temp_target_max = 87,
+			},
+			.requires_fan_curve = true,
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "G614FP"),
-- 
2.53.0

