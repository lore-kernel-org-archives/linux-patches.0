Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874932;
	b=OjiSvI6RTRbfB1IsUOqIj9f3mDQOHJdWZz0QqQD0me8nkVTgJvwPTFrnnBDyKjrtKQ5l
	 PeIEp9AobvSkz18kuUntBvSU6yA3wl1hRff4E4IMQIM/i7ULKbSlcuulq+W2RgFeM+9XG
	 bE4nrO0HywsIzvseoYEbMtuoenSaCRd/ruR97jkA9VF5G9+p9FVIWlPkGs/mR7pjrGWXt
	 WSzbpU6O6Q31QO8y0Jx09xVzHN6Vjm5qPAfdlBTatR+NrycYJTWHzdmG8AyxgzB4yYLs6
	 as7ASJwn6w2leNhBat4J4VFUeTFld2i2vGmjfh/PrLEiozmlcqqzQEToVj8pQkZo4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=V4qHduf1qUBD6bVgbRhlFciQUN+927IZuNlCMVMkpLE=;
	b=iCMxNqdOwP4sn6xS0FXdyl6Fc0zyUEoM7m+47juNa95tBOOA9VawEK3EfMIwA+KnmK+S
	 hlVhJsBq8mcpJED2c0Msg0cwNpxSfAC9IUQfU9nrfm8YTzG1DrSoNd/+GyZOBJqW47I28
	 p+VPvVOXX/U0itxaVEsFxWxXMYT5ddayYnAiic1nR0Axq0o+hF102+ASJq2ZNveodAywb
	 rZOA25uFd9A1vxQfbVmR9lBDcD/eEOSZYwUsmARLb+e061ex8JcgbPftR5U+00sKmdBIA
	 kdyEQjkWSCL93nPRO1bq6DcXkfLiCUJMTknFMf1w9lJu4UGrRYU9up1EWekN8oT0z/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=finoR4Rm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDCF60730CB;
	Mon, 21 Dec 2026 17:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=finoR4Rm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB22A1F000DA;
	Mon, 21 Dec 2026 17:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874932;
	bh=V4qHduf1qUBD6bVgbRhlFciQUN+927IZuNlCMVMkpLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=finoR4RmqR0seONhOV8QzSW0eGVZrh13wdhvVvlvE6CdnZJxqW8Edj4iyaXWl25qO
	 0h4r4RBnzFGR6p8linKWTxzp5JkaLzlFBe9NjgxMgrVpNhsLd3Iy7Qsz3ZToARwFbd
	 a3dz66B0fygsOfpdp1KdLRyC2qZ7lx5ANseZmZElD9d4g9v75uoTGsmXRZ3Vg+80tN
	 PiK0ZvtPFbPuCpYDq7EQkGzWljapJXpyi4OyW4XCu22B7gpKA7BI9OhqPiCVVOlFZT
	 hBYgG6Qq6ghH8DLMySuo5IiTwJdMPYBFm0gEguCa2ZUDSiHiilzBuo00ZWaVF61/GB
	 yasCfwAHSQtKA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Steve Kaznak <skaznak@protonmail.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] media: ipu-bridge: Add OV01A1B sensor config
Date: Mon, 21 Dec 2026 12:04:20 -0500
Message-ID: <20261221171316.1184659-945-sashal@kernel.org>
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

From: Steve Kaznak <skaznak@protonmail.com>

[ Upstream commit df36316fdd9753799304395b69fc70ddbb45e1a9 ]

Add the Omnivision OV01A1B (ACPI HID OVTI01AB) to the
ipu_supported_sensors[] table, with the same single 400 MHz link
frequency as the OV01A10 and OV01A1S entries it shares a comment with.

