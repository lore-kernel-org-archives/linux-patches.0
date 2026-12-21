Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874916;
	b=S89ggAivTzgun7uG3FDWM2/OWOnvR2w1Q+lWZ8pgonEusPIiq/rYiDzQg0NH0VThZ/44
	 Zvfm3tUR43dLSxYYjqqjiRiygeGZpfS56AFOrgWYTIMDQahOor9NjLC12CVYlgDRNFQvZ
	 vaCYHk/FWmTLSpyte3MclxLyS6XL8o0qUmgqg5RwRtwvCK1oubZ0TRY85bLOpprCnHvk5
	 FolJYbPbASWICTtTWwdjytvPfhJkRW0sdk6cWpRA43qFQzL6jWzdL2b4YvTBAgqgJpmLG
	 ZmMvSWnlj8mR0kn0mbk+yT0F0jzC6tlEDd7OUb2NAMQlFnIR4qtLfWynOYSvUlk4aHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=pDRoqVIx6WX9sifyOMpiSRJM1ry7FfeeFEznAkkoa5k=;
	b=NaHME2bdYBF5fAeIh93ALmblm9VU0zWgpE8Z7CeWs/TgCi4d8OKFRZx7S1Abrw7ZnXkZ
	 dVsq2kPwT8iLuicWfDjZJD38YjECuHYp7SBl+BuYe9zL0hgvwWMeGLQY+6QPPcO7djbbi
	 hDPvSlFd/ERdvyKoVNYQghjF/W1dszQ8RVRtQeshFBmYLtZWcBWfJmaQFKJC1PvuNJxXn
	 kbucAQo6Nrni3TGwr4qG6uTAgcBArXNLNovwpRmdGl6oQ08G76D6ntfasgZ0pT39CG+lr
	 8/VHYsM+34/xRs6s1w+EEBon6Tg9cGGEEC6MzceTJw1gv+0Y/Cs5bhD3BhPoM0hvlRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTmM3vMY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8262360C1E3B;
	Mon, 21 Dec 2026 17:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTmM3vMY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A211F000DB;
	Mon, 21 Dec 2026 17:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874916;
	bh=pDRoqVIx6WX9sifyOMpiSRJM1ry7FfeeFEznAkkoa5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nTmM3vMY4WIkWK0ZW7POhHqpe8hupMMkLU05X2XgdBiTQQQAKxIuvyVUdtKMX/z3l
	 qQcUDKhE4ELS93AOdWBxLVynuYzWi0B2IqV9qgfHMHsOun6VltiP1R+T7njkFVOAEh
	 iENeBsSMP5RLROf4UhVV7L8Rlyi22VjKiZ3nhE0cfhAkmW2V2h7SjaFB2mdToMRuld
	 w5EsAmEdnnJlsC0vAI9DSkQ5qOFkSSI+s+9/6AeW/J/t465HajgHJFOUDFknLAJF4J
	 BhAv2j82v2mrwPHXWUVfxZ+oHK081vREYo0PRwOCM1X/GUFaNgKAesSWHmSY/Ku+GL
	 aNDbHZSDl7EjQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Walid Elonok <walidelonk@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: hp-wmi: Add support for HP Laptop 15-fd1xxx (board 8DE1)
Date: Mon, 21 Dec 2026 12:04:11 -0500
Message-ID: <20261221171316.1184659-936-sashal@kernel.org>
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

From: Walid Elonok <walidelonk@gmail.com>

[ Upstream commit f7e9ca1f7e1a0ff2d6d8a0b20d52c9383cd0829d ]

On the HP Laptop 15-fd1xxx (motherboard ID 8DE1), hp-wmi currently falls
back to the legacy HPWMI_FAN_SPEED_GET_QUERY (0x11) command because the
board is not listed in hp_wmi_feature_boards[].

In HP BIOS DSDT table (e.g. BIOS F.26), method GM11 (query 0x11) is a
dummy stub that returns 4 bytes of 0x00 with return code 0 (success),
causing the driver to report 0 RPM via hwmon even while the fan is
actively spinning.

However, the DSDT implements method GM2D (query 0x2D / Victus S fan
interface), which reads the active fan tachometer directly from the
Embedded Controller (EC0) registers RPM1/RPM2 and reports accurate fan
speed.

