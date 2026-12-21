Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875226;
	b=UYsnBPuzea4RTU7nsw7mznpr7A/GpFKDvQctKtry8hWebafN34Z8UYRNY43vJ92Ff77s
	 zWAqjvS2HBixwb5EIEfMQX1OabMgqd5y7epXmx7U4WQWUmdeEr+e19eYvULlye/eVU1hi
	 sdcawvt1klQ1QzQ+rWVzETj1hBKcbxCTSvwvVIgVAgBZVaGuUl2lsRqVUSc4KYjDz9UXg
	 zMWd6Wg/vpIcAZMMyLqK0PtfOiZP2mpxSi0D/5Itl1vH9ZhERLZhKJxVpgVvJMvoYN4Fa
	 gFR5VbSBwQxUq/4iZGhFV+9ZMFHliNrc2x77MUj2pDi6YHphSB8GpFN4wsKHAO8l09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=yi34bLEqZ9VEpWziCZr54ZDQKw5lMN0oZtYXXsVi8Rk=;
	b=WCUbgyM5mvA2a0Do9ISKyXaXp/V2ZEY/IP2UuIsxeLjT13XHfITdwqM6Gf464lNI/Kvw
	 xS+xkUIcHsGG24owAS3bb7X6s9Ud2X5SjqJOPhbQlPJxzEPspMcwC/dDnprWo8zmhG1D/
	 8GAfNNnJeee/8cHhFJsqRJ3qBgvm1Bo36EYuG2z9/kO3oOmbul/eMttY6hMNMUSqlmp1h
	 FV7/Opy4lFlaLl36JTCV3cUh62LWnaXLF4JXanHq2JMOuC/0hsWKCMxlpl7nSDBten/Up
	 UqRVBDU4d/a+vyKmjzf8HMOSoEbCAOUqICtVpBKADl+MBPAWIIyTc9IbrM7z+OeNEQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSksEdjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AFB619074A;
	Mon, 21 Dec 2026 17:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSksEdjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51DA91F00ACA;
	Mon, 21 Dec 2026 17:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875226;
	bh=yi34bLEqZ9VEpWziCZr54ZDQKw5lMN0oZtYXXsVi8Rk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bSksEdjdc3IulYdejmmQV3uRcgv+exwvSy5oFfUKgFdgaIvapW+MaRNeqKV2/NusQ
	 6Hu9cAHlwGJxalvgKk8jQPele9g29pngL+OGruEqZpi8NvU7cu3MVZshCuvnXNhl6o
	 7B+4PQMdQoInk8GbiTr92I6rTskrxNdMGDsN4EAoPfPWg9vFYeGlq3yfvgqDufyof6
	 RD2md7sDSFO36kynym10Y9wZ2JNjm9a6TrqPSSXFOCWhpQTaDm4szGmlNH+3OD+REX
	 2BcbTx5YwU6qYb4HqRYaFkkw87t16vE0gR3AHJNrJ7mI5PsX7km4z7AIWflak8hApW
	 3oBbPgOCBE9YA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Mert=20Erdo=C4=9Fan?= <mrterdo75@gmail.com>,
	=?UTF-8?q?Ege=20Kundak=C3=A7=C4=B1o=C4=9Flu?= <egekun67@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: hp-wmi: Add Victus 16-e0xxx board 88EE support
Date: Mon, 21 Dec 2026 12:07:03 -0500
Message-ID: <20261221171316.1184659-1108-sashal@kernel.org>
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

[ Upstream commit ae4710d689c86029f6bea51fc444616c266190ce ]

The HP Victus 16-e0xxx (board 88EE) is not in any of the Omen or Victus
board lists, so it falls back to the generic thermal profile handling
and the GPU cTGP offset is never enabled.

Its firmware handles HPWMI_SET_PERFORMANCE_MODE like the 8A26 one: the
mode is stored in the EC register at offset 0x95, which is what the
Victus path reads back, and cTGP is enabled in performance mode. Add
88EE to victus_thermal_profile_boards and update the comment above the
list, which only mentioned the Victus 16-d.

