Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873629;
	b=3sDnMzHYEF7nnR23Nqk1ORD1xYZtWAyCvt8+wekxPLS3oiETlUD69O4blFqx3Nag9fkl
	 T0+4VSbp9THZ59JIFt2namzcQai2/YYVhg0wwXbcdlDjox5Bu/s0qhcSeJ87HFKL46Kn5
	 z5SX1YeA09oHYw1UYQDRjVW+7A0TIx3W+A+sG+S3YnORlYqV4PF0ET4juWXn+LiPaNqpU
	 lXfg5iLWOJO/YqIXyY2/MaNndh/39J0klnt4pNBNr2TcKdUSpQeZvK3Uj31RiXOlv1DSm
	 /1Jvm7lwIMUxcEbwYvndNC0vb+UbFNwq1Ylj7H5oC9FmQrASLb6RwYSWxzW5GqG4GGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=foe1M4Dgk0bAGO+UVNG7Em0ncCTzlm9NItcJESSGrrQ=;
	b=ld4egcVgkXBY4s9Nk6Uf1xyXqUmx+nHrgo2pCZsunwGQsYwvEcsj0dDyJVPaB3kY7Om3
	 ACjGgxR+D+Awp00wcuzM0zkEt5n86MK64ya4BB9qwi5W6/Dz/it+/P15C7R8l88KiM9H1
	 ibUhRIs8ttmOWMTXC9UnRyJCzaxdkkFjr38ck2vp4kwclmjRsDaL9U656RgIjyK/+vg1P
	 sQUdY+V9vH3mELbthXkQlrctyzYp4GwuYoX6mysXZ57jzltfp7Nu0tnQb5CZFDJzsCW7T
	 3rocpaand+u/W3IC1t8eEhVXhSJRa3FwtrKX/HyfmUvVu151MZkM+yOyqbx7oaqGlqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Laeh9d4O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0469A606E110;
	Mon, 21 Dec 2026 17:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Laeh9d4O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99E41F00AC4;
	Mon, 21 Dec 2026 17:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873628;
	bh=foe1M4Dgk0bAGO+UVNG7Em0ncCTzlm9NItcJESSGrrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Laeh9d4O2Uo+UsZxH4xPMmRztfi+OXlw5WTYVvpIJ37V5ISFIuxLDc24gJ2QcbtVB
	 eUK3XU+ZU2saYDZGKB5RSvoO2GdX9F+BDnfuJfptN2NC7GiYuhnwN7JxUc3g61v4Ci
	 ZOa1PCjzkYuo9zR6l5CiHJqfmd2iVbOenBW/1/JWXBs8zHv+Ug5o3ERI7l6t4UPc0i
	 PjU3ov4ab75UbZBlKHfjC1rq8T46L9P4NbvGu1PzrDTyFU7gpVt9w8htmYHiwOXTA8
	 Unx6T5YVmgmLagpXc7dBWrOE/ljS0CPZX2GuAolGfA2EtDSR2i/6lO1WTpGzLqYBgE
	 zdzIQ/fSxkIJg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Razvan Dinculescu <razvandinculescu@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda/hdmi: Don't share an assigned converter on NVIDIA codecs
Date: Mon, 21 Dec 2026 11:52:29 -0500
Message-ID: <20261221171316.1184659-234-sashal@kernel.org>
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

From: Razvan Dinculescu <razvandinculescu@gmail.com>

[ Upstream commit 459e02b74c51cd24ca437da2fa4668806150af1b ]

All pins of the NVIDIA HDMI/DP codecs share one connection list, so a
converter can be selected by several pins at once. Unlike the Intel
codecs (intel_not_share_assigned_cvt()), the NVIDIA ones never move an
idle pin off the converter that another pin streams on, and the display
that should play stays silent.

Seen on an RTX 5090 (codec 0x10de00aa) with a DP monitor on pin 0x04
and an HDMI TV on pin 0x05. PipeWire probes every PCM at start-up: the
monitor's PCM got converter 0x08 and kept it selected after closing,
then the TV's PCM got 0x08 as well when it was opened. With both pins
on 0x08 the TV played nothing, although its PCM was running and its
ELD was valid. Opening the monitor's PCM while the TV's was running
moved the monitor to 0x09 and the TV played at once. Restarting
PipeWire put both pins back on 0x08.

