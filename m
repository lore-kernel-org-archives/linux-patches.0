Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874035;
	b=XxsDqiN/4DjJY21nhkXY6IkZMgU7nMX/3+WUEn5Iw+voA1R4dO/QxRs6zUOLpzNEVSty
	 LHoZF1s/r0spSLEin8QLQ7K2Aw/HQ7M0g19rj7qCaLJ1TI4IsP2golkDH6iYgAyhnK//8
	 xJbnYDIC7MM5wc3rMyxwFc/1oZONSF+p7hfl3+LGKD9OL4PZ/JJ1I6IIKAAH4AhouSG0K
	 gZDrRCtadqsz/p8PPy8EfeYJY78V7mwSpTY+dCp1j0sL+RwF0+dysiiNXVqI5PS/zRJ6y
	 KX3rRioxC9vE7BZ3gkEaeMP+bN0YLLY5PFseIejAhpp+mIKmGwxoP/R+X1KUr8Llb1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Z/R42yWadJo4CTIarRCvKbjwqBZX8XcHo8Mh4D7xgpI=;
	b=Pxg8PnTf14o1+VADBaeKWbEYEL2XYtuG5YRWMm1wxytUuO2U+ADDsE6gLw/T9gfzXRqK
	 h2Wf/58xWsCweuPcZe8uSH31pxYH3kBEwBAHJRCWJRlvLuPS+apcJKkp36yUXFZJOim9n
	 ldx7J0RUuqNIos8CV6Q74gmMFPYvP+NSjd2w4fx2ac23O+rZcopuPFbrki4b4siDCAFGy
	 P073c4yhQk3rxE+tOpF430KLusV11/DT//a3B8KqOtfPbn95D0aIG7xW60gAry7MfEHLY
	 hNWQ9ncW6lPy2CgClJ5FVCkxrlK9l0x57G3zgkOZPZUXnJfqZA3Rj+pJUeDRgrO1RhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VBXZZED/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6795B608ECB5;
	Mon, 21 Dec 2026 17:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBXZZED/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5219A1F000DE;
	Mon, 21 Dec 2026 17:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874035;
	bh=Z/R42yWadJo4CTIarRCvKbjwqBZX8XcHo8Mh4D7xgpI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VBXZZED/SheYy50fhp3D1HZCxRGYID+5Z4AI606uRzvYWQ/kL4dzzAyXAL47FfCi1
	 phSQ8zGBilCSN5ElD3DS2NrSaFtYjnZDSuebtVFSjoScXWMcTwzXoKrg05f0gqXbPQ
	 d1MeZ2LJpPI4en0WTzT8P0aE+pCqEq3cnttzxGgbrVr0plal75oeMfRIfc5C3wrWBb
	 zu8sLDArJI4iHcA9a7gdbJ6L1nCPSovTIVYhz0dYU0I5Pm5llS+OpuwZkRgMQUi/XY
	 LjrCCnZYN7JkXHJgP8HY8wcuJZ41dvOyqVRLTiqcUSdfevWkzGYL1jD/GUsgDohN3Y
	 zz5GVyi+LcXxg==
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
Subject: [PATCH AUTOSEL 7.3] platform/x86: asus-armoury: add power limits quirk for FA608PM
Date: Mon, 21 Dec 2026 11:55:58 -0500
Message-ID: <20261221171316.1184659-443-sashal@kernel.org>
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

[ Upstream commit 43e909d10d5d5704efcd51d2b5c4659655efe8ab ]

Add a power limits quirk entry for the ASUS FA608PM laptop. The limits
are extracted from the device's ThrottleGear XML configuration.

Signed-off-by: Marco Scardovi <scardracs@disroot.org>
Link: https://patch.msgid.link/20261021070948.19916-3-scardracs@disroot.org
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "asus-armoury: add power limits quirk for FA608PM" go to 7.3.y?

**Recommendation: YES.** The commit is upstream 43e909d10d5d5. It adds
one DMI table entry so that the power-limit controls work on the ASUS
FA608PM laptop. It is data only, touches only that one model, and
applies cleanly here. That puts it in the same class as a device-ID or
quirk addition, which stable accepts.

## Phase 1: Commit message
- **1.1 Subject.** Subsystem `platform/x86: asus-armoury`. Verb "add".
  Claimed intent: add a power-limits table entry for the ASUS FA608PM.
