Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873408;
	b=FMLpWIeeOpeGLI/hyrmPs2NLXtYYYs1jc5rLIBtiakSkHHxrDQG2ngR+Ftl2+nGn4fuM
	 uTO+Co1bzeNI07aYcAi1LHpiMS64FPlZ0wfBNqBwlWDyzj98Ayr15yteKeLK90dsIFyMv
	 zy94C8WSa8284ct+vjD/e7Oltvtq/dNS+mm3C6i13txX3RMngy8WVYV4sOUxFHKI0UGp2
	 MsQClkwnhLH7NKXYo0ssItJS0pHr7WFbK4zEOsAS/VcpKdPWwo9L4boTMsoPAKLsmzQbZ
	 ew9hrqqDtnFUCmmlnevWNVy6uFzetLnQbRxSILUP4LHK+nG/mz8y3AqXAcTwtXm8LhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=zdSIkD4Gv5KDmkNT+gy4s6gPpz4zGp8XZquQefBXz5Q=;
	b=QxoalnbsPie3GNeTPOOTtZRVoKAOZRu9OIOEB9f/godGsMkAkMrECtq3WSzQEdkJYtui
	 3R2izJ5c/CI5AiPodmt60ShDXAJqEdZK/e5Qoxn6OQRqp7UKoX5Tl9YHX8+x/v3JVSGKv
	 EaZL+r9B8i6uFsnFn/Kz+W5E5H/W01M8axh64g5s9GWdSAUxgeVHSGdTXbekuHY3amYNE
	 KZ4cZZev5chf2TiScDwDOWY7+KOKDsLJMaZDO+HySEVajeTqrUrybNK+ezsbqIcJFuCn4
	 /hpxi1x52peCLcipu/aWsUI8ARRMCu9/hFREj3Kwl0jSiRI9gpjWYG5N9lPLiprhBtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCQngtxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F9C607B8DA;
	Mon, 21 Dec 2026 17:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCQngtxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF53B1F000DE;
	Mon, 21 Dec 2026 17:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873407;
	bh=zdSIkD4Gv5KDmkNT+gy4s6gPpz4zGp8XZquQefBXz5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fCQngtxnbYW5vfPi9PP8qINdAdYo556Hh3ARljP7mED7imS/K18rOuHKm+qv9mgjp
	 McIGGe1tPz6Xika5L03ljyS3Mhox7jr0K68XjXR9WXHEl3w73k4OuDRgdFUWXAY2uE
	 /3VlCQ7z/ChkV4u+0MOjRhMi7LxEyYMp/pzDHXlh7Evc5ONG37ONBr64WiETMhk/Mw
	 A+nLv0JonlJWoQT3yzKydPwc27N1Vc5lU1RzU6muP+rfSHe+lFYYiitpg4JEE9T569
	 FMB54Va5sa4bXlt1wfZTjd8T8jkKxfoyOrgzBlKvXkzvordMz9fpmthuwmeKUP4/q7
	 lBnUIBWNjSUcA==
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
Subject: [PATCH AUTOSEL 7.3-6.12] platform/x86: acer-wmi: Cycle platform profile on mode key 0x4
Date: Mon, 21 Dec 2026 11:50:28 -0500
Message-ID: <20261221171316.1184659-113-sashal@kernel.org>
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

[ Upstream commit d92df6048d22799d04c98616cc42f0601c0edcab ]

On some Nitro models using the Predator Sense v4 interface, such as the
Nitro AN16-41, the mode key raises WMID_GAMING_TURBO_KEY_EVENT with
key_num 0x4 instead of 0x5. The driver routes key_num 0x4 to
acer_toggle_turbo(), which returns immediately on machines without
ACER_CAP_TURBO_LED because WMID_gaming_get_u64() rejects the missing
capability, so the key press is silently dropped.

Only toggle turbo for key_num 0x4 when the turbo LED capability is
present, and cycle the platform profile otherwise. Machines with the
turbo quirk keep their current behaviour, and on every other machine
key_num 0x4 was previously a no-op.

Tested on an Acer Nitro AN16-41 (BIOS V1.03), where the mode key sends
the event payload 07 04 01 00 and now cycles the platform profile.

Assisted-by: LLM
Signed-off-by: Dennis Nilsson <kontakt@dennisnilsson.se>
Link: https://patch.msgid.link/20261017-acer-nitro-an16-41-v1-1-c2e7a0ee7303@dennisnilsson.se
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The mode key on Nitro laptops like the AN16-41 does nothing in 7.3.6.
This 7-line change fixes that and doesn't change any machine with the
turbo button. It's a hardware workaround that stable takes regularly, so
it should go in, along with its sibling DMI patch.

## Phase 1: Commit message

