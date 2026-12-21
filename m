Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874605;
	b=zwIqGtWxP5eTEsH2sITXThcuc35Uui0ZLU2G3VZe/pqTRx6RsgOx/kxNlEc/iYWxXYjo
	 tfus+8AqU7+air3tfb3jALPomHxRwRkOuNoN1IRghYuVlv9XDg5aPdAXe4i4yjt4yn5/U
	 PZkMCzWgPD9JK1RaxaAJnrT3cfzI+8fgec4cgaM0O/p47WuwIOB7R+W4U6WrC9a3gQJ/j
	 vuSeCoi+3PxXz5WVO8i8uusuZJl+haZaVjw9ZNEUsEOVvUHITinS26Nf5Oq3BEa3BxZCm
	 TuAmh1fY5M5MzxThsV31TfiQCuMgMF8WomyUoTJM1PMw9fvCzXgXiGaN+fRYR+X4SdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5rwhKCqQxyc3Wpg88orSH3DvQPhZ0NuKds5XSJCn85Q=;
	b=0UeDmq4hr82h5J+SkH+d4oS06Zu7Hl4Cb5Aho4Y90chiQQZyRkCwvjYxr/M0ATJce2Bf
	 cxjJkWR46nF/ECTdqh+I9TawsEVFwwJol1qgc/dSvB4NT/znfzs5DEWK5qdt5+rvMnm6d
	 fibrLMvgbtkrM5Yq/24PEXhEIpmxGkie5Q0deyRImiEI5XTe0GjXyLF3lNJiYSIgIximg
	 Dsa9ihV1z7Hc1CPaaqTyk5l27eNz5jx8ag8yIO2sP0A3ZDEJSiwaKOUBVIlUNCq3HjM2t
	 YC3DsOTbPDjy1DYYBcLgRzF3n0ALssKXtx4m2/phZTrRCFG4fqiJOheZjTzUcEjnnlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egOmfWuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F526130BA9;
	Mon, 21 Dec 2026 17:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egOmfWuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8034B1F000DA;
	Mon, 21 Dec 2026 17:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874605;
	bh=5rwhKCqQxyc3Wpg88orSH3DvQPhZ0NuKds5XSJCn85Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=egOmfWuc27qFfPauYLuMq05rCKfgETKwAIlveesLSclalIhgr6eoUnOSfjXNEy9bB
	 lybxsQUPaqiuyW1ND5bi3BMAOCyRuhK6TxtVAsnA5xZ2yjA0/r9Gh+k8SGkZMvzSSa
	 P0jypHFGVFo3Vx8VHP7QwTuM6+FtJCN4/zWWHb1S2A0jj+n3BesgQW77nzYgb9iFgL
	 SseNzTMwiRj9gkj7ibCVefjlUE5A/TQ8ReVnmhtYcupF1p6SSLOhhDnso0f1btAQjf
	 7vu0Q7aM8g8bUlqQjhPUCsCysYZiFZxz0OzSzMisUzguTjVhXE+TMcs6XZB3FVaBId
	 lfO3IWQOqsN6Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Itay Shem-tov <itayst@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ACPI: SBS: report relative state of charge as CAPACITY
Date: Mon, 21 Dec 2026 12:01:15 -0500
Message-ID: <20261221171316.1184659-760-sashal@kernel.org>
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
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Itay Shem-tov <itayst@gmail.com>

[ Upstream commit 7c0940e431c33ca13e9fde57ea0ad56da6529c56 ]

acpi_sbs reads SBS command 0x0e (AbsoluteStateOfCharge) into
battery->state_of_charge, which is exported unmodified as
POWER_SUPPLY_PROP_CAPACITY.

Per the Smart Battery Data Specification 1.1, 0x0e is expressed as a
percentage of DesignCapacity and is explicitly permitted to exceed 100%.
Documentation/ABI/testing/sysfs-class-power specifies the capacity
attribute as "Valid values: 0 - 100 (percent)", so any pack whose
FullChargeCapacity exceeds its DesignCapacity - the normal state of a
new or recently replaced battery - makes the driver report out of range.

