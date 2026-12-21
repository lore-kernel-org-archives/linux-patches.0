Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875103;
	b=TxcUgHe7MnTZVDNJDfS52U4gKDP2eG7wX0i+ZWr9HCsrYTuEe6l2BOUfue1VHbsnEuOw
	 x3O6dlD4W/tGTG7CEC2BuwOtykVDWbs2ZZ00zx2YZ8f5U1WyAke7v8yWsRUQt8i7G40Bi
	 8EUoasKxZrghTSC8vKTSloV8C0/hTSY/kJ669PBq++KeXVwzU2072DQ+DTEzJfyQLABzL
	 Bq5jsa/O1wl6kXG8LeDBwLtAQL82Tqg7f94MinVe64K6Ohk8wP1rtt3nKSspnRstES/8I
	 QMYalsSnZCUw//VenXeGKyUONVcGc4VJ+XNnF1xP3UjKKR7S/0xkxnG/wgHLAMVKfSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875103;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=J9949DdeBX/cbvoREFY6ejzmpLHNdbFNknxylpeST8Y=;
	b=iRgPuY6v0PXazdPZeqq4bjg6aPM05z/QDO7rPIlLQbNP6g3yOREFFrbOJDH10+f7TWL4
	 V4AQD+5mj72vfPCp0QXJfEFZmWCL2lsVH9rAX/9/VPRJonA3aJC5Qd93KTqs9gOUltQzm
	 p3Bu5NJQIrvfAbb3KUI4FwmJhA46Jmgq86nB6F0bZAbgtxevVzPhzIwIbGJye9M8S//6+
	 clvyo0v1linwh1wn76/o9tNejVQmZPaimoiy9xSckN96Tg8qb1RtrrfxqlBc7AShoHMlI
	 AiLnxZ6P+vQ5N1T1JOqYEKRfot0wVPjHyZGzB153M2zls/eiGm+h6vFHGF4pQuqVVnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKcdp1Rg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274026089038;
	Mon, 21 Dec 2026 17:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKcdp1Rg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11C11F000DE;
	Mon, 21 Dec 2026 17:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875102;
	bh=J9949DdeBX/cbvoREFY6ejzmpLHNdbFNknxylpeST8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lKcdp1RgP6AnaSiNoDgueAJlfdYjGCcguyPV8UXAIM1v4uqPUve+NDfwLb5mL4LEH
	 vDHYNAxxfPoxwC+YXl6bnRI4tCywQ74Ue+jgWwlRlrfzVvcgvdsP0CLvE9ZDCHIuAE
	 oYSQrBuwviB2dTGRRdpDv/B1v7bRI4G2mZ1FGFYNaC/miVmRJSHGkPHN2IQ29zGNgN
	 BzN5cSYkTMCIsWoTqYQERIpkc/x5lyM50JfzYSX1NTUQvQmhst6bEthIWnDZdDHUAE
	 x2Twj/8Md0jL2xyeFqNgpQ0JVX+ARMFKE+k3lDNA9HQiIWWdJrwD06ImfRshg9P3X2
	 69P0LzjqeOwTQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexey Charkov <alchark@flipper.net>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] power: supply: bq27xxx: add support for BQ28Z620
Date: Mon, 21 Dec 2026 12:05:57 -0500
Message-ID: <20261221171316.1184659-1042-sashal@kernel.org>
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

From: Alexey Charkov <alchark@flipper.net>

[ Upstream commit 5d32ee3bff8bc943095d04e801e1b45f1c695753 ]

Match the BQ28Z620 under its own chip ID so that code touching its
relocated data flash can tell it apart from the BQ28Z610. Reuse the
BQ28Z610 register map and properties, as the standard commands the
driver reads are unchanged.

