Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874943;
	b=pV4XREFVD1OZVx2X1sjQsAMIJKkoyRlxY3oKleMq+PQJtSJNRhx6al03E9DLfOI06IYC
	 m3sAc5ZCPZNZ5hEcLjV1Srt5VL+tMEN3KKiD8g8Ernad+TrForZCtyAGNASTiYmmabK3O
	 vJXN0cIXEx3gM6LDKxeBTbTC5Bjs0C605Z1Ky3HmhKItKlxS6R4OFhh22iOthRa7ZDrxG
	 bf2+fXRdKbw7SSM+jowA1XdfJR/VwLq6AzkaBJEYw2j+5WjAFx9pQU4kepnqIhFtz8hEa
	 gRXdDOrOvBm9nnSOKWMjxVxrWXO5DvDMHxHFqsmJpZQuuLYHxrNZV1t/ug+a+WMNT8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=zp1Pzn3rc+S5gj9c32reAs7nKBOTHGYW42DES4nltSE=;
	b=N4Qqxew1Bc5gjanRVpPCTWMYkr17PZc+7AJ3GYoiNi8+45HPHptdW/ByH/kqquFKsUhM
	 7gn01XnM3zyLTRCK20vvemuR/V9VQ7xWZ4VWw2jozPWOcfze8Z1eop+tsRU990jMXP31b
	 fOvmJNPPj1WhtBWluc/s+RILYvcupFgDPAw2czvyBLYsyGbrctDvNU0pxIgffWk4sVhji
	 VqKmnE2i3NPb4YaFr2ejwe3DtfVMzehfMvUCOHZ/G81lPd7o/3CKkO4p9dz1xp4/Mszf5
	 4oICddShm/IkKNTBpr/3uIv+K/e9Nz3Q96XmQy725lVoO9tP0KefghLKUI/fvGkE74Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXQAHxpV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F24F60C3710;
	Mon, 21 Dec 2026 17:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXQAHxpV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7996A1F000DB;
	Mon, 21 Dec 2026 17:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874943;
	bh=zp1Pzn3rc+S5gj9c32reAs7nKBOTHGYW42DES4nltSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dXQAHxpVhoaVilcK69XhGUzVcYfaBzFLZnVHGYyilhMEovpP84GJi107dRUVa2Wit
	 YoWfHzQFjkrfwR9lPy+CU2YKLdn+IGJH5h4UrDR6wcCgH7Tit8trHsWcPankHBa48L
	 oAhStxq3gnOPi8f0wXGGgkPvDi5Z8CxMkZIDogTZyETeA2imc9w18Q8TdDmeicN1xI
	 GnWDDcT/tcFxBJwwLKohbHZ/SvExU51SLqSK87UH7/2uH96+AAjc+lNRXvBWGIS486
	 8vl/uzHyJZFDR6zDVU5iBn6JeFr45ZX4bH96jG3+0aMQja87Fm49H02yn0mDIixVb5
	 O7VN49PpYQmRA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Niranjan H Y <niranjan.hy@ti.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] soundwire: intel_auxdevice: add tac5xx2 family to wake_capable_list
Date: Mon, 21 Dec 2026 12:04:26 -0500
Message-ID: <20261221171316.1184659-951-sashal@kernel.org>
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

From: Niranjan H Y <niranjan.hy@ti.com>

[ Upstream commit 1d4d3198ccce18ec1d58ac41c47e7b2aabba2e94 ]

Add tac5572, tac5682 to the wake_capable_list as it can generate jack
events whilst the bus is stopped.

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Link: https://patch.msgid.link/20260901012812.231057-1-yung-chuan.liao@linux.intel.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is v7.3.6. TAC5572 and TAC5682 are already supported
here, but they are missing from the Intel SoundWire wake-capable quirk
list, so in-band wake while the bus is stopped is not programmed.

## Phase 1: Commit message forensics

