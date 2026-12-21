Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874910;
	b=Ct6aHmRXJCON87MvjLryPmuC5Me0nmwxpZjy7pmMBxV5W4oO3939NKEy1SMWhbBWdYF2
	 HxaL5OIZxi0GVGOW3nITWS3J0XcoHryG0qfMftB/JW/813ztaueQX+gRV4rTFRkqBzDmF
	 IQNdb6fnhZNwmzuCAP0FHhDUS8c/C9SrPaqGRoN/SDPEf+dRVtn/iPh1wOi2gtzf6fVxk
	 OvznyR3iFbV2qkivZcDKx+Etmhgq3PsRzopRmq6Xu2ErGVbnh90FZ2hhoNuOGa/WEUFrl
	 ZgBVE6ISiWBASfeqwhiVG09mmIi1WXKsimiBjd8basoVk7Oj4Zhn0QfSFZpcIzw0I/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UByOwgaWoziWPQoYJ0jGUbG/7vGq9WGqySqKPHYATK4=;
	b=ew0jGnpzn5Fd1HAd1ytnmoB1gC7tpdEGKZWjpxDHZFHSVhxFO5dFzozA/J0gITOkV6nU
	 CWiG/3qVcmc3vkw8bz7WFB6DT0GTIbyaFBhrqOxg4vnAeH64MO8Lno6ibiOcuQMD3dO7g
	 tPgJtXrRnlclKbGUzK1rWBARVHl5BFwUjKj74AaasnxHf7cdHEbKhn8GMrZAEMysmW6Av
	 K1aIi3xdzdMLEVqInwK6eMKWGx/3hK2yd/EoIVNQpBA3wvGMPXYJArGaOaUcGhq4/DmnX
	 VUM+j9C4DfGwjHorksXDMtB4acBkPM2J94NAXarskc2ST2VAEHjaV7O91VqG6XR12cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFZQ5RSb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BBF6085565;
	Mon, 21 Dec 2026 17:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFZQ5RSb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BAAC1F000DA;
	Mon, 21 Dec 2026 17:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874910;
	bh=UByOwgaWoziWPQoYJ0jGUbG/7vGq9WGqySqKPHYATK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BFZQ5RSbVwRwsEN6JoaNGz8gOlWhCy6eC/B/eKZgi6c0JnO7XNhrylVI6pZO8KCa2
	 q98heKYLoNRtGQcoG3JgIEIVoddEHlBIZPvLwzB6qlcuyHqKkOHDfePVUEwD2IonEd
	 u4WhA82S6oW6Pmrefn1h+OAXgs+hd6jLXdloSOqvM3J7iOIxvmNu1tOkJ8CKNhatYN
	 iRDe1l4GFzuu9l3PSjSEO0+0FRSxaG1u3Cww1GLu0mDkRTsl8p4P4m/karA+VblY79
	 Kg3XByZKpT6MAYQa3L4hTDwjPgcpwN62PGde6Bsc06MML+aKk1IkvWVgNHYcEVy/oc
	 2EizAE6cHSlbA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakob Berg Jespersen <dev@berg.pm>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	djrscally@gmail.com,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: int3472: support the POWER1 GPIO type
Date: Mon, 21 Dec 2026 12:04:07 -0500
Message-ID: <20261221171316.1184659-932-sashal@kernel.org>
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

From: Jakob Berg Jespersen <dev@berg.pm>

[ Upstream commit 34e31390a3b939db2e0cbfef4c40d95052572df0 ]

INT3472 can describe a second sensor power rail as a GPIO of type
POWER1 (0x08), which the driver does not recognise, so the rail is left
unmapped and never enabled:

  int3472-discrete INT3472:01: GPIO type 0x08 unknown; the sensor may
  not work

On the Microsoft Surface Pro 7+ the rear camera's INT3472 (INT347A,
ov8865) has such a pin; without it the ov8865 "dvdd" supply resolves to
a dummy regulator and the sensor never probes.

Define the POWER0 (0x07) and POWER1 (0x08) GPIO types and map POWER1 to
a regulator with con_id "dvdd" for all devices, the supply the in-tree
ov8865 driver already requests. POWER0 is defined but left unmapped, as
no device that uses it is known.

With this change the Surface Pro 7+ rear camera probes and streams
reliably.

