Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873302;
	b=ZuLbw0g3Eg4U3PyOvURlz8XjIJIDXczKk/kcBhXg8IacW6LdyvfHIt4sdeO7Y6cQw1Kv
	 92116IJ2czWckVko9fma/CKmELjTlmgqW57PLDiGddEGuyGjX6UvDlNwRzIlEsLl4JYL0
	 63cOyKxbOZe5afbdyKtXmvSSf01AwhqnUA3fnlinqC/jOTUy0dyICvTlsBFLFqFdNbifU
	 i+nivQOqOXuGAVtXzcCJEGCYbZth6MvykYgKJqE82OWnr7JmVEC3CVhfaHUO/v2cJ35Ib
	 WuwJICiSGatxIhJ7hu5kS94tVYwep/cEv8TU4JBm4M2sj7DfIDSnuSZBLIB4lKCI0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=hZOcIZz4kUdWLIAM4aHM71bnv4Lbers4aAGcrrbKpaw=;
	b=5Yy1WIZnmex9k0i8S1Jlp9hipRD7318RsR0wRZtrz7kWhV1fXpGfMMcTX51PVCghQNZQ
	 IDGQvrwjX8xispVNfMGXQ2asxiCTrClcUXNsR7GT3ScsW9YKtgOPM4/HUsV3P8UzWoX5S
	 tkVbi9b1RGeDjkl2T2mGUiYHhYP6G1+L6gE8RDKFXmzr3bBgX3dN1Og1FcYlK8vOr8XaS
	 GZuwN7ZEbZqaCd+t3vU5VkivVEKqyvAXqBgSAN3UzvPCY+CRjrmrXnZyqN3S53AeDalj0
	 dZdDncL+E5ATaFpLoniz4HeN3GUQNP9/o0GjJQjI5vjsaP7q8DuMDU76HjPhb23OxNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF6d7sME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824EC606CB94;
	Mon, 21 Dec 2026 17:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF6d7sME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A3E01F000DB;
	Mon, 21 Dec 2026 17:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873302;
	bh=hZOcIZz4kUdWLIAM4aHM71bnv4Lbers4aAGcrrbKpaw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EF6d7sMEUf3e2yu2qUjCOJRJewRm1PT1eOv8h6QZwALa2Ve/ehrK9S8EUFuFoDr+6
	 nvkXx0SmzmPLW8hXwNt8WkQiO2MXx7jbh2BEun5g6t/G4VTuW0jwCjbI4L16frnEMK
	 o/wcGsTDGH+GDU1u3Kk0ozU/oz1Eb2LiA1ZN+uOIM2gfyZOUC75B32Z10XSLOimKOB
	 xzgjIZQO8u+3tGdJ5j7T2xBNf7yZ7hPYFxN55JOLmzdvRleaG+hggIEJ2wG+SQqA0W
	 6+eOOwX32XGpR5UIwZvZwApkyzss4hcm6G4D3hGybZHH/SB5BkwySxAelEUnCCAdjV
	 Ddhj4u/lL+Itw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Mert=20Erdo=C4=9Fan?= <mrterdo75@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] platform/x86: hp-wmi: Add Victus 16-d1xxx board 8A26 support
Date: Mon, 21 Dec 2026 11:49:32 -0500
Message-ID: <20261221171316.1184659-57-sashal@kernel.org>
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

From: Mert Erdoğan <mrterdo75@gmail.com>

[ Upstream commit 42ae226dee4e506bec95f497421b3235a66a4341 ]

The Victus 16-d1xxx ships with at least two DMI board names. 8A25 is
already listed in victus_thermal_profile_boards, but 8A26 is not, so
on those machines the driver falls back to the generic thermal policy.
Selecting a platform profile then never issues the Victus performance
mode WMI call (HPWMI_SET_PERFORMANCE_MODE via HPWMI_GM), and the
firmware keeps the GPU's +15 W configurable TGP offset disabled.

Add 8A26 to the list so these machines use the same Victus thermal
profile path as 8A25.

Assisted-by: claude-opus-5-5
Signed-off-by: Mert Erdoğan <mrterdo75@gmail.com>
Link: https://patch.msgid.link/20261015-hp-wmi-victus-8a26-v2-1-3a9e40e00e64@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I've finished checking the code, history and lore thread. The verdict is
YES: this is a one-line board-ID addition for hardware the driver
already supports.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [platform/x86: hp-wmi] [Add] [add DMI board name
8A26 to the Victus thermal profile board list]

