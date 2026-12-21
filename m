Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875147;
	b=rc7SABUcRpY+F/k/RcDC7sxwG6lF/cNMuXqQw7auwRJxUItj3g9vrz3JGlHnFHwZmaM5
	 1Mosb7K3otFJmr++oHqWMZG9I0EpthzugdgRQo5oYFN9pw+8HCdcFKjvRIbb1XnNoVWN+
	 YIYxDeNRz43YnFmI1BLiGHrIDfij90camektrJUj8AFuqLTlArR0feFQ42R0HTXgWPqt8
	 fa9BRBAgFR9g0ZhJ8H5kqZ+nEaLsYiERMSCh8lVC7iHxvtLD33pzovfwrKc5KOn6q9Sbq
	 5M1XFItCkIyYwyWr6E9Nl+MJsk4fyHpFAVfFmuWK0R3y5bpJW1ptGA417mwtO0DNxyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=YxjhiPWvhS+UVJKTgmfWO2lyQBAZPmrJ/sGB3Wm7ttA=;
	b=b6FG7zpuzUrnxAVc959yv9slR5ng86imNfmMs29IIJBB4hPvoDQ5o7bVxpV3KhIaicHF
	 U7WdNFcH+jUrpLPbm+3aoLyNFq/FF1vI/jC65t8I0tqEXjpC5PI+8GW7Cq3Sza1RB8Pjn
	 AzrFwPCzmqlyHurWwQ0oQ7AHLQZyPyNTzaIxGOv58F2ivJzjuj9pHtfkjGiYecBQW250W
	 CJJ+S1RB71XkctPYZZ4/w+zvbS1FqQ1QPW0svBCMZBg7aU03wzsxT5Uhfd3DNg35E3/jq
	 kCq+Quxwy1F1L5gO6YY/yz5BIHNHv11LOMaQFa4S2El6sfmEMt0h3U+9Ix1nF7tPYPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1mtU1Oy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D79C608A279;
	Mon, 21 Dec 2026 17:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1mtU1Oy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81A271F000DE;
	Mon, 21 Dec 2026 17:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875147;
	bh=YxjhiPWvhS+UVJKTgmfWO2lyQBAZPmrJ/sGB3Wm7ttA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k1mtU1OyJZHpdUZKvdlCwGio1ovtuzzxbvTkuvltsnblukrZtD0Ql85lKx0qdQJDv
	 IwYjptNEsEf60E8cdioYqtYoiFbORoE2KBSiyIX6oSt3cQ8RUy8LRaOLdFrwBv9oCD
	 VSueIyKG8evIBjZZwDS6bnIz9MnOoGqFGqU5CCnD5s7dBYwWzxIoR8RCACrYPucfdb
	 3iszBpiOLQqf2TyQAAEwDSikaMIp3OboeFDK0JiN4Y4Z1WCth4Ae6EIdjAi0Nwyo0K
	 /2ZWpu6syY+CA2oWhYiaONxr5DmdnEROe8bhD97GicM2KqdTckGO2rka0B1RbIG884
	 W+HhIsp+S3ZQQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: HyeongJun An <sammiee5311@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	cezary.rojewski@intel.com,
	pierre-louis.bossart@linux.intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: Intel: sof_sdw: Add quirk for Dell Latitude 9420
Date: Mon, 21 Dec 2026 12:06:22 -0500
Message-ID: <20261221171316.1184659-1067-sashal@kernel.org>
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

From: HyeongJun An <sammiee5311@gmail.com>

[ Upstream commit c1a50397202986cbd5cd20f4dec2ce992a02c85f ]

The Dell Latitude 9420 (SKU 0A5B) is missing from the quirk table, so
it gets the default RT711_JD1 jack detection source. With JD1 the
rt711-sdca reports a headset with nothing plugged in, and the
Headphone Jack and Headset Mic Jack controls stay on.