Keep the 10 mW scaling of AveragePower() even though the BQ28Z620 TRM
lists it in mW: readings on hardware match V * I only in 10 mW units.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
Link: https://patch.msgid.link/20261002-bq28z620-v1-2-bdcc10d42519@flipper.net
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5d32ee3bff8bc` to the checked-out v7.3.6 tree.** A gauge
identified as `bq28z620` currently has no matching driver entry. The
candidate supplies that entry and reuses the BQ28Z610 implementation
already in this tree. A three-way application succeeded across all three
files, and both affected driver objects compiled with Device Tree
support enabled. [Verified v7.3.6
patch](/tmp/bq28z620-review.kCpsu8Y9/bq28z620-v7.3.6.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `power: supply: bq27xxx` · **add** · recognize the TI
BQ28Z620 under its own chip ID. |
| 1.2 Tags | `Signed-off-by: Alexey Charkov <alchark@flipper.net>` ·
`Link: https://patch.msgid.link/20261002-bq28z620-v1-2-
bdcc10d42519@flipper.net` · `Signed-off-by: Sebastian Reichel
<sebastian.reichel@collabora.com>`. These are the complete trailers. |
| 1.3 Body | The author reports that the standard commands used by the
driver match the BQ28Z610, while the data-flash layout differs. On
hardware, average power agreed with voltage × current at 10 mW per
count. TI’s manual specifies mW for that command. The message gives no
affected kernel version, crash trace, or report of damaged hardware.
[Driver submission](https://lore.kernel.org/linux-
pm/20261002-bq28z620-v1-2-bdcc10d42519@flipper.net/) · [TI manual,
§14.1.18](https://www.ti.com/lit/pdf/SLUUCO9) |
| 1.4 Hidden fix | This is explicit device enablement. The concrete
symptom is missing battery telemetry when the gauge is described by its
own ID. The flash-layout difference explains why a distinct ID matters.
|

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/power/supply/bq27xxx_battery.c` +6/−0,
`drivers/power/supply/bq27xxx_battery_i2c.c` +2/−0,
`include/linux/power/bq27xxx_battery.h` +1/−0. Nine additions in one
driver family. No function body changes. |
| 2.2 Hunk behavior | The five core-driver hunks add the TI product
reference, alias the register map, alias the property list, set the
data-memory table to `NULL`, and add the chip descriptor with the
BQ28Z610 options. The two bus-driver hunks add the I²C ID and OF
compatible. The header hunk adds the enum value used by both tables. The
affected execution path is normal matching and probe. |
| 2.3 Mechanism | Local I²C matching compares the client name with table
entries. The new `bq28z620` entry supplies `BQ28Z620` to probe, and
setup uses that value to select the descriptor. The `NULL` data-memory
table makes `bq27xxx_battery_settings()` return before configuration
writes. [I²C match](/home/sasha/linux-cve/drivers/i2c/i2c-core-
base.c:104) · [Probe](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery_i2c.c:155) · [Data-memory
guard](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery.c:1525) |
| 2.4 Quality | The existing signed power conversion and property
callbacks serve the new ID directly. Inserting the enum member shifts
`BQ34Z100` and `BQ78Z100`, but their local descriptors and match entries
use symbolic constants. The only `checkpatch` finding was spacing before
a comma in the new descriptor, consistent with the adjacent row. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Dan Murphy’s `707d678a5c7c` introduced the BQ28Z610 map,
descriptor, OF match, and enum. It first appeared in v5.9 and is an
ancestor of local `HEAD`. This dates the implementation being reused.
There is no identified bug-introducing commit for the missing newer ID.
|
| 3.2 Fixes target | No `Fixes:` trailer was present, so there was no
tagged target to trace. |
| 3.3 File history | The local history includes `e9387e9ab512`, which
corrected the BQ28Z610 AverageEnergy register, and later polling fixes.
Upstream `abe09806ef8b7` added a neighboring BQ27Z746 entry that is
absent locally. It accounts for the patch-context mismatch. |
| 3.4 Author | Alexey Charkov has prior power-supply contributions,
including BQ25792 support and a BQ257xx voltage-clamping fix.
`MAINTAINERS` lists Sebastian Reichel, the committer and second
signatory, as power-supply maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:21775) |
| 3.5 Prerequisites | The local tree contains both BQ28Z610 support and
`c4d57c22ac65`, which implemented signed average-power scaling. The
companion commit `5526d100dd478` updates the DT schema. Neither that
schema change nor BQ27Z746 support is required to compile or execute the
driver change. |

