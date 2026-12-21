Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875339;
	b=xNST1sxeSiCR2T1N5Dlr68TqC9UyhrHWq1UY8rb/Vh9JhYC3BF3hRPGyFqg5YCh9g0kV
	 lHuH/DTSgS2Rp5vJOTYm+N8RRosko2nP0xWUbOFs2V0tzgIO48YU/A99WPBdBFVNOTbRc
	 9PnzzgdMZEMV69WzDP4zYhtl97DdxuzRT/0KS71thckzIvMp6PeJB78rLVpDPzw94Ui4W
	 GYidDEtC/6juqMxVXBLJaO9S928Nu4zn4lLalhANIqM+J+ND8iOyDhR8Ep5P1EgtGmJG1
	 BGNCXDTkMhxaXwwKnGVoFemDRWyJoHMJ7fPFN2UqHZKUX0X6ufsY8Ir9Z3FyYOlfARg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=j8ObsnNIpsiGykibffeqecWWakRGomUl3wQm0iASaT4=;
	b=KNraLPTPm/esMKptti3AaJKQEl5E/11XLSaSdhrfgLOhBncvHlzQrvnvjsuYXaun45Ra
	 ubLnGyo4wVBEU5bUuXVkdbd6VVCwGCsQvpgITy8ZOt9NAoCZkUATfKEXQnbF0ke/duRbz
	 JdKoJ7FxcErFS4xGQsWMUx4Zr6BztjuRBeyVmS9Zq9Q9XMjjl3vFt9EZeKoXmkxYykpzm
	 71flLVzCWK/SF1J4tKQfpkP92CjOjJ0PwQOa+SQ3wPsOs3WHhe6Wrpf1gLvXFDSBZ6BhM
	 EpN2gkDSYEflkbh5tOHvmb6T5f8I/D4+RwhNT4sX8O7aWLlIee8ZM9DRLt5wg4MhSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dojs8Muq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A5360D741A;
	Mon, 21 Dec 2026 17:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dojs8Muq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F131F000DA;
	Mon, 21 Dec 2026 17:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875339;
	bh=j8ObsnNIpsiGykibffeqecWWakRGomUl3wQm0iASaT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dojs8MuqJxugi2DE0IGX/ovGP7XYE25SGBr1V4iqbMsezo6bOASwDJLqU/02NuhEE
	 OboXvVqFvdTr5dPaUR6isKyzSvB5jcJ2lGFbfVsf0V9qpQqIdacEeESVCLLCqocW9t
	 PXkSRx3iv8e8fvxtgIR8RcyQO8Zx8259H7xu1dk/MhfxkjFRzrFEi97UHnNXOJX+M3
	 VYcxoXx61khq1ocx8AWf9UgqoYcouXw6dq+jcsoCbKDHiWfXmtXeUrPgU7JpN3nMe8
	 bMq5MWojdADRyRNk97kfPsVB+esRao37YDrMy0BJjnIC5ZY3p22pRV3+GIezdAOqRY
	 NzJMKk40byH6g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "D. Manresa" <dmanresa@gmail.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Jakob Berg Jespersen <dev@berg.pm>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	djrscally@gmail.com,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] platform/x86: int3472: map the ov7251 power enable GPIO to "vdda"
Date: Mon, 21 Dec 2026 12:08:01 -0500
Message-ID: <20261221171316.1184659-1166-sashal@kernel.org>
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

From: "D. Manresa" <dmanresa@gmail.com>

[ Upstream commit 59cab094b8b50d7d4483bb04143294e1fb66aacc ]

On IPU6 designs carrying an OV7251 IR sensor (ACPI HID INT347E) the INT3472
describes the sensor's single gated rail as a power-enable GPIO, which the
driver registers as a regulator with con_id "avdd". The ov7251 driver and its
DT bindings name the sensor supplies vdda, vddd and vdddo, so the lookup finds
nothing, the rail is never enabled, and probe fails on the first I2C access:

  int3472-discrete INT3472:02: avdd  \_SB.GPI0 pin 131 active-high
  ov7251 i2c-INT347E:00: supply vdda not found, using dummy regulator
  ov7251 i2c-INT347E:00: probe with driver ov7251 failed with error -121

Map the power-enable GPIO to con_id "vdda" for INT347E, the same way the
existing entries map it to "vdd" for the mt9m114 and to "vana" for the imx471.
The sensor's other two supplies keep falling back to the dummy regulator,
which is correct here: the firmware gates a single rail.