Link: https://github.com/linux-surface/linux-surface/pull/1867
Link: https://github.com/linux-surface/linux-surface/pull/2201
Suggested-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Jakob Berg Jespersen <dev@berg.pm>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
[Sakari Ailus: Sanitised the commit message a little.]
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The missing POWER1 GPIO mapping is a real camera-power bug in this 7.3.6
tree, and the mainline fix applies cleanly here.

This tree is v7.3.6 (`stable/linux-7.3.y`, `1a0388846138e`). Commit
`34e31390a3b939` ("platform/x86: int3472: support the POWER1 GPIO type")
is in mainline as of v7.4-rc1 and is not an ancestor of HEAD. The
INT3472 discrete driver is present and still treats ACPI GPIO type
`0x08` as unknown, so that pin is never turned on.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [platform/x86: int3472] [support] [recognize the
POWER1 (0x08) GPIO type and map it to the existing "dvdd" regulator
supply].

**Step 1.2:** Record: No `Fixes:` tag (expected for this review). No
`Cc: stable`. No syzbot. Links: linux-surface PRs 1867 and 2201.
`Suggested-by: Sakari Ailus`. Author `Signed-off-by: Jakob Berg
Jespersen`. `Reviewed-by: Hans de Goede`. Committer `Signed-off-by:
Sakari Ailus` (commit message sanitised). No `Tested-by` trailer; the
body states the Surface Pro 7+ rear camera was tested.

**Step 1.3:** Record: INT3472 firmware can describe a second sensor
power rail as GPIO type POWER1 (`0x08`). The driver does not recognize
it and logs `GPIO type 0x08 unknown; the sensor may not work`. On the
Surface Pro 7+ rear camera (INT347A / ov8865), that pin is the digital-
core rail. ov8865's `"dvdd"` lookup becomes a dummy regulator, the rail
stays off, and the sensor never probes. Root cause is a missing type in
the existing GPIO-to-regulator table. POWER0 (`0x07`) is defined and
left unmapped because no user of it is known. After the change the Pro
7+ rear camera probes and streams.

**Step 1.4:** Record: This is a hardware-enablement bug fix, not a
disguised cleanup. The driver already turns known GPIO types into
regulators; type `0x08` was simply omitted, so an existing supply the
in-tree sensor driver already requests is never provided.

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/platform/x86/intel/int3472/discrete.c`
(+8), `include/linux/platform_data/x86/int3472.h` (+2). 10 insertions, 0
deletions. Functions touched: `int3472_get_con_id_and_polarity()`,
`skl_int3472_handle_gpio_resources()` (comment plus two `switch` arms).
Single-driver surgical change.

**Step 2.2:** Record:
- Header: add `INT3472_GPIO_TYPE_POWER0` (`0x07`) and
  `INT3472_GPIO_TYPE_POWER1` (`0x08`). POWER0 has no runtime user.
- `int3472_get_con_id_and_polarity()`: POWER1 sets `con_id` to `"dvdd"`
  and `GPIO_ACTIVE_HIGH`, same shape as the existing DOVDD and handshake
  arms.
- Resource handler, outer `switch`: POWER1 is grouped with the pins that
  are acquired as a GPIO (clock, LED, power-enable, dovdd, handshake).
- Inner `switch`: POWER1 falls through into
  `skl_int3472_register_regulator()` with DOVDD and handshake.
  `second_sensor` is set only on the POWER_ENABLE arm, so POWER1 is
  registered for the primary sensor only.
- Comment lists `0x07` Power 0 and `0x08` Power 1.

**Step 2.3:** Record: [hardware quirk / missing ACPI GPIO type] [type
`0x08` hit the `default` arm, which warns and skips the pin (`ret = 1`).
The fix registers it through the existing regulator helper under the
supply name ov8865 already uses].

**Step 2.4:** Record: Obviously correct and minimal. It copies the
DOVDD/handshake pattern. `"dvdd"` is 4 characters, under
`GPIO_SUPPLY_NAME_LENGTH` (6). No new API, no lock, no data-structure
change. Hans de Goede, Sakari Ailus, and Dan Scally agreed on the
generic mapping. Residual risk, accepted upstream: a board that already
has three regulators (`INT3472_MAX_REGULATORS` is 3) plus a type `0x08`
pin, or both handshake and POWER1 (both use `"dvdd"`, and the regulator
name is `{acpi-name}-dvdd`), would fail `regulator_register()` and fail
the INT3472 probe. Previously that pin was ignored. No such collision
showed up in review, and nothing in mainline after this commit repairs
it.

## Phase 3: Git history

**Step 3.1:** Record: The unknown-type warning and the `switch` come
from `5de691bffe57` (Daniel Scally, 2021-06-03), when the driver was
added. Type `0x08` has been ignored since then. DOVDD (`2a7b7652b1bb`,
2026-02-10) and handshake (`c5d039327204`, 2025-04-17) added the same
kind of arm this patch extends. Both are in this tree.

**Step 3.2:** Record: No `Fixes:` tag. The omission dates from the
original driver, which is in this tree.

**Step 3.3:** Record: Recent history on these files in this tree is
other GPIO-type and quirk work (handshake delay, strobe, hotplug, DOVDD,
vana map). `git log --grep=POWER1` on these paths is empty. On
`origin/master` after `34e31390a3b939`, the only later touches are an
unrelated `devm_kmalloc` conversion and a VD55G1 "vana" map. No revert
and no follow-up fix for POWER1. Standalone, not part of a numbered
series.

**Step 3.4:** Record: Jakob Berg Jespersen has no other commits under
`drivers/platform/x86/` in this tree. The change was suggested by Sakari
Ailus (media), reviewed by Hans de Goede (platform/x86), and the
original driver author Dan Scally agreed with the approach on v1.

**Step 3.5:** Record: No prerequisite commit. It uses
`skl_int3472_register_regulator()`, the existing fallthrough, and the
existing `"dvdd"` con_id. `git apply --check` of `34e31390a3b939`
against this tree succeeds (line offsets only).

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig -c 34e31390a3b939` found the series.
- v1 (2026-07-19): per-HID INT347A quirk,
  https://patch.msgid.link/20260719-sp7plus-
  int3472-v1-1-521a43f5c191@berg.pm
