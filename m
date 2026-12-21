Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875232;
	b=p6KewPtHv4THj2073cm96EZ2edUf0jmPk5IwQD4axuC+X94ZoyIt1b9r1dtfsR9hFOjS
	 7D+mg+Gxb0pnG0EFm+GLsA1SnFQ9dzpU42ngGE2jvjo+uZkof7PnRMwirFe6WJPsRLtGE
	 wQpWmH/EZ+ev6fgcKSf/XcZ/Lq8BiUOavOK+PkF9yBPk3UldPArox624cVWxng+dh4whf
	 xtE/IMGGys3xBK7Y27L+/1PHiWwmN18pG14aw4/vePMNAraDfdyFKerflgw5bPPXplWtU
	 GeZ6xM7LWk2Bbr0BzvWCoLWYzWzx7HousKk7bXXBQ+7ZFnN4e722ImmqZ7BdBa7WG4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Ntm7IRqid0WcN9U+f7okypE2XgLXFX4IKo1Rfmma+rA=;
	b=0UMjqZrgZtgwZCHRejpuoQrvsV3ASnGHmXcY7s7WXeXOROzqaOaBPWc/kaaEaURK9M3Y
	 tWiHy+PAC81LDXA6Amhc0EnUUQH9XFODP4UeOIPLMlOYBlD2SfaozGzzG/ZRidx9ZeJto
	 i6rM2Gg/2WUEPtXNaClDDuU2XiKmNqRAwYU56QzCEwdFX90V+CPh9KrPVvQ6apu0w+IpH
	 PYGPQb6eqCA+lBHjBziocWeMv0+fSbbIEn2qWJbCmKMkPoofY/DkQjRnSeNEE3c1GCKGO
	 Dj92WR/MB+9iMp5qxut9fg27zuBaIuAGML7Ym+DKEQoQEY7MuLzE1kMxG5IbkM+r2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGLGOVYq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25CD60D147F;
	Mon, 21 Dec 2026 17:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGLGOVYq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96FDB1F000E8;
	Mon, 21 Dec 2026 17:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875231;
	bh=Ntm7IRqid0WcN9U+f7okypE2XgLXFX4IKo1Rfmma+rA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CGLGOVYqHONRkZJvRTBpQHB8RVIJXnCFrlszmtvg0y3GcCpnzirvXhdeQYI5BjX10
	 Ik5AYqS8IDyPWkw45otbOxCXgr9yVnwEJpo5Fuq5SUaLYvEjzC5COtOrwss42R80t+
	 GdAZz/O0IJpKkIeLcelIrK28VLdULWkK6sTggvEcWudHY0raj4B3msUlF6ZngJrDO0
	 aLnPRK+MBlnpp5bWrmy3BdGaCuaGh5kjIrlPzVR9QpqgOS2zN9j3hudTmFjHaw966U
	 z5lgsSpXLpipPlUgHQShBoQAK+vK5Rrz3HaK2OB1LZA5Z0bKxED3Btn8kW/K19IBg+
	 3YoNCKx4VpYCw==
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
Subject: [PATCH AUTOSEL 7.3] platform/x86: asus-armoury: add power limits quirk for GA402NV
Date: Mon, 21 Dec 2026 12:07:06 -0500
Message-ID: <20261221171316.1184659-1111-sashal@kernel.org>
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

[ Upstream commit a2cc819aac6877258a8222ae40a3b349d844e2a9 ]

Add a power limits quirk entry for the ASUS GA402NV laptop. The limits
are extracted from the device's ThrottleGear XML configuration.

Signed-off-by: Marco Scardovi <scardracs@disroot.org>
Link: https://patch.msgid.link/20261021070948.19916-6-scardracs@disroot.org
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It adds one DMI table entry for
the ASUS GA402NV to a driver that already exists in this tree. That's a
hardware quirk for an existing driver, which the stable rules allow, and
it can't affect any other machine.

The one thing against it: no stable branch from 6.19.y through 7.3.y has
ever taken an asus-armoury power-limits entry. The only armoury patches
in stable-queue are real bug fixes (mini-LED in 7.0.11, dGPU disable in
7.3.6). So this would be the first entry of its kind. If you'd rather
not start, the other six entries from the same series would need the
same decision.

## Phase 1: Commit message
- **1.1 Subject:** `platform/x86: asus-armoury`, action "add", a power-
  limits quirk for the GA402NV.
