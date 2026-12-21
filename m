Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874017;
	b=Le+J3JhtNLte3aK00IOJCEVf9AfP1YgI+eFpxjsq5rZXAtEhB8DNjPITk2mVSX3Jgmua
	 Wvs+ksJ4VCTZ5wWE7uH0ZUrV9/l+On5It1Zbk6thRtKwKI4d6oq6+EUA3SYJN5x0Qab/W
	 ZA3H4Pz9O3ZKRVbx6XufUzhVh1wrHuJv/oRnLkpBdxz7NZIiwdKB6IXmcMgh6bOs7R45H
	 1uk+Htq/JZWFvX9L4YLmsG7Iz212811pi8jnBYQBXAewbfMk91r7/umwtkwfr73ratPKO
	 AzBiuewud/gK7cguldIi/KMbpzLNccQPp8NGDZ66pmLXeu8x08Db8LE2v/sMdMef1Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vf1rNnCSIwl59437kiKNjr+iw8wm1u5GzBmL19/kVhc=;
	b=hZAbDP1dzr2lsrEUOe8kOUAC6TKeYbVcaDjTcPToNnT3OaWyCNcOCzu6OzM1xX3xT6As
	 0B0fR7AyolZYbFOHFwrRKQHBXEWmRAVUvfLYjpRJiVZeg6PpWwyzHpnkP/zyJsXoSPAfM
	 zShJOC38qqjHOnkiZ/D5z4fix1suwRO/WN+h3V4mvFE7c0QNrfA80Mvh2jPf8GPzNrLR1
	 vVgeI3mSx6buyAD+Rh29h9FBDuxyHxSonbSMABD/KGfBSk4PK3hwdLvQeevV5qHf/MZ+0
	 JQ5vwcy9YCEsh3nxDrqz/GPgIwALn7WAbhypj4vxsapetv2zMXD/5WNSDkm6z+dYjgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7dIPOco;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA08B6075420;
	Mon, 21 Dec 2026 17:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7dIPOco
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2AF31F000DC;
	Mon, 21 Dec 2026 17:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874017;
	bh=vf1rNnCSIwl59437kiKNjr+iw8wm1u5GzBmL19/kVhc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O7dIPOcoioPqk9QkMPSfBB8RbFJSJSNOPy5/8R21pY0KraDJ6PEMfxUZFLLTehxV6
	 eOCZI/EG9MzVZqaBgJEDJpt8mIWKGrHgdMb1BeiNWDi1VJO4Ik3xE+J2HKAOPu+7Mv
	 6taBEWCoJ/zzICkRD2ex0ChZZeMMLHUzMVivUG8EEg3Ru6AuFVjYJV3LXzj04zod2M
	 TgmwlWmEckybfax+0awNbUgRhBtUwMsDvIyoTBuiHmDxWimpdlAx/1L1DR06kef5xW
	 jvVhYQJL7lFb9lTyohp1Hh3BgSTvM0JHdPFXI67BNgqhVCsvtHNOKnYc9kJKkpfmhH
	 U5RUB3Mo+4Y/g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jisheng Zhang <jszhang@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] regulator: mp886x: add MP8864 support
Date: Mon, 21 Dec 2026 11:55:49 -0500
Message-ID: <20261221171316.1184659-434-sashal@kernel.org>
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

From: Jisheng Zhang <jszhang@kernel.org>

[ Upstream commit 6c45fd3e18548ebb30a7a4bc5b2bfc1f875f4614 ]

The MP8864 is a 4 A, 21 V synchronous step-down converter.  Its
register layout and voltage transition handling are compatible with the
MP8867, but its selectable switching frequencies are 600 kHz, 850 kHz,
1.1 MHz and 1.6 MHz.

Add the compatible and chip-specific switching-frequency table.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
Assisted-by: Codex:gpt-5
Link: https://patch.msgid.link/20260901043123.5401-4-jszhang@kernel.org
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The MP8864 change is new chip enablement on the existing `mp886x`
driver. On this 7.3.6 tree it applies cleanly, leaves MP8867 and MP8869
behavior alone, and matches the device-ID exception in the stable rules.

