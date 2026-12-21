Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874384;
	b=XmhPssgyZZAYcoQErFyRaFBj8Tbq9rWf6wGL+FQOcEkXI4ZksMZSO5LOl2DpiSJMHQmg
	 +MfJk4zrpbkVnkOaVURWOVrbn/YsRiMKTgdNEBbz7j9ZkFSVbw291+s5fCExL3ansNuxX
	 Lr9GUFY0LAr0pR6pnuM9zivK6rTtQSHYVyPuTs7PNkYIDLfhwC+EqiAd0Ia2uXiCF+kxY
	 mdmuVNpA+lrkAr5r9EjywPpj8VyyQRjaBJZmY7qosZVNtlnv0HyYZh3awOD1SeP84sM3+
	 KVeQS0VChQ1UH0kHovL83aH8ebBH+yfPR7xLPBQElPIZXApsnMipcjjyspJBxTQoK6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OzhYxff3zfLnAMinJNyonajdITfnOFK/lnT2VYC4P78=;
	b=BrqkOc0/3rivo4/hTSI7X2Eo+hR8GfH9zLKEhWBavoYAbrooJiwxtTzI0uXn6bUWyJSL
	 iKV8e/h6yBaYACjrHMJVXKeu4efI9o/9gYbLG09ii7KBoGczDrXt9X91p3G8NTO2YucQ/
	 qU37neqDAO3uh5hcLa+vLQjrq0RPl397+x7EGDY4StZu9u9am19Q2kYtlg7jK5sK1PcJm
	 jOUw2q+We+HXvqL9X2NqnKRY8dlv5ohCEU1kIjcTmQcQQyOaO3iP4B9xYK95ij1vOKJL9
	 s03Yp5uaz9QiicudwSd8QjFQNQ5d+WlYqYwZno7Yir4Wu1K/I20ajuyuXTyIEpLIw2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiZoODTM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4F36111165;
	Mon, 21 Dec 2026 17:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiZoODTM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D4A1F000DD;
	Mon, 21 Dec 2026 17:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874383;
	bh=OzhYxff3zfLnAMinJNyonajdITfnOFK/lnT2VYC4P78=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WiZoODTMsmbivG6Nr09DGVkfS5K0FELRGRbF0R9n5L2mu5/VMvE0Ttn41gGewvLH/
	 Z6CzEYmWjdYa31G1QA2lCd+oM5Ebta1/IsDENcxc44zrdt/oyX1dJc7Ov4Eb0rVGws
	 KXJ/etjYIyAOXu8SHzX5HvGscrTgrkPrrVKkAbOyRnNGgt6Dewdu85rGgaiiFJQlk+
	 rqizlVIZqU1y5bDzeFLM3v7UMhm3JSoXuQVgY7KYW5ufevTdS7tjFfVqktrluCsFCJ
	 Vy84zQH5G5YzPmhgyOGJswV2zqvakETD8kp3Q+pNKv53CaYddYmcAKhqwKspH3prYS
	 dt5I8nxANvA6w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	cezary.rojewski@intel.com,
	pierre-louis.bossart@linux.intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: Intel: soc-acpi-intel-rpl-match: add rt722 l0 support
Date: Mon, 21 Dec 2026 11:59:07 -0500
Message-ID: <20261221171316.1184659-632-sashal@kernel.org>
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

From: Bard Liao <yung-chuan.liao@linux.intel.com>

[ Upstream commit 003443a318c76f1558ac18eb3426b174c941a900 ]

Add a match table entry for the RPL platforms that have a single
rt722 SDCA codec on SoundWire link 0:

  link 0 mfg_id 0x025d part_id 0x0722 version 0x3

Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Kai Vehmanen <kai.vehmanen@linux.intel.com>
Link: https://patch.msgid.link/20261210055136.3908364-1-yung-chuan.liao@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The RPL SoundWire match table in this 7.3.6 tree has no entry for a
single rt722 on link 0. That codec and the `sof_sdw` driver are already
supported here; this commit only adds the ACPI match so those machines
get a driver. It should be backported.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [ASoC: Intel / `soc-acpi-intel-rpl-match`] [add] [match-table
entry for one rt722 SDCA codec on Raptor Lake SoundWire link 0].

