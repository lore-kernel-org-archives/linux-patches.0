Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874265;
	b=zDLu3ELt/qUKA3M9e7tW8jfWpfP8FyqlyyzDokJgiCDu7n2rb10HVOj6FCuPhn6xgDzG
	 us7hj4QC2Ch/tAYlS6QQuXYFvrJ+MVu2/Q/y2Y0WdBcSBMA33jBQm7zs4/qQaLISN4hhn
	 zLDmDlv5aJDwwAWHEsZ0CX40xcUA0UNI/Dg/8F7/37ixizEyE4v6askKLabrs5RU5PN4a
	 iJlHxEfIXlcc+PPjg5oXgqyH/QjWKwSH0VwbP3mcvyOc4VG8OUiuPJErqVGzH7s9gSyc2
	 2r3XsvNlXa0f8z9ExgCs+X/H7Iu5tEspHfz9n+/Ekmvq9Vh7rIz4msSleNH41Mz4pLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=qxOecDsjv4PDDn1TYDrjSo4WkdTTLKuj+epLIy3XNRc=;
	b=FIVjIyAmOUSEfOoNbWCW56VUbG2x78S783pPIQ6ZPzYQprM5KN1veSjSxZ8q9SqfKJlV
	 j8+V99JOGS4jIZsLRj0bPaMKeAgRv6sJNdm/YwBjemmVWNRWls5bmphlwmU52xM8+H+Uu
	 oTXjSOxAP4XWWxGrg9LmKnHy+sLyIMCCJAk0fmjO8dG19wax1qif2J9fBFm0IPuonCgQe
	 Vf+iWBLy3taad1cjB7Ztt7KtzUHZER/ceN4tqkCNcsp/5K+aplt50dQuYjqJNuXnJ2FrN
	 CpwM8s+zFtpd2Z782GSa6sj+z8KOoBiIQMRf7HpxH5lWh5TPWEfmLBSCiox53/13GMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NAbe7i/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7A160987F1;
	Mon, 21 Dec 2026 17:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAbe7i/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640B31F000D9;
	Mon, 21 Dec 2026 17:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874265;
	bh=qxOecDsjv4PDDn1TYDrjSo4WkdTTLKuj+epLIy3XNRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NAbe7i/cWjrgLdoBklIJ0VzUoOuWflCZcfx1/Ffznyj7nuEEw2Tkd2rGgUToV9L+r
	 i8GB4w8PGpCkUSjpst1dxphcvav0QAEmXX7+s2RYj8aJ1svOSXpdXT4RidMaAxWkX4
	 9ujrtZFcfsXlTVWHTmI8UP/3DGQ+2wLN0c4TdZboZboWln8BrXKSZNXFn+E8znF46e
	 dWxtZ9d34lCH20fje5lZTvI3waHsnkcdOQY/gSy9kqdOW9M6rH+vcawGfAbDAmTJG3
	 z/UGjHqaZEXWuIPgdup5Q+nrRvhgnh4XUH6wGfRMsliU2eqbCwcElHs/osvvTrYaMf
	 s6ENCfLSHz+tg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Suryansh Singh <technosfan14@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: hp-wmi: Add OMEN board 8D40 thermal profile support
Date: Mon, 21 Dec 2026 11:58:05 -0500
Message-ID: <20261221171316.1184659-570-sashal@kernel.org>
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

From: Suryansh Singh <technosfan14@gmail.com>

[ Upstream commit 73acb8e40710f5b9e06b5d221e6208b279eab5fe ]

The HP OMEN Slim 16t-an000 (board ID: 8D40) uses the existing OMEN v1
WMI interface but does not use the standard EC thermal profile
parameters.

Furthermore, it is the closest sibling of board 8D41 and 8D42, which
are already included in the table with omen_v1_no_ec_board_params.

Add the DMI board name to hp_wmi_feature_boards[] and map it to
omen_v1_no_ec_board_params.

This enables the existing board-specific handling for 8D40, including
platform profile and fan control support.

(Tested-by tag not included due to invalid email address, see the
github link below.)

