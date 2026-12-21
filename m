Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874237;
	b=xRJzdxT8jzp50UIlFWbV/nRCM25CPIOn7hYm1u0vR+Jl0Hz1q5Y/SyjdfvWwl3XVqr2i
	 JOhYX7yENc5UBxWz1iQZhFOr6IFRSjd7UDmMISAZQQ0BiSXezxyZtwYEBxYCoNDtiSaLg
	 +JCv60GRAVs6QFD87kmLi8jFDF7WwuU+kq3df41qiazPEAaY2866mYO5X1UIzm3sBbOte
	 7k482N3bM4UkLjbHxTHRanlSkpVT2DR0uXtb2j2fUSjXXA9pM2rhQ4XCATgQvhFLH9Bxg
	 XAiPC+//JT/t8sH4DfS35Zp7D5NAMCbEODKuM3OvHW4oJrcuD6idXe6+I1myBQzSFCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=t5PlNelZJ8N3wWXdJqM2XYVHFOHDl118pXRDleMAy24=;
	b=DS9A22KL6KIcVgmfyF9JgrjeGGVX04P+WY46AKY00RABr0hIbvLC8nshvkfv+DAlI2eA
	 lgf2Hv9cBIuTga90A09VEkfx0MQ0lWzao5L3DiNbyHKNHrsBHpBUAjndvyWpcLiWtfaVn
	 TOAQtN0QLlKl+WGn5PaB/PUCIAN1RqLw/qfbf4THat17XuTTzT5pOO0FKermRSRuSX+sZ
	 O8PqTl0EbdD8M2I9TnbMAaxcY7CtbX1HomotrFpF9pT4AfQnUgVVV4qtbXGpRz8yE5+Pj
	 oLZVLMU/sj/3MtlMGOSRw1Ej1mNZ1wYnisKd2Dbb2xE2mDE5uKK987Cm9CHAUjJWS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H16vYNiu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314446079620;
	Mon, 21 Dec 2026 17:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H16vYNiu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0426B1F000DC;
	Mon, 21 Dec 2026 17:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874237;
	bh=t5PlNelZJ8N3wWXdJqM2XYVHFOHDl118pXRDleMAy24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H16vYNiuKYM4jjFEEzPWIX303GB7CYTuqf1QH3JZDPaYCcVA5E1eOQuRMOYSUtTqE
	 7d2rabxLtU/iuZoSzefvLMpYqfwBKQV0SKZ3fCE14JhrJdmtombE6tYLMV4joFOxF/
	 aj5OxTslUG3iY4P/N9Maewc5FOvvWT4ekQY05JmEzk7BmEbknYAy2Zn30KxYpZmWSG
	 vM6gsmhix0DqD/Jr9GNLJyr+OjUq5uOAmIpfkram2thfedotHuUWakEIl6ZCfCUQeO
	 6brCIS+J/vFf2zQ+eJAupiebvsY0iEpKwZkx2oCVdlLSjBkBEb0lxBq9FxuwFXHPjA
	 Wl2lFV2MgQQ9g==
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
Subject: [PATCH AUTOSEL 7.3] platform/x86: hp-wmi: Add OMEN board 8D42 thermal profile support
Date: Mon, 21 Dec 2026 11:57:50 -0500
Message-ID: <20261221171316.1184659-555-sashal@kernel.org>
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

[ Upstream commit 84192e252ebeffa973bb6900c60500bd88adf3fe ]

The HP OMEN MAX 16-ah0xxx (board ID: 8D42) uses the existing
OMEN v1 WMI interface but does not use the standard EC thermal
profile parameters.

Furthermore, it is the closest sibling of board 8D41, which is
already included in the table with omen_v1_no_ec_board_params.

Add the DMI board name to hp_wmi_feature_boards[] and map it to
omen_v1_no_ec_board_params.

This enables the existing board-specific handling for 8D42,
including platform profile and fan control support.

Link: https://github.com/yunusemreyl/OmenCtl/issues/93

