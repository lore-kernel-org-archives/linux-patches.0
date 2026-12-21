Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874239;
	b=zIvl8ed7dk3322dFVyMlPtS7Av/4IppoyqKNKozgpsOT+qAApAsG+BUhbZQ6o0FjmM0O
	 etdIZz0wZMQzRxFLUCud0O6velc66y+P3Q2yfPTdLJ9730NQLSTFS8n3BfpJwg2vtxj6i
	 uCU6fhJ4YdQy6BI2bI+VSCfX14XC6leoz5dk4wzz78igrsh8KuOC75hoDlxdyWnoXDsv8
	 kAE4wOkbdTD1An4AiZffhEjWS8GJrXdDWmq/sqOctykpIMQZj51gwkEcRqiB+/ihkx1MW
	 KBrcWCXsqePb9yBXKCZ2PuRbd3VHlQiUYi62bIgalcALr43F+dKDW8aLKyKIPuBu37A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Jxc+f8r9AwpmqhXm0m8efnXG9X7ylse0wtwE4PU0ENk=;
	b=bPYt8tFn/SHDTm8YJGAld7sUblcgKr5EV7/VTBOwynKTB0bIc7YxiwSALssZNI9dQDIb
	 CNdHSe4N25LR4qPfvoRU5uE0M4ODhBBab599x51dQZN8UA1AnLh2h0BBDubB8bxsAbpBs
	 oK376HzB3c5IYT2SjTa4v8v4jJdPT5eR3qjZG4oW5czAeQ00qyCf+5mzGAdlmvqu4zZfl
	 fCWWT8lJTk9B1GpPtsmIP6+beNujBPf3Cpyv0xjemT81glwy6no7CXdk4p/3A9amtRqPW
	 v6/RgcdoOESy/i2ADkMSmFsAaJde1cTihdnwVVR/xH5OagIGce3F9lJ4pjUx/XChBJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bh5wVZCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA64860F90FD;
	Mon, 21 Dec 2026 17:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bh5wVZCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62E11F000DE;
	Mon, 21 Dec 2026 17:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874238;
	bh=Jxc+f8r9AwpmqhXm0m8efnXG9X7ylse0wtwE4PU0ENk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bh5wVZCS1/jd9+8UYPZQBdHJVuwoPJZEovyLZsiIXdNKLZojjFAhIKw6CbVBHuWIZ
	 aXmq4JLxZKdK7izcAncxyKqaJWhv3Yqtsbx1MVKjJ5XFJ8UBAyt+YqmtLdCjSauE13
	 4ffvuT7eHalUPKIHfLKFYOsmAg2cHSso+VLGIaZfdeE1FSyS80KjQYoubRDFfjCFRA
	 e9Uzp8DFhzLp5i6a37sfCTqyjqcqrfwCR4MxCYkfi1hP9jmUXasGDjfiuYuxtdj5vb
	 s/USVn5bCSonyqZEqxAMgISf4Yx8XPzcZSrc3TVh/HLShpho9+d/EnfqAqQwo/+uuD
	 M+p8hD/q+6spQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Matthew Schwartz <matthew.schwartz@linux.dev>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] platform/x86/amd/pmc: Add spurious_8042 to ASUS ROG Flow Z13 GZ302EA
Date: Mon, 21 Dec 2026 11:57:51 -0500
Message-ID: <20261221171316.1184659-556-sashal@kernel.org>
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

From: Matthew Schwartz <matthew.schwartz@linux.dev>

[ Upstream commit dea72765985fc49519dcfcfe6a81e291e7242da1 ]

The ASUS ROG Flow Z13 (GZ302EA/GZ302EAC) wakes up from suspend-to-idle
without any user input. With PM debug messages enabled, each unexpected
wakeup shows the EC raising IRQ1 at the same time as the ACPI SCI:

  PM: Triggering wakeup from IRQ 9
  PM: Triggering wakeup from IRQ 1
  ACPI: EC: Query(0xa3) started
  ACPI: PM: Wakeup after ACPI Notify sync

