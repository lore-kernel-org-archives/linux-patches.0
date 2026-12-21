Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873364;
	b=DPs+5PwZGoubxJY4g5XSinAXT09Zbod6b401yru4iWpuUMDiMnud8pNL8VkDvAvaLn/M
	 kL5kv57hvl2HlMegFMRD46OtLVnf0ydb2CDPx0tGV8/vKjOAmnvS6E8NQKdec2oIhHsKo
	 GRpam3qVSnrWWSCI3iPJQQWrT/nacDJLQUS+dwi1T6JSZTqvp3H19e4M0VKqRFNkPnlit
	 WzL9tEHDueAiYNz5wJOK44zgKEmwP/PmzkVc5SRaU2GA7CNjlRh8VGhimc/OJWk2JqZWr
	 rn1OkzFzccxPt7u6J3x/qXKy7fRRsH4OZr6PppSFn4vJS10F94QAo3TycedvU+yr3IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=I9FNKYdfLsh82Z8jdmhQeFY6PXDA33R3oKCpo/onhOs=;
	b=Vts/OGnLXpFNWislJRLl5s9/BHyE5/SPoS+VAqGMF8/Do6mOr1P7TM8VFI6CYSo8zdxy
	 5XcPLj6Xspa45N/OaxcPha0wXzi1N/moYdjB6J0S0En69ED0mFFCbPGg1K8Jg2w1N97yN
	 I7x+xWcYAJ04d7zF5WHzsDDrBabbmpNaRjAF9UkkG1XbtSB+OqWEsUZSuRzdgwsKJ0co0
	 5Ai/hpLDWM1qUd8IvV1fS02plI7Da1uKLW9HcKt4vg9sLTpK6NqZySyCRFK0CSP3jNQMe
	 cuO/G4Avrsde8VD3vye8b3FA0J+YMHq5vOAGwzl4BclD6sK+hxT1EnFpTY+LtmKUQCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ICHuFR/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEB0606C89C;
	Mon, 21 Dec 2026 17:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICHuFR/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07E4C1F000DA;
	Mon, 21 Dec 2026 17:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873363;
	bh=I9FNKYdfLsh82Z8jdmhQeFY6PXDA33R3oKCpo/onhOs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ICHuFR/cL6EVzGh0L8+lbC7yQbzhwjJwVVGwoOcnJNZy4QKIXQipilWFHaMTXcNHI
	 GcOI5x65dRXRVkDcK+SietZ8uYzyEbb5XcZTtY3zQ+binPTNdtrNIlwvvyXptmSSWm
	 gWNJIJIBrrWbdCOCM9UY1JlUD3lBenEWebyuEzpC8PnYAf4DATRoJONTgvD7zTj19p
	 ljQ3gDvKpu0yhlh0j52pCF24T2jzxt69c/eKpa8HHOMyoEa4/FKIMyk8SiiKQIZkq+
	 QJPG1z3jflsBTHKoM4+nTP+3XXXqnw6wzPhsrt8x8C4Fz4hKj95AFpsk1lUEq+M/LS
	 GVDnlAjKyussQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ilya Bakoulin <Ilya.Bakoulin@amd.com>,
	Alvin Lee <alvin.lee2@amd.com>,
	Chenyu Chen <chen-yu.chen@amd.com>,
	Daniel Wheeler <daniel.wheeler@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	harry.wentland@amd.com,
	sunpeng.li@amd.com,
	Rodrigo.Siqueira@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fix HDMI FRL audio enable
Date: Mon, 21 Dec 2026 11:50:06 -0500
Message-ID: <20261221171316.1184659-91-sashal@kernel.org>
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

From: Ilya Bakoulin <Ilya.Bakoulin@amd.com>

[ Upstream commit d4e5df4d7ec5cf163077f389e85d454d996c7805 ]

[Why/How]
The APG_CLOCK_EN bit can stay at 0 in some cases when going between
DPMS off and DPMS on.

Add APG_CLOCK_EN to audio_mute_control functions to make sure it gets
programmed.