Signed-off-by: Suryansh Singh <technosfan14@gmail.com>
Link: https://patch.msgid.link/20260823080946.103082-1-technosfan14@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `84192e252ebe` to the checked-out Linux v7.3.6 tree.** A user
reported that HP OMEN board `8D42` lacks firmware profile selection and
manual fan-speed control. This tree already has the handlers used by
sibling board `8D41`. The four-line change selects those handlers for
`8D42`, applies cleanly in normal Git patch format, and compiles.
Comparing the compiled board tables confirmed that `8D42` is the sole
new mapping. Operation on a patched physical `8D42` remains unverified.
[Hardware report](https://github.com/yunusemreyl/omen-space/issues/93) ·
[Local board table](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-
wmi.c:328)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `platform/x86: hp-wmi`. Action `Add`. The
  stated intent is to recognize OMEN board `8D42` and select its thermal
  and fan parameters.
- **1.2 Record:** `Signed-off-by` Suryansh Singh
  `<technosfan14@gmail.com>`; `Reviewed-by` and `Signed-off-by` Ilpo
  Järvinen `<ilpo.jarvinen@linux.intel.com>`. Both `Link` values are
  linked here. The commit has no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, or stable `Cc` trailer. [Issue
  link](https://github.com/yunusemreyl/OmenCtl/issues/93) · [Submission
  link](https://patch.msgid.link/20260823080946.103082-1-
  technosfan14@gmail.com)
- **1.3 Record:** The author identifies the HP OMEN MAX 16-ah0xxx as
  using OMEN v1 WMI commands without the standard embedded-controller
  (EC) thermal-profile parameters. The message attributes the missing
  board-specific handling to the absent DMI entry. It gives no kernel
  version, crash trace, or runtime test result. [Original submission](ht
  tps://lkml.iu.edu/hypermail/linux/kernel/2608.2/12163.html)
- **1.4 Record:** This is an explicit hardware-ID addition with a
  documented user-visible consequence. The reporter could read fan RPM
  but could neither select a firmware profile nor set manual fan speed.
  [Hardware report](https://github.com/yunusemreyl/omen-space/issues/93)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/platform/x86/hp/hp-wmi.c`,
  **+4/−0**. The single hunk adds an initializer to
  `hp_wmi_feature_boards[]`. It changes no function. [Submitted
  diff](https://lkml.iu.edu/hypermail/linux/kernel/2608.2/12163.html)
- **2.2 Record:** Before the change, `8D42` misses the board lookup.
  Profile setup tries the generic firmware path, and hwmon hides manual
  PWM attributes. With the entry, initialization selects
  `omen_v1_no_ec_board_params`, which supplies OMEN v1 thermal values
  and the existing fan operations. [Profile setup](/home/sasha/linux-
  cve/drivers/platform/x86/hp/hp-wmi.c:2428) · [PWM
  visibility](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-
  wmi.c:2675)
- **2.3 Record:** The mechanism is a missing hardware match.
  `HP_NO_THERMAL_PROFILE_OFFSET` tells the profile code to use the
  cached selection and skip the EC profile-byte read. The driver still
  sends profile changes through WMI. [Parameter
  definition](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-
  wmi.c:139) · [Profile read and write paths](/home/sasha/linux-
  cve/drivers/platform/x86/hp/hp-wmi.c:2100)
- **2.4 Record:** The initializer selects the same board-parameter
  object as `8D41`. The concrete regression risk is firmware
  compatibility on matching machines. For example, selecting these
  parameters enables a fan-table query during probe, and an invalid
  table can make hwmon initialization fail. `DMI_MATCH` uses a substring
  comparison on the board name. [Fan-table
  validation](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-
  wmi.c:2842) · [DMI matching](/home/sasha/linux-
  cve/drivers/firmware/dmi_scan.c:847)

### Phase 3 — Git history

- **3.1 Record:** An omitted ID has no line to blame. Commit
  `fa0498f80475` added sibling `8D41` in v6.18. Blame traces the current
  neighboring DMI match to `8ca7515d3c76` and its board-data pointer to
  `08ecf6d131f3`. The current board-data structure first appeared in
  v7.3. I found no introducing regression for `8D42`.
- **3.2 Record:** There is no `Fixes` target. The relevant sibling fix,
  `c2d4b76458c9`, records hardware testing that established the lack of
  EC profile readback on **8D41**. That evidence is specific to the
  sibling.
- **3.3 Record:** File history shows `5badf5ebcd14` introducing the no-
  EC thermal parameters for `8D87`, `0687673b1aa0` connecting fan
  operations to board data, and `5848eb9130ed` adding `8D88` with the
  same mapping. The `8D42` change stands alone.
- **3.4 Record:** Singh also contributed HP WMI entries for `8D88`,
  `8A43`, `8A18`, and other boards. Järvinen, the reviewer and
  committer, is a listed x86 platform-driver maintainer.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:29629)
- **3.5 Record:** The table, board structure, thermal parameters, and
  fan operations are all present at `HEAD`. No prerequisite backport is
  needed. [Board and fan parameters](/home/sasha/linux-
  cve/drivers/platform/x86/hp/hp-wmi.c:146)

### Phase 4 — Mailing list and hardware report

- **4.1 Record:** `b4 dig` matched the submission by patch ID. It found
  one revision, v1, dated August 23, 2026. The thread contains the
  submission and Järvinen’s September 18 reply. It records no requested
  change, objection, or stable nomination. [Submission](https://patch.ms
  gid.link/20260823080946.103082-1-technosfan14@gmail.com) · [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/09/18/2863)
- **4.2 Record:** The author addressed both x86 platform maintainers,
  Hans de Goede and Ilpo Järvinen, and copied `platform-driver-x86` and
  `linux-kernel`. Järvinen supplied the review recorded in the commit. [
  Thread](https://patch.msgid.link/20260823080946.103082-1-
  technosfan14@gmail.com)
- **4.3 Record:** One reporter supplied the DMI board ID, BIOS F.21, and
  Fedora kernel `7.0.12-100.fc43.x86_64`. The platform-profile files and
  `pwm1` were absent. Changing `pwm1_enable` produced no observed RPM
  change, although RPM monitoring worked. The issue also mentions RGB,
  which the patch does not address. Neither the issue comments nor the
  patch thread contains a post-patch test on `8D42`. [Hardware
  report](https://github.com/yunusemreyl/omen-space/issues/93)
- **4.4 Record:** The maintainer reply identifies this as patch `1/1`.
  The same author submitted `8A18` separately and later submitted `8D40`
  separately. Neither supplies code required by this entry. [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/09/18/2863) ·
  [8D40 submission](https://lists.openwall.net/linux-
  kernel/2026/08/27/1408)
- **4.5 Record:** The stable-list search for `8D42 hp-wmi` returned no
  results. Searching `8D42` alone returned five unrelated messages with
  that string in their message IDs. I found no stable-specific
  nomination or technical objection in those searches.

### Phase 5 — Code semantics

- **5.1 Record:** No functions are added or modified. The changed object
  is the initialization-time DMI table.
- **5.2 Record:** Its direct consumer is `setup_active_board_params()`.
  `hp_wmi_init()` calls it when the HP BIOS WMI GUID is present, before
  invoking the platform probe. The board lookup runs at driver
  initialization. [Initialization path](/home/sasha/linux-
  cve/drivers/platform/x86/hp/hp-wmi.c:2944)
- **5.3 Record:** `dmi_first_match()` supplies the entry. The driver
  saves `driver_data` in `active_board_params` and sets
  `is_victus_s_board`. `hp_wmi_bios_setup()` initializes hwmon and then
  calls `thermal_profile_setup()`. For the selected parameters, profile
  setup starts at balanced, sends the firmware settings, and registers
  the handler if setup succeeds. [BIOS probe](/home/sasha/linux-
  cve/drivers/platform/x86/hp/hp-wmi.c:2520) · [Profile
  registration](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-
  wmi.c:2462)
- **5.4 Record:** Userspace reaches profile changes through the
  platform-profile sysfs store and `platform_profile_victus_s_set()`.
  Manual fan writes pass through `hp_wmi_hwmon_write()` to
  `hp_wmi_apply_fan_settings()`. These paths explain the two controls
  named in the report. [Profile sysfs store](/home/sasha/linux-
  cve/drivers/acpi/platform_profile.c:230) · [Fan
  writes](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-wmi.c:2746)
- **5.5 Record:** Local boards `8D41`, `8D87`, `8D88`, and `8DD6`
  already select the same `omen_v1_no_ec_board_params` object. [Sibling
  entries](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-wmi.c:328)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile agrees. `8D42` is absent from the
  checked-out driver, including its other thermal board lists. [Kernel
  version](/home/sasha/linux-cve/Makefile:2) · [Board
  tables](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-wmi.c:201)
- **6.2 Record:** `git apply --check --index` accepted the upstream
  commit’s normal diff with a one-line offset. The **20-line-context
  excerpt** in the question fails verbatim because local commit
  `ee02ed6308fb` corrected the nearby `8DD6` pointer. Applying the
  canonical four-line change preserves that correction. The patched
  local driver object compiled successfully. [Local 8DD6
  entry](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-wmi.c:340)
- **6.3 Record:** The `HEAD` path history and current source yielded no
  alternative `8D42` fix. Comparing the baseline and patched objects
  confirmed that all 26 prior board mappings were preserved and the
  single addition points to the same object as `8D41`.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL**, in the requested classification. The
  change concerns HP laptop firmware controls in the x86 platform-driver
  subsystem. `CONFIG_HP_WMI` selects platform-profile and hwmon support.
  [HP WMI Kconfig](/home/sasha/linux-
  cve/drivers/platform/x86/hp/Kconfig:37)
- **7.2 Record:** The subsystem is active. The recent local HP history
  includes OMEN board additions, an `hp-wmi` hwmon teardown fix, and HP
  firmware-query fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is HP OMEN MAX 16-ah0xxx users
  with matching board name `8D42` and the HP WMI driver active. The
  report documents one machine. [Hardware
  report](https://github.com/yunusemreyl/omen-space/issues/93)
- **8.2 Record:** Recognition is deterministic at driver initialization.
  An unprivileged user can observe the missing controls. The relevant
  profile and PWM attributes use mode `0644` when exposed, so changing
  settings requires write permission. [Profile
  attribute](/home/sasha/linux-cve/drivers/acpi/platform_profile.c:250)
  · [PWM permissions](/home/sasha/linux-cve/drivers/platform/x86/hp/hp-
  wmi.c:2675)
- **8.3 Record:** **MEDIUM severity.** The documented failure is loss of
  firmware performance-profile selection and manual fan control. The
  report gives no evidence of overheating, a crash, data loss, or a
  security impact. [Hardware
  report](https://github.com/yunusemreyl/omen-space/issues/93)
- **8.4 Record:** **High benefit for affected owners, low backport
  risk.** The change makes two existing driver facilities available to
  the matching board. The compiled-table comparison bounds the change to
  one mapping. Firmware acceptance of the fan-table and profile commands
  on physical `8D42` hardware is the remaining uncertainty.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a DMI-confirmed user
  report, an existing sibling configuration, maintainer review, clean
  application, and a successful object build. The material concern is
  the absence of a verified post-patch hardware result. The first
  release of the physical board is also unverified and does not affect
  applicability.
- **9.2 Record:** The six requested criteria are assessed below against
  the checked-out tree’s rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS for the table change** |
Built both driver objects and verified the new ID resolves to the
intended parameter object. On-device operation remains unverified. |
| 2. Real user-visible issue | **PASS** | The hardware report identifies
the board and the missing controls. |
| 3. Important issue | **PASS under the hardware-quirk provision** |
Loss of two hardware controls is a functional limitation of medium
severity. The local rules also expressly allow device-ID additions. |
| 4. Small and contained | **PASS** | Four added lines in one existing
table. |
| 5. No new feature implementation or API | **PASS** | The entry uses
existing firmware operations and existing userspace interfaces. |
| 6. Applies to the local tree | **PASS** | The canonical patch passed
`git apply --check --index` and compiled against v7.3.6. |

- **9.3 Record:** The applicable exception is a **new hardware ID in an
  existing driver**, selecting an existing board-specific workaround.
- **9.4 Record:** Recommend backporting the canonical commit to this
  checkout without prerequisite patches or source adjustments.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, version, and project-memory
location. No checkout-specific memory index was present. The subject
search found the commit on `origin/master`; `git show` verified its
body, author, committer, and trailers. |
| 2 | `git show --numstat` and the unified diff confirmed one
initializer, four insertions, zero deletions, and no function edits. |
| 3 | Range-limited `git blame`, path-limited file and author logs,
individual commit inspection, and release-tag ancestry checks
established the sibling history and local prerequisites. Checked
reviewer status in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read both
thread messages. Direct lore HTML requests failed, including an HTTP 403
on retry. The archive’s mbox endpoint succeeded for the board, author,
and stable-list searches. Read the GitHub issue, its comment, and its
attachment; the attachment contains application Git history. A further
search found no test of this patch on `8D42`. |
| 5 | Semcode was unavailable. Used `git grep` and source reads to trace
DMI matching, probe order, thermal reads and writes, fan-table
initialization, hwmon visibility and writes, and sibling entries. |
| 6 | Checked `git describe`, the Makefile, commit ancestry, current
source, and path history. Tested normal and extended diff context. Built
baseline and patched `hp-wmi.o` in a temporary directory. Compared `nm`
symbols and `readelf` strings and relocations to verify every board
mapping. The tracked driver file remained clean. |
| 7 | Checked HP Kconfig, its Makefile, the x86 platform maintainer
entry, and the last 20 commits under `drivers/platform/x86/hp`. |
| 8 | Cross-checked the reporter’s symptoms against the generic profile
fallback, PWM visibility, sysfs permissions, and fan-table error paths.
**Unverified:** post-patch firmware behavior on physical `8D42`
hardware. |
| 9 | Read the local stable rules and verified the candidate is in
mainline release-tag ancestry. The recommendation rests on the
documented hardware limitation and the verified local mapping. |

**YES**

 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 5582feea3c365..12ef91eb846d9 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -328,6 +328,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D41") },
 		.driver_data = (void *)&omen_v1_no_ec_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D42") },
+		.driver_data = (void *)&omen_v1_no_ec_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D87") },
 		.driver_data = (void *)&omen_v1_no_ec_board_params,
-- 
2.53.0