Add board ID "8DE1" to hp_wmi_feature_boards[] mapped to
victus_s_board_params so hp-wmi uses the working query 0x2D interface.

Signed-off-by: Walid Elonok <walidelonk@gmail.com>
Link: https://patch.msgid.link/20260913054645.58692-1-walidelonk@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# hp-wmi: board 8DE1 (HP Laptop 15-fd1xxx) for v7.3.6

**Verdict: YES.** This is a 4-line DMI table entry for one board. It
applies cleanly (with fuzz) to v7.3.6 and has no prerequisites. One
caveat: on this board it changes more than the fan-speed reading the
commit message describes. Details are in Phase 2.4.

## Phase 1: Commit message

**1.1 Subject.** `platform/x86: hp-wmi:`, verb "Add support for". It
adds board ID 8DE1 to the board feature table so this laptop's fan speed
is reported correctly.
- Record: a hardware enablement / quirk-style table entry.

**1.2 Tags.**
- Signed-off-by: Walid Elonok (author).
- Link: patch.msgid.link/20260913054645.58692-1-walidelonk@gmail.com
- Reviewed-by and Signed-off-by: Ilpo Järvinen, who maintains
  platform/x86.
- Absent: Fixes:, Reported-by:, Tested-by:, Cc: stable.
- Record: maintainer review; no outside testing tag.

**1.3 Body.**
- On board 8DE1 the driver falls back to the legacy query 0x11.
- In the BIOS (F.26), the method behind 0x11 (GM11) is a stub. It
  returns four zero bytes with success, so hwmon shows 0 RPM while the
  fan spins.
- The DSDT does implement GM2D, the Victus S fan query 0x2D, which reads
  the fan tachometer from the embedded controller.
- Record: the user-visible bug is a wrong fan reading (always 0 RPM).
  The cause is a stub firmware method. The author found this by reading
  the DSDT.

**1.4 Hidden fix?** It is a real fix for broken hardware reporting, done
as a quirk-table entry.
- Record: a quirk-type fix.

## Phase 2: Diff

**2.1 Inventory.**
- Record: one file, +4/-0, inside the `hp_wmi_feature_boards[]` DMI
  table. No function bodies change.

**2.2 Flow.** `setup_active_board_params()` now matches 8DE1. That sets
`active_board_params = &victus_s_board_params` and `is_victus_s_board =
true`.
- Record: before, the board used the generic path. After, it uses the
  Victus S paths.

**2.3 Mechanism.**
- Record: (h) hardware workaround via a DMI match entry. Fan reads go
  through `hp_wmi_get_fan_speed_victus_s()` (query 0x2D) instead of
  `hp_wmi_get_fan_speed()` (stub query 0x11).

**2.4 Quality and the caveat.** The entry is trivially correct: right
struct type, existing symbol. The earlier 8DD6 typo, which pointed a
board at `*_thermal_params` by mistake, does not repeat here.

From the code in this tree, mapping to `victus_s_board_params` on 8DE1
does more than fix fan reads:
- **Platform profile.** It now goes through the Victus S path
  (`thermal_profile_setup()`): choices become low-
  power/balanced/performance, set via `omen_thermal_profile_set()` plus
  `victus_s_gpu_thermal_profile_set()`. At boot the driver writes
  "balanced" this way. If the firmware lacks those methods,
  `thermal_profile_setup()` fails. Its return value is ignored, so the
  only effect is that no platform_profile is registered.
- **Fan table.** `fan_table = true`, so `hp_wmi_setup_fan_settings()`
  runs the fan-table query. If that query fails, `hp_wmi_hwmon_init()`
  fails and the whole hp-wmi probe fails (see `hp_wmi_bios_setup` around
  line 2540). The author's machine runs mainline with the same logic and
  probe works there, but no Tested-by records it.
- **Power-source handler.** The Victus S ACPI notifier is registered.
- **Boot warning.** One `pr_warn` about an unknown EC layout is printed,
  because `ec_tp_offset` is `HP_EC_OFFSET_UNKNOWN`.

Record: the patch itself is correct. Every behaviour change is limited
to boards whose DMI board name contains "8DE1". On that board, whether
the Victus S thermal and GPU methods work is UNVERIFIED.