Implement pin_cvt_fixup for the generic NVIDIA model as Intel does:
restore the pin's own converter selection, which
snd_hda_hdmi_generic_pcm_prepare() relies on after the hardware drops
it, then move every other connected pin that selects the assigned
converter to an unassigned one. Look the converter up in each pin's
own connection list instead of assuming the same order on every pin.

Tested on that system with the TV's PCM on 0x08 and the monitor's on
0x09, both pins then forced onto 0x08 with hda-verb: a prepare on the
TV's PCM moved the monitor off 0x08, and a prepare on the monitor's
PCM put it back on 0x09.

Signed-off-by: Razvan Dinculescu <razvandinculescu@gmail.com>
Link: https://patch.msgid.link/20261102190417.2661176-1-razvandinculescu@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `459e02b74c51` to the checked-out v7.3.6 tree.** A
normal PipeWire startup can leave the selected HDMI TV silent on an RTX
5090 even though ALSA reports a running stream. This tree supports the
exact codec, has the routing behavior that explains the failure, and
accepts the upstream diff cleanly. The author verified both parts of the
fix on the affected hardware. [Hardware report and v2
test](https://lore.kernel.org/linux-
sound/20261102190417.2661176-1-razvandinculescu@gmail.com/)

There is one backport adjustment worth making. The upstream diff is 109
lines with context, nine over the limit in this checkout’s stable rules.
I verified that shortening one explanatory comment brings it to 99 lines
with context, preserves every executable line, and still applies
cleanly. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) · [Verified 99-line
diff](/tmp/nvhdmi-review.lR2N9lqn/short-comment.patch)

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | Subsystem `ALSA: hda/hdmi`. The action is “Don't share”:
prevent another NVIDIA display pin from retaining the converter assigned
to the requested output. |
| 1.2 Tags | `Signed-off-by: Razvan Dinculescu
<razvandinculescu@gmail.com>` · `Link: https://patch.msgid.link/20261102
190417.2661176-1-razvandinculescu@gmail.com` · `Signed-off-by: Takashi
Iwai <tiwai@suse.de>`. These are all the trailers. The test is described
in the body. |
| 1.3 Failure and cause | On codec `0x10de00aa`, the DP monitor on pin
`0x04` retained converter `0x08` after its PCM closed. The HDMI TV on
pin `0x05` then received `0x08` and stayed silent despite valid display
audio capabilities (ELD) and a running PCM. Opening the monitor PCM
moved it to `0x09` and immediately restored TV audio. Restarting
PipeWire recreated the conflict. The author gave no kernel release or
crash trace. |
| 1.4 Hidden fix | The message explicitly describes a playback failure.
The second part of the fix is important in its own right: a pin whose
hardware selection has changed must recover its assigned converter on
its next prepare. |

### Phase 2 — Diff

| Step | Record: finding |
|---|---|
| 2.1 Inventory | One file, `sound/hda/codecs/hdmi/nvhdmi.c`,
**+97/−0**. Three new static helpers and one callback assignment in
`probe_generic()`. |
| 2.2 Before and after | The first upstream diff hunk adds the routing
helpers. With a target pin, the callback selects its device entry,
checks its hardware mux against the saved `mux_idx`, and restores it if
needed. It then scans other PCM-attached pins for the same converter.
With no target pin, it scans for the supplied converter ID. The second
hunk installs the callback in the generic NVIDIA probe. |
| 2.3 Mechanism | This is a hardware-routing logic bug. Closing a PCM
releases the software converter assignment while the pin can retain its
hardware selection. The fix reads each peer’s actual selector, bounds-
checks it, and looks up a free replacement in **that peer’s** connection
list. It saves and restores the peer’s device selection around the
operation. |
| 2.4 Quality and risk | The scan skips the target pin/device pair,
invalid device entries, and assigned replacement converters. If no
reachable free converter exists, it leaves the peer’s route alone. The
change is confined to one driver, but the callback runs for the generic
NVIDIA model class, which is broader than the one tested GPU. |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame and age | `384a48d71520` introduced dynamic converter
assignment and release, first present in v3.1. `e0a911ac8685` added
explicit support for the reported codec ID in v6.16; that release’s
NVIDIA path already lacked the fixup. Blame on today’s probe points to
the later driver split `73cd0490819d` and probe rewrite `ad781b550f9a`.
The first release on which a user actually observed this failure is
unverified. |
| 3.2 Introducing tag | The candidate has no `Fixes:` trailer to follow.
The history above establishes the allocator’s origin and the reported
device’s support independently. |
| 3.3 File history | The local file history contains the vendor split,
the probe rewrite and `1148bb0c5827`, which restored missing codec IDs
including `0x10de00aa`. The candidate is a standalone change. |
| 3.4 Author | The scoped `origin/master` history for `sound/hda`
returned this candidate as Razvan Dinculescu’s only match. The local
`SOUND` entry names Jaroslav Kysela and Takashi Iwai as maintainers.
Iwai is the candidate’s committer and final signatory. |
| 3.5 Prerequisites | `4846a67eb5a1` introduced `pin_cvt_fixup` and is
an ancestor of local `HEAD`. The callback signature, per-pin routing
lists, converter assignment state and HDA selector helpers are all
present. No prerequisite backport was identified. |