**Step 1.2**
Record: Tags present:
- Reviewed-by: Kai Vehmanen `<kai.vehmanen@linux.intel.com>`
- Link: `https://patch.msgid.link/20261210055136.3908364-1-yung-
  chuan.liao@linux.intel.com`
- Signed-off-by: Bard Liao `<yung-chuan.liao@linux.intel.com>`
- Signed-off-by: Mark Brown `<broonie@kernel.org>`

No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable tag. The
original mail also lists `Deep.Harsora@Dell.com` (a Dell address) on Cc.
Single-patch subject (`[PATCH]`, not `X/Y`).

**Step 1.3**
Record: The body describes a missing machine match, not a crash.
Platforms whose only SoundWire device is rt722 (mfg `0x025d`, part
`0x0722`, version `0x3`) on link 0 are not in
`snd_soc_acpi_intel_rpl_sdw_machines[]`. No stack trace, no version
range, no stated root-cause commit.

**Step 1.4**
Record: This is not a hidden bugfix disguised as cleanup. It is an
explicit hardware-ID addition. The failure it removes is real: those
boards never bind `sof_sdw`.

## Phase 2: Diff analysis

**Step 2.1**
Record: `sound/soc/intel/common/soc-acpi-intel-rpl-match.c`, +45/−0. New
data only: `rt722_endpoints[]`, `rt722_0_single_adr[]`,
`rpl_rt722_only[]`, and one `snd_soc_acpi_intel_rpl_sdw_machines[]` row
(`drv_name = "sof_sdw"`, `sof_tplg_filename = "sof-rpl-rt722-l0.tplg"`,
`link_mask = BIT(0)`). Single-file static table. No function logic, no
API, no Kconfig.

**Step 2.2**
Record:
- Before: an RPL machine with only that rt722 address walks the table,
  misses every ADR check, and is not selected.
- After: `rpl_rt722_only` matches link 0 and selects `sof_sdw` with
  `sof-rpl-rt722-l0.tplg`.
- The new row sits after the 4-link and 3-link rows and before `rpl_rvp`
  / `rpl_sdca_rvp` (both link 0, different codecs). Probe path only.

**Step 2.3**
Record: [hardware ID / board match] The ADR `0x000030025D072201` decodes
with the in-tree masks (`include/linux/soundwire/sdw.h`) to link 0,
version 3, mfg `0x025d`, part `0x722`. Three endpoints (0, 1, 2) match
the existing rt722 DAI set: jack, amp, dmic. Same shape as the MTL and
LNL `rt722_0_single_adr` entries already in this tree.

**Step 2.4**
Record: Obviously correct and minimal.
`snd_soc_acpi_sdw_link_slaves_found()` requires mfg, part, link, and
`sdw_version` to match, so rt711/rt714/cs42l43 rows cannot select this
entry and this entry cannot select them. Regression risk is limited to
boards that actually enumerate this ADR. No locking, no refcount, no
userspace ABI.

## Phase 3: Git history

**Step 3.1**
Record: The file was added by `5f3db54cfbc2` (2022-08-16, “add ACPI
matching tables for Raptor Lake”). At `v7.3.6` the link-0 sentinel is
still `rpl_rvp` (`5f3db54cfbc2` / later tplg rename). There has never
been an rt722 row on this table. The gap is as old as the RPL table.

**Step 3.2**
Record: No Fixes: tag. Nothing to follow. The missing row was never
introduced by a later buggy commit; the configuration was simply never
listed.

**Step 3.3**
Record: Recent history of this file is older match additions
(`rt711-l0-rt1316-l12`, cs42l43, “add missing empty item”). Upstream
`003443a318c7` is one standalone patch. The local range-diff against
that commit changes only the commit message. It applies as +45 on
`v7.3.6`.

**Step 3.4**
Record: Bard Liao is a regular Intel SoundWire/ASoC author (also
reviewed the 2023 MTL rt722 match). Kai Vehmanen reviewed this patch.
Mark Brown applied it. No sibling RPL rt722 patches sit next to it.

