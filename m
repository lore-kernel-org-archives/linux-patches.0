Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873630;
	b=x6HCzS330eZIqF29j7Sa0VL+pV4DDOsU8f3xB86kK+tBOxwIWSd2KWvjdx/PagKuDM11
	 KTntpnngCsFfW6iRD8oKdG7KG7zXfAS7Xfc1j/uJaht+iGpsqsogp6AythRANr9JX2h2m
	 v9xTtkPLOr1x8yQKaPt9YHJ3oIKFsNhqbws/i1sQ2BLffYaNrzDiEKGoe4NZVFoLaDeEa
	 QwQ35iZLWUdEETIUmkxCsMQDHHEjPzl1jbPZ1hOHB2VRKwlwOFwvTfHr6Cw8s9ySFzsGa
	 OYKUNxhzzn0wumJAcjPUu6ShhNSjlGRJkra3Zpe7Z4yEQVBAKkadfrLD2xNEYZQM90w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1NEBF65MwV2z1lOaTZ+Uhf6IAiXE2tQsDvhrBrIUDwk=;
	b=IVkXwSL9+m+1xmtB40NCSyC44hWZSD/w8moB66o/POnSTYbbdko7uTs1XRBFukopiOrC
	 MNVeyLxiBdA6w6sjYIgWv24ZpdGOxWzm4mzvlkDAHXGeqEQcKuFYAOokYtVAo4Zu3mvc2
	 +GR+Ptz+tI+eP7pmH5cTzwROKHZn3wmPGc3MfUkzzbHV+QHA3c2Zzw+q/b+urrCFs4b+X
	 w7l6iWUBGymfa/vsTRC+UE0acbpmPC54ya01bBmk5bkjjTmGSyWylzRXSZJfATp6AFHqk
	 bE2cuSo5XNu/QDjEuC8SNRA5JIG/32k3duQL3KEPIN9tY91lJDFji92dWVR/0PEzIAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ui5VLJEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAE9606E119;
	Mon, 21 Dec 2026 17:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ui5VLJEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752C81F00AF0;
	Mon, 21 Dec 2026 17:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873630;
	bh=1NEBF65MwV2z1lOaTZ+Uhf6IAiXE2tQsDvhrBrIUDwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ui5VLJEhARPgnfR1clU1H91TZhywaQMB3ST2pb55E9NbImjXQv43SF3GwVI9o82LL
	 kvM2TO0zr85WlA1L5mGqwvF2oNJpr3B6yR4POS1BR/vglVjqQd8e7Zh8Zwr2m2oJPg
	 7dabPQM4SjowTeDJxE3yMD0vC3xrj00d/OIJDXlJoIsDDQ0ZGwt3D3Gk0C77Vi04tt
	 eRY2ReiU2J/s+zA59/VsyDv8LbipWp4iIFBYXSBRDhX2/eUshf4dn3ToBoqyeLT7oA
	 BGDFoK2jwme8f2BSw3rUkjQGsW3CWU+U7eATGvugbF8jO+FAeV6zLL9vEi8i2g0Hyf
	 09Ba7TrG40QGg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Henrik Grimler <henrik.grimler@axis.com>,
	Andrew Davis <afd@ti.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] power: supply: bq27xxx: add support for bq27z746
Date: Mon, 21 Dec 2026 11:52:30 -0500
Message-ID: <20261221171316.1184659-235-sashal@kernel.org>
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

From: Henrik Grimler <henrik.grimler@axis.com>

[ Upstream commit abe09806ef8b76f47e6248c82abc1d1623e9f985 ]