EC query 0xa3 only notifies the battery of a status change, which
happens when it transitions between Charging and Full while on AC.
The ACPI core correctly treats that as a non-wakeup event and cancels
the SCI wakeup, but the IRQ1 wakeup remains pending and resumes the
system. i8042 debugging confirms that the keyboard controller has no
data at that point ("Interrupt 1, without any data").

The detachable keyboard on this device is a USB device, so disabling
the i8042 wakeup source does not result in any functional loss. With
serio0 wakeup disabled, the same battery event is processed during
suspend-to-idle and the system stays asleep.

Add the spurious_8042 quirk for it. The GZ302EAC reports sys_vendor
"ASUS" while the GZ302EA reports "ASUSTeK COMPUTER INC.", so match on
"ASUS" and on the "GZ302EA" board name to cover both models.

Signed-off-by: Matthew Schwartz <matthew.schwartz@linux.dev>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Link: https://patch.msgid.link/20260929181655.26105-1-matthew.schwartz@linux.dev
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: platform/x86/amd/pmc: Add spurious_8042 to ASUS ROG Flow
Z13 GZ302EA (upstream dea72765985fc)

**Local tree:** v7.3.6 (`git describe HEAD`; Makefile is 7.3.6). The
commit is not in this tree (`merge-base --is-ancestor` fails). Upstream
it went in with v7.4-rc1 through the `platform-drivers-x86-v7.4-1` pull.

### Phase 1: Commit message
- **1.1** Record: subsystem `platform/x86/amd/pmc`; verb "Add". It adds
  a DMI quirk entry that disables the IRQ1 (i8042) wakeup source on one
  ASUS model.
- **1.2** Record:
  - Author: Matthew Schwartz.
  - Reviewed-by: Mario Limonciello (AMD), who wrote this quirk
    framework.
  - Reviewed-by and Signed-off-by: Ilpo Järvinen, the pdx86 maintainer.
  - Link: patch.msgid.link/20260929181655.26105-1-….
  - No Fixes:, Cc: stable, Reported-by or Tested-by tags.
- **1.3** Record: the machine wakes from s2idle with no user input.
  - The PM debug output shows IRQ 9 (SCI) and IRQ 1 firing together,
    with EC query 0xa3. That query is a battery status notification,
    sent when the battery moves between Charging and Full on AC.
  - The ACPI core correctly cancels the SCI wakeup, but the pending IRQ1
    wakeup still resumes the system.
  - i8042 debug shows "Interrupt 1, without any data".
  - The keyboard is USB, so dropping the serio0 wakeup loses nothing.
  - The author confirmed the system stays asleep once serio0 wakeup is
    disabled.
- **1.4** Record: this is not a hidden fix. It is a plain hardware quirk
  for broken firmware.

### Phase 2: Diff
- **2.1** Record: one file, +8 lines, one new `fwbug_list[]` entry. No
  code logic changes.
- **2.2** Record:
  - Before: the GZ302EA matches nothing, so `disable_8042_wakeup` stays
    false and IRQ1 stays armed as a wakeup source.
  - After: `amd_pmc_quirks_init()` matches the entry and sets
    `dev->disable_8042_wakeup = true`. On `.suspend`,
    `amd_pmc_wa_irq1()` then disables wake on serio0 and IRQ1.
- **2.3** Record: category (h), a hardware workaround (DMI quirk table
  entry).
- **2.4** Record:
  - The match uses `DMI_MATCH`, which is a substring match.
    `DMI_SYS_VENDOR "ASUS"` covers both "ASUS" and "ASUSTeK COMPUTER
    INC.", and `DMI_BOARD_NAME "GZ302EA"` covers GZ302EA and GZ302EAC.
    Both conditions must match, so the scope is one model family.
  - No earlier entry can shadow it. The only other ASUS entry needs
    board RC73YA.
  - Regression risk is essentially zero for every other machine. Users
    can also turn it off with `disable_workarounds`.