**Step 3.5**
Record: No prerequisite commit. `v7.3.6` already has
`SND_SOC_RT722_SDCA_SDW`, `rt722-sdca.c`, and `soc_sdw_utils.c` entry
`part_id = 0x722`, `version_id = 3`, `dai_num = 3`. `pci-tgl.c` already
points `rpl_desc` and `rpls_desc` at
`snd_soc_acpi_intel_rpl_sdw_machines`. Standalone.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig` found one revision, v1, applied as `003443a318c7`.
Thread: https://patch.msgid.link/20261210055136.3908364-1-yung-
chuan.liao@linux.intel.com. Mark Brown applied it to `broonie/sound.git
for-7.4`. No NAK, no requested changes, no stable nomination in the
thread.

**Step 4.2**
Record: To: Mark Brown, Takashi Iwai. Cc: `linux-sound`, Bard Liao,
Peter Ujfalusi, Deep Harsora (Dell). Maintainer path is the normal ASoC
one. The Dell Cc is the only product hint in the thread.

**Step 4.3**
Record: No bugzilla, syzbot, or Reported-by. The report is the patch
itself: this link-0 rt722 configuration has no machine row.

**Step 4.4**
Record: Not a series. `b4 dig -a` shows only v1. No companion patch is
required for the match table.

**Step 4.5**
Record: The saved thread has no stable discussion. A lore stable search
returned HTTP 403, so a separate stable-list thread was not read.

## Phase 5: Call chain

**Step 5.1**
Record: No function bodies change. Data added to
`snd_soc_acpi_intel_rpl_sdw_machines[]`.

**Step 5.2**
Record: That array is `alt_machines` for Raptor Lake and Raptor Lake-S
in `sound/soc/sof/intel/pci-tgl.c`. `hda_machine_select()` calls
`hda_sdw_machine_select()` when I2S did not match, no external HDA codec
is present, and ALH/SoundWire is enabled. Probe path, every boot on that
hardware.

**Step 5.3**
Record: On a hit, SOF binds `sof_sdw` and requests `sof-rpl-
rt722-l0.tplg`. Codec DAIs come from the existing rt722 row in
`soc_sdw_utils.c` (`rt722-sdca-aif1/2/3`).

**Step 5.4**
Record: Reachable from normal RPL probe, not from an unprivileged
syscall. RPL/RPL-S chip info is `SOF_INTEL_CAVS_2_5` (`tgl_chip_info` /
`adls_chip_info`). `hda_sdw_machine_select()` returns NULL for anything
older than `SOF_INTEL_ACE_2_0` when no static row matches, so the Lunar
Lake-and-later function-topology fallback does not cover RPL. The log
path is “No SoundWire machine driver found” and then “No matching ASoC
machine driver found”.

**Step 5.5**
Record: The same three-endpoint, single-codec rt722 row already exists
for MTL (`ed99878462cc`, 2023) and LNL (`7fa43af5b4cc`, 2024), both
present in `v7.3.6`. ARL and PTL have different rt722-plus-amp rows,
also already in this tree.

## Phase 6: This tree

**Step 6.1**
Record: Checkout is `v7.3.6-9106-gd1461b6bd0c5b`, Makefile `7.3.6`
(`Baby Opossum Posse`). `v7.3.6` has the RPL file and no `rt722` string
in it. Upstream `003443a318c7` is in `v7.4` (2026-12-20) and not in
`v7.3` through `v7.3.10`. The table this commit edits is the one in this
tree.

**Step 6.2**
Record: Clean apply. `git diff v7.3.6` for this change is the same +45
lines. Surrounding `rpl_rvp` context matches the hunk. No backport edit
required.

**Step 6.3**
Record: No other RPL rt722 match in `v7.3.6` or in `v7.3.10`. Nothing
else in this tree implements the same ID.

## Phase 7: Subsystem

**Step 7.1**
Record: [ASoC Intel SOF / ACPI machine match] [IMPORTANT]. It affects
Raptor Lake machines with this codec, not every user.

**Step 7.2**
Record: The RPL match file has been stable for years (origin 2022, last
pre-existing touch 2024). rt722 support on newer Intel platforms has
been in-tree since 2023. This is a missing ID on a mature table, not a
new subsystem.

## Phase 8: Impact and risk

**Step 8.1**
Record: Platform- and codec-specific. Raptor Lake / Raptor Lake-S,
SoundWire link 0, single rt722 SDCA version 3, no I2S codec and no
external HDA codec. Dell was on the submission Cc list.

**Step 8.2**
Record: Every boot of that hardware. Not a race. Not triggerable by an
unprivileged user as an attack; the machine simply never binds.

**Step 8.3**
Record: [no SoundWire audio; probe does not find a machine driver] [HIGH
for those machines, not a panic or corruption]. `CAVS_2.5` cannot use
the ACE 2.0+ default machine, so there is no in-kernel substitute.

**Step 8.4**
Record: Benefit is high for those boards (audio binds through the driver
that already knows rt722). Risk is very low: 45 lines of const data,
unique ADR, placed after more-specific multi-link rows. The topology
name is firmware, same as every other row in this table.

## Phase 9: Synthesis

**Step 9.1**
For: existing codec driver and `sof_sdw` profile; RPL has no generic
fallback; unique address; same pattern as MTL/LNL already shipped in
7.3.6; reviewed and applied by the ASoC maintainer; present in mainline
v7.4; applies cleanly; Dell Cc.

Against: not a crash, leak, or CVE. It adds support rather than
repairing a logic error. No user bug report beyond the patch. The
firmware file `sof-rpl-rt722-l0.tplg` is not in this kernel tree.

Unresolved: whether that topology filename is already in the firmware
package distros ship (not verifiable here). That does not change the
kernel match; every neighboring row has the same split.

**Step 9.2**
1. Obviously correct and tested? PASS. Static copy of the in-tree
   MTL/LNL rt722 row; ADR fields decode to the stated
   link/version/mfg/part; maintainer applied it with no review changes.
2. Fixes a real bug that affects users? PASS. Those RPL boards do not
   bind `sof_sdw`, so the rt722 codec never comes up.
3. Important issue? PASS as device-ID / board enablement. Severity is
   lost audio on that hardware, not a crash or corruption.
4. Small and contained? PASS. +45 in one file, under the 100-line stable
   limit.
5. No new features or APIs? PASS. No new driver, syscall, parameter, or
   structure. New ID row only.
6. Applies to this tree? PASS. Identical +45 against `v7.3.6`;
   dependencies are already in `v7.3.6`.

**Step 9.3**
Record: Device-ID / ACPI machine-match addition for a driver that
already exists (`sof_sdw` + rt722 SDCA). Same class as the other Intel
SoundWire match rows stable kernels already carry.

**Step 9.4**
This 7.3.6 tree already probes RPL SoundWire through
`snd_soc_acpi_intel_rpl_sdw_machines` and already drives rt722 version 3
on other platforms. Without this row, a link-0-only rt722 board stops in
`hda_sdw_machine_select()` because RPL is `SOF_INTEL_CAVS_2_5`. The
patch is the ID that table is missing. It does not alter any other
match.

Verification:
- [Phase 1] Parsed subject and tags from `003443a318c7` / local
  `342a6c4176a01`. Reviewed-by Kai Vehmanen; Link msgid
  `20261210055136.3908364-1`; no Fixes, Reported-by, or Cc: stable.
- [Phase 1] `b4` mbox shows Cc `Deep.Harsora@Dell.com`.
- [Phase 2] `git show --numstat 003443a318c7`: 45 insertions, 0
  deletions, one file. ADR `0x000030025D072201` matches `SDW_*` masks:
  link 0, version 3, mfg `0x025d`, part `0x722`.
- [Phase 3] File added in `5f3db54cfbc2` (2022-08-16). `git blame
  v7.3.6` shows the insertion point still the 2022 `rpl_rvp` row. No
  Fixes target.
- [Phase 3] `v7.3.6` already has `part_id = 0x722` / `version_id = 3` in
  `sound/soc/sdw_utils/soc_sdw_utils.c`, `SND_SOC_RT722_SDCA_SDW` in
  Kconfig, and `alt_machines = snd_soc_acpi_intel_rpl_sdw_machines` in
  `pci-tgl.c`.
- [Phase 3] Range-diff of upstream vs the prepared commit: code hunks
  identical.
- [Phase 4] `b4 dig -c 003443a318c7`: single v1, lore msgid above. `b4
  dig -a`: no later revision. `b4 dig -w`: Brown, Iwai, linux-sound,
  Ujfalusi, Dell. Mark’s apply reply targets `for-7.4`. No NAK.
- [Phase 4] Lore stable search: HTTP 403, not read.
- [Phase 5] Callers: `hda_machine_select()` → `hda_sdw_machine_select()`
  in `sound/soc/sof/intel/hda.c`. RPL `hw_ip_version` is
  `SOF_INTEL_CAVS_2_5` (`sound/soc/sof/intel/tgl.c`, `shim.h`). Fallback
  at `hda.c` returns NULL when `hw_ip_version < SOF_INTEL_ACE_2_0`.
- [Phase 5] MTL rt722 match `ed99878462cc` (2023-11-27) and LNL
  `7fa43af5b4cc` (2024-02-08) are the same three-endpoint pattern.
- [Phase 6] `git describe HEAD`: `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `VERSION=7 PATCHLEVEL=3 SUBLEVEL=6`. `git grep rt722 v7.3.6 --
  sound/soc/intel/common/soc-acpi-intel-rpl-match.c`: no match. Same for
  `v7.3.10`. `git merge-base --is-ancestor 003443a318c7 v7.4`: ancestor.
  Not an ancestor of `v7.4-rc1` or of `v7.3.6`.
