Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875361;
	b=DOjVt0NwjgPujQzrz4oDe6TYVsAhvtuA4jFQ+BAWN+9lk7arPI0CBuc7gpRMdKmMYNLi
	 eGcj7RoQ19Tk1jYH8oH5wTM2QNZqXQgHXFdqa53lfXjVv1YWX1AZZU/L5K+DKLxG/3RE2
	 0IJyplUx4njW+CzcqodZmLXkjrudXoTWCBIjGydjrpU/JO2EErZmzVqNij/ca22O5eHUI
	 DM7ZuMOthvC6pk9KjunUUeaLOu/bvGJligOsMxzOO5L1xexw98Qx22pAw9P1E/Ua1obMB
	 zLzBlxY+HEjLRLN6P4Kto1KWLToXv8Gl1YsiGIPzaFUfF4AWU4JQuwKWWqGefqYPSPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=BQ3dS8TrGlPOmOUzyrOYwUNvZ4pTWo4Ft145+JKZBto=;
	b=I4lYVxVEJFRoJ+xWa/d7pjn6l6inC8ICC0VievpnCf4DKCSEM87GMQECSK2T3em7p2ge
	 6RjR1/2Dxzjn08Rt/lTp7y3kzvFbi09MmF1vo0IN3maV7An0MXgJY7JfS9qnMBLErT/vX
	 eSoYP74yIASmfGsV8yHMidaEPHSRTjQVsoVnAN8gHoNxyweQyTqHlANSyUK6kEWLWvbcq
	 zIFUCdOwOTPxH0MqAdeq2c1R3lwx5GmHzNk4CUm8ZuGVHMf9yVOnEloVd8i/vaRlDKqz4
	 1EzTMGgk+PTGIu3Vwro93UEBwtBpJPcWsE4LgwWWtV4Tb9E0MVK6yPoVvCywBwxeFGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SciH4aBp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754C66075406;
	Mon, 21 Dec 2026 17:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SciH4aBp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED131F000D9;
	Mon, 21 Dec 2026 17:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875361;
	bh=BQ3dS8TrGlPOmOUzyrOYwUNvZ4pTWo4Ft145+JKZBto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SciH4aBpNk6YSGaDShyFKF7H4lKVkwrNhIP8/K5CPoaAX6Rs4INgqOZA1RCYnTmeE
	 BSRfsXgqHM+4JJrEqfMw7t0o99EY73LW4U99S+41e+UgwZh+D97Qze/W8Mxu6RJLpQ
	 v5JDHFM+S2GhB4XqgIjHSifgf+uX6IvG+qR1WoMaE31U3WSmyevXCYaBxVV8uya3OA
	 0nhnnJsTXG8GMA/GEt5sTjIBBeKyBAVcTXwLnPa2mA3sNDP1eqlhWaaDosRIB+6VcQ
	 15FsNB3b2cdNAplKMdBMPG3OBATg0bVFfaDOEvc3HYlh76WpoGJSJgAIUElUUcWtNA
	 aeCGBmSqKx48w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rickey Bartlett <subtexel@gmail.com>,
	Kurt Borja <kuurtb@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] platform/x86/dell: alienware-wmi-wmax: add Alienware Area-51 AAT2250
Date: Mon, 21 Dec 2026 12:08:14 -0500
Message-ID: <20261221171316.1184659-1179-sashal@kernel.org>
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

From: Rickey Bartlett <subtexel@gmail.com>

[ Upstream commit fee599880ac2d75117910e3741ff7426e4104735 ]

Add the Alienware Area-51 (2025 desktop, model AAT2250) to the AWCC DMI
table. G-Mode is not applicable to this desktop, so generic_quirks is
used. The full product name is matched to avoid colliding with the
"Alienware Area-51m" and "Alienware 16/18 Area-51" laptop entries.

Tested on hardware with BIOS 1.6.0: loading with
force_platform_profile=1 force_hwmon=1 exposes a working platform
profile (quiet/balanced/balanced-performance/custom) and a fully
functional hwmon interface (6 fans - CPU, 3 top, 2 front - with fan
boost control and temperature sensors).

Signed-off-by: Rickey Bartlett <subtexel@gmail.com>
Reviewed-by: Kurt Borja <kuurtb@gmail.com>
Link: https://patch.msgid.link/20260828145756.341733-1-subtexel@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'd backport this to 7.3.6. It adds one 8-line, data-only entry to an
existing driver's DMI table, so it falls under the device-ID/quirk
exception. Earlier entries of the same kind in this file were tagged Cc:
stable, and the patch applies cleanly here.

## Phase 1: Commit message

- **1.1 Subject.** The subsystem is `platform/x86/dell: alienware-wmi-
  wmax`, the verb is "add", and the intent is to enable AWCC thermal and
  fan control on the Alienware Area-51 AAT2250 desktop. It is a
  hardware-enablement entry, not a fix.