### Phase 4 — Mailing lists and testing

| Step | Record: finding |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the commit to v2 by patch
ID. It found v1 and v2, both submitted November 2. Sashiko’s automated
v1 review identified missing verification of the active pin’s own mux.
V2 added that check and a targeted hardware test. Iwai replied that he
had applied v2 upstream. Neither retrieved thread contained a NAK or
stable nomination. [V1 review](https://lore.kernel.org/linux-
sound/sashiko-outbox-193962@kernel.org/) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87wlquvuka.wl-tiwai@suse.de/)
|
| 4.2 Recipients | `b4 dig -w` and the message headers identify Takashi
Iwai and Jaroslav Kysela as recipients, with `linux-sound` and `linux-
kernel` copied. Iwai replied. Kysela’s inclusion establishes receipt
only. |
| 4.3 Bug report and test | One reporter and one RTX 5090 system are
documented. V1 survived three successive PipeWire restarts. For v2, the
author forced both pins onto `0x08`, then verified that preparing the TV
moved the monitor away and preparing the monitor restored its own
`0x09`. The author explicitly said the restart test was not repeated on
v2. [V1 test](https://lore.kernel.org/linux-
sound/20261102182213.2154560-1-razvandinculescu@gmail.com/) · [V2 test
and revision notes](https://lore.kernel.org/linux-
sound/20261102190417.2661176-1-razvandinculescu@gmail.com/) |
| 4.4 Series | The archive returned two revisions of one patch and their
replies. V2 is the latest revision found and matches the committed diff.
There is no companion patch in either submission. |
| 4.5 Stable discussion | Searches of the stable archive by subject and
by RTX 5090/converter terms returned no matches. A control query against
the same archive returned results. I found no stable-specific request,
objection or technical reason to exclude the fix. |

### Phase 5 — Code semantics and reachability

| Step | Record: finding |
|---|---|
| 5.1 Functions | `probe_generic()` changes. The new functions are
`nvhdmi_pin_cvt_fixup()`, `nvhdmi_verify_pin_cvt_connect()` and
`nvhdmi_not_share_assigned_cvt()`. |
| 5.2 Callers | `nvhdmi_probe()` dispatches to `probe_generic()`, which
installs the callback. The generic HDMI wrapper calls it on PCM open and
prepare, including their no-pin paths, and when valid ELD returns for an
already configured pin. The other wrapper call is in silent-stream
setup, which only Intel enables in this checkout. The two new worker
helpers are private to the NVIDIA callback. |
| 5.3 Callees | The callback uses existing HDA device-select helpers,
`AC_VERB_GET_CONNECT_SEL` and cached `AC_VERB_SET_CONNECT_SEL`.
`get_pin()` and `get_cvt()` access the driver’s existing arrays. The
patch adds no allocation or lock. The local PCM open and prepare paths
hold `spec->pcm_lock`. |
| 5.4 User reachability | `SNDRV_PCM_IOCTL_PREPARE` reaches
`snd_pcm_prepare()`, the HDA controller’s `azx_pcm_prepare()`,
`snd_hda_codec_prepare()`, and `snd_hda_hdmi_generic_pcm_prepare()`,
which invokes the fixup. A process with playback-device access can take
this path during ordinary audio use. The raw HDA verbs in the report
were used to validate v2. |
| 5.5 Sibling implementation | Intel’s `i915_pin_cvt_fixup()` already
restores the active route and moves peers off the assigned converter.
The NVIDIA implementation resolves converter IDs against each peer’s own
mux list, avoiding Intel’s assumption about identical selector ordering.
[Intel implementation](/home/sasha/linux-
cve/sound/hda/codecs/hdmi/intelhdmi.c:329) |

