Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875262;
	b=cAvFRp9ZkxtuOOOPKBygBZKGtU93eaboAP3vD56l6qo1iFvoAWsQVzJ5W3QbGFl7IE5k
	 yxzVjKWmBIdscOZY1UIpHB3WY1uWUhqFjT04k5COYhA3C0ZpXxGP/b+VCuBKUg3U1BJPo
	 mJosq6DfVwWn6Tg4QNrHYmuzt2LIb3SG4qKtgnJRgHVDQ20b4M1RC4PvxDeNcuVqiBvmA
	 NEKkMQH0JqIelmKYPPZVcJFaKhKaqMTbdt6SUutEKiG75EcXAlmv9Kn1lbaJahNn0OMlm
	 6ehIJ5q841qE7JfRuGJFpnGpRF9spmcjBVH3dvqdZ3rUCWh4oaJ35QitOA34yFwZGSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=jzGFR3QVobVnc3ov9a/dL5v2u6/cWDfemLoTujcEmUQ=;
	b=fsLsn1yLoEGxdJFy4IVh9rqireOyHV/YgE5AGrkjYh2mMyfubJXgLaE6rH+S0jQQ5dZL
	 YiN2P45exmnJQ0/SrximyDSpAu/zDbPlJv3Wdx3mtVovBMdZtBPjkWeocfSoZr9NVs/yr
	 UV8yLdkT6RDzSCGh+Yw2B0B0LeAFTeEZ4ttcB/f4j9c/Uu27Nr8j575ESvYUNjbRIaOGM
	 aoBQ9FYEiP+sIaP+KPC1Litj2OHXYQb1gN7aglMX7UvM069Mx9UvftmxPkvhZ7q8HMOZv
	 ezIiYDludem7w/N1wPz5v92z+vq6319zZcafSvo9LmF2TOiEQ4WkR3GZxjT0cWxnu7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIC2mMhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390D6608BA7C;
	Mon, 21 Dec 2026 17:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIC2mMhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28081F000E4;
	Mon, 21 Dec 2026 17:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875262;
	bh=jzGFR3QVobVnc3ov9a/dL5v2u6/cWDfemLoTujcEmUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NIC2mMhnS9L6jS3aSFWgW+pjUywvlJfYcTGcRDT0/DVUbKstj8BPAHXeSHafJQRE3
	 k3EYi8JbRAxkmk/qFOjOmBw4Shz0p5N4KT8BVn/LhyX3tT7L8XXU9j8u01CZWknIoX
	 weE48KPgiuoHPyqLJ5H+3gvbpa8jvPVam1mgaOGNcIdMBOMsGGI6zb2bYkYg0o+Kdi
	 1w8gt9DssPWzCLHXMjvOK/1rDlUc8aGUl9o7+Moh/5o88byTztpTlqNwZVHys3fdZW
	 Uc9Uye83b0y+s53WfBhoXjriH6Xqt93tQ0HhZlNgmCcx26dW1QKzkLJWJPqLTmAQXF
	 RMppDfgVYedgw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	=?UTF-8?q?Radek=20V=C3=A1lko?= <rvalko@lipicko.cz>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	andy@kernel.org,
	linus.walleij@linaro.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] pinctrl: intel: Try to retrieve driver data for pure platform drivers
Date: Mon, 21 Dec 2026 12:07:20 -0500
Message-ID: <20261221171316.1184659-1125-sashal@kernel.org>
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

From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

[ Upstream commit c016587866e573fa8dff50c3bdae9734c4418099 ]

The Denverton pinctrl device can be instantiated by the Intel LPC
driver as an MFD platform device named "denverton-pinctrl".

On affected systems the platform device does not carry the INTC3000
ACPI match data itself. As a result, intel_pinctrl_probe_by_hid()
fails to obtain the SoC data using device_get_match_data() and
returns -ENODATA.