## Phase 1: Commit message forensics

**Step 1.1.** Subject: `regulator: mp886x: add MP8864 support`.
Subsystem is the regulator framework, driver `mp886x`. The verb is
**add**. The claim is support for a new MPS buck (MP8864) on the
existing driver.

**Step 1.2.** Tags present:

- `Signed-off-by: Jisheng Zhang <jszhang@kernel.org>` (author; also the
  original driver author)
- `Assisted-by: Codex:gpt-5`
- `Link:
  https://patch.msgid.link/20260901043123.5401-4-jszhang@kernel.org`
- `Signed-off-by: Mark Brown <broonie@kernel.org>` (regulator
  maintainer)

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`,
or `Cc: stable`. The message-id suffix `-4` is patch 3/3 of the series
(cover is `-1`).

**Step 1.3.** The body describes a new part, not a failure of existing
parts. The MP8864 is a 4 A, 21 V synchronous buck. Register layout and
voltage-transition handling match the MP8867. Selectable switching
frequencies differ: 600 kHz, 850 kHz, 1.1 MHz, 1.6 MHz. The change adds
the compatible and a frequency table. No oops, hang, leak, or version
range is described.

**Step 1.4.** This is not a hidden bugfix. It is new hardware support.
The real bug in the same series is patch 1/3, `regulator: mp886x: fix
vsel_mask`, which is a different commit.

## Phase 2: Diff analysis

**Step 2.1.** Two files, about +21/−2:

- `drivers/regulator/Kconfig`: prompt string only (`MPS MP8869 regulator
  driver` becomes `MPS MP8864/MP8867/MP8869 regulator driver`). The help
  text still says the driver supports the MP8869. No new Kconfig symbol.
- `drivers/regulator/mp886x.c`: new `mp8864_ci` config, one OF
  compatible, one I2C id. No function bodies change.

Scope: single-driver data and ID-table addition.

**Step 2.2.** Before, probe matches only `mps,mp8867` / `mp8867` and
`mps,mp8869` / `mp8869`. After, `mps,mp8864` and I2C name `mp8864`
select `mp8864_ci`. That block reuses `mp8867_regulator_ops` and the
MP8867 slew table (64000 down to 500), with `switch_freq` `{600000,
850000, 1100000, 1600000}`, `fs_reg = MP886X_SYSCNTLREG1`, `fs_shift =
1`. Existing entries are unchanged. The new path runs only when that
compatible or I2C id matches, inside `mp886x_i2c_probe` via
`i2c_get_match_data()`.

**Step 2.3.** Category: hardware enablement / device ID. `switch_freq[]`
is already `const int switch_freq[4]`, and `mp886x_set_switch_freq()`
walks it with `ARRAY_SIZE`. Four new frequencies fit. This is not a
leak, race, UAF, or bounds fix.

**Step 2.4.** The addition follows the existing `mp8867_ci` pattern. It
does not change locking, the regulator ops, or the register map for
current chips. Regression risk for MP8867/MP8869 is the Kconfig prompt
text only. Datasheet frequencies were not re-checked against a PDF; they
come from the author of this driver and were applied by the maintainer.

## Phase 3: Git history

**Step 3.1.** The ID tables and probe path come from `97be82880b617f`
(`regulator: add support for MP8869 regulator`, 2020-03-16). OF `.data`
pointers were filled in by `9e38482cb562f0` (2023). I2C ids use named
initializers from `8e74b2db58671c` (2026-06-30), which is the style this
patch uses.

**Step 3.2.** No `Fixes:` tag on this commit. The series’ bugfix is
separate and already in this tree: `9b27c91d5df3c` sets `vsel_mask` from
`0x3f` to `0x7f`. The MP8864 patch’s parent blob `a10f3a20d413` is that
post-fix file. `git merge-base --is-ancestor 9b27c91d5df3c HEAD`
succeeds.

**Step 3.3.** Recent history on `drivers/regulator/mp886x.c` in this
tree is the vsel fix plus `b4d053eb3cc7f` (check `get_voltage_sel()`
return) and `fc396e1824b06` (reject a zero feedback divider). Those two
are the follow-ups to the review bot notes on this series, and they are
already applied here. This commit is patch 3/3. Patch 2/3 is the DT
binding only. The driver patch does not need that yaml to compile or
probe.

**Step 3.4.** Jisheng Zhang wrote the driver in 2020 and the later
mp886x fixes. Mark Brown maintains the regulator tree and applied the
series.

**Step 3.5.** Standalone on this tree. `git apply --check` of the
submitted diff succeeded. `i2c_get_match_data()`, `mp886x_cfg_info`, and
the named `i2c_device_id` initializers are already present.

## Phase 4: Mailing list

**Step 4.1.** Lore thread:
https://lore.kernel.org/all/20260901043123.5401-1-jszhang@kernel.org/

Series (2026-09-01), one revision:

1. `regulator: mp886x: fix vsel_mask` (already in this tree)
2. `regulator: dt-bindings: mp886x: support mp8864` (not in this tree;
   adds `mps,mp8864` and the 600/850/1100/1600 kHz frequency enum)
3. this driver patch

Mark Brown applied it on 2026-09-04 to `for-7.4`: upstream driver commit
cited in that mail is `6c45fd3e1854`. Conor Dooley acked the binding
(`Acked-by: Conor Dooley <conor.dooley@microchip.com>`). No human NAK. A
sashiko bot mail flagged two pre-existing issues (scaled voltage above
the linear map, and a zero divider). Those were fixed by the two commits
already in this tree, not by changing the MP8864 table. A lore search
for `mp8864` shows no later revert.

**Step 4.2.** Recipients: Liam Girdwood, Mark Brown, Rob Herring,
Krzysztof Kozlowski, Conor Dooley, Saravanan Sekar; lists `linux-kernel`
and `devicetree`. The regulator maintainer applied it; the DT binding
maintainer acked the binding patch.

**Step 4.3.** No bug report, syzbot link, or `Reported-by`.

**Step 4.4.** The binding patch is the documentation companion. It is
not a code prerequisite. No in-tree `.dts` / `.dtsi` uses `mps,mp8864`
or the older MP886x compatibles.

**Step 4.5.** No stable nomination for this patch showed up in the
`mp8864` lore search. The same author’s bugfixes from this driver were
sent through stable (including the 7.3 queue) and are in this tree. That
is separate from this device-ID patch.

## Phase 5: Code paths

**Step 5.1.** No functions added or edited. New data: `mp8864_ci`.
Tables touched: `mp886x_dt_ids`, `mp886x_id`.

**Step 5.2.** `mp886x_i2c_probe` is the I2C probe callback
(`module_i2c_driver`). `i2c_get_match_data()` returns `&mp8864_ci` only
for the new id. `mp886x_set_switch_freq()` uses `ci->switch_freq` when
`mps,switch-frequency-hz` is present. `mp886x_regulator_register()` uses
`ci->rops` and `ci->slew_rates`.

**Step 5.3.** Probe still does the same allocation, GPIO, regmap, and
`devm_regulator_register()` work. The new config only changes which ops
pointer, slew table, and frequency list are installed.

**Step 5.4.** Reachable when an I2C client is instantiated as `mp8864`
or a DT node has `compatible = "mps,mp8864"`. Not a syscall path. No in-
tree board describes that part, so only out-of-tree or later DTS hits
it.

**Step 5.5.** Same pattern as `mp8867_ci` and `mp8869_ci`. The zero-
divider guard (`di->r[1] == 0` returns `-EINVAL` before
`mp8869_scale()`) is already in this file, so the bot’s divider note
does not apply to this tree.

## Phase 6: This tree

**Step 6.1.** `git describe HEAD` is `v7.3.6`. Makefile is `VERSION =
7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. `drivers/regulator/mp886x.c` and
`Documentation/devicetree/bindings/regulator/mps,mp886x.yaml` exist.
Compatibles present are `mps,mp8867` and `mps,mp8869` only. The driver
the patch extends has been here since 2020. The MP8864 id is absent,
which is why the patch is a candidate.