Tested-by: Ege Kundakçıoğlu <egekun67@gmail.com>
Assisted-by: claude-opus-5-5
Signed-off-by: Mert Erdoğan <mrterdo75@gmail.com>
Link: https://patch.msgid.link/20261015-hp-wmi-victus-8a26-v2-2-3a9e40e00e64@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend **YES** for 7.3.6. The commit adds the DMI board name "88EE"
(HP Victus 16-e0xxx) to `victus_thermal_profile_boards` in hp-wmi. It is
a quirk/ID addition to a code path that already exists in this tree. It
is not a crash fix.

It does not apply cleanly here. Its context includes the "8A26" line
from its sibling patch 42ae226dee4e5, which this tree lacks. Either pick
that sibling first (also a one-line board addition, and then both apply
cleanly) or apply this one with reduced context (`git apply -C1`
succeeds).

## Phase 1: Commit message

- **1.1** Subsystem `platform/x86: hp-wmi`. Verb "Add". It routes board
  88EE to the Victus thermal-profile path so performance mode enables
  the GPU's configurable power-limit offset (cTGP).
- **1.2** Tags:
  - Tested-by: Ege Kundakçıoğlu (the 88EE owner).
  - Reviewed-by and Signed-off-by: Ilpo Järvinen, the pdx86 maintainer.
  - Link: patch.msgid.link/20261015-hp-wmi-victus-8a26-v2-2-….
  - No Fixes:, no Reported-by:, no Cc: stable.
- **1.3** Without the patch, 88EE falls back to the generic thermal
  profile. The Victus performance-mode WMI call
  (`HPWMI_SET_PERFORMANCE_MODE`) is never sent, so cTGP stays off. The
  firmware stores the mode in EC register 0x95, which is the register
  the Victus path reads back.
- **1.4** This is hardware enablement in the form of a board quirk. The
  user-visible effect is that performance mode loses GPU power.

## Phase 2: Diff

- **2.1** One file, +2/−1: one comment line and one array entry. Scope
  is one array.
- **2.2** `is_victus_thermal_profile()` now matches 88EE. Two things
  change for that board:
  - `thermal_profile_setup()` registers `platform_profile_victus_ops`.
  - `hp_wmi_init()` registers the power-source event handler, which re-
    applies the profile when AC is plugged back in.
- **2.3** Category: hardware quirk / board-ID table entry.
- **2.4** The change is obviously correct and only affects machines
  whose DMI board name is 88EE. One residual risk: if EC 0x95 held an
  unknown value, `platform_profile_victus_get_ec()` would return
  -EOPNOTSUPP and no platform profile would be registered. The cover
  letter says 0x95 was checked on 88EE and follows the selected profile.

## Phase 3: Git history

- **3.1** The list in 7.3.6 is {"88F8", "8A25"}. The Victus path is
  long-standing and present in this tree.
- **3.2** No Fixes: tag to follow.
- **3.3** This is patch 2/2. Patch 1/2 is 42ae226dee4e5 (adds 8A26) and
  is not in this tree. Functionally the patches are independent; the
  only link is diff context. Later upstream hp-wmi commits
  (e931e54edb0fa, 4dd10fbbeb9c3) are unrelated, and no follow-up fix
  mentions 88EE.
- **3.4** The author is an occasional contributor; the maintainer
  reviewed and applied the patch.
