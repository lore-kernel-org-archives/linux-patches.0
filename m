Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874300;
	b=IRWm1NqdmYJ/QX8IoITvFYeiILM1i7H4i57nEt1XjlSmTDnYaPre7Jlec6P8BmtksDEF
	 4F6gYjL1uD2Dljn3AJEYVwvgv3/5p3eAY1K7SMALFKwgaqRVIyGYdu6a0miRVPRYbmMJO
	 J8rWYqE7aLRStyXZSVqlmeQR1N4us/kjzO4myanzMweXW5FQ2hCc7dht1BQsyNvEq7dXN
	 ZD41p/A/kal+4mQjwq2qd3BtDrWyF/nQUsA2xB0DFvvFm/de0F4Lxd4Z8+fHfZ2jaCvOI
	 awKnSLgmZ/775jv+bXmylgtncgxmuZ1FPXUb+mUwDhCqBhIS2Zn0jkzEfuu2qi7q/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874300;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=nyFW/LIDMOzkLqe6kem33KMs4jyj6YygMAaUZlH/nk0=;
	b=fVqaR6sKFikhe3XU5CEtxs3r03mN8w9urUgZ5NpyEFqJl/jfEkrjRXmJWAi4ppYVn7RL
	 C9xZstXwhr8mSREeryEkVkUw0Hy411xruySAwGz+LJ4CtRAD6ohQNb4Vvxi5y/Z5vnT7i
	 P/I9QvbOxsoNKooj5yp42mE5IQWIHtvnpja6p+j4DC08fzuWwXXzFqobej8/VPyv9VQrs
	 rIofKnDv/pSDzsK2aE3kFnS5TsI6F4ZzzW9UCuDqCpyqJnqKImEsVF3Gk41YF1/mOlO1P
	 aV4Cn5Bhl1Dxl6DQ0o6FxZu40yNFR9bC25bz3yUZJCJyeHTUiKT6IZRookV9WhSdQyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Itk8/yVQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DB261051C5;
	Mon, 21 Dec 2026 17:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Itk8/yVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0061F00AE8;
	Mon, 21 Dec 2026 17:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874300;
	bh=nyFW/LIDMOzkLqe6kem33KMs4jyj6YygMAaUZlH/nk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Itk8/yVQgg7AKJq/V0PT1RcncbpCzGW7jLIK3VLotOMtF/2ZC15VYX5lXU0/7pgY7
	 /rRO7N99vOQeu7jMH7rnhatwrbiURO4079XFKc5SGQpLQeuj+dNdnabFcMXuTzqMma
	 pq0lp9vFFp9AagYJOaE8nRcQkSvGgLwOl63Y6z3sZPryVpG7TY6ks+bKJfiNxJuGHR
	 kfPpi6o842WoO6NE4aIck6iRGGH4JNZJ4Ft11dsMDo6A6tsJJuGLBCiOp3Vjoq2rcn
	 t0UES/YqBibX+kFAcpQwI30Htpkn9bCeoyWBT37oJ5E4yqHZQ7pGDn6ET8pMIPO0Xk
	 /3ZSmWutDmEVQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Niranjan H Y <niranjan.hy@ti.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: amd: acp-legacy-mach: skip dai link for amp reference stream
Date: Mon, 21 Dec 2026 11:58:23 -0500
Message-ID: <20261221171316.1184659-588-sashal@kernel.org>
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

[ Upstream commit 9867312e9fd2a29f69c9b425e10a7be555b773d3 ]

  Amps can provide reference stream to hosts DSP which