- **1.2 Tags:** author Marco Scardovi; `Reviewed-by` and `Signed-off-by`
  from Ilpo Järvinen, the pdx86 maintainer; a `Link:` to the posting
  (`20261021070948.19916-6-…`). No `Fixes:`, `Reported-by:` or `Cc:
  stable`.
- **1.3 Body:** the limits come from the laptop's own vendor
  configuration (ThrottleGear XML). The message doesn't name a symptom.
- **1.4 Hidden fix?** It isn't a code fix. It's an enablement quirk:
  without the entry, the power controls on this laptop don't work (see
  2.2).

## Phase 2: Diff
- **2.1 Scope:** one file, `drivers/platform/x86/asus-armoury.h`, +31
  lines and nothing removed. It only adds an entry to the
  `power_limits[]` table.
- **2.2 Before and after:**
  - **Before:** on a GA402NV, `init_rog_tunables()` (`asus-
    armoury.c:1032`) finds no match, logs "No matching power limits
    found for this system" and returns without setting up any power
    values.
  - **What users see:** `asus_fw_attr_add()` still creates the power-
    limit sysfs controls (CPU package limits, Nvidia dynamic boost and
    temperature target). But the macros at `asus-
    armoury.h:228/242/261/278` return `-ENODEV` on every read or write.
    The controls exist and none of them work.
  - **After:** the entry matches, AC and DC limits are set up, and
    writes are accepted within the vendor min/max range.
- **2.3 Category:** hardware quirk (DMI match table entry).
- **2.4 Quality:** the struct uses exactly the same fields as the
  GA402NJ entry next to it. It leaves out `nv_dynamic_boost_def`, which
  the driver marks "unused", and the default display falls back to the
  max value. Regression risk for other systems is zero. I checked every
  board name in the table: none is a substring of "GA402NV", so the new
  entry is the only one that can match.

## Phase 3: Git history
- **3.1 Blame:** the table and driver are already in v7.3. The
  neighbouring GA402NJ entry (0b38a42bf59fc) is in v7.3 too.
- **3.2 `Fixes:` tag:** none. There's no code bug to trace back.
- **3.3 Series:** this is patch 5/7 of v4. Every patch adds its own
  entry for a different laptop. None depends on another.
- **3.4 Author:** a regular contributor adding entries that users
  request. The maintainer reviewed and applied it.
- **3.5 Dependencies:** none. `git apply --check` applies cleanly on
  v7.3.6, at a 198-line offset.

## Phase 4: Mailing list
- **4.1 History:** `b4 dig -a` shows v1 (2026-10-15) through v4
  (2026-10-21). The changes were indentation, grammar and extra fields
  for other models. The applied version is the latest.
- **4.2 Reviewers:** Ilpo applied the whole series and raised no
  concerns.
- **4.3 User demand:** the cover letter says the models are added
  because users asked for them in asusctl issue 124 on GitHub. Real
  users want this hardware supported.
- **4.4 Rest of series:** six other independent entries: G713QR,
  FA608PM, FA608UH, FA608UP, G533QS and GU605CM.
- **4.5 Stable discussion:** a lore search for asus-armoury AUTOSEL
  postings returned nothing. It may simply have failed (see
  Verification).

## Phase 5: Code reach
- **5.1 Functions involved:** no function changes. The data is used by
  `init_rog_tunables()` and `asus_fw_attr_add()`, and by the show/store
  macros in the header.
- **5.2 / 5.4 Callers:** these run at module init. Only the root-
  writable firmware-attributes controls use the values, and only on a
  machine whose board name contains "GA402NV".
- **5.5 Similar patterns:** dozens of identical entries already sit in
  the same table.

## Phase 6: This tree (v7.3.6)
- **6.1 Code present:** yes. The driver, the table and the GA402NJ
  neighbour are all here, and no GA402NV entry exists yet.
- **6.2 Backport difficulty:** applies cleanly.
- **6.3 Earlier fix:** none. `stable-rc` 7.3.y has no pending armoury
  table changes.

## Phase 7: Subsystem
- **7.1 Area:** x86 platform drivers, one specific laptop. Peripheral.
- **7.2 Activity:** very active, with many entries added each cycle.

## Phase 8: Impact and risk
- **8.1 Who is affected:** only GA402NV owners.
- **8.2 Trigger:** every boot on that laptop.
- **8.3 Failure mode:** power and thermal tuning through the kernel
  interface returns `-ENODEV`. That's a functional gap, not a crash, so
  severity is low to medium.