### Phase 6 — Applicability to the checkout

| Step | Record: finding |
|---|---|
| 6.1 Local bug | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The ID table maps `0x10de00aa` to `MODEL_GENERIC`. Its
probe inherits a default ops table with no converter fixup. Local PCM
close frees the converter and can disable pin output, but leaves the
connection selector intact. [Codec ID](/home/sasha/linux-
cve/sound/hda/codecs/hdmi/nvhdmi.c:215) · [PCM close](/home/sasha/linux-
cve/sound/hda/codecs/hdmi/hdmi.c:1730) |
| 6.2 Backport difficulty | **Clean apply.** The local NVIDIA file is
byte-identical to the upstream preimage, blob `94671ad24b5eb`. `git
apply --check --index` passed. The patched NVIDIA object compiled
against this checkout’s prepared headers. |
| 6.3 Equivalent fixes | The local default ops, NVIDIA probe and path-
limited history show no equivalent correction. The nearby converter-
count clamp bounds a connection-list copy. It does not reprogram a peer
that still selects an assigned converter. |

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL, driver-specific.** The affected
subsystem is ALSA HDA display audio on the generic NVIDIA codec path.
The local configuration symbol is `CONFIG_SND_HDA_CODEC_HDMI_NVIDIA`. |
| 7.2 Activity | The HDMI codec directory has recent work on ELD,
converter counts, keep-alive and device quirks. The specific NVIDIA file
has only the three historical changes identified in step 3.3 on local
`HEAD`. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Confirmed on an RTX 5090 with a DP monitor and HDMI
TV. The patch covers generic-model NVIDIA HDMI/DP codecs. The legacy
model follows a separate probe. The number of other affected models is
unknown. |
| 8.2 Trigger | Opening and closing the monitor PCM before opening the
TV PCM lets the allocator reuse a converter that the monitor pin still
selects. The author reproduced this through PipeWire startup. The
trigger depends on device access and routing order; it requires no
privileged operation or timing race. |
| 8.3 Severity | **MEDIUM, functional failure.** The selected TV loses
playback entirely while its PCM appears healthy. The report establishes
loss of audio on that output. It supplies no evidence of a kernel crash,
corruption or security impact. |
| 8.4 Trade-off | **High benefit on affected systems, low-to-moderate
regression risk.** Restoring a silent output during normal operation is
material. The conditional hardware writes, per-pin lookup and existing
Intel precedent limit the risk. The main residual uncertainty is
hardware coverage across the generic NVIDIA model class. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The evidence for backporting is the repeatable loss of
playback, the exact local codec match, the verified routing mechanism,
the v2 hardware test, the existing callback and the clean applicability
check. The evidence against taking the upstream diff verbatim is its
contextual line count. The principal testing limit is one documented
hardware configuration.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Correct and tested | PASS | Code inspection confirms both routing
corrections. The author exercised each on hardware, and the patched
object compiled locally. |
| Fixes a real user bug | PASS | An ordinary PipeWire startup left the
selected TV silent. Changing the conflicting route restored playback
immediately. |
| Important issue | PASS | Complete loss of a supported audio output
qualifies as a user-visible hardware failure. |
| Small and contained | FAIL as submitted | One driver, +97/−0, but
**109 lines with context** against a limit of 100. The verified comment-
only adjustment brings the backport to **99**. |
| No new feature or API | PASS | Three static helpers implement an
existing internal callback. |
| Applies to the local tree | PASS | Both the upstream diff and the
shortened-comment diff passed the indexed apply check on v7.3.6. |

**9.3 Record:** This qualifies as a hardware routing workaround for an
already-supported codec.

