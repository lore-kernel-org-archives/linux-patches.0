Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873842;
	b=jvon9IMFQzWIQN+OvgMzDc9O32O3z1prQkSiM/Y+V9DskkFLwH6Y3rqEzGb8OaCABOpn
	 0SLTId1qunMqUhKXydf1veDgL8uL/AnTHCyscnnblNH1pWuJV7+2DRgBkBNZxxWe6YxSJ
	 1fwOKYakEdOc9LbpPu2DZcP/Yil44ccMlhE9Nq9qJ6QN+VCT/hCAk9wcAccROEFuOMyje
	 O2Z3nfIDcjs5f9VPLR5qh/kLfj4UMLrwnTFBGeEuEENffTuyZazC2viHhpYxLJLSz4nzN
	 70EXEE5stcvE/ONRqp0eQhk4csAZmN7cjeTPncWM3dnaaEZYUtOHnyJ6iStuZ3W3tOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=1zdmTKmryzIl6098cOBZa6nNC549k9qYMurR3HBVpAA=;
	b=R6n314gpW+hct3qnXpqzkRCHLpGY/egPjTZEI6Tw1BLoQsfrTS5ijzRNNufFyZ7KrEU7
	 M2PO9y1Y7U7fzX0fpSzbeAOohhLn7EZW9p1wAC83arz5NVYFLtNqdsEnyRIz1dQu/vWjz
	 KDRmrPeQWIxDBPU4fcZJF7IoByHEkRJn9blJBjBu6ChEGgc1Ml6otM9H5ytaRPCpvTvmk
	 a5To90D6/UNmpsyO+tYua0ZHvEA8dISwRtMVnDsgW/IfeWuiLCrZPP5Mi2uERTBf+lgUh
	 xkCg1/QFVgVsx034fiSEaejrvkvBvBAvX5yk1bvueplFjzYzuwBASpO8T6eRYthZCJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D93BOXaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E5F6084F38;
	Mon, 21 Dec 2026 17:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D93BOXaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828141F008B5;
	Mon, 21 Dec 2026 17:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873841;
	bh=1zdmTKmryzIl6098cOBZa6nNC549k9qYMurR3HBVpAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D93BOXaC5xk9mFflZ2anDHeMFrf35+BdElmaC1pA9Z3t+tJ5rXfVdgcdRBp4wSMsB
	 5nUPy9sVcAndQ8BXXYBvCxgyWVW0CygQocG4Byc03WXhv3kgMBk6U1P0Li4B926c2u
	 9rVPTHoaf7BrsxZYO145Xb3+YavK6CrXt1bLRtLStafZ8jt9h3vIaU73Cd06tE9agb
	 8b3uS5qsMXMjPA8nMxh357D07dET0yhSM2Vd9B4NIY/YgWSNzonNoYvmiaBlHimPgX
	 39vbWk5eGC5GnqHS1h3gt1FxtMvSQekQLVYWmPSc/jlJk1fYYRg+DnrcOnpm+kFBhg
	 gzSRqWQoODJew==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dennis Nilsson <kontakt@dennisnilsson.se>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	jlee@suse.com,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: acer-wmi: Add support for Acer Nitro AN16-41
Date: Mon, 21 Dec 2026 11:54:27 -0500
Message-ID: <20261221171316.1184659-352-sashal@kernel.org>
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

From: Dennis Nilsson <kontakt@dennisnilsson.se>

[ Upstream commit 164de1f81266bcac60ccc1580b02241447047621 ]

The Acer Nitro AN16-41 supports the Predator Sense v4 platform profile,
hwmon sensors and fan control, but currently needs the predator_v4
module parameter to expose them. Add a DMI quirk for it, reusing the
Nitro AN515-58 quirk entry since the feature set is the same.

Tested on BIOS V1.03: all five platform profiles are offered by the
firmware and switching them changes the fan curve, both fan speeds and
the temperature sensors read correctly, and pwm1/pwm2 work in custom,
maximum and automatic mode.

Assisted-by: LLM
Signed-off-by: Dennis Nilsson <kontakt@dennisnilsson.se>
Link: https://patch.msgid.link/20261017-acer-nitro-an16-41-v1-2-c2e7a0ee7303@dennisnilsson.se
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I have what I need. Writing up the analysis.

