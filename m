Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874512;
	b=X0tBHykdiBJrdCqBskPM5DEDluPDFloyKUKBNpdqD3ZlCjs7AiuiEPmrjeytoxKJkqd4
	 MaEa3JKSa/uydCSjLO+uWf5RA2w8471nSwhFj9WQC0ymsAhWxQYbFQuaAZm1E44DdwgO5
	 0Q0/C40zmjM/NlNsZv7u8MzL25Ayx6IRevzXGm5k7Cd0lI+C6IuLooVOad7hfREDcBlre
	 eZDw3bwrAYK91BKPEm+hegu0HnZxQ148Lpup9i/qcQumCFVR1IHV15Wn2AGMPkbLxdrfi
	 qMDYiwJTTKpfBuiT6KSi5fxyHOz1UbGMd1dA6uFYbdyYxl8dyyURem42ScQon+P/Yyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=0Brir6d70JJLCn/Gud0dfgyNFVIQz71/GSNfot7xJoE=;
	b=qphkGUjzmFRi5PGX+DOoymJxGpJP7kGbpzeU0VR8XTG3h0xRRnk9tcl7KvqdnhU77Vdd
	 cGzmyVEmlQIAHINYe6UQWgqFQ47y8cHX5WMQ5+LnWqs/0KIc33zgZUOxs5cO0uxURId+f
	 UpptOgr2tqYQu0WWFhLDFYksjjNQ7XrzgmIMKdGlCnNHvIXqj6hpvaNJyJWP/l68ZwacJ
	 04Ad+HLTwQ/LVJlZBe9gemaBMkMKf0Aj8A+eFh/ewjYBVYzfo0KxVN0wI1WAEBmy3Gni9
	 1xESG4zkJKzWe2wkds7gAMrowmDa1hqmfKM1z/ydW/oQYVgWP9N6TnQ5OnkInNgyprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAHiMNMu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47D6607F387;
	Mon, 21 Dec 2026 17:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAHiMNMu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97CB61F000DB;
	Mon, 21 Dec 2026 17:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874512;
	bh=0Brir6d70JJLCn/Gud0dfgyNFVIQz71/GSNfot7xJoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SAHiMNMuDnHtSNyi0C1bJqi4ak8VCXILyn1BK2U5bsTrZHcE4M6MfcMxUpYr8fODW
	 WhsopqZn64JQ2cPyC39iCQ1oKqwzJozlewSBzSFGigCPDp4hq8o/kTJrXWMn4ox4Hc
	 P/3T4P4FRTqBo2AgSjWZvHLE3d0shlzwyWZdmBg2LE7kZHXHGgw7DYhzaxEraEf2i3
	 rdGP3bB7yoPk5f8QKrbJ84AagKgASXozbukLHX72xEojrktg3kzpRrxSn1hh/AYvRz
	 YBX9U8y5v3LjlqrDrN5Ic2K80RbWJYF8/v+bZFZRlpu7kdFsArBjyP2CW+DSmqE/5E
	 h2MFjCAwohoEQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
	Patrick Daether <daether@pd-digital.de>,
	=?UTF-8?q?P=C3=A9ter=20Ujfalusi?= <peter.ujfalusi@linux.intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	cezary.rojewski@intel.com,
	pierre-louis.bossart@linux.intel.com,
	liam.r.girdwood@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: soc-acpi-intel-arl-match: add rt712 on link 0 config
Date: Mon, 21 Dec 2026 12:00:25 -0500
Message-ID: <20261221171316.1184659-710-sashal@kernel.org>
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

From: Bard Liao <yung-chuan.liao@linux.intel.com>

[ Upstream commit d25ac9e30cab579c1c99b8f541e092b40ee53012 ]