**Step 1.1.** Subject prefix is `soundwire: intel_auxdevice`. The verb
is `add`. The change puts the TI TAC5xx2 parts TAC5572 and TAC5682 on
`wake_capable_list`.

**Step 1.2.** Tags:
- `Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>` (codec author, TI)
- `Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>` (Intel
  SoundWire maintainer, submitter)
- `Link: https://patch.msgid.link/20260901012812.231057-1-yung-
  chuan.liao@linux.intel.com`
- `Signed-off-by: Vinod Koul <vkoul@kernel.org>` (subsystem maintainer)
- No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, or `Cc:
  stable`. Absence of those tags is expected for this review.

Upstream object `1d4d3198ccce18ec1d58ac41c47e7b2aabba2e94` matches this
message. It is not an ancestor of `HEAD`.

**Step 1.3.** The body says these parts can generate jack events while
the SoundWire bus is stopped. That is the same failure mode used for
every existing entry in this table (for example cs42l44, es9356). No
stack trace and no version range in the message. The root cause is that
the controller only treats listed parts as wake-capable at enumeration
time.

**Step 1.4.** This is a hardware quirk, not a hidden cleanup. The table
exists because firmware does not report wake capability in time for
device-number allocation.

## Phase 2: Diff analysis

**Step 2.1.** One file, `drivers/soundwire/intel_auxdevice.c`, two lines
added, none removed. The only edit is two rows in `wake_capable_list[]`.
Scope is a single-file quirk addition.

**Step 2.2.** Before, manufacturer `0x0102` parts `0x5572` and `0x5682`
fall through `is_wake_capable()` and return false. After, those IDs
return true. Enumeration, device-number assignment, and `program_sdi`
then treat them as wake-capable. No error-path or hot-path logic
changes.

**Step 2.3.** Hardware quirk / device-ID addition. `is_wake_capable()`
is consulted from:
- `intel_get_device_num_ida()` — wake-capable parts take system-wide
  device numbers `SDW_INTEL_DEV_NUM_IDA_MIN` (6) through
  `SDW_MAX_DEVICES` (11)
- `intel_put_device_num_ida()` — those numbers are released from that
  IDA
- `generic_new_peripheral_assigned()` — calls `hw_ops->program_sdi()`
  only when the part is wake-capable

`intel_program_sdi()` (ACE 2.0+ ops) sets `BIT(dev_num)` in the HDA
multi-link `LSDIID` register via `hdac_bus_eml_sdw_set_lsdiid()`. The
register comment states that `LSDIID` is filled in by hardware for HDA
links and must be programmed by software for alternate links, which is
what SoundWire is.

Device number assignment runs in `sdw_assign_device_num()` before the
codec driver probe. `tac5xx2_sdw_read_prop()` runs only after probe
(`drivers/soundwire/bus_type.c`), and it does not set `wake_capable`
itself. At enumeration the slave property is still zero, so the quirk
table is the only input. Clock-stop `WAKE_UP_EN` in
`sdw_slave_clk_stop_prepare()` uses `slave->prop.wake_capable` later and
is not what this patch changes.

The IDs match the codec already in this tree: `SDW_SLAVE_ENTRY(0x0102,
0x5572, 0)` and `SDW_SLAVE_ENTRY(0x0102, 0x5682, 0)` in
`sound/soc/codecs/tac5xx2-sdw.c`, and the same vendor/part pairs in
`sound/soc/sdw_utils/soc_sdw_utils.c`. The struct field order is
`{mfg_id, part_id}`.

**Step 2.4.** The change is obviously correct and limited to two part
IDs. Machines without these parts do not match. The IDA pool is consumed
only when such a device is actually enumerated. Vinod Koul applied it
the same day with no requested changes.

## Phase 3: Git history