can be used for input audio proocessing. But legacy AMD soc
doesn't support such a feature. So skip adding the dai link
for the same.

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
Suggested-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Link: https://patch.msgid.link/20261006042315.1038-1-niranjan.hy@ti.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9867312e9fd2a` to the checked-out Linux v7.3.6 tree.** Its
AMD legacy SoundWire driver creates an ALSA capture device for amplifier
feedback that the no-DSP machine driver does not support. On the ASUS
ProArt PX13, whose machine entry is present in this checkout, PipeWire
probing that device repeatedly produces `-EINVAL` during stream
preparation. The patch removes the unusable capture device while
retaining speaker playback and microphone capture. It applies cleanly
and the patched driver object builds. [PX13 hardware
measurements](https://github.com/Salamandsome/ASUS-ProArt-PX13-Audio-
Fix/blob/main/docs/analysis.md#boot-time-bus-corruption) · [Local PX13
topology](/home/sasha/linux-cve/sound/soc/amd/acp/amd-acp70-acpi-
match.c:658)

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | **Record:** Subsystem `ASoC: amd: acp-legacy-mach`. Action
`skip`. The stated intent is to omit the DAI link for amplifier
reference capture on the AMD legacy audio stack. |
| 1.2 | **Record:** `Signed-off-by` Niranjan H Y `<niranjan.hy@ti.com>`.
`Suggested-by` Vijendar Mukunda `<Vijendar.Mukunda@amd.com>`. `Reviewed-
by` Bard Liao `<yung-chuan.liao@linux.intel.com>` and Vijendar Mukunda
`<Vijendar.Mukunda@amd.com>`. `Signed-off-by` Mark Brown
`<broonie@kernel.org>`. The sole `Link` identifies the [original submiss
ion](https://patch.msgid.link/20261006042315.1038-1-niranjan.hy@ti.com).
No `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
trailer appears. |
| 1.3 | **Record:** The author explains that an amplifier can send a
reference stream to a host DSP for input processing. The legacy stack
has no such consumer. The message gives no affected release, error log,
reproduction steps, or board name. |
| 1.4 | **Record:** This is a hardware-capability correction under a
neutral subject. The diff changes which capture devices ALSA can expose.
The runtime symptom is documented independently in Phase 4. |

### Phase 2 — Diff analysis

| Step | Record |
|---|---|
| 2.1 | **Record:** One file, `sound/soc/amd/acp/acp-sdw-legacy-mach.c`,
**32 insertions, 0 deletions**. Two functions change. Both hunks concern
card construction during probe. |
| 2.2 | **Record:** In `create_sdw_dailink()`, the old loop populated a
codec entry for every endpoint advertising the requested direction. The
new loop skips AMP endpoints for capture. In
`soc_card_dai_links_create()`, the old code used the shared parser’s
counts directly. The new code subtracts each capture-capable amp from
its group’s capture count and subtracts one card link only when the last
capture endpoint in that group is removed. |
| 2.3 | **Record:** The bug is a topology mismatch. The shared codec
table describes what a codec can do, while the legacy machine driver
must describe what the platform can use. The existing zero-count check
skips construction of an amp-only capture link once the count is
corrected. |
| 2.4 | **Record:** The two hunks belong together. Allocation, codec-map
population, and `card->num_links` must agree. The filter leaves playback
counts intact. One limit is that link identity and CPU count still come
from the first endpoint and original link mask. I verified the PX13 uses
a separate amplifier group. The counting test did not validate routing
for arbitrary mixed groups. |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | **Record:** `git blame` traces the direction-only filter, per-
stream codec count, and use of the parser’s link total to
`2981d9b0789c`, which introduced the legacy driver. Ancestry places it
after v6.12 and in v6.13-rc1. Its source already had a legacy RT1316
machine match and a capture-capable RT1316 amplifier descriptor. |
| 3.2 | **Record:** There is no `Fixes` target. I inspected the
introduction identified by blame and verified it is an ancestor of local
`HEAD`. |
| 3.3 | **Record:** Recent file history includes `d49ecdf327cc` bounding
DAI iteration, `a1332be2a070` updating the parser call, and
`27098aaf28b9` correcting link-ID arithmetic. Those changes are present
locally. The candidate was submitted as one patch. |
| 3.4 | **Record:** Niranjan H Y has prior TI SoundWire amplifier work,
including `96384a34dd15` and `5965df0670d9` for TAS2783 devices.
Vijendar Mukunda is the listed AMD ASoC maintainer and authored the
original legacy driver. |
| 3.5 | **Record:** No prerequisite was identified. The local driver
already has the endpoint lists, per-direction counts, AMP type, and
zero-count handling the patch uses. The entire file matches the
candidate parent byte for byte. |

### Phase 4 — Mailing lists and hardware reports

| Step | Record |
|---|---|
| 4.1 | **Record:** `b4 dig` matched the exact patch ID. `-a` found a
single v1. The saved thread contains the submission and Mark Brown’s
upstream acceptance reply. Neither message records an objection, a
requested revision, or a stable nomination. [Submission](https://patch.m
sgid.link/20261006042315.1038-1-niranjan.hy@ti.com) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/10/07/437) |
| 4.2 | **Record:** `b4 dig -w` confirmed that the recipients included
`linux-sound`, `linux-kernel`, Vijendar Mukunda, Bard Liao, Mark Brown,
and Liam Girdwood. The two named reviewers cover AMD ASoC and SoundWire
respectively. [Original recipients](https://lists.openwall.net/linux-
kernel/2026/10/06/211) |
| 4.3 | **Record:** A PX13 owner recorded repeated `SDW1-PIN4-CAPTURE-
SmartAmp` preparation failures when PipeWire started. Separately,
Matthew Schwartz reported a failing TAS2783 capture PCM on an ASUS
RC74XA and identified this exact commit as the reason the unusable PCM
disappeared in subsequent testing. The RC74XA test included separate
board-enablement patches. The reports establish two hardware examples.
The total number of affected users is unknown. [PX13
measurements](https://github.com/Salamandsome/ASUS-ProArt-PX13-Audio-
Fix/blob/main/docs/analysis.md#boot-time-bus-corruption) · [RC74XA
failure report](https://lists.openwall.net/linux-kernel/2026/11/03/3662)
· [Follow-up test report](https://patchew.org/linux/20261104225803.15748
49-1-matthew.schwartz@linux.dev/) |
| 4.4 | **Record:** The candidate is standalone. The later RC74XA series
dropped its broader SoundWire port-filtering proposal once its author
confirmed that this commit already addressed the legacy capture failure.
The local PX13 machine entry exists independently of that series.
[Series history](https://patchew.org/linux/20261104225803.1574849-1-
matthew.schwartz@linux.dev/) |
| 4.5 | **Record:** Stable-list archive searches for the subject phrase
and the AMD SmartAmp capture symptom returned no matches. A control
query against the same archive returned the Linux 7.3.6 release
messages. I found no stable-specific objection or nomination in those
searches. |

### Phase 5 — Code semantics and reachability

| Step | Record |
|---|---|
| 5.1 | **Record:** The modified functions are
`soc_card_dai_links_create()` and `create_sdw_dailink()`. Both are
static to the legacy machine driver. |
| 5.2 | **Record:** `mc_probe()` calls `soc_card_dai_links_create()`.
That function calls `create_sdw_dailinks()`, which calls
`create_sdw_dailink()` for each initialized group. The affected code
runs at platform-device probe. [Probe call site](/home/sasha/linux-
cve/sound/soc/amd/acp/acp-sdw-legacy-mach.c:547) |
| 5.3 | **Record:** The outer function calls the shared endpoint counter
and parser, allocates the links, and invokes the SoundWire and optional
DMIC builders. The inner function resolves the CPU pin, builds codec and
channel maps, and calls `asoc_sdw_init_dai_link()` with `no_pcm = 0`.
The shared parser increments the link total once per newly populated
group direction. [Parser accounting](/home/sasha/linux-
cve/sound/soc/sdw_utils/soc_sdw_utils.c:2174) · [Legacy link
initialization](/home/sasha/linux-cve/sound/soc/amd/acp/acp-sdw-legacy-
mach.c:290) |
| 5.4 | **Record:** After card registration, ASoC creates an ordinary
ALSA PCM for this link. A process with access to the capture device can
reach the SoundWire prepare operation through ALSA. The local SoundWire
code returns `-EINVAL` when the requested data port lacks properties,
consistent with the reported failure. [PCM creation](/home/sasha/linux-
cve/sound/soc/soc-pcm.c:3023) · [Port-property check](/home/sasha/linux-
cve/drivers/soundwire/stream.c:150) |
| 5.5 | **Record:** The AMD SOF sibling also consumes shared direction
metadata. Keeping the filter in the legacy driver preserves that
distinction. The local table contains both capture-capable amps such as
TAS2783 and RT1316 and playback-only amps such as RT1320. [Shared
TAS2783 descriptor](/home/sasha/linux-
cve/sound/soc/sdw_utils/soc_sdw_utils.c:237) |

### Phase 6 — Applicability to this checkout

| Step | Record |
|---|---|
| 6.1 | **Record:** `git describe HEAD` returned **`v7.3.6`**, at
`1a0388846138`. The direction-only filter is present. Local commit
`399b6fd37a10` supplies the PX13 topology with two TAS2783 speaker
endpoints and separate RT721 jack and DMIC endpoints. |
| 6.2 | **Record:** **Clean apply.** Both the local file and the
candidate parent resolve to blob
`1a05d4288a46e9f0ff2640858ec0ffa3b5022059`. `git apply --check
--verbose` passed, and the patched translation unit compiled against the
checkout’s prepared headers. |
| 6.3 | **Record:** The local file history and current source show no
equivalent legacy AMP capture exclusion. The local TAS2783 machine and
Kconfig changes provide hardware support but still feed the same
bidirectional descriptor to the builder. |

### Phase 7 — Subsystem context

| Step | Record |
|---|---|
| 7.1 | **Record:** **PERIPHERAL** by scope. This is the AMD ACP legacy
SoundWire machine driver. Kconfig explicitly identifies it as the no-DSP
path and requires x86, PCI, ACPI, EFI, and SoundWire. [Driver
Kconfig](/home/sasha/linux-cve/sound/soc/amd/acp/Kconfig:168) |
| 7.2 | **Record:** The local ACP subsystem is active. Its latest 20
path-limited commits include TAS2783 configuration fixes, machine-table
additions, and SoundWire link validation. Blame establishes that the
affected enumeration policy predates that activity. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | **Record:** Affected users have a legacy AMD SoundWire card
whose amplifier descriptor advertises capture. The PX13 is a verified
local-tree example. |
| 8.2 | **Record:** Matching hardware triggers link construction at
probe. An ordinary audio session with PCM-device access can then
exercise the bad link. On the documented PX13, this happened repeatedly
at PipeWire startup. [Observed
trigger](https://github.com/Salamandsome/ASUS-ProArt-PX13-Audio-
Fix/blob/main/docs/analysis.md#boot-time-bus-corruption) |
| 8.3 | **Record:** **MEDIUM.** Userspace sees an unusable capture
device, and probing it produces recurring SoundWire transport and
preparation errors. The PX13 report also records intermittent loss of
one speaker. Whether this patch alone remedies that additional symptom
is unverified and does not determine the verdict. |
| 8.4 | **Record:** **Favorable benefit-to-risk ratio.** The benefit is
removal of a demonstrated, repeatedly failing PCM from a supported
machine. Regression risk is low and localized to legacy AMP capture. The
compatibility consideration is that the rule applies to every AMP-typed
capture endpoint on this driver, so that PCM disappears wherever it was
previously enumerated. |

### Phase 9 — Stable rules and decision

**9.1 Record:** Evidence for backporting includes a hardware failure on
a topology in this checkout, independent confirmation of the candidate’s
effect, specialist review, exact source compatibility, and successful
build and accounting checks. The main limitations are the class-wide AMP
filter and the lack of a hardware run of this exact v7.3.6 build. The
prevalence of the issue and the effect on intermittent speaker loss
remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The count and population
predicates agree. An isolated test of the extracted code passed 10,368
grouped-endpoint cases. The driver object compiled, and the independent
hardware report identifies the effect of this commit. |
| Fixes a real user bug | **PASS** | The PX13 exposes the unusable
capture PCM and records errors when the audio session probes it. |
| Important issue | **PASS** | A repeatable hardware malfunction during
normal audio-session startup qualifies under the local stable rules.
Severity is medium. |
| Small and contained | **PASS** | 32 added lines in two functions in
one machine driver. |
| No new feature or API | **PASS** | The change corrects the set of
enumerated PCMs. It adds no interface. |
| Applies to the local tree | **PASS** | Identical preimage, successful
dry-run application, and successful object build. |

**9.3 Record:** The applicable exception is a hardware-specific
workaround in an existing driver. The demonstrated runtime failure also
satisfies the local real-bug criterion. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:11)

**9.4 Record:** Backport the candidate unchanged to the checked-out
v7.3.6 tree.

### Verification

- **Phase 1:** Read the supplied message and matched it to `git show`
  for `9867312e9fd2a`. Compared its subject, body, authorship, and
  complete trailers with the original submission.
- **Phase 2:** Compared both Git blobs, inspected both hunks and their
  enclosing functions, and ran `git show --check`. Confirmed `+32/-0`,
  the zero-count guard, codec-map population, first-endpoint selection,
  CPU mask use, and final count checks.
- **Phase 3:** Ran range-limited blame, path-limited file and author
  logs, targeted subject searches, `git show` on the driver
  introduction, and `git merge-base --is-ancestor` against the release
  boundaries and `HEAD`. Checked the original RT1316 descriptor and
  machine match, the PX13 introduction, and the relevant `MAINTAINERS`
  entries.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both messages
  in the saved thread, the later hardware-test correspondence, and the
  PX13 measurements. Direct lore HTML requests failed, so I verified the
  messages through `b4`, the public-inbox query interface, and archive
  mirrors. The scoped stable searches had no matches, and the control
  query succeeded.
- **Phase 5:** Semcode was unavailable. Used `git grep`, `rg`, and
  source reads to trace platform matching, probe, parsing, pin
  selection, link creation, ALSA PCM registration, and stream
  preparation. Cross-checked the AMD SoundWire manager, TAS2783 codec,
  shared codec table, SOF sibling, and missing-port error return.
- **Phase 6:** Checked `git describe HEAD`, Makefile version fields,
  file blob IDs, recent local file history, and `git apply --check`.
  Built `acp-sdw-legacy-mach.o` in a temporary directory and confirmed
  it references the parser, pin helpers, link initializer, and card
  registration. The reviewed source file has no working-tree change.
- **Phase 7:** Read the driver’s Kconfig and Makefile and the latest 20
  commits under `sound/soc/amd/acp`. These establish the configuration
  boundary and recent subsystem activity.
- **Phase 8:** Matched the reported PX13 amplifier and jack layout to
  the local ACPI and codec tables. Checked the PCM preparation path
  against the hardware logs. Verified that this host’s enumerated sound
  cards do not include the target legacy SoundWire card.
- **Phase 9:** Read `Documentation/process/stable-kernel-rules.rst`.
  Exercised the candidate’s extracted recount loop and endpoint-
  selection predicates across 10,368 synthetic cases covering amp-only,
  non-amp, and mixed groups. All expected codec counts, populated
  entries, and link totals matched. This test covers accounting.
  Hardware execution of the exact local build remains unverified.

**YES**

 sound/soc/amd/acp/acp-sdw-legacy-mach.c | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/sound/soc/amd/acp/acp-sdw-legacy-mach.c b/sound/soc/amd/acp/acp-sdw-legacy-mach.c
index 1a05d4288a46e..a8b62817b2344 100644
--- a/sound/soc/amd/acp/acp-sdw-legacy-mach.c
+++ b/sound/soc/amd/acp/acp-sdw-legacy-mach.c
@@ -265,6 +265,14 @@ static int create_sdw_dailink(struct snd_soc_card *card,
 			if (!soc_end->dai_info->direction[stream])
 				continue;
 
+			/*
+			 * skip adding reference stream for amp type
+			 * as legacy AMD doesn't use the DSP.
+			 */
+			if (soc_end->dai_info->dai_type == SOC_SDW_DAI_TYPE_AMP &&
+			    stream == SNDRV_PCM_STREAM_CAPTURE)
+				continue;
+
 			int link_num = ffs(soc_end->link_mask) - 1;
 
 			cpus->dai_name = devm_kasprintf(dev, GFP_KERNEL,
@@ -448,6 +456,30 @@ static int soc_card_dai_links_create(struct snd_soc_card *card)
 
 	sdw_be_num = ret;
 
+	/*
+	 * Legacy AMD has no DSP, so AMP reference capture streams are not
+	 * supported. Subtract them from num_devs so create_sdw_dailink()
+	 * uses the correct count directly, and decrement sdw_be_num when
+	 * all capture endpoints on a DAI are AMP type.
+	 */
+	for (int i = 0; i < num_ends; i++) {
+		struct asoc_sdw_dailink *d = &soc_dais[i];
+		struct asoc_sdw_endpoint *e;
+
+		if (!d->initialised)
+			break;
+		if (!d->num_devs[SNDRV_PCM_STREAM_CAPTURE])
+			continue;
+
+		list_for_each_entry(e, &d->endpoints, list) {
+			if (e->dai_info->direction[SNDRV_PCM_STREAM_CAPTURE] &&
+			    e->dai_info->dai_type == SOC_SDW_DAI_TYPE_AMP)
+				d->num_devs[SNDRV_PCM_STREAM_CAPTURE]--;
+		}
+		if (!d->num_devs[SNDRV_PCM_STREAM_CAPTURE])
+			sdw_be_num--;
+	}
+
 	/* enable dmic */
 	if (soc_sdw_quirk & ASOC_SDW_ACP_DMIC)
 		dmic_num = 1;
-- 
2.53.0

