Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873991;
	b=yUlCAGikyiWeN9g8jzWH3uwHmpVM0bOos13ex0kGk7noWUYUm9aEjqXKEYFi2VAv5okL
	 ikb9DauCUr7JTkYkCiH0FzlgqvZD1wzA+FVQ717YabTkzGocP01yKIphnQ80jjp0LOiir
	 +MCOzf7mRaN/7aMkEobzQNw8cP45iPHMfbeR0QniKDCa8cHQy2hMFSJQqDM4oIg3+XQ9s
	 3hHR6jGSegp9UBOYUY14bSyZbWeoDCfvdLOLDjHzcWHCpn5pXPBFdhNcQhwRaGnOkd7VZ
	 nEdyOSFlxuCpJO9ZzpMGuvn3iDb8xqRp7Gym3EbvKipmAvl0kE5z9gyPN6qAr5Ojhhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=bnZBeJJ0VQhRUZnn8+VNnZJW/WwUOAho/3Cph4HbR/g=;
	b=J2ZQdEmKlF9GqJOWxERodxXtU6pshiFLSZ1IteyvieQuzYqo7G6fHkXSFjkxm8EHfWZ0
	 Es7igkC951UZvOQXStCl+G6xbeMPVrPQECcZbuqAVUSqGWt9nBVruJLtG/LArXrcaSgg6
	 vgXyLErJoO95iq1jJuBY8/ZSzG3R6hwVoNqLVKyYy6U+Lw6K1Zp19HdRs0NQOilzk2fjd
	 4Bj+dLbJu4Ooz0bwZHzN5egoUn1FB7BjC8MXPWCBjH4n6Hsj4WsQTPf2ATOEB6/e+FfdJ
	 loaEUN0D7MdctiOOtwZ1PRnuMQ7YUAfcSaamOrJu0rCpKFT608U0w+favQ1IvsxV1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvh8OgMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0895C6074F9B;
	Mon, 21 Dec 2026 17:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvh8OgMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12481F000DA;
	Mon, 21 Dec 2026 17:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873990;
	bh=bnZBeJJ0VQhRUZnn8+VNnZJW/WwUOAho/3Cph4HbR/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pvh8OgMfijKUszkTUFHXw3jGhqE2zrFeTta17MVdReznLuLkv/pFQxRJ9tbLTdlJH
	 1LEmvNI1Di0dObozp9c7jgfUK0ii+DFafT/ru/glDxc25Qvz0GwcEqyRpSrg/BcWmT
	 fwmuMsdwlIUEoK6JaFjVSfSIrNZw1y80U5bpvh64TWY0yUdUImsI0hXlh0DuVBzeTW
	 epR1yuTPn7VVkyD6MFLHeQx5qzg2gs0k+U+eUomQCnLU76zvhyRqoBRfjxGdUAoiVM
	 RnE0uQwfZdUi6ulT+Pq7fc0Cua/R37sEQweLgQiQAh20sRRA31Z60Q/NlYxeMJzLHP
	 l/Myuem/Nl+fQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	jic23@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] iio: humidity: am2315: add support for am2320
Date: Mon, 21 Dec 2026 11:55:37 -0500
Message-ID: <20261221171316.1184659-422-sashal@kernel.org>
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

From: Nicolás Antinori <nico.antinori.7@gmail.com>

[ Upstream commit 6311efa7a3639494a136f6fd071b55c3490969ae ]

The AM2320 design is fully compatible with AM2315 in terms of I2C
communication protocol and measurement conversions.

Add the "am2320" entry to the i2c_device_id table and register a
of_device_id table to match against devices declared in device tree.

Reviewed-by: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Nicolás Antinori <nico.antinori.7@gmail.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The AM2320 support patch is a device-ID addition to the existing AM2315
driver. On this 7.3.6 tree the driver is present, the patch applies on
top of it, and the I2C/OF match helpers it uses are already here.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [iio: humidity] [add] [AM2320 support in the
existing AM2315 driver, which the author says speaks the same I2C
protocol and uses the same conversions].

**Step 1.2.** Tags present:
- Reviewed-by: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
- Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
- Signed-off-by: Nicolás Antinori <nico.antinori.7@gmail.com>
- Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
  (IIO maintainer, applied the series)

No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. Absence of
Fixes: and Cc: stable is expected for this review and is not a negative
signal.