**Step 3.1.** `git blame` shows the table was introduced by
`e66f91a2d10b9` (2023-07-31, Pierre-Louis Bossart), “add hybrid IDA-
based device_number allocation”. That commit states ACPI does not
provide wake information before enumeration, so a quirk table is
required and is expected to grow for each new headset codec. Later rows
(cs42l43, cs42l44, cs42l45, cs42l49, CS47L47, rt721, es9356) were added
the same way and are already in this tree. The TAC rows are not.

**Step 3.2.** No `Fixes:` tag. The behavior being corrected is the
missing quirk, not a regression of a single later commit.

**Step 3.3.** Recent history of this file is a sequence of one-line
wake-list additions. This patch is standalone (not “patch X/Y”). The
codec driver landed in this tree as `38c89fededd5a` (2026-05-07, “ASoC:
tac5xx2-sdw: add soundwire based codec driver”). The MTL ACPI match is
`c4e19a93df81a` the same day. Both are ancestors of `HEAD`. No
prerequisite commit is missing.

**Step 3.4.** Bard Liao is the Intel SoundWire maintainer and has a long
series of commits under `drivers/soundwire/`. Niranjan H Y is the
tac5xx2 codec author (`38c89fededd5a` and follow-ups). Vinod Koul is the
SoundWire maintainer who applied it.

**Step 3.5.** The patch uses only `wake_capable_list`, which is present.
`program_sdi` exists on `sdw_intel_lnl_hw_ops`. No new helper or
structure is required. It applies on its own.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig -c 1d4d3198ccce` found one revision only:

https://patch.msgid.link/20260901012812.231057-1-yung-
chuan.liao@linux.intel.com

v1, 2026-09-01, Bard Liao. The applied commit is that v1. Openwall has
the full message and Vinod Koul’s reply the same day: “Applied, thanks!”
with commit `1d4d3198ccce`. No NAK, no revision requests, no stable
nomination in the thread.

**Step 4.2.** Original recipients from `b4 dig -w`: `linux-
sound@vger.kernel.org`, Vinod Koul, Pierre-Louis Bossart, Peter
Ujfalusi, Bard Liao, Niranjan H Y. The subsystem maintainer and the
Intel SoundWire developers were on the patch.

**Step 4.3.** No `Reported-by` or bug link in the commit. A later Ubuntu
report, Launchpad 2167689 (mail archive, 2026-11-23), describes NVL
systems with this codec family failing to resume from suspend because
the codec was not wake-capable, and names `1d4d3198ccce` as the kernel
fix. That report is distro text, not an upstream `Reported-by`. The code
path above is what makes an in-band wake invisible: `LSDIID` never gets
`BIT(dev_num)`.

**Step 4.4.** Single patch, not a series. The 7.4 SoundWire pull lists
it next to the same kind of additions for rt718 and rt766/rt767. Nothing
else in the series is required for these two IDs.

**Step 4.5.** No stable-list discussion turned up. Lore itself returned
an anti-bot page to a direct fetch; `b4` and the openwall copies are the
thread.

## Phase 5: Call paths

**Step 5.1.** Modified data, not a new function: `wake_capable_list`.
Readers are `is_wake_capable()`, used by `intel_get_device_num_ida()`,
`intel_put_device_num_ida()`, and `generic_new_peripheral_assigned()`.

**Step 5.2.** `sdw_master_ops` in this file sets `.get_device_num`,
`.put_device_num`, and `.new_peripheral_assigned` to those three
functions. `sdw_assign_device_num()` in `drivers/soundwire/bus.c` calls
them when a peripheral is enumerated. That runs for every Intel
SoundWire peripheral on probe and after clock-stop re-enumeration.
`hda_sdw_probe()` in `sound/soc/sof/intel/hda.c` selects
`sdw_intel_lnl_hw_ops` (the ops that implement `program_sdi`) when
`hw_ip_version >= SOF_INTEL_ACE_2_0`. This tree has Lunar Lake (ACE
2.0), Panther Lake (ACE 3.0), and Nova Lake (ACE 4.0) on that path.
Meteor Lake is ACE 1.0 and uses `sdw_intel_cnl_hw_ops`, which has no
`program_sdi`; the device-number half of the quirk still runs there.

**Step 5.3.** `program_sdi` calls `hdac_bus_eml_sdw_set_lsdiid()`, which
ORs `BIT(dev_num)` into `LSDIID`.

**Step 5.4.** Reachable on every boot that enumerates a TAC5572 or
TAC5682 on an Intel SoundWire link. Jack insertion while audio is idle
(bus clock-stopped) is the normal laptop path, not an error path. The
codec’s UAJ/jack code is in `tac5xx2-sdw.c` (`tac5xx2_set_jack`,
`tac5xx2_jack_init`).

**Step 5.5.** The same two-line pattern is already used for Cirrus,
Realtek, and Everest parts in this file. No second copy of the bug
remains for these two part IDs. TAC5672 (`0x5672`) is a sibling with a
jack DAI and is not in this patch; that does not make these two entries
wrong.

## Phase 6: This tree

**Step 6.1.** `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). `wake_capable_list` is present and ends
at `{0x04b3, 0x9356}`, which is the patch context. `{0x0102, 0x5572}`
and `{0x0102, 0x5682}` are absent. `git merge-base --is-ancestor
1d4d3198ccce HEAD` is false. The codec driver and the MTL machine
entries for both parts are in this tree. ACE 2.0+ controllers that honor
`program_sdi` are in this tree.

