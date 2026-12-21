Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873421;
	b=H9tfUAy8vrHWULiEpU6vbtfS2Nmdofovu969I4kGrkDMmiPDjsiKIhMMYuUneixcLF86
	 X15coDXPbNoZs549DOT1t+XkKVE7Ps3Qh69xu75M1WD9isC3nnUJKSGzAWe7L3j+OBjLH
	 lItMR2D90l/XBBlOF/lUG2E+mmppQ3p6algpxQOXuM702a+1r9w8TSxOrr5bKDX5W2KKH
	 VSIJz9oegt2UssDc1cybIuACINrGN9MjWBapKWrqwdCJPCF5yrxO9okEWKJbRXu6EPwI0
	 f3h+0dZ1yV9hSowoQEf92mloD9OXeaJMUIedKJInoyJCA+98X1nsc1ylSmj4atBx31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/BPMSg/UNSBPoP6+oYQlrC4UmQGaKI3u5/M9WylvCHw=;
	b=JJEL7ilABAjlKkk8OhDoRx5guqONpU9u3hgjnZ/bAUblXy8SUDzhClBL/vTpERKXfA+8
	 x41pEqT2qYL9gPnJL9V2Yf0W2v2CVR/TxsJud8T6C3ipmf2/PMqLV7zv3DUMG3BelEjx+
	 O7/brAXIgd6F96/sL5/ABHbzRiIsFGMgX7GROlFw70zDIx7XiOMyyoG0gJDlR0VU9yw0G
	 7+z0iWUvqyvCzogje/k/hPQDxVLcW1rtopJFAvTyPROIRCOgFP84S7JDtwfZXE45SYrAI
	 amlSoWX9giMSM0k+YRDZwGcEpdXf/WJfm3z5OIZ+Z8POP5szn+jM72+81KW0Ho5NhYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RghR9cAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D269606EB0A;
	Mon, 21 Dec 2026 17:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RghR9cAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F71B1F000D9;
	Mon, 21 Dec 2026 17:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873421;
	bh=/BPMSg/UNSBPoP6+oYQlrC4UmQGaKI3u5/M9WylvCHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RghR9cANkcUl0pQjHh8vw5hjC/5uocUp+Do3JSfE/S9ibW2hxwhBcZlVi9y01ToQD
	 ZeOzX+0SnqxqEjrdJ0zHWiMWeeFin2ZjxHrOWrXKX3tLFImLYunminK0te4xRQZHLx
	 J2ss8AZRWvVgS3oKFTVOkStyqxeKcbBa/VUmIpiVVV/6WleZ0ar9aQMtS0Px3tjR+z
	 JQDdlBS9OyWwNLFXSa7jBFSOc4Q4qFgn1OKeB9XiXTS02V7tghhHq3SZ5TdZhsAUUB
	 IhwJhpJsah6a4WSbOZjacfPA5VK6gFavjj4oWRh8ZDzH2sN2OMnzRxQ+FlZq5cf02K
	 fwqfIfH+PnLug==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Serin Yeh <serin.yeh@intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] media: ipu-bridge: Add support additional link frequency
Date: Mon, 21 Dec 2026 11:50:34 -0500
Message-ID: <20261221171316.1184659-119-sashal@kernel.org>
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

From: Serin Yeh <serin.yeh@intel.com>

[ Upstream commit f9536a8065d9eed0d9114878c56ffc4e5a18bdfc ]

Support additional frequency 900 MHz for the OV05C10 sensor

Signed-off-by: Serin Yeh <serin.yeh@intel.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6. Upstream commit `f9536a8065d9` is not in
this tree. It should be backported: OV05C10 modules that run at 900 MHz
never bind, because the in-tree bridge advertises only 480 MHz.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1:** Record: [media: ipu-bridge] [Add support] [second CSI-2
link frequency, 900 MHz, for the OV05C10 / ACPI HID OVTI05C1 sensor].