- **1.1 Subject:** `platform/x86: acer-wmi`, verb "Cycle". It makes the
  mode key work when it reports key_num 0x4. **Record:** a hardware key-
  handling fix.
- **1.2 Tags:**
  - No Fixes:, Reported-by:, Tested-by: or Cc: stable.
  - Reviewed-by and Signed-off-by from Ilpo Järvinen, the platform/x86
    maintainer.
  - Link: patch.msgid.link `…-v1-1-…` (patch 1/2).
  - "Assisted-by: LLM".
  - **Record:** reviewed and merged by the maintainer; the author tested
    it on the hardware.
- **1.3 Body:** On the Nitro AN16-41 the mode key sends
  `WMID_GAMING_TURBO_KEY_EVENT` with key_num 0x4. The driver sends 0x4
  to `acer_toggle_turbo()`. That function returns at once without
  `ACER_CAP_TURBO_LED`, so the key press is dropped. Tested on BIOS
  V1.03 with payload `07 04 01 00`. **Record:** a hotkey that doesn't
  work. No crash or corruption.
- **1.4 Hidden fix?** **Record:** it's an open functional fix: the key
  press is lost.

## Phase 2: The diff

- **2.1 Scope:** One file, +7/−2, one function (`acer_wmi_notify()`).
  **Record:** a small fix in one file.
- **2.2 Before → after:**
  - Before: key 0x4 always called `acer_toggle_turbo()`, which does
    nothing when there's no turbo LED capability.
  - After: key 0x4 still calls `acer_toggle_turbo()` when
    `ACER_CAP_TURBO_LED` is set. Otherwise it calls
    `acer_thermal_profile_change()` if `ACER_CAP_PLATFORM_PROFILE` is
    set.
  - Key 0x5 is unchanged.
- **2.3 Category:** **Record:** (h) hardware workaround, routing a
  firmware key event correctly.
- **2.4 Quality:** **Record:**
  - Obviously correct. Machines with `TURBO_LED` take exactly the same
    path as before.
  - On every other machine the 0x4 path did nothing before. It now
    reaches an existing function that is already guarded by the
    capability check.
  - The new call is the same one the 0x5 branch already makes.

## Phase 3: Git history

- **3.1 Blame:** **Record:**
  - Key 0x4 → turbo came from ca42c119fc6746 (v5.15 merge window).
  - Key 0x5 → profile came from 6bb5153dfbaf8 (v6.8, PHN16-71).
  - Both are in this tree.
- **3.2 Fixes:** **Record:** none; ca42c119fc6746 effectively assumed
  0x4 always means turbo.
- **3.3 Related commits:** **Record:** this is patch 1/2. Patch 2/2 is
  164de1f81266b, "Add support for Acer Nitro AN16-41", a DMI quirk that
  reuses `quirk_acer_nitro_an515_58`. Patch 1 doesn't need patch 2 to
  build or run.
- **3.4 Author:** **Record:** an outside contributor; the maintainer
  reviewed it.
- **3.5 Dependencies:** **Record:** none.
  - `acer_thermal_profile_change()` (line 2208), `has_cap()`,
    `ACER_CAP_TURBO_LED` and `ACER_CAP_PLATFORM_PROFILE` all exist in
    7.3.6.
  - `acer_thermal_profile_change()` is defined before
    `acer_wmi_notify()`.

## Phase 4: Mailing list

- **4.1 Thread:** b4 dig found the v1 series, the only revision. The
  cover letter says both patches were tested together on the AN16-41
  running 7.0. Ilpo's b4-ty applied both to for-next on 2026-10-21.
  **Record:** no objections, no NAKs, no stable nomination.
- **4.2 Review:** **Record:** sent to the maintainers (Lee Chun-Yi, Hans
  de Goede, Ilpo) and platform-driver-x86; reviewed by Ilpo.
- **4.3 Bug report:** **Record:** none beyond the author's own hardware.
- **4.4 Series:** **Record:** see 3.3; 2/2 is the matching DMI-quirk
  patch.
- **4.5 Stable history:** **Record:** nothing in queue-7.3. Stable has
  taken similar acer-wmi patches before, e.g. support for Nitro
  AN515-58, PH16-71 and PH18-71, "ignore backlight event", "ignore AC
  events" and "support for P key on TM8372".

## Phase 5: Code analysis

- **5.1 Function:** **Record:** `acer_wmi_notify()`.
- **5.2 Caller:** **Record:** the WMI event notify handler, which runs
  on every firmware hotkey event.
- **5.3 Callee:** **Record:** `acer_thermal_profile_change()` either
  calls `platform_profile_cycle()` (`cycle_gaming_thermal_profile`
  defaults to true) or toggles turbo through the WMI misc setting.
- **5.4 Reachability:** **Record:** a physical key press on an affected
  machine.