### Phase 4 — Mailing list and external evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID.
Its revision search found v1, patch 2/2, dated October 2, 2026. The
retrieved five-message thread contains the cover letter, two patches, a
binding acknowledgment, and Reichel’s confirmation that he applied the
series upstream. It contains no objection or stable nomination. [Series
thread](https://lore.kernel.org/linux-
pm/20261002-bq28z620-v1-0-bdcc10d42519@flipper.net/) |
| 4.2 Review | Original recipients included Sebastian Reichel, Rob
Herring, Krzysztof Kozlowski, Conor Dooley, Pali Rohár, Andrew F. Davis,
and the `linux-pm`, `devicetree`, and `linux-kernel` lists. Kozlowski
acknowledged **patch 1/2**, the binding. The driver patch carries no
formal review or independent test trailer. [Binding
acknowledgment](https://lore.kernel.org/linux-pm/20261003-adventurous-
attractive-bird-fea9ef@quoll/) |
| 4.3 Bug report | The commit link leads to the patch submission. The
hardware measurement comes from the author. The thread identifies no
separate incident, affected-user count, or observed flash corruption. |
| 4.4 Series | Patch 1 adds the standalone `ti,bq28z620` compatible to
the schema and explains why firmware should identify the part precisely.
Patch 2 supplies runtime matching. The local schema lacks the
compatible, so the companion matters for DT validation. [Binding
submission](https://lore.kernel.org/linux-
pm/20261002-bq28z620-v1-1-bdcc10d42519@flipper.net/) |
| 4.5 Stable discussion | Stable-list subject and full-text searches for
`bq28z620` returned no matches. No stable-specific request or technical
objection surfaced in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The executable behavior follows from the
new entries in existing tables. |
| 5.2 Callers | The I²C core calls `bq27xxx_battery_i2c_probe()` after
matching. Probe obtains the I²C ID, copies `id->driver_data` into
`di->chip`, and calls `bq27xxx_battery_setup()`. The separate HDQ probe
explicitly selects `BQ27000`. [I²C probe](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery_i2c.c:155) · [HDQ
probe](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery_hdq.c:86) |
| 5.3 Callees | Setup selects the map and properties by chip ID and
calls `devm_power_supply_register()`. For `POWER_SUPPLY_PROP_POWER_AVG`,
the property callback calls `bq27xxx_battery_pwr_avg()`, which reads
register `0x22` through the bus callback. The selected options take the
signed 16-bit conversion of **10,000 µW per count**.
[Setup](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery.c:2228) · [Power
conversion](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery.c:1973) |
| 5.4 Reachability | For a DT-described gauge, the I²C core derives
`bq28z620` from `ti,bq28z620`. With both match entries present,
successful probe registers a battery whose properties userspace can read
through power-supply sysfs. This is an enumeration and property-read
path. [OF name extraction](/home/sasha/linux-cve/drivers/of/base.c:1254)
· [Sysfs read](/home/sasha/linux-
cve/drivers/power/supply/power_supply_sysfs.c:419) |
| 5.5 Similar patterns | The local BQ27531 already aliases both the
BQ27530 register map and property list. The candidate follows that
existing driver convention. [Register alias](/home/sasha/linux-
cve/drivers/power/supply/bq27xxx_battery.c:392) · [Property
alias](/home/sasha/linux-cve/drivers/power/supply/bq27xxx_battery.c:745)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and gap | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The implementation needed to drive the gauge exists. The
BQ28Z620 ID, OF compatible, and descriptor are missing. |
| 6.2 Application and build | Default `git apply --check` failed on
surrounding BQ27Z746 context. Three-way application in an isolated index
merged all three files cleanly. The resulting source contained exactly
the nine upstream additions. A context-adjusted patch then passed
ordinary `git apply --check` against the checkout. Both driver objects
compiled for x86-64 with I²C, OF, and the driver's NVM-update option
enabled. [Verified
patch](/tmp/bq28z620-review.kCpsu8Y9/bq28z620-v7.3.6.patch) |
| 6.3 Equivalent fix | Searches of local driver code, binding, and
affected-file history found no equivalent BQ28Z620 match. The existing
AverageEnergy and average-power fixes address register handling only. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, the TI BQ27xxx battery fuel-gauge
driver under `drivers/power/supply`. The change is specific to hardware
identified as a BQ28Z620. |
| 7.2 Activity | The twenty most recent local power-supply commits
include reporting and recovery fixes across several drivers. The BQ27xxx
file history also shows recent polling and register-map maintenance. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems with a BQ28Z620 enumerated over I²C and
`CONFIG_BATTERY_BQ27XXX_I2C` enabled. OF matching additionally requires
`CONFIG_OF`. [Driver Kconfig](/home/sasha/linux-
cve/drivers/power/supply/Kconfig:314) |
| 8.2 Trigger | Normal enumeration under the chip’s own name encounters
the missing match every time. Timing and memory pressure play no part.
Unprivileged users can observe the missing telemetry and, after
successful binding, read the standard properties. |
| 8.3 Severity | **MEDIUM** for affected hardware. Capacity, voltage,
current, and other gauge readings are unavailable through this driver
under the correct identity. There is no verified crash, security
failure, or flash-corruption incident. |
| 8.4 Trade-off | **High benefit for affected systems, low regression
risk.** Nine declarative additions enable an existing implementation.
The local build exercised both match tables, and the `NULL` data-memory
descriptor keeps this chip out of the configuration-write path. |

