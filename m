Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874495;
	b=uXTa0gtx9CbbdvruBJu5HWxFDDh7xZIj8cxUThR4lV1RYdv8CEdpkS3HzqVX3YPAyhYM
	 NVZGY+MKIn89cA5DLzUtvqruKPjtY1kETIdxlQyY1gfX7i1Ik8UrVohklSG2UhmXQ1s6e
	 3dJ5eODB54lA4M5ZykNPbfJxblBko6AEg5qDu/NR18owOm2i125icZUs7PXUxH8vTpAJP
	 tz/hHeVlTAR2fptROOyBF5N4E/piUAK3X/iWTNeOkDD7HIV1UD8ob+OSvRYvWZtP+OA4J
	 py30OOykA2gzII5vUyKheP0qYD43iH/tlmkRiJTrsFQjaRzBIX1KStanwgzlW8OkKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ioNwNa0DqwBIBS10rhZGkT5Tza2zaxHX6AgRhmgvq9w=;
	b=CtwMGh1EqrjjAjhC6omjqb25dRIX67NgB0gjrtMKIFlHqhbnhTv1Dv+/BjbsX/sT3Rsh
	 o+crlayiYUWqRyl7HLbOdUnOZpx79vCbcNenVlPpe67QuC6bj3mFksY/OeTbygeGMfYGb
	 ByVExhu7CGKk9Gfe5OfHra27BdehwJO1wPRkOL42yB+tGg3Cc/8jtdDMdLpgPsNU/xomM
	 F1g4EdMia1sW57z2CZC4Kxr7vY22fcIGR45HBSfsz6k6BsEPVLZNDmEHAVp4STSGYkosZ
	 l/QUNMM8s9r1lGfG0Hluo/py91Ml63OV6P40EOb2CNGT84jFM+5XersCUbUt1Qxn22Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0VRR3dQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C11611FDC8;
	Mon, 21 Dec 2026 17:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0VRR3dQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 519701F000D9;
	Mon, 21 Dec 2026 17:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874495;
	bh=ioNwNa0DqwBIBS10rhZGkT5Tza2zaxHX6AgRhmgvq9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y0VRR3dQc44IbZpMZlZFhy6yqGHmUoLGDJGGz/Mz6Ee7Q15BFbRlH4156iDwjMrGJ
	 NB0qvE3tu259Xp41ULyF4qxk69HCbw9Bc1/8beZPaz8iSAOyOBarQ8B+NgdMpHwDGQ
	 nhYmQdhBjdh7IEi7krJi8JDq//19cKuGabiDaGjFOBA4U+hGeegHd6rD6Sz130eHZR
	 RQxE291Gu4LmFy0ywdDxkZEB6ejoSMLT+2jp1Fm0q3Xg7a/zaHdKUH/qiLsOdrMngv
	 uKGCLVtExn6P8Z0/SjIs21YjeKvbv55/FcrZVKKy2hzkRPhwcNa1Z9a3+TrCsZ4Dje
	 NIyDO1cmQ/DsA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: YuXin Xiao <xiaoyueyoqwq@gmail.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	wsa@kernel.org,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] i2c: acpi: Add DELL0A86 to i2c_acpi_force_100khz_device_ids
Date: Mon, 21 Dec 2026 12:00:15 -0500
Message-ID: <20261221171316.1184659-700-sashal@kernel.org>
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

From: YuXin Xiao <xiaoyueyoqwq@gmail.com>

[ Upstream commit 6bbac64095dfa606fac5fe87e9161913cae92294 ]

The ELAN 04F3:3185 touchpad exposed as DELL0A86 on the Dell Inspiron
13 5310 intermittently exhibits excessive smoothing when the I2C bus
runs at 400 kHz. During an affected period pointer movement becomes
severely sluggish and sticky for tens of seconds.

The ACPI firmware configures the touchpad bus for 400 kHz. Add DELL0A86
to i2c_acpi_force_100khz_device_ids so that the bus runs at 100 kHz, as
is already done for other touchpads exhibiting the same excessive
smoothing problem.

With the quirk applied, the kernel reports that the firmware requested
400 kHz and that the bus is forced to 100 kHz. The problem did not recur
during extended heavy use, including an S4 hibernate/resume cycle.

An independent 2021 report from another Dell Inspiron 13 5310 user
describes the same intermittent sticky behavior and identifies the same
DELL0A86 / 04F3:3185 touchpad.