This might be also true for other platforms that can be enumerated
by ACPI _HID. Fix the above by trying the pure platform driver data
in case the firmware node is not set or doesn't carry the necessary
information.

Reported-by: Radek Válko <rvalko@lipicko.cz>
Closes: https://lore.kernel.org/r/20260827184259.32386-1-rvalko@lipicko.cz
Tested-by: Radek Válko <rvalko@lipicko.cz>
Acked-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Denverton pinctrl driver fails to probe on this 7.3.6 tree when the
LPC driver creates it as a plain platform device. The fix is a small,
tested fallback and should be backported here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [pinctrl: intel] [Try / fix] When `device_get_match_data()`
finds nothing, read SoC data from the platform device id table so pure
platform drivers can probe.

**Step 1.2**
Record: Tags present:
- Reported-by: Radek Válko `<rvalko@lipicko.cz>` (one real user)
- Closes:
  https://lore.kernel.org/r/20260827184259.32386-1-rvalko@lipicko.cz
- Tested-by: Radek Válko `<rvalko@lipicko.cz>`
- Acked-by: Mika Westerberg `<mika.westerberg@linux.intel.com>` (Intel
  pinctrl maintainer)
- Signed-off-by: Andy Shevchenko `<andriy.shevchenko@linux.intel.com>`
- No Fixes: tag and no Cc: stable (expected for this review)
- No syzbot tag

**Step 1.3**
Record: On Atom C3000 / Denverton, `drivers/mfd/lpc_ich.c` instantiates
an MFD platform device named `denverton-pinctrl` when ACPI does not
already expose HID `INTC3000`. That device has no ACPI match data, so
`intel_pinctrl_probe_by_hid()` gets NULL from `device_get_match_data()`
and returns `-ENODATA` (-61). The reporter’s dmesg is `probe with driver
denverton-pinctrl failed with error -61`. After a working fix,
`denverton-pinctrl.0` binds and `gpiochip0` exposes 154 lines. Root
cause: the probe helper only consults the firmware node and ignores
`platform_device_id.driver_data`, which the Denverton driver already
sets to `&dnv_soc_data`.