**Step 6.2.** `git apply --check` succeeded. Expected result: clean
apply. The binding yaml in this tree still lists only MP8867/MP8869 and
the old frequency enum. That does not block the driver patch.

**Step 6.3.** Nothing in this tree already adds `mp8864`. The related
bugfixes (vsel mask, `get_voltage_sel()` check, divider check) are
already present and are not substitutes for this id.

## Phase 7: Subsystem

**Step 7.1.** `drivers/regulator/` — voltage regulators. Criticality:
IMPORTANT for boards that use this chip, PERIPHERAL relative to the
whole kernel. Maintainers: Liam Girdwood and Mark Brown.

**Step 7.2.** The file is old and lightly changed. Recent commits are
small correctness fixes, not a rewrite.

## Phase 8: Impact and risk

**Step 8.1.** Driver-specific and platform-specific.
`CONFIG_REGULATOR_MP886X` already exists (`depends on I2C && OF`). No
new config option. Users who do not have an MP8864 see no behavior
change.

**Step 8.2.** Trigger is probe of that I2C device. Not available to an
unprivileged user without the corresponding hardware and firmware
description.

**Step 8.3.** Without the patch, an MP8864 simply does not bind. That is
missing hardware support, not an oops or corruption on existing parts.
With a wrong frequency table, only MP8864 boards would program the wrong
switching frequency. Severity for current 7.3.6 users of MP8867/MP8869:
none. Severity for MP8864 boards: the regulator stays unmanaged until
the id exists.