Reviewed-by: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Ilya Bakoulin <Ilya.Bakoulin@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d4e5df4d7ec5` to the checked-out v7.3.6 tree
(`1a0388846138`).** Both affected HDMI Fixed Rate Link (FRL) encoders
can enable the audio packet generator (APG) without restoring its clock
after the display powers back on. The patch restores the clock before
enabling the generator. It applies without edits, and both patched
objects compiled against v7.3.6.

There is a separate DCN60 defect worth distinguishing. Its HDMI encoder
uses APG instance 4, but this tree initializes register entries only for
instances 0–3. The candidate writes the **stream encoder’s** clock
register, which is present and correctly mapped on both generations. The
missing APG entry can still impair DCN60 audio after this fix. DCN42 has
its required APG entry and independently justifies the backport. [DCN60
resource mapping](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c:1440)
· [DCN42 resource mapping](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c:1301)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | `drm/amd/display` · `Fix` · Restore HDMI FRL audio enable across
display power transitions. |
| 1.2 | `Reviewed-by: Alvin Lee <alvin.lee2@amd.com>`<br>`Signed-off-by:
Ilya Bakoulin <Ilya.Bakoulin@amd.com>`<br>`Signed-off-by: Chenyu Chen
<chen-yu.chen@amd.com>`<br>`Tested-by: Daniel Wheeler
<daniel.wheeler@amd.com>`<br>`Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`<br>These are all five trailers. |
| 1.3 | The author reports that `APG_CLOCK_EN` can remain zero across
DPMS off/on. The symptom implied by that register state is missing HDMI
FRL audio after display wake. The message gives no affected version,
failure rate, trace, or detailed reproduction. |
| 1.4 | This is an explicit hardware-programming fix. The subject names
the failed operation and the body identifies the missing clock write. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | Two files, one callback per file, each **+7/−2**, totaling
**+14/−4**. [DCN42 encoder](/home/sasha/linux-cve/drivers/gpu/drm/amd/di
splay/dc/hpo/dcn42/dcn42_hpo_frl_stream_encoder.c:158) · [DCN60
encoder](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/hpo/dcn60/
dcn60_hpo_frl_stream_encoder.c:164) |
| 2.2 | Both hunks make the same change to the normal mute/unmute path.
Previously the callback only called `disable_apg()` or `enable_apg()`.
On mute it now disables the APG **before** clearing the clock bit. On
unmute it sets the clock bit **before** enabling the APG. |
| 2.3 | The bug is missing hardware state restoration. Audio setup sets
the clock on both generations, but unmute is a separate callback.
DCN60’s existing HDMI audio-disable routine explicitly clears the bit.
The shared APG enable routine resets and enables the generator without
setting the stream-encoder clock. [APG
implementation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dcn31/dcn31_apg.c:50) |
| 2.4 | The change uses the same register mapping as existing audio
setup. `REG_UPDATE` changes one field, preserving the audio-source
selection in the same register. The clock is available for the APG reset
and enable sequence. The residual risk is hardware sequencing on the
mute path, where the FRL wrapper can subsequently call HDMI audio-
disable again. [Register helper](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/inc/reg_helper.h:224) · [FRL disable
path](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/hwss/link_hwss_hpo_frl.c:83) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the complete DCN42 callback to `d36771a034124`,
first present in the v7.2 final release, and the DCN60 callback to
`7f7d7ea1fa515`, first present in v7.3. Both commits are ancestors of
local `HEAD`. These dates establish the origin of the omission, not the
date of the first observed audio failure. |
| 3.2 | The commit has no `Fixes:` trailer. The introducing commits
above were identified independently through blame, their diffs, and
release-tag ancestry. |
| 3.3 | Local file history contains the original FRL support,
`547cc004c3c18` for DSC over FRL, and the DCN60 source addition.
Upstream `f7b1e1654e4d7` removed a function preceding the DCN60
callback. That explains the line offset on v7.3.6. The callback itself
still matches. |
| 3.4 | Ilya Bakoulin has prior AMD Display Core commits, including the
related DCN60 APG resource fix `1bb5d7034166c`. `MAINTAINERS` names
Harry Wentland and Leo Li for Display Core and Alex Deucher for AMDGPU.
Deucher signed off on this commit. |
| 3.5 | Both register addresses, masks, shifts, encoder accessors, and
APG callbacks exist locally. Neither the DSC change in `f7b1e1654e4d7`
nor the APG table change in `1bb5d7034166c` supplies anything used by
the new clock writes. The latter fixes the separate DCN60 limitation
described above. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` could not query canonical lore. I recovered the
original message from a lore mirror and verified that its Git patch ID
exactly matches the commit. The 68-message thread contains no direct
reply to patch 61. I found no patch-specific objection, change request,
or later revision. [Original submission](https://lore-
kernel.gnuweeb.org/amd-gfx/20260908113338.2433445-62-chen-
yu.chen@amd.com/raw) |
| 4.2 | The original headers address `amd-gfx` and copy both Display
Core maintainers, reviewer Alvin Lee, author Ilya Bakoulin, and tester
Dan Wheeler, among others. Lee’s review appears on the posted patch.
[Original headers](https://lore-kernel.gnuweeb.org/amd-
gfx/20260908113338.2433445-62-chen-yu.chen@amd.com/raw) |
| 4.3 | The author’s submission is the bug report I could verify. It has
no `Reported-by:` or external bug link. An affected-user count and an
independent reproduction remain unverified. |
| 4.4 | This was patch **61/66** in a batch of Display Core changes.
Wheeler reported testing the batch on two APUs and two discrete-GPU
systems, including audio playback and suspend/resume. His report does
not identify a native DCN42 or DCN60 FRL audio DPMS test. [Series cover
letter](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150888.html) · [Wheeler’s test
report](https://mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151294.html) |
| 4.5 | Exact-subject and `APG_CLOCK_EN`/`DPMS` searches of the stable-
list mirror returned zero matches. I found no stable-specific nomination
or objection. Canonical lore’s search was inaccessible. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The only modified functions are `hpo_enc42_audio_mute_control()`
and `hpo_enc60_audio_mute_control()`. |
| 5.2 | Each is installed as its encoder’s `audio_mute_control`
callback. `enable_hpo_frl_audio_packet()` calls it with `false`;
`disable_hpo_frl_audio_packet()` calls it with `true`. These are link
hardware-sequencing operations. [FRL callback
dispatch](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/hwss/link_hwss_hpo_frl.c:77) |
| 5.3 | `apg31_enable()` resets the APG, waits for reset completion and
release, then sets `APG_ENABLE`. `apg31_disable()` clears `APG_ENABLE`.
Those operations use APG registers. The candidate separately programs
the clock field in `HDMI_STREAM_ENC_AUDIO_CONTROL`. |
| 5.4 | The verified on-path runs from a DRM modeset through AMD’s
atomic commit, `dc_commit_streams()`, hardware context application,
`link_set_dpms_on()`, `dce110_enable_audio_stream()`, and the FRL
packet-enable callback. `link_set_dpms_off()` calls the matching audio-
disable path. Both DCN generations install these audio hooks. [DPMS
off](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/link_dpms.c:2426) · [DPMS
on](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/link_dpms.c:2778) · [Audio
dispatch](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c:1122) |
| 5.5 | The DCN42 DIO HDMI path also enables its audio clock during
setup and disables the generator before gating the clock. The older
DCN30 and DCN401 FRL mute callbacks delegate to AFMT, so their
implementations do not establish the same APG omission. |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, consistent with the top-
level Makefile. Both target callbacks contain the original APG-only
implementation. |
| 6.2 | `git apply --check --verbose` passed. The DCN60 hunk matched
with a 129-line offset and required no edits. I then applied the patch
in a temporary source tree and compiled both changed objects with
AMDGPU, Display Core, and `DRM_AMD_DC_FP` enabled. The checkout’s own
`.config` has AMDGPU disabled. |
| 6.3 | File history, clock-field history, and current callback bodies
show no equivalent local fix. Local DCN60 still has four APG entries and
requests instance 4. Local DCN42 initializes all ten entries and
requests instance 9. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT** for the affected hardware. The code belongs to the
AMDGPU Display Core HDMI FRL stream encoders. Its reach is limited to
streams using those encoders. |
| 7.2 | AMD Display Core is active in this checkout. Its latest 20
commits include fixes to display tracing, HDMI/PCON behavior, resume,
and DCN6 writeback. The two candidate files have only three commits in
their combined local history. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users of AMD Display Core with a
DCN42 or DCN60 HPO FRL encoder, an FRL link, and stream audio. |
| 8.2 | The reported trigger is a display off/on transition that leaves
the clock clear when audio is re-enabled. A userspace display server
with DRM modesetting authority can exercise this path. The relevant
property and atomic ioctls require DRM master. Trigger frequency is
unverified. [DRM ioctl permissions](/home/sasha/linux-
cve/drivers/gpu/drm/drm_ioctl.c:698) |
| 8.3 | **MEDIUM severity.** The functional consequence is loss of HDMI
audio after display wake. The evidence establishes a clock-restoration
defect. It provides no basis for assigning crash, data-loss, or security
severity. |
| 8.4 | **Meaningful benefit, low incremental risk.** Restoring audio on
an existing output warrants two localized register updates per callback.
The register mappings, operation order, clean application, and
successful compilation support that judgment. Hardware-specific runtime
coverage remains the main uncertainty. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes the author’s observed
clock state, a reachable DPMS path in this checkout, the missing write
in both callbacks, matching register definitions, review, series
testing, and a successful local object build. The qualifications are the
separate DCN60 resource defect and the lack of a documented per-
generation reproduction. Neither affects the verified DCN42 register
mapping or the benefit of restoring its clock.

**9.2 Record:** The six requested stable criteria give the following
results. [Local stable-kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Clock precedes APG reset/enable.
The commit carries review and test trailers, the series has a published
test report, and both patched objects compile. |
| Real bug affecting users | PASS | The author reports a clock left off
across DPMS, and the local unmute path omits the write needed to restore
audio. |
| Important issue | PASS | Loss of an existing audio output after
ordinary display power management is a user-visible hardware failure. |
| Small and contained | PASS | Two callbacks, two files, +14/−4. |
| No new feature or API | PASS | The patch programs an existing field
through existing callbacks. |
| Applies to this tree | PASS | Clean application and successful x86-64
object builds against v7.3.6. |

**9.3 Record:** This is a hardware-specific driver correctness fix. It
qualifies under the ordinary real-bug criterion without relying on an
exception.

**9.4 Record:** The verified DCN42 benefit alone supports inclusion in
v7.3.6. The same change corrects DCN60’s stream-encoder clock
sequencing, with the separate APG resource limitation recorded above.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited `origin/master` history.
Read `git show -s` for `d4e5df4d7ec5` and checked its author, body, and
five trailers against the supplied message. |
| 2 | Inspected `git show --numstat`, both hunks, the setup/disable
functions, and `REG_UPDATE`. Confirmed the counts, single-field update,
and ordering. `git diff --check` passed. |
| 3 | Ran line-limited blame on each local callback, inspected the
introducing and neighboring commits, and checked release-tag and `HEAD`
ancestry with `git merge-base --is-ancestor`. Searched the two files’
histories and Bakoulin’s path-limited Display Core history. Compared
both resource tables and read the matching `MAINTAINERS` entries. |
| 4 | Ran `b4 dig -c`, retried it, and ran its `-a` and `-w` modes.
Canonical lore returned errors, including HTTP 403 on a direct fetch.
Retrieved the original raw message and 68-message thread from the
mirror. The posted and committed diffs both yielded patch ID
`92429077ba624d8074966e9ca3130c91c07cb1ea`. Checked headers, direct
replies, the cover-letter test report, revision searches, bug-report
searches, and the two stable-list queries. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, Makefiles,
callback tables, and function bodies to trace DRM modesetting through
DPMS and the FRL wrappers to the APG. Checked sibling encoder
implementations. Initial APG and DP source-path guesses missed; tracked-
file searches located the actual implementations. |
| 6 | Checked `HEAD`, Makefile version, target-file status, file
history, and register-field history. Dry-applied the diff, applied it to
temporary copies, built both objects, and verified the resulting ELF
objects and callback symbols. |
| 7 | Read the local Display Core and AMDGPU maintainer entries, driver
configuration and object lists, and the latest 20 path-limited subsystem
commits. |
| 8 | Checked link selection, the audio-resource guard, DPMS dispatch,
DRM master checks, and hardware register tables. Severity and risk are
judgments based on those checks and the original report. |
| 9 | Compared the findings with the checkout’s stable rules.
**Unverified:** exact trigger frequency, affected-user count, and a
native DCN42/DCN60 before-and-after hardware test. Local validation
covered compilation; the published runtime testing covered the series. |

**YES**

 .../display/dc/hpo/dcn42/dcn42_hpo_frl_stream_encoder.c  | 9 +++++++--
 .../display/dc/hpo/dcn60/dcn60_hpo_frl_stream_encoder.c  | 9 +++++++--
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hpo/dcn42/dcn42_hpo_frl_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/hpo/dcn42/dcn42_hpo_frl_stream_encoder.c
index d4f66e62c729d..43870d84ca2fb 100644
--- a/drivers/gpu/drm/amd/display/dc/hpo/dcn42/dcn42_hpo_frl_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/hpo/dcn42/dcn42_hpo_frl_stream_encoder.c
@@ -159,11 +159,16 @@ void hpo_enc42_audio_mute_control(
 	struct hpo_frl_stream_encoder *enc,
 	bool mute)
 {
+	struct dcn401_hpo_frl_stream_encoder *enc401 = DCN401_HPO_FRL_STRENC_FROM_HPO_FRL_STRENC(enc);
 	ASSERT (enc->apg);
-	if (mute)
+
+	if (mute) {
 		enc->apg->funcs->disable_apg(enc->apg);
-	else
+		REG_UPDATE(HDMI_STREAM_ENC_AUDIO_CONTROL, HDMI_STREAM_ENC_APG_CLOCK_EN, 0);
+	} else {
+		REG_UPDATE(HDMI_STREAM_ENC_AUDIO_CONTROL, HDMI_STREAM_ENC_APG_CLOCK_EN, 1);
 		enc->apg->funcs->enable_apg(enc->apg);
+	}
 }
 
 static const struct hpo_frl_stream_encoder_funcs dcn42_str_enc_funcs = {
diff --git a/drivers/gpu/drm/amd/display/dc/hpo/dcn60/dcn60_hpo_frl_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/hpo/dcn60/dcn60_hpo_frl_stream_encoder.c
index bded65896ef51..b5397d6760b19 100644
--- a/drivers/gpu/drm/amd/display/dc/hpo/dcn60/dcn60_hpo_frl_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/hpo/dcn60/dcn60_hpo_frl_stream_encoder.c
@@ -36,11 +36,16 @@ static void hpo_enc60_audio_mute_control(
 	struct hpo_frl_stream_encoder *enc,
 	bool mute)
 {
+	struct dcn401_hpo_frl_stream_encoder *enc401 = DCN401_HPO_FRL_STRENC_FROM_HPO_FRL_STRENC(enc);
 	ASSERT (enc->apg);
-	if (mute)
+
+	if (mute) {
 		enc->apg->funcs->disable_apg(enc->apg);
-	else
+		REG_UPDATE(HDMI_STREAM_ENC_AUDIO_CONTROL, HDMI_STREAM_ENC_APG_CLOCK_EN, 0);
+	} else {
+		REG_UPDATE(HDMI_STREAM_ENC_AUDIO_CONTROL, HDMI_STREAM_ENC_APG_CLOCK_EN, 1);
 		enc->apg->funcs->enable_apg(enc->apg);
+	}
 }
 
 //Covered both, rounding up or rounding down from FRL Link Rate /18.
-- 
2.53.0