The table already has an INT347E entry mapping the reset GPIO to "enable",
added when the ov7251 was brought up on these machines; this is the same class
of firmware-vs-binding name mismatch for the remaining pin.

Tested on a Microsoft Surface Pro 7+ (Tiger Lake, IPU6): with this change the
IR sensor probes, the illuminator strobes, and the camera streams 640x480 at
30 fps through libcamera. The same failure was reproduced independently on a
second Pro 7+ running stock firmware and a distro kernel, with no out-of-tree
code, in [1].

Developed with the assistance of an AI tool (Claude) and verified on hardware.

Link: https://github.com/linux-surface/linux-surface/issues/1702 [1]
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: D. Manresa <dmanresa@gmail.com>
Tested-by: Jakob Berg Jespersen <dev@berg.pm>   # Surface Pro 7+, probe/power-on
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The OV7251 power-rail name mismatch is present in this 7.3.6 tree, and
the mapping change applies cleanly here. It should be backported.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [platform/x86: int3472] [map] [Register the INT347E / OV7251
power-enable GPIO under the supply name `vdda` instead of the default
`avdd`.]

**Step 1.2**
Record:
- Fixes: absent (expected for this review)
- Reported-by: absent; the report is the Link and the independent
  Tested-by
- Tested-by: Jakob Berg Jespersen <dev@berg.pm> (Surface Pro 7+,
  probe/power-on)
- Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
  (platform/x86 maintainer)
- Acked-by: absent
- Link: https://github.com/linux-surface/linux-surface/issues/1702
- Cc: stable: absent (not a negative signal)
- Signed-off-by: D. Manresa <dmanresa@gmail.com>; Sakari Ailus
  <sakari.ailus@linux.intel.com>
- Pattern: maintainer review, second-machine test, public bug tracker.
  No syzbot tag.

**Step 1.3**
Record: On IPU6 machines with an OV7251 IR sensor (ACPI HID `INT347E`),
INT3472 exposes the sensor’s single gated rail as a power-enable GPIO
and registers it as regulator `avdd`. `ov7251` and its DT binding look
up `vdda`, `vddd`, and `vdddo`. The lookup misses, the GPIO stays off,
and the first I2C write fails:

```
int3472-discrete INT3472:02: avdd  \_SB.GPI0 pin 131 active-high
ov7251 i2c-INT347E:00: supply vdda not found, using dummy regulator
ov7251 i2c-INT347E:00: probe with driver ov7251 failed with error -121
```

`-121` is `EREMOTEIO`. The author reports that on a Surface Pro 7+ the
IR sensor then probes, the illuminator strobes, and libcamera streams
640x480 at 30 fps. `vddd` and `vdddo` staying on the dummy regulator is
intentional: firmware gates one rail. Root cause is a firmware-versus-
binding supply name mismatch, the same class as the existing `enable` /
`vdd` / `vana` map entries.

**Step 1.4**
Record: This is a hardware quirk, not a disguised cleanup. The verb is
“map”, and the body describes a concrete probe failure on shipping
hardware.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/platform/x86/intel/int3472/discrete.c`. About
+12 lines. Adds `power_enable_hids_vdda[]` (`"INT347E"`) and one
`int3472_gpio_map` entry. Scope: single-file quirk-table addition.

**Step 2.2**
Record:
- New HID array: `INT347E` is listed for the `vdda` supply name.
- New map entry: GPIO type `INT3472_GPIO_TYPE_POWER_ENABLE` stays a
  power-enable GPIO, `con_id` becomes `"vdda"`, enable time stays
  `GPIO_REGULATOR_ENABLE_TIME` (2 ms, the same default the fallback path
  already uses).
- The existing `INT347E` entry still maps reset to `"enable"`. Matching
  is type plus HID, so the two entries select different pins.
- Unmatched power-enable pins still fall through to `con_id = "avdd"`.

**Step 2.3**
Record: Hardware workaround / logic fix.
`skl_int3472_register_regulator()` uses `con_id` as the regulator supply
name (`supply_name`, plus an upper-case alias) bound to the sensor
device. `ov7251_probe()` calls `devm_regulator_get(dev, "vdda")`. With
the rail registered as `avdd`, that get returns the dummy regulator,
`regulator_enable()` does not toggle the GPIO, and
`ov7251_set_power_on()` fails the first I2C access. `"vdda"` is 4
characters; `GPIO_SUPPLY_NAME_LENGTH` is 6, so the existing length check
accepts it. DT binding
`Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml` names the
supplies `vdda`, `vddd`, and `vdddo`.

**Step 2.4**
Record: Obviously correct and minimal. It copies the existing `vana` /
`vdd` entries. Polarity stays the default active-high. Enable time is
unchanged from the fallback. Only `INT347E` power-enable pins change
name. Regression risk is low: in-tree, `INT347E` is the OV7251 ACPI id
(`ov7251_acpi_match`, IPU bridge comment “Omnivision OV7251”), and that
driver never requests `avdd`. The TPS68470 board data for
`i2c-INT347E:00` already uses `vdda` / `vddd` / `vdddo`.

## Phase 3: Git history

**Step 3.1**
Record: The wrong name is the default in
`int3472_get_con_id_and_polarity()`:

```259:262:drivers/platform/x86/intel/int3472/discrete.c
        case INT3472_GPIO_TYPE_POWER_ENABLE:
                *con_id = "avdd";
                *gpio_flags = GPIO_ACTIVE_HIGH;
                break;