**Step 1.2.** Record:
- Upstream commit: 42ae226dee4e5 (in `platform-drivers-x86-v7.4-1`).
- Author: Mert Erdoğan.
- Reviewed-by and Signed-off-by: Ilpo Järvinen, the pdx86 maintainer.
- Link: patch.msgid.link/20261015-hp-wmi-victus-8a26-v2-1-…
- Assisted-by: claude-opus-5-5.
- There is no Fixes:, Reported-by: or Cc: stable tag. Missing Fixes: and
  Cc: stable is expected for this review. The lore thread carries a
  `Tested-by: Ege Kundakçıoğlu` (on patch 2/2, the 88EE board).

**Step 1.3.** Record: The Victus 16-d1xxx ships with board name 8A25 or
8A26, and only 8A25 is listed. On 8A26 the driver uses the generic
thermal policy, so selecting a platform profile never issues
`HPWMI_SET_PERFORMANCE_MODE` via `HPWMI_GM`. The user-visible symptom is
that "performance" leaves the GPU's +15 W cTGP offset disabled. The
cover letter measured the GPU power limit at 60 W unpatched and 75 W
patched in performance mode on an RTX 3050. The firmware feature only
works on these machines through an acpi_call workaround.

**Step 1.4.** Record: This is not a hidden memory-safety fix. It is a
hardware-enablement / quirk-table entry for an existing driver path, and
the behaviour is wrong without it on real hardware.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, +1/−0, in the static array
`victus_thermal_profile_boards[]`. It is a single-line, surgical change.

**Step 2.2.** Record: Before, `is_victus_thermal_profile()` returns
false on 8A26, so `thermal_profile_setup()` picks the generic
`hp_wmi_platform_profile_ops`. After, it returns true, so the driver
uses `platform_profile_victus_ops`. The set path is
`platform_profile_victus_set_ec()` → `omen_thermal_profile_set()` →
`hp_wmi_perform_query(HPWMI_SET_PERFORMANCE_MODE, HPWMI_GM, …)`. The
probe also offers QUIET, BALANCED and PERFORMANCE, and the power-source
notifier re-applies the profile.

**Step 2.3.** Record: (h) Hardware workaround, a DMI board-ID table
entry. 8A26 joins the code path already used by 8A25 (same laptop
family) and 88F8.

**Step 2.4.** Record: The change is obviously correct and only takes
effect when DMI_BOARD_NAME is exactly "8A26". I confirmed with grep that
8A26 appears in no other table: not omen, not victus_s, not
feature_boards. Regression risk to other machines is zero.

## Phase 3: Git history

**Step 3.1.** Record: The array came from 2515e54267c98, "Add thermal
profile for Victus 16-d1xxx" (v6.5 merge window). It is present in this
tree.

**Step 3.2.** Record: No Fixes: tag to follow. Functionally the omission
dates back to 2515e54267c98, which listed only 8A25.

**Step 3.3.** Record: The file has had many recent board-ID additions
(8A17, 8A43, 8D88, 8BB3, 8BA9, 8BAA, Victus 15-fb0xxx). The sibling
patch ae4710d689c86 (88EE) is a separate, independent one-liner. This
commit stands alone.

**Step 3.4.** Record: The author is a new contributor. The patch was
reviewed and applied by the subsystem maintainer.