**Step 1.4**
Record: This is an explicit bug fix, not a disguised cleanup. The
subject verb is “try”, and the body describes a failed probe.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/pinctrl/intel/pinctrl-intel.c`. About +22 /
−3. New static helper `intel_pinctrl_get_soc_data_by_hid()`;
`intel_pinctrl_probe_by_hid()` is the only caller. Single-file surgical
change. No header or exported-API change.

**Step 2.2**
Record:
- Before: `intel_pinctrl_probe_by_hid()` calls `device_get_match_data()`
  and returns `-ENODATA` if that is NULL.
- After: the helper still returns firmware match data when it is non-
  NULL. If it is NULL, it uses `platform_get_device_id()` →
  `id->driver_data` as one `struct intel_pinctrl_soc_data *`. No id
  entry yields `-ENODEV`. A null `driver_data` yields `-ENODATA`. The
  caller passes a valid pointer into the existing
  `intel_pinctrl_probe()`.
- Path affected: platform probe of every `intel_pinctrl_probe_by_hid`
  driver. ACPI/firmware matches keep the old path.

**Step 2.3**
Record: Logic / hardware-enumeration bug. `device_get_match_data()` is
`fwnode_call_ptr_op()`, which returns NULL when the device has no
firmware node (or the node has no match-data op). Denverton’s MFD cell
has no software node and is created only when
`acpi_dev_present("INTC3000")` is false (`lpc_ich_init_pinctrl()`). The
id table already carries `&dnv_soc_data`. The helper reads that pointer.
It must not reuse `intel_pinctrl_get_soc_data()`: that function treats
platform `driver_data` as a table and indexes it with `pdev->id`.
Denverton stores a single struct, and LPC registers the cell with id 0,
so the UID helper would treat `.pins` as a soc-data pointer. Andy noted
that on the list (“it won’t work as direct replacement”).

**Step 2.4**
Record: The change is obviously correct for the only `probe_by_hid`
driver that has an id table. ACPI matches with non-NULL driver data are
unchanged. Other `probe_by_hid` drivers have no `id_table`, so
`id_entry` stays NULL and probe still fails (`-ENODEV` instead of
`-ENODATA` only on that already-failing path). Regression risk is low:
no new lock, no API, no change to the successful ACPI path.
`platform_get_device_id()` is a read of `id_entry` and accepts the const
device pointer used by the new helper.

## Phase 3: Git history

**Step 3.1**
Record: `intel_pinctrl_probe_by_hid()` comes from `70c263c42c385` (Andy
Shevchenko, 2018-08-30). The `-ENODATA` return is from `ff360d62d9fe02`
(2020-07-29). Both are ancestors of this tree. The platform id table was
added by `cec422ab8c1ef3` (“pinctrl: denverton: Enable platform device
in the absence of ACPI enumeration”, 2023-09-27). The LPC cell was added
by `b4e40505f90a9` (“mfd: lpc_ich: Add a platform device for pinctrl
Denverton”, 2023-11-01). Both are ancestors of HEAD. The bug is the 2023
enablement never teaching `probe_by_hid` to read the id table it added.

**Step 3.2**
Record: No Fixes: tag. Not applicable. The introducing commits above are
in this tree.

**Step 3.3**
Record: Recent history of `pinctrl-intel.c` is capability/PWM/const work
and does not add this fallback. `intel_pinctrl_get_soc_data_by_hid` is
absent. On the mailing list this was patch 3/3 of “retrieve pure
platform driver data as well”. Patches 1 and 2 only move
`intel_pinctrl_get_soc_data()` and const-qualify its parameter. This
commit does not call that function. v1 of this same fallback was tested
on 6.12 without those two patches.

**Step 3.4**
Record: Andy Shevchenko wrote the Denverton platform-id support and the
LPC cell, and this fix. Mika Westerberg wrote the original Denverton
driver, reviewed v1 (only asked for a const parameter), and Acked-by is
on the committed patch. Linus Walleij was Cc’d.

**Step 3.5**
Record: No functional prerequisite. `device_get_match_data`,
`platform_get_device_id`, `ERR_PTR`/`IS_ERR`/`PTR_ERR`, the Denverton id
table, and `intel_pinctrl_probe()` are all already in this tree. The
const-ification of `intel_pinctrl_get_soc_data()` is not in this tree
(`struct platform_device *`, non-const `struct device *dev`) and is not
required.

## Phase 4: Mailing list

**Step 4.1**
Record: The commit is not in this checkout, so `b4 dig -c <sha>` cannot
be used. lore.kernel.org returned an Anubis challenge. Mirrors show:
- Bug/patch: https://lists.openwall.net/linux-kernel/2026/08/27/1836
  (`20260827184259.32386-1-rvalko@lipicko.cz`)
- Andy’s reply: use a core helper, then “Ah, it won’t work as direct
  replacement” (https://lore.jethome.com/lkml/apCJrj-rORIXCIAQ@ashevche-
  desk.local/T/)
- v1: https://lists.openwall.net/linux-kernel/2026/09/01/1387
- v2 cover: https://lists.openwall.net/linux-kernel/2026/09/03/1511
- v2 patch 3/3: https://lists.openwall.net/linux-kernel/2026/09/03/1450

v1 → v2: Mika asked to const-qualify `pdev`; v2 does that. The committed
diff matches v2’s functional change. No NAK.

**Step 4.2**
Record: Recipients were linux-gpio, linux-kernel, Mika Westerberg, Andy
Shevchenko, Linus Walleij, and the reporter. The subsystem maintainer
reviewed it.

**Step 4.3**
Record: Reporter’s hardware is Intel Atom C3000, LPC/eSPI PCI
`8086:19dc` (this tree’s `lpc_ich_ids[]` maps `0x19dc` to `LPC_DNV`, and
`LPC_DNV.gpio_info` is `&dnv_gpio_info`). Symptom is a failed probe and
no GPIO controller, not a panic. One reporter, reproduced on 6.12.105
and 6.12.107. With the patch: `denverton-pinctrl.0` binds and 154 GPIO
lines appear (Denverton’s pin table is 154 pins, indices 0–153).

**Step 4.4**
Record: Series mates are a function move and a const qualifier. This
patch stands alone. The reporter’s Denverton-only probe wrapper was
replaced by this core fallback, which matches how `probe_by_hid` already
interprets ACPI `driver_data` (one soc-data pointer, not a table).

**Step 4.5**
Record: No stable-list thread showed up in search. That absence is not a
reason to reject the fix.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: `intel_pinctrl_get_soc_data_by_hid()` added;
`intel_pinctrl_probe_by_hid()` modified.

**Step 5.2**
Record: `intel_pinctrl_probe_by_hid` is `.probe` for tigerlake,
alderlake, cannonlake, cedarfork, denverton, emmitsburg, jasperlake,
lakefield, lewisburg, meteorlake, meteorpoint, sunrisepoint, and
icelake. Only Denverton also sets `.id_table`. Broxton has an id table
but uses `intel_pinctrl_probe_by_uid`, which this patch does not change.
Call context is platform probe during PCI/LPC or ACPI enumeration, not a
hot path and not interrupt context.

**Step 5.3**
Record: The helper calls `device_get_match_data()` and
`platform_get_device_id()`, then `intel_pinctrl_probe()`. No allocation
or locking in the new code.

**Step 5.4**
Record: Reachable from driver probe. On `8086:19dc` without an
`INTC3000` ACPI device, `lpc_ich_init_pinctrl()` → `mfd_add_devices()`
creates `denverton-pinctrl`, the id table matches the name, and probe
runs. Userspace does not call this directly; boot-time device
enumeration does. Confirmed by the reporter’s `-61` failure on that PCI
id.

**Step 5.5**
Record: `intel_pinctrl_get_soc_data()` already falls back to the
platform id, but it indexes a pointer table by `pdev->id`. Broxton’s id
data is such a table (`apl_pinctrl_soc_data` / `bxt_pinctrl_soc_data`).
Denverton’s id data is `&dnv_soc_data`, the same shape as its ACPI HID
data. The new helper follows the HID shape. No sibling `probe_by_hid`
driver in this tree has an id table that would be misread.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`, `PATCHLEVEL =
3`, `SUBLEVEL = 6`). `intel_pinctrl_probe_by_hid()` still returns
`-ENODATA` when match data is missing (lines 1705–1714 of
`drivers/pinctrl/intel/pinctrl-intel.c`). Denverton’s id table and LPC
cell are present. The helper is absent. The bug is in this tree.