**Step 1.3.** Record: [No bug, crash, or corruption is described.]
[AM2320 is protocol-compatible with AM2315, so the driver should match
an `am2320` I2C id and `aosong,am2315` / `aosong,am2320` device-tree
compatibles, and publish the matching IIO name.] [No kernel version
range is named.] [Root cause is missing IDs, not a defect in the read
path.]

**Step 1.4.** Record: [Not a hidden bug fix. The subject and body are
hardware enablement: new I2C and OF IDs plus a name lookup so each chip
shows its own IIO name.]

## Phase 2: Diff analysis

**Step 2.1.** Record: [`drivers/iio/humidity/Kconfig` help text only;
`drivers/iio/humidity/am2315.c` about +34/−8 as stated on the v4
submission.] [Functions changed: `am2315_probe` only. New data:
`am2315_chip_info`, `am2315_of_match`, a second `i2c_device_id`.]
[Single-driver, contained ID addition.]

**Step 2.2.** Record:
- Kconfig: the `AM2315` prompt and help text list AM2320. The symbol,
  dependencies, and module name stay `am2315`.
- Probe, before: the IIO name is the constant `"am2315"`. After:
  `i2c_get_match_data()` supplies a chip name, and probe returns
  `-ENODATA` before any allocation if that pointer is missing. The
  existing id is given `&am2315_chip_info`, so an AM2315 still registers
  as `"am2315"`.
- Tables: I2C ids gain `am2320`; a new OF table matches `aosong,am2315`
  and `aosong,am2320` and is installed as `of_match_table`.
- Read, CRC, wake, and buffer paths are unchanged. This is probe and ID-
  table code, not an error-path cleanup of the measurement path.

**Step 2.3.** Record: [Device ID / compatible-chip enablement.] [AM2320
uses the existing AM2315 transfer and conversion code. The new struct
exists only so `indio_dev->name` is `"am2320"` for that id and stays
`"am2315"` for the old one.]

**Step 2.4.** Record: [Obviously correct for this tree.
`i2c_device_id.driver_data` is `kernel_ulong_t`, `i2c_get_match_data()`
falls back to that field, and `struct of_device_id` is available through
`linux/i2c.h` → `linux/of.h`. The same OF-table pattern already builds
in `hdc100x.c` with the same includes.] [Regression risk is low: the
measurement path is untouched, and the AM2315 name string does not
change. The new `-ENODATA` return happens only when match data is
missing, which the updated tables do not do for either id.]

## Phase 3: Git history

**Step 3.1.** Record: [The driver entered this tree in `366a3270c1c5c`
("iio: humidity: Add support for AM2315", 2016). Probe and the single
`am2315` id are still that design, with later mechanical updates
(`probe_new` → `probe`, designated id initializers in `f68afce8e8a74`).]
[The missing AM2320 id dates from the original driver, not from a recent
regression.]

**Step 3.2.** Record: [No Fixes: tag. Nothing to follow.]

**Step 3.3.** Record: [Recent history of `am2315.c` is treewide IIO
style and API churn, not a prerequisite series for this change.] [On the
mailing list this is patch 2/2. Patch 1/2 only adds `aosong,am2315` and
`aosong,am2320` to `trivial-devices.yaml`. That schema is not required
to compile or bind the driver. `git log --grep=am2320 --
drivers/iio/humidity` is empty.]

**Step 3.4.** Record: [No commits by Nicolás Antinori under
`drivers/iio/` in this tree. Jonathan Cameron applied it; Andy
Shevchenko and Marcelo Schmitt reviewed it.]

**Step 3.5.** Record: [`i2c_get_match_data()` has been in this tree
since `564d73c4d9201` (2023-06-09). `driver_data`, `of_match_table`, and
`struct of_device_id` are present. The driver patch does not depend on
another code commit.]

## Phase 4: Mailing list

