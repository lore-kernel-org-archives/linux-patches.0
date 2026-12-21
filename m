Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873684;
	b=1wVCcEKeDgE/YtdN9tENyewLNo1N75GtFcDH67tj6T56apagW7m38meN0uKf1dl/e0FB
	 mw/XBJi4a0vYMgPN7HvI0xzlJVtglK1Mj6W2yye5wqfUv3+DkubXDJflzHJUobznmfcJO
	 ryVPcnZKfMaaCMJ2j1WMS9oUJZ13dF64quuwUvkRoSeDaSC7hLDbA8ohtqjO+H4rWqohS
	 oC6GSSbKiroeSZ7BjDX8gBvLykxjY4Epk5bH6lNZ12pTJCF2Kcq0LVnkulSfuJPta+N1I
	 xDmZ0BXaI/hseugBDEWgSyJM4a6UEh9xUr/V6TWg3dmLVm/nylmX7ThQ5ACgTPTOD1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4auASIgoXVEPkn3t28XlRCmyxpMGdA+o2eLWuSEFZwI=;
	b=CM/iJZLXrynovkPSLJwcPZKTr5fyW5FuP3KKzWDWTrf8iq047KIETPLCZidIhjUvisR4
	 CypvkKLmWVGo6/h0Jdv2dZx1Of8rBsnIa8P0CxGShFUPkcvs7VMZrE8HmmtWgveb0mtbI
	 xj+A6VIsVyvAvEOGK/KVlQ1ER2nf8T45l1azCrIoRZEo9haynzooEGOyioy9eZZBD2+jC
	 QxYfDOTlXee/bf/eAfBO9F4sO+drF6XMVgVC4ZzmnXk4y5wl0iKcHAidV7UFKrz6oRN5P
	 EukDI6vGukT4oLCN0sbU9ueicKeXh+dpwsvrL1HsmWXGNRWV4M5Kpd6mrdS41CNi+sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g+LZaGD/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B715B60A6F6A;
	Mon, 21 Dec 2026 17:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+LZaGD/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0B4C1F000DC;
	Mon, 21 Dec 2026 17:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873684;
	bh=4auASIgoXVEPkn3t28XlRCmyxpMGdA+o2eLWuSEFZwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g+LZaGD/Pe61Yn9l8Zb6TGBNRPiAlXdertf3Grc5sXTYr8ZU5lQ9+lDplVp42vInM
	 MFCshVDJTFKjL6Rh844fu1f4DG1ia4K2Ev/QC0g9IIOwxwwVvk0hr+xgFassSQgYPQ
	 7IEVMBeFAMEU5LWz8MriEblSUkM5TB9u7qgTtgLjw2NFaeUDAcZKkz3iI6UsKB/i2z
	 ryUWtRpqK3DvHolvF0uyksQA6rMgqb2pRUtjQGZr8iJm4SRD7sdHDYgonSFcAeT7h2
	 XKCDvvoBQgIQ6cw8NOgFfCC8+87IECgZFbDC5Dvv9f/WAfKtDH5qj9PM1Ad2eaaY4v
	 dvtU46s7VEsAA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	pierre-louis.bossart@linux.intel.com,
	lgirdwood@gmail.com,
	ranjani.sridharan@linux.intel.com,
	daniel.baluta@nxp.com,
	perex@perex.cz,
	tiwai@suse.com,
	sound-open-firmware@alsa-project.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: SOF: Intel: Make sure that link and host DMA is coupled after use
Date: Mon, 21 Dec 2026 11:52:59 -0500
Message-ID: <20261221171316.1184659-264-sashal@kernel.org>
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

From: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>

[ Upstream commit 0688699b3612ebd44118a033ab3101f087d7a832 ]