**Step 6.2.** Clean apply. The surrounding entries and
`is_wake_capable()` match the patch. No backport edit is required.

**Step 6.3.** `git log --grep=tac5 -- drivers/soundwire/` is empty. No
other fix for this gap is in the file.

## Phase 7: Subsystem

**Step 7.1.** SoundWire Intel aux manager, `drivers/soundwire/`.
Importance is driver-specific: Intel laptops with these TI codecs. The
controller is on the suspend/resume and jack path, so a missed wake is a
real functional failure for those machines.

**Step 7.2.** The file is actively maintained. The quirk table has been
extended repeatedly through 2026, which is the design the 2023 commit
described.

## Phase 8: Impact and risk

**Step 8.1.** Users of TAC5572 or TAC5682 on Intel SoundWire. This tree
already binds those parts on Meteor Lake (`soc-acpi-intel-mtl-match.c`,
topologies `sof-mtl-tac5572.tplg` and `sof-mtl-tac5682.tplg`). ACE 2.0
and newer controllers in this tree are where `program_sdi` makes the
missing entries drop in-band wake.

**Step 8.2.** Trigger is enumeration of those part IDs, then a jack or
other peripheral wake while the bus clock is stopped (idle audio or
suspend). An unprivileged user plugging in a headset hits the jack path.
It is not a timing race.

**Step 8.3.** Failure mode is a dropped in-band wake: jack events while
the bus is stopped are not recognized, because the device number is
outside the wake pool and `LSDIID` is not programmed. The Ubuntu NVL
report describes a stronger symptom, resume from suspend failing until
this list is updated. Severity is high for the machines that have the
codec. It is not a memory-safety bug.

**Step 8.4.** Benefit is restoring wake and jack detection for hardware
this kernel already supports. Risk is two table entries gated on exact
manufacturer and part IDs, the same change already used for the other
codecs in the list. Benefit outweighs risk.

## Phase 9: Synthesis

For backporting: the quirk infrastructure and both codecs are already in
v7.3.6; without the IDs, ACE 2.0+ never programs `LSDIID` for them; the
patch is two lines and matches this file; the SoundWire maintainer
applied it; it is the same class of hardware quirk stable already
carries in this file.

