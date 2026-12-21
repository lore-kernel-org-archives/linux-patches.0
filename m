Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874097;
	b=jTWSqN3xJ67zICnj8jQUsLy8iIet2DL7/vReBc3QlylOLfg2qbix5zWux3TF6iHRTATh
	 orUjNccpdcQx1QKb+uAtIAUF/Va+veayYdO7w/DlbwrUyIXlalbVdajT2KWgxKQWMWOCA
	 iFMdFZCCFRNnIqpdNKuUua31IpYSVmbSXuCrxewT+FwIX6jfeWoehHze/OiazF3o2oB0A
	 aPVsB6HEe7oTcmx0AQ9l2iuaQrY/vzATjQnUnlvKKu0hEfRQLqfOVy4Zu0aX2ZXpw0xL2
	 HsCFVh5ZqVz70ZPD+pxJlJhgkxREpP95zLQZ5oXaGwlTPXY7vJPGGmCKWw0nc9yFUXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XNm7yoIbz8WEfce/B+ap744iw3qxaYUDRbqFzB7rsdg=;
	b=MpfFBAOWbjGGUzkoVqFWZtJo/iR1zNpd+OsFgJPdA86o0H5WAEvT6FSQGytC+YTwG02z
	 yUa0D7wFZ2EYyVqX6BA/qAssCEn04BU0a2tM5d2AvGq/oRdfOdMc/rrjClFtPCSrQFcPD
	 RdixEcaIjeJRxaSQH3LRS70h5kSMyWyL1tmNtg3yCeWRDdXMQKgyWCYne0sUUMu5jyuGF
	 q/0pJUgSp5oNS7ZoC4pa10MnrLf2SS70XMW822A068oWyqm6Lg9V5X5lj/iTObb6tMsgu
	 MRZpryWSCmAjHB4zKIAPnyqD7rjxwAwD1cFR53tkD+U3tEVtLbzMWskNi/q/1d4o7Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2F26iyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01744606C89E;
	Mon, 21 Dec 2026 17:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2F26iyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E89E1F000DD;
	Mon, 21 Dec 2026 17:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874096;
	bh=XNm7yoIbz8WEfce/B+ap744iw3qxaYUDRbqFzB7rsdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a2F26iyGYnWU+aARU6+y98NFtHgvhVUdLC5y4tHRlrLQ/Gi5xMTQWGKSog1lwEunC
	 J3feez2Lk/rssAQasZMZqhR6bxHDgnD9PsHQEjXcOeFuweEeE4PaIRDH1XYKF3DOcV
	 VSNQrmBRqXTKLHvZqOu1wPljBOKeja+ElM8HRMax5No/N+Ih6KMDxGbUBiLV3lqMKZ
	 /xrWBQCZTNFFfxhCw3x7jSl/L5jCc5Df4Ocdg/0hJsVIAdcjSYdnhggFonPri/evXl
	 8+JGFYn3cLNqamoFH+jgufq6chxYCbhh1LHMYtaF6rSVZVuSOp+1vsGY7yCvSMMvrD
	 Dwv01Sp3g32dQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: sandrees2007-ctrl <sandrees2007@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda/realtek: Add quirk for Infinix BL51A7H
Date: Mon, 21 Dec 2026 11:56:33 -0500
Message-ID: <20261221171316.1184659-478-sashal@kernel.org>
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

From: sandrees2007-ctrl <sandrees2007@gmail.com>

[ Upstream commit 4e3cca6e4c445a4a3fac73100386754a58e67543 ]

The Infinix BL51A7H (Realtek ALC233, SSID 2782:a24a) has its internal
speakers wired to pin 0x1b, but the BIOS pin configuration reports the
speaker on 0x14 and leaves 0x1b disabled.  As a result the analog
output is silent.

Apply the existing ALC233_FIXUP_MEDION_MTL_SPK quirk, which maps pin
0x1b as an internal speaker.  The same quirk is already used for the
related Colorful L1 Plus (2782:a248) and Medion E15443 (2782:4900).

Tested on the Infinix BL51A7H: the internal speakers work after the
quirk.