- **3.5** No code dependency, only the context line.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` finds v1 standalone (2026-10-10), then v2 2/2
  (2026-10-15). The applied version is v2.
- The cover letter gives nvidia-smi numbers for 88EE (RTX 3060):
  performance mode goes from 80 W unpatched to 95 W patched. It also
  confirms EC 0x95 follows the profile. Before the patch, users relied
  on an acpi_call workaround.
- There were no objections. Ilpo's b4-ty reply says it went to review-
  ilpo-next, and it is in platform-drivers-x86-v7.4-1.
- **4.2** Hans de Goede, Ilpo, platform-driver-x86 and LKML were all on
  the patch.
- **4.3** No bug report; the tester owns the hardware.
- **4.4** The series is the 8A26 and 88EE board additions.
- **4.5** No stable discussion of this patch. A related 88EE mute-LED
  realtek quirk went to the 6.12 and 6.18 stable queues (2026-09-17), so
  this machine has stable users.

## Phase 5: Code semantics

- **5.1** No functions change; the data table is consumed by
  `is_victus_thermal_profile()`.
- **5.2** Its callers are `thermal_profile_setup()`, the platform-
  profile helpers, and `hp_wmi_init()`/`hp_wmi_exit()` (power-source
  handler register/unregister).
- **5.3** The resulting calls are the EC read of 0x95 and the WMI query
  0x1A.
- **5.4** It is reached at module load on that board and through the
  sysfs platform_profile interface.
- **5.5** Precedent: the 8A17 OMEN board addition was backported to this
  tree as b49027f170171 (upstream d35a1ea827a2).

## Phase 6: This tree

- **6.1** 7.3.6 has the Victus path and the list, and 88EE appears
  nowhere in hp-wmi.c.
- **6.2** `git apply --check` fails on the missing "8A26" context line;
  `-C1` applies.
- **6.3** No earlier 88EE fix in this tree.

## Phase 7: Subsystem

- **7.1** HP laptop platform driver: peripheral, but used by real
  laptops.
- **7.2** The file is active, and board-list additions are routinely
  backported to 7.3.y.

## Phase 8: Impact and risk

- **8.1** Only HP Victus 16-e0xxx owners are affected.
- **8.2** It triggers on every boot and every profile selection on that
  machine.
- **8.3** Without it, performance mode leaves 15 W of GPU power
  unavailable and the profile is not re-applied after an AC replug. No
  crash. Severity is medium, as a hardware-enablement problem.
- **8.4** Benefit is moderate for affected users. Risk is very low: one
  DMI string, a path already used by 88F8 and 8A25, and testing on the
  real hardware.

## Phase 9: Synthesis

- **For:** a board-quirk addition to an existing driver, tested on the
  hardware, reviewed by the maintainer, two lines, with same-file
  precedent in this tree.
- **Against:** it fixes a performance limit rather than a crash, and it
  needs a context adjustment or the 8A26 sibling.
- **Stable rules:**
  1. Obviously correct and tested: PASS.
  2. Fixes a real bug: PASS (missing hardware support).
  3. Important issue: FAIL on severity, but covered by the quirk
     exception.
  4. Small and contained: PASS.
  5. No new features or APIs: PASS (table entry only).
  6. Applies to this tree: PASS with fuzz or with the sibling patch.
- **Exception category:** hardware quirk / board-ID addition.

## Verification

- [Phase 1] Read the full message of ae4710d689c86 and of its sibling
  42ae226dee4e5.
- [Phase 2] Read `is_victus_thermal_profile()`,
  `platform_profile_victus_get_ec/set_ec()`, `thermal_profile_setup()`
  and the `hp_wmi_init()`/`hp_wmi_exit()` power-source handler code in
  this tree.
- [Phase 3] `git merge-base --is-ancestor 42ae226dee4e5 HEAD`: not in
  this tree. `git log ae4710d689c86..origin/master` and a grep for 88EE:
  no follow-up fixes.
- [Phase 3] b49027f170171 in this tree carries "[ Upstream commit
  d35a1ea827a2… ]", the 8A17 precedent.
- [Phase 4] `b4 dig -a`, `-w` and `-m`: found v1 and v2, read the cover
  letter's test data and Ilpo's applied reply. No NAKs.
- [Phase 4] `lei q` for 88EE: only this series and the realtek 88EE
  quirk in the 6.12/6.18 stable queues.
- [Phase 6] `git describe HEAD`: v7.3.6. `grep 88EE hp-wmi.c`: absent.
  `git apply --check` fails, `-C1` succeeds.
- Not verified: the cTGP and wattage behaviour on 88EE, which comes only
  from the author's and tester's report. Nothing was built or run on the
  hardware here.

**YES**

 drivers/platform/x86/hp/hp-wmi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 2ad694a0a8e1b..c2c093bc33f74 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -232,8 +232,9 @@ static const char * const omen_timed_thermal_profile_boards[] = {
 	"8BAD",
 };
 
-/* DMI Board names of Victus 16-d laptops */
+/* DMI Board names of Victus 16-d and 16-e laptops */
 static const char * const victus_thermal_profile_boards[] = {
+	"88EE",
 	"88F8",
 	"8A25",
 	"8A26",
-- 
2.53.0