**Step 8.4.** Benefit is real for those boards and zero for everyone
else. Risk is low: data-only, under 25 lines, no new ops, no API, no
change to existing match entries. The stable rules allow a device ID on
a driver that is already present.

## Phase 9: Synthesis

For backporting: the driver is already in 7.3.6; the patch only adds an
OF compatible, an I2C id, and the frequency table that id needs;
existing chips are untouched; it applies cleanly; the maintainer applied
it; the binding maintainer acked the companion schema; the earlier
bugfixes this series depended on are already in this tree.

Against: it does not fix a crash or corruption; there is no `Tested-by`
and no in-tree board; the yaml binding is a separate commit still
missing here; the Kconfig help sentence is still MP8869-only. Those
limit who benefits. They do not make the driver change unsafe.

Stable-rules checklist:

1. Obviously correct and tested: **PASS** by inspection against the
   existing MP8867 config, maintainer applied, no revert found. No
   separate `Tested-by`.
2. Real bug or device ID: **PASS** as a device ID on an existing driver
   (not a bugfix).
3. Important (crash, security, corruption, deadlock) or the device-ID
   exception: **PASS** under the device-ID exception. It is not a crash
   fix.
4. Small and contained: **PASS** (~21 lines, two files, no logic
   change).
5. No new features or APIs: **PASS**. Same regulator ops and the same
   Kconfig symbol. New id and its frequency table only.
6. Applies to this tree: **PASS**. `git apply --check` succeeded on
   v7.3.6.

Exception category: I2C id and OF compatible for a chip variant of an
existing driver.

This should be backported to this 7.3.6 tree. It enables MP8864 boards
on the driver they already ship, and it does not change MP8867 or MP8869
behavior.

Verification:

- [Phase 1] Parsed subject and tags from the provided commit and from
  the lore raw patch. No `Fixes:`, `Reported-by`, or `Cc: stable`.
  Series is 3/3, message-id `20260901043123.5401-4`.
- [Phase 2] Diff is the Kconfig prompt, `mp8864_ci` (MP8867 ops and slew
  rates, frequencies 600/850/1100/1600 kHz, `fs_reg`/`fs_shift` same as
  MP8867), plus OF and I2C ids. Confirmed `switch_freq[4]` and
  `ARRAY_SIZE` in `drivers/regulator/mp886x.c`.
- [Phase 3] `git blame` on the id tables: driver introduced by
  `97be82880b617f` (2020-03-16). `9b27c91d5df3c` is in HEAD and is the
  vsel fix this patch was written on top of. `git apply --check` of the
  lore diff: APPLY_OK.
- [Phase 3] Later fixes `b4d053eb3cc7f` and `fc396e1824b06` are in HEAD.
  Divider guard is `if (di->r[1] == 0) return -EINVAL` at line 320.