- v2 (2026-07-29): generic POWER1 → `"dvdd"`,
  https://patch.msgid.link/20260729-sp7plus-
  int3472-v2-1-cdfaf97ac3ad@berg.pm
- v3 (2026-08-29): identical to v2, rebased,
  https://patch.msgid.link/20260829-sp7plus-
  int3472-v3-1-454b50485ce2@berg.pm

v3 is what was committed. Sakari identified `0x08` as POWER1 and `0x07`
as POWER0 and asked for a generic map, the same way POWER_ENABLE maps to
`"avdd"`, rather than an INT347A quirk. Hans agreed. The author retested
on a Surface Pro 7+ (7.1.5): ov8865 probes, its VCM appears, and it
streams. v1 also reported more than a month of use. No NAKs. Nobody
asked for `Cc: stable`.

**Step 4.2:** Record: v3 recipients were Daniel Scally, Sakari Ailus,
Hans de Goede, Ilpo Järvinen, `platform-driver-x86`, `linux-media`, and
`linux-kernel`, plus the linux-surface reporters. Hans replied to v3:
"patch looks good to me" and gave `Reviewed-by`. Dan Scally's v1 reply
was "sounds like a good idea".

**Step 4.3:** Record: The bug report is the author's DSDT and the kernel
warning, plus linux-surface PRs 1867 (Pro 9) and 2201 (Pro 7+ ov8865).
Out-of-tree those PRs invented a `"pwr1"` supply; upstream maps the
existing `"dvdd"` name so ov8865 does not change. On v3, D. Manresa
relayed Intel's Windows `iactrllogic64.sys` type table: `0x07` Power0,
`0x08` Power1, which matches the naming Sakari gave. Severity for the
reporter: rear camera does not probe.