Link: https://www.reddit.com/r/linuxquestions/comments/nsso5b/help_needed_with_sticky_touchpad_spoiling_brand/

Signed-off-by: YuXin Xiao <xiaoyueyoqwq@gmail.com>
Assisted-by: Codex:ChatGPT-5.6-Sol
Assisted-by: OpenCode:Ox Alpha (x-preview-f-free)
Acked-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20260824181559.146133-1-xiaoyueyoqwq@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Dell Inspiron 13 5310 touchpad quirk should be backported to this
tree. Linux 7.3.6 already has the 100 kHz ACPI quirk table and the one-
line `DELL0A86` entry is missing from it.

## Phase 1: Commit message forensics

**Step 1.1.** Subject is `i2c: acpi:` / **Add** / put ACPI HID
`DELL0A86` on `i2c_acpi_force_100khz_device_ids`.

**Step 1.2.** Tags:
- No `Fixes:` tag. Expected for a hardware quirk; the bad behavior is
  the firmware bus speed, not a single kernel commit.
- No `Reported-by:` and no syzbot.
- No `Tested-by:` tag. The body describes the author’s own testing.
- `Acked-by: Mika Westerberg <mika.westerberg@linux.intel.com>`
- `Signed-off-by: YuXin Xiao <xiaoyueyoqwq@gmail.com>`
- `Signed-off-by: Andi Shyti <andi.shyti@kernel.org>` (I2C maintainer)
- `Link:` reddit report of the same laptop symptom
- `Link:` `https://patch.msgid.link/20260824181559.146133-1-
  xiaoyueyoqwq@gmail.com` (v4 submission)
- `Assisted-by:` Codex and OpenCode. Process tags only; the diff did not
  change across revisions.
- No `Cc: stable`. Absence is expected for this review and is not a
  reason to reject.

**Step 1.3.** On the Dell Inspiron 13 5310, the ELAN touchpad
`04F3:3185` is exposed as ACPI HID `DELL0A86`. ACPI programs that I2C
bus for 400 kHz. At that speed the pad intermittently applies excessive
smoothing: the pointer is severely sluggish and sticky for tens of
seconds. Forcing the bus to 100 kHz, the same workaround already used
for other ELAN pads, stopped the recurrence through heavy use and an S4
cycle. The kernel log the author cites is the existing `FW_BUG` warning:
firmware asked for 400000, bus forced to 100000.

**Step 1.4.** This is not a hidden bug fix. It is an explicit device-ID
workaround for broken touchpad behavior.

## Phase 2: Diff analysis

**Step 2.1.** One file, `drivers/i2c/i2c-core-acpi.c`, **+1**. No
function body changes. The only edit is a new entry in
`i2c_acpi_force_100khz_device_ids`. Scope: single-line quirk addition.

**Step 2.2.** Before, a `DELL0A86` device keeps the ACPI speed (400 kHz
on this machine). After, `i2c_acpi_lookup_speed()` matches the new ID
and sets `lookup->force_speed` to `I2C_MAX_STANDARD_MODE_FREQ` (100000).
`i2c_acpi_find_bus_speed()` then returns that speed and warns when it
differs from the ACPI minimum. Normal enumeration of every other HID is
unchanged.

**Step 2.3.** Category: hardware workaround. Mechanism: the existing 100
kHz force list already contains `DLL0945`, `ELAN0678`, `ELAN06FA`, and
`ELAN1300` for the same excessive-smoothing failure.
`acpi_match_device_ids()` returns 0 on a match (`drivers/acpi/bus.c`).
The new ID uses that path.

**Step 2.4.** The change is the same one-line pattern as the IDs already
in this file, inserted in sorted order ahead of `DLL0945`. It does not
change locking, APIs, or data structures. Machines without this HID
never hit the new entry. On a machine that has it, the whole adapter
that the device sits on is clocked at 100 kHz, which is the established
behavior of this table. The author exercised that path, including resume
from hibernation.

## Phase 3: Git history

**Step 3.1.** `git blame` on the table:
- `i2c_acpi_force_100khz_device_ids` and the match in
  `i2c_acpi_lookup_speed()` came from `bfd74cd1fbc02` (Randolph Ha,
  2025-01-14), `ELAN06FA`.
- `DLL0945`: `0b7c9528facdb` (2025-08-03).
- `ELAN0678`: `9998e388be993` (2026-05-04).
- `ELAN1300`: `9e9762e578db7` (2026-07-01).
All four are ancestors of `HEAD`. `DELL0A86` is not in the file.