- [Phase 4] Fetched cover, patches 1–3, Conor’s ack, Mark Brown’s apply
  mail (`for-7.4`, driver commit `6c45fd3e1854`), and the sashiko bot
  note. Follow-up series `20260909143957.9284-1` is the two fixes
  already in this tree.
- [Phase 4] `git grep` found no `.dts`/`.dtsi` using `mp8864`. Binding
  yaml in this tree lists only `mps,mp8867` and `mps,mp8869`.
- [Phase 4] Lore search for `mp8864` returned the original series, the
  ack, the bot mail, the apply mail, and the v7.4 pull. No revert.
- [Phase 5] Probe uses `i2c_get_match_data()` at line 327; new id is
  consulted only on match. No function bodies change.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. MP8864
  string absent from the driver.
- [Phase 7] `MAINTAINERS` “VOLTAGE AND CURRENT REGULATOR FRAMEWORK”:
  Liam Girdwood, Mark Brown.
- [Phase 8] Failure mode if omitted: MP8864 does not bind. Existing ids
  are not modified.
- UNVERIFIED: MP8864 electrical values were not checked against a
  datasheet PDF. No `Tested-by` on the patch. The binding commit
  `c75d4f104f81` was not applied here; it is not required for this
  driver patch to build or probe.

**YES**

 drivers/regulator/Kconfig  |  2 +-
 drivers/regulator/mp886x.c | 21 ++++++++++++++++++++-
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
index 9e4d3b859ed1b..c7d1bbc35f290 100644
--- a/drivers/regulator/Kconfig
+++ b/drivers/regulator/Kconfig
@@ -864,7 +864,7 @@ config REGULATOR_MP8859
 	  module. The module will be named "mp8859".
 
 config REGULATOR_MP886X
-	tristate "MPS MP8869 regulator driver"
+	tristate "MPS MP8864/MP8867/MP8869 regulator driver"
 	depends on I2C && OF
 	select REGMAP_I2C
 	help
diff --git a/drivers/regulator/mp886x.c b/drivers/regulator/mp886x.c
index 537c1a1158ec3..e483e9d7dcf22 100644
--- a/drivers/regulator/mp886x.c
+++ b/drivers/regulator/mp886x.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 //
-// MP8867/MP8869 regulator driver
+// MP8864/MP8867/MP8869 regulator driver
 //
 // Copyright (C) 2020 Synaptics Incorporated
 //
@@ -229,6 +229,23 @@ static const struct regulator_ops mp8867_regulator_ops = {
 	.set_ramp_delay = regulator_set_ramp_delay_regmap,
 };
 
+static const struct mp886x_cfg_info mp8864_ci = {
+	.rops = &mp8867_regulator_ops,
+	.slew_rates = {
+		64000,
+		32000,
+		16000,
+		8000,
+		4000,
+		2000,
+		1000,
+		500,
+	},
+	.switch_freq = { 600000, 850000, 1100000, 1600000 },
+	.fs_reg = MP886X_SYSCNTLREG1,
+	.fs_shift = 1,
+};
+
 static const struct mp886x_cfg_info mp8867_ci = {
 	.rops = &mp8867_regulator_ops,
 	.slew_rates = {
@@ -350,6 +367,7 @@ static int mp886x_i2c_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id mp886x_dt_ids[] = {
+	{ .compatible = "mps,mp8864", .data = &mp8864_ci },
 	{ .compatible = "mps,mp8867", .data = &mp8867_ci },
 	{ .compatible = "mps,mp8869", .data = &mp8869_ci },
 	{ }
@@ -357,6 +375,7 @@ static const struct of_device_id mp886x_dt_ids[] = {
 MODULE_DEVICE_TABLE(of, mp886x_dt_ids);
 
 static const struct i2c_device_id mp886x_id[] = {
+	{ .name = "mp8864", .driver_data = (kernel_ulong_t)&mp8864_ci },
 	{ .name = "mp8867", .driver_data = (kernel_ulong_t)&mp8867_ci },
 	{ .name = "mp8869", .driver_data = (kernel_ulong_t)&mp8869_ci },
 	{ }
-- 
2.53.0