bq27z746 is similar to bq27z561, but has additional battery protection
logic. The standard register map is a subset of the one found in
bq27z561. There are some more differences among the ManufacturerAccess
registers, but the ManufacturerAccess registers are currently not
handled by the driver in any way. Therefore use the same regs and
props for bq27z746 and bq27z561.

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
Acked-by: Andrew Davis <afd@ti.com>
Link: https://patch.msgid.link/20260818-bq27z746-v2-3-0371e206665f@axis.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `abe09806ef8b7` to the checked-out Linux v7.3.6 tree.** A
board that identifies its gauge as `ti,bq27z746` currently cannot bind
it to the BQ27xxx driver. The patch supplies the missing I²C and Device
Tree IDs and selects an existing gauge profile. It applies cleanly. I
built both driver objects and verified that the new ID selects the
intended profile and that all 31 existing I²C IDs retain theirs. This
qualifies under the local stable rules’ explicit device-ID exception.
[Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `power: supply: bq27xxx`, verb `add`. The stated intent
is to support the TI BQ27Z746 battery fuel gauge. |
| 1.2 Tags | `Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>` ·
`Acked-by: Andrew Davis <afd@ti.com>` · `Link:` [original patch](https:/
/patch.msgid.link/20260818-bq27z746-v2-3-0371e206665f@axis.com) ·
`Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>`.
These are all the trailers. |
| 1.3 Body | The author explains that the BQ27Z746 has additional
battery protection logic and a subset of the BQ27Z561 standard register
map. The driver uses the shared registers. The message gives no affected
kernel version, crash trace, or reproduction report. |
| 1.4 Hidden fix | This is explicit hardware enablement. The user-
visible problem is missing driver binding for a device identified by its
own name. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/power/supply/bq27xxx_battery.c` **+6**,
`drivers/power/supply/bq27xxx_battery_i2c.c` **+2**,
`include/linux/power/bq27xxx_battery.h` **+1**. Nine insertions, zero
deletions, zero function bodies changed. |
| 2.2 Before and after | The five core-driver hunks add the product
reference, alias the register map, alias the property list, set the
data-memory table to `NULL`, and add a chip descriptor with a zero
unseal key and `BQ27Z561_O_BITS`. Two bus-driver hunks add the I²C ID
and OF compatible. The header hunk adds the chip enum used by the
tables. Together they connect normal device enumeration to the existing
battery setup path. |
| 2.3 Mechanism | Before the patch, neither table matches the BQ27Z746’s
own identifier. Afterward, the I²C entry supplies `BQ27Z746` as
`driver_data`, and that index selects the shared profile. |
| 2.4 Quality | The change is confined to device identification and
profile selection. Inserting the enum shifts three later numeric values,
so I checked the compiled mappings for every existing I²C ID. All
retained their original profiles. One inherited measurement convention
remains unverified on this chip, as recorded in Phase 8. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `6f24ff97e3231` introduced the BQ27Z561 profile, chip
enum, and OF match. It first appeared in the v5.9 development cycle and
is an ancestor of local `HEAD`. There is no identified bug-introducing
commit for the BQ27Z746 omission. |
| 3.2 `Fixes:` | The candidate has no `Fixes:` target to follow. |
| 3.3 Nearby history | `2da28b059e0dd` corrected the BQ27Z561
AverageEnergy register and is present locally. The checkout also has the
recent suspend and removal polling fixes. The candidate was patch 3 of 3
in v2. |
| 3.4 Author | Henrik Grimler previously contributed register
corrections for the BQ27Z561, BQ28Z610, and BQ27520G4. `MAINTAINERS`
lists Sebastian Reichel as the power-supply maintainer. He signed the
candidate. |
| 3.5 Dependencies | No driver prerequisite is missing. The three
touched files at local `HEAD` are byte-for-byte identical to the
candidate’s parent. Companion commit `122e0246f5bd5` adds the compatible
to the DT schema. It matters for schema validation and is independent of
driver compilation and runtime matching. |

### Phase 4 — Mailing-list record

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the patch by patch ID.
It was v1 2/5 on August 11 and v2 3/3 on August 18, 2026. V2 was the
latest revision found. Krzysztof Kozlowski requested a clearer
explanation of chip compatibility. The author identified six
BQ27Z561-only registers outside the set this driver uses. Andrew Davis
acknowledged the driver patch. An automated review raised the existing
fallback-compatible probe issue discussed below. I found no human NAK or
stable nomination in either thread. [V1 discussion](https://lore.kernel.
org/all/20260811-bq27z746-v1-0-3a4fa38205cc@axis.com/) · [V2 discussion]
(https://lore.kernel.org/all/20260818-bq27z746-v2-0-
0371e206665f@axis.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Reichel, Davis, Pali
Rohár, Dan Murphy, DT reviewers, `linux-pm`, `devicetree`, and LKML
received the patch. Davis is also listed as a maintainer in the local
binding. [Binding maintainers](/home/sasha/linux-
cve/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml:10) |
| 4.3 Bug report | The `Link:` leads to the submission. The threads
contain no separate user incident, affected-user count, or BQ27Z746
hardware test results. |
| 4.4 Series | V2 patch 1 corrects the BQ27Z561 interrupt binding. Its
equivalent is already in this checkout as `7763d28b0403d`. Patch 2
documents `ti,bq27z746` and also passes a local clean-apply check. Patch
3 independently enables runtime matching. |
| 4.5 Stable archive | The stable-list search returned 23 messages
concerning the sibling interrupt binding and three register corrections.
I found no stable-specific endorsement or objection for this driver ID.
[Stable archive search](https://lore.kernel.org/stable/?q=bq27z746) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified functions | None. The relevant consumers are
`bq27xxx_battery_i2c_probe()`, `bq27xxx_battery_setup()`, and
`bq27xxx_battery_get_property()`. |
| 5.2 Callers | I²C core calls the registered probe on device binding.
The probe calls battery setup. Power-supply core invokes the property
callback. Existing delayed work and the optional threaded IRQ refresh
battery state. The separate HDQ caller selects `BQ27000`. |
| 5.3 Callees | Probe calls `i2c_client_get_device_id()` and copies
`id->driver_data` into `di->chip`. Setup selects the register map,
options, and properties, then calls `devm_power_supply_register()`. The
`NULL` data-memory table prevents the settings path from programming
gauge data memory. [I²C probe](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery_i2c.c:151) · [Battery
setup](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery.c:2228) |
| 5.4 Reachability | For a DT node whose first compatible is
`ti,bq27z746`, OF derives the client name `bq27z746`. The added I²C
entry therefore satisfies probe’s exact-name lookup. Once registered,
ordinary users can read advertised properties through power-supply
sysfs. The automated warning concerns a different case: an *unknown
first compatible* followed by a known fallback can match OF while
failing the I²C name lookup. The unchecked dereference exists in local
`HEAD`; the exact new identifier resolves successfully. [OF name
derivation](/home/sasha/linux-cve/drivers/of/base.c:1254) · [I²C
lookup](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:2425) ·
[Review warning](https://lore.kernel.org/all/20260818095739.7EBFF1F000E9
@smtp.kernel.org/) |
| 5.5 Similar patterns | The local driver already shares register and
property arrays between BQ27530/BQ27531 and between BQ27541/BQ27542,
among others. The candidate uses that same mechanism. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and affected code | `git describe HEAD` returned
**v7.3.6**, commit `1a0388846138e`. The Makefile agrees. The BQ27Z561
profile exists; searches found no BQ27Z746 match in the local driver,
binding, or architecture trees. |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted every hunk. I also applied the patch to temporary
copies of the three `HEAD` files and compiled the core and I²C objects
with OF matching enabled. |
| 6.3 Equivalent fix | No equivalent BQ27Z746 driver ID was found. The
local AverageEnergy correction improves the profile being reused. The
local interrupt-binding correction concerns the sibling chip. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral, device-specific.** This changes the TI
fuel-gauge driver under `drivers/power/supply`. |
| 7.2 Activity | The last 20 local power-supply commits include active
maintenance across multiple drivers. The BQ27xxx file history includes
recent register corrections and polling fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems with a BQ27Z746 described under its own
ID, I²C support, and the BQ27xxx I²C driver enabled. The compiled
comparison covered the other 31 I²C IDs. |
| 8.2 Trigger | The missing match occurs deterministically at
enumeration. No race or special workload is required. Unprivileged users
can observe the absence of battery telemetry; normal triggering is
device enumeration. |
| 8.3 Severity | **Medium for an affected board.** The driver cannot
expose that gauge’s battery status, capacity, voltage, or other readings
under its proper ID. The review found no crash, corruption, or
protection failure caused by the missing ID. |
| 8.4 Benefit and risk | **High benefit on affected hardware, low
regression risk for existing devices.** One uncertainty is `power_avg`:
TI documents `AveragePower()` at `0x22` in mW, while the shared driver
converts each count as 10 mW. Commit `c4d57c22ac65b` records a similar
manual discrepancy verified on a different gauge. I found no measurement
settling the BQ27Z746 scale, so a tenfold reporting error on this chip
remains **unverified**. [TI technical reference,
§15.1.15](https://www.ti.com/lit/ug/sluuca6/sluuca6.pdf#page=100) ·
[Local conversion](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery.c:1973) |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the missing exact match,
an existing compatible driver profile, the TI acknowledgment, clean
application, and the compiled-table comparison. The limits are the lack
of an identified in-tree board or physical-gauge test, the average-power
units question, and the separate schema entry needed to validate a DT
using the new name.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS for ID selection.** Both objects
compiled. The new ID resolves to the same register and property
pointers, flags, and 17-property count as BQ27Z561. Physical readings
were not tested. |
| Fixes a real user issue or adds a device ID | **PASS.** The missing
identifier prevents binding on correctly described hardware. |
| Fixes a serious crash, security, corruption, or deadlock issue |
**FAIL.** The impact is loss of gauge support. The local rules
independently admit device IDs. |
| Small and contained | **PASS.** Nine added lines across one driver and
its chip header. |
| No new feature or API beyond device identification | **PASS.** The new
match uses existing properties and operations. |
| Applies to this tree | **PASS.** Exact source preimage, clean
application, successful object builds. |

**9.3 Record:** The applicable exception is a **new device ID for an
existing driver**.

**9.4 Record:** The verified binding benefit and the limited change to
existing devices support taking this commit in v7.3.6. The companion
schema entry can be assessed separately.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by path-limited subject search on
`origin/master`. `git show -s` confirmed its full message, authorship,
and four trailers. The matching project-memory location had no `memory/`
directory. |
| 2 | `git show --numstat` and the complete diff established the
**+6/+2/+1** inventory, eight hunks, enum placement, and data-only
scope. |
| 3 | Range-limited `git blame`, `git show`, path-limited file and
author logs, and `git merge-base --is-ancestor` established profile
provenance, first release, local register correction, and series
context. A three-file diff against the candidate’s parent returned
empty. |
| 4 | Ran `b4 dig` by commit, with `-a`, `-w`, and `-m`. Read the v1 and
v2 mailboxes, including the compatibility discussion, acknowledgment,
and bot warning. Browser access and initial archive requests failed;
lore’s mailbox endpoint succeeded. The stable inbox and the list-
filtered global query both returned the same 23 sibling-patch messages.
|
| 5 | Semcode was unavailable. Traced the named functions through local
OF, I²C, power-supply sysfs, core, I²C-driver, and HDQ sources. Checked
exact-name matching, the fallback warning, the data-memory guard,
property dispatch, IRQ and polling paths, and sibling aliases. |
| 6 | `git describe`, `git rev-parse`, the Makefile, local source
searches, and path-limited logs established target and applicability.
Both the driver patch and companion binding passed separate dry runs.
Built before/after x86-64 driver objects in `/tmp`. `nm`, `readelf`, and
`objcopy` verified the compiled match tables and profiles. The
checkout’s three source files remained unchanged. |
| 7 | Read `MAINTAINERS`, the DT binding’s maintainer list, and the
20-entry local subsystem history to verify responsibility and activity.
|
| 8 | Checked Kconfig dependencies, sysfs read permissions, TI’s command
table and flag definitions, the local conversion function, and its
originating commit. **Unverified:** BQ27Z746 readings on physical
hardware, its actual average-power scale, and deployment count. |
| 9 | Compared the verified scope and test results with the checked-out
stable rules. The device-ID exception supplies the basis for the
decision. |

**YES**

 drivers/power/supply/bq27xxx_battery.c     | 6 ++++++
 drivers/power/supply/bq27xxx_battery_i2c.c | 2 ++
 include/linux/power/bq27xxx_battery.h      | 1 +
 3 files changed, 9 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
index cd30993b8a89e..17f5b58609beb 100644
--- a/drivers/power/supply/bq27xxx_battery.c
+++ b/drivers/power/supply/bq27xxx_battery.c
@@ -37,6 +37,7 @@
  * https://www.ti.com/product/bq27441-g1
  * https://www.ti.com/product/bq27621-g1
  * https://www.ti.com/product/bq27z561
+ * https://www.ti.com/product/bq27z746
  * https://www.ti.com/product/bq28z610
  * https://www.ti.com/product/bq34z100-g1
  * https://www.ti.com/product/bq78z100
@@ -502,6 +503,7 @@ static u8
 		[BQ27XXX_REG_AP] = 0x22,
 		BQ27XXX_DM_REG_ROWS,
 	},
+#define bq27z746_regs bq27z561_regs
 	bq28z610_regs[BQ27XXX_REG_MAX] = {
 		[BQ27XXX_REG_CTRL] = 0x00,
 		[BQ27XXX_REG_TEMP] = 0x06,
@@ -837,6 +839,8 @@ static enum power_supply_property bq27z561_props[] = {
 	POWER_SUPPLY_PROP_MANUFACTURER,
 };
 
+#define bq27z746_props bq27z561_props
+
 static enum power_supply_property bq28z610_props[] = {
 	POWER_SUPPLY_PROP_STATUS,
 	POWER_SUPPLY_PROP_PRESENT,
@@ -995,6 +999,7 @@ static struct bq27xxx_dm_reg bq27621_dm_regs[] = {
 #endif
 
 #define bq27z561_dm_regs NULL
+#define bq27z746_dm_regs NULL
 #define bq28z610_dm_regs NULL
 #define bq34z100_dm_regs NULL
 #define bq78z100_dm_regs NULL
@@ -1053,6 +1058,7 @@ static struct {
 	[BQ27441]   = BQ27XXX_DATA(bq27441,   0x80008000, BQ27XXX_O_UTOT | BQ27XXX_O_CFGUP | BQ27XXX_O_RAM),
 	[BQ27621]   = BQ27XXX_DATA(bq27621,   0x80008000, BQ27XXX_O_UTOT | BQ27XXX_O_CFGUP | BQ27XXX_O_RAM),
 	[BQ27Z561]  = BQ27XXX_DATA(bq27z561,  0         , BQ27Z561_O_BITS),
+	[BQ27Z746]  = BQ27XXX_DATA(bq27z746,  0         , BQ27Z561_O_BITS),
 	[BQ28Z610]  = BQ27XXX_DATA(bq28z610,  0         , BQ27Z561_O_BITS),
 	[BQ34Z100]  = BQ27XXX_DATA(bq34z100,  0         , BQ27XXX_O_OTDC | BQ27XXX_O_SOC_SI | \
 							  BQ27XXX_O_HAS_CI | BQ27XXX_O_MUL_CHEM),
diff --git a/drivers/power/supply/bq27xxx_battery_i2c.c b/drivers/power/supply/bq27xxx_battery_i2c.c
index c4e7a9521d086..2a6b4534cb28a 100644
--- a/drivers/power/supply/bq27xxx_battery_i2c.c
+++ b/drivers/power/supply/bq27xxx_battery_i2c.c
@@ -253,6 +253,7 @@ static const struct i2c_device_id bq27xxx_i2c_id_table[] = {
 	{ .name = "bq27441", .driver_data = BQ27441 },
 	{ .name = "bq27621", .driver_data = BQ27621 },
 	{ .name = "bq27z561", .driver_data = BQ27Z561 },
+	{ .name = "bq27z746", .driver_data = BQ27Z746 },
 	{ .name = "bq28z610", .driver_data = BQ28Z610 },
 	{ .name = "bq34z100", .driver_data = BQ34Z100 },
 	{ .name = "bq78z100", .driver_data = BQ78Z100 },
@@ -290,6 +291,7 @@ static const struct of_device_id bq27xxx_battery_i2c_of_match_table[] = {
 	{ .compatible = "ti,bq27441" },
 	{ .compatible = "ti,bq27621" },
 	{ .compatible = "ti,bq27z561" },
+	{ .compatible = "ti,bq27z746" },
 	{ .compatible = "ti,bq28z610" },
 	{ .compatible = "ti,bq34z100" },
 	{ .compatible = "ti,bq78z100" },
diff --git a/include/linux/power/bq27xxx_battery.h b/include/linux/power/bq27xxx_battery.h
index d56e1276aafe5..0b833c4bb5839 100644
--- a/include/linux/power/bq27xxx_battery.h
+++ b/include/linux/power/bq27xxx_battery.h
@@ -33,6 +33,7 @@ enum bq27xxx_chip {
 	BQ27441,
 	BQ27621,
 	BQ27Z561,
+	BQ27Z746,
 	BQ28Z610,
 	BQ34Z100,
 	BQ78Z100,
-- 
2.53.0

