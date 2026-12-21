Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873458;
	b=sFhBkNZuHKOdUFXkrB/AK1uS3hS6Uz90ZeY9oFpIYWlmFtHblvAfhKHv0Fl8iJyyviq8
	 N+Kuw6+OVWzgrU4FkuEvXg5iWUlibd44PZcPYXTUVqyVO39DwGc3prC+ZmLgA9YW4PF/m
	 EsWChJJ7hukZUool2Of49AWRbjPFbPnI7OB0XKcf2gaJvqylB8LQLZ0A9h0TXTjeaxJ7j
	 fq19PDgNdbKLYyoXJS/iR/9KVCtJevri7EPZTU4qA6mhVxri/eAodr5iYEsV5f5Ti+HKk
	 zQPWIC4jBKF/XMAyAgEJfD4mX2HlDDHOBIUl9yZlqZ6yb7ajD9TMmIcW6JJ80J/gzqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=AGLpUZwIkShfuxEW3UE+RYEKYn7OsGZgFfRTVQRSAH8=;
	b=iCxJ6s87MvpHM080c/bywzG6RSar70GcOSx6dTZvsC7sX3OPnVGVB+LdsykaAxEhFdO+
	 yXu7AFLCalTAsB3rjt0DjjODJu/VBtJd7j/kBgljASoXhppVbOq7AHbD2+MuiPoKI/mB5
	 KCuE4T7Mq55gjkcKFCajtLDXiux7t49e0z2M/ku11BwBwVZZMcYtl+4h881Ed16K/mFER
	 hbCKgP7rsTyetq1oW5e9vVwo4ViS9HpOPEVpNQe7rXe6lY50lzfydyK9iXss/gEPJRHt3
	 LptcxCfjkuVPG97cvWZBJHf4uGZRuXf3Evx3vRK66E2Sy/CRZRIUbHt46Pvxe0zgePw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+BLXEnN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFBB6081B87;
	Mon, 21 Dec 2026 17:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+BLXEnN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FAAF1F000DA;
	Mon, 21 Dec 2026 17:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873457;
	bh=AGLpUZwIkShfuxEW3UE+RYEKYn7OsGZgFfRTVQRSAH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f+BLXEnN/QZRf5gcLVmL5omDNgCNhiWRyMnG6B8nQWpuVw+ppIHOcrYAcuXU4gFwU
	 aHjsuBQrBbmroJga3g11UP6dAnzE7ibJUesvrgyz1TlrzBcISr5M43Q2Tgsyc8aKPj
	 fPFgWla3+YEe64XoVxLZ561cILJvypEipaHBabiaqgX88/BtaJ2N2WQA/OaoHYVW5i
	 cwZkWCHYPX8jbORuwbwk7bIpKyTRlLeyA1WcT6EXhuIgN6oBzDpa1p7aeN5TkoWbvf
	 0s1ozYKBnea9uW5Xq0hywZ8yv3tZa8+wqmH/Hka72R69cTD8WdLMBqDXtNka0lRkqG
	 NNqPpbXnxUyrg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: JJ Gault <jgault87@gmail.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	cezary.rojewski@intel.com,
	pierre-louis.bossart@linux.intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: Intel: soc-acpi-intel-arl-match: Add RT713 + dual RT1320 support
Date: Mon, 21 Dec 2026 11:50:54 -0500
Message-ID: <20261221171316.1184659-139-sashal@kernel.org>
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

From: JJ Gault <jgault87@gmail.com>

[ Upstream commit 51dc835b59caca983ed27065233be4b81cd8ac14 ]

Add a SoundWire machine-driver match entry for boards with an RT713
(SDCA "VB" jack/dmic variant) on link 0 and two RT1320 speaker amps
sharing link 2 (distinguished by unique_id 0/1, left/right).

This exact codec pairing is already supported on Panther Lake
(ptl_sdw_rt713_vb_l2_rt1320_l13) and Lunar Lake
(lnl_sdw_rt713_vb_l2_rt1320_l13); Arrow Lake was missing the
corresponding entry, so affected boards fell back to the generic
skl_hda_dsp_generic driver and only exposed HDMI outputs.

Confirmed on an MSI Raider 16 Max HX B2WI (MS-2651): the kernel now
correctly identifies the hardware and no longer falls back to the
generic HDA driver.