Couple the Host and Link DMA when the stream is put.
When the hda_dsp_stream_hw_free() is called the Link DMA might be still
locked and we would leave the DMAs decoupled.
hda_dsp_stream_hw_free() is not called for code loader use or in case of
probes or trace use for example.

Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Link: https://patch.msgid.link/20261009052942.17346-1-peter.ujfalusi@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `0688699b3612` to **v7.3.6** using the author’s first posted
revision. It applies cleanly and has exactly the same added and removed
lines as the upstream commit. The fix addresses a reported audio
failure: after using SOF in DSP mode, switching to DSP-less mode or
legacy HDA could require a reboot. The author observed this after
firmware loading alone, without playing audio. [Author’s failure report]
(https://github.com/thesofproject/linux/pull/5525#issuecomment-
3271245077) · [Firmware-loader case](https://github.com/thesofproject/li
nux/pull/5525#discussion_r2334131395)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ASoC: SOF: Intel:`. The action is “Make sure.” The
intent is to restore host/link DMA coupling when a stream is released. |
| 1.2 Tags | `Signed-off-by: Peter Ujfalusi
<peter.ujfalusi@linux.intel.com>` · `Reviewed-by: Bard Liao <yung-
chuan.liao@linux.intel.com>` · `Link: https://patch.msgid.link/202610090
52942.17346-1-peter.ujfalusi@linux.intel.com` · `Signed-off-by: Mark
Brown <broonie@kernel.org>`. These are all four trailers. |
| 1.3 Body | The author identifies two gaps. PCM hardware cleanup can
run while the link is still owned. Firmware loading, probes and tracing
can release streams without calling PCM hardware cleanup at all. The
message gives no affected version, crash trace or user-visible symptom.
The SOF project discussion supplies the mode-switch failure. |
| 1.4 Hidden fix | This is a hardware-state correctness fix. Software
can mark the host stream free while its hardware channel remains
decoupled. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/sof/intel/hda-stream.c`, **19
insertions and 2 deletions**. Only `_hda_dsp_stream_put()` changes. |
| 2.2 Before and after | The old loop marked the matching host stream
closed and continued scanning other streams for DMI L1 compatibility.
The patch makes the iteration variables loop-local and saves the actual
match. After the scan, while still holding `bus->reg_lock`, it clears
that stream’s `PPCTL` bit for an unpaired DSP-mode release if the link
is free. Saving the match matters because the loop can finish on a
different stream. |
| 2.3 Mechanism | Clearing `BIT(hstream.index)` in
`SOF_HDA_REG_PP_PPCTL` couples that host/link channel. A locked link
still needs independent operation. If the link is released last, the HDA
core already checks whether the host is closed and performs the
coupling. [Local host release](/home/sasha/linux-
cve/sound/soc/sof/intel/hda-stream.c:292) · [Local link
release](/home/sasha/linux-cve/sound/hda/core/ext/stream.c:395) |
| 2.4 Quality | The update uses the same register, mask and lock order
as local PCM hardware cleanup. The masked helper skips the write when
the bit is already clear. The guards cover DSP-less mode, paired
release, a missing match and an owned link. The change adds no
interface. [Existing PCM cleanup](/home/sasha/linux-
cve/sound/soc/sof/intel/hda-stream.c:757) · [Masked register
helper](/home/sasha/linux-cve/sound/soc/sof/ops.c:46) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `a1d1e266b445` introduced setup that decoupled DMA and a
host put that only cleared `opened`. It first appeared in the v5.2
development cycle. `93146bc22f61`, present by v5.3-rc1, added
conditional coupling at PCM `hw_free`. Both are ancestors of this
checkout. This dates the release-path omission. The first release with
the reported mode-switch symptom is unverified. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. I followed
blame to the two commits above and inspected their diffs. |
| 3.3 Related changes | `89e1d632bb29` introduced the local paired
get/put helpers. `8834ae896bfe` added shared DMA preparation and
cleanup. Both paths are present here. `2271de29a097` later added a
compressed-stream position reset to the upstream context. |
| 3.4 Author | `MAINTAINERS` lists both Peter Ujfalusi and reviewer Bard
Liao as SOF maintainers, and Mark Brown as an ASoC maintainer. Peter’s
local history includes `34d466aaa0d5` on link DMA allocation and
`dc15652b92a8` on HDA stream state. [SOF maintainers](/home/sasha/linux-
cve/MAINTAINERS:25691) |
| 3.5 Dependencies | The candidate is standalone. Neither the position
reset nor the later compressed-stream ops supply anything the fix uses.
The author’s v1 diff and the local build independently confirm this. |

### Phase 4 — Mailing list and external evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the upstream patch ID
to v2. It found v1 on October 8 and v2 on October 9, 2026. Mark Brown
requested a rebase because v1 did not apply to his tree. Peter
identified `2271de29a097` as the context change. The retrieved threads
contain no technical NAK or stable nomination. [v1
thread](https://lore.kernel.org/linux-
sound/20261008090045.15008-1-peter.ujfalusi@linux.intel.com/T/) · [v2
thread](https://lore.kernel.org/linux-
sound/20261009052942.17346-1-peter.ujfalusi@linux.intel.com/T/) |
| 4.2 Review | `b4 dig -w` identified Peter Ujfalusi, Liam Girdwood,
Mark Brown, Kai Vehmanen, Bard Liao, Pierre-Louis Bossart and `linux-
sound`. In the SOF review, Bard caught the need to retain the matched
stream after the loop. The posted patch contains that correction.
[Bard’s review](https://github.com/thesofproject/linux/pull/5525#discuss
ion_r2303630828) |
| 4.3 Bug report | The author explicitly reported that switching from
DSP mode to DSP-less or legacy HDA failed until reboot because channels
remained decoupled. He described mode switching as an infrequent
developer use case. I verified one first-hand report. The number of
additional affected users is unknown. [Failure report](https://github.co
m/thesofproject/linux/pull/5525#issuecomment-3271245077) · [Frequency as
sessment](https://github.com/thesofproject/linux/pull/5525#discussion_r2
381345939) |
| 4.4 Series and concerns | This was a single patch. Reviewers also
questioned multi-link amplifier aggregation. The author subsequently
checked the link-last release case and identified the host side as the
missing operation. Local HDA core code corroborates that release
ordering. Physical multi-link validation remains unverified. [Review
follow-up](https://github.com/thesofproject/linux/pull/5525#discussion_r
2472853391) |
| 4.5 Stable discussion | I found no stable-specific technical objection
or nomination in the retrieved material. Direct stable-archive requests
and the list-filtered search returned access or server errors, so the
wider archive result is **unverified**. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `_hda_dsp_stream_put()` is the only modified
function. |
| 5.2 Callers | Its direct callers are `hda_dsp_stream_put()` and
`hda_dsp_stream_pair_put()`. The ordinary wrapper serves PCM close,
probe shutdown, trace release and initialization-error cleanup, plus
shared data-stream preparation errors and cleanup. The paired wrapper
serves paired data streams, including SoundWire BPT. |
| 5.3 Callees | The new operation calls `snd_sof_dsp_update_bits()`,
which takes `sdev->hw_lock` and performs a masked register update. The
paired path calls `snd_hdac_ext_stream_release()` after dropping
`bus->reg_lock`. |
| 5.4 Reachability | ALSA file release reaches the SOF PCM close
callback and then host put. DPCM runs front-end hardware cleanup before
back-end hardware cleanup. Thus the front end can see the link locked,
and link release can still see the host open. Final host put is where
both conditions become clear. Separately, `hda_cl_cleanup()` explicitly
passes `pair=false` to data-stream cleanup, establishing the firmware-
only path. [DPCM ordering](/home/sasha/linux-cve/sound/soc/soc-
pcm.c:2176) · [PCM close](/home/sasha/linux-cve/sound/soc/sof/intel/hda-
pcm.c:345) · [Loader cleanup](/home/sasha/linux-
cve/sound/soc/sof/intel/hda-loader.c:218) |
| 5.5 Sibling behavior | Generic HDA host release already couples an
unused link, and generic link release couples a closed host. Local SOF
probe and trace teardown call host put directly. Both therefore benefit
from correcting the common release function. [HDA host
release](/home/sasha/linux-cve/sound/hda/core/ext/stream.c:386) · [Probe
shutdown](/home/sasha/linux-cve/sound/soc/sof/intel/hda-probes.c:49) ·
[Trace release](/home/sasha/linux-cve/sound/soc/sof/intel/hda-
trace.c:73) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and defect | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. Its Makefile independently reports 7.3.6. Its unpaired
host release clears `opened` and exits without updating the channel’s
`PPCTL` bit. |
| 6.2 Backport difficulty | **Context-only adjustment.** `git apply
--check` on the committed diff failed at the absent `s->curr_pos = 0`
context line. The author’s v1 passed the same check, applied with zero
fuzz to a copy of the local source, and built as `hda-stream.o` with
`CONFIG_SND_SOC_SOF_HDA_COMMON=y`. I compared every added and removed
line between revisions. They are identical. [Applicable v1 patch](https:
//patch.msgid.link/20261008090045.15008-1-
peter.ujfalusi@linux.intel.com) |
| 6.3 Other fixes | Local PCM `hw_free` covers only an idle link at that
earlier callback. The separate controller-stop fix `83b15cf6a611` stops
command and position-buffer DMA at teardown. It does not clear the per-
stream coupling bit. Local source and file history show the host-release
gap remains. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, platform-specific. This is Intel SOF
HDA stream management. The local Makefile builds the affected file into
the SOF Intel HDA common driver. |
| 7.2 Activity | The last 20 local Intel SOF commits include recent
fixes to controller teardown, SoundWire BPT shutdown and link DMA
allocation. The missing host-release operation predates those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of Intel SOF HDA hardware running in DSP mode
can reach the affected release path. The documented symptom affects the
narrower group switching that hardware to DSP-less or legacy HDA without
rebooting. |
| 8.2 Trigger | Firmware loading alone was sufficient in the author’s
report. A user with PCM-device access can also reach host release by
closing a stream. The reported driver-mode switch is a separate
administrative operation. I found no evidence of an unprivileged system-
wide failure. |
| 8.3 Severity | **MEDIUM.** The reported audio-mode transition fails
and recovery requires a reboot. The evidence establishes a functional
hardware failure. It does not establish a panic, memory corruption or
security impact. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The use
case is infrequent, but the failure and recovery cost are concrete. The
fix changes one channel bit at final release, under the existing lock,
after checking both stream identity and link ownership. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** first-hand failure report, reachable firmware
and PCM paths, confirmed missing register transition, maintainer review,
equivalent clean backport, successful object build and focused tests.
**Against:** infrequent trigger and a hardware-register change on a
shared release path. **Unresolved:** end-to-end testing on affected
Intel hardware, physical amplifier aggregation and complete stable-list
history. |
| 9.2 Stable rules | See the six checks below. |
| 9.3 Exception | No special exception is needed. This corrects an
existing driver’s teardown behavior. |
| 9.4 Decision basis | The local defect explains the reported failure,
and the tested v1 backport restores the required state without bringing
in the compressed-audio changes. |

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS.** The ownership checks match
the generic HDA release rule. The patched object compiled, and the
register-mock tests exercised the release conditions. Hardware
validation remains unverified. |
| 2. Real bug affecting users | **PASS.** The author reported an actual
failed mode switch, including after firmware loading alone. |
| 3. Important issue | **PASS.** A supported audio-mode transition can
require a machine reboot. The affected population is limited. |
| 4. Small and contained | **PASS.** One function, one file, +19/−2. |
| 5. No new feature or API | **PASS.** The change restores the existing
channel mode on release. |
| 6. Applicable to this checkout | **PASS.** The equivalent v1 applies
with zero fuzz and compiles on v7.3.6. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git rev-parse`, `git describe HEAD`
and the Makefile. Located the candidate with path-limited history on
`origin/master` and read its full message and trailers with `git show`.
The local `master` ref predates the candidate. |
| 2 | Inspected the parent and result blobs, diff and `--numstat`.
Confirmed the single changed function, match lifetime, lock scope,
register mask and guard conditions. |
| 3 | Ran line-limited `git blame`, path-limited file and author
histories, `git show` on the relevant commits, and `git merge-base --is-
ancestor` against release boundaries and local `HEAD`. Read the SOF and
ASoC `MAINTAINERS` entries. |
| 4 | Ran `b4 dig -c`, `-a`, `-w` and retrieved both three-message
threads with `b4 mbox`. Read SOF PR #5525, its reviews, comments and
patch through the GitHub API. The PR head exposed no CI check runs or
commit statuses. Direct lore access returned 403/503 errors, the stable
mirror presented a bot challenge, and the list-filtered b4 search
returned server errors. |
| 5 | Semcode was unavailable. Used `git grep`, `rg` and source
inspection to trace PCM, loader, probes, trace, paired SoundWire,
extended HDA release, MMIO and locking. Verified the front-end/back-end
callback order and the link-last ownership check. |
| 6 | Checked both patch revisions against the local file, compared
their changed lines, applied v1 in isolation and built the patched
object with an SOF-enabled configuration. The initial sandbox and
temporary-patch attempts encountered exhausted `/tmp` inodes. The
successful checks used isolated workspace scratch space. The checkout’s
source was left untouched. |
| 7 | Checked Intel SOF Kconfig, Makefile, maintainer entries and the
last 20 path-limited subsystem commits for driver scope and activity. |
| 8 | Compiled the actual local release function before and after
applying v1 and exercised **36 mocked cases per version**. The old
function left a set bit set on unpaired release. The patched function
cleared only the matching idle channel. The cases covered DSP-less mode,
link ownership, paired delegation, absent or closed streams, other
stream indices and an already-clear bit. This host did not provide the
affected Intel SOF hardware for an end-to-end test. |
| 9 | Checked the evidence against the checkout’s stable rules,
including its provision for an equivalent upstream fix and a backport
with adjusted context. [Local stable-kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:7) |

**YES**

 sound/soc/sof/intel/hda-stream.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/sound/soc/sof/intel/hda-stream.c b/sound/soc/sof/intel/hda-stream.c
index c95230487a1b1..759719cf8ab04 100644
--- a/sound/soc/sof/intel/hda-stream.c
+++ b/sound/soc/sof/intel/hda-stream.c
@@ -293,9 +293,8 @@ static int _hda_dsp_stream_put(struct snd_sof_dev *sdev, int direction, int stre
 {
 	const struct sof_intel_dsp_desc *chip_info =  get_chip_info(sdev->pdata);
 	struct sof_intel_hda_dev *hda = sdev->pdata->hw_pdata;
+	struct hdac_ext_stream *hext_stream_match = NULL;
 	struct hdac_bus *bus = sof_to_bus(sdev);
-	struct sof_intel_hda_stream *hda_stream;
-	struct hdac_ext_stream *hext_stream;
 	struct hdac_ext_stream *link_stream;
 	struct hdac_stream *s;
 	bool dmi_l1_enable = true;
@@ -308,6 +307,9 @@ static int _hda_dsp_stream_put(struct snd_sof_dev *sdev, int direction, int stre
 	 * that are DMI L1 incompatible.
 	 */
 	list_for_each_entry(s, &bus->stream_list, list) {
+		struct sof_intel_hda_stream *hda_stream;
+		struct hdac_ext_stream *hext_stream;
+
 		hext_stream = stream_to_hdac_ext_stream(s);
 		hda_stream = container_of(hext_stream, struct sof_intel_hda_stream, hext_stream);
 
@@ -315,6 +317,7 @@ static int _hda_dsp_stream_put(struct snd_sof_dev *sdev, int direction, int stre
 			continue;
 
 		if (s->direction == direction && s->stream_tag == stream_tag) {
+			hext_stream_match = hext_stream;
 			s->opened = false;
 			found = true;
 			if (pair)
@@ -324,6 +327,20 @@ static int _hda_dsp_stream_put(struct snd_sof_dev *sdev, int direction, int stre
 		}
 	}
 
+	if (!sdev->dspless_mode_selected && !pair && hext_stream_match) {
+		/*
+		 * Couple host and link DMA if link DMA is unused
+		 * In case of channel pair the snd_hdac_ext_stream_release() will
+		 * take care of coupling te HDA channel.
+		 */
+		if (!hext_stream_match->link_locked) {
+			u32 mask = BIT(hext_stream_match->hstream.index);
+
+			snd_sof_dsp_update_bits(sdev, HDA_DSP_PP_BAR,
+						SOF_HDA_REG_PP_PPCTL, mask, 0);
+		}
+	}
+
 	spin_unlock_irq(&bus->reg_lock);
 
 	/* Enable DMI L1 if permitted */
-- 
2.53.0