Link: https://github.com/CachyOS/kernel-patches/issues/157
Signed-off-by: Suryansh Singh <technosfan14@gmail.com>
Link: https://patch.msgid.link/20260827152226.35186-1-technosfan14@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: hp-wmi 8D40 board entry (upstream 73acb8e40710f) for
v7.3.6

## Verdict: YES

This commit adds one DMI board-ID entry to an existing driver table. It
works like a device-ID addition. It applies cleanly, and 7.3.y has
already taken a sibling entry of the same kind (8A17).

## Phase 1: Commit message forensics

**Step 1.1.** Subsystem is `platform/x86: hp-wmi`. The action is "Add" a
board ID so it gets OMEN thermal profile support.

**Step 1.2.** Tags:
- Link to CachyOS GitHub issue #157 (user report).
- Link to patch.msgid.
- Reviewed-by and committed by Ilpo Järvinen, the pdx86 maintainer.
- No Fixes:, no Cc: stable.
- The commit says a Tested-by was dropped only because the tester's
  email was invalid. The v1 posting carried `Tested-by: Otoniel Matute
  <...noreply.github.com>`.

**Step 1.3.** Board 8D40 is the HP OMEN Slim 16t-an000. It uses the OMEN
v1 WMI interface without EC thermal-profile readback, and it is the
closest sibling of 8D41 and 8D42, which already use
`omen_v1_no_ec_board_params`. Without the entry the board falls through
to the generic path. On this firmware that path never registers
`platform_profile`, so there is no fan control either. The GitHub issue
gives the exact symptoms:
- `/sys/firmware/acpi/platform_profile` is never created.
- power-profiles-daemon and GNOME cannot switch thermal modes.

**Step 1.4.** This is not a hidden bug fix. It is a hardware enablement
entry, the same class as a device-ID or quirk addition.

## Phase 2: Diff analysis

**Step 2.1.** One file, +4/-0, inside the `hp_wmi_feature_boards[]` DMI
table. Single-file, data-only change.

**Step 2.2.** Before the change, on 8D40, `setup_active_board_params()`
finds no match and `active_board_params` stays NULL. The board is also
not in `omen_thermal_profile_boards[]` or
`victus_thermal_profile_boards[]`. Result: no working platform profile.
After the change, `dmi_first_match()` returns the new entry:
- `active_board_params` becomes `omen_v1_no_ec_board_params`.
- `is_victus_s_board` is set, so the victus_s/omen-v1 profile and fan
  paths are used.
- Because `ec_tp_offset` is `HP_NO_THERMAL_PROFILE_OFFSET`, EC readback
  is skipped silently.

**Step 2.3.** Category (h): a hardware ID / DMI table entry.

**Step 2.4.** The entry is plainly correct. It reuses a params struct
already used by five boards in this tree (8BB3, 8D41, 8D87, 8D88, 8DD6),
and it can only affect machines whose DMI board name is "8D40".
Regression risk is about zero.

## Phase 3: Git history

**Step 3.1.** The neighbouring entries come from 8ca7515d3c76a (8D41)
and 5badf5ebcd147 (8D87). The board-params framework is from
08ecf6d131f38. All are in this tree.

**Step 3.2.** No Fixes: tag. Not applicable.

**Step 3.3.** Upstream 8D42 (84192e252ebef) is a sibling entry but is
not a prerequisite. It only shows up in the posted diff's context. 7.3.y
already has board additions 8A17 (b49027f170171, a stable backport of
d35a1ea827a2e), 8D88, 8A43, 8BB3, 8BAA and 8BA9.

**Step 3.4.** The author has several prior hp-wmi board additions in
this tree (8D88, 8A43, 8BB3, 8BAA, 8BA9).