**9.4 Record:** Backport the tested routing logic to v7.3.6 using the
comment-only size adjustment. It addresses the sole failed checklist
item without changing behavior.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream commit by exact subject and path on
`origin/master`. Read its full message, author, committer and trailers,
and compared them with the supplied candidate. |
| 2 | Inspected the upstream commit diff and both named Git blobs. `git
diff --numstat` confirmed +97/−0. Counting default-context hunk bodies
and running `checkpatch.pl` independently produced 109 lines. |
| 3 | Ran line-limited blame on the NVIDIA probe, codec ID, allocator,
open, prepare and close paths. Inspected the originating diffs, checked
release ancestry with `git merge-base --is-ancestor`, and searched path-
limited file, function and author history. Read the local `SOUND`
maintainer entry. |
| 4 | Ran `b4 dig -c`, `-a`, `-w` and `-m`. Read both archived threads,
including the v1 review and v2 maintainer reply. Direct web and initial
archive-search requests failed. The thread mboxes and correctly formed
`liblore` queries supplied the results, including a successful stable-
archive control search. |
| 5 | Traced the ALSA prepare ioctl through the HDA controller and codec
ops. Enumerated the generic fixup call sites, read the ELD and silent-
stream guards, and compared the NVIDIA diff with the Intel
implementation and local selector helpers. [Generic HDMI
callback](/home/sasha/linux-cve/sound/hda/codecs/hdmi/hdmi.c:823) · [PCM
prepare](/home/sasha/linux-cve/sound/hda/codecs/hdmi/hdmi.c:1643) |
| 6 | Verified the release using `git describe HEAD` and the Makefile.
Compared the driver and private header to the candidate’s parent,
checked the indexed apply, and searched local history for equivalent
fixes. Built the patched `nvhdmi.o` in a temporary directory and
verified its new fixup symbol with `nm`. This was an object build
against prepared headers; the workspace `.config` has HDMI codec support
disabled. |
| 7 | Inspected the local codec Kconfig, Kbuild, probe dispatch, ID
table, `MAINTAINERS`, and the most recent 20 HDMI-directory history
entries. |
| 8 | Cross-checked the author’s observations against local converter
allocation, close, prepare and device-access paths. **Unverified:**
prevalence on other GPUs, the first affected runtime release, and
independent hardware reproduction on v7.3.6. |
| 9 | Read the checkout’s stable rules. Compared the shortened diff’s
source after stripping comments, ran `git apply --check --index`, and
obtained **0 errors, 0 warnings, 99 lines checked** from
`checkpatch.pl`. The tracked driver file remained clean. |

**YES**

 sound/hda/codecs/hdmi/nvhdmi.c | 97 ++++++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/sound/hda/codecs/hdmi/nvhdmi.c b/sound/hda/codecs/hdmi/nvhdmi.c
index 94671ad24b5eb..e61ad1624dfba 100644
--- a/sound/hda/codecs/hdmi/nvhdmi.c
+++ b/sound/hda/codecs/hdmi/nvhdmi.c
@@ -66,6 +66,102 @@ static const struct drm_audio_component_audio_ops nvhdmi_audio_ops = {
 	.master_unbind = snd_hda_hdmi_acomp_master_unbind,
 };
 