## Phase 3: Git history

- **3.1 Blame.** The neighbouring entries are 8DD6 (a7320d6eb9c42, typo
  fix ee02ed6308fbb) and 8E35 (56b7981c6f216). The board-data
  infrastructure 08ecf6d131f38 is in v7.3.
  - Record: all infrastructure is present in v7.3.
- **3.2 Fixes: tag.** None; not applicable.
- **3.3 File history.** Upstream f7e9ca1f7e1a0 first appears in
  next-20261016 and is in v7.4-rc5. v7.3.y already carries d2f87a7eb3de0
  (OOB fix), b49027f170171 (8A17 board, Cc: stable) and b238f152ea3d2
  (keep-alive teardown).
  - Record: standalone single patch.
- **3.4 Author.** This is the author's only commit in platform/x86; the
  maintainer reviewed and applied it.
  - Record: one-off contributor with maintainer review.
- **3.5 Dependencies.** I diffed v7.3.6's hp-wmi.c against the upstream
  parent. Apart from fixes 7.3.y already carries, the only differences
  are four board entries (8D3F/8D40/8D42/8A18) and the 8DD6 typo, which
  v7.3 already has fixed.
  - Record: the logic is identical to what the author tested, and there
    are no prerequisites.

## Phase 4: Mailing list

- **4.1** `b4 dig`: single v1 (2026-09-13). The thread holds only the
  patch and Ilpo's "applied to review-ilpo-next" reply. There were no
  review comments, NAKs or stable nomination.
  - Record: v1 was applied as posted.
- **4.2** Sent to platform-driver-x86 and Ilpo, who reviewed and applied
  it.
  - Record: the right maintainer reviewed it.
- **4.3** No bug-report link. The report is the author's own DSDT
  analysis.
  - Record: N/A.
- **4.4** A `lei` search for 8DE1 / "15-fd1" since 2026-08 found only
  the patch, the maintainer's reply and the v7.4 pull.
  - Record: no follow-up fixes or regression reports.
- **4.5** Not in queue-7.3, staging-7.3 or pending.
  - Record: no earlier stable discussion.

## Phase 5: Code semantics

- **5.1** Record: no functions modified. The data feeds
  `setup_active_board_params()`, called once from `hp_wmi_init()`.
- **5.2** Record: the table is consulted once at module init via
  `dmi_first_match()`.
- **5.3** Record: affected readers are `hp_wmi_fan_profile()`,
  `hp_wmi_thermal_profile()` and `is_victus_s_thermal_profile()`, which
  gate hwmon, platform_profile and the power-source notifier.
- **5.4** Record: hwmon `fan1_input` is user-visible via sysfs. The bug
  only shows up on the 8DE1 board.
- **5.5** Record: the same kind of table addition has gone to stable
  several times: 8DD6 (7.2.4), 8D26/8E35 (7.1.5), 8A17 (7.3.6, Cc:
  stable).

## Phase 6: Local tree (v7.3.6)

- **6.1** Record: the code exists here. Without the entry, 8DE1 falls
  back to query 0x11 in this tree too.
- **6.2** `patch --dry-run` gives "Hunk #1 succeeded at 340 with fuzz 2
  (offset -11 lines)"; plain `git apply` rejects it. The mismatch is the
  8DD6 typo line in the upstream context. The insertion point is right:
  in v7.3.6 the 8DD6 entry is directly followed by 8E35.
  - Record: applies with trivial fuzz.
- **6.3** Record: no other fix for this is present.

## Phase 7: Subsystem

- Record: platform/x86 HP driver, PERIPHERAL, and only affects one
  board. The subsystem is very active, with board additions landing
  continuously.

## Phase 8: Impact and risk

- **8.1** Record: owners of the HP Laptop 15-fd1xxx (8DE1), a mass-
  market consumer model.
- **8.2** Record: always present on that board; any fan readout
  (sensors, desktop monitors) shows 0 RPM.
- **8.3** Record: wrong hardware monitoring data, no crash. Severity
  LOW-MEDIUM.
- **8.4** Record:
  - Benefit is moderate: correct fan readings, plus hwmon fan control,
    on a popular laptop.
  - Risk is low: confined to one board, already in mainline with no
    reports.
  - The remaining risk is the platform_profile switch to the Victus S
    path on that board, which nobody has confirmed works there.