- **1.2 Tags.**
  - Signed-off-by: Rickey Bartlett (author) and Ilpo Järvinen (the pdx86
    maintainer who applied it).
  - Reviewed-by: Kurt Borja (the driver's author) and Ilpo Järvinen.
  - Link to the v2 posting.
  - No Fixes:, Reported-by: or Cc: stable tags.
- **1.3 Body.** The machine is a 2025 desktop. G-Mode doesn't apply to
  it, so the entry uses `generic_quirks`. The full product name is
  matched so it doesn't overlap the "Area-51m" and "16/18 Area-51"
  laptop entries. The author tested it on BIOS 1.6.0 using
  `force_platform_profile=1 force_hwmon=1`. That gave a working platform
  profile (quiet/balanced/balanced-performance/custom) and full hwmon: 6
  fans, fan boost and temperature sensors.
- **1.4 Hidden fix?** No. Without the entry the machine gets no hwmon or
  platform-profile support unless the user loads the module with unsafe
  parameters. This is the DMI counterpart of a device-ID addition.

## Phase 2: Diff analysis

- **2.1 Scope.** One file, +8/−0, adding one `dmi_system_id` entry to
  `awcc_dmi_table[]` (`__initconst`). It is a surgical, data-only
  change.
- **2.2 Behavior.**
  - Before: on this desktop, `alienware_wmax_wmi_init()` finds no match
    in `dmi_first_match()`, so `awcc` stays NULL and neither hwmon nor
    platform profile is set up.
  - After: the entry matches and `awcc = &generic_quirks` (hwmon=true,
    pprof=true, gmode=false).
- **2.3 Category.** (h) Hardware enablement through a DMI match table
  entry.
- **2.4 Quality.**
  - `DMI_MATCH` is a substring match (`strstr()` in
    `drivers/firmware/dmi_scan.c:869`).
  - "Alienware Area-51 AAT2250" contains none of the earlier strings,
    such as "Alienware 16 Area-51" or "Alienware 18 Area-51".
  - "Alienware Area-51m" is not a substring of it either, and it is not
    a substring of any other model name.
  - So no existing machine changes behavior, and the regression risk
    outside this one model is effectively zero.

## Phase 3: Git history

- **3.1 Blame.** The table and the `generic_quirks` / `g_series_quirks`
  structs already exist in this tree (lines 77–235).
- **3.2 Fixes: tag.** None, as expected for an enablement entry.
- **3.3 Related changes.** The file has a steady run of DMI enablement
  commits. Four of them are in this tree and each carries `Cc:
  stable@vger.kernel.org`:

  | Commit | Subject | First in |
  |---|---|---|
  | `433f7744cb302` | "Add support for new Area-51 laptops" | v6.19 |
  | `a584644a490d2` | "Add AWCC support for Alienware x16" | v6.19 |
  | `7f3c2499da245` | "Add support for Alienware 16X Aurora" | v6.19 |
  | `bd5914caeb4b2` | "Add G-Mode support to m18 laptops" | v7.0 |

  So the maintainers already treat these entries as stable material.
- **3.4 Author.** A new contributor. The driver's author (Kurt Borja)
  and the subsystem maintainer (Ilpo) both reviewed it.
- **3.5 Dependencies.** It only needs `generic_quirks` and the
  surrounding table entries, all present. The patch applies cleanly
  (`git apply --check` passed).

## Phase 4: Mailing list

- **4.1** `b4 dig -a` shows a single-patch series, v2 (2026-08-28). v1
  got one reply. v2 only reordered the commit message paragraphs at
  Kurt's request and fixed whitespace damaged by the mail client. The
  applied version is the latest.
- **4.2 Reviewers.** Kurt Borja gave Reviewed-by. The patch went to Hans
  de Goede, Ilpo Järvinen, the platform-driver-x86 list,
  Dell.Client.Kernel@dell.com and LKML. Ilpo applied it to review-ilpo-
  next (b4-ty dated 2026-09-18).
- **4.3 Bug report.** None. The author tested on their own hardware.
- **4.4 Series.** Standalone.
- **4.5 Stable discussion.** A `lei` search for "AAT2250" found only the
  v1/v2 threads. There was no stable discussion and no objections.

## Phase 5: Code semantics

- **5.1** No functions change; only the table data does.
- **5.2** The table's only consumer is `alienware_wmax_wmi_init()`,
  which calls `dmi_first_match(awcc_dmi_table)` once at module init.
- **5.3** The `awcc` flags then decide whether `alienware_awcc_setup()`
  registers hwmon (`awcc->hwmon`) and platform profile
  (`awcc_platform_profile_init()`).
- **5.4** It is reached on module load, but only on Alienware machines
  with this exact product name.
- **5.5** The same pattern is used by about 20 entries in the same
  table.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6 (`git describe` = v7.3.6; Makefile 7.3.6).
  The table and quirk structures are present, and the commit
  (`fee599880ac2d`) is not yet an ancestor of HEAD.
- **6.2** The patch applies cleanly; the context matches exactly (same
  blob index `d1b4df91401b1`).
- **6.3** No AAT2250 or desktop Area-51 entry exists here.

## Phase 7: Subsystem

- **7.1** `drivers/platform/x86/dell`. It is peripheral and only affects
  Alienware/Dell gaming hardware.
- **7.2** The file is actively maintained and gets regular DMI
  additions, most of them Cc: stable.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Owners of the Alienware Area-51 AAT2250
  desktop.
- **8.2 Trigger.** Every boot or module load on that machine.
- **8.3 Severity without the patch.** Fan control, fan and temperature
  monitoring and thermal profiles are missing, unless the user loads the
  module with unsafe force parameters. Functionally that is MEDIUM for
  those users; it is not a crash.
- **8.4 Risk and benefit.** The benefit is real hardware support on a
  current shipping desktop. The risk is very low: 8 lines of
  `__initconst` data, a full-string match that can't collide with other
  models, and quirks the author tested on the hardware.

## Phase 9: Synthesis

**For backporting:**
- It is a DMI enablement entry, the counterpart of a device ID.
- It was tested on real hardware and reviewed by the driver author and
  the maintainer.
- It applies cleanly.
- Sibling entries in this same table were explicitly tagged for stable.
- It cannot affect any other machine.

**Against:** No bug fix in the narrow sense; it's enablement. That is
the usual situation for quirk and ID additions.

**Unresolved:** None that affects the decision.

**Stable rules:**

| # | Rule | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (hardware-tested, two reviews)
|
| 2 | Real issue | PASS (fan and thermal control unavailable on a real
machine) |
| 3 | Important | PASS under the quirk/ID exception |
| 4 | Small | PASS (+8 lines) |
| 5 | No new features or APIs | PASS (table entry for an existing
driver) |
| 6 | Applies to this tree | PASS (clean) |

**Exception category:** device ID / hardware quirk (DMI match entry for
an existing driver).

## Verification

- [Phase 1] Read the commit message and tags with `git show
  fee599880ac2d`: two Reviewed-by, the Link, no Fixes:/Cc: stable.
- [Phase 2] Read the diff: +8 lines, one DMI entry using
  `generic_quirks`. Confirmed `generic_quirks` = {hwmon, pprof, !gmode}
  at `alienware-wmi-wmax.c:83`.
- [Phase 2] Confirmed `DMI_MATCH` uses `strstr()` (`dmi_scan.c:869`) and
  that no other table string is a substring of the new one, or the
  reverse.
- [Phase 3] `git log` on the file: identified siblings `433f7744cb302`,
  `a584644a490d2`, `7f3c2499da245` and `bd5914caeb4b2`, all with Cc:
  stable and all ancestors of HEAD.
- [Phase 3] `git apply --check` of the format-patch on this tree passed.
- [Phase 4] `b4 dig -a`: v2 is the only series match. The v2 changelog
  shows only message and whitespace changes from v1.
- [Phase 4] Saved the thread with `b4 dig -m`: Kurt Borja's review
  reply, Ilpo's b4-ty applying it to review-ilpo-next. No NAKs and no
  stable discussion.
- [Phase 4] `lei q` for "AAT2250": only the v1/v2 threads exist.
- [Phase 5] `alienware_wmax_wmi_init()` (line 1649) is the only consumer
  of `awcc_dmi_table`. Without a match, `awcc` stays NULL unless force_*
  parameters are given.
- [Phase 6] `git describe HEAD` = v7.3.6. `git merge-base --is-ancestor
  fee599880ac2d HEAD` is false, so the commit is not yet in this tree.
- UNVERIFIED: whether the BIOS behaves the same on versions other than
  1.6.0. The author tested only 1.6.0, and this doesn't affect the
  decision.

**YES**

 drivers/platform/x86/dell/alienware-wmi-wmax.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/dell/alienware-wmi-wmax.c b/drivers/platform/x86/dell/alienware-wmi-wmax.c
index d1b4df91401b1..2b0ffcb56a95e 100644
--- a/drivers/platform/x86/dell/alienware-wmi-wmax.c
+++ b/drivers/platform/x86/dell/alienware-wmi-wmax.c
@@ -121,6 +121,14 @@ static const struct dmi_system_id awcc_dmi_table[] __initconst = {
 		},
 		.driver_data = &g_series_quirks,
 	},
+	{
+		.ident = "Alienware Area-51 AAT2250",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Alienware"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Alienware Area-51 AAT2250"),
+		},
+		.driver_data = &generic_quirks,
+	},
 	{
 		.ident = "Alienware Area-51m",
 		.matches = {
-- 
2.53.0

