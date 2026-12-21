Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874685;
	b=OyGFl4VBIIN8Ll6uqnjNiMfBYSDVA1fgmg9W0CH+K8HCrP15Qox0psgsuh4quWVyhPMf
	 0djX+s4D+qsO3c2ObGoaLvfb/GYcJD70qmkwt8rYgNjJb4iIGV2z49HLjl+DNvqtlcuM9
	 DHmJGtU6J6iooz1cfmO7raD1bZ2jKh0PrO+DnI6Pyp/UZlnRJDBXIRzz+WgGmcTnFVIja
	 Psu2hKkglcPaPEQLaB91yKmTv5LGCkCRu/eHtkUgyF8xKQ7koo7yKTtm5/H7i7zQ2FNbg
	 LKO9WQ0pCqMlHLlXORZQL5+0qM2jKKBwz9evqFrXOSUaOobT/067qQht4yE7ws/BFMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=EI+CmSt1I1sqyHOJ1i8XP0Hj7ZtTW3xu6bfrmN6mYag=;
	b=lVSh6ZmRyeI4ovAjOpZc+HoNkYPq4ueOlxXl6DA0rj0qkoj9oMnAzt/BeFjL9zsyHk/R
	 y7o8EpfS8HYonBiG2LcHkKTQwrT69Yfsmy9KvqOfmVKPXXKWROsMiRUyAAowbdW2wIg3M
	 YAIFviKVigedIFpVAiAM0Ie6O9cHGqBsTKxWBA47tpR0ms6+lpMUfoGPqp4uf0LqTd6at
	 7osVYP6jScCEvkttGYDifJDGWlCJ36b4+VkqI20J0HlSMYvBUi1h5VTeJPwQ/WFbQSE4Z
	 24uNJJZ7l7+w3KRZv4EyrbIHIM4usBYzUFsoUC5uBCC7F3bcUQGIxa1Lo2vtX88Y+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pjjib/SB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21639606B871;
	Mon, 21 Dec 2026 17:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pjjib/SB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31301F000D9;
	Mon, 21 Dec 2026 17:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874684;
	bh=EI+CmSt1I1sqyHOJ1i8XP0Hj7ZtTW3xu6bfrmN6mYag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pjjib/SBKP6aArfVEuKWQhF3XfuXQtY5NDmBiM1XVSTBUQietxNPOfY8S2TgSb0cs
	 rcCLssnJZo4ifmYdAv4T/uz0xD2bYteVQRFHPHxUAr8K2vNDtLnYneennK1nnOI2EN
	 o9Nt6OtFBkMWp1ItRfQBDZyfH/SOX6O1LqA2qans2U8Y/d2+NFQo687dqWAGvmzoGB
	 udojfGDaV7OgOe+rNXUzQPZKCI6EWeyhYMMTkhrvtKaP1hiYw7/IgXpn96wC/ifFMo
	 4+g6PlmDMn0gYil/m8ZigZTFS0pX7H8B7evWBuArOCJB4aL9ib/AhXRQEtl7sUSUKk
	 +9wXhtpm0m3ZQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Devajith Jijush <devajuice@zohomail.in>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/conexant: Add quirk for Acer TravelLite TL05-41M
Date: Mon, 21 Dec 2026 12:02:00 -0500
Message-ID: <20261221171316.1184659-805-sashal@kernel.org>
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

From: Devajith Jijush <devajuice@zohomail.in>

[ Upstream commit b84bc6835a6b9cfc21b364610734f47b6b4cb36d ]

The Acer TravelLite TL05-41M (subsystem 0x1558a600) uses a Conexant
CX11880 codec whose analog output amplifier is enabled by codec GPIO
bit 1.  The driver has no quirk for this machine, so the line is never
raised and both the internal speakers and the 3.5 mm combo jack stay
silent, while the microphone on the same jack, USB and Bluetooth audio
work normally.

Add a CXT_FIXUP_GPIO2 fixup that raises GPIO bit 1 for this subsystem
ID.  The verbs are registered as init verbs, so they are replayed after
every codec resume, which matters because the codec loses the GPIO
state on a power transition.