**Step 3.2.** No `Fixes:` tag. Nothing to follow. The touchpad problem
is a firmware speed interaction, reported on this model in 2021, not a
regression from a later kernel commit.

**Step 3.3.** Recent history of `drivers/i2c/i2c-core-acpi.c` is
unrelated leak, resource, and helper fixes plus the earlier 100 kHz IDs.
No prerequisite refactor is required for this line. The v7.4 conversion
of these tables to C99 initializers (`{ .id = "..." }`) is not in 7.3.6;
this patch still uses the positional form this tree has.

**Step 3.4.** YuXin Xiao has no other commits under `drivers/i2c/` in
this tree. Andi Shyti is the I2C maintainer (`MAINTAINERS`, `I2C
SUBSYSTEM`). Mika Westerberg maintains the Intel ACPI/GPIO side and
acked the patch. Andy Shevchenko reviewed it on the list.

**Step 3.5.** No dependency. The entry is standalone. `git apply
--check` of the one-line hunk against this tree succeeded.

## Phase 4: Mailing list

`b4 dig -c <sha>` could not be run: the commit object is not in this
checkout. It was merged into the I2C tree for **v7.4**, after 7.3
closed. The v4 thread was retrieved from the public archives instead.

Thread: https://lore.landau.one/lkml/20260824102221.GE893316@black.igk.i
ntel.com/T/ (msgid `20260824181559.146133-1-xiaoyueyoqwq@gmail.com`).

Revisions: v1 (2026-08-23) through v4 (2026-08-24). Code was identical
in every version. v2 fixed mail whitespace, v3 used the author’s full
name after Mika asked, v4 added the reddit link after Andy asked for a
public report. v4 is what Andi merged.

Review:
- Mika Westerberg, 2026-08-24: “looks good to me”, `Acked-by`.
- Andy Shevchenko, 2026-08-24: agreed with Mika. Asked whether a public
  bug report existed, and noted that C99 initializers can land before or
  after this change. He did not NAK the ID.
- Andy, 2026-08-27: asked for the DSDT excerpt, explicitly not for the
  commit message.
- Author, 2026-08-27: posted `_SB.PC00.I2C1.TPD0` with `_HID`
  `DELL0A86`, `I2cSerialBusV2` speed `0x00061A80` (400000), and the
  kernel line `DSDT uses known not-working I2C bus speed 400000, forcing
  it to 100000`.
- Andi Shyti, 2026-08-26: process nits only, then “I merged your patch
  in i2c/i2c.”

The I2C pull for v7.4 (2026-10-21, msgid
`atfu5GAnLLhoGn9N@zenone.zhora.eu`) lists this commit under “acpi: run
ASUS and Dell touchpads at 100 kHz to avoid lag”. That pull is based on
`Linux 7.3-rc1` (`cee9395acd80`, 2026-08-30). v7.3 itself was released
2026-10-18, so the quirk missed this series.

Recipients on v4: Andi Shyti, Mika Westerberg, `linux-i2c`, `linux-
acpi`, `linux-kernel`.

Reddit post `nsso5b` (created 2021-06-05, author since deleted) is a
Dell Inspiron 13 5310 report: the cursor becomes “glued” / “super
sticky” for “a few tens of seconds”, then returns, across several
distros and both X11 and Wayland. The post does **not** name `DELL0A86`
or `04F3:3185`. Those IDs come from the author’s DSDT and from linux-
hardware.org probes of `DELL0A86:00 04F3:Touchpad` on Dell Inspiron 13
notebooks. The commit message overstates what the reddit text itself
identifies. The symptom and the laptop model do match.

No stable-list discussion of `DELL0A86` turned up. A later, separate
patch (2026-11-19) proposes narrowing the older `DLL0945` entry because
Dell reuses that HID across ELAN and Synaptics pads and 100 kHz drops
frames on an XPS 13 9310 Synaptics pad. That patch is not in 7.3.6 and
does not touch `DELL0A86`. The hardware database entries found for
`DELL0A86` are this ELAN touchpad on Inspiron 13 machines, not a second
controller.

## Phase 5: Call chain

No semcode tools are available. Callers were traced with search.

Modified object: the static table, consumed only by
`i2c_acpi_lookup_speed()`.