No dedicated topology has been built for this link0/link2 layout yet,
so sof_tplg_filename is set to a placeholder ("sof-arl-dummy.tplg")
rather than pointing at an existing but unrelated topology, per review
feedback.

Signed-off-by: JJ Gault <jgault87@gmail.com>
Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Link: https://patch.msgid.link/20261002011532.3468261-3-yung-chuan.liao@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this commit to 7.3.6 (**YES**). It adds one ACPI
match-table entry for an existing driver, so it falls under the device-
ID/quirk exception. Without it, the MSI Raider 16 Max HX B2WI has no
speakers, headphone jack or mic on this tree. Every symbol and helper
the entry uses already exists here, and the patch applies cleanly on its
own.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem is `ASoC: Intel: soc-acpi-intel-
  arl-match`; the verb is "Add"; it adds a SoundWire machine match for
  RT713 (VB) on link 0 plus two RT1320 amps on link 2 for Arrow Lake.
- **1.2 Tags.** Record: SoB from JJ Gault (author), Bard Liao (Intel
  SoundWire/SOF developer) and Mark Brown (ASoC maintainer); `Link:` to
  patch.msgid.link `20261002011532.3468261-3`. There are no Reported-by,
  Tested-by, Fixes or Cc: stable tags.
- **1.3 Body.** Record: ARL boards with this codec pairing fall back to
  `skl_hda_dsp_generic` and expose only HDMI outputs. The same pairing
  is already supported on PTL and LNL. The author confirmed the fix on
  an MSI Raider 16 Max HX B2WI (MS-2651). The topology name is a "dummy"
  placeholder, per review feedback.
- **1.4 Hidden fix?** Record: yes, in effect. It is phrased as "add
  support", but it is the same kind of change as a device-ID or quirk
  addition: audio is missing on a shipping laptop.

## Phase 2: Diff analysis

- **2.1 Inventory.** Record: one file, about 70 lines added, nothing
  removed. It adds data only: the `jack_dmic_endpoints[]`,
  `rt713_vb_0_adr[]`, `rt1320_2_lr_adr[]` and
  `arl_rt713_vb_l0_rt1320_l2[]` tables and one `snd_soc_acpi_mach`
  entry. No functions change.
- **2.2 Before and after.** Record: before, SOF's machine select finds
  no match and the board falls back to HDA generic (HDMI only). After,
  the board matches the `sof_sdw` entry, but only if a device in the
  RT712-VB family is present (`machine_check`).
- **2.3 Category.** Record: (h) hardware enablement through a match-
  table entry.
- **2.4 Quality.** Record: it mirrors the existing LNL
  `lnl_sdw_rt713_vb_l2_rt1320_l13` and PTL entries. Two things limit
  mis-matching on other boards:
  - Matching needs all four conditions: link 0 and link 2 present, RT713
    at 0x713 on link 0, RT1320 with uid 0 and uid 1 on link 2, and the
    VB `machine_check`.
  - The new entry sits before `arl_rt722_l0_rt1320_l2`, but RT722 boards
    cannot match it because their part ID differs.

## Phase 3: Git history

- **3.1 Blame.** Record: not applicable, nothing is modified. The file
  has existed since ARL support was added and has had many similar entry
  additions (`f193fb888d1da`, `242200c297030`, `25b905940832c`).