## Analysis: platform/x86: acer-wmi: Add support for Acer Nitro AN16-41
(upstream 164de1f81266b)

**Tree:** `git describe HEAD` gives v7.3.6 (Makefile 7.3.6).

### Phase 1: Commit message
- **1.1** Subsystem `platform/x86: acer-wmi`. The verb is "Add support
  for". This is a DMI model quirk that turns on features the driver
  already has.
- **1.2** Tags: Assisted-by: LLM, Signed-off-by from the author (Dennis
  Nilsson), Link: patch.msgid.link/…-v1-2-…, plus Reviewed-by and
  Signed-off-by from Ilpo Järvinen (pdx86 maintainer). There is no
  Fixes:, Reported-by:, or Cc: stable.
- **1.3** On the AN16-41, the Predator Sense v4 platform profile, hwmon
  sensors and fan control only work if the user passes the
  `predator_v4=1` module parameter. Without it, users get no platform
  profiles, no fan/temperature sensors and no fan control. The author
  tested it on the hardware (BIOS V1.03): all 5 profiles, both fans,
  temperatures, and pwm1/pwm2 in custom, maximum and automatic modes.
- **1.4** This is not a hidden fix for a crash or corruption. It is a
  hardware-enablement quirk, which falls under the stable "quirks /
  device IDs" exception.

### Phase 2: Diff
- **2.1** One file, +9 lines. It adds one `dmi_system_id` entry to
  `acer_quirks[]` (`__initconst`).
- **2.2** Before: the AN16-41 matches no entry, so `quirks` stays at
  `quirk_unknown` and the features stay off. After: `dmi_matched()` sets
  `quirks = &quirk_acer_nitro_an515_58`.
- **2.3** Category (h), hardware quirk / DMI match entry.
- **2.4** The change is obviously correct and data-only. In this tree,
  `quirk_acer_nitro_an515_58` is `{ .predator_v4 = 1, .pwm = 1 }` (acer-
  wmi.c:458). Through `set_quirks()` that enables
  `ACER_CAP_PLATFORM_PROFILE | ACER_CAP_HWMON | ACER_CAP_PWM`. Upstream,
  after the 4bee415640e9f split, the same entry enables platform_profile
  + hwmon + pwm, so the behaviour here is identical. `DMI_MATCH` does a
  substring match on "Nitro AN16-41", and no existing entry overlaps
  with it. The only thing at risk is the AN16-41 itself, and that
  hardware was tested.

### Phase 3: Git history
- **3.1** The quirk it reuses came from 549fcf58cf583 (add AN515-58
  support) and 40901719bd28a (platform-drivers-x86-v6.19-3, which added
  `.pwm`). Both are in this tree. The fan control code (0cc5153f13391)
  and the capability fixes (4b11f2336e23d, caf8342512c30) are also
  present.
- **3.2** No Fixes: tag, so not applicable.
- **3.3** Mainline (origin/master, 7.4-rc5) carries several acer-wmi
  changes that this tree lacks: 93f8ae8a26ba5 (bool fields),
  4bee415640e9f (hwmon split), 3bd07ec2893be, 9319f8ff83941 (ANV15-51),
  c9efe2acd24da, and d92df6048d227 (patch 1/2 of this series). None of
  them is needed for this entry, because it references a struct that
  already exists here with equivalent semantics.
- **3.4** The author is an occasional contributor. The maintainer
  reviewed and applied the patch.
- **3.5** Prerequisites: none. `git format-patch -1 164de1f81266b | git
  apply --check` succeeds at offset -28 with no fuzz.