### Phase 3: Git history
- **3.1** Record:
  - The quirk infrastructure (`quirk_spurious_8042`, `fwbug_list`,
    `amd_pmc_wa_irq1`) is present in this tree.
  - The entry it sits next to (Xbox Ally RC73YA, c0ddc54016636) came in
    with v6.18.
- **3.2** Record: no Fixes: tag. The underlying problem is firmware
  behaviour, not a kernel regression.
- **3.3** Record:
  - The file is pure quirk-list churn (L14 Gen3, T14 Gen2, MECHREVO,
    TUXEDO, Legion Go 2, Xbox Ally).
  - Upstream siblings from the same cycle (91fd0e5a4efbc, 4981fb7fe9eb1)
    are not in 7.3.y, but this patch does not depend on them.
- **3.4** Record: the author is an occasional contributor. The patch was
  reviewed by the AMD PMC expert (Mario) and the subsystem maintainer
  (Ilpo).
- **3.5** Record: no prerequisites. `git apply --check` of the upstream
  diff succeeds on v7.3.6.

### Phase 4: Mailing list
- **4.1** Record:
  - `b4 dig -a` finds only v1, so the applied version is the only one.
  - Mario: "Good analysis of this issue. It sounds like the right
    direction for this problem." plus his Reviewed-by.
  - Ilpo applied it to review-ilpo-next. His reply notes that fixes now
    mostly go through for-next, which explains why it reached mainline
    in the merge window rather than as an rc fix.
- **4.2** Record: the patch went to the AMD PMC maintainers (Shyam,
  Mario), Hans de Goede, Ilpo and platform-driver-x86.
- **4.3** Record: there is no separate bug report. The commit message
  itself carries the debug evidence.
- **4.4** Record: it is a standalone single patch.
- **4.5** Record: the `lei` lore searches returned nothing (see the
  unverified item below).

### Phase 5: Code semantics
- **5.1** Record: no functions are modified. Only data changes; it is
  consumed by `amd_pmc_quirks_init()`.
- **5.2** Record: `amd_pmc_quirks_init()` is called from
  `amd_pmc_probe()` when CONFIG_SUSPEND is set and workarounds are not
  disabled.
- **5.3** Record: `amd_pmc_suspend_handler()` calls `amd_pmc_wa_irq1()`,
  which does `bus_find_device_by_name(serio0)`, `disable_irq_wake(1)`
  and `device_set_wakeup_enable(false)`.
- **5.4** Record: this path runs on every s2idle suspend on that
  machine.
  - The quirk only matters if amd_pmc binds on this SoC. The GZ302 is
    Strix Halo (family 1Ah, model 0x70).
  - In this tree, `amd_pmc_get_ip_info` handles the 1AH M20H/M60H roots
    and picks `amd_1ah_m70_cpu_info` when `x86_model == 0x70`. So the
    driver binds and the quirk takes effect here.
- **5.5** Record: about 15 other `quirk_spurious_8042` entries already
  exist with exactly this pattern.

### Phase 6: Local tree
- **6.1** Record: the infrastructure exists and the device's SoC is
  supported in v7.3.6.
- **6.2** Record: clean apply (verified).
- **6.3** Record: there is no existing GZ302 entry (grep found nothing).

### Phase 7: Subsystem
- **7.1** Record: x86 platform driver, AMD PMC. Peripheral criticality
  (only one laptop/tablet model is affected).
- **7.2** Record: the quirk list is actively maintained, and quirk
  additions there go to stable routinely.

### Phase 8: Impact and risk
- **8.1** Record: owners of the ASUS ROG Flow Z13 GZ302EA/GZ302EAC, a
  current shipping Strix Halo device.
- **8.2** Record: the trigger is any battery Charging/Full transition
  while suspended on AC. That is a common, routine situation and needs
  no user action.
- **8.3** Record: the failure mode is unwanted wakeups from suspend. The
  consequences are battery drain and a device waking up inside a bag,
  which is a real usability and thermal problem. Severity: MEDIUM-HIGH
  for affected users.