The sensor is the IR camera in the Dell XPS 13 Plus 9320, behind an
Intel Vision Sensing Controller (IVSC). Commit 36eab90d3f4f ("media:
i2c: ov01a10: Add ov01a1b support") added driver support for it, but
without a bridge entry no fwnode graph endpoint is created, so the
driver never binds and the camera is not enumerated.

Tested on an XPS 13 Plus 9320: the sensor binds and streams 1296x816
Y10 at 30 fps.

Signed-off-by: Steve Kaznak <skaznak@protonmail.com>
Reviewed-by: Mehdi Djait <mehdi.djait@linux.intel.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `df36316fdd97` to the checked-out v7.3.6 tree.** Its
`ov01a10` driver already recognizes `OVTI01AB` and supports the required
400 MHz link frequency. The IPU bridge omits that ID, so the Dell XPS 13
Plus 9320 IR sensor waits for an endpoint the bridge never creates. The
upstream patch applies unchanged and the patched bridge object compiles
against this checkout. The author also verified capture on the affected
laptop. [Local bridge table](/home/sasha/linux-
cve/drivers/media/pci/intel/ipu-bridge.c:78) · [Local sensor probe
check](/home/sasha/linux-cve/drivers/media/i2c/ov01a10.c:943) ·
[Hardware test](https://lore.kernel.org/linux-
media/20260815022320.728925-1-skaznak@protonmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `media: ipu-bridge`. Action `Add`. The change supplies
the bridge configuration for the OV01A1B IR sensor. |
| 1.2 | `Signed-off-by: Steve Kaznak <skaznak@protonmail.com>` ·
`Reviewed-by: Mehdi Djait <mehdi.djait@linux.intel.com>` · `Reviewed-by:
Hans de Goede <johannes.goede@oss.qualcomm.com>` · `Signed-off-by:
Sakari Ailus <sakari.ailus@linux.intel.com>`. These are the four
trailers. The hardware test is in the body. |
| 1.3 | The author identifies the missing firmware-node graph endpoint
as the reason the sensor fails to bind. He names driver-support commit
`36eab90d3f4f` and reports **1296×816 Y10 at 30 fps** after the change.
The message gives no affected kernel version.
[Submission](https://lore.kernel.org/linux-
media/20260815022320.728925-1-skaznak@protonmail.com/) |
| 1.4 | “Add” describes a functional fix. The sensor already has a
matching driver, but users lose the entire IR camera on the reported
system. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/media/pci/intel/ipu-bridge.c`, **+2/−1**, one
hunk in `ipu_supported_sensors[]`. No function changes. |
| 2.2 | The hunk updates the family comment and inserts
`IPU_SENSOR_CONFIG("OVTI01AB", 1, 400000000)` between `OVTI01A0` and
`OVTI01AS`. During initialization, the bridge can now match this HID and
publish its single link frequency. |
| 2.3 | Hardware enumeration omission. On a system relying on the
bridge, skipping the HID leaves the sensor without an endpoint.
`ov01a10_check_hwcfg()` then returns `-EPROBE_DEFER` before V4L2 sensor
registration. [Probe check](/home/sasha/linux-
cve/drivers/media/i2c/ov01a10.c:943) · [Registration](/home/sasha/linux-
cve/drivers/media/i2c/ov01a10.c:1061) |
| 2.4 | The ID matches the local driver’s OV01A1B configuration, and 400
MHz is the sole entry in its frequency menu. The patch uses the existing
initializer and preserves HID ordering. Regression risk is low and
concentrated on systems exposing the added ID. [ACPI
match](/home/sasha/linux-cve/drivers/media/i2c/ov01a10.c:1105) ·
[Frequency menu](/home/sasha/linux-cve/drivers/media/i2c/ov01a10.c:213)
|

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the adjacent bridge rows to `6fca71fac4c8` and
`440de616e76e`. The omission became consequential when `36eab90d3f4f`
added the `OVTI01AB` driver match. Ancestry and tagged source establish
that the mismatch was present by **v7.0-rc1**, first released in
**v7.0**. |
| 3.2 | There is no `Fixes:` trailer. I followed the body reference
instead. `36eab90d3f4f` added the ACPI match and
`MEDIA_BUS_FMT_Y10_1X10` configuration. It is an ancestor of local
`HEAD`. |
| 3.3 | Local bridge history includes other sensor entries, such as
OV5675 in `d6576b85d3fe`, and separate IVSC lookup and error-path fixes.
The candidate is a standalone table change. |
| 3.4 | Path-limited author history found this submission in Steve
Kaznak’s upstream media history and no earlier media commit by him in
local `HEAD`. Hans de Goede authored the prerequisite. Sakari Ailus is
listed as a maintainer of both the sensor driver and IPU6. [Sensor
maintainers](/home/sasha/linux-cve/MAINTAINERS:20136) · [IPU6
maintainer](/home/sasha/linux-cve/MAINTAINERS:13238) |
| 3.5 | The required sensor support, bridge macro, and graph-building
code are present. Upstream changes to other sensors’ clock handling are
unnecessary for this entry. The unchanged patch passed both an
applicability check and object compilation. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the committed diff to v2 by exact patch ID. It
found v1 on August 5 and v2 on August 15, 2026. Mehdi requested HID sort
order in v1. Steve corrected it in v2, and Hans reviewed v2. Neither
retrieved thread contained a NAK or a stable nomination. [v1
discussion](https://lore.kernel.org/linux-
media/20260805021154.51404-1-skaznak@protonmail.com/) · [v2
review](https://lore.kernel.org/linux-media/6d0b08b4-c786-46be-
bf03-ed957d52bc72@oss.qualcomm.com/) |
| 4.2 | `b4 dig -w` confirmed the recipients included Sakari Ailus, Hans
de Goede, Mehdi Djait, Mauro Carvalho Chehab, Hans Verkuil, `linux-
media`, and `linux-kernel`. Mehdi and Hans supplied the recorded
reviews. |
| 4.3 | An independent XPS 9320 report records `i2c-OVTI01AB:00` pending
deferred probe while waiting for the graph endpoint. It also describes a
separate camera-ownership timeout. The deferred-probe observation
corroborates this fix. The author’s successful stream and this second
user’s observation provide two firsthand accounts. [Independent hardware
report](https://lore.kernel.org/all/bf3226bd-
cf95-40c1-8440-47c8d622df16@gmail.com/) |
| 4.4 | Both revisions were single-patch submissions. The archive search
by author and bridge returned those two revisions. |
| 4.5 | The stable-list archive returned “No results found” for `OV01A1B
OR OVTI01AB`. That establishes the result of this search only. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The only changed symbol is the static data table
`ipu_supported_sensors[]`. |
| 5.2 | Its two direct readers are `ipu_bridge_ivsc_is_ready()` and
`ipu_bridge_connect_sensors()`, both called by `ipu_bridge_init()`. The
affected platform reaches initialization from IPU6 PCI probe through
`ipu6_isys_init()`, and the IVSC `mei_csi_probe()` also calls it.
[Bridge initialization](/home/sasha/linux-
cve/drivers/media/pci/intel/ipu-bridge.c:947) · [IPU6
caller](/home/sasha/linux-cve/drivers/media/pci/intel/ipu6/ipu6.c:378) ·
[IVSC caller](/home/sasha/linux-
cve/drivers/media/pci/intel/ivsc/mei_csi.c:657) |
| 5.3 | `ipu_bridge_connect_sensor()` matches enabled ACPI devices by
HID, creates the firmware-node properties and connection nodes,
registers the node group, and attaches the secondary firmware node. The
table supplies the values for the endpoint’s `link-frequencies`
property. [Connection path](/home/sasha/linux-
cve/drivers/media/pci/intel/ipu-bridge.c:813) · [Property
construction](/home/sasha/linux-cve/drivers/media/pci/intel/ipu-
bridge.c:543) |
| 5.4 | On the sensor side, `ov01a10_probe()` calls
`ov01a10_check_hwcfg()` and propagates its error. A missing endpoint
therefore stops probe before registration. This happens during device
enumeration without a userspace capture request. [Probe error
propagation](/home/sasha/linux-cve/drivers/media/i2c/ov01a10.c:1019) |
| 5.5 | The two neighboring bridge entries use precisely the same one-
frequency initializer. The OV5675 addition is another instance of
supplying a missing bridge configuration for an existing sensor driver.
|

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, at `1a0388846138`.
The bridge table skips `OVTI01AB`, while the local sensor driver
explicitly matches it. |
| 6.2 | `git apply --check --index --verbose` accepted the upstream hunk
at line 75 with a 13-line offset. No edits were required. An isolated
build of the patched `ipu-bridge.o` succeeded against the checkout’s
generated 7.3.6 headers. |
| 6.3 | Searching local driver, architecture, and include sources found
`OVTI01AB` only in the sensor driver. Path-limited history and the
current bridge table showed no equivalent bridge fix. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL.** This is Intel camera bridge code with a
hardware-specific impact. |
| 7.2 | The recent Intel media and bridge histories show active
maintenance, including sensor additions, IVSC corrections, and IPU6
fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is systems with an enabled `OVTI01AB`
sensor that rely on the IPU bridge to construct the graph. The verified
example is the Dell XPS 13 Plus 9320. Relevant configuration includes
`CONFIG_IPU_BRIDGE` and `CONFIG_VIDEO_OV01A10`. [Bridge
configuration](/home/sasha/linux-cve/drivers/media/pci/intel/Kconfig:7)
· [Sensor configuration](/home/sasha/linux-
cve/drivers/media/i2c/Kconfig:409) |
| 8.2 | The trigger is ordinary device probe on that configuration. The
missing table entry is deterministic and requires neither special timing
nor an unprivileged user action. |
| 8.3 | **MEDIUM system severity, complete loss of the affected
camera.** The sensor cannot finish probing, so users cannot capture IR
frames from it. The observed failure is sufficient to justify a
hardware-specific stable fix. |
| 8.4 | **High benefit on affected hardware, low regression risk.** The
author demonstrated working capture. The only executable effect of the
diff comes from the added HID being considered by the existing bridge
logic. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** confirmed local omission, prerequisite present,
independently observed probe failure, successful hardware test, two
reviews, clean application, and successful object compilation.
**Limits:** the benefit is hardware-specific. I did not independently
boot the patched checkout on an XPS 9320. |
| 9.2 | **1. PASS** — ID and frequency verified, hardware test reported.
**2. PASS** — independent deferred-probe report and matching local code.
**3. PASS** — the omission disables the IR camera. **4. PASS** — one
file, +2/−1. **5. PASS** — existing driver and API. **6. PASS** — exact
upstream patch applies and compiles. |
| 9.3 | **Device-ID exception.** The local stable rules explicitly admit
a device-ID addition. The accompanying frequency is required by this
bridge table’s format and matches the existing driver. [Stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15) · [Initializer](/home/sasha/linux-cve/include/media/ipu-
bridge.h:20) |
| 9.4 | Backport the upstream commit unchanged to this checkout. |

### Verification

- **Phase 1.** Matched the supplied subject and body to
  `df36316fdd9753799304395b69fc70ddbb45e1a9` by path-limited history and
  inspected its author, committer, message, and trailers with `git
  show`.
- **Phase 2.** Inspected the complete patch and `--numstat`. Compared
  the initializer with the local ACPI ID, Y10 configuration, and
  frequency menu.
- **Phase 3.** Blamed the bridge rows and sensor match, inspected
  `36eab90d3f4f`, and checked ancestry against `HEAD` and release tags.
  Reviewed path-limited file, author, and prerequisite histories plus
  `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig`, `-a`, `-w`, and `-m`; read both revision
  threads and the independent hardware report. Direct web access to lore
  failed, but `b4` and public-inbox mailbox queries supplied the
  messages. A separate September report was available only through a
  maintainer reply; its parent returned HTTP 404 and was excluded from
  the firsthand evidence.
- **Phase 5.** Semcode was unavailable. `git grep` and source inspection
  identified both table readers, bridge callers, graph construction,
  frequency propagation, and the sensor’s early probe return.
- **Phase 6.** Checked the tag, Makefile version, target-file status,
  local HID occurrences, related history, and indexed patch
  applicability. Applied the patch to a temporary copy and compiled
  `ipu-bridge.o` with bridge support enabled for that object. The
  resulting ELF object contains `OVTI01AB`. This was an object build;
  the streaming result is the author’s hardware test.
- **Phase 7.** Reviewed the latest 20 path-limited commits in the Intel
  media directory and the bridge file.
- **Phase 8.** Checked Kconfig, the enabled-ACPI-device filter, probe
  error propagation, and both firsthand hardware accounts. Deployment-
  wide prevalence remains unverified.
- **Phase 9.** Compared the diff, hardware evidence, and local
  applicability results with this checkout’s
  `Documentation/process/stable-kernel-rules.rst`.

**YES**

 drivers/media/pci/intel/ipu-bridge.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index a88c05edbddcd..90aa67c5b9ab0 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -75,8 +75,9 @@ static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	IPU_SENSOR_CONFIG("INT3537", 1, 437000000),
 	/* Lontium lt6911uxe */
 	IPU_SENSOR_CONFIG("INTC10C5", 0),
-	/* Omnivision OV01A10 / OV01A1S */
+	/* Omnivision OV01A10 / OV01A1B / OV01A1S */
 	IPU_SENSOR_CONFIG("OVTI01A0", 1, 400000000),
+	IPU_SENSOR_CONFIG("OVTI01AB", 1, 400000000),
 	IPU_SENSOR_CONFIG("OVTI01AS", 1, 400000000),
 	/* Omnivision OV02C10 */
 	IPU_SENSOR_CONFIG("OVTI02C1", 1, 400000000),
-- 
2.53.0

