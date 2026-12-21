Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873233;
	b=jgmZHcSYaUbTPTpbbzHex4gsuAWofFpyKIr+UeG5HNTYtKvAQNG+CdPn8gtPuxqSecyq
	 ADZ771i+/2ZoRfEyeaIUazgiaNkc4+t53O3/QyweNFVxQs8WgEtzoLwtwtPuwgjtL7wgH
	 VGw+sOiBDKDKiMLSYWeLzBL/CX795U+Sg6X4ic3SSYfai2vu7QNTGfR+5iG7BaTDtRQu/
	 nbpMJuj63dCLX8DOihSzXKUcnDmzy0GyhaACW8Z+eoRZLovmHaLmijKHude51i5rbaWnZ
	 tTqdqj3gof/3B/ebLGeSGxU8S0AB7AQ7Ed4Bp8+uQtAFNQVzOOGY1GtnBshmZAxmnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873233;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Y+6aBhupOvrOXdzqhl5doeNX612K94ZN0HW9rkLDLm4=;
	b=Q6x9ILr+aWei/tL8AxJMWXDT6++rdyEVsHq5aXBiUoHlRMYLg7cvIw2iE+LQSRkWZ6F2
	 5U7Z1/gd636U+GiImSILgExhSbDsIAGJoXO6GFCSIqMc7x8MYdg3sCn2PrYQZP6+UVbE6
	 ZJ88TbjswZOBr7hk7ymphaTSC6drE99EO7TjseEOkTCqQnFB/tyTfDFAPVEH/U4wLb8jx
	 3u52vKsmOlUY0LKVIE/9HAd6sy/vpk2GanMvO8iZbs3zn0qdsFuWkJekQBHbhHh93VYzb
	 p8kuXJjUOBlkLutTCpeBMeC/kcd/50QgrU+nr9V0e5PSJRIHgUCj7EYW7ASQr/65IHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+lFJCBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4EF606A339;
	Mon, 21 Dec 2026 17:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+lFJCBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7121F000DB;
	Mon, 21 Dec 2026 17:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873232;
	bh=Y+6aBhupOvrOXdzqhl5doeNX612K94ZN0HW9rkLDLm4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a+lFJCBsaOiUlQagxq6QG4Y9N87NDNtw4V97u1XG1UoMEaXIGsaTysuTwIEvoyRDe
	 IHunP9mPQw6hsBwXgYzxFS+l8HKzuvlCxYI7o4iQfS39f/xML/EDprzEGpZn6Jd07n
	 GMXtCaUzwjYu8ZaUW+rb1CsbQQ5JRLtDJlcAXshbTAzWgVRa+pMd47PPKNmQyeIngE
	 Jem9grmpDbTc645r9FLytNsihUmOtI9hi+LYg/hDZzTV4B3wb2/507m5AiCVhzLZRD
	 ZT50ZieR/g9I2Q7xyQ8huvXlOrsPlkubbt3SFzrKWgSfyD4dJTZ1StwyDFLN/+2Q3D
	 6IC1rN7ePpURw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Raag Jadav <raag.jadav@intel.com>,
	Riana Tauro <riana.tauro@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/xe/ras: Validate sysctrl response
Date: Mon, 21 Dec 2026 11:48:55 -0500
Message-ID: <20261221171316.1184659-20-sashal@kernel.org>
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

From: Raag Jadav <raag.jadav@intel.com>

[ Upstream commit 948eee331bef0c5245bd3c44a6ed99401b8bcca7 ]

Validate errors raised by sysctrl firmware instead of blindly trusting
them.

Signed-off-by: Raag Jadav <raag.jadav@intel.com>
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
Link: https://patch.msgid.link/20260722143142.675658-1-raag.jadav@intel.com
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The sysctrl severity and component fields are trusted on the PCI error
path in v7.3.6, and an out-of-range value takes the default recovery
action: wedge the GPU and request a slot reset. This patch skips those
records. The code it changes is in this tree, and the change is small
enough to take.

## Phase 1: Commit message

**Step 1.1:** Record: [drm/xe/ras] [Validate] [reject sysctrl firmware
error records whose severity or component is not a defined enum value]

**Step 1.2:** Tags present:
- Signed-off-by: Raag Jadav <raag.jadav@intel.com> (author)
- Reviewed-by: Riana Tauro <riana.tauro@intel.com>
- Link:
  https://patch.msgid.link/20260722143142.675658-1-raag.jadav@intel.com