```

`git blame` attributes `"avdd"` to `033234bdc6cfb` (“platform/x86:
int3472: Make regulator supply name configurable”, Hans de Goede,
2025-04-17). The INT347E reset-to-`enable` entry came from
`569617dbbd062` (2025-02-11). Both are ancestors of HEAD. OV7251 ACPI
enumeration is `6766cff6154e7` (2022-05-17), also an ancestor. The HID-
array map shape this patch extends is `edd0dd59aca03` (2026-07-30), also
an ancestor.

**Step 3.2**
Record: No Fixes: tag. The mismatch is the default `avdd` name plus the
OV7251 binding, not a single later regression. Nothing to follow.

**Step 3.3**
Record: Recent history of this file in this tree is handshake delay and
a warning fix (`aa6c2e1ab3b4a`, `18be38d3ac80c`), then the multi-HID
refactor and the IMX471 `vana` entry (`f8ae10fe4b81e`). `git log
--grep=vdda -- drivers/platform/x86/intel/int3472/` is empty. The commit
is standalone. It does not depend on the separate OV5693 or OV8865
Surface patches discussed in the bug tracker.

**Step 3.4**
Record: D. Manresa has no other commits under
`drivers/platform/x86/intel/int3472/` in this tree. The patch was
reviewed by Hans de Goede and signed off by Sakari Ailus. The same
file’s existing quirk entries are from those maintainers and from Kate
Hsuan (`vana`).

**Step 3.5**
Record: The diff uses only symbols already in this file:
`INT3472_GPIO_TYPE_POWER_ENABLE`, `GPIO_REGULATOR_ENABLE_TIME`,
`int3472_gpio_map`, `int3472_gpio_map_hids_match()`. `git apply --check`
of the provided diff against this tree exits 0. The public v2 email was
written against a tree that also had a `dvdd` / 45 ms map entry in the
context; that neighbor is not required by the change, and the committed
diff matches this checkout’s table (enable entry, then vana entry).

## Phase 4: Mailing list and external reports

**Step 4.1**
Record: The commit object is not in this checkout, so `b4 dig -c <sha>`
could not be run. The thread was recovered from the Message-ID
`<20260831102306.36610-1-dmanresa@gmail.com>` (31 Aug 2026):

- https://lists.openwall.net/linux-kernel/2026/08/31/1122
- lore search: https://lore.kernel.org/all/?q=map+the+ov7251+power+enabl
  e+GPIO+to+vdda

v1 never reached the lists (mail tooling dropped Cc). v2 has no code
changes; Hans had already given Reviewed-by and asked for `platform-
driver-x86` on Cc. No NAK. No later revision turned up in the lore
search. No reviewer asked for `Cc: stable`.

**Step 4.2**
Record: To: Daniel Scally (INT3472 author), Sakari Ailus, Hans de Goede,
Ilpo Järvinen. Cc: platform-driver-x86, linux-media, linux-kernel, Jakob
Berg Jespersen. The platform and camera maintainers were on the
submission.

**Step 4.3**
Record: GitHub issue linux-surface/linux-surface#1702 is an open Surface
Pro 7+ camera report (several users, 2025–2026). On 28 Aug 2026 luqqas96
posted a stock-kernel log from a second Pro 7+, with no out-of-tree
code:

```
int3472-discrete INT3472:02: avdd \_SB.GPI0 pin 131 active-high
ov7251 i2c-INT347E:00: supply vdda not found, using dummy regulator
ov7251 i2c-INT347E:00: probe with driver ov7251 failed with error -121
```

Jakob Berg Jespersen’s reply (31 Aug 2026) tested this patch alone on
v7.3-rc1, taint 0. Before: the same `-121` on `ov7251_write_reg`. After:
`OV7251 revision 7 (1F) detected at address 0x60`, with `vddd` and
`vdddo` still dummy. He did not get a libcamera stream on that machine
because in-tree ov7251 exposes `V4L2_CID_GAIN` and libcamera 0.7.1
requires `V4L2_CID_ANALOGUE_GAIN` (`0x009e0903`); that is a separate
control-id mismatch, not a failure of this regulator rename. The author
reports streaming and illuminator strobe on their Pro 7+.

**Step 4.4**
Record: Single patch, not part of a numbered series. The bug tracker
also discusses OV5693 binning and OV8865 `dvdd`/`pwr1` fixes. Those are
different sensors and are not prerequisites of this diff.

**Step 4.5**
Record: A stable-list search for this subject did not return this patch.
No discussion found that it was rejected for stable.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: No function bodies change. Data added for `int3472_gpio_map[]`,
consumed by `int3472_get_con_id_and_polarity()`.

**Step 5.2**
Record: `int3472_get_con_id_and_polarity()` is static and has one
caller, `skl_int3472_handle_gpio_resources()` (line 349), the ACPI
`_CRS` callback. That runs from `int3472_discrete_parse_crs()`, called
by `skl_int3472_discrete_probe()` and by
`drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c`. Probe
context, ACPI device `INT3472`. The new entry matches only when the
sensor HID is `INT347E` and the GPIO type is power-enable.

**Step 5.3**
Record: On a match, the con_id is stored and later
`skl_int3472_register_regulator()` builds `regulator_consumer_supply`
entries for the sensor device name. `ov7251_probe()` then
`devm_regulator_get("vdda")`, and `ov7251_set_power_on()` →
`ov7251_regulators_enable()` enables io, analog (`vdda`), then core
before the enable GPIO and the first register write.

**Step 5.4**
Record: Reachable whenever a discrete INT3472 with an INT347E sensor is
enumerated (boot / module load on that hardware). Not a syscall-
triggered security bug. Users of that laptop hit it on every boot: the
IR camera never binds.

**Step 5.5**
Record: The same table already special-cases `INT33F0` → `vdd`,
`INT347E` reset → `enable`, and `SONY471A`/`TBE20A0` → `vana`. This is
the missing power-enable row for the HID that already has the reset row.
No other `INT347E` power-enable mapping exists in `discrete.c` (`git
grep vdda` on that file is empty).

## Phase 6: This tree

**Step 6.1**
Record: Local tree is `v7.3.6` (`Makefile` `VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`, `git describe HEAD` = `v7.3.6`). The buggy default `avdd`
path, the `int3472_gpio_map` HID arrays, OV7251’s `vdda` request, and
ACPI id `INT347E` are all present. `power_enable_hids_vdda` is absent.
The bug has been present in this series since the configurable supply
name and the OV7251 driver landed; both predate 7.3 (tagged 2026-10-18).
Jakob’s confirmation was on v7.3-rc1.

**Step 6.2**
Record: Clean apply. `git apply --check` of the provided diff exited 0.
No rework needed on this checkout.

**Step 6.3**
Record: No earlier `vdda` fix in this file. The related commits that are
present are the reset-name quirk (`569617dbbd062`) and the IMX471 `vana`
quirk (`f8ae10fe4b81e`). They do not cover the OV7251 power rail.

## Phase 7: Subsystem context

**Step 7.1**
Record: `drivers/platform/x86` Intel camera power controller (INT3472
discrete GPIOs), consumed by `drivers/media/i2c/ov7251.c`. Criticality:
IMPORTANT for IPU6 / Surface-class laptops, peripheral for everyone
else. Config: `CONFIG_INTEL_SKL_INT3472` (ACPI, clk, I2C, GPIOLIB, LEDS,
regulator).

**Step 7.2**
Record: The file is still actively maintained in 7.3.y (handshake delay
and a warning fix landed after v7.3). The quirk table is the established
place for these name mismatches.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver- and platform-specific. Affected users are machines whose
OV7251 is powered by a discrete INT3472 power-enable GPIO, confirmed on
Microsoft Surface Pro 7+ (Tiger Lake, IPU6). Other sensors keep their
existing map rows.

**Step 8.2**
Record: Trigger is probe of that ACPI device, every boot, with stock
firmware. An unprivileged user does not need to do anything; the camera
simply never appears. Not a privilege-escalation bug.

**Step 8.3**
Record: Failure mode is a dead IR camera: dummy regulator, rail never
enabled, probe returns `-EREMOTEIO`. The kernel does not oops. Severity
for those users is HIGH (device does not work). It is not a panic,
deadlock, or data corruption.

**Step 8.4**
Record: Benefit is high for the affected laptops (already-supported
sensor starts probing and can be powered). Risk is very low: a 12-line
table addition, same enable time as today, no API or lock change, and
`git apply --check` succeeds. The second tester’s remaining libcamera
failure is a separate control-id issue and is not introduced by this
rename.

## Phase 9: Synthesis

**Step 9.1**
For: real probe failure, reproduced on two Surface Pro 7+ machines, one
of them on v7.3-rc1 with this patch as the only change; same mechanism
as quirks already in this tree; reviewed by Hans de Goede; signed off by
Sakari Ailus; tiny diff; applies cleanly; supply name matches the in-
tree ov7251 driver, its DT binding, and the TPS68470 INT347E board data.
Against: not a crash or security fix; streaming beyond probe was fully
confirmed by the author and only partially by the second tester; affects
one sensor HID.
Unresolved: `b4 dig -c` could not be run without a commit object in this
repo. The public v2 thread and the applied diff were compared directly.
No stable-list rejection was found.

**Step 9.2**
1. Obviously correct and tested? PASS. Table entry mirrors existing
   rows; two machines; v7.3-rc1 test shows the chip ID after the change.
2. Fixes a real bug that affects users? PASS. Probe `-121` on stock
   firmware, documented in the commit and in issue 1702.
3. Important issue? PASS as a hardware quirk that makes an existing
   camera probe. Severity is device-dead, not a kernel crash.
4. Small and contained? PASS. One file, about 12 lines, one HID and one
   GPIO type.
5. No new features or APIs? PASS. Renames an existing GPIO regulator’s
   consumer id. No new driver, sysfs, or module parameter.
6. Can apply to this tree? PASS. `git apply --check` exited 0; every
   symbol it uses is already here.

**Step 9.3**
Record: Hardware quirk / workaround. Same class as the USB/PCI/codec
quirk exceptions: a device-specific table row so firmware’s pin name
matches what the existing driver already requests.

**Step 9.4**
This 7.3.6 tree already binds OV7251 as `INT347E` and already remaps
that sensor’s reset GPIO to `enable`, then registers the power pin as
`avdd`. The sensor driver asks for `vdda`, the rail stays off, and probe
fails with `-EREMOTEIO`. The patch adds the missing map row, was tested
on v7.3-rc1, and applies without edits. Stable users of these laptops
get a working probe path; other machines do not change behavior.

Verification:
- [Phase 1] Parsed subject and tags from the provided message: Reviewed-
  by Hans de Goede, Tested-by Jakob Berg Jespersen, Link to linux-
  surface issue 1702, SOB D. Manresa and Sakari Ailus. No Fixes: and no
  Cc: stable.
- [Phase 1] Body symptom matched later to errno 121 = `EREMOTEIO`.
- [Phase 2] Diff is +12 lines in `discrete.c`:
  `power_enable_hids_vdda[]` and one map entry (`POWER_ENABLE` → `con_id
  "vdda"`, `GPIO_REGULATOR_ENABLE_TIME`).
- [Phase 2] Read `int3472_get_con_id_and_polarity()` fallback: power-
  enable default is `"avdd"` at lines 259–261.
- [Phase 2] Read `skl_int3472_register_regulator()`: `supply_name` is
  the consumer supply bound to `int3472->sensor_name`.
- [Phase 2] Read `ov7251_probe()` lines 1665–1687: `devm_regulator_get`
  for `vdddo`, `vddd`, `vdda`; enable GPIO name is `enable`.
- [Phase 2] Read `ov7251_regulators_enable()` / `ov7251_set_power_on()`:
  analog regulator is enabled before the first I2C write.
- [Phase 2] DT binding `ovti,ov7251.yaml` lists `vdda-supply`, `vddd-
  supply`, `vdddo-supply`.
- [Phase 2] `GPIO_REGULATOR_ENABLE_TIME` is `2 * USEC_PER_MSEC`;
  `GPIO_SUPPLY_NAME_LENGTH` is 6
  (`include/linux/platform_data/x86/int3472.h`).
- [Phase 3] `git blame` on the map and the `avdd` case: `033234bdc6cfb`,
  `569617dbbd062`, `edd0dd59aca03`, `f8ae10fe4b81e`. `git merge-base
  --is-ancestor` of those commits against HEAD succeeded.
- [Phase 3] `git log --grep=vdda -- drivers/platform/x86/intel/int3472/`
  returned nothing. `git grep vdda` in `discrete.c` is empty.
- [Phase 3] `git apply --check` of the provided diff: exit 0.
- [Phase 4] Openwall copy of v2 (`Message-ID
  <20260831102306.36610-1-dmanresa@gmail.com>`): v1 dropped, v2 no code
  change, Reviewed-by already collected.
- [Phase 4] Jakob’s reply on v7.3-rc1: probe `-121` before, chip
  revision `7 (1F)` after; libcamera still blocked on
  `V4L2_CID_ANALOGUE_GAIN`.
- [Phase 4] GitHub issue 1702: independent stock-kernel log of the same
  `avdd` / dummy `vdda` / `-121` sequence on a second Pro 7+.
- [Phase 4] lore query listed the v2 thread and the test reply; no NAK
  and no newer patch revision. Stable-list search did not find this
  patch.
- [Phase 4] UNVERIFIED via `b4 dig`: commit SHA is not in this checkout,
  so `b4 dig -c` was not run. Thread content was taken from the public
  archives above.
- [Phase 5] Only caller of `int3472_get_con_id_and_polarity` is
  `skl_int3472_handle_gpio_resources` (line 349).
  `int3472_discrete_parse_crs` is called from
  `skl_int3472_discrete_probe` (line 538) and from the atomisp CSI-2
  bridge.
- [Phase 5] `ov7251_acpi_match` is `{ "INT347E" }`. IPU bridge labels
  `INT347E` as OV7251. TPS68470 board data already supplies `vdda` to
  `i2c-INT347E:00`. `discrete_quirks.c` `avdd_second_sensor` is Lenovo
  Miix 510 / OVTI2680 only.
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`. `v7.3` tag
  date 2026-10-18, `v7.3.6` 2026-11-23. Bug code is in this tree; the
  fix is not.