Note that the existing CXT_FIXUP_GPIO1 fixup raises GPIO bit 0, which
has no effect on this board.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222238
Signed-off-by: Devajith Jijush <devajuice@zohomail.in>
Link: https://patch.msgid.link/179397772915.270716.9671410898445846938@zohomail.in
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b84bc6835a6b` to the checked-out tree,
`v7.3-rc7-157-g6c59290d62e7d`.** This tree supports the CX11880 codec
but omits the amplifier setup for the Acer TravelLite TL05-41M. The
reporter restored both speakers and headphones by raising GPIO bit 1.
The 12-line patch applies cleanly, and I compiled the patched driver
object against this checkout. Playback and resume on a laptop running
the patched kernel remain unverified. [Hardware
report](https://bugzilla.kernel.org/show_bug.cgi?id=222238)

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | Record: `ALSA: hda/conexant`, action `Add`. The stated intent is
to enable the analog output amplifier on one laptop. |
| 1.2 | Record: Four trailers, in order. `Link` to [Bugzilla
222238](https://bugzilla.kernel.org/show_bug.cgi?id=222238), `Signed-
off-by` Devajith Jijush `<devajuice@zohomail.in>`, `Link` to the [v2 sub
mission](https://patch.msgid.link/179397772915.270716.967141089844584693
8@zohomail.in), and `Signed-off-by` Takashi Iwai `<tiwai@suse.de>`.
There are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-
by`, or stable `Cc` trailers. |
| 1.3 | Record: The amplifier stays off at initialization and loses its
GPIO state when the codec powers down. The internal speakers and 3.5 mm
output are silent. The jack microphone, USB audio, and Bluetooth audio
work. The commit names no affected kernel version. |
| 1.4 | Record: The subject describes an addition, but the body
identifies a concrete playback failure on hardware the driver already
recognizes. |

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 | Record: `sound/hda/codecs/conexant.c`, **+12/−0** across three
hunks. All changes are driver-local declarations or table entries. No
function body changes. |
| 2.2 | Record: Hunk 1 adds the private `CXT_FIXUP_GPIO2` identifier.
Hunk 2 adds a terminated verb table that writes `0x02` to the GPIO mask,
direction, and data registers on node `0x01`. Hunk 3 maps subsystem
`1558:a600` to that table. The affected paths are normal codec
initialization and resume. |
| 2.3 | Record: This is a missing board-specific hardware quirk. `0x02`
enables bit 1, configures it as an output, and drives it high. The
existing `CXT_FIXUP_GPIO1` uses `0x01` and drives bit 0. |
| 2.4 | Record: The exact subsystem match and reuse of the existing verb
mechanism keep regression risk low. The relevant qualification is that
the three writes supply whole-register values. The report says `0x02`
alone worked, while the attached working dump records `0x03`, with both
bits high. The dump corroborates bit 1 being high but does not
independently isolate it.
[Report](https://bugzilla.kernel.org/show_bug.cgi?id=222238) · [Hardware
dump](https://bugzilla.kernel.org/attachment.cgi?id=311384) |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | Record: Blame dates the neighboring GPIO1 implementation to
`4a4370442c996` in 2013. Commit `3f8809499bf02` added codec ID
`0x14f11f86` under its earlier CX8070 name, first present in `v5.3-rc2`.
Commit `7f4c540e0859e` renamed it CX11880. These establish driver
history. No commit introducing a TravelLite regression was identified,
and the reporter says analog output had never worked on this machine
under Linux. |
| 3.2 | Record: No `Fixes` target to follow. An ancestry check
independently confirmed that the codec-ID addition is in local `HEAD`. |
| 3.3 | Record: Recent file history includes SN6140 resume handling
(`7b9b202f15448`) and an HP mute-LED quirk (`191fe151eb85f`). The
candidate uses neither change as a new interface. The submitted patch
stands alone. |
| 3.4 | Record: The path-limited author search through the candidate
found this submission as Devajith Jijush’s only commit under
`sound/hda/`. Jijush also filed the hardware report. The local
`MAINTAINERS` file lists signatory Takashi Iwai as a SOUND maintainer. |
| 3.5 | Record: All required elements exist locally, including the codec
ID, fixup tables, `HDA_FIXUP_VERBS`, subsystem matcher, and resume
replay. No prerequisite cherry-pick or source adjustment is needed. |

### Phase 4 — Mailing lists and hardware report

| Step | Record |
|---|---|
| 4.1 | Record: `b4 dig` matched the committed patch by patch ID. It
found v1 and v2. Iwai asked the author to use the existing verb-table
pattern and drop the new model string. V2 implements both requests, and
Iwai accepted it. The retrieved thread contains no outstanding objection
or stable nomination. [Review of v1](https://lore.kernel.org/linux-
sound/87h5huowpv.wl-tiwai@suse.de/) · [V2
reply](https://lore.kernel.org/linux-sound/87ik29yq07.wl-tiwai@suse.de/)
|
| 4.2 | Record: The submission went to `linux-sound@vger.kernel.org`,
copying SOUND maintainers Jaroslav Kysela and Takashi Iwai. The thread
documents technical feedback from Iwai. |
| 4.3 | Record: One affected user reported the issue on
`7.2.15-1-omarchy`. Jack detection and the DAC stream were active during
silent playback. The reporter says the three `0x02` writes restored both
outputs immediately and bit 0 alone had no effect. The attachment
confirms the laptop, codec ID, and PCI subsystem ID. Bugzilla classifies
the report as P3/normal. [Report and
comments](https://bugzilla.kernel.org/show_bug.cgi?id=222238) ·
[Attachment](https://bugzilla.kernel.org/attachment.cgi?id=311384) |
| 4.4 | Record: V1 and v2 are revisions of one patch. No companion patch
is required. V1’s author note explicitly distinguishes testing the
hardware verbs from running a patched kernel. [V1
submission](https://lore.kernel.org/linux-
sound/179396062556.127350.15308705935335598574@zohomail.in/) |
| 4.5 | Record: Stable-archive searches for the model in the subject and
for the bug number with `conexant` returned no matches. I found no
stable-specific nomination or objection in those searches. |

### Phase 5 — Code semantics

| Step | Record |
|---|---|
| 5.1 | Record: No function is added or modified. The relevant consumers
are `cx_probe()`, the HDA fixup parser, and `cx_init()`. |
| 5.2 | Record: `hda_codec_driver_probe()` invokes the Conexant
`cx_probe()` callback. For the CX11880, its default branch passes
`cxt5066_fixups` to `snd_hda_pick_fixup()`. The hardware dump confirms
that the controller’s PCI subsystem matches the new entry exactly.
[Local probe](</home/sasha/linux-cve/sound/hda/codecs/conexant.c:1279>)
|
| 5.3 | Record: At `HDA_FIXUP_ACT_PROBE`, `__snd_hda_apply_fixup()`
registers the list with `snd_hda_add_verbs()`. During initialization,
`cx_init()` calls `snd_hda_gen_init()`, which calls
`snd_hda_apply_verbs()`. `snd_hda_sequence_write()` sends the verbs in
order. [Registration](</home/sasha/linux-
cve/sound/hda/common/auto_parser.c:804>) · [Replay](</home/sasha/linux-
cve/sound/hda/codecs/generic.c:6013>) |
| 5.4 | Record: Initial control construction invokes codec
initialization. On runtime resume, `hda_call_codec_resume()` invokes it
again because the Conexant driver has no custom resume callback. An
ordinary PCM open can power up the codec. Users with playback access
therefore encounter the issue without performing any privileged GPIO
operation. [Resume](</home/sasha/linux-
cve/sound/hda/common/codec.c:2888>) · [PCM open](</home/sasha/linux-
cve/sound/hda/common/controller.c:630>) |
| 5.5 | Record: `CXT_FIXUP_GPIO1` is the direct local precedent for the
same three writes. A separate Realtek driver also uses `1558:a600` for a
Clevo machine. It has its own quirk table and does not consume this
Conexant entry. [GPIO1 precedent](</home/sasha/linux-
cve/sound/hda/codecs/conexant.c:925>) · [Realtek
entry](</home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8250>) |

### Phase 6 — Local applicability

| Step | Record |
|---|---|
| 6.1 | Record: `git describe HEAD` returned
`v7.3-rc7-157-g6c59290d62e7d`. This checkout contains the CX11880 ID and
the operative quirk table. That table has no TravelLite, `1558:a600`, or
GPIO2 entry. |
| 6.2 | Record: `git apply --check --verbose` passed. Two hunks moved by
line offset only. I applied the upstream diff to an isolated copy of the
local `HEAD` file and compiled `conexant.o` with Kbuild. The checkout’s
saved `.config` has this optional codec disabled, so I enabled the
relevant codec definitions for the isolated object build. |
| 6.3 | Record: Inspection of the local table and path-limited history
found no equivalent Conexant fix. The separate Realtek match cannot
initialize this codec. |

### Phase 7 — Subsystem

| Step | Record |
|---|---|
| 7.1 | Record: **PERIPHERAL** by impact scope. This is an ALSA HDA
codec-driver change gated by a specific subsystem ID. |
| 7.2 | Record: The latest 20 local `sound/hda/` commits show active
maintenance, including speaker, microphone, and mute-LED quirks
alongside HDA core fixes. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | Record: The demonstrated affected population is TravelLite
TL05-41M users with the CX11880 and `CONFIG_SND_HDA_CODEC_CONEXANT`
enabled or loaded. |
| 8.2 | Record: The failure occurs during ordinary analog playback. The
reporter also observed that codec power saving discarded a manually
applied GPIO setting. There is no race or unusual workload prerequisite.
|
| 8.3 | Record: **HIGH functional impact on the affected laptop.** Both
built-in analog playback paths are silent. Microphone capture and
external USB/Bluetooth audio still work. |
| 8.4 | Record: **High benefit on the matching hardware, low backport
risk.** The patch restores a basic device function through an existing
initialization mechanism. The remaining uncertainty concerns other GPIO
state on the matching board and end-to-end resume testing. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the reported before-
and-after hardware test, verified PCI and codec IDs, the local
initialization and resume paths, clean application, and a successful
object build. The limitations are one reporting machine, the `0x02`
versus `0x03` distinction in its evidence, and no verified patched-
kernel boot or resume test.

**9.2 Record:** The local stable rules explicitly recognize hardware
quirks as fixes for real bugs. [Stable kernel rules](</home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:18>)

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** The reporter tested the
hardware operation, the local code confirms registration and replay, and
the patched object compiles. End-to-end hardware testing remains
unverified. |
| Fixes a real user bug | **PASS.** One owner demonstrated loss and
restoration of both analog outputs. |
| Important issue | **PASS.** Complete loss of onboard analog playback
qualifies under the hardware-quirk rule. |
| Small and contained | **PASS.** Twelve additions in one codec driver.
|
| No new feature or API | **PASS.** Private fixup data and a subsystem
match. V2 removed the proposed model string. |
| Applies to this tree | **PASS.** The original diff applies and
compiles without edits. |

**9.3 Record:** The applicable exception is a **hardware workaround in
an existing driver**.

**9.4 Record:** The loss of both analog outputs and the verified local
replay path justify carrying this exact patch in the checked-out tree.

### Verification

- **Phase 1.** Located the exact subject with path-limited Git history
  and read the commit body, author, committer, and all four trailers.
- **Phase 2.** Checked the patch, `--numstat`, each hunk, and the
  existing GPIO1 table. Compared the submitted values with both the
  report and its raw attachment.
- **Phase 3.** Blamed the enum, verb table, quirk-table neighbors, and
  codec ID. Traced the ID across the old and new driver paths with `git
  log -S`, inspected the addition and rename, and checked release and
  `HEAD` ancestry. Reviewed file history, author history, and related
  subjects.
- **Phase 4.** Ran `b4 dig` in match, revision, recipient, and mailbox
  modes. Direct archive fetches and an initial mailbox request failed
  with HTTP 403/503. A retry retrieved all four submission and review
  emails. Read the Bugzilla report, comments, and hardware attachment
  directly. Corrected an initial archive-client configuration error and
  verified the stable search with a positive control.
- **Phase 5.** Traced driver binding, subsystem matching, verb
  registration, initial control construction, generic initialization,
  sequence writes, PCM power-up, and the PM callback in local source.
  Checked neighboring GPIO uses and the separate Realtek match.
- **Phase 6.** Verified `HEAD` and the Makefile version, inspected the
  checked-out table, searched both driver paths for an equivalent fix,
  dry-ran the exact patch, compiled the patched source in isolation, and
  confirmed the resulting ELF object contains the Conexant probe and
  fixup tables.
- **Phase 7.** Checked SOUND ownership in `MAINTAINERS`, codec selection
  in Kconfig and Kbuild, and the latest 20 local HDA commits.
- **Phase 8.** Cross-checked the reported playback, capture, and power-
  saving behavior against the attached IDs and local call paths.
  **Unverified:** physical playback and suspend/resume with the patched
  local kernel, independent confirmation of `0x02` alone, and behavior
  on additional machines.
- **Phase 9.** Compared the verified scope, hardware evidence, and local
  applicability with `Documentation/process/stable-kernel-rules.rst`.

**YES**

 sound/hda/codecs/conexant.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index 88651a36dd337..5f2b0b55ab6ea 100644
--- a/sound/hda/codecs/conexant.c
+++ b/sound/hda/codecs/conexant.c
@@ -289,6 +289,7 @@ enum {
 	CXT_FIXUP_HEADPHONE_MIC_PIN,
 	CXT_FIXUP_HEADPHONE_MIC,
 	CXT_FIXUP_GPIO1,
+	CXT_FIXUP_GPIO2,
 	CXT_FIXUP_ASPIRE_DMIC,
 	CXT_FIXUP_THINKPAD_ACPI,
 	CXT_FIXUP_LENOVO_XPAD_ACPI,
@@ -1001,6 +1002,15 @@ static const struct hda_fixup cxt_fixups[] = {
 			{ }
 		},
 	},
+	[CXT_FIXUP_GPIO2] = {
+		.type = HDA_FIXUP_VERBS,
+		.v.verbs = (const struct hda_verb[]) {
+			{ 0x01, AC_VERB_SET_GPIO_MASK, 0x02 },
+			{ 0x01, AC_VERB_SET_GPIO_DIRECTION, 0x02 },
+			{ 0x01, AC_VERB_SET_GPIO_DATA, 0x02 },
+			{ }
+		},
+	},
 	[CXT_FIXUP_ASPIRE_DMIC] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cxt_fixup_stereo_dmic,
@@ -1223,6 +1233,8 @@ static const struct hda_quirk cxt5066_fixups[] = {
 	SND_PCI_QUIRK(0x14f1, 0x0252, "MBX-Z60MR100", CXT_FIXUP_HP_A_U),
 	SND_PCI_QUIRK(0x14f1, 0x0265, "SWS JS201D", CXT_PINCFG_SWS_JS201D),
 	SND_PCI_QUIRK(0x152d, 0x0833, "OLPC XO-1.5", CXT_FIXUP_OLPC_XO),
+	SND_PCI_QUIRK(0x1558, 0xa600, "Acer TravelLite TL05-41M",
+		      CXT_FIXUP_GPIO2),
 	SND_PCI_QUIRK(0x17aa, 0x20f2, "Lenovo T400", CXT_PINCFG_LENOVO_TP410),
 	SND_PCI_QUIRK(0x17aa, 0x215e, "Lenovo T410", CXT_PINCFG_LENOVO_TP410),
 	SND_PCI_QUIRK(0x17aa, 0x215f, "Lenovo T510", CXT_PINCFG_LENOVO_TP410),
-- 
2.53.0