- [Phase 6] `git diff --stat v7.3.6 <commit> -- soc-acpi-intel-rpl-
  match.c`: +45, context matches.
- [Phase 8] Failure mode verified in `hda.c`: unmatched RPL SoundWire
  logs “No SoundWire machine driver found” and does not build the
  default machine.
- UNVERIFIED: Whether `sof-rpl-rt722-l0.tplg` is already published in
  the SOF firmware repo. Not present in this kernel tree; not used as a
  reason to reject the match.

**YES**

 .../intel/common/soc-acpi-intel-rpl-match.c   | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/sound/soc/intel/common/soc-acpi-intel-rpl-match.c b/sound/soc/intel/common/soc-acpi-intel-rpl-match.c
index b83ac2e6337cf..e798e88da8f3c 100644
--- a/sound/soc/intel/common/soc-acpi-intel-rpl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-rpl-match.c
@@ -57,6 +57,27 @@ static const struct snd_soc_acpi_endpoint cs42l43_endpoints[] = {
 	},
 };
 
+static const struct snd_soc_acpi_endpoint rt722_endpoints[] = {
+	{
+		.num = 0,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{
+		.num = 1,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{
+		.num = 2,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
 static const struct snd_soc_acpi_adr_device cs42l43_0_adr[] = {
 	{
 		.adr = 0x00003001FA424301ull,
@@ -192,6 +213,15 @@ static const struct snd_soc_acpi_adr_device rt714_3_adr[] = {
 	}
 };
 
+static const struct snd_soc_acpi_adr_device rt722_0_single_adr[] = {
+	{
+		.adr = 0x000030025D072201ull,
+		.num_endpoints = ARRAY_SIZE(rt722_endpoints),
+		.endpoints = rt722_endpoints,
+		.name_prefix = "rt722"
+	}
+};
+
 static const struct snd_soc_acpi_link_adr rpl_cs42l43_l0[] = {
 	{
 		.mask = BIT(0),
@@ -373,6 +403,15 @@ static const struct snd_soc_acpi_link_adr rpl_sdw_rt1316_link12_rt714_link0[] =
 	{}
 };
 
+static const struct snd_soc_acpi_link_adr rpl_rt722_only[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt722_0_single_adr),
+		.adr_d = rt722_0_single_adr,
+	},
+	{}
+};
+
 static const struct snd_soc_acpi_link_adr rpl_sdca_rvp[] = {
 	{
 		.mask = BIT(0),
@@ -545,6 +584,12 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_rpl_sdw_machines[] = {
 		.drv_name = "sof_sdw",
 		.sof_tplg_filename = "sof-rpl-rt711-l2-rt1316-l01.tplg",
 	},
+	{
+		.link_mask = BIT(0),
+		.links = rpl_rt722_only,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-rpl-rt722-l0.tplg",
+	},
 	{
 		.link_mask = 0x1, /* link0 required */
 		.links = rpl_rvp,
-- 
2.53.0

