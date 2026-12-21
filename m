Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874879;
	b=lFf6LrzSSXFwdqD37mtq6+k0gYVRHiIDsIrcygnXPfE/kmzO+HwxPMgq6chD1z4FX4Yz
	 pjt0Xnp/QmU96jWRQT86z2ta2koPZvs5aUvjz5kNq82BbqijOIjRgoyrcJZch4bIrnq83
	 i1i1ROiS9O8gXTBnPWJuK58VR+S8xpjlhBPmkvLbFR7qLcMqj5o9P3wDxlpIGU8U9dS5l
	 413WSwBUAws2bNANNMBVHqLuQIYFeoZRoFvPki2KIfgZPIAW42kIBlOJ/in2F28/iUuM0
	 E83i0Olnr/2fYYZliRb1tB4sAbFQ+nqRjq3jSA49Rw0vs3JulSsxcZCEfvQQiDr5Ezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=KUfytbsi0kIxGZ/50dat7pmvlUb84u0XZdDpx9MjqfM=;
	b=CUykM+jTQODEpFv7nDWeb2iKiSEcWpYtKxmtY9jDZBttuuac4bKxodlfFduswMEktXPV
	 Zw9QuGHZP49W/lp+xO3XCVGGgFC6m8FUyIeYAN0pTROOiIIU+BHsBoiu72ailD+CnaS8g
	 AD6WB6ZCoklMSeSlE6fAZYRcy/DISoTrdJQp5JhyGKU0g2Kcxp+wYC1FnilzVqblelKEV
	 s2dhf4qtCvdUjVUltieoqB2/AramI5NQ9UWy6hImTFuUf6CgIOtSFkDfz2NYJQI83fVbj
	 uQHiA2TM93rYThksU2KoV09FogJ1urDJMXdj+dlsc9X03eb2FKOwVc6XF0jzimn4suw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF2qtV50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6386084F2A;
	Mon, 21 Dec 2026 17:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF2qtV50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29361F000DE;
	Mon, 21 Dec 2026 17:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874878;
	bh=KUfytbsi0kIxGZ/50dat7pmvlUb84u0XZdDpx9MjqfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZF2qtV50ESjCquwQqmkWa8uChjvFnJN18QAe6DjROrD4Vq5t7kPPNQ/Tpuxq1L+4V
	 1I9rCdnOauozNWROMqXLPYX8WMr4Epp6aAitdc4rjWwvh/uIeS+wtczK19+IdnXkNl
	 90p9KwNEjQ9j4tQY+L7NvQnflQdrD8hd4Jx9Ma+NDE8FAv2VCbik07auVJF+rqVxGR
	 Man8lkCe0GqUXfajqYLBXbfsKqHpg6HkZ3y8bjr8mAfdN77OXmmTt7tE+cT4h0gtzl
	 2XqgfB6gHhGhUOwk6aqFzdxU/7ptYmeHMGEXk4QoSDOe/qIdCfPd9O+YHzbKRYhj7J
	 4lXAR6vUsPHaQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Antheas Kapenekakis <lkml@antheas.dev>,
	Tiago Silva <tiago.paulo@live.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: ayaneo-ec: Add AYANEO 2S charge control
Date: Mon, 21 Dec 2026 12:03:49 -0500
Message-ID: <20261221171316.1184659-914-sashal@kernel.org>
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

From: Antheas Kapenekakis <lkml@antheas.dev>

[ Upstream commit 9f7e4762f8200691e50c3fb5f74d06e834bf11e0 ]

The AYANEO 2S uses the same EC fan interface as the AYANEO 2 and
additionally supports charge limiting. Add an exact match ahead of the
broader AYANEO 2 match so the charge-control quirk is selected.

Reported-by: Tiago Silva <tiago.paulo@live.com>
Signed-off-by: Antheas Kapenekakis <lkml@antheas.dev>
Link: https://patch.msgid.link/20260920185759.3426627-1-lkml@antheas.dev
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: backport to 7.3.6. This is a hardware quirk entry: one
DMI line for a device the driver already binds to, and it turns on
charge control code that already exists for other Ayaneo models.

## Phase 1: Commit message

- **1.1** `platform/x86: ayaneo-ec:`, verb "Add". It gives the AYANEO 2S
  the charge-limit quirk instead of the fan-only quirk.