The correct source is 0x0d (RelativeStateOfCharge), a percentage of
FullChargeCapacity, which the specification bounds to 0..100.

This is the same defect that was fixed in the i2c SBS driver by commit
b1f092f6480e ("sbs-battery.c: Capacity attr = remaining relative
capacity"), whose reasoning applies verbatim here; drivers/acpi/sbs.c was
not updated at the time. drivers/power/supply/sbs-battery.c has used 0x0d
since, so the two SBS drivers currently disagree about what CAPACITY
means.

Observed on a MacBookPro11,1 with an SMP/bq20z451 pack
(FullChargeCapacity 6775 mAh, DesignCapacity 6400 mAh). Both registers
read back-to-back from the pack at a full charge:

  0x0d RelativeStateOfCharge = 100 %
  0x0e AbsoluteStateOfCharge = 106 %

/sys/class/power_supply/BAT0/capacity reported 106 while upower, which
computes charge_now/charge_full itself rather than trusting the driver,
reported 100.

battery->state_of_charge has no other consumer, so no other property
changes behaviour.

Signed-off-by: Itay Shem-tov <itayst@gmail.com>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Link: https://patch.msgid.link/20260903104244.25556-1-itayst@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `7c0940e431c3` to the checked-out **Linux v7.3.6** tree. Its
ACPI Smart Battery driver can report a fully charged battery at
**106%**, outside the documented sysfs range. The patch changes one
register selector. It applies cleanly, the patched driver object builds,
and a test using the reported register values changed the driver’s
`CAPACITY` result from 106 to 100.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git describe HEAD` and the top-level Makefile
  identify v7.3.6, at `1a0388846138`. A file-scoped subject search
  located upstream commit `7c0940e431c3`. Its subsystem is `ACPI: SBS`,
  its verb is *report*, and its intent is to expose relative state of
  charge through `CAPACITY`.
- **1.2 Record:** `git show` returned the following complete trailer
  set. The commit has no `Fixes`, `Reported-by`, `Tested-by`, `Acked-
  by`, or stable `Cc` trailer.

  ```text
  Signed-off-by: Itay Shem-tov <itayst@gmail.com>
  Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
  Link: https://patch.msgid.link/20260903104244.25556-1-itayst@gmail.com
  Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
  ```

- **1.3 Record:** The author measured an SMP/bq20z451 pack in a
  MacBookPro11,1 at full charge. Its learned full capacity was 6775 mAh
  and its design capacity was 6400 mAh. Register `0x0e` returned 106,
  register `0x0d` returned 100, sysfs displayed 106, and UPower
  displayed 100. The submission gives no kernel version for that
  machine. [Original hardware report](https://lists.openwall.net/linux-
  kernel/2026/09/03/1310)
- **1.4 Record:** The subject understates a functional fix. The local
  ABI specifies a range of 0–100%. The reported value violates that
  contract, and the local driver directly exports the field that holds
  it. [Sysfs ABI](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-
  class-power:263) · [Property getter](/home/sasha/linux-
  cve/drivers/acpi/sbs.c:209)

### Phase 2 — Diff and mechanism

- **2.1 Record:** `git show --numstat` and the full diff show one file,
  `drivers/acpi/sbs.c`, with one insertion and one deletion. The sole
  hunk changes a static `state_readers[]` initializer. No function body
  changes.
- **2.2 Record:** On a normal battery-state refresh,
  `acpi_battery_get_state()` reads the selected command into
  `battery->state_of_charge`. The hunk changes `0x0e` to `0x0d` while
  retaining the SMBus word-read operation and destination offset.
  [Reader table](/home/sasha/linux-cve/drivers/acpi/sbs.c:315) ·
  [Refresh loop](/home/sasha/linux-cve/drivers/acpi/sbs.c:354)
- **2.3 Record:** This is a wrong-register bug. SBS 1.1 defines `0x0e`
  relative to **design capacity**, so it may exceed 100%. It defines
  `0x0d` relative to **full-charge capacity**, with a range of 0–100%.
  That distinction also matters for an aged pack whose full-charge
  capacity has fallen below design capacity. [Smart Battery Data
  Specification 1.1, §§5.1.14–5.1.15](https://sbs-
  forum.org/specs/sbdat110.pdf)
- **2.4 Record:** The patch corrects the denominator at the source.
  Inspection found one consumer of `state_of_charge`, the `CAPACITY`
  getter. Charge, energy, and battery status use separate fields. The
  transaction count, caching, locking, and error paths are identical
  across the diff. I assess regression risk as very low. [Property
  implementations](/home/sasha/linux-cve/drivers/acpi/sbs.c:157)

### Phase 3 — Git history and prerequisites

- **3.1 Record:** Targeted `git blame` and `git show` identified two
  distinct origins. `db1c291af7ad` introduced the `0x0e` table entry.
  `94f6c0860139` then exposed that field as sysfs `CAPACITY`, creating
  the user-visible bug. Ancestry checks placed both commits after
  v2.6.23, in v2.6.24-rc1 and v2.6.24, and in local `HEAD`. The first
  affected final release was **v2.6.24**.
- **3.2 Record:** There is no `Fixes` target. I checked the commit cited
  in the body, `b1f092f6480e`. Its diff made the same `0x0e` → `0x0d`
  correction in the I²C SBS driver in 2012. `git merge-base --is-
  ancestor` confirmed it is in local `HEAD`. It establishes precedent
  and supplies no code dependency. [Local I²C
  mapping](/home/sasha/linux-cve/drivers/power/supply/sbs-battery.c:115)
- **3.3 Record:** The last 20 local commits touching `sbs.c` include a
  platform-driver conversion, a battery-presence fix, and a probe
  allocation-failure fix. Comparing the candidate’s parent with local
  `HEAD` showed only the allocation-failure change in this file, in
  `acpi_sbs_probe()`.
- **3.4 Record:** Author-filtered ACPI history found this submission at
  the candidate revision and no earlier ACPI commit by Itay Shem-tov in
  the searched history. `MAINTAINERS` identifies Rafael J. Wysocki as
  ACPI maintainer and Sebastian Reichel as power-supply maintainer. The
  former signed off and the latter reviewed. [ACPI
  maintainers](/home/sasha/linux-cve/MAINTAINERS:278) · [Power-supply
  maintainers](/home/sasha/linux-cve/MAINTAINERS:21775)
- **3.5 Record:** File-scoped history searches for the reader, field,
  and relative-charge change, followed by inspection of the hunk, found
  no prerequisite. The local tree already provides every type, table
  entry, and read operation the patch uses.

### Phase 4 — Mailing lists and external evidence

- **4.1 Record:** `b4 dig -c 7c0940e431c3` recovered the submission by
  author and subject after its patch-ID query returned a server error.
  `-a` found one revision, v1, dated September 3, 2026. I compared the
  posted and committed hunks. Their patch IDs matched after restoring
  whitespace on a blank context line in the archived mail. [Original sub
  mission](https://patch.msgid.link/20260903104244.25556-1-
  itayst@gmail.com)
- **4.2 Record:** `b4 dig -w` identified Wysocki, Len Brown, Reichel,
  and the `linux-acpi`, `linux-pm`, and `linux-kernel` lists among the
  recipients. The thread saved by `b4 dig -m` contained the submission
  and Reichel’s reply. He confirmed the I²C driver uses the same mapping
  and supplied `Reviewed-by`. The thread contained no objection,
  requested revision, or stable nomination. [Review
  reply](https://lore.kernel.org/linux-acpi/apxVEvGoao0iVGlh@venus/)
- **4.3 Record:** The linked submission is the first-hand bug report. A
  lore search for the pack and register found that submission and its
  review reply. I verified one reported machine. The broader affected
  population is unquantified. [Hardware
  measurements](https://lists.openwall.net/linux-kernel/2026/09/03/1310)
- **4.4 Record:** The revision listing, author-and-subject archive
  search, and recovered `[PATCH]` email agree that this was a standalone
  patch. No companion or later revision turned up.
- **4.5 Record:** Direct web access to lore failed, but targeted archive
  queries succeeded with `curl`. The stable archive returned no results
  for the exact subject or for the pack paired with
  `AbsoluteStateOfCharge`. I found no stable-specific request or
  objection in those searches.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** Semcode was unavailable. `git grep` and hunk
  inspection identified `state_readers[]` as the changed object,
  `acpi_battery_get_state()` as its reader, and
  `acpi_sbs_battery_get_property()` as the exporter.
- **5.2 Record:** The refresh function has two direct callers in this
  driver, the property getter and `acpi_battery_read()`. The latter runs
  during battery addition and from the SBS callback for managed
  batteries. Probe, deferred SMBus notification, and resume paths were
  verified at their call sites. [Driver call sites](/home/sasha/linux-
  cve/drivers/acpi/sbs.c:515) · [Deferred
  notification](/home/sasha/linux-cve/drivers/acpi/sbshc.c:228)
- **5.3 Record:** On a cache miss, the refresh loop calls
  `acpi_smbus_read()` with the battery address, table command, and field
  offset. The host-controller function passes that command to
  `acpi_smbus_transaction()`. The getter returns `state_of_charge`
  directly. [SMBus read](/home/sasha/linux-cve/drivers/acpi/sbshc.c:161)
- **5.4 Record:** An ordinary `capacity` read reaches
  `power_supply_show_property()`, `power_supply_format_property()`, the
  power-supply core getter, and the registered SBS getter. The formatter
  emits the integer without clamping it. The attribute has read
  permission for all users. [Sysfs formatter](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_sysfs.c:356) ·
  [Permissions](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_sysfs.c:464) · [Core
  dispatch](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_core.c:1392)
- **5.5 Record:** The sibling I²C driver maps
  `POWER_SUPPLY_PROP_CAPACITY` to `0x0d` with bounds 0–100. Both the
  charge-mode and energy-mode property lists in the ACPI driver
  advertise `CAPACITY` and share the affected getter. [I²C
  driver](/home/sasha/linux-cve/drivers/power/supply/sbs-battery.c:115)
  · [ACPI property lists](/home/sasha/linux-cve/drivers/acpi/sbs.c:245)

### Phase 6 — Local applicability and testing

- **6.1 Record:** Inspection of v7.3.6 `HEAD` and the working file
  confirmed `0x0e` at line 321 and the direct export at line 210. The
  working file matched `HEAD`. [Local register
  selector](/home/sasha/linux-cve/drivers/acpi/sbs.c:321)
- **6.2 Record:** `git apply --check --verbose` passed against the
  checkout. I applied the exact diff to a temporary copy and built the
  patched `sbs.o` with Kbuild against this checkout. The build succeeded
  without adjusting the patch. The workspace `.config` disables
  `CONFIG_ACPI_SBS`, so I explicitly built the object. I did not boot a
  patched kernel or test a physical pack.
- **6.3 Record:** File history and the live mapping show no equivalent
  ACPI correction. I also compiled the original and patched reader
  table, refresh function, and property getter into a test with mocked
  SMBus reads. All four cases passed their expected results.

  | Register values, relative / absolute | Original `CAPACITY` | Patched
  `CAPACITY` |
  |---|---:|---:|
  | 100 / 106, author’s measured pair | 106 | 100 |
  | 100 / 80, synthetic full aged pack | 80 | 100 |
  | 50 / 40, synthetic partial charge | 40 | 50 |
  | 0 / 0, synthetic empty pack | 0 | 0 |

### Phase 7 — Subsystem context

- **7.1 Record:** I classify ACPI SBS as **PERIPHERAL** in reach.
  `CONFIG_ACPI_SBS` depends on `X86 && ACPI_EC`, selects `POWER_SUPPLY`,
  and builds `sbs` and `sbshc`. The driver matches ACPI ID `ACPI0002`.
  [Kconfig](/home/sasha/linux-cve/drivers/acpi/Kconfig:445) · [Device
  match](/home/sasha/linux-cve/drivers/acpi/sbs.c:47)
- **7.2 Record:** `git log -20 -- drivers/acpi` showed recent fixes
  across ACPI. The file-specific log also showed active maintenance,
  while blame traced this particular register and export to 2007.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using the ACPI SBS
  driver with a present smart battery. The report establishes one
  affected laptop. The local I²C SBS driver already uses the relative
  register.
- **8.2 Record:** An unprivileged read of the standard attribute
  suffices to observe the bug. It is visible whenever the pack returns
  different percentages for the two commands. The hardware report
  demonstrates that condition at full charge, and the call trace shows
  no timing race is required. Field prevalence is unverified.
- **8.3 Record:** **MEDIUM severity** for user-visible correctness. The
  verified failure is an incorrect battery gauge that can exceed the ABI
  maximum. The evidence establishes neither system failure nor data
  loss. [ABI range](/home/sasha/linux-
  cve/Documentation/ABI/testing/sysfs-class-power:271) · [Observed
  symptom](https://lists.openwall.net/linux-kernel/2026/09/03/1310)
- **8.4 Record:** The benefit is concrete for affected users, and the
  regression risk is very low. The patch selects a specified word
  command already used by the sibling driver, preserves the existing
  read path, and passed the local build and mocked getter test.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a measured ABI
  violation, the specification’s explicit register definitions,
  maintainer review, an established sibling-driver precedent, a clean
  apply, and local verification of the resulting value. The limiting
  factors are the driver-specific reach and moderate severity. Physical
  post-patch testing and the number of affected systems remain
  unverified.
- **9.2 Record:** I applied the six requested criteria against the
  checked-out stable rules, which include real user-visible bugs. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Specification, measured
  register pair, mocked getter test, successful object build |
  | Fixes a real user bug | PASS | Author observed 106% in sysfs on a
  fully charged pack |
  | Important enough for stable | PASS | An ordinary read can violate an
  explicit userspace ABI bound |
  | Small and contained | PASS | One register selector in one driver,
  +1/−1 |
  | No new feature or API | PASS | Corrects the value of the existing
  `capacity` attribute |
  | Applies to this tree | PASS | Exact diff passed `git apply --check`
  and compiled |

- **9.3 Record:** No exception category is needed. This is a driver
  correctness fix.
- **9.4 Record:** The verified user impact outweighs the risk of
  changing one register selector. The patch can be taken as written for
  v7.3.6.

**YES**

 drivers/acpi/sbs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/acpi/sbs.c b/drivers/acpi/sbs.c
index 4b84b3cd11e38..f10bbf13c242f 100644
--- a/drivers/acpi/sbs.c
+++ b/drivers/acpi/sbs.c
@@ -318,7 +318,7 @@ static struct acpi_battery_reader state_readers[] = {
 	{0x0a, SMBUS_READ_WORD, offsetof(struct acpi_battery, rate_now)},
 	{0x0b, SMBUS_READ_WORD, offsetof(struct acpi_battery, rate_avg)},
 	{0x0f, SMBUS_READ_WORD, offsetof(struct acpi_battery, capacity_now)},
-	{0x0e, SMBUS_READ_WORD, offsetof(struct acpi_battery, state_of_charge)},
+	{0x0d, SMBUS_READ_WORD, offsetof(struct acpi_battery, state_of_charge)},
 	{0x16, SMBUS_READ_WORD, offsetof(struct acpi_battery, state)},
 };
 
-- 
2.53.0