`i2c_acpi_find_bus_speed()` walks ACPI and is called while adapters are
configured, not from a syscall hot path:
- `i2c_dw_acpi_round_bus_speed()` → `i2c_dw_adjust_bus_speed()` →
  `i2c_dw_fw_parse_and_configure()`, used by DesignWare platform, PCI,
  and AMD ISP probe. On this laptop the DSDT node is `\_SB.PC00.I2C1`,
  the Intel PCH controller. `i2c_dw_adjust_bus_speed()` takes
  `min(acpi_speed, clock-frequency)` when both are set, so a forced 100
  kHz wins over a 400 kHz firmware clock.
- Also called from `i2c-amd-mp2-plat.c`, `i2c-synquacer.c`,
  `i2c-ls2x.c`, `i2c-viai2c-zhaoxin.c`, `i2c-usbio.c`, and
  `drivers/crypto/atmel-i2c.c`.

The match runs only when `CONFIG_ACPI` is on and a slave with that HID
is on the adapter. An unprivileged user does not invoke it directly; it
runs at controller probe on the affected laptop. The same pattern is not
duplicated elsewhere; this is the single speed-quirk table.

## Phase 6: This tree

`git describe HEAD` is `v7.3.6`. `Makefile` is `VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`. Tag `v7.3` is 2026-10-18; `v7.3.6` is
2026-11-23.

The buggy configuration exists here: the 100 kHz table and
`i2c_acpi_lookup_speed()` are present, and `DELL0A86` is absent (`git
grep`). Context around `DLL0945` / `ELAN0678` / `ELAN06FA` matches the
patch. `git apply --check` returned clean. No other fix for this HID is
in the file. The v7.4 C99 rewrite and the separate `ASUE140D` entry are
not prerequisites.

## Phase 7: Subsystem

I2C core ACPI helper, `drivers/i2c/i2c-core-acpi.c`. Criticality is
**IMPORTANT** for laptop input, not core mm/vfs. The file is actively
maintained (several fixes already in 7.3), and the quirk table is the
stable place new bad touchpad IDs go.

## Phase 8: Impact and risk

Affected users: owners of machines whose ACPI namespace contains
`DELL0A86`. Public probes tie that HID to the ELAN `04F3` touchpad on
Dell Inspiron 13 systems, including the 5310. Everyone else is
unaffected.

Trigger: every boot that probes the I2C adapter behind that device, when
ACPI asked for 400 kHz. The failure is intermittent and lasts tens of
seconds, so it is easy to hit during normal use and hard to catch in a
short test. Not a privilege boundary.

Failure mode: the pointing device becomes severely sluggish. Not a
panic, deadlock, or data corruption. Severity for those users is
**HIGH** as a broken primary input device, **MEDIUM** against the
crash/corruption bar.

Benefit: restores usable pointer movement on hardware that already ships
and already has an independent user report. Risk: one line on an
existing match, no-op without the HID, same clock-down already accepted
for four other IDs in this file. The shared-bus slowdown is real and is
what the author tested. Benefit outweighs risk.

## Phase 9: Synthesis

For backporting:
- Real, reproduced input failure on shipping hardware, with a 2021
  report of the same model and symptom.
- Maintainer ack (Mika), reviewer agreement (Andy), merged by the I2C
  maintainer for v7.4.
- Author posted the DSDT and the 400000→100000 kernel log, and retested
  through S4.
- One line, applies cleanly, infrastructure already in 7.3.6.
- Explicit stable exception: a hardware quirk for an existing driver.

Against:
- Not a crash, leak, or security bug.
- Root cause of the smoothing is still unknown; this only clocks the bus
  down.
- The reddit post does not itself name the ACPI or USB IDs.
- A different HID in this same table (`DLL0945`) later turned out to be
  reused and to hurt a touchpad that did not need 100 kHz. Nothing found
  shows that reuse for `DELL0A86`.

Unresolved: no commit SHA in this tree, so `b4 dig` was not run; the
thread was read from archives. No proof was found that `DELL0A86`
appears on a non-ELAN device.

Stable rules:
1. Obviously correct and tested: **PASS**. Same table entry as the
   existing IDs; author tested it; maintainers acked and merged it.
2. Fixes a real bug that affects users: **PASS**. Intermittent unusable
   touchpad on the Inspiron 13 5310.
3. Important issue: **PASS** under the hardware-quirk exception. The
   device is intermittently unusable. It is not a system crash.
4. Small and contained: **PASS**. One line, one file.
5. No new features or APIs: **PASS**.
6. Applies to this tree: **PASS**. `git apply --check` succeeded on
   v7.3.6.