- **3.2 Fixes: tag.** Record: none, so there is no target to follow.
- **3.3 Related commits.** Record: this is patch 2/2. Patch 1/2 ("add
  rt712 on link 0 config", `d25ac9e30cab5`) is an independent entry. The
  upstream commit is `51dc835b59cac`, found in linux-next/master.
- **3.4 Author.** Record: an external contributor, submitted through
  Bard Liao (Intel) and applied by Mark Brown.
- **3.5 Dependencies.** Record: every symbol the patch uses exists in
  this tree:
  - `spk_l_endpoint`, `spk_r_endpoint`, `sof_sdw_get_tplg_files`
  - `snd_soc_acpi_intel_sdca_is_device_rt712_vb`
  - the SDCA VB quirk, which covers part ID 0x713
  - `sof_sdw` codec info for rt713
  - SOF "dummy" topology handling, from `99c159279c6df` (already here)

## Phase 4: Mailing list

- **4.1 Thread.** Record: `b4 dig -a` finds a single revision (v1,
  2026-10-02). Mark Brown's b4-ty reply says it was applied to
  `broonie/sound for-7.4`. The thread has no objections.
- **4.2 Reviewers.** Record: the patch went through the Intel SoundWire
  developer (Bard Liao) and the ASoC maintainer (Mark Brown).
- **4.3 Bug report.** Record: no separate report; the hardware
  confirmation is in the commit message. The author has no posts on
  lore, so the earlier review the message mentions is unverified.
- **4.4 Series.** Record: 2/2 does not depend on 1/2.
- **4.5 Stable list.** Record: `lei` finds no prior discussion of this
  patch on the stable list.

## Phase 5: Code semantics

- **5.1–5.3 Functions and callees.** Record: no functions change. The
  table is `alt_machines` for both `arl_desc` and `arl_s_desc`
  (`sound/soc/sof/intel/pci-mtl.c:64,94`) and is walked in
  `sound/soc/sof/intel/hda.c:1348-1380`.
- **5.4 Reachability.** Record: the table is read at boot during SOF
  probe on ARL. ARL uses `mtl_chip_info` with `SOF_INTEL_ACE_1_0`. The
  generic SoundWire machine fallback only runs on `ACE_2_0` and later
  (`hda.c:1400-1401`), so on ARL this table entry is the only way the
  board gets SoundWire audio.
- **5.5 Similar patterns.** Record: the same pairing already exists for
  LNL (`soc-acpi-intel-lnl-match.c:654,803`) and PTL (`ptl-
  match.c:346,469`).

## Phase 6: Local tree

- **6.1 Code present?** Record: yes, the tree is v7.3.6 and the file and
  all prerequisites exist.
- **6.2 Apply.** Record: `git apply --check` succeeds; hunk 4 lands with
  a -9 line offset because the absent 1/2 and SN624x entries shift it.
- **6.3 Already fixed?** Record: no; this entry is not in the tree.

## Phase 7: Subsystem

- **7.1–7.2** Record: ASoC Intel SOF match tables, a peripheral area
  that is actively developed and regularly gains board entries.

## Phase 8: Impact and risk

- **8.1–8.3 Who is affected and how badly.** Record: owners of this ARL
  laptop. Built-in speakers, headphone jack and mic do not work; only
  HDMI audio does. Severity is medium-high for those users, since it is
  a functional hardware failure rather than a crash.
- **8.4 Risk.** Record: very low. It is data only, and the strict match
  conditions keep it off other boards.
  - One edge case: if the installed sof-firmware is so old that it has
    no function topologies at all, the "dummy" name gives "Function
    topology is required, please upgrade sof-firmware". That is the same
    behaviour as mainline, and the SOF code for it is already in this
    tree.

## Phase 9: Synthesis

- **Evidence for:** it fixes non-working internal audio on real hardware
  and is confirmed on the device; it is an exception-category table
  entry; the infrastructure is present; it applies cleanly; the
  maintainer applied it.
- **Evidence against:** it is not a crash fix; it relies on users having
  a reasonably current sof-firmware; it was queued for 7.4 rather than
  the fixes branch.
- **Stable rules checklist:**
  1. Obviously correct and tested: PASS (mirrors LNL/PTL, confirmed on
     hardware).
  2. Fixes a real bug: PASS (audio missing on a shipping laptop).
  3. Important: PASS, as a hardware-enablement exception.
  4. Small and contained: PASS (about 70 lines of data, one file).
  5. No new features or APIs: PASS (table entry only).
  6. Applies to this tree: PASS.
- **Exception category:** hardware match/quirk entry for an existing
  driver.

## Verification

- [Phase 1] Read the commit message from `git show 51dc835b59cac`. No
  Reported-by, Tested-by, Fixes or Cc: stable tags.
- [Phase 3] `git describe HEAD` gives v7.3.6. Listed the file's history;
  `3f17f5a1e2b2b` (function topology by default) is in the tree.
- [Phase 3] Grepped the file: `spk_l_endpoint`, `spk_r_endpoint`,
  `rt1320_2_single_adr` and the `rt712_vb` `machine_check` all exist.
- [Phase 3] Located the upstream commit on linux-next/master, together
  with sibling `d25ac9e30cab5`.
- [Phase 4] `b4 dig -a`: one revision. Mbox reviewed: cover letter plus
  Mark Brown's "Applied … for-7.4"; no objections.
- [Phase 4] `lei` searches for the author's address and on the stable
  list both returned 0 matches.
- [Phase 5] `sdca_device.c:65-68`: the RT712_VB quirk accepts part ID
  0x713. `soc_sdw_utils.c:385` has the rt713 codec info.
- [Phase 5] `hda.c:1348-1401` (machine select): every listed device must
  be present, and the generic fallback is limited to `ACE_2_0` and
  later. `pci-mtl.c` and `mtl.c` show ARL is `ACE_1_0`.
- [Phase 5] `topology.c:2528-2560` and `fw-file-profile.c:72` handle
  "dummy" topology names; `99c159279c6df` is an ancestor of HEAD.
- [Phase 6] `git apply --check` of the upstream diff succeeds (offset -9
  on hunk 4).
- UNVERIFIED: the earlier review feedback the commit message refers to,
  and which sof-firmware version ships the needed function topologies
  for this exact layout.

**YES**

 .../intel/common/soc-acpi-intel-arl-match.c   | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/sound/soc/intel/common/soc-acpi-intel-arl-match.c b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
index 5a088005b2219..7cb5100cef7f3 100644
--- a/sound/soc/intel/common/soc-acpi-intel-arl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
@@ -70,6 +70,23 @@ static const struct snd_soc_acpi_endpoint jack_amp_g1_dmic_endpoints[] = {
 	},
 };
 