- **8.4 Benefit vs risk:** real but narrow benefit, effectively zero
  risk.

## Phase 9: Decision
- **For backporting:**
  - It's a quirk or device-ID-style data entry for an existing driver.
  - It's 31 lines of data only.
  - It applies cleanly.
  - The maintainer reviewed it and users asked for it.
  - Other machines can't be affected.
- **Against backporting:**
  - It fixes no crash or data problem; it enables functionality.
  - Stable has never taken one of these entries before.
- **Stable rules checklist:**
  1. Obviously correct and tested: PASS. It mirrors the neighbouring
     entry and uses the vendor's own values.
  2. Fixes a real issue for users: PASS. The controls are dead on this
     laptop without it.
  3. Important issue: FAIL on severity. It relies on the quirk exception
     instead.
  4. Small and contained: PASS.
  5. No new features or APIs: PASS. It's a data entry only.
  6. Applies to this tree: PASS.
- **Exception category:** hardware quirk / DMI match entry for an
  existing driver.

## Verification
- **[Phase 1]** Tags read from `git show a2cc819aac687`. No `Fixes:` or
  `Reported-by:`.
- **[Phase 2]** Read `asus-armoury.c`:
  - `init_rog_tunables()` (around lines 1025–1140): returns early when
    nothing in the table matches.
  - `asus_fw_attr_add()` (around 908–1000): creates the power controls
    when there are no tunables.
- **[Phase 2]** Read the `__ROG_TUNABLE_*` macros in the header (lines
  222–280): they return `-ENODEV` when there are no tunables.
- **[Phase 2]** Ran a loop over every board name in the table. None is a
  substring of "GA402NV".
- **[Phase 2]** The fields used match the GA402NJ entry.
  `nv_dynamic_boost_def` is commented "unused" in `struct power_limits`
  (line 327).
- **[Phase 3]** `git describe` reports v7.3.6. `git apply --check`
  succeeded (Hunk #1 at offset -198).
- **[Phase 3]** Upstream commit a2cc819aac687 is in `linus-next` after
  v7.3, with the six sibling entries.
- **[Phase 4]** Ran `b4 dig -a` (v1→v4) and read the v4 thread with `b4
  mbox`. Found the cover letter citing asusctl issue 124, and Ilpo's
  "applied" mail with no objections.
- **[Phase 6]** `git log` v6.19..6.19.y, v7.0..7.0.y, v7.1..7.1.y,
  v7.2..v7.2.15, v7.3..v7.3.6 and v7.3.6..7.3.y on the header: no
  armoury table entries were ever backported.
- **[Phase 6]** `stable-queue` holds only two armoury patches, both bug
  fixes.
- **UNVERIFIED:** my lore search for armoury AUTOSEL postings returned
  nothing, and the query may have failed silently. I can't tell whether
  earlier entries were turned down for stable or just never picked.
- **UNVERIFIED:** I didn't build it. The change is initializer data
  using fields that already exist, so I judged a compile check
  unnecessary.

**YES**

 drivers/platform/x86/asus-armoury.h | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
index 08081e25ef308..9e96c651420a5 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -1180,6 +1180,37 @@ static const struct dmi_system_id power_limits[] = {
 			},
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "GA402NV"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.nv_dynamic_boost_max = 25,
+				.nv_dynamic_boost_min = 5,
+				.nv_temp_target_max = 87,
+				.nv_temp_target_min = 75,
+				.ppt_pl1_spl_def = 35,
+				.ppt_pl1_spl_max = 80,
+				.ppt_pl1_spl_min = 15,
+				.ppt_pl2_sppt_def = 65,
+				.ppt_pl2_sppt_max = 80,
+				.ppt_pl2_sppt_min = 25,
+				.ppt_pl3_fppt_max = 80,
+				.ppt_pl3_fppt_min = 35,
+			},
+			.dc_data = &(struct power_limits) {
+				.nv_temp_target_max = 87,
+				.nv_temp_target_min = 75,
+				.ppt_pl1_spl_max = 35,
+				.ppt_pl1_spl_min = 15,
+				.ppt_pl2_sppt_max = 35,
+				.ppt_pl2_sppt_min = 25,
+				.ppt_pl3_fppt_max = 65,
+				.ppt_pl3_fppt_min = 35,
+			},
+		},
+	},
 	{
 		.matches = {
 			// This model is full AMD. No Nvidia dGPU.
-- 
2.53.0