### Phase 4: Mailing list
- **4.1** `b4 dig` found v1 only: a 2-patch series (0/2, 1/2 "Cycle
  platform profile on mode key 0x4", 2/2 this patch). Ilpo applied both
  on 2026-10-21 with no objections. The cover letter says both were
  tested together on an AN16-41 running **7.0**, which is older than
  this tree.
- **4.2** The patch was sent to the acer-wmi and pdx86 maintainers (Lee
  Chun-Yi, Hans de Goede, Ilpo) and to the platform-driver-x86 list.
- **4.3** There is no separate bug report. The motivation is the owner's
  own hardware.
- **4.4** Patch 1/2 makes the mode key (key_num 0x4) cycle profiles. It
  is independent of this patch. Without it, the mode key does nothing,
  which is also the case today with `predator_v4=1`. This quirk does not
  need it.
- **4.5** Precedent: the AN515-58 DMI quirk addition shipped in stable
  (`~/stable-queue/releases/6.12.14/` and `6.13.3/platform-x86-acer-wmi-
  add-support-for-acer-nitro-an5.patch`).

### Phase 5: Code semantics
- `dmi_matched()` runs once from `dmi_check_system(acer_quirks)` at
  module init (`__init`). `set_quirks()` then sets the capability bits.
  All of this is reached only on hardware whose DMI matches.
- The `predator_v4` module parameter path (line 861) already enables the
  same profile/hwmon code on any machine, and the author verified those
  features on this one.

### Phase 6: Local tree
- The driver and the reused quirk struct are both present. The patch
  applies cleanly with an offset, and no equivalent entry already
  exists.

### Phase 7: Subsystem
- This is a platform/x86 laptop driver (peripheral, but common on Acer
  gaming laptops). The subsystem is under active development.

### Phase 8: Impact and risk
- **Who benefits:** only owners of the Acer Nitro AN16-41.
- **When it matters:** every boot on that model.
- **What they get:** platform profiles, sensors and fan control work
  without a module parameter. The severity is functional, not a crash,
  but it is the kind of hardware enablement the quirk exception exists
  for.
- **Risk:** very low. It is a 9-line table entry scoped to one DMI
  product name and reuses an already-validated quirk.

### Phase 9: Synthesis
- **For:** it is a DMI quirk for an existing driver; it is small and
  data-only; the maintainer reviewed it; it was tested on real hardware
  on an older kernel (7.0); it applies cleanly; a sibling AN515-58 quirk
  went to stable.
- **Against:** it fixes no crash. It enables existing features on one
  model.
- **Unresolved:** I did not test whether patch 2 alone was ever run
  without patch 1. The code shows the two are independent.
- **Stable rules:**
  1. Correct and tested: PASS.
  2. Real user issue (features missing on this hardware): PASS.
  3. Importance: PASS under the quirk exception.
  4. Small: PASS (+9 lines).
  5. No new APIs: PASS.
  6. Applies here: PASS.
- **Exception category:** hardware quirk / DMI match addition to an
  existing driver.

### Verification
- [Phase 1] Read the commit message with `git show 164de1f81266b`: tags
  as listed, no Fixes:/Reported-by:.
- [Phase 2] Read acer-wmi.c:400-500 and 640-730 in this tree:
  `quirk_acer_nitro_an515_58 = {.predator_v4=1, .pwm=1}` exists, and
  `set_quirks()` maps it to PLATFORM_PROFILE|HWMON|PWM.
- [Phase 3] `git log -- acer-wmi.c` on HEAD and on origin/master:
  40901719bd28a, 4b11f2336e23d and caf8342512c30 are present;
  4bee415640e9f, 9319f8ff83941 and d92df6048d227 are absent and not
  needed.
- [Phase 3] `git describe --contains 164de1f81266b` gives platform-
  drivers-x86-v7.4-1~11.
- [Phase 4] `b4 dig -a` found a single v1 2-patch series. The saved
  thread mbox has the cover letter (tested on 7.0) and Ilpo's applied
  note. No NAKs.
- [Phase 4] Read d92df6048d227: it only changes how key_num 0x4 is
  handled in `acer_wmi_notify()`, so it is independent of this patch.
- [Phase 4] The stable-queue releases contain the AN515-58 quirk
  addition (6.12.14, 6.13.3).
- [Phase 6] `git apply --check` passes (Hunk #1 at offset -28).
- UNVERIFIED: runtime behaviour on the AN16-41 with this exact 7.3.y
  tree. The tester's results on 7.0 cover the same code paths.

This is a small, maintainer-reviewed DMI quirk for an existing driver.
It makes an existing feature set work on a specific laptop and applies
cleanly here, which puts it in the standard quirk exception for stable.

**YES**

 drivers/platform/x86/acer-wmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 61ae622c93d94..5b5fdc939d9cc 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -653,6 +653,15 @@ static const struct dmi_system_id acer_quirks[] __initconst = {
 		},
 		.driver_data = &quirk_acer_travelmate_2490,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Acer Nitro AN16-41",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN16-41"),
+		},
+		.driver_data = &quirk_acer_nitro_an515_58,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "Acer Nitro AN515-58",
-- 
2.53.0