**Step 3.5.** Record: No prerequisites. `git apply --check` on v7.3.6
succeeds (hunk at line 236, offset −3).

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -a` shows v1 on 2026-10-07 and v2 (series
0/2 with 88EE) on 2026-10-15. v2 only shortened the changelogs and
merged the two patches into one series; the applied version is the
latest. The cover letter has test data (nvidia-smi power limits, and
behaviour after replugging AC) from the patched module built on 7.2.9.
Ilpo's b4-ty applied both, with no objections or NAKs. There was no
explicit stable nomination.

**Step 4.2.** Record: Sent to Hans de Goede and Ilpo Järvinen, Cc
platform-driver-x86 and LKML. The maintainer reviewed it.

**Step 4.3.** Record: No bug tracker link. The real-hardware problem is
documented in the cover letter, with numbers from the author and a
tester.

**Step 4.4.** Record: The 2/2 sibling (88EE) is an independent board-ID
addition and not needed for this one.

**Step 4.5.** Record: No stable-specific discussion found. As precedent,
the similar board addition b49027f170171 (OMEN 8A17) is already in this
7.3.y tree.

## Phase 5: Semantic analysis

**Step 5.1.** Record: Data only; the effect is through
`is_victus_thermal_profile()`.

**Step 5.2.** Record: Callers are `thermal_profile_setup()`,
`hp_wmi_platform_profile_probe()`, the resume path and the init code at
lines 3006 and 3030 (hwmon/powersource notifier). They run at probe and
at profile change.

**Step 5.3.** Record: `omen_thermal_profile_set()` makes the WMI GM 0x1A
query, the same as on 8A25.

**Step 5.4.** Record: Reachable on 8A26 hardware through the sysfs/ACPI
platform_profile interface (power-profiles-daemon and similar).

**Step 5.5.** Record: The same pattern has been applied many times for
other Omen/Victus boards.

## Phase 6: Local tree

**Step 6.1.** Record: The tree is v7.3.6.
`victus_thermal_profile_boards[]` lists 88F8 and 8A25, and 8A26 is
missing, so the problem exists here.

**Step 6.2.** Record: Clean apply (offset −3).

**Step 6.3.** Record: No other fix for 8A26 is present.

## Phase 7: Subsystem

**Step 7.1.** Record: drivers/platform/x86/hp, a laptop vendor driver.
PERIPHERAL, but used on a widely sold consumer laptop line.

**Step 7.2.** Record: Very active, with frequent board-ID additions that
are routinely taken into stable.

## Phase 8: Impact and risk

**Step 8.1.** Record: Only HP Victus 16-d1xxx owners whose board name is
8A26.

**Step 8.2.** Record: Triggered every time on those machines whenever a
platform profile is selected.

**Step 8.3.** Record: The failure mode is a firmware feature never being
enabled (about 15 W less GPU power in performance mode) and the wrong
profile set offered. There is no crash. Severity is LOW-MEDIUM as
functional hardware misbehaviour, the typical quirk/ID category.

**Step 8.4.** Record: Benefit is moderate for the affected users. Risk
is close to zero: one string, exact DMI match, using an existing and
tested code path. The ratio is favourable.

## Phase 9: Synthesis

**For backporting:**
- A board-ID quirk entry for an existing driver path; this exception
  category is routinely accepted.
- One line, maintainer-reviewed, and tested on real hardware with
  measured results.
- Applies cleanly.
- A similar entry (8A17) is already in this 7.3.y tree.

**Against backporting:** No crash or security impact. It is a hardware-
enablement fix.

**Unresolved:** None material.

**Stable rules checklist:**
1. Obviously correct and tested: PASS.
2. Real bug: PASS (the firmware performance mode is never set on 8A26).
3. Important: PASS under the device-ID/quirk exception.
4. Small: PASS (+1 line).
5. No new feature or API: PASS (an existing path enabled for one more
   board).
6. Applies: PASS.

**Exception category:** Device ID / DMI quirk-table addition to an
existing driver.

## Verification
- [Phase 1] Parsed the tags in the provided message and in upstream
  42ae226dee4e5 (`git show`): Reviewed-by and SoB from Ilpo; no Fixes:
  or Reported-by:.
- [Phase 2] Diff is +1 line in `victus_thermal_profile_boards[]`. `grep
  8A26` in the local file shows it is absent from every other table.
- [Phase 2/5] I read `is_victus_thermal_profile()` (line 1915),
  `platform_profile_victus_set_ec()` (line 1959),
  `omen_thermal_profile_set()` (line 830, issues
  `HPWMI_SET_PERFORMANCE_MODE` / `HPWMI_GM`) and the ops selection in
  `thermal_profile_setup()`. This confirms the path the commit message
  describes.
- [Phase 3] `git log -S` shows the array came from 2515e54267c98
  (`platform-drivers-x86-v6.5-1`).
- [Phase 3] The upstream commit is in `platform-drivers-x86-v7.4-1`, and
  its sibling ae4710d689c86 is independent.
- [Phase 4] `b4 dig -a`: v1 on 2026-10-07, v2 on 2026-10-15, and the
  applied version is v2. In the thread mbox, the cover letter has test
  data and Ilpo's b4-ty applied both, with no objections.
- [Phase 6] `git describe HEAD` gives v7.3.6. The array lacks 8A26, and
  `git apply --check` succeeds (offset −3).
- [Phase 6] `git merge-base --is-ancestor` shows b49027f170171 (OMEN
  8A17 board addition) is in this tree, a precedent for this kind of
  entry in 7.3.y.
- UNVERIFIED: I did not test on 8A26 hardware myself; I relied on the
  author's and tester's results in the cover letter.

This is a one-line DMI board-ID addition that routes an existing laptop
variant through the driver path its twin (8A25) already uses. It fixes
real, measured misbehaviour on that hardware, carries no risk to other
systems, and applies cleanly to 7.3.6.

**YES**

 drivers/platform/x86/hp/hp-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 1a597ad1478ae..2ad694a0a8e1b 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -236,6 +236,7 @@ static const char * const omen_timed_thermal_profile_boards[] = {
 static const char * const victus_thermal_profile_boards[] = {
 	"88F8",
 	"8A25",
+	"8A26",
 };
 
 /* DMI board-specific feature data for Omen and Victus laptops. */
-- 
2.53.0