**Step 3.5.** The only dependency is `omen_v1_no_ec_board_params`, which
is at `drivers/platform/x86/hp/hp-wmi.c:178`. The commit stands alone.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig` found a single revision, sent twice on
2026-08-27: 20260827151018 (with the Tested-by) and 20260827152226 (the
applied one). Ilpo applied it to review-ilpo-next on 2026-09-18. There
were no objections or change requests.

**Step 4.2.** Recipients were Hans de Goede, Ilpo Järvinen, platform-
driver-x86 and LKML, so the right maintainers saw it.

**Step 4.3.** CachyOS issue 157: tested by the reporter on 7.0.9, it
"boots, registers, and switches profiles without errors."

**Step 4.4.** Not part of a series.

**Step 4.5.** A lore search for 8D40 found no stable discussion.

## Phase 5: Semantic analysis

- **Steps 5.1–5.3.** The table is read only by `dmi_first_match()` in
  `setup_active_board_params()`, called from `hp_wmi_init()`. That then
  drives the platform_profile, fan and powersource handler setup.
- **Step 5.4.** Reachable only at module init, on 8D40 hardware.
- **Step 5.5.** Every other OMEN/Victus board entry follows the same
  pattern.

## Phase 6: Local tree (v7.3.6)

- **Step 6.1.** The table, the params struct and the 8D41/8D87/8D88 no-
  EC entries all exist here. 8D40 is absent.
- **Step 6.2.** `git apply --check` succeeds; the hunk applies at offset
  1.
- **Step 6.3.** No equivalent change is present.

## Phase 7: Subsystem

- **Step 7.1.** platform/x86 laptop driver: peripheral, but used on a
  consumer laptop line.
- **Step 7.2.** Very active; board entries are added often, and 7.3.y
  already takes them.

## Phase 8: Impact and risk

- **Step 8.1.** Affects only HP OMEN Slim 16t-an000 owners.
- **Step 8.2.** Triggers on every boot on that hardware.
- **Step 8.3.** Without the entry there is no platform_profile and no
  fan or thermal mode control: a functional gap, MEDIUM severity.
- **Step 8.4.** Benefit is real hardware support for a shipping laptop.
  Risk is about zero: a DMI-gated table entry with already-proven
  params.

## Phase 9: Synthesis

**For:** the hardware-ID/quirk exception; a 4-line data addition;
maintainer-reviewed; tested on real hardware; clean apply; the same kind
of entry (8A17) was already taken into 7.3.y.

**Against:** none of substance.

**Stable rules:**

| Rule | Result |
|---|---|
| Obviously correct and tested | PASS |
| Fixes a real issue on shipping hardware | PASS |
| Important enough | PASS (under the hardware-ID exception) |
| Small and contained | PASS (+4 lines) |
| No new features or APIs | PASS (hardware-ID exception) |
| Applies to this tree | PASS |

**Exception category:** device-ID / DMI hardware quirk entry.

## Verification
- [Phase 1] Read the commit tags; the v1 mbox confirmed the Tested-by
  was dropped only for its noreply address.
- [Phase 2] Read `setup_active_board_params()` and
  `is_omen_thermal_profile()`: 8D40 is in no board list, and the entry
  routes it through `omen_v1_no_ec_board_params`.
- [Phase 3] `git log`/`git blame`: the params struct and sibling entries
  are in HEAD, and 8A17 (b49027f170171) is an upstream-tagged stable
  backport in 7.3.y.
- [Phase 3] `git merge-base --is-ancestor`: neither 73acb8e40710f nor
  84192e252ebef is in HEAD. Both are in v7.4-rc1.
- [Phase 4] `b4 dig -c`, `-a`, `-w` and lei: one revision, Ilpo's thank-
  you mail, no objections. A lore search for 8D40 found no stable
  discussion.
- [Phase 4] `gh issue view 157 -R CachyOS/kernel-patches`: confirms the
  missing platform_profile symptom and the hardware test.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeds (offset 1).
- UNVERIFIED: I did not build the patched tree. The only symbol the
  entry uses is present at `hp-wmi.c:178`.

**YES**

 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 12ef91eb846d9..d6b8c7774f19c 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -324,6 +324,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D26") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D40") },
+		.driver_data = (void *)&omen_v1_no_ec_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D41") },
 		.driver_data = (void *)&omen_v1_no_ec_board_params,
-- 
2.53.0