- **1.2** Tags: Reported-by Tiago Silva (a user); Reviewed-by and
  committed by Ilpo Järvinen (pdx86 maintainer); Link to a v1 patch. No
  Fixes:, Tested-by, syzbot or Cc: stable.
- **1.3** The 2S has the same EC fan interface as the AYANEO 2 and also
  supports charge limiting. The broad `DMI_MATCH(DMI_BOARD_NAME, "AYANEO
  2")` is a substring match, so the 2S hits it and gets `quirk_fan`. The
  exact match placed ahead of it gives the 2S `quirk_charge_limit`.
- **1.4** Not a crash fix in disguise. It enables hardware: the 2S
  currently gets only part of the driver's functionality.

## Phase 2: Diff

- **2.1** One file, +7/-0, one new entry at the head of `dmi_table[]`.
- **2.2** Before: on a 2S, `dmi_first_match()` returns the "AYANEO 2"
  entry, so fan control works and there is no charge control. After: the
  exact "AYANEO 2S" entry matches first, so fan control is unchanged and
  the battery hook for the `charge_behaviour` extension is registered.
- **2.3** Category (h), a DMI quirk table entry.
- **2.4** Obviously correct. `DMI_EXACT_MATCH` cannot match any other
  board, so only 2S behaviour changes. On a 2S, the new code is the
  existing `quirk_charge_limit` paths already used by AIR, AIR 1S, AIR
  Pro, KUN and AB05-Mendocino:
  - EC reg 0x1e read/write on sysfs access;
  - a read at hibernate freeze;
  - a write at restore if charging was inhibited.

## Phase 3: Git history

- **3.1** The DMI table came from 02c15e3ddcc5a ("Move Ayaneo devices
  from oxpec to ayaneo-ec", v6.19 cycle). oxpec also matched "AYANEO 2"
  as a substring with fan-only data, so the 2S never had charge control.
  This is not a regression fix.
- **3.2** No Fixes: tag to follow.
- **3.3** File history in this tree: 70a4a815d9b74, 536522f0355cf,
  6d710ec358422, e921a8b4dea50, 02c15e3ddcc5a, 2643187ccb862, all in
  v6.19. Upstream the commit is 9f7e4762f8200, merged through `platform-
  drivers-x86-v7.4-1`. It is standalone, not part of a series.
- **3.4** Antheas Kapenekakis wrote the driver and does most
  Ayaneo/oxpec work.
- **3.5** No prerequisites. `quirk_charge_limit`, `DMI_EXACT_MATCH` and
  the battery-hook path all exist here, and `git apply --check` passes
  cleanly on v7.3.6.

## Phase 4: Mailing list

- **4.1** `b4 dig -a`: only v1 exists. The thread is the patch plus
  Ilpo's b4 "applied to review-ilpo-next" note, with the reporter on Cc.
  No objections, no NAK, no stable discussion.
- **4.2** Sent to Hans de Goede and Ilpo with platform-driver-x86 on Cc;
  Ilpo reviewed and applied it.
- **4.3** The user report itself isn't on lore. Reported-by shows a real
  2S owner asked for it.
- **4.4** Standalone. Related: eb8f1e3e8ee10 added a 2S panel-
  orientation quirk.
- **4.5** No stable-specific discussion found.

## Phase 5: Code semantics

`ayaneo_ec_probe()` → `dmi_first_match(dmi_table)` → `data->quirks`.
Only on a match does `has_charge_control` register
`devm_battery_hook_register()` → `ayaneo_add_battery()` →
`power_supply_register_extension()`. Userspace reaches it through the
battery's `charge_behaviour` attribute (auto / inhibit-charge).
`ayaneo_freeze()` and `ayaneo_restore()` honour the same flag. Ordering
matters because `dmi_first_match()` returns the first hit, and the patch
puts the 2S entry first.

## Phase 6: This tree

- **6.1** v7.3.6 has the driver and the exact DMI table context from the
  diff. A 2S binds today as fan-only.
- **6.2** Applies cleanly.
- **6.3** No 2S entry exists in this tree.

## Phase 7: Subsystem

A platform/x86 handheld EC driver, peripheral. 7.3.y already takes
board-specific entries in this directory, e.g. "hp-wmi: Add OMEN board
8A17 thermal profile support" and "amd/pmf: Add AMDI0112 ACPI ID".

## Phase 8: Impact and risk

- **8.1** Only AYANEO 2S owners are affected.
- **8.2** On a 2S, the driver loads at boot and charge control becomes
  available.
- **8.3** Without it, 2S users can't inhibit charging (battery longevity
  on a handheld often left plugged in). Functional gap, low-to-medium
  severity, no crash.