- **1.2 Tags.** Signed-off-by Marco Scardovi (author). Link to the v4
  series, patch 2/7. Reviewed-by and Signed-off-by Ilpo Järvinen, who
  maintains platform/x86. There is no Reported-by, Tested-by, Fixes: or
  Cc: stable.
- **1.3 Body.** The limits are taken from the laptop's ThrottleGear XML
  (the vendor's own power configuration). The cover letter says each
  model in the series was requested by users in asusctl issue #124.
- **1.4 Hidden fix?** It is not a code fix. It is a hardware-enablement
  table entry, comparable to a device-ID or DMI quirk addition.

## Phase 2: The diff
- **2.1 Scope.** One file, `drivers/platform/x86/asus-armoury.h`,
  +31/-0. It adds one entry to the `power_limits[]` dmi_system_id table
  and changes no code.
- **2.2 Behaviour on an FA608PM.**
  - **Before:** `dmi_first_match()` finds nothing and the driver logs
    "No matching power limits found for this system".
    - `ac_rog_tunables` stays NULL, so `asus_fw_attr_add()` still
      creates the PPT and NV sysfs groups (`should_create` stays true).
    - Every read or write of those groups then returns `-ENODEV` (asus-
      armoury.h:228, 242, 261, 278).
  - **After:** AC and DC limits are populated, so the PPT and NV
    tunables work, with input checked against the vendor's min/max.
- **2.3 Category.** DMI quirk or hardware-table entry.
- **2.4 Quality.** It follows the same pattern as the roughly 80
  existing entries and uses only fields that already exist in `struct
  power_limits` / `struct power_data`.
  - No `_def` values are given, so the default shown to userspace is the
    max, as in other entries.
  - Nothing is sent to firmware at init. `armoury_set_devstate()` is
    reached only from sysfs store handlers (line 310 and others).

## Phase 3: Git history
- **3.1 Origin.** The driver was added in v6.19 (f99eb098090e4) and is
  in this tree. The neighbouring entries FA607P, FA608UM, FA608WI and
  FA608WV are all present.
- **3.2 Fixes: tag.** None, so there is nothing to follow.
- **3.3 Series.** v4 patches 1–7 each add an independent table entry
  (G713QR, FA608PM, FA608UH, FA608UP, GA402NV, G533QS, GU605CM). None
  depends on another.
- **3.4 Author.** A regular contributor adding models in batches; the
  maintainer applied them.
- **3.5 Dependencies.** None. `adf0e74e7cf19` ("let attribute groups
  decide their own visibility") is upstream but not needed by a data-
  only entry.

## Phase 4: Mailing list
- **4.1 Revisions.** `b4 dig -a` shows v1 (2026-09-19), then v3 and v4
  (2026-10-21). The changes were adding the nv_tgp min/max values (v3)
  and fixing indentation (v4). The applied version is the latest.
- **4.2 Review.** Ilpo applied the whole series (b4-ty reply
  2026-10-21). Hans de Goede, Corentin Chary, Luke Jones, Denis Benato
  and platform-driver-x86 were on Cc. There were no objections.
- **4.3 User request.** The cover letter points to asusctl issue #124. I
  did not open that issue.
- **4.5 Stable history.** No armoury table entries appear in any 7.x
  stable release in `~/stable-queue/releases`. The only armoury patches
  there are bug fixes (mini-LED in 7.0.11, dGPU in 7.3.6), so there is
  no precedent either way.

## Phase 5: Code semantics
- `power_limits[]` is read only by `init_rog_tunables()`, called from
  `asus_fw_init()` at module init (line 1161).
- That function feeds `get_current_tunables()`, which the PPT/NV sysfs
  show and store handlers use. Those files are root-writable.
- The match is a DMI substring match. I checked every existing board
  name: none is a substring of "FA608PM", and "FA608PM" matches no other
  model.

## Phase 6: This tree
- The tree is v7.3.6. The driver, the table and the neighbouring entries
  are all present.
- `git apply --check` of the upstream commit succeeds, offset 74 lines,
  no conflicts.
- No earlier FA608PM entry exists in this tree.

## Phase 7: Subsystem
- PERIPHERAL: a laptop platform driver that only affects ASUS laptops
  matching this DMI board name.
- The driver is very active, with a steady stream of per-model entries.

## Phase 8: Impact and risk
- **Who benefits:** FA608PM owners only.
- **Problem it fixes:** on 7.3.y the CPU and NVIDIA power-tuning
  interface (used by asusctl, for example) is visible but every read or
  write fails with `-ENODEV`.
- **Severity:** a functional gap on real hardware. It is not a crash or
  data corruption.
- **Risk:** close to zero. It is static data and only DMI-matched
  machines are affected. Values are bounded by vendor data and are only
  written when root asks for them.

## Phase 9: Synthesis
**For:**
- Same class as a device-ID or quirk addition.
- 31 lines of data with no code change.
- Reviewed and applied by the subsystem maintainer.
- Applies cleanly with no dependencies.
- No effect on any other machine.
- The model was requested by users.

**Against:**
- It enables a feature for a model rather than fixing broken behaviour.
- There is no precedent: no table entry from this driver has gone to 7.x
  stable.

**Stable-rules checklist:**

| Criterion | Result |
|---|---|
| Obviously correct | PASS |
| Fixes a real user-visible problem | PASS (interface fails with
`-ENODEV` on this hardware) |
| Important issue | FAIL in the strict sense; covered by the
quirk/device-ID exception |
| Small | PASS (+31) |
| No new API | PASS (no new code or attributes) |
| Applies to this tree | PASS |

**Exception category:** hardware quirk / DMI table entry for an existing
driver.

## Verification
- [Phase 1] Read the commit message and tags of 43e909d10d5d5 with `git
  show`. The body matches the candidate.
- [Phase 2] The diff only adds one dmi_system_id entry and uses existing
  `power_limits` fields (struct at asus-armoury.h:310 and 338).
- [Phase 2] Without a match, `init_rog_tunables()` returns 0 and
  `asus_fw_attr_add()` still creates the PPT groups. The show and store
  handlers return `-ENODEV` when tunables are NULL.
- [Phase 2] `asus_wmi_set_devstate` is called only from
  `armoury_set_devstate()`, which is reached only from sysfs store
  handlers, so nothing is written to firmware at init.
- [Phase 3] `git log --diff-filter=A` shows the driver was added in
  v6.19 (f99eb098090e4).
- [Phase 3] `git log origin/master`: the series is commits 1d1efe6391263
  through 61be8edd585af, each an independent table entry.
- [Phase 4] `b4 dig -a`: v1, v3 and v4 found. The v4 thread mbox shows
  the cover letter (changes per version, asusctl #124) and Ilpo's
  applied message for all 7 patches, with no objections.
- [Phase 4] `~/stable-queue/releases`: no armoury table entries in any
  7.x stable release.
- [Phase 5] Caller chain is `asus_fw_init()` → `init_rog_tunables()` →
  `dmi_first_match(power_limits)`.
- [Phase 5] Checked all board names in the table: no DMI substring
  collision with FA608PM.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds at
  offset -74.
- UNVERIFIED: the contents of asusctl issue #124, and whether the vendor
  limits are accurate. Neither affects the decision.

**YES**

 drivers/platform/x86/asus-armoury.h | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
index 8b4ff0a931386..08081e25ef308 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -713,6 +713,37 @@ static const struct dmi_system_id power_limits[] = {
 			},
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "FA608PM"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.nv_dynamic_boost_max = 15,
+				.nv_dynamic_boost_min = 10,
+				.nv_temp_target_max = 87,
+				.nv_temp_target_min = 75,
+				.nv_tgp_max = 100,
+				.nv_tgp_min = 55,
+				.ppt_pl1_spl_max = 100,
+				.ppt_pl1_spl_min = 45,
+				.ppt_pl2_sppt_max = 115,
+				.ppt_pl2_sppt_min = 60,
+				.ppt_pl3_fppt_max = 135,
+				.ppt_pl3_fppt_min = 80,
+			},
+			.dc_data = &(struct power_limits) {
+				.nv_temp_target_max = 87,
+				.nv_temp_target_min = 75,
+				.ppt_pl1_spl_max = 68,
+				.ppt_pl1_spl_min = 35,
+				.ppt_pl2_sppt_max = 71,
+				.ppt_pl2_sppt_min = 36,
+				.ppt_pl3_fppt_max = 74,
+				.ppt_pl3_fppt_min = 70,
+			},
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "FA608UM"),
-- 
2.53.0