Add rt712 on link 0 configuration on ARL platform. Export all supported
endpoints and the endpoint will be skipped if it is not listed in the
SDCA DisCo table.

Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Tested-by: Patrick Daether <daether@pd-digital.de>
Reviewed-by: Péter Ujfalusi <peter.ujfalusi@linux.intel.com>
Link: https://patch.msgid.link/20261002011532.3468261-2-yung-chuan.liao@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: ASoC: soc-acpi-intel-arl-match: add rt712 on link 0 config
(upstream d25ac9e30cab5)

The local tree is **v7.3.6**. The commit adds one SoundWire machine-
match entry so that Arrow Lake laptops with only an RT712 codec on
SoundWire link 0 get a working sound card. Today in v7.3.6 those
machines match nothing, and the fallback that would cover them is
disabled on Arrow Lake (ARL). It is a 16-line, data-only change, in the
same category as a device-ID or quirk addition, and it applies cleanly.

### Phase 1: Commit message
- **1.1** Record: subsystem `ASoC: soc-acpi-intel-arl-match`; verb
  "add"; it adds an RT712-on-link-0 match configuration for ARL.
- **1.2** Record: tags are SoB Bard Liao (Intel SOF/SoundWire
  developer), **Tested-by: Patrick Daether** (a tester outside Intel),
  Reviewed-by: Péter Ujfalusi (Intel SOF), Link to the patch.msgid, and
  SoB Mark Brown (ASoC maintainer). There is no Fixes:, Reported-by: or
  Cc: stable, which is expected for this review.
- **1.3** Record: the body says to "export all supported endpoints; an
  endpoint is skipped if it is not listed in the SDCA DisCo table". It
  describes no symptom. The user-visible effect only shows up in the
  code (Phase 5): without the entry, these machines get no SoundWire
  audio card.
- **1.4** Record: this is hardware enablement for an existing driver and
  codec, not a disguised bug fix. Functionally it behaves like a device-
  ID or quirk entry.

### Phase 2: Diff
- **2.1** Record: one file, +16/−0. It adds a static `arl_rt712_l0[]`
  link table and one `snd_soc_acpi_intel_arl_sdw_machines[]` entry,
  placed after `arl_cs42l43_l2_cs35l56_l3` and before `arl_cs42l43_l0`.
  Classification: surgical, data only.
- **2.2** Record: before the patch, an ARL machine with RT712 on link 0
  and no RT1320 on link 3 matched no entry. After it, the machine
  matches the new entry: `drv_name` "sof_sdw", topology `sof-arl-
  dummy.tplg`, with function topologies via `sof_sdw_get_tplg_files`.
- **2.3** Record: category (h), a hardware-enablement match-table entry.
  It reuses the existing `rt712_0_agg_adr`, which has three endpoints
  (jack, amp, DMIC).
- **2.4** Record: the change is obviously correct and is an exact copy
  of the pattern already used in this table.
  - The only regression path would be a board that matches a *later*
    entry today and also has RT712 on link 0. I checked:
    - `arl_cs42l43_l0`, `arl_rvp` and `arl_sdca_rvp` all need a
      different codec on link 0.
    - `arl_cs42l43_l2` and es9356-on-link-1 would mean a second headset
      codec, which is implausible.
  - The RT712-VB + RT1320 entry comes earlier, so it still wins. An
    RT712-VA + RT1320 board, which matches nothing today, would now get
    a partial card (no amps) instead of no card.

### Phase 3: Git history
- **3.1** Record: `rt712_0_agg_adr` and `arl_rt712_l0_rt1320_l3` came
  from 242200c297030, and the context entries from 3f17f5a1e2b2b. Both
  are in v7.3. The file blob at HEAD is 1033f2d45c8ab, which is exactly
  the patch's pre-image.
- **3.2** Record: there is no Fixes: tag, so there is no target to
  follow.
- **3.3** Record: upstream order is 3f17f5a1e2b2b → 32f9c551a91a3
  (SN624x entries) → **d25ac9e30cab5** → 51dc835b59cac (RT713 + dual
  RT1320, patch 2/2). The commit needs neither 32f9c551a91a3 nor 2/2;
  the upstream patch passes `git apply --check` on HEAD.