- **8.4** Benefit is moderate for that device. Risk is very low: seven
  lines, an exact DMI match, and the same EC register and code path as
  five other Ayaneo models.

## Phase 9: Synthesis

**For:** the hardware-quirk/device-enablement exception; a user report;
reviewed and applied by the subsystem maintainer; written by the driver
author; cannot affect other machines; clean apply with no dependencies;
matching precedent in 7.3.y.

**Against:** it isn't a bug fix in the strict sense (it adds capability
on a supported device), and there is no Tested-by.

**Unresolved:** whether the 2S EC really implements reg 0x1e with the
same values. This rests on the author's statement and the user report.

Stable rules:
1. Obviously correct: PASS
2. Real user issue: PASS (as hardware enablement, reported by a user)
3. Important: FAIL in the strict sense, but covered by the quirk
   exception
4. Small: PASS (+7)
5. No new API: PASS (an existing sysfs property, now on one more device)
6. Applies: PASS

Exception category: hardware quirk / DMI table entry for an existing
driver.

**Decision:** the change only touches AYANEO 2S machines and uses tested
code paths. It is the kind of DMI quirk addition stable routinely takes.

## Verification

- [Phase 1] Read the commit message: Reported-by Tiago Silva, Reviewed-
  by and SoB Ilpo Järvinen, Link to the v1 patch; no Tested-by or
  Fixes:.
- [Phase 2] Read the diff and `drivers/platform/x86/ayaneo-ec.c` in the
  tree: the probe uses `dmi_first_match()`, and charge control is gated
  only by `quirks->has_charge_control`, which `quirk_charge_limit` sets.
- [Phase 2] Confirmed the existing "AYANEO 2" entry uses `DMI_MATCH`
  (substring), so a 2S currently gets `quirk_fan`.
- [Phase 3] Ran `git describe --contains` on 70a4a815d9b74,
  6d710ec358422 and 02c15e3ddcc5a: all in platform-drivers-x86-v6.19-1.
- [Phase 3] Checked the oxpec DMI entries removed in 02c15e3ddcc5a:
  "AYANEO 2" was a substring match with `aya_neo_2` there too, so this
  is not a regression fix.
- [Phase 3] Found the upstream commit 9f7e4762f8200 in linux-next; it
  came in through the merge of `platform-drivers-x86-v7.4-1`.
- [Phase 3] `git merge-base --is-ancestor 9f7e4762f8200 HEAD`: not in
  this tree.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6: clean.
- [Phase 4] `b4 dig -a`: v1 only. The saved thread has the patch plus
  Ilpo's applied note, with no objections.
- [Phase 5] `git grep "AYANEO 2"`: only the ayaneo-ec entry and the drm
  panel-orientation quirk.
- [Phase 6] `git describe HEAD` = v7.3.6; the file and the table context
  match the diff.
- [Phase 7] `git log v7.3..HEAD -- drivers/platform/x86/`: board-
  specific additions are present (the hp-wmi 8A17 entry and the AMDI0112
  ID).
- UNVERIFIED: that the 2S EC implements charge register 0x1e with the
  same 0xaa/0x55 values. Based on the author's claim and the user
  report; there is no Tested-by.

**YES**

 drivers/platform/x86/ayaneo-ec.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/ayaneo-ec.c b/drivers/platform/x86/ayaneo-ec.c
index 41a24e0912486..81dac81262e7e 100644
--- a/drivers/platform/x86/ayaneo-ec.c
+++ b/drivers/platform/x86/ayaneo-ec.c
@@ -76,6 +76,13 @@ static const struct ayaneo_ec_quirk quirk_ayaneo3 = {
 };
 
 static const struct dmi_system_id dmi_table[] = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "AYANEO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "AYANEO 2S"),
+		},
+		.driver_data = (void *)&quirk_charge_limit,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "AYANEO"),
-- 
2.53.0