- Signed-off-by: Riana Tauro <riana.tauro@intel.com> (committer)
- No Fixes:, Reported-by:, Tested-by:, or Cc: stable. That absence is
  expected for this review and is not a reason to reject the patch.

**Step 1.3:** Record: The body is one sentence: firmware-reported errors
are validated instead of being trusted. No crash trace, no version
range, no reproducer. The failure mode is in the code, not the message.
v2 changelog on lore (not in the committed message): "Continue invalid
uncorrectable error case (Riana)" and rename error to counter.

**Step 1.4:** Record: This is a bug fix written as validation. It stops
illegal firmware enums from selecting a recovery action or from being
reported as a successful counter read or clear.

## Phase 2: Diff

**Step 2.1:** Record: `drivers/gpu/drm/xe/xe_ras.c` only. About +30
lines. New helper `ras_counter_is_valid()`. Call sites:
`xe_ras_counter_threshold_crossed()`, `get_counter()`,
`xe_ras_process_errors()`, `xe_ras_clear_counter()`. Single-file,
surgical.

**Step 2.2:**
- New helper: severity must lie in `[XE_RAS_SEV_NOT_SUPPORTED+1,
  XE_RAS_SEV_MAX)` and component in `[XE_RAS_COMP_NOT_SUPPORTED+1,
  XE_RAS_COMP_MAX)`. `in_range(val, start, len)` is `(val - start) <
  len`, so legal severities are 1..3 (correctable, uncorrectable,
  informational) and legal components are 1..6 (device memory through
  SoC internal). Zero and anything past the enum are rejected, with
  `xe_err`.
- Threshold event: invalid counters are not logged as detections. Log-
  only path.
- `get_counter()` / `xe_ras_clear_counter()`: invalid echoed class
  returns `-EBADMSG` instead of success.
- `xe_ras_process_errors()`: invalid records are skipped with `continue`
  instead of falling into the switch.

**Step 2.3:** Record: Logic bug, firmware input not checked before it
selects a recovery action. `sev_to_str()` and `comp_to_str()` already
clamp `>= MAX` to "Not Supported", so the string tables are not an out-
of-bounds bug. The switch is the bug:

```428:441:drivers/gpu/drm/xe/xe_ras.c
                        switch (component) {
                        case XE_RAS_COMP_CORE_COMPUTE:
                                action =
handle_core_compute_errors(arr);
                                break;
                        case XE_RAS_COMP_SOC_INTERNAL:
                                action = handle_soc_internal_errors(xe,
arr);
                                break;
                        case XE_RAS_COMP_DEVICE_MEMORY:
                                action = handle_device_memory_errors(xe,
arr);
                                break;
                        default:
                                /* For any other component, reset */
                                action = XE_RAS_RECOVERY_ACTION_RESET;
                                break;
                        }
```

Component 0 (`XE_RAS_COMP_NOT_SUPPORTED`) and any component `>=
XE_RAS_COMP_MAX` hit `default` and request a reset. The highest action
wins, so one illegal record overrides a recoverable error in the same
reply. Severity is not consulted before that switch, so a garbage
severity with a real component is still acted on.

**Step 2.4:** Record: The range check matches the enums in this file. v2
skips the bad record and keeps walking the rest, which is what the
reviewer asked for. Bad length and command failure still return
`XE_RAS_RECOVERY_ACTION_RESET`. Defined-but-unhandled components (PCIe,
fabric, reserved) still take the reset default; only 0 and out-of-range
values change. No new API, no locking change. Regression risk is limited
to ignoring a record whose class is illegal during AER, which is the
point of the patch.

## Phase 3: Git history