- **3.4** Record: Bard Liao is a regular Intel author of these match
  tables (242200c297030 and 3f17f5a1e2b2b are both his).
- **3.5** Record: everything it relies on is in this tree:
  - `sof_sdw_get_tplg_files` (`sound/soc/intel/common/sof-function-
    topology-lib.c:31`).
  - The "dummy" no-fallback logic (`sound/soc/sof/topology.c:2525-2560`,
    `sound/soc/sof/fw-file-profile.c:72`).
  - SDCA endpoint skipping, `is_sdca_endpoint_present`
    (`sound/soc/sdw_utils/soc_sdw_utils.c:1975`, `:2137`).
  - The rt712 codec_info entry (`soc_sdw_utils.c:324`).

### Phase 4: Mailing list
- **4.1** Record: `b4 dig -a` finds a single revision, v1 `[PATCH 1/2]`,
  dated 2026-10-02. The cover letter is "add rt712 and rt713 + dual
  rt1320 configurations". Mark Brown's thank-you note (2026-10-26) says
  it was applied to broonie/sound **for-7.4**. There was no review
  discussion, no NAK and no stable nomination.
- **4.2** Record: the thread went to linux-sound. It was reviewed by
  Ujfalusi and applied by the ASoC maintainer.
- **4.3** Record: lei finds no mail from the tester and no separate bug
  report.
- **4.4** Record: patch 2/2 (RT713 + dual RT1320) is an independent
  configuration and is not needed.
- **4.5** Record: no stable discussion found. The lei subject search
  returned only unrelated noise.

### Phase 5: Code semantics
- **5.1** Record: no functions are modified; the change is data consumed
  by `hda_sdw_machine_select()`.
- **5.2–5.4** Record: call path:
  - `hda_sdw_machine_select()` (`sound/soc/sof/intel/hda.c:1310`) walks
    `alt_machines` = `snd_soc_acpi_intel_arl_sdw_machines` (`pci-
    mtl.c:64`, `:94`). It matches when the entry's link_mask is a subset
    of the hardware's and all listed peripherals are present.
  - When nothing matches, it falls back to a generated default SDW
    machine, but only for `hw_ip_version >= SOF_INTEL_ACE_2_0`
    (`hda.c:1398`).
  - ARL uses ACE 1.0 (`mtl.c:808`, `:837`), so with no entry it returns
    NULL and there is no SoundWire card: no speaker, headset or
    microphone audio. The path runs at boot and probe for any ARL laptop
    with this codec layout.
- **5.5** Record: the same "rt712 alone on link 0 with dummy/function
  topology" pattern exists for other platforms, and `hda.c:1438-1442`
  uses the same "dummy" approach.

### Phase 6: Local tree
- **6.1** Record: the file, `rt712_0_agg_adr` and the ARL SDW table are
  all present. The missing support has existed since the ARL table was
  added.
- **6.2** Record: applies cleanly (verified with `git apply --check`).
- **6.3** Record: there is no other RT712-only entry for ARL in this
  tree.

### Phase 7: Subsystem
- **7.1** Record: ASoC Intel SOF, laptop audio, PERIPHERAL to IMPORTANT
  (consumer Arrow Lake laptops).
- **7.2** Record: active subsystem. Match-table additions like this
  routinely go to stable.

### Phase 8: Impact and risk
- **8.1** Record: only ARL laptops whose ACPI reports RT712 on link 0
  and nothing that an earlier entry matches.
- **8.2** Record: triggered at every boot on such hardware.
- **8.3** Record: without the patch the internal sound card is missing.
  That is a hardware-enablement problem, MEDIUM severity.