**Step 6.2**
Record: `git apply --check` of the functional hunk (the v2 change, which
is what landed) succeeded: `APPLY_OK`. The pre-change lines match this
file at line 1702. A full mainline hunk that also carries the later
const signature of `intel_pinctrl_get_soc_data()` as trailing context
would not match those two lines; that signature change is not part of
the fix. Backport difficulty: clean apply of the functional change.

**Step 6.3**
Record: No other fix for this `-ENODATA` path is in this tree. `git grep
intel_pinctrl_get_soc_data_by_hid` is empty.

## Phase 7: Subsystem

**Step 7.1**
Record: pinctrl/GPIO, Intel SoC pin controller. Criticality: IMPORTANT
for Denverton boards (GPIO, pinmux, pinconf), peripheral relative to the
whole kernel.

**Step 7.2**
Record: `pinctrl-intel.c` is still actively changed (PWM, pad ownership,
capability bits). The broken probe path itself has been stable since the
2023 platform-device enablement.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. Intel Atom C3000 / Denverton systems whose LPC
bridge is `8086:19dc` and which do not already have an ACPI `INTC3000`
device. ACPI-enumerated Denverton is unchanged because `INTC3000`’s
driver_data is `&dnv_soc_data`, which is non-NULL.

**Step 8.2**
Record: Every boot on those machines, during LPC MFD probe. Not a race.
Not triggerable as an unprivileged attack; the result is a missing GPIO
controller. The reporter hit it on production 6.12.y kernels. The same
probe function is in 7.3.6.