Against: no upstream `Tested-by` or `Cc: stable`; the commit text only
mentions jack events, and the suspend-resume wording comes from a distro
bug rather than the patch discussion; Meteor Lake (the platform with
explicit ACPI matches here) uses the CNL ops, so `program_sdi` is a no-
op there and only the device-number pool changes; TAC5672 is not
included.

Stable checklist:
1. Obviously correct and tested: PASS. Mechanical ID addition,
   maintainer applied v1 unchanged. No separate `Tested-by`.
2. Fixes a real bug that affects users: PASS. Wake-capable parts already
   supported in this tree are omitted from the enumeration quirk.
3. Important issue: PASS. Missed in-band wake while the bus is stopped
   (jack detection; distro report also cites failed resume).
4. Small and contained: PASS. Two lines, one table.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. Context matches; dependencies are
   present.

Exception category: hardware quirk / device-ID addition to an existing
driver.

This should be backported to v7.3.6.

Verification:
- [Phase 1] Commit message tags recorded from the provided message and
  confirmed with `git show -s 1d4d3198ccce`
- [Phase 2] Local `wake_capable_list` read at
  `drivers/soundwire/intel_auxdevice.c` lines 48–88 and call sites at
  135–153, 265–284; IDs checked against `tac5xx2-sdw.c` slave entries
  and `soc_sdw_utils.c`
- [Phase 2] `sdw_slave_clk_stop_prepare()` uses `prop.wake_capable`
  only; the quirk list is not on that path
- [Phase 3] `git blame -L 53,77` attributes the table to
  `e66f91a2d10b9`; codec added by `38c89fededd5a`; MTL match
  `c4e19a93df81a`
- [Phase 3] `git merge-base --is-ancestor 1d4d3198ccce HEAD` exit 1;
  `git log --grep=tac5 -- drivers/soundwire/` empty
- [Phase 4] `b4 dig -c 1d4d3198ccce`, `-a` (v1 only), `-w` (linux-sound,
  Vinod Koul, Pierre-Louis Bossart, Peter Ujfalusi, Bard Liao, Niranjan
  H Y)
- [Phase 4] Openwall copies of the submission and Vinod Koul’s “Applied”
  reply; direct lore fetch blocked by anti-bot
- [Phase 4] Ubuntu LP 2167689 text seen via web search of the ubuntu-
  bugs mail, naming this commit for NVL resume failure
- [Phase 5] Call chain: `sdw_assign_device_num` →
  `intel_get_device_num_ida` / `generic_new_peripheral_assigned` →
  `intel_program_sdi` → `hdac_bus_eml_sdw_set_lsdiid`; ops selection in
  `hda_sdw_probe()`
- [Phase 6] `git describe HEAD` = v7.3.6; Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6; list context matches the patch
- [Phase 7] File history is a series of wake-list additions through 2026
- [Phase 8] `SDW_INTEL_DEV_NUM_IDA_MIN` is 6, `SDW_MAX_DEVICES` is 11;
  LNL/PTL/NVL `hw_ip_version` values confirmed in `lnl.c`, `ptl.c`,
  `nvl.c`; MTL is ACE 1.0 and does not use `program_sdi`
- UNVERIFIED: Did not load the Launchpad page itself, only the mailed
  bug text from search results. Did not run the codec on hardware.

**YES**

 drivers/soundwire/intel_auxdevice.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soundwire/intel_auxdevice.c b/drivers/soundwire/intel_auxdevice.c
index 9b1465af26458..ece5fba7c6b76 100644
--- a/drivers/soundwire/intel_auxdevice.c
+++ b/drivers/soundwire/intel_auxdevice.c
@@ -74,6 +74,8 @@ static struct wake_capable_part wake_capable_list[] = {
 	{0x025d, 0x721},
 	{0x025d, 0x722},
 	{0x04b3, 0x9356},
+	{0x0102, 0x5572},
+	{0x0102, 0x5682},
 };
 
 static bool is_wake_capable(struct sdw_slave *slave)
-- 
2.53.0