Exception category: hardware quirk / ACPI device-ID workaround for an
existing I2C core helper.

## Verification

- [Phase 1] Parsed the supplied message: no `Fixes:`, no `Cc: stable`,
  `Acked-by` Mika Westerberg, `Signed-off-by` YuXin Xiao and Andi Shyti,
  reddit `Link`, msgid `20260824181559.146133-1-xiaoyueyoqwq@gmail.com`.
- [Phase 2] Diff is one added initializer, `{ "DELL0A86", 0 }`, in
  `i2c_acpi_force_100khz_device_ids`. Local table at
  `drivers/i2c/i2c-core-acpi.c:359-378` has `DLL0945`, `ELAN0678`,
  `ELAN06FA`, `ELAN1300` and not `DELL0A86`. Match at lines 399-400 sets
  `I2C_MAX_STANDARD_MODE_FREQ`. That macro is 100000 in
  `include/linux/i2c.h`.
- [Phase 2] `acpi_match_device_ids()` returns 0 on match
  (`drivers/acpi/bus.c:1099-1102`).
- [Phase 3] `git blame -L 346,400`: table introduced by `bfd74cd1fbc02`;
  later IDs `0b7c9528facdb`, `9998e388be993`, `9e9762e578db7`. `git
  merge-base --is-ancestor` confirms `bfd74cd1fbc02` and `9e9762e578db7`
  are in `HEAD`.
- [Phase 3] `git log --author="YuXin Xiao" -- drivers/i2c/` is empty in
  this tree. `MAINTAINERS` lists Andi Shyti as I2C maintainer.
- [Phase 4] Lore via `lore.kernel.org` was blocked by Anubis. Full v1–v4
  thread read from lore.landau.one. Mika acked; Andy agreed and
  requested the DSDT; author posted `_HID` `DELL0A86` and speed
  `0x00061A80`; Andi merged it. v7.4 pull `atfu5GAnLLhoGn9N` includes
  the commit and is based on v7.3-rc1.
- [Phase 4] Reddit JSON: Inspiron 13 5310, sticky cursor for tens of
  seconds, created `1622888301` (2021-06-05). Body does not contain
  `DELL0A86`, `04F3`, or `3185`.
- [Phase 4] linux-hardware.org lists `DELL0A86:00 04F3:Touchpad` on four
  Dell Inspiron 13 probes. No stable-list hit for this HID. The Nov 2026
  `DLL0945` narrowing patch is a different ID and is not in this file.
- [Phase 5] Callers of `i2c_acpi_find_bus_speed`: DesignWare
  (`i2c_dw_adjust_bus_speed` from platform, PCI, and AMD ISP probe),
  plus amd-mp2, synquacer, ls2x, zhaoxin, usbio, and atmel-i2c.
  DesignWare takes the minimum of ACPI speed and `clock-frequency`.
- [Phase 6] `git describe HEAD` → `v7.3.6`. `v7.3` is 2026-10-18,
  `v7.3.6` is 2026-11-23, `v7.3-rc1` is 2026-08-30. `git grep DELL0A86`
  on this file: absent. `git apply --check` of the hunk:
  `APPLY_CHECK_OK`.
- [Phase 8] Failure is intermittent severe pointer lag on this HID, not
  an oops. Quirk is a no-op unless the HID is present.
- UNVERIFIED: upstream commit SHA inside this git checkout (`b4 dig` not
  run). UNVERIFIED: that no unlisted product reuses `DELL0A86` for a
  touchpad that is fine at 400 kHz. Neither gap changes the verdict: the
  line matches the quirk mechanism already shipped in 7.3.6, and the
  tested machine is the one the ID is documented on.

**YES**

 drivers/i2c/i2c-core-acpi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/i2c-core-acpi.c b/drivers/i2c/i2c-core-acpi.c
index 37d1309e93b59..55830f629785b 100644
--- a/drivers/i2c/i2c-core-acpi.c
+++ b/drivers/i2c/i2c-core-acpi.c
@@ -371,6 +371,7 @@ static const struct acpi_device_id i2c_acpi_force_100khz_device_ids[] = {
 	 * the device works without issues on Windows at what is expected to be
 	 * a 400KHz frequency. The root cause of the issue is not known.
 	 */
+	{ "DELL0A86", 0 },
 	{ "DLL0945", 0 },
 	{ "ELAN0678", 0 },
 	{ "ELAN06FA", 0 },
-- 
2.53.0