**Step 8.3**
Record: Probe failure `-ENODATA`. No pinctrl device and no 154-line GPIO
chip, so pinmux and GPIO consumers on that SoC do not work. Severity
HIGH for affected boards (platform device dead), not a panic or memory-
safety bug.

**Step 8.4**
Record: Benefit is high for those boards: it makes an already-shipped
driver actually bind. Risk is low: ~25 lines, tested by the reporter on
6.12.105 and 6.12.107, acked by the maintainer, ACPI success path
preserved, and the only id-table user of this probe is Denverton with
the correct pointer type.

## Phase 9: Synthesis

**Step 9.1**
For: real probe failure reported and tested on Atom C3000; same code is
in 7.3.6; LPC `0x19dc` and the Denverton id table are already wired up;
fix is small, correct, and maintainer-acked; it applies cleanly; series-
mates are const/move only.

Against: impact is one SoC’s non-ACPI enumeration path, not a crash or
security bug. Missing match data on other HID drivers now returns
`-ENODEV` instead of `-ENODATA`, and those probes already failed. No
stable@ discussion was found.

Unresolved: the upstream commit SHA is not in this tree, so `b4 dig` was
not run. No later revert or fixup turned up in the list discussion that
was fetched.

**Step 9.2**
1. Obviously correct and tested? PASS. Reporter tested the fallback on
   the affected board; maintainer acked; local code matches the
   described failure.
2. Fixes a real bug that affects users? PASS. Probe returns -61 and the
   GPIO controller never registers.
3. Important issue? PASS. The SoC pin controller does not come up on
   hardware this driver already claims to support. That is a serious
   functional failure for those systems, in the same class as other
   small driver probe fixes stable takes.
4. Small and contained? PASS. One static helper and one probe function.
5. No new features or APIs? PASS. The id table and MFD device have been
   in-tree since 2023; this only uses them.
6. Can apply to the local tree? PASS. `git apply --check` succeeded.
   Prerequisites are already in v7.3.6.

**Step 9.3**
Record: Not a new device id, quirk table entry, DT update, build fix, or
documentation fix. It is a probe bugfix for hardware enumeration that is
already declared in this tree.

**Step 9.4**
This tree still has the broken `intel_pinctrl_probe_by_hid()` path, the
Denverton platform id pointing at `dnv_soc_data`, and the LPC MFD cell
for PCI `8086:19dc`. The patch makes that existing path work, does not
depend on the accompanying const/move commits, and has been tested on
the same probe code. It should be backported to 7.3.6.

Verification:
- [Phase 1] Parsed subject and tags from the supplied commit: Reported-
  by, Closes, Tested-by, Acked-by Mika Westerberg, SOB Andy Shevchenko
- [Phase 2] Read `intel_pinctrl_probe_by_hid()` at
  `drivers/pinctrl/intel/pinctrl-intel.c:1705-1714`; it returns
  `-ENODATA` when `device_get_match_data()` is NULL
- [Phase 2] Read `device_get_match_data()`
  (`drivers/base/property.c:1356`) and `fwnode_call_ptr_op`
  (`include/linux/fwnode.h:203`); NULL fwnode or missing op returns NULL
- [Phase 2] Read `intel_pinctrl_get_soc_data()` (`pinctrl-
  intel.c:1729-1756`); platform fallback indexes `driver_data` as a
  table with `pdev->id`
- [Phase 2] Denverton id table is `{ .name = "denverton-pinctrl",
  .driver_data = (kernel_ulong_t)&dnv_soc_data }` (`pinctrl-
  denverton.c:251-252`)