- [Phase 8] Failure mode verified in code and in two hardware logs:
  dummy regulator, I2C `-EREMOTEIO`, probe failure. No oops path
  identified.

**YES**

 drivers/platform/x86/intel/int3472/discrete.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/platform/x86/intel/int3472/discrete.c b/drivers/platform/x86/intel/int3472/discrete.c
index 6bc0ab3e8d1f4..ac146397d1497 100644
--- a/drivers/platform/x86/intel/int3472/discrete.c
+++ b/drivers/platform/x86/intel/int3472/discrete.c
@@ -144,6 +144,11 @@ static const char * const power_enable_hids_enable[] = {
 	NULL
 };
 
+static const char * const power_enable_hids_vdda[] = {
+	"INT347E", /* ov7251 */
+	NULL
+};
+
 /**
  * struct int3472_gpio_map - Map GPIOs to whatever is expected by the
  * sensor driver (as in DT bindings)
@@ -179,6 +184,13 @@ static const struct int3472_gpio_map int3472_gpio_map[] = {
 		.type_to = INT3472_GPIO_TYPE_RESET,
 		.con_id = "enable",
 	},
+	{	/* Sensors which expect "vdda" as con_id for power enable */
+		.hids = power_enable_hids_vdda,
+		.type_from = INT3472_GPIO_TYPE_POWER_ENABLE,
+		.type_to = INT3472_GPIO_TYPE_POWER_ENABLE,
+		.con_id = "vdda",
+		.enable_time_us = GPIO_REGULATOR_ENABLE_TIME,
+	},
 	{	/* Sensors which expect "vana" as con_id for power enable */
 		.hids = power_enable_hids_vana,
 		.type_from = INT3472_GPIO_TYPE_POWER_ENABLE,
-- 
2.53.0