**Step 3.1:** Record: `sev_to_str()` / `comp_to_str()` came from
`d34b42ffb1dd1` (2026-04-30, "drm/xe/ras: Introduce correctable error
handling"). The unvalidated switch is in code added by the sysctrl
error-query series (`d9732e498f5fc`, 2026-07-15, and follow-ups).
`ras_counter_is_valid()` is not in this tree.

**Step 3.2:** Record: No Fixes: tag. Not applicable. The missing check
is original to the sysctrl RAS parser, not a later regression.

**Step 3.3:** Record: Recent history of `xe_ras.c` is the feature itself
(correctable errors, get/clear counter, probe query, SoC and device-
memory handling, GPU health, AER init) plus `3799dc5d77855` ("Fix boot-
time ras error processing", cherry-picked). No earlier version of this
validation. Standalone; v2 of a one-patch series.

**Step 3.4:** Record: Raag Jadav is the author of the correctable-error
introduction and the boot-time fix. Riana Tauro wrote most of the
sysctrl RAS paths and both reviewed and applied this patch. Maintainer-
level review for this code.

**Step 3.5:** Record: No prerequisite commit. `in_range()` is already in
`include/linux/minmax.h`, and this file reaches it through `linux/pci.h`
→ `linux/interrupt.h` → `linux/kernel.h`. The four functions in the diff
match this tree. Applies on its own.

## Phase 4: Mailing list

**Step 4.1:** Record: The commit is not in this checkout, so `b4 dig -c
<sha>` could not be used. The msgid thread is
https://lore.kernel.org/intel-
xe/20260722143142.675658-1-raag.jadav@intel.com/ . It is `[PATCH v2]`.
v2 changes were "continue on invalid uncorrectable error" and the
counter rename, both from Riana. No NAK. KUnit CI passed. Xe.CI.BAT
passed. Xe.CI.FULL reported one possible regression, `igt@xe_pmu@all-fn-
engine-activity-load` on one BMG shard. That test does not call this RAS
parser. Riana pushed the patch to drm-xe-next on 2026-08-03 anyway.

**Step 4.2:** Record: To: intel-xe@lists.freedesktop.org. Cc: Riana
Tauro, who reviewed it and pushed it. No broader drm-misc stable
nomination in the thread.

**Step 4.3:** Record: No bugzilla, syzbot, or user report. The bug is
from code review of the new firmware parser.

**Step 4.4:** Record: Single patch, not part of a multi-patch series.
Nothing else is required for the validation to work.

**Step 4.5:** Record:
`https://lore.kernel.org/stable/?q=drm/xe/ras+Validate+sysctrl` returned
HTTP 404. No stable-list discussion was found. UNVERIFIED whether anyone
later asked for or rejected a stable backport.

## Phase 5: Call chains

**Step 5.1:** Record: `ras_counter_is_valid` (new),
`xe_ras_counter_threshold_crossed`, `get_counter`,
`xe_ras_process_errors`, `xe_ras_clear_counter`.

**Step 5.2:** Record:
- `xe_ras_process_errors()` is called from `xe_pci_error_mmio_enabled()`
  (`drivers/gpu/drm/xe/xe_pci_error.c`), which maps the action onto PCI
  AER results, and from `xe_device` probe
  (`drivers/gpu/drm/xe/xe_device.c:1149`), which ignores the return
  value.
- `RESET` in the AER path calls `prepare_device_for_reset()`: set the
  wedged flag, wedge every GT, `pci_disable_device()`, return
  `PCI_ERS_RESULT_NEED_RESET`. Slot reset then removes and reprobes the
  device. VRAM is lost.
- `xe_ras_get_counter()` / `xe_ras_clear_counter()` are used by
  `drivers/gpu/drm/xe/xe_drm_ras.c` for userspace DRM RAS counter query
  and clear.
- `xe_ras_counter_threshold_crossed()` is called from
  `xe_sysctrl_event()` on a threshold event. Logging only.

**Step 5.3:** Record: The parser sends `XE_SYSCTRL_CMD_GET_SOC_ERROR`,
`GET_COUNTER`, and `CLEAR_COUNTER` through the sysctrl mailbox. Recovery
handlers read the detail payload only after the component switch.
Invalid classes never reach `handle_core_compute_errors()`,
`handle_soc_internal_errors()`, or `handle_device_memory_errors()`.

**Step 5.4:** Record: Reachable when `xe->info.has_sysctrl` is set. In
this tree that flag is set only for Crescent Island (`cri_desc` in
`xe_pci.c`), which also has `require_force_probe`. SR-IOV VFs force
`has_sysctrl` off. An unprivileged user does not inject the firmware
bytes. A user of that GPU can hit the path through a real PCI error, a
sysctrl event, or a DRM RAS query. The destructive outcome is the AER
path.

**Step 5.5:** Record: The same file already rejects a bad response
length, a bad command status, and an out-of-range GPU health value.
Severity and component were the gap. No sibling driver has this struct.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (Makefile `7.3.6`,
tagged 2026-11-23). `v7.3` is 2026-10-18. `xe_ras.c` and the four
unvalidated sites are present. `ras_counter_is_valid` is absent. The bug
is in this tree. Sysctrl RAS entered before the 7.3 release
(April–August 2026 commits are ancestors of HEAD).

**Step 6.2:** Record: The pre-change function bodies match the patch
context. Expected to apply cleanly. `in_range()` is already visible to
this file.

**Step 6.3:** Record: `git log --grep` was not run tree-wide. A subject
search limited to `drivers/gpu/drm/xe/` found no "Validate sysctrl"
commit. No other fix for this check is in the file.

## Phase 7: Subsystem

**Step 7.1:** Record: DRM Xe RAS, Intel GPU driver. Criticality:
IMPORTANT for users of that GPU, not core kernel. Only Crescent Island
enables the firmware path, and only with force-probe.

**Step 7.2:** Record: The file was added in 2026 and was still growing
through the 7.3 cycle. Active new code, not a long-stable subsystem. The
bug has been present since the parser landed, which is inside this
release's history.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and platform-specific. Crescent
Island with sysctrl, force-probe. Not every Xe GPU.

**Step 8.2:** Record: Trigger is a sysctrl reply whose severity or
component is 0 or past the enum, during PCI AER `mmio_enabled`, a
counter query/clear, or a threshold event. Realistic for a new firmware
mailbox (zeroed record, `NOT_SUPPORTED`, or a bad byte). Not a userspace
memory-corruption primitive. Timing is not required.

**Step 8.3:** Record: On the AER path the failure is a device wedge and
slot reset (VRAM lost, device removed and reprobed). Severity HIGH for
that platform. Probe ignores the returned action, so boot does not reset
solely because of this return value. Counter query/clear currently
returns success for an illegal class; that is wrong telemetry, not a
crash. Threshold handling is a log line. String indexing cannot walk off
the arrays today.

**Step 8.4:** Record: Benefit is high on the one path that consumes the
action: an illegal class no longer forces `NEED_RESET`, and it no longer
outranks a recoverable error in the same message. Risk is low: one
helper, four call sites, enums already in the file, bad transport errors
still reset. The population is narrow, but the outcome is a GPU reset.

## Phase 9: Decision

**Step 9.1:** For: illegal firmware class currently selects
`XE_RAS_RECOVERY_ACTION_RESET`; AER turns that into a wedge and slot
reset; one bad record overrides a milder action; get/clear report
success for a class the driver does not define; the fix matches existing
health/length checks; reviewed and applied by the RAS developer; KUnit
and BAT passed; the code and symbols are in v7.3.6; the patch is about
30 lines and does not add an API. Against: no user report; string tables
were already safe; only a force-probe platform; FULL CI flagged an
unrelated PMU test; skipping every illegal record can leave AER at
`RECOVERED` if none of the records are valid. That last case still
resets when the command itself fails or the length is wrong. Unresolved:
no stable-list thread found (search URL 404).

**Step 9.2:**
1. Obviously correct and tested? PASS. Enum ranges match `in_range`
   semantics checked above. Reviewed by Riana Tauro. KUnit and BAT
   succeeded. The FULL PMU failure is not this code.
2. Fixes a real bug that affects users? PASS. Users of this GPU in PCI
   error recovery can have the device wedged because a firmware class
   byte was 0 or out of range.
3. Important? PASS. Device wedge and slot reset, with VRAM loss. Not a
   kernel oops, and not universal, but it is a serious device failure on
   hardware this tree already supports.
4. Small and contained? PASS. One file, about 30 lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The unvalidated functions are here;
   `in_range` is available; no dependency is missing.

**Step 9.3:** Record: Not a device ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4:** Backport it to this tree. v7.3.6 contains the sysctrl RAS
parser and does not contain the check. An unchecked severity or
component on the PCI AER path becomes a GPU reset. The fix is the
validation the rest of this file already applies to health and response
length.

Verification:
- [Phase 1] Parsed subject and tags from the supplied commit. No Fixes,
  Reported-by, Tested-by, or Cc: stable. Link msgid
  `20260722143142.675658-1-raag.jadav@intel.com`.
- [Phase 2] Read `drivers/gpu/drm/xe/xe_ras.c` handlers, the switch
  defaulting to `XE_RAS_RECOVERY_ACTION_RESET`, and
  `sev_to_str`/`comp_to_str` clamps. Confirmed `in_range()` in
  `include/linux/minmax.h` is `(val - start) < len`. Enums: severity
  valid 1..3, component valid 1..6.
- [Phase 3] `git blame -L 130,180` and `git log --oneline -30 --
  drivers/gpu/drm/xe/xe_ras.c`. Introducer of the strings:
  `d34b42ffb1dd1`. No `ras_counter_is_valid` in history. Author log
  shows Raag Jadav and Riana Tauro on this file.
- [Phase 3] `git show 3799dc5d77855`: boot-time call was moved; it does
  not add this validation. Probe call at `xe_device.c:1149` discards the
  return value.
- [Phase 4] Fetched lore thread and Riana's replies. v2, Reviewed-by,
  pushed to drm-xe-next 2026-08-03. KUnit success, BAT success, FULL
  failure is `igt@xe_pmu@...compute0` on shard-bmg.
- [Phase 4] Stable-list search URL returned HTTP 404. No stable
  discussion verified.
- [Phase 5] Callers: `xe_pci_error.c:84` uses the action;
  `xe_device.c:1149` ignores it; `xe_drm_ras.c` calls get/clear;
  `xe_sysctrl_event.c:39` calls the threshold logger.
  `prepare_device_for_reset()` wedges GTs and disables the PCI device.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Validation helper absent. Pre-
  change functions match the diff. `has_sysctrl = true` only on Crescent
  Island, with `require_force_probe`.
- [Phase 6] `in_range` include path: `xe_device_types.h` includes
  `linux/pci.h`, which includes `linux/interrupt.h`, which includes
  `linux/kernel.h`, which includes `linux/minmax.h`.
- [Phase 8] Failure mode verified in `ras_action_to_pci_result()`:
  `RESET` leads to wedge plus `PCI_ERS_RESULT_NEED_RESET`. Not a NULL
  deref and not a string-table overflow.
- UNVERIFIED: Whether a later mainline follow-up changed this helper
  after it was pushed. It is not in this tree, and lore shows v2 as the
  applied revision.

**YES**

 drivers/gpu/drm/xe/xe_ras.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 227730193e5be..d7267a9af19de 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -156,6 +156,24 @@ static inline const char *comp_to_str(u8 component)
 	return xe_ras_components[component];
 }
 
+static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class *counter)
+{
+	u8 severity = counter->common.severity;
+	u8 component = counter->common.component;
+
+	if (!in_range(severity, XE_RAS_SEV_NOT_SUPPORTED + 1, XE_RAS_SEV_MAX - 1)) {
+		xe_err(xe, "sysctrl: unexpected severity %u\n", severity);
+		return false;
+	}
+
+	if (!in_range(component, XE_RAS_COMP_NOT_SUPPORTED + 1, XE_RAS_COMP_MAX - 1)) {
+		xe_err(xe, "sysctrl: unexpected component %u\n", component);
+		return false;
+	}
+
+	return true;
+}
+
 static struct pci_dev *find_usp_dev(struct pci_dev *pdev)
 {
 	struct pci_dev *vsp;
@@ -327,6 +345,9 @@ void xe_ras_counter_threshold_crossed(struct xe_device *xe,
 		severity = errors[id].common.severity;
 		component = errors[id].common.component;
 
+		if (!ras_counter_is_valid(xe, &errors[id]))
+			continue;
+
 		xe_warn(xe, "[RAS]: %s %s detected\n",
 			comp_to_str(component), sev_to_str(severity));
 	}
@@ -358,6 +379,9 @@ static int get_counter(struct xe_device *xe, struct xe_ras_error_class *counter,
 		return -EIO;
 	}
 
+	if (!ras_counter_is_valid(xe, &response.counter))
+		return -EBADMSG;
+
 	common = &response.counter.common;
 	*value = response.value;
 
@@ -422,6 +446,9 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 			component = arr->counter.common.component;
 			severity = arr->counter.common.severity;
 
+			if (!ras_counter_is_valid(xe, &arr->counter))
+				continue;
+
 			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
 				sev_to_str(severity));
 
@@ -532,6 +559,9 @@ int xe_ras_clear_counter(struct xe_device *xe, u8 severity, u8 component)
 
 	counter = &response.counter;
 
+	if (!ras_counter_is_valid(xe, counter))
+		return -EBADMSG;
+
 	xe_dbg(xe, "[RAS]: clear counter for %s %s\n", comp_to_str(counter->common.component),
 	       sev_to_str(counter->common.severity));
 
-- 
2.53.0