Signed-off-by: sandrees2007-ctrl <sandrees2007@gmail.com>
Link: https://patch.msgid.link/20261124132641.79890-1-sandrees2007@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `4e3cca6e4c44` to the checked-out **Linux v7.3.6** tree. The
author verified that the quirk restores the Infinix BL51A7H’s internal
speakers. This tree already has the required pin fixup. The only
backport adjustment is to insert the upstream line after the Lunnen
Ground 14 entry, because the neighboring Colorful entry is absent. I
verified that the adjusted patch applies cleanly. [Patch for
v7.3.6](/tmp/infinix-bl51a7h.l2MMKe1C/infinix-bl51a7h-v7.3.6.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: hda/realtek`. Action `Add`. Select an
existing speaker-pin quirk for the Infinix BL51A7H. |
| 1.2 Tags | `Signed-off-by: sandrees2007-ctrl <sandrees2007@gmail.com>`
· `Link:
https://patch.msgid.link/20261124132641.79890-1-sandrees2007@gmail.com`
· `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. These are all the
trailers. The hardware test is recorded in the body. |
| 1.3 Failure | The author reports that the BIOS identifies `0x14` as
the speaker and disables `0x1b`, where the speakers are wired. The
speakers were silent before the change and worked afterward. The report
gives no affected kernel version or crash trace. |
| 1.4 Fix behind the wording | “Add quirk” fixes a demonstrated loss of
playback on hardware the driver already recognizes. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `sound/hda/codecs/realtek/alc269.c`, **+1/−0**. One
initializer in `alc269_fixup_tbl[]`. No function changes. |
| 2.2 Before and after | During normal codec probe, the table previously
had no entry for `2782:a24a`. The new entry selects
`ALC233_FIXUP_MEDION_MTL_SPK` for that subsystem ID. |
| 2.3 Mechanism | Hardware workaround. The existing `HDA_FIXUP_PINS`
entry supplies exactly one override, `{ 0x1b, 0x90170110 }`, identifying
a fixed internal speaker. It makes no change to `0x14`. |
| 2.4 Quality | The override agrees with the reported wiring and
hardware test. The match checks the vendor and all 16 subsystem-device
bits. The one-line change introduces no new control flow. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame leads through the Realtek driver split
`aeeb85f26c3b`. The original Medion fixup was introduced by
`31917b7bd892`, first present in mainline v6.13. That dates the reusable
fixup. The evidence does not establish a kernel commit or release that
introduced the Infinix firmware mismatch. |
| 3.2 `Fixes:` target | No `Fixes:` trailer. The relevant history check
was whether the existing fixup reached this tree. `31917b7bd892` is an
ancestor of local `HEAD`. |
| 3.3 Related changes | Upstream `ecefaa2dc097` reused the same fixup
for the Colorful L1 Plus. Local history also contains `4d7046b68b9c`, a
separate Acer speaker quirk. Neither supplies code needed by the Infinix
entry. |
| 3.4 Author | The scoped Realtek author search found this submission
only. The SOUND maintainers listed in this checkout are Jaroslav Kysela
and Takashi Iwai. Iwai signed and committed the change. |
| 3.5 Prerequisites | The fixup enum, implementation, lookup table, and
probe path all exist locally. The Colorful entry is adjacent upstream
diff context only. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the patch by patch ID and
found one revision, v1, submitted November 24, 2026. Iwai replied the
next day confirming application. The two-message thread contains no
objection, change request, or stable nomination. [Submission](https://pa
tch.msgid.link/20261124132641.79890-1-sandrees2007@gmail.com) ·
[Maintainer reply](https://lore.kernel.org/linux-sound/87wlq16n6i.wl-
tiwai@suse.de/) |
| 4.2 Recipients | The author sent the patch to Iwai and copied Kysela
and `linux-sound@vger.kernel.org`. Iwai replied. There is no independent
`Reviewed-by` or `Tested-by` trailer. |
| 4.3 Bug report | The submission itself documents the before-and-after
test on the named laptop. The model search found no separate user
report. One hardware test is documented. |
| 4.4 Series | A standalone, unnumbered patch. The revision search and
author/subject archive search found no companion patch. |
| 4.5 Stable discussion | A stable-archive search for `BL51A7H` or
`2782:a24a` returned zero messages. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The changed object is the static
`alc269_fixup_tbl[]` array. |
| 5.2 Caller | `hda_codec_driver_probe()` invokes the registered codec
probe. This driver registers `alc269_probe()`, covers ALC233, and passes
the table to `snd_hda_pick_fixup()`. [HDA binding](/home/sasha/linux-
cve/sound/hda/common/bind.c:124) · [Realtek probe](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9458) |
| 5.3 Callees | `snd_hda_apply_fixup()` processes `HDA_FIXUP_PINS` at
`HDA_FIXUP_ACT_PRE_PROBE`. `snd_hda_apply_pincfgs()` calls
`snd_hda_codec_set_pincfg()` to store the driver override. [Fixup
dispatch](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:797) ·
[Pin override](/home/sasha/linux-cve/sound/hda/common/codec.c:516) |
| 5.4 Reachability | Probe applies the override before
`alc269_parse_auto_config()`. The pin parser reads the effective
configuration, skips disconnected pins, and records speaker pins. Users
experience the result during ordinary playback. [Probe
ordering](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9481)
· [Pin parser](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:207)
|
| 5.5 Similar cases | Local Medion E15443 `2782:4900` and Medion NM14LNL
`1e39:ca14` select this exact fixup. The Colorful `2782:a248` example is
verified in upstream history. [Local quirk table](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:8536) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The ALC233 driver and pin override are present. A search
of `sound/` found no BL51A7H or matching subsystem-ID entry. [Existing
fixup](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:7099) |
| 6.2 Application | `git apply --check` rejected the original hunk. I
retained its added line byte-for-byte and placed it after `2782:a212`,
before `7017:2014`. The resulting patch passed `git apply --check
--whitespace=error` and `checkpatch.pl`. [Local insertion
point](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8563) |
| 6.3 Equivalent fix | The local table, sound-tree ID search, and path-
limited model-history search found no equivalent Infinix fix. The
existing Medion entry matches a different subsystem device. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It concerns a board-
specific mapping in the ALSA Realtek HDA codec driver. |
| 7.2 Activity | The last 20 local Realtek commits include recent
speaker, microphone, and LED fixes. Examples include the ASUS ExpertBook
speaker fix `99ccb7bc18e8` and Acer Aspire speaker fix `4d7046b68b9c`. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of the matching BL51A7H audio hardware with
the ALC269-family driver enabled through `CONFIG_SND_HDA_CODEC_ALC269`.
|
| 8.2 Trigger | Normal codec probe on the affected firmware establishes
the routing. An unprivileged user with PCM playback access can encounter
the silence during ordinary use. The quirk lookup runs at probe time. |
| 8.3 Severity | **MEDIUM** overall. The documented failure is complete
loss of built-in speaker playback on the affected laptop. |
| 8.4 Trade-off | **High benefit on the affected hardware, very low
regression risk.** The author observed restored sound, the subsystem
match is exact, and the selected fixup changes one pin. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | Hardware test, maintainer acceptance, exact ID
match, existing implementation, and verified local application favor
inclusion. The only integration issue was the missing context line. The
first affected kernel, wider user count, and an independent v7.3.6
hardware retest remain unverified. |
| 9.2 Stable criteria | **1 PASS** — code matches the wiring correction
and the author tested the hardware. **2 PASS** — silent speakers are a
demonstrated user-visible bug. **3 PASS** — loss of a hardware function
qualifies under the explicit hardware-quirk rule. **4 PASS** — one line
in one table. **5 PASS** — no feature or API addition. **6 PASS** — the
context-adjusted patch applies to this checkout. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exception | Hardware-specific quirk in an existing driver,
implemented by adding one subsystem ID. |
| 9.4 Decision basis | Restoring a tested hardware function justifies
the narrow change. The local backport needs only the Infinix entry. |

### Verification

- **Phase 1.** Located the exact subject on `origin/master`. `git show
  -s --format=fuller` verified the commit, author, committer, message,
  test statement, and trailers.
- **Phase 2.** `git show --numstat --patch` confirmed one insertion and
  identified the table. Read the full local fixup, the quirk macro, the
  ID matcher, and the HDA pin definitions to verify the pin value and
  match scope.
- **Phase 3.** Blamed the local fixup and both versions of the insertion
  area. Inspected the Medion, driver-split, and Colorful commits. Used
  `git merge-base --is-ancestor` for local membership and release
  boundaries. Reviewed path-limited file, author, and related-subject
  histories and the SOUND entry in `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants.
  Read both messages from the retrieved mbox. Direct web retrieval
  failed, but `b4` recovered the discussion and live `lei q --no-save`
  queries verified the model, author, and stable-list search results.
- **Phase 5.** Semcode was unavailable. Source searches and reads
  verified codec registration, the probe callback, SSID selection, fixup
  dispatch, pin-cache precedence, parser behavior, and sibling quirk
  entries.
- **Phase 6.** Checked the Makefile version, `git describe HEAD`,
  relevant source against `HEAD`, sound-tree identifiers, and file
  history. Dry-ran both patch forms and compared their added lines. The
  raw diff alone drew a missing-description warning from
  `checkpatch.pl`; the complete adjusted patch passed.
- **Phase 7.** Read the driver Kconfig and Makefile and the latest 20
  local commits under `sound/hda/codecs/realtek/` to verify
  configuration, subsystem scope, and activity.
- **Phase 8.** Checked ALSA PCM playback registration and the codec
  probe path. The severity and risk ratings are judgments based on those
  paths, the exact-match macro, and the author’s hardware result.
- **Phase 9.** Checked the decision against the local stable rules.
  Local verification covered source semantics and patch application. I
  did not build the kernel or rerun the hardware test.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 1765e05ad5a77..fd728ff58075d 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8808,6 +8808,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x2782, 0xa128, "Positivo N15RPE-S", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
 	SND_PCI_QUIRK(0x2782, 0xa212, "Lunnen Ground 14", ALC269VC_FIXUP_LUNNEN_GROUND_14),
 	SND_PCI_QUIRK(0x2782, 0xa248, "COLORFUL L1 Plus", ALC233_FIXUP_MEDION_MTL_SPK),
+	SND_PCI_QUIRK(0x2782, 0xa24a, "Infinix BL51A7H", ALC233_FIXUP_MEDION_MTL_SPK),
 	SND_PCI_QUIRK(0x7017, 0x2014, "Star Labs StarFighter", ALC233_FIXUP_STARLABS_STARFIGHTER),
 	SND_PCI_QUIRK(0x8086, 0x2073, "Intel NUC 8 Hades Canyon",
 		      ALC700_FIXUP_INTEL_HADES_CANYON),
-- 
2.53.0