+static const struct snd_soc_acpi_endpoint jack_dmic_endpoints[] = {
+	/* Jack Endpoint */
+	{
+		.num = 0,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	/* DMIC Endpoint */
+	{
+		.num = 1,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
 static const struct snd_soc_acpi_adr_device cs35l56_2_lr_adr[] = {
 	{
 		.adr = 0x00023001FA355601ull,
@@ -301,6 +318,35 @@ static const struct snd_soc_acpi_adr_device rt1320_2_single_adr[] = {
 	}
 };
 
+/*
+ * MSI Raider 16 Max HX B2WI (MS-2651): RT713 (jack/dmic, "VB" SDCA variant)
+ * on link 0, two RT1320 speaker amps sharing link 2 (unique_id 0 = left,
+ * unique_id 1 = right).
+ */
+static const struct snd_soc_acpi_adr_device rt713_vb_0_adr[] = {
+	{
+		.adr = 0x000030025D071301ull,
+		.num_endpoints = ARRAY_SIZE(jack_dmic_endpoints),
+		.endpoints = jack_dmic_endpoints,
+		.name_prefix = "rt713"
+	}
+};
+
+static const struct snd_soc_acpi_adr_device rt1320_2_lr_adr[] = {
+	{
+		.adr = 0x000230025D132001ull,
+		.num_endpoints = 1,
+		.endpoints = &spk_l_endpoint,
+		.name_prefix = "rt1320-1"
+	},
+	{
+		.adr = 0x000231025D132001ull,
+		.num_endpoints = 1,
+		.endpoints = &spk_r_endpoint,
+		.name_prefix = "rt1320-2"
+	}
+};
+
 static const struct snd_soc_acpi_link_adr arl_n_mrd_es9356_link1[] = {
 	{
 		.mask = BIT(1),
@@ -454,6 +500,20 @@ static const struct snd_soc_acpi_link_adr arl_rt711_l0_rt1316_l3[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_link_adr arl_rt713_vb_l0_rt1320_l2[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt713_vb_0_adr),
+		.adr_d = rt713_vb_0_adr,
+	},
+	{
+		.mask = BIT(2),
+		.num_adr = ARRAY_SIZE(rt1320_2_lr_adr),
+		.adr_d = rt1320_2_lr_adr,
+	},
+	{}
+};
+
 static const struct snd_soc_acpi_link_adr arl_rt722_l0_rt1320_l2[] = {
 	{
 		.mask = BIT(0),
@@ -569,6 +629,14 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_arl_sdw_machines[] = {
 		.sof_tplg_filename = "sof-arl-cs42l43-l0-cs35l56-l2.tplg",
 		.get_function_tplg_files = sof_sdw_get_tplg_files,
 	},
+	{
+		.link_mask = BIT(0) | BIT(2),
+		.links = arl_rt713_vb_l0_rt1320_l2,
+		.drv_name = "sof_sdw",
+		.machine_check = snd_soc_acpi_intel_sdca_is_device_rt712_vb,
+		.sof_tplg_filename = "sof-arl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
 	{
 		.link_mask = BIT(0) | BIT(2),
 		.links = arl_rt722_l0_rt1320_l2,
-- 
2.53.0