- **5.5 Others affected:** **Record:** machines that have the platform
  profile but no turbo LED.
  - Through DMI: AN515-58, PHN16-71, PH16-71 and PH18-71.
  - Anyone loading the driver with `predator_v4=1`.
  - On these, a 0x4 event used to do nothing and now cycles the profile.
    Whether their firmware ever sends 0x4 is not verified.

## Phase 6: This tree (v7.3.6)

- **6.1 Code present:** **Record:** yes, the same 0x4/0x5 code at lines
  2532–2537.
- **6.2 Applies:** **Record:** `git apply --check` succeeds (offset
  −34). Patch 2/2 also applies cleanly.
- **6.3 Already fixed:** **Record:** no other fix for this is in the
  tree.

## Phase 7: Subsystem

- **7.1 Criticality:** **Record:** platform/x86 laptop driver,
  PERIPHERAL.
- **7.2 Activity:** **Record:** active; 7 acer-wmi commits went into
  mainline after v7.3.

## Phase 8: Impact and risk

- **8.1 Who is affected:** **Record:** Acer Nitro/Predator v4 laptops
  with no turbo LED whose mode key sends 0x4. In 7.3.6 the AN16-41 needs
  `predator_v4=1` unless 164de1f81266b is also taken.
- **8.2 Trigger:** **Record:** every press of the mode key.
- **8.3 Severity:** **Record:** LOW-MEDIUM. A dead hardware key, no
  crash.
- **8.4 Risk vs benefit:** **Record:** low benefit and very low risk.
  - Benefit: the key works on real hardware.
  - Risk: turbo machines are untouched, and elsewhere only a do-nothing
    path changes, using an existing function that is already guarded by
    a capability check.

## Phase 9: Decision

- **9.1 Evidence:**
  - For: tiny, reviewed by the maintainer, tested on hardware, in the
    workaround category stable takes for this driver, applies cleanly.
  - Against: not a crash or security fix. On its own it only helps
    `predator_v4=1` users until the DMI quirk is also taken.
  - Unresolved: whether other non-turbo v4 models ever send 0x4.
- **9.2 Stable rules:**
  1. Obviously correct and tested: PASS.
  2. Fixes a real bug: PASS (dead mode key).
  3. Important issue: borderline; it's hardware enablement for a
     specific machine.
  4. Small and contained: PASS (+7/−2).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- **9.3 Exception category:** hardware workaround for a specific
  laptop's firmware key reporting.
- **9.4 Verdict:** backport it, ideally together with 164de1f81266b so
  the AN16-41 works without a module parameter.

## Verification

- [Phase 1] Read the commit message of d92df6048d227 in `origin/master`.
  It is in tag `platform-drivers-x86-v7.4-1`.
- [Phase 2] Read the diff against the local code.
  `WMID_gaming_get_u64()` returns `AE_BAD_PARAMETER` without the
  capability, so `acer_toggle_turbo()` returns −1 and does nothing.
- [Phase 3] `git blame` lines 2532–2537: ca42c119fc6746 (v5.15) and
  6bb5153dfbaf8 (v6.8). Listed v7.3..origin/master: the sibling patch is
  164de1f81266b.
- [Phase 4] `b4 dig -a`: only v1. Saved the thread mbox: cover letter
  says tested on 7.0; Ilpo applied it; no NAKs and no stable mention.
- [Phase 5] Read `acer_thermal_profile_change()`, `set_quirks()`,
  `find_quirks()` and the DMI table to get the list of affected models.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` passes for
  both patches. Grepped `~/stable-queue` and found nothing for this
  commit.
- [Phase 7/8] Looked at acer-wmi patches already in stable releases to
  compare with past decisions.
- UNVERIFIED: no compile test. Correctness was checked by reading: every
  symbol used is in scope. Also unverified whether AN515-58, PHN16-71,
  PH16-71 or PH18-71 firmware ever sends key_num 0x4.

**YES**

 drivers/platform/x86/acer-wmi.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 5b5fdc939d9cc..3b81675effdad 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -2539,8 +2539,13 @@ static void acer_wmi_notify(union acpi_object *obj, void *context)
 		acer_kbd_dock_event(&return_value);
 		break;
 	case WMID_GAMING_TURBO_KEY_EVENT:
-		if (return_value.key_num == 0x4)
-			acer_toggle_turbo();
+		if (return_value.key_num == 0x4) {
+			/* Models without a turbo button report their mode key as 0x4 */
+			if (has_cap(ACER_CAP_TURBO_LED))
+				acer_toggle_turbo();
+			else if (has_cap(ACER_CAP_PLATFORM_PROFILE))
+				acer_thermal_profile_change();
+		}
 		if (return_value.key_num == 0x5 && has_cap(ACER_CAP_PLATFORM_PROFILE))
 			acer_thermal_profile_change();
 		break;
-- 
2.53.0