## Phase 9: Synthesis

**For:**
- A DMI board-ID quirk entry, which falls under the "new device IDs and
  quirks" exception.
- 4 lines, reviewed by the maintainer.
- In mainline since the v7.4 merge window with no follow-ups or
  complaints.
- Applies here; all infrastructure is present.
- Strong precedent for hp-wmi board additions in 7.1.y, 7.2.y and 7.3.y.

**Against:**
- Not a crash or corruption fix.
- No Tested-by.
- It changes the platform_profile mechanism on that board, which the
  commit message doesn't mention.

**Unresolved:** whether the 15-fd1xxx BIOS implements the Victus S
thermal and GPU set methods.

**Stable rules:**

| # | Rule | Result |
|---|------|--------|
| 1 | Obviously correct and tested | PASS (author-tested, maintainer-
reviewed, upstream since v7.4-rc1) |
| 2 | Fixes a real bug | PASS (0 RPM report) |
| 3 | Important | FAIL on severity alone; the quirk exception covers it
|
| 4 | Small | PASS (+4) |
| 5 | No new features or APIs | PASS (hardware enablement for an
existing driver) |
| 6 | Applies to this tree | PASS (fuzz 2) |

**Exception:** hardware quirk / board ID table entry for an existing
driver.

**Decision:** a single-board quirk entry for a real firmware defect,
with no dependencies and the same subsystem precedent as 8DD6, 8D26/8E35
and 8A17. The extra Victus S effects stay confined to 8DE1 and fail
without crashing anything.

## Verification

- [Phase 1] Read the upstream message via `git show f7e9ca1f7e1a0`.
  Tags: author SoB, Link, Reviewed-by and SoB from Ilpo. No Fixes,
  Reported-by or Tested-by.
- [Phase 2] Read `setup_active_board_params()`,
  `thermal_profile_setup()`, `platform_profile_victus_s_set_ec()`,
  `hp_wmi_setup_fan_settings()`, `hp_wmi_hwmon_init()`,
  `hp_wmi_apply_fan_settings()`, the hwmon visibility and read paths,
  and `hp_wmi_init()`. This confirmed:
  - the Victus S scope described above;
  - a hwmon init failure fails probe;
  - a `thermal_profile_setup()` failure is ignored.
- [Phase 3] `git describe --contains` gives next-20261016~57^2~98. `git
  describe origin/master` gives v7.4-rc5.
- [Phase 3] Diffing HEAD against `f7e9ca1f7e1a0^` for hp-wmi.c shows
  only board entries plus fixes 7.3.y already has.
- [Phase 3] `git merge-base --is-ancestor 08ecf6d131f38 HEAD`: the
  board-data infrastructure is present.
- [Phase 3] Blame of lines 340-347 shows the neighbouring entries come
  from a7320d6eb9c42, ee02ed6308fbb and 56b7981c6f216.
- [Phase 4] `b4 dig -a`: v1 only. `b4 mbox`: just the patch and the
  maintainer's "applied" reply.
- [Phase 4] `lei q` for 8DE1 / 15-fd1 since 2026-08: no regression
  reports or follow-ups.
- [Phase 4] queue-7.3, staging-7.3 and pending: no hp-wmi or 8DE1
  entries.
- [Phase 5] stable-queue releases contain 8DD6 (7.2.4), 8D26 and 8E35
  (7.1.5), and 8A17 (7.3.6).
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` fails
  on context. `patch --dry-run` succeeds with fuzz 2 at offset -11. In
  v7.3.6, 8DD6 is directly followed by 8E35.
- UNVERIFIED: whether the 8DE1 BIOS implements the Victus S thermal-
  profile, GPU-mode and fan-table methods, and whether the generic 0x4C
  platform-profile path worked there before. The author's mainline use
  suggests the fan-table query succeeds, since probe would otherwise
  fail, but nothing records it.

**YES**

 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index d6b8c7774f19c..8c4706c261a65 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -348,6 +348,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8DD6") },
 		.driver_data = (void *)&omen_v1_no_ec_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8DE1") },
+		.driver_data = (void *)&victus_s_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8E35") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
-- 
2.53.0