### Phase 9 — Stable decision

**9.1 Record:** The case for backporting is the missing native match,
the existing compatible implementation, the author’s hardware
measurement, and the successful local application and build. The
limitations are the raw-diff context mismatch, the separate DT schema
update, and the lack of an independent hardware run. The context
mismatch was resolved without changing any upstream addition.

**9.2 Record:**

| Requested criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both match paths and descriptor
selection were traced. Both objects compiled. The author reports a
hardware check of the disputed units. |
| Fixes a real bug affecting users | FAIL as an ordinary bug fix | The
demonstrated gap is support for a device ID. No defect in previously
supported hardware was identified. |
| Fixes a serious crash, security issue, corruption, or deadlock | FAIL
| The demonstrated consequence is missing telemetry. |
| Small and contained | PASS | +9/−0, three files in one driver family,
zero changed functions. |
| No new feature or API beyond device identification | PASS | The chip
uses existing commands, properties, and callbacks. |
| Can apply to the local tree | PASS | Clean three-way application,
ordinary apply check of the adjusted patch, and successful targeted
build. |

**9.3 Record:** The local stable rules expressly allow adding a device
ID as an alternative to fixing an ordinary bug. The new enum value,
descriptor, and two match entries do exactly what this driver needs to
recognize the part. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:16)

**9.4 Record:** Backport the driver commit to v7.3.6 under the device-ID
exception.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `5d32ee3bff8bc` by path-limited subject search. Read the
full commit message, authorship, and all three trailers. |
| 2 | Read all eight diff hunks and `git show --numstat`. Confirmed
+6/+2/+1 and no deletions. `checkpatch.pl` reported one comma-spacing
issue. |
| 3 | Blamed the relevant lines in all three files. Inspected
`707d678a5c7c`, `c4d57c22ac65`, and `5526d100dd478`. Ancestry checks
placed BQ28Z610 support between v5.8 and v5.9-rc1 and confirmed it in
`HEAD`. Path-limited file, author, and subject logs identified the
nearby changes and contributors. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read all five
archived messages. Direct web access to lore failed, but `b4` retrieved
the thread and `lei` completed the archive searches. Checked the
register address and documented unit in TI’s manual. |
| 5 | Semcode was unavailable. Traced OF naming, I²C matching and probe,
chip-table setup, sysfs permissions and reads, signed power conversion,
and the data-memory guard in local source. Checked sibling aliases and
symbolic uses of the shifted enum members. |
| 6 | Verified the tag, Makefile version, and clean target files.
Compared default, reduced-context, and three-way application. Compared
the resulting blobs with the build sources. Compiled both objects and
confirmed both `bq28z620` and `ti,bq28z620` in the I²C object. |
| 7 | Read the applicable `MAINTAINERS` entries and the last twenty
local subsystem commits. |
| 8 | Checked Kconfig dependencies, the exposed property list, probe-
time registration, and the NVM early return. These establish scope and
functional impact. |
| 9 | Checked the six requested criteria against the local stable rules,
including the explicit device-ID exception. |
| Unverified | Independent runtime testing on a physical BQ28Z620 and
the number of deployed systems affected. The power measurement is
attributed to the submitting author. |

**YES**

 drivers/power/supply/bq27xxx_battery.c     | 6 ++++++
 drivers/power/supply/bq27xxx_battery_i2c.c | 2 ++
 include/linux/power/bq27xxx_battery.h      | 1 +
 3 files changed, 9 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
index 17f5b58609beb..09272249b4f77 100644
--- a/drivers/power/supply/bq27xxx_battery.c
+++ b/drivers/power/supply/bq27xxx_battery.c
@@ -39,6 +39,7 @@
  * https://www.ti.com/product/bq27z561
  * https://www.ti.com/product/bq27z746
  * https://www.ti.com/product/bq28z610