**Step 4.4:** Record: Single patch, not a multi-patch series. A later
mainline commit, `2ee01a094aba` ("media: ipu-bridge: Add OV13858 sensor
config"), says a Surface Pro 11 also needs this POWER1 change, and
separately needs ov13858 power sequencing. That ipu-bridge commit is not
in this tree, and `ov13858.c` here does not request `"dvdd"`. The Pro 7+
ov8865 path does not depend on it.

**Step 4.5:** Record: No stable-list discussion was retrieved.
lore.kernel.org HTML search is behind Anubis and returned a bot check.
The patch was not nominated for stable in the v1–v3 thread. That absence
is expected and is not evidence against backporting.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: `int3472_get_con_id_and_polarity()`,
`skl_int3472_handle_gpio_resources()`.

**Step 5.2:** Record: `int3472_get_con_id_and_polarity()` is static and
has one caller, `skl_int3472_handle_gpio_resources()`. That function is
the `acpi_dev_get_resources()` callback in
`int3472_discrete_parse_crs()`. Callers of
`int3472_discrete_parse_crs()`:
- `skl_int3472_discrete_probe()` in the platform driver (normal ACPI
  probe)
- `atomisp_csi2_bridge.c` (staging atomisp). The fix lives in the non-
  staging platform driver; atomisp shares the helper.

**Step 5.3:** Record: The new arm calls
`skl_int3472_gpiod_get_from_temp_lookup()` and
`skl_int3472_register_regulator()`. Registration checks
`n_regulator_gpios >= INT3472_MAX_REGULATORS` (3) and
`strlen(supply_name) >= GPIO_SUPPLY_NAME_LENGTH` (6), then
`regulator_register()`.

**Step 5.4:** Record: Reachable at boot whenever an INT3472 discrete
device (or an atomisp sensor using this helper) has a type `0x08` pin.
Not a direct unprivileged syscall. On the Pro 7+, every boot leaves the
rear camera missing. ov8865's `devm_regulator_get(dev, "dvdd")` is a
normal get; `drivers/regulator/core.c` supplies a dummy and warns
`supply %s not found, using dummy regulator` when constraints are
complete. `ov8865_sensor_power()` then "enables" that dummy, the real
rail stays off, and the sensor does not probe.

**Step 5.5:** Record: Same pattern as DOVDD (`0x10` → `"dovdd"`) and
handshake (`0x12` → `"dvdd"`), both already in this file. Handshake is
the only other `"dvdd"` producer. POWER0 is intentionally not given an
arm.

## Phase 6: This tree

**Step 6.1:** Record: The buggy code is here.
`include/linux/platform_data/x86/int3472.h` has no POWER0/POWER1
defines. `discrete.c` still warns on unknown types and has no `0x08`
arm. `ov8865.c` requests `"dvdd"`, `"dovdd"`, and `"avdd"`. `git merge-
base --is-ancestor 34e31390a3b939 HEAD` fails. The same commit is an
ancestor of `origin/master` and `name-rev` places it at
`v7.4-rc1~102^2~562`. `git describe` on the commit is
`v7.3-rc1-34-g34e31390a3b93` (it was committed from a branch near
v7.3-rc1); it did not land on the 7.3.y branch. The ignored-type
behavior has been in the driver since 2021.

**Step 6.2:** Record: Clean apply. `git apply --check` of the commit
succeeded: discrete.c hunks at offsets -12, -12, -18, and -16, header
hunk clean. The 7.3.y error-path tidy (`18be38d3ac80`, upstream
`70e6384fe0f4`) is already in the context the commit was written
against.

**Step 6.3:** Record: No other fix for type `0x08` or POWER1 in this
tree.

## Phase 7: Subsystem

**Step 7.1:** Record: [drivers/platform/x86, Intel camera PMIC]
[IMPORTANT]. It powers laptop cameras on Intel Windows designs
(`CONFIG_INTEL_SKL_INT3472`). A dead camera is a device failure for
those machines, not a core-kernel crash.

**Step 7.2:** Record: Actively maintained through 2025–2026 (handshake,
DOVDD, strobe, hotplug, quirks). The missing type is old; the fix
matches how later types were added.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and platform-specific. Users of an
INT3472 discrete device whose `_DSM` reports GPIO type `0x08` and whose
sensor asks for `"dvdd"`. Confirmed: Surface Pro 7+ rear ov8865. Other
sensors that use `"dvdd"` (`ov5648`, and several bulk-regulator drivers)
pick the supply up if their INT3472 describes POWER1.

**Step 8.2:** Record: Every boot on the affected laptop, during INT3472
probe. Not timing-dependent. An unprivileged user cannot crash the
kernel with this; the camera is simply absent.

**Step 8.3:** Record: [camera sensor never probes because its digital-
core rail stays off] [HIGH functional failure for that device]. The
kernel itself stays up. `Documentation/process/stable-kernel-rules.rst`
in this tree lists a hardware quirk as a bug class that belongs in
stable.

**Step 8.4:** Record: Benefit is high for the affected laptops (the rear
camera does not work at all; the fix is tested and makes it stream).
Risk is low: 10 lines, no API change, applies cleanly, same pattern as
GPIO types already in this tree, reviewed by the platform and media
maintainers, and sitting in mainline since v7.4-rc1 (through current
v7.4-rc4) with no corrective follow-up. The duplicate-`"dvdd"` / fourth-
regulator case is a real but unrealized edge.

## Phase 9: Synthesis

**Step 9.1:** Record:
- For: real user-visible failure (camera does not probe); long-standing
  hole in a driver this tree already ships; 10-line fix; clean apply;
  tested on the Surface Pro 7+; reviewed by Hans de Goede; approach
  requested by Sakari Ailus and agreed by Dan Scally; Intel's own type
  table calls `0x08` Power1; same class of change as DOVDD, which this
  tree already has; in mainline with no revert.
- Against: not a crash, leak, or security bug; generic map can
  theoretically collide with handshake's `"dvdd"` or with the three-
  regulator cap; POWER0 is an unused define; no stable nomination.
- Unresolved: whether any shipping Meteor Lake handshake board also has
  a type `0x08` pin. No report of that in the thread or in later commits
  on these files.

**Step 9.2:** Record:
1. Obviously correct and tested? PASS. Same switch pattern as
   neighboring types; maintainer review; hardware retest.
2. Fixes a real bug that affects users? PASS. Pro 7+ rear camera does
   not probe without the rail.
3. Important issue? PASS. Hardware quirk: the sensor's power rail is
   never enabled. Severity is a dead camera, not a panic.
4. Small and contained? PASS. 10 lines, two files, one driver.
5. No new features or APIs? PASS. No new userspace interface. It
   supplies the `"dvdd"` name ov8865 already requests. The unused POWER0
   constant has no behavior.
6. Can apply to this tree? PASS. `git apply --check` succeeded.

**Step 9.3:** Record: Hardware quirk for an existing driver. The ACPI
GPIO type was already defined by the firmware; the driver dropped it on
the floor.

**Step 9.4:** This should be backported to 7.3.y. The camera-power bug
is present, the fix is the same kind of GPIO-type addition this driver
already carries, it is reviewed and tested, and it applies without
editing.

Verification:
- [Phase 1] Parsed `git show 34e31390a3b939`: tags are Suggested-by
  Sakari Ailus, Reviewed-by Hans de Goede, two linux-surface Links; no
  Fixes, no Cc stable, no syzbot.
- [Phase 2] Diff is +8 in `discrete.c` and +2 in `int3472.h`: POWER1 →
  `"dvdd"`, registered via `skl_int3472_register_regulator()`.
- [Phase 2] `GPIO_SUPPLY_NAME_LENGTH` is 6 and `INT3472_MAX_REGULATORS`
  is 3 in this tree's header.
- [Phase 3] `git blame`: unknown-type path from `5de691bffe57`
  (2021-06-03); DOVDD and handshake arms already present.
- [Phase 3] `git log --grep=POWER1` on the two files in this tree: no
  matches. After the commit on `origin/master`: no POWER1 follow-up.
- [Phase 3] `git apply --check` of `34e31390a3b939`: all hunks
  succeeded.
- [Phase 4] `b4 dig -c 34e31390a3b939`: v1→v3, committed text is v3. v1
  thread: Sakari requested a generic POWER1→`"dvdd"` map; Hans and Dan
  agreed. v3 thread: Hans `Reviewed-by`.
- [Phase 4] D. Manresa's v3 reply quotes Intel's Windows driver table:
  `0x08` is Power1.
- [Phase 4] UNVERIFIED: stable-list search. lore HTML is blocked by
  Anubis. The review thread itself has no stable nomination.
- [Phase 5] Grep: `int3472_discrete_parse_crs()` called from
  `skl_int3472_discrete_probe()` and `atomisp_csi2_bridge.c`. ov8865
  uses `devm_regulator_get(dev, "dvdd")` and enables it in
  `ov8865_sensor_power()`.
- [Phase 5] `drivers/regulator/core.c`: a missing normal regulator
  becomes `dummy_regulator_rdev` and warns `supply %s not found, using
  dummy regulator`.
- [Phase 6] `git describe HEAD` is v7.3.6; Makefile is `7.3.6`. `git
  merge-base --is-ancestor 34e31390a3b939 HEAD` is false. Ancestor of
  `origin/master`; `name-rev` is `v7.4-rc1~102^2~562`. POWER0/POWER1
  macros are absent in this tree.
- [Phase 6] `ov13858.c` in this tree has no regulator supply names, so
  the later Surface Pro 11 ipu-bridge commit is not a dependency of the
  Pro 7+ fix.
- [Phase 8] Failure mode: dummy `"dvdd"`, sensor does not probe. Not a
  kernel oops.

**YES**

 drivers/platform/x86/intel/int3472/discrete.c | 8 ++++++++
 include/linux/platform_data/x86/int3472.h     | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/drivers/platform/x86/intel/int3472/discrete.c b/drivers/platform/x86/intel/int3472/discrete.c
index ac146397d1497..6a3b0b786b6c2 100644
--- a/drivers/platform/x86/intel/int3472/discrete.c
+++ b/drivers/platform/x86/intel/int3472/discrete.c
@@ -272,6 +272,10 @@ static void int3472_get_con_id_and_polarity(struct int3472_discrete_device *int3
 		*con_id = "avdd";
 		*gpio_flags = GPIO_ACTIVE_HIGH;
 		break;
+	case INT3472_GPIO_TYPE_POWER1:
+		*con_id = "dvdd";
+		*gpio_flags = GPIO_ACTIVE_HIGH;
+		break;
 	case INT3472_GPIO_TYPE_DOVDD:
 		*con_id = "dovdd";
 		*gpio_flags = GPIO_ACTIVE_HIGH;
@@ -302,6 +306,8 @@ static void int3472_get_con_id_and_polarity(struct int3472_discrete_device *int3
  * 0x00 Reset
  * 0x01 Power down
  * 0x02 Strobe
+ * 0x07 Power 0
+ * 0x08 Power 1
  * 0x0b Power enable
  * 0x0c Clock enable
  * 0x0d Privacy LED
@@ -388,6 +394,7 @@ static int skl_int3472_handle_gpio_resources(struct acpi_resource *ares,
 	case INT3472_GPIO_TYPE_PRIVACY_LED:
 	case INT3472_GPIO_TYPE_STROBE:
 	case INT3472_GPIO_TYPE_POWER_ENABLE:
+	case INT3472_GPIO_TYPE_POWER1:
 	case INT3472_GPIO_TYPE_DOVDD:
 	case INT3472_GPIO_TYPE_HANDSHAKE:
 		gpio = skl_int3472_gpiod_get_from_temp_lookup(int3472, agpio, con_id, gpio_flags);
@@ -416,6 +423,7 @@ static int skl_int3472_handle_gpio_resources(struct acpi_resource *ares,
 		case INT3472_GPIO_TYPE_POWER_ENABLE:
 			second_sensor = int3472->quirks.avdd_second_sensor;
 			fallthrough;
+		case INT3472_GPIO_TYPE_POWER1:
 		case INT3472_GPIO_TYPE_DOVDD:
 		case INT3472_GPIO_TYPE_HANDSHAKE:
 			ret = skl_int3472_register_regulator(int3472, gpio, enable_time_us,
diff --git a/include/linux/platform_data/x86/int3472.h b/include/linux/platform_data/x86/int3472.h
index a73841dfae273..b1040e36deb86 100644
--- a/include/linux/platform_data/x86/int3472.h
+++ b/include/linux/platform_data/x86/int3472.h
@@ -25,6 +25,8 @@
 #define INT3472_GPIO_TYPE_RESET					0x00
 #define INT3472_GPIO_TYPE_POWERDOWN				0x01
 #define INT3472_GPIO_TYPE_STROBE				0x02
+#define INT3472_GPIO_TYPE_POWER0				0x07
+#define INT3472_GPIO_TYPE_POWER1				0x08
 #define INT3472_GPIO_TYPE_POWER_ENABLE				0x0b
 #define INT3472_GPIO_TYPE_CLK_ENABLE				0x0c
 #define INT3472_GPIO_TYPE_PRIVACY_LED				0x0d
-- 
2.53.0