Add the SKU with the same quirks as the other Dell Tiger Lake SKUs,
SOF_SDW_TGL_HDMI and RT711_JD2.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
Link: https://patch.msgid.link/20261106064408.2224910-1-sammiee5311@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c1a503972029` to the checked-out v7.3.6 tree.** The Latitude
9420 reports a headset when its jack is empty. The author verified on
the affected laptop that selecting JD2 clears both jack controls and
correctly detects insertion and removal. The patch applies cleanly and
changes one Dell SKU.

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | `ASoC: Intel: sof_sdw` · `Add` · Select the correct
jack-detection source for the Dell Latitude 9420. |
| 1.2 Tags | `Signed-off-by: HyeongJun An <sammiee5311@gmail.com>`;
`Link: https://patch.msgid.link/20261106064408.2224910-1-
sammiee5311@gmail.com`; `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete trailers. The author
supplied hardware test results in the submission. |
| 1.3 Body | SKU `0A5B` is missing from the table, so the machine driver
supplies JD1. With the socket empty, both `Headphone Jack` and `Headset
Mic Jack` stay on. The body names the codec and SKU and gives no
affected kernel version. |
| 1.4 Hidden fix | The subject describes a table addition. The body
identifies a concrete failure in existing hardware support. |

### Phase 2 — Diff

| Step | Record: finding |
|---|---|
| 2.1 Inventory | One hunk in `sound/soc/intel/boards/sof_sdw.c`, **10
additions, 0 deletions**. It adds one initializer to
`sof_sdw_quirk_table[]`. No function changes. |
| 2.2 Before and after | During normal probe, the 9420 previously used
the machine driver's JD1 default. The new entry matches vendor substring
`Dell Inc` and exact product SKU `0A5B`, then selects `SOF_SDW_TGL_HDMI
\| RT711_JD2`. An explicit module override still takes precedence. |
| 2.3 Mechanism | Hardware-specific configuration error. JD2 makes the
codec program its alternate detection input. The HDMI bit also selects
four display-audio links in place of the default three. |
| 2.4 Quality | The callback and both flags already exist. Four
neighboring Dell SKUs use this exact combination. Applying the patch to
a copy of local `HEAD` preserved every pre-existing entry and its order.
The HDMI link-count change is the principal effect beyond jack
detection. |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame and introduction | Blame attributes the current JD1
declaration to `6785244f3dfd` (making the variable static). Following
the initializer back found JD1 in the original machine driver,
`52db12d193d4`, first released in v5.7. The RT711-SDCA codec driver,
`7ad4d237e7c4`, first appeared in v5.13, where the board code already
supplied the JD source. These dates establish the mechanism's age. The
first release exhibiting the symptom on a physical 9420 is unverified. |
| 3.2 Fixes target | The commit has no `Fixes:` trailer. The relevant
history is the missing SKU and the longstanding default. |
| 3.3 File history | `1071f2415b6b` added the neighboring Latitude 9520
SKU. More recent history includes Dell quirks in `efd80de2de9d`. The
candidate uses the existing table format and stands alone. |
| 3.4 Author | HyeongJun An has other ASoC fixes, including codec-
control fixes in `f28c09b7e62f` and `77623752c156`. The local
`MAINTAINERS` lists Mark Brown as an ASoC maintainer and lists the Intel
ASoC maintainers separately. |
| 3.5 Dependencies | The DMI callback, match macros, HDMI flag, JD2
value and codec implementation are present locally. The upstream
parent's changes elsewhere in this file concern allocation helpers. The
quirk requires none of them. |

### Phase 4 — Mailing list

| Step | Record: finding |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch by patch ID. It
found one revision, v1, posted November 6. Mark Brown replied on
November 9 confirming application to his ASoC tree. The two-message
thread contains no objection, requested revision or stable nomination. [
Submission](https://lore.kernel.org/all/20261106064408.2224910-1-
sammiee5311@gmail.com/) · [Maintainer reply](https://lore.kernel.org/all
/179422863326.3711751.7864762434656919974.b4-ty@b4/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Brown, the listed Intel
ASoC maintainers, reviewer Pierre-Louis Bossart, `linux-sound` and
`linux-kernel` received the patch. Brown signed off. No independent
review or test trailer appears. |
| 4.3 Hardware evidence | On a 9420 with BIOS 1.39.1, the author
observed both controls switch off with the socket empty and a four-pole
headset register correctly on insertion and removal. The existing `0x22`
override reproduced the fix. With `0x23` (JD2 100K), insertion went
undetected. The author also reported the same `mixer-test` and `pcm-
test` results before and after. [Author’s test report](https://lore.kern
el.org/all/20261106064408.2224910-1-sammiee5311@gmail.com/) |
| 4.4 Related work | This was a single patch. The same author later
reported that an **already plugged-in** headset could lose its
microphone classification after runtime resume with JD2, in 17 of 69
resumes. That limits what this quirk fixes. The later report also
recorded correct classification on all five physical insertions. [Resume
report](https://lore.kernel.org/all/20261113075729.1441921-1-
sammiee5311@gmail.com/) |
| 4.5 Stable discussion | Stable archive searches by subject and by SKU
plus codec returned “No results found.” The recommendation rests on the
code and hardware evidence. |

### Phase 5 — Code semantics

| Step | Record: finding |
|---|---|
| 5.1 Changed functions | None. The changed object is the DMI table. |
| 5.2 Callers | The `sof_sdw` platform driver registers `mc_probe()`.
During probe, `dmi_check_system()` scans the table and invokes
`sof_sdw_quirk_cb()` on a match. [Machine probe](/home/sasha/linux-
cve/sound/soc/intel/boards/sof_sdw.c:1483) |
| 5.3 Callees | The callback copies `driver_data` to `sof_sdw_quirk` and
returns `1` to stop the scan. Probe saves the selected value in
`ctx->mc_quirk`. The RT711-SDCA link initializer publishes its jack-
source bits through `realtek,jd-src`. [Callback](/home/sasha/linux-
cve/sound/soc/intel/boards/sof_sdw.c:52) · [Property
construction](/home/sasha/linux-
cve/sound/soc/sdw_utils/soc_sdw_rt_sdca_jack_common.c:26) |
| 5.4 Reachability | Codec component probe reads `realtek,jd-src`. Jack
initialization programs the selected mode. The codec's detection worker
passes headset status to `snd_soc_jack_report()`, which feeds the ALSA
jack controls. The failure is visible during ordinary use without a
privileged operation. [Codec property read](/home/sasha/linux-
cve/sound/soc/codecs/rt711-sdca.c:1274) · [JD2
programming](/home/sasha/linux-cve/sound/soc/codecs/rt711-sdca.c:471) ·
[Status reporting](/home/sasha/linux-
cve/sound/soc/codecs/rt711-sdca.c:344) |
| 5.5 Similar patterns | Dell SKUs `0A3E`, `0A3F`, `0A5D` and `0A5E` use
the same vendor match, exact-SKU match and flags. [Local quirk
table](/home/sasha/linux-cve/sound/soc/intel/boards/sof_sdw.c:123) |

### Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The local machine driver defaults to JD1 and lacks
`0A5B`. The RT711-SDCA driver consumes the board-supplied property. |
| 6.2 Backport difficulty | **Clean apply.** Both working-tree and
index-aware `git apply --check` passed. Applying the exact diff to a
temporary copy of the local file also succeeded. No adjustment is
needed. |
| 6.3 Equivalent fixes | The local DMI and subsystem-ID tables, targeted
source search and path-limited history search yielded no existing 9420
fix. The manual quirk override is a workaround. |

### Phase 7 — Subsystem

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects one
laptop SKU using the Intel ASoC SoundWire machine driver. |
| 7.2 Activity | The last 20 local Intel ASoC commits include board
quirks, probe-error fixes and stream-recovery changes. The specific Dell
JD2 pattern dates to 2021. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Dell Latitude 9420 SKU `0A5B` using
`CONFIG_SND_SOC_INTEL_SOUNDWIRE_SOF_MACH` and the RT711-SDCA codec. |
| 8.2 Trigger | Normal machine probe with the default quirk selection.
The reported false positive is observable with the jack empty. It
requires neither unusual timing nor special user privileges. |
| 8.3 Severity | **MEDIUM.** Two user-visible audio controls
persistently report a connected headset and microphone when neither is
present. |
| 8.4 Trade-off | **High benefit for affected owners, low regression
risk.** The fix restores automatic jack reporting with one tested SKU
entry. The extra HDMI link warrants noting. The submission reports
equivalent PCM test results; physical HDMI playback on this stable
checkout was not independently verified. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence is the author's before-and-after
hardware test, including the comparison between the two JD2 settings.
Local code explains those results, and the patch applies without
prerequisites. The remaining limits are the single documented test
machine, the absence of a local hardware run, and the distinct runtime-
resume issue.

**9.2 Record:** The checked-out stable rules explicitly recognize
hardware quirks as qualifying fixes. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** — the chosen source matches
the local codec implementation and the author's controlled hardware
test. |
| 2. Real user-visible bug | **PASS** — both jack controls falsely
report an attached device. |
| 3. Important issue | **PASS** — demonstrated hardware malfunction,
medium severity, explicitly covered by the hardware-quirk rule. |
| 4. Small and contained | **PASS** — 10 added lines in one table. |
| 5. No new feature or API | **PASS** — selects two existing settings
for one SKU. |
| 6. Applies to this tree | **PASS** — verified against v7.3.6. |

**9.3 Record:** Hardware-specific DMI quirk for an existing driver.

**9.4 Record:** The measured correction to empty-jack and
insertion/removal reporting justifies the narrowly scoped change on
v7.3.6.

### Verification

- **Phase 1.** Identified the repository root, detached `HEAD`, release
  tag and Makefile version. Located the candidate by a date- and path-
  limited subject search and read its full commit message and trailers.
  The matching project directory had no `memory/` index.
- **Phase 2.** Read `git show --numstat --patch`, the neighboring DMI
  entries, callback, mode enum and HDMI count definitions. Confirmed one
  data-only hunk and both effects of its flags.
- **Phase 3.** Ran line-limited blame, path-limited initializer and
  file-history searches, author searches, `git show` on the relevant
  historical commits, and ancestry checks against release tags and
  `HEAD`. Those checks date the code, not the first observed hardware
  failure.
- **Phase 4.** Ran `b4 dig` in default, revision, recipient and mbox
  modes. Read both thread messages and fetched the later resume report.
  Direct web and Atom archive requests failed; the mailing-list mbox
  searches succeeded, including both stable-list queries.
- **Phase 5.** Semcode was unavailable. Traced the platform probe, DMI
  matcher, SoundWire link initializer, codec property read, JD register
  writes and ALSA control reporting in the checkout. Compared all four
  neighboring Dell entries.
- **Phase 6.** Compared the local file with the candidate parent,
  checked the local target file against `HEAD`, searched for an
  equivalent fix, ran both apply checks, and applied the diff to a
  temporary copy. Verified the added match and flags and compared the
  contents and order of all original entries.
- **Phase 7.** Read the Intel ASoC and general ASoC `MAINTAINERS`
  entries and the last 20 path-limited Intel ASoC changes.
- **Phase 8.** Checked Kconfig and Makefile selection, probe-time
  override precedence and HDMI link creation. Compared the author's
  empty-socket, insertion/removal and resume observations. No local
  kernel build or physical-device test was performed.
- **Phase 9.** Checked the six criteria against the local stable rules,
  upstream commit, local application results and original hardware
  report.

**YES**

 sound/soc/intel/boards/sof_sdw.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/intel/boards/sof_sdw.c b/sound/soc/intel/boards/sof_sdw.c
index 72fe013fffe86..41cc0969a4281 100644
--- a/sound/soc/intel/boards/sof_sdw.c
+++ b/sound/soc/intel/boards/sof_sdw.c
@@ -139,6 +139,16 @@ static const struct dmi_system_id sof_sdw_quirk_table[] = {
 		.driver_data = (void *)(SOF_SDW_TGL_HDMI |
 					RT711_JD2),
 	},
+	{
+		/* Dell Latitude 9420 */
+		.callback = sof_sdw_quirk_cb,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU, "0A5B")
+		},
+		.driver_data = (void *)(SOF_SDW_TGL_HDMI |
+					RT711_JD2),
+	},
 	{
 		/* Dell XPS 9710 */
 		.callback = sof_sdw_quirk_cb,
-- 
2.53.0