+ * https://www.ti.com/product/bq28z620
  * https://www.ti.com/product/bq34z100-g1
  * https://www.ti.com/product/bq78z100
  */
@@ -525,6 +526,7 @@ static u8
 		[BQ27XXX_REG_AP] = 0x22,
 		BQ27XXX_DM_REG_ROWS,
 	},
+#define bq28z620_regs bq28z610_regs
 	bq34z100_regs[BQ27XXX_REG_MAX] = {
 		[BQ27XXX_REG_CTRL] = 0x00,
 		[BQ27XXX_REG_TEMP] = 0x0c,
@@ -861,6 +863,8 @@ static enum power_supply_property bq28z610_props[] = {
 	POWER_SUPPLY_PROP_MANUFACTURER,
 };
 
+#define bq28z620_props bq28z610_props
+
 static enum power_supply_property bq34z100_props[] = {
 	POWER_SUPPLY_PROP_STATUS,
 	POWER_SUPPLY_PROP_PRESENT,
@@ -1001,6 +1005,7 @@ static struct bq27xxx_dm_reg bq27621_dm_regs[] = {
 #define bq27z561_dm_regs NULL
 #define bq27z746_dm_regs NULL
 #define bq28z610_dm_regs NULL
+#define bq28z620_dm_regs NULL
 #define bq34z100_dm_regs NULL
 #define bq78z100_dm_regs NULL
 
@@ -1060,6 +1065,7 @@ static struct {
 	[BQ27Z561]  = BQ27XXX_DATA(bq27z561,  0         , BQ27Z561_O_BITS),
 	[BQ27Z746]  = BQ27XXX_DATA(bq27z746,  0         , BQ27Z561_O_BITS),
 	[BQ28Z610]  = BQ27XXX_DATA(bq28z610,  0         , BQ27Z561_O_BITS),
+	[BQ28Z620]  = BQ27XXX_DATA(bq28z620,  0         , BQ27Z561_O_BITS),
 	[BQ34Z100]  = BQ27XXX_DATA(bq34z100,  0         , BQ27XXX_O_OTDC | BQ27XXX_O_SOC_SI | \
 							  BQ27XXX_O_HAS_CI | BQ27XXX_O_MUL_CHEM),
 	[BQ78Z100]  = BQ27XXX_DATA(bq78z100,  0         , BQ27Z561_O_BITS),
diff --git a/drivers/power/supply/bq27xxx_battery_i2c.c b/drivers/power/supply/bq27xxx_battery_i2c.c
index 2a6b4534cb28a..715ce8b6e4016 100644
--- a/drivers/power/supply/bq27xxx_battery_i2c.c
+++ b/drivers/power/supply/bq27xxx_battery_i2c.c
@@ -255,6 +255,7 @@ static const struct i2c_device_id bq27xxx_i2c_id_table[] = {
 	{ .name = "bq27z561", .driver_data = BQ27Z561 },
 	{ .name = "bq27z746", .driver_data = BQ27Z746 },
 	{ .name = "bq28z610", .driver_data = BQ28Z610 },
+	{ .name = "bq28z620", .driver_data = BQ28Z620 },
 	{ .name = "bq34z100", .driver_data = BQ34Z100 },
 	{ .name = "bq78z100", .driver_data = BQ78Z100 },
 	{ }
@@ -293,6 +294,7 @@ static const struct of_device_id bq27xxx_battery_i2c_of_match_table[] = {
 	{ .compatible = "ti,bq27z561" },
 	{ .compatible = "ti,bq27z746" },
 	{ .compatible = "ti,bq28z610" },
+	{ .compatible = "ti,bq28z620" },
 	{ .compatible = "ti,bq34z100" },
 	{ .compatible = "ti,bq78z100" },
 	{},
diff --git a/include/linux/power/bq27xxx_battery.h b/include/linux/power/bq27xxx_battery.h
index 0b833c4bb5839..731ea837aac36 100644
--- a/include/linux/power/bq27xxx_battery.h
+++ b/include/linux/power/bq27xxx_battery.h
@@ -35,6 +35,7 @@ enum bq27xxx_chip {
 	BQ27Z561,
 	BQ27Z746,
 	BQ28Z610,
+	BQ28Z620,
 	BQ34Z100,
 	BQ78Z100,
 };
-- 
2.53.0