- [Phase 2] `platform_get_device_id()` is `#define
  platform_get_device_id(pdev) ((pdev)->id_entry)`
  (`include/linux/platform_device.h:44`)
- [Phase 3] `git blame` on the probe function: `70c263c42c385` and
  `ff360d62d9fe02`; id table from `cec422ab8c1ef3`; both introducing
  commits are ancestors of HEAD
- [Phase 3] `git merge-base --is-ancestor` confirmed `cec422ab8c1ef3`
  and `b4e40505f90a9` are in this tree
- [Phase 3] `git log --oneline` on `pinctrl-intel.c`, `pinctrl-
  denverton.c`, and `lpc_ich.c` shows no existing fallback
- [Phase 4] lore.kernel.org fetch blocked by Anubis; discussion read
  from openwall and lore.jethome mirrors listed above
- [Phase 4] Reporter test on 6.12.105 and 6.12.107: `-ENODATA` gone, 154
  GPIO lines present
- [Phase 4] Mika’s v1 review asked only that `pdev` be const; v2 and the
  committed diff do that; commit carries his Acked-by
- [Phase 4] `b4 dig` not run: commit object is not in this checkout.
  UNVERIFIED: full lore thread beyond the mirrored messages
- [Phase 5] `git grep` of `.probe = intel_pinctrl_probe_by_hid` and
  `id_table`: only Denverton combines both; Broxton uses `probe_by_uid`
- [Phase 5] `lpc_ich.c`: `dnv_gpio_devices[]` name `denverton-pinctrl`;
  `lpc_ich_init_pinctrl()` skips creation if
  `acpi_dev_present(info->hid)`; `mfd_add_devices(..., 0, ...)`; PCI
  `0x19dc` → `LPC_DNV` → `&dnv_gpio_info`
- [Phase 6] `git describe HEAD` = `v7.3.6`; helper absent; `git apply
  --check` of the functional patch printed `APPLY_OK`
- [Phase 8] Failure mode verified from the reporter’s message and from
  the `-ENODATA` return in this tree: GPIO controller not registered
- UNVERIFIED: no stable@ thread was found; could not confirm with `b4
  dig` whether a later mainline fixup exists, because the commit is not
  in this tree and lore search was blocked

**YES**

 drivers/pinctrl/intel/pinctrl-intel.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/intel/pinctrl-intel.c
index 261ec2ee63ef5..56e5c95558221 100644
--- a/drivers/pinctrl/intel/pinctrl-intel.c
+++ b/drivers/pinctrl/intel/pinctrl-intel.c
@@ -1702,13 +1702,32 @@ int intel_pinctrl_probe(struct platform_device *pdev,
 }
 EXPORT_SYMBOL_NS_GPL(intel_pinctrl_probe, "PINCTRL_INTEL");
 
+static const struct intel_pinctrl_soc_data *
+intel_pinctrl_get_soc_data_by_hid(const struct platform_device *pdev)
+{
+	const struct intel_pinctrl_soc_data *data;
+	const struct device *dev = &pdev->dev;
+	const struct platform_device_id *id;
+
+	data = device_get_match_data(dev);
+	if (data)
+		return data;
+
+	id = platform_get_device_id(pdev);
+	if (!id)
+		return ERR_PTR(-ENODEV);
+
+	data = (const struct intel_pinctrl_soc_data *)id->driver_data;
+	return data ?: ERR_PTR(-ENODATA);
+}
+
 int intel_pinctrl_probe_by_hid(struct platform_device *pdev)
 {
 	const struct intel_pinctrl_soc_data *data;
 
-	data = device_get_match_data(&pdev->dev);
-	if (!data)
-		return -ENODATA;
+	data = intel_pinctrl_get_soc_data_by_hid(pdev);
+	if (IS_ERR(data))
+		return PTR_ERR(data);
 
 	return intel_pinctrl_probe(pdev, data);
 }
-- 
2.53.0