- **8.4** Record: benefit is moderate (audio works on affected laptops,
  confirmed by a tester). Risk is very low: 16 lines of data, it only
  matches configurations that match nothing today, and if the function
  topologies are absent the result is an error message and no card,
  which is the same as now.

### Phase 9: Synthesis
- **For:** quirk/ID-style enablement for an existing driver and codec;
  Tested-by from real hardware; maintainer-reviewed; pure data; clean
  apply; all infrastructure present; ARL has no fallback machine, so
  affected users have no audio today.
- **Against:** it is not a crash or corruption fix; it went in through
  for-7.4 rather than fixes; no explicit bug report was found.
- **Unresolved:** I could not confirm which specific laptop model the
  tester has.

Stable-rules checklist:

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (Tested-by, data only) |
| 2 | Fixes a real problem for users | PASS (no audio on affected ARL
hardware) |
| 3 | Important issue | PASS through the hardware-enablement/quirk
exception |
| 4 | Small and contained | PASS (+16 lines, one file) |
| 5 | No new features or APIs | PASS (match entry only) |
| 6 | Applies to the local tree | PASS |

Exception category: hardware match-table entry, equivalent to a device
ID or quirk for an existing driver.

### Verification
- [Phase 1] Read the upstream commit d25ac9e30cab5 in origin/master:
  same tags as the candidate.
- [Phase 2] Diff is +16/−0 in one file, data only.
- [Phase 3] `git describe HEAD`: v7.3.6. HEAD blob 1033f2d45c8ab equals
  the patch pre-image. 3f17f5a1e2b2b is in v7.3. `git apply --check` of
  d25ac9e30cab5 succeeds. Mainline containment is v7.4-rc1. No commits
  upstream reference d25ac9e30cab.
- [Phase 4] `b4 dig -a`: single v1, patch 1/2. Saved the thread mbox:
  cover letter plus Mark Brown's "Applied to for-7.4"; no objections.
  `lei` search for the tester: no results.
- [Phase 5] `hda.c:1347-1376`: subset match. `hda.c:1397-1399`: the
  default machine needs ACE ≥ 2.0. `mtl.c:808`/`837`: ARL is ACE_1_0.
  `topology.c:2525-2560`: dummy/no-fallback handling exists.
  `soc_sdw_utils.c:2137`: SDCA endpoint skip exists.
  `soc_sdw_utils.c:324`: rt712 codec_info exists.
- [Phase 6] Listed every ARL SDW machine entry and checked the ordering
  and possible collisions for the new entry.
- UNVERIFIED: the specific affected laptop model and whether linux-
  firmware/sof-firmware already ship the RT712 function topologies.
  Without them the outcome is an error message and no card, the same as
  today.

**YES**

 .../soc/intel/common/soc-acpi-intel-arl-match.c  | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/soc/intel/common/soc-acpi-intel-arl-match.c b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
index 1033f2d45c8ab..5a088005b2219 100644
--- a/sound/soc/intel/common/soc-acpi-intel-arl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
@@ -482,6 +482,15 @@ static const struct snd_soc_acpi_link_adr arl_rt712_l0_rt1320_l3[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_link_adr arl_rt712_l0[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt712_0_agg_adr),
+		.adr_d = rt712_0_agg_adr,
+	},
+	{}
+};
+
 static const struct snd_soc_acpi_codecs arl_essx_83x6 = {
 	.num_codecs = 3,
 	.codecs = { "ESSX8316", "ESSX8326", "ESSX8336"},
@@ -589,6 +598,13 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_arl_sdw_machines[] = {
 		.sof_tplg_filename = "sof-arl-cs42l43-l2-cs35l56-l3.tplg",
 		.get_function_tplg_files = sof_sdw_get_tplg_files,
 	},
+	{
+		.link_mask = BIT(0),
+		.links = arl_rt712_l0,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-arl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
 	{
 		.link_mask = BIT(0),
 		.links = arl_cs42l43_l0,
-- 
2.53.0