**Step 4.1.** Record: [No commit SHA in this checkout, so `b4 dig -c`
could not be used. The v4 submission is
https://lists.openwall.net/linux-kernel/2026/08/20/1226 (Message-ID `e83
1d50c53b4c4c0fc0f201c6ef6bf90c0a15629.1786973355.git.nico.antinori.7@gma
il.com`). Cover letter: https://lists.openwall.net/linux-
kernel/2026/08/20/1216. Revisions: v1, v2, v3, v4. v3 introduced the OF
table and `chip_info` and returned `-EINVAL`; the applied v4 returns
`-ENODATA`. Jonathan Cameron applied v4 to the IIO testing branch
(https://lists.openwall.net/linux-kernel/2026/08/21/26) and it was
pulled for 7.4-rc1.] [No NAK in the v4 review mail that was fetched. The
author’s changelog says v4 fixed minor style comments from Andy
Shevchenko; Andy’s own mail was not fetched.] [No stable nomination in
the cover letter, the patch, or Jonathan’s apply reply.]

**Step 4.2.** Record: [v4 went to Jonathan Cameron and linux-iio, with
Andy Shevchenko, David Lechner, Nuno Sá, the DT maintainers, and
devicetree@vger.kernel.org copied. Marcelo Schmitt replied with
Reviewed-by: https://lists.openwall.net/linux-kernel/2026/08/18/55.
Krzysztof Kozlowski acked the binding patch.]

**Step 4.3.** Record: [No bug report, syzbot link, or user report. This
is new hardware matching, not a crash fix.]

**Step 4.4.** Record: [Series of two. The binding patch is two lines in
`trivial-devices.yaml`. This driver commit is enough for I2C and OF
binding at runtime.]

**Step 4.5.** Record: [No stable-list discussion showed up for this
subject. That is expected: it was not tagged for stable.]

## Phase 5: Code semantic analysis

**Step 5.1.** Record: [`am2315_probe` is modified. Added:
`am2315_chip_info`, `am2320_chip_info`, `am2315_of_match`.
`am2315_read_raw` and `am2315_trigger_handler` are not modified.]

**Step 5.2.** Record: [`am2315_probe` is the `i2c_driver.probe` hook,
reached from I2C core match (device tree, board info, or a privileged
`new_device` write). `am2315_read_raw` is the IIO `read_raw` callback.
`am2315_trigger_handler` runs from the triggered buffer. All three are
static to this file. No other driver calls them.]

**Step 5.3.** Record: [Probe calls `i2c_get_match_data`,
`devm_iio_device_alloc`, `devm_iio_triggered_buffer_setup`, and
`devm_iio_device_register`. The new failure return is before any of
those allocations.]

**Step 5.4.** Record: [A user with the sensor, or root instantiating
`am2320`, reaches probe. Unprivileged syscalls do not instantiate I2C
clients. After probe, humidity and temperature reads use the pre-
existing path.]

**Step 5.5.** Record: [Sibling humidity drivers in this tree
(`hdc100x.c` and others) already carry `of_device_id` tables and extra
I2C ids. `of_i2c_get_board_info()` sets the client type with
`of_alias_from_compatible()`, which strips the vendor prefix, so a node
`compatible = "aosong,am2320"` becomes an I2C client named `am2320` and
needs that id. An `aosong,am2315` node already aliases to `am2315` and
binds today.]

## Phase 6: This tree

**Step 6.1.** Record: [`git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`). `drivers/iio/humidity/am2315.c`
matches the pre-patch source: one id, `"am2315"` as the IIO name, no OF
table. `am2320` and `aosong,am2315` are absent. The driver has been
AM2315-only since 2016.]

**Step 6.2.** Record: [Clean apply. The id entry uses a designated
initializer, which matches `f68afce8e8a74`. `i2c_get_match_data()` and
`driver_data` exist. No conflicting local edit.]

**Step 6.3.** Record: [No earlier AM2320 fix or id in this tree (`git
log --grep=am2320 -- drivers/iio/humidity` is empty).]

## Phase 7: Subsystem

**Step 7.1.** Record: [IIO humidity, `drivers/iio/humidity/`.
Criticality: PERIPHERAL. Only users of this sensor are affected.]

**Step 7.2.** Record: [The file is still touched for treewide IIO
updates (latest in this tree: May 2026 designated initializers). The
protocol code itself is old and stable.]

## Phase 8: Impact and risk

**Step 8.1.** Record: [Driver-specific. `CONFIG_AM2315` already exists;
this does not add a new Kconfig symbol or a new driver.]

**Step 8.2.** Record: [Trigger is an AM2320 on the bus, described in
device tree or instantiated by name `am2320`. AM2315 devices keep the
same name and the same read path. Instantiation is not available to
unprivileged users.]

**Step 8.3.** Record: [Without the patch the AM2320 does not bind, so
the sensor is unusable. There is no oops, leak, or corruption in the
current code. Severity of the gap is hardware enablement, which stable
rules treat as a device ID.]

**Step 8.4.** Record: [Benefit: AM2320 boards on 7.3.y get the existing
driver without moving to 7.4. Risk: very low. The read path is
unchanged, the patch is far under the 100-line stable limit, and the
AM2315 IIO name stays `"am2315"`.] This tree’s
`Documentation/process/stable-kernel-rules.rst` allows a patch that
“just add[s] a device ID.”

## Phase 9: Synthesis

**Step 9.1.** For: I2C and OF IDs on a driver that has been here since
2016; protocol code unchanged; AM2315 behavior preserved; helpers
already in 7.3.6; reviewed by Andy Shevchenko and Marcelo Schmitt and
applied by Jonathan Cameron; small enough to apply cleanly. Against: it
is enablement rather than a crash fix, there is no Tested-by tag, and
the two-line binding document is a separate commit. Unresolved: whether
the author ran it on real AM2320 hardware. That does not change the ID-
table conclusion, because the new code does not alter the transfer that
the AM2315 path already uses.

**Step 9.2.** Stable checklist:
1. Obviously correct and tested? PASS for correctness (maintainer-
   applied, same transfer path). No Tested-by tag was found.
2. Fixes a real bug that affects users? PASS under the device-ID rule in
   this tree’s stable rules. It does not fix a crash.
3. Important issue? PASS as a device ID. It is not a security or
   corruption fix.
4. Small and contained? PASS (+34/−8, two files, probe and tables only).
5. No new features or APIs? PASS. No new syscall, sysfs attribute, or
   module parameter. The new IIO name is the device name for the new id.
6. Can apply to this tree? PASS.

**Step 9.3.** Record: [Device ID addition to an existing driver (I2C id
and OF compatible). The driver is already in this tree.]

**Step 9.4.** AM2320 support belongs on 7.3.6. Owners of that sensor get
the driver that is already shipped for the compatible AM2315, and
existing AM2315 users keep the same name and the same read path.

Verification:
- [Phase 1] Parsed the supplied message: Reviewed-by Marcelo Schmitt and
  Andy Shevchenko; SOB Nicolás Antinori and Jonathan Cameron. No Fixes,
  Reported-by, Tested-by, Link, or Cc: stable.
- [Phase 2] Compared the diff with `drivers/iio/humidity/am2315.c` and
  `Kconfig`: only probe, ID tables, and help text change;
  `am2315_read_data` is untouched.
- [Phase 2] Read `i2c_get_match_data()` in `drivers/i2c/i2c-core-
  base.c`: OF/ACPI match data first, then `id->driver_data`.
- [Phase 2] `include/linux/device-id/i2c.h` has `kernel_ulong_t
  driver_data`. `include/linux/device-id/of.h` has `struct
  of_device_id`. `linux/i2c.h` includes `linux/of.h`, which includes
  that header. `hdc100x.c` already uses an OF table with the same
  include set.
- [Phase 3] `git blame` on probe: original driver `366a3270c1c5c`
  (2016); current id line from `f68afce8e8a74`. `git log -S
  i2c_get_match_data -- drivers/i2c/i2c-core-base.c` → `564d73c4d9201`
  (2023-06-09), present here.
- [Phase 3] `git log --grep=am2320 -- drivers/iio/humidity` returned
  nothing. `git log --author=Antinori -- drivers/iio` returned nothing.
- [Phase 4] Fetched v4 patch, v4 cover letter, Marcelo Schmitt’s v3
  review, and Jonathan Cameron’s apply reply. v4 is the applied
  revision. No NAK and no Cc: stable in those messages. Andy
  Shevchenko’s own review mail was not fetched.
- [Phase 4] Binding patch is two compatible strings in `trivial-
  devices.yaml`. This tree’s yaml has `aosong,aht10`, `aosong,aht20`,
  and `aosong,dht20`, and not the AM2315/AM2320 strings.
- [Phase 5] `of_alias_from_compatible()` in `drivers/of/base.c` strips
  the vendor prefix. `of_i2c_get_board_info()` uses it for the I2C
  client type.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. AM2320 strings are absent. The
  7.4-rc1 char/misc pull lists this commit, so it landed after this
  tree.
- [Phase 8] Probe is only via `module_i2c_driver`. No unprivileged
  syscall path was found.
- UNVERIFIED: No Tested-by tag and no fetched statement that an AM2320
  board was used. `b4 dig` was not run because this checkout has no SHA
  for the commit. Lore keyword search returned 403.

**YES**

 drivers/iio/humidity/Kconfig  |  8 +++++---
 drivers/iio/humidity/am2315.c | 34 +++++++++++++++++++++++++++++-----
 2 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/humidity/Kconfig b/drivers/iio/humidity/Kconfig
index 54f11f000b6ff..13e267943f67a 100644
--- a/drivers/iio/humidity/Kconfig
+++ b/drivers/iio/humidity/Kconfig
@@ -5,13 +5,15 @@
 menu "Humidity sensors"
 
 config AM2315
-	tristate "Aosong AM2315 relative humidity and temperature sensor"
+	tristate "Aosong AM2315 and similar relative humidity and temperature sensor"
 	depends on I2C
 	select IIO_BUFFER
 	select IIO_TRIGGERED_BUFFER
 	help
-	  If you say yes here you get support for the Aosong AM2315
-	  relative humidity and ambient temperature sensor.
+	  If you say yes here you get support for the Aosong relative
+	  humidity and ambient temperature sensors:
+	  - AM2315
+	  - AM2320
 
 	  This driver can also be built as a module. If so, the module will
 	  be called am2315.
diff --git a/drivers/iio/humidity/am2315.c b/drivers/iio/humidity/am2315.c
index 31c4f52a01087..8cf7e4e176a97 100644
--- a/drivers/iio/humidity/am2315.c
+++ b/drivers/iio/humidity/am2315.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Aosong AM2315 relative humidity and temperature
+ * Aosong AM2315 and similar relative humidity and temperature
  *
  * Copyright (c) 2016, Intel Corporation.
  *
@@ -27,7 +27,17 @@
 #define AM2315_TEMP_OFFSET			4
 #define AM2315_ALL_CHANNEL_MASK			GENMASK(1, 0)
 
-#define AM2315_DRIVER_NAME			"am2315"
+struct am2315_chip_info {
+	const char *name;
+};
+
+static const struct am2315_chip_info am2315_chip_info = {
+	.name = "am2315",
+};
+
+static const struct am2315_chip_info am2320_chip_info = {
+	.name = "am2320",
+};
 
 struct am2315_data {
 	struct i2c_client *client;
@@ -228,9 +238,14 @@ static const struct iio_info am2315_info = {
 static int am2315_probe(struct i2c_client *client)
 {
 	int ret;
+	const struct am2315_chip_info *chip_info;
 	struct iio_dev *indio_dev;
 	struct am2315_data *data;
 
+	chip_info = i2c_get_match_data(client);
+	if (!chip_info)
+		return -ENODATA;
+
 	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
 	if (!indio_dev)
 		return -ENOMEM;
@@ -241,7 +256,7 @@ static int am2315_probe(struct i2c_client *client)
 	mutex_init(&data->lock);
 
 	indio_dev->info = &am2315_info;
-	indio_dev->name = AM2315_DRIVER_NAME;
+	indio_dev->name = chip_info->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = am2315_channels;
 	indio_dev->num_channels = ARRAY_SIZE(am2315_channels);
@@ -257,8 +272,16 @@ static int am2315_probe(struct i2c_client *client)
 	return devm_iio_device_register(&client->dev, indio_dev);
 }
 
+static const struct of_device_id am2315_of_match[] = {
+	{ .compatible = "aosong,am2315", .data = &am2315_chip_info },
+	{ .compatible = "aosong,am2320", .data = &am2320_chip_info },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, am2315_of_match);
+
 static const struct i2c_device_id am2315_i2c_id[] = {
-	{ .name = "am2315" },
+	{ .name = "am2315", .driver_data = (kernel_ulong_t)&am2315_chip_info },
+	{ .name = "am2320", .driver_data = (kernel_ulong_t)&am2320_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, am2315_i2c_id);
@@ -266,6 +289,7 @@ MODULE_DEVICE_TABLE(i2c, am2315_i2c_id);
 static struct i2c_driver am2315_driver = {
 	.driver = {
 		.name = "am2315",
+		.of_match_table = am2315_of_match,
 	},
 	.probe =        am2315_probe,
 	.id_table =         am2315_i2c_id,
@@ -274,5 +298,5 @@ static struct i2c_driver am2315_driver = {
 module_i2c_driver(am2315_driver);
 
 MODULE_AUTHOR("Tiberiu Breana <tiberiu.a.breana@intel.com>");
-MODULE_DESCRIPTION("Aosong AM2315 relative humidity and temperature");
+MODULE_DESCRIPTION("Aosong AM2315 and similar relative humidity and temperature");
 MODULE_LICENSE("GPL v2");
-- 
2.53.0