+/*
+ * All pins of these codecs share one connection list, as on Intel.  An idle
+ * pin left selecting the converter that another pin streams on takes that
+ * stream: the display that plays stays silent and the audio goes to the
+ * other display instead.  Seen on GB202 (0x10de00aa) with an HDMI TV and a
+ * DP monitor: whenever the monitor's PCM was opened first (PipeWire probes
+ * every PCM at start-up), its pin kept the converter the TV got next.
+ *
+ * Move every other connected pin off the converter just assigned, to a
+ * converter nobody uses.
+ */
+static void nvhdmi_not_share_assigned_cvt(struct hda_codec *codec,
+					  hda_nid_t pin_nid, int dev_id,
+					  hda_nid_t cvt_nid)
+{
+	struct hdmi_spec *spec = codec->spec;
+	struct hdmi_spec_per_pin *per_pin;
+	struct hdmi_spec_per_cvt *per_cvt;
+	int pin_idx, cvt_idx, mux_idx, curr, dev_id_saved;
+
+	if (!cvt_nid)
+		return;
+
+	for (pin_idx = 0; pin_idx < spec->num_pins; pin_idx++) {
+		per_pin = get_pin(spec, pin_idx);
+		/* no display on this pin */
+		if (!per_pin->pcm)
+			continue;
+		if (per_pin->pin_nid == pin_nid && per_pin->dev_id == dev_id)
+			continue;
+		if (per_pin->dev_id >=
+		    snd_hda_get_num_devices(codec, per_pin->pin_nid) + 1)
+			continue;
+
+		dev_id_saved = snd_hda_get_dev_select(codec, per_pin->pin_nid);
+		snd_hda_set_dev_select(codec, per_pin->pin_nid, per_pin->dev_id);
+		curr = snd_hda_codec_read(codec, per_pin->pin_nid, 0,
+					  AC_VERB_GET_CONNECT_SEL, 0);
+		if (curr < 0 || curr >= per_pin->num_mux_nids ||
+		    per_pin->mux_nids[curr] != cvt_nid)
+			goto restore;
+
+		for (cvt_idx = 0; cvt_idx < spec->num_cvts; cvt_idx++) {
+			per_cvt = get_cvt(spec, cvt_idx);
+			if (per_cvt->assigned || per_cvt->cvt_nid == cvt_nid)
+				continue;
+			for (mux_idx = 0; mux_idx < per_pin->num_mux_nids; mux_idx++)
+				if (per_pin->mux_nids[mux_idx] == per_cvt->cvt_nid)
+					break;
+			if (mux_idx == per_pin->num_mux_nids)
+				continue;
+			codec_dbg(codec,
+				  "hdmi: move pin 0x%x off cvt 0x%x to cvt 0x%x\n",
+				  per_pin->pin_nid, cvt_nid, per_cvt->cvt_nid);
+			snd_hda_codec_write_cache(codec, per_pin->pin_nid, 0,
+						  AC_VERB_SET_CONNECT_SEL,
+						  mux_idx);
+			break;
+		}
+restore:
+		snd_hda_set_dev_select(codec, per_pin->pin_nid, dev_id_saved);
+	}
+}
+
+/*
+ * The hardware can drop a pin's converter selection, e.g. on a display
+ * reset.  snd_hda_hdmi_generic_pcm_prepare() relies on pin_cvt_fixup() to
+ * restore it, as i915_pin_cvt_fixup() does on Intel.
+ */
+static void nvhdmi_verify_pin_cvt_connect(struct hda_codec *codec,
+					  struct hdmi_spec_per_pin *per_pin)
+{
+	int curr;
+
+	curr = snd_hda_codec_read(codec, per_pin->pin_nid, 0,
+				  AC_VERB_GET_CONNECT_SEL, 0);
+	if (curr != per_pin->mux_idx)
+		snd_hda_codec_write_cache(codec, per_pin->pin_nid, 0,
+					  AC_VERB_SET_CONNECT_SEL,
+					  per_pin->mux_idx);
+}
+
+static void nvhdmi_pin_cvt_fixup(struct hda_codec *codec,
+				 struct hdmi_spec_per_pin *per_pin,
+				 hda_nid_t cvt_nid)
+{
+	if (per_pin) {
+		snd_hda_set_dev_select(codec, per_pin->pin_nid, per_pin->dev_id);
+		nvhdmi_verify_pin_cvt_connect(codec, per_pin);
+		nvhdmi_not_share_assigned_cvt(codec, per_pin->pin_nid,
+					      per_pin->dev_id, per_pin->cvt_nid);
+	} else {
+		nvhdmi_not_share_assigned_cvt(codec, 0, 0, cvt_nid);
+	}
+}
+
 static int probe_generic(struct hda_codec *codec)
 {
 	struct hdmi_spec *spec;
@@ -77,6 +173,7 @@ static int probe_generic(struct hda_codec *codec)
 	codec->dp_mst = true;
 
 	spec = codec->spec;
+	spec->ops.pin_cvt_fixup = nvhdmi_pin_cvt_fixup;
 
 	err = snd_hda_hdmi_parse_codec(codec);
 	if (err < 0) {
-- 
2.53.0