- **8.4** Record: real benefit for affected users at near-zero risk (8
  data-only lines, DMI-scoped). The ratio is clearly favourable.

### Phase 9: Synthesis
- **9.1** Record:
  - For: a hardware quirk in the explicitly allowed category; root cause
    analysed with debug evidence; reviewed by the AMD PMC expert and the
    maintainer; clean apply; infrastructure and SoC support present in
    7.3.y; many identical entries already shipped in stable.
  - Against: it only affects one model family.
- **9.2** Record:
  1. Obviously correct and tested: PASS. Data-only change, and the
     author validated the mechanism.
  2. Fixes a real bug: PASS. Spurious s2idle wakeups.
  3. Important issue: PASS under the hardware-quirk exception.
  4. Small and contained: PASS. +8 lines.
  5. No new features or APIs: PASS.
  6. Applies to the local tree: PASS. Verified clean.
- **9.3** Record: falls in the hardware quirk/workaround exception
  category.

### Verification
- [Phase 1] Read the full commit message (`git show dea72765985fc`).
  Tags as listed above; no Fixes/Reported-by.
- [Phase 2] Diff is one `fwbug_list` entry. Read `amd_pmc_quirks_init`,
  `amd_pmc_wa_irq1` and `amd_pmc_suspend_handler` in the local tree.
- [Phase 2] Only one other ASUS entry exists (RC73YA, board-name match),
  so nothing shadows the new one.
- [Phase 3] `git log` on pmc-quirks.c: a run of quirk additions. `git
  describe --contains c0ddc54016636` gives platform-drivers-x86-v6.18-4.
- [Phase 3] Upstream siblings 91fd0e5a4efbc and 4981fb7fe9eb1 are not in
  7.3.y and are not prerequisites.
- [Phase 3] `git apply --check` of the upstream diff on v7.3.6 succeeds.
- [Phase 4] `b4 dig -a`: only v1 exists. Thread saved and read: Mario's
  positive review, Ilpo's applied note about for-next routing.
- [Phase 4] The commit is contained in the v7.4-1 pdx86 pull (ancestry-
  path merges).
- [Phase 5] `pmc.c` `amd_pmc_get_ip_info`: model 0x70 is handled on the
  1AH M20H/M60H roots, so amd_pmc binds on Strix Halo in this tree.
- [Phase 6] `git merge-base --is-ancestor dea72765985fc HEAD` fails, so
  the commit is not yet in this tree.
- UNVERIFIED: that the GZ302 uses the 0x1507/0x1122 root-complex IDs. It
  is inferred from Strix Halo being family 1Ah model 0x70, which this
  tree handles. Mario's review implies the quirk is effective on this
  platform.
- UNVERIFIED: whether anyone has discussed this on the stable list. The
  `lei` lore queries returned no output (possibly a query or remote
  problem).

This is a small, tightly scoped DMI quirk for a firmware bug that causes
spurious s2idle wakeups on a current ASUS device. It reuses the existing
`spurious_8042` mechanism, which is present and effective in this tree,
and it applies cleanly.

**YES**

 drivers/platform/x86/amd/pmc/pmc-quirks.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/amd/pmc/pmc-quirks.c b/drivers/platform/x86/amd/pmc/pmc-quirks.c
index 1592a45315cb9..fed6c51879fc1 100644
--- a/drivers/platform/x86/amd/pmc/pmc-quirks.c
+++ b/drivers/platform/x86/amd/pmc/pmc-quirks.c
@@ -143,6 +143,14 @@ static const struct dmi_system_id fwbug_list[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "RC73YA"),
 		}
 	},
+	{
+		.ident = "ASUS ROG Flow Z13 GZ302EA",
+		.driver_data = &quirk_spurious_8042,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUS"),
+			DMI_MATCH(DMI_BOARD_NAME, "GZ302EA"),
+		}
+	},
 	/* https://bugzilla.kernel.org/show_bug.cgi?id=218024 */
 	{
 		.ident = "V14 G4 AMN",
-- 
2.53.0