**Step 1.2:** Record: Tags present:
- Signed-off-by: Serin Yeh <serin.yeh@intel.com> (author)
- Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
- Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com> (media
  maintainer, committer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. Absence of
  Fixes/Cc stable is expected for this review and is not a negative
  signal.
- Upstream identity: `f9536a8065d9eed0d9114878c56ffc4e5a18bdfc`, author
  date 2026-04-24, commit date 2026-09-03.

**Step 1.3:** Record: The body only says the patch supports an
additional 900 MHz frequency for OV05C10. It does not include a stack
trace, a version range, or a root-cause writeup. The failure mode is
documented outside the message: the sensor driver refuses to probe when
900 MHz is missing from the bridge’s `link-frequencies` property (`no
link frequency 900000000 supported`, probe returns `-EINVAL`).

**Step 1.4:** Record: This is a hardware-enablement fix written as “add
support.” The table already lists OVTI05C1; the change completes the
frequency set the sensor driver requires. Without 900 MHz the camera
does not bind.

## PHASE 2: DIFF ANALYSIS

**Step 2.1:** Record: `drivers/media/pci/intel/ipu-bridge.c`, +1/−1. One
entry in `ipu_supported_sensors[]`. Single-file, surgical.

```86:86:drivers/media/pci/intel/ipu-bridge.c
        IPU_SENSOR_CONFIG("OVTI05C1", 1, 480000000),
```

becomes `IPU_SENSOR_CONFIG("OVTI05C1", 2, 480000000, 900000000)`.
`MAX_NUM_LINK_FREQS` is 3 (`include/media/ipu-bridge.h`), so two
frequencies fit the existing array.

**Step 2.2:** Record: Before, the bridge publishes one link frequency
(480 MHz) on the OVTI05C1 software-node endpoint. After, it publishes
480 MHz and 900 MHz. `ipu_bridge_create_fwnode_properties()` copies
`cfg->link_freqs` for `cfg->nr_link_freqs` entries into the `link-
frequencies` property. Normal probe path for that HID only. The 480 MHz
value stays.

**Step 2.3:** Record: [Hardware enablement / quirk-class table update].
The bridge is the source of the firmware link-frequency list. The
OV05C10 driver menu is `{900000000, 480000000}` and it rejects probe
unless every menu entry is present in that list. A bridge that lists
only 480 MHz fails the 900 MHz check.

**Step 2.4:** Record: Obviously correct and minimal. Same shape as the
OV08x40 entry already in this file (`3, 400000000, 749000000,
800000000`). No API, locking, or allocation change. Extra firmware
frequencies are ignored by `v4l2_link_freq_to_bitmap()` when at least
one driver frequency matches, so a 480 MHz-only consumer still matches.

## PHASE 3: GIT HISTORY

**Step 3.1:** Record: The OVTI05C1 line was introduced by
`abe3f43438be8` (“media: ipu-bridge: Add OV05C10 to the list of
supported sensors”, Hao Yao, committed 2025-11-13) as
`IPU_SENSOR_CONFIG("OVTI05C1", 1, 480000000)`. That commit is in this
tree. `git blame` attributes line 86 to that commit.

**Step 3.2:** Record: No Fixes: tag. The incomplete table is the
original OV05C10 addition, which is in this tree. Not applicable as a
separate Fixes lookup.

**Step 3.3:** Record: Recent history of this file is a series of HID and
frequency-table updates plus a few real bugfixes (IVSC use-after-free,
DMI rotation). The closest precedent in-tree is `784e010ed1e1c` (“media:
ipu-bridge: Add support for additional link frequencies”), which widened
OV08x40 from one frequency to three. This patch is standalone, not
“patch X/Y”.

**Step 3.4:** Record: Serin Yeh has no other commits under
`drivers/media/pci/intel/` in this tree. Hans de Goede, who reviewed it,
is the author of much of this table. Sakari Ailus committed it on the
media tree.

**Step 3.5:** Record: No in-tree prerequisite. The macro,
`nr_link_freqs`, and the OVTI05C1 row already exist. `git merge-base
--is-ancestor f9536a8065d9 HEAD` is false; the parent `a15976e69b1c` is
also not in HEAD, but the patched line matches this file exactly, so the
patch does not depend on that parent’s other changes.

## PHASE 4: MAILING LIST AND EXTERNAL RESEARCH

**Step 4.1:** Record: `b4 dig -c f9536a8065d9` found a single revision:
[PATCH v1]
https://patch.msgid.link/20260424021913.48020-1-serin.yeh@intel.com
(2026-04-24). Hans de Goede replied on 2026-04-28: “Thanks, patch looks
good to me” and gave Reviewed-by. No NAK, no requested changes, no Cc:
stable in the thread. Applied version is v1.

**Step 4.2:** Record: Original recipients were linux-media, Sakari
Ailus, Jimmy Su, and Sarang Sapre. The subsystem maintainer applied the
patch.

**Step 4.3:** Record: User impact is outside the commit message and is
verified:
- Ubuntu kernel-team SRU (2026-04-23, bug 2147409) shows `ov05c10
  i2c-OVTI05C1:00: no link frequency 900000000 supported` and `probe ...
  failed with error -22`. After the bridge change the sensor binds.
- intel/ipu6-drivers PR 427 (merged 2026-03-18) adds this frequency so
  the 2888x1808@30 mode, which uses link-frequency index 0 (900 MHz),
  can run. The driver still also has the 2800x1576 mode at 480 MHz.
- intel/ipu7-drivers issue 71: on HP EliteBook X G2i the in-tree table
  lists only 480 MHz and the module runs at 900 MHz, so no media graph
  forms. Reporters identify upstream `f9536a8065d9` as the bridge fix,
  landed in 7.4.

**Step 4.4:** Record: The ipu6-drivers series also changes the out-of-
tree `ov05c10.c` mode table and an INT3472 GPIO delay. Those are
separate. This bridge hunk stands alone: the current out-of-tree driver
already lists both frequencies and fails probe if either is absent.

**Step 4.5:** Record: No stable-list discussion of `f9536a8065d9` was
found. Ubuntu carried the same one-line change as a SAUCE backport
before it was upstream.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1:** Record: No function body changes. Data change in
`ipu_supported_sensors[]`, read by `ipu_bridge_connect_sensors()`,
`ipu_bridge_connect_sensor()`, `ipu_bridge_ivsc_is_ready()`, and
`ipu_bridge_create_fwnode_properties()`.

**Step 5.2:** Record: `ipu_bridge_init()` is called from
`drivers/media/pci/intel/ipu6/ipu6.c`,
`drivers/staging/media/ipu7/ipu7.c`,
`drivers/media/pci/intel/ipu3/ipu3-cio2.c`,
`drivers/media/pci/intel/ivsc/mei_csi.c`,
`drivers/media/i2c/cvs/core.c`, and atomisp. It runs at device probe
when the ACPI camera graph is missing. Only the OVTI05C1 iteration uses
this row.

**Step 5.3:** Record: The property writer stores a
`PROPERTY_ENTRY_U64_ARRAY_LEN` of `cfg->link_freqs`. No allocation size
depends on a hardcoded 1; the count is `nr_link_freqs`.

**Step 5.4:** Record: Reachable on laptops whose ACPI HID is OVTI05C1
and which use the IPU bridge. Not a syscall hot path. The out-of-tree
`ov05c10` probe parses that endpoint and returns `-EINVAL` if 900 MHz is
absent. There is no `drivers/media/i2c/ov05c10.c` in this tree; the in-
tree half of the contract is the bridge table, which this tree already
has.

**Step 5.5:** Record: The same “every driver menu frequency must appear
in firmware” loop exists in in-tree sensors (`ov13b10`, `ov08d10`,
`ov5675`, and others) and in `drivers/media/i2c/ov05c10.c` from
intel/ipu6-drivers. Multi-frequency `IPU_SENSOR_CONFIG` rows are already
the pattern for OV08x40 and OV8856.

## PHASE 6: THIS TREE

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`. The buggy row is present at
`drivers/media/pci/intel/ipu-bridge.c:86`. `git log -S 900000000 --
drivers/media/pci/intel/ipu-bridge.c` is empty. The bug has been in-tree
since the OV05C10 row landed in November 2025.

**Step 6.2:** Record: Clean apply. The surrounding lines (`OVTI02E1`
above, `OVTI08A1` below) match the submitted diff. No structural drift
in this array slot.

**Step 6.3:** Record: No other fix for the 900 MHz OVTI05C1 frequency is
in this tree.

## PHASE 7: SUBSYSTEM

**Step 7.1:** Record: [Intel IPU ACPI camera bridge,
`drivers/media/pci/intel/`] [IMPORTANT for IPU laptops, peripheral for
everyone else]. It is the in-tree piece that builds the camera firmware
graph.

**Step 7.2:** Record: The file is actively updated with sensor HIDs,
link frequencies, and DMI quirks through 2025–2026. The OV05C10 row is
part of that ongoing hardware-support list, not a new subsystem.

## PHASE 8: IMPACT AND RISK

**Step 8.1:** Record: Platform-specific. Laptops with an OV05C10 (ACPI
OVTI05C1) on Intel IPU6/IPU7, including HP EliteBook X G2i boards
reported upstream. Other sensors are untouched.

**Step 8.2:** Record: Trigger is probe of that sensor. It happens every
boot on the affected machines. An unprivileged user does not need to do
anything; the camera simply never appears. Confirmed by Ubuntu and the
ipu7-drivers report.

**Step 8.3:** Record: [Camera probe failure / no media graph, `-EINVAL`]
[HIGH for those users]. Not a panic, data corruption, or privilege bug.
The device does not work.

**Step 8.4:** Record: Benefit is high for those laptops and zero
elsewhere. Risk is very low: one constant in an existing slot, 480 MHz
retained, array bound already allows two frequencies, reviewed by the
ipu-bridge reviewer and applied by the media maintainer. A separate
INT3472 power-on delay (`844982d3b993`, also reported as needed for a
cold-boot first frame) is not required for this frequency check to be
correct.

## PHASE 9: SYNTHESIS

**Step 9.1:** For: real probe failure on shipping hardware; one-line
change; code and macro limits already in 7.3.6; same pattern as existing
multi-frequency rows; maintainer review; user logs and a distribution
backport. Against: worded as “add support”; the sensor driver itself is
still out of tree, so the in-tree effect is the published property those
drivers consume; no crash or CVE. Unresolved: no stable-list thread
either nominating or rejecting it.

**Step 9.2:**
1. Obviously correct and tested? PASS. One-line table update, reviewed
   by Hans de Goede, same pattern already in this file. Ubuntu tested
   streaming after the equivalent change.
2. Fixes a real bug that affects users? PASS. OV05C10 probe fails when
   900 MHz is omitted; reporters on 7.0/7.1/7.2-class kernels hit it.
3. Important issue? PASS as hardware enablement (camera does not work).
   It is not a crash, deadlock, or corruption bug.
4. Small and contained? PASS. 1 line, 1 file.
5. No new features or APIs? PASS. No new HID, ioctl, or driver. It fills
   in a frequency on an existing sensor entry. That is the device-ID /
   hardware-support exception, not a new feature.
6. Applies to this tree? PASS. The OVTI05C1 row and `MAX_NUM_LINK_FREQS`
   of 3 are present; the diff context matches.

**Step 9.3:** Record: Hardware-support update to an existing driver
table (additional link frequency for an already-listed sensor). Same
class as device-ID and quirk additions that stable takes so specific
hardware works.

**Step 9.4:** Backport it to 7.3.6. The bridge already claims OV05C10
support and then advertises a frequency list the sensor cannot probe
with. The fix keeps 480 MHz, adds 900 MHz, and does not change any other
sensor.

Verification:
- [Phase 1] `git show -s --format=fuller f9536a8065d9`: subject, body,
  and sign-offs match the candidate. Author Serin Yeh, committer Sakari
  Ailus, Reviewed-by Hans de Goede. No Fixes/Cc stable tags.
- [Phase 2] Local `ipu-bridge.c:86` is `IPU_SENSOR_CONFIG("OVTI05C1", 1,
  480000000)`. `MAX_NUM_LINK_FREQS` is 3. Property copy is
  `PROPERTY_ENTRY_U64_ARRAY_LEN(..., cfg->nr_link_freqs)` in
  `ipu_bridge_create_fwnode_properties()`.
- [Phase 2] `v4l2_link_freq_to_bitmap()` enables every firmware
  frequency that matches a driver frequency and fails only when the
  bitmap stays empty.
- [Phase 3] `git blame -L 80,90` and `git show abe3f43438be8`: OVTI05C1
  added 2025-11-13 with only 480 MHz, and that commit is in HEAD. `git
  log -S 900000000 -- drivers/media/pci/intel/ipu-bridge.c` is empty.
  Precedent `784e010ed1e1c` widened OV08x40 the same way.
- [Phase 3] `git merge-base --is-ancestor f9536a8065d9 HEAD` exit 1.
  `git describe --contains f9536a8065d9` reports `next-20260904~81^2`,
  not v7.3.6.
- [Phase 4] `b4 dig -c f9536a8065d9` and the saved mbox: v1 only, lore
  `20260424021913.48020-1-serin.yeh@intel.com`. Hans de Goede Reviewed-
  by, no NAK. `b4 dig -w`: linux-media and Sakari Ailus were on the
  patch.
- [Phase 4] Ubuntu SRU 167328/167329: probe log `no link frequency
  900000000 supported`, error `-22`, fixed by this one-line change.
  ipu6-drivers `ov05c10.c` menu is 900 MHz then 480 MHz, and the parse
  loop fails if either is missing. ipu7-drivers issue 71 reports the
  same 480-only table on HP EliteBook X G2i.
- [Phase 5] `ipu_bridge_init()` callers: ipu6, ipu7, ipu3-cio2, mei_csi,
  cvs, atomisp. No in-tree `ov05c10.c`.
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`. The
  patched line matches the submitted context, so the backport applies
  cleanly.
- [Phase 8] Failure mode verified from the driver check and the
  Ubuntu/HP reports: sensor probe fails, camera does not appear.
  Severity HIGH for those platforms, not a kernel oops.
- UNVERIFIED: No stable@vger discussion of this SHA was found; that
  search did not turn up a rejection either. The INT3472 delay commit
  was not reviewed here and is not part of this verdict.

 drivers/media/pci/intel/ipu-bridge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 4d292ee2be595..a88c05edbddcd 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -83,7 +83,7 @@ static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	/* Omnivision OV02E10 */
 	IPU_SENSOR_CONFIG("OVTI02E1", 1, 360000000),
 	/* Omnivision ov05c10 */
-	IPU_SENSOR_CONFIG("OVTI05C1", 1, 480000000),
+	IPU_SENSOR_CONFIG("OVTI05C1", 2, 480000000, 900000000),
 	/* Omnivision OV08A10 */
 	IPU_SENSOR_CONFIG("OVTI08A1", 1, 500000000),
 	/* Omnivision OV08x40 */
-- 
2.53.0

