Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873207;
	b=1FNPScKfXCzKd/Udp8aYSfAmmVIV7MnX6mhXvbxZxoRQeuuPXrQQLCbYeO2zJ77GVeAT
	 WiUUeMhIXrcf65iAdGu5oOUAWsCRZLGX7i+pkAyaC/LFRzkvMEbLzCKVuNsSlv662pemx
	 2Ifs9y24J+mZ7zK0EGB62d3rwJ9Z2h+CQCZ03b5XpUD6QCIAH88Sk/Xrw2efEtAA5/GVY
	 AssS1glaRGO1AKNc8dakVOV1rUG9fxzbpf9WcxvMRo64cdWOoFcHnmlYBhreV0OZVqGoI
	 mXvnQxV+6nSGjwr4I9dBbkDNCtKUEDFA6foO7Feqg9t48z4b2nfCNpz4bGkHrR0HdXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=V4yvUpcC6R5bp/FPftQhekhfkHdhvnu3SL1Q6HVGC/A=;
	b=aDYWX77grb3VgXj55+1EfCqA+7UfrROTadWnTXv05UfV7Q42D5LsdaPHIwk7lOcZM4cw
	 WmojCESZGY4O0gTNSq95BEAxJ0q9OVM1BsIyo8nPNBy5X0HlbDTcA9UkTlLD9kShv72Wz
	 Oi8Q6J13EwbODkEMiK72hcPw8CTWVUCq+TNt00IVpHdnQuordMkFzz9KM1oraDPbp6XHa
	 Rar8fgIb6fqMmvNx7BAbucfWkCSwPS5mR3XLDtVgB0vQy9dU74RONEv8TXG1w/FT1mcbB
	 UKQ4R5hrakruQKOLRWi/Vb0fUpz6ydHZ4c+m/H/hlDiyIjEGvJ1mF/chU2LQlLwsbeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXkqdNIK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6672D606A684;
	Mon, 21 Dec 2026 17:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXkqdNIK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E781F008B4;
	Mon, 21 Dec 2026 17:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873207;
	bh=V4yvUpcC6R5bp/FPftQhekhfkHdhvnu3SL1Q6HVGC/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SXkqdNIK5Tn+dcfgwOwsBTS+aTOSrfYJ1xwDCDvt5unMvLCtsXn8hj64SSnawqWqk
	 VLQGdzxTyOk7myYoCxar6TefA/zCP+uoDhPx0fL/1wPu8mxP+axW3rVftknJ3iHZBz
	 HsLqyU3LxnYNRXiOMK5mpcp7ZInBrcoZAhlMFrTB2B4AHEEvqFUSpKzMIBhaVKnRiV
	 UOkCkdHnOeAMNjbo3mrJ+1fEgg2Hbld80RR+DIFPNh2QhHWXzDMwiVVBC6M8jDrhd0
	 GhPLwX3h+SfwSnAcFxfjBy5bBBcyuToRzJ6s4yQUdxf19/rZQmvyI/rouLp4+hqxoh
	 iClioKRoduP8w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda/realtek: Add quirk for THUNDEROBOT Gravity16G2Pro
Date: Mon, 21 Dec 2026 11:48:41 -0500
Message-ID: <20261221171316.1184659-6-sashal@kernel.org>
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

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit 66ffe55a5d3b7d47f372b3c31fa3d9c3f080c6fb ]

After S3 resume the ALC256 on this model has COEF 0x10 bit 9 set
(0x0220 instead of 0x0020) and the internal speaker stays silent.
Reuse ALC256_FIXUP_XIAOMI_PRO15_RESUME, which clears that bit on
every init, including resume.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222028
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261118015552.201306-2-zhangheng@kylinos.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `66ffe55a5d3b` to the checked-out v7.3.6 tree.** The
THUNDEROBOT owner reproduced silent internal speakers after S3 resume.
The hardware dumps show coefficient `0x10` at `0x0220` while silent and
`0x0020` after the owner restored sound. The proposed line selects an
existing fixup that clears exactly the differing bit. The patch applies
cleanly, and the patched driver object compiles. [Bug
report](https://bugzilla.kernel.org/show_bug.cgi?id=222028) · [Silent-
state dump](https://bugzilla.kernel.org/attachment.cgi?id=310861) ·
[Recovered-state
dump](https://bugzilla.kernel.org/attachment.cgi?id=310863)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: hda/realtek`, verb `Add`. The intent is
to restore internal-speaker output after suspend on the THUNDEROBOT
Gravity16G2Pro. |
| 1.2 Tags | `Closes:` [kernel Bugzilla
222028](https://bugzilla.kernel.org/show_bug.cgi?id=222028). `Signed-
off-by:` Zhang Heng `<zhangheng@kylinos.cn>`. `Signed-off-by:` Takashi
Iwai `<tiwai@suse.de>`. `Link:` [original submission](https://patch.msgi
d.link/20261118015552.201306-2-zhangheng@kylinos.cn). These are the
complete trailers. |
| 1.3 Body | The author identifies bit 9 of ALC256 coefficient `0x10` as
set after S3. The internal speaker stays silent. The proposed remedy is
to clear that bit during codec initialization, including resume. The
message gives no affected kernel version. |
| 1.4 Hidden fix | The body explicitly describes a functional failure.
“Add” refers to the missing machine identifier in the quirk table. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one insertion, zero deletions. The sole hunk
adds a row to `alc269_fixup_tbl[]`. No function changes. [Local quirk
table](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8173) |
| 2.2 Before and after | Previously the table had no entry for
`152d:1577`. With the row present, normal probe selects
`ALC256_FIXUP_XIAOMI_PRO15_RESUME` for that subsystem ID. The selected
callback then runs during codec initialization. |
| 2.3 Mechanism | Hardware workaround. On a successful coefficient read,
the helper writes `value & ~0x0200` to coefficient `0x10` on node
`0x20`. That converts the observed silent value to the observed working
value while preserving every other bit. [Fixup](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:3586) · [Masked
update](/home/sasha/linux-cve/sound/hda/codecs/realtek/realtek.c:43) |
| 2.4 Quality | The match uses the full subsystem device ID. The
selected fixup has no chained quirk or pin change. Its callback ignores
the action argument, so it can clear the bit at probe and control-build
time as well as on resume. The bit operation is idempotent. [Fixup
definition](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:6718) · [Match
macro](/home/sasha/linux-cve/include/sound/core.h:435) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame attributes the surrounding rows to driver split
`aeeb85f26c3b` and the Xiaomi helper to `92a8b5e2eff6`, first present in
mainline v7.1-rc3. Neither establishes when the THUNDEROBOT first needed
the workaround. The earliest affected build verified here is the
reporter’s `7.2.4-3-cachyos-bore-lto`. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. The bug report
identifies no bisected kernel regression. |
| 3.3 File history | Recent changes include separate speaker quirks for
Acer and ASUS. The candidate was submitted in a series of machine-
specific fixes. Its one-line hunk stands independently. |
| 3.4 Author | Zhang Heng is a recurring HDA contributor. The path-
limited history includes `81c4b0e35458` for ASUS audio and
`994cd0af4dcd` for Lenovo DAC binding. Takashi Iwai, the committing
maintainer, is listed under SOUND. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:25610) |
| 3.5 Prerequisite | `git merge-base --is-ancestor` confirmed that
`92a8b5e2eff6` is in local `HEAD`. The fixup identifier, callback, and
an existing Xiaomi table entry are all present. No prerequisite backport
is needed. |

### Phase 4 — Mailing list and hardware report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` found v1 patch 2/4 on November 11
and v2 patch 1/4 on November 18. Both diffs have the same patch ID as
the commit. V2 was the latest revision found. Takashi Iwai confirmed
upstream acceptance. The revision addressed feedback on a different
laptop patch. The retrieved discussion contains no objection or stable
nomination for this row. [V1](https://lore.kernel.org/linux-
sound/20261111125637.1046581-2-zhangheng@kylinos.cn/) · [V2 cover
letter](https://lore.kernel.org/linux-
sound/20261118015552.201306-1-zhangheng@kylinos.cn/) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87tslewb78.wl-tiwai@suse.de/)
|
| 4.2 Recipients | `b4 dig -w` identified Zhang Heng, both listed sound
maintainers Takashi Iwai and Jaroslav Kysela, `linux-sound`, and `linux-
kernel`. Iwai’s reply establishes his disposition. Recipient status
alone supplies no review endorsement from Kysela. |
| 4.3 Bug report | One owner, `sbelov020`, reported working speakers
before S3 and silent direct ALSA playback afterward, even though
playback completed successfully. Writing `0x0020` restored sound
immediately. The attachments confirm ALC256, subsystem `152d:1577`, and
the broken and recovered coefficient values. Zhang suggested testing the
Xiaomi model override. The report contains no follow-up result for that
override or for a patched kernel. [Report and
comments](https://bugzilla.kernel.org/show_bug.cgi?id=222028) |
| 4.4 Series | The other v2 patches address an HP Pavilion’s speakers, a
Lenovo Yoga’s bass speaker, and an HP laptop’s mute LEDs. None supplies
code used by the THUNDEROBOT row. [Series cover
letter](https://lore.kernel.org/linux-
sound/20261118015552.201306-1-zhangheng@kylinos.cn/) |
| 4.5 Stable discussion | The stable-list mirror returned zero matches
for the model and subsystem ID. Direct stable-lore searches returned
access or server errors, so the complete stable-list history is
unverified. [Stable-list mirror search](https://www.mail-
archive.com/search?l=stable%40vger.kernel.org&q=Gravity16G2Pro) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The patch changes table data only. The relevant
existing functions are `alc269_probe()`, `alc269_resume()`,
`alc_init()`, and `alc256_fixup_xiaomi_pro15_resume()`. |
| 5.2 Callers | `alc269_probe()` passes the table to
`snd_hda_pick_fixup()`. The dispatcher invokes the selected
`HDA_FIXUP_FUNC` callback. The driver registers `alc269_resume` as
`.resume` and `alc_init` as `.init`. [Probe](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9456) · [Codec
operations](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9508) |
| 5.3 Callees | The callback calls only `alc_update_coef_idx()`. That
resolves to a mutex-protected coefficient read-modify-write and skips
the write on a failed read. [Helper implementation](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:43) |
| 5.4 Reachability | On codec resume, the HDA PM path dispatches to
`alc269_resume()` → `snd_hda_codec_init()` → `alc_init()` →
`snd_hda_apply_fixup(HDA_FIXUP_ACT_INIT)` → the selected callback. The
owner reached the failure through ordinary system suspend and wake. [HDA
PM dispatch](/home/sasha/linux-cve/sound/hda/common/codec.c:2893) ·
[Realtek resume](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:990) · [INIT
action](/home/sasha/linux-cve/sound/hda/codecs/realtek/realtek.c:782) |
| 5.5 Similar patterns | Xiaomi `1d72:1905` already uses this exact
fixup. The Clevo ALC256 workaround clears the same bit but also changes
microphone pin configuration. Reusing the Xiaomi callback avoids that
extra hardware change. [Xiaomi row](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:8533) · [Clevo
callback](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:3569)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The local driver supports ALC256 and lacks the
`152d:1577` entry. The generic path clears this bit during pre-
initialization at probe. `alc_init()` repeats pre-initialization for S4
restore, which explains why the generic operation does not cover
ordinary S3 resume. [Pre-initialization](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.h:209) · [Resume
condition](/home/sasha/linux-cve/sound/hda/codecs/realtek/realtek.c:765)
|
| 6.2 Application | `git apply --check --verbose` succeeded at line 8171
with a 190-line offset. Applying the same diff to an isolated copy
required zero fuzz. The patched `alc269.o` compiled against the
checkout’s v7.3.6 build headers. The checkout’s `.config` disables
Realtek codecs, so the object was compiled explicitly. |
| 6.3 Equivalent fixes | Local table inspection and path-limited history
searches for the model, vendor name, and subsystem ID found no
equivalent THUNDEROBOT fix. The existing Xiaomi row matches a different
ID. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — ALSA Realtek HDA codec support. The
affected function is the laptop’s internal audio output. |
| 7.2 Activity | The latest 20 local Realtek-subdirectory commits
include multiple model-specific audio fixes in November 2026, including
speaker, microphone, and post-reboot audio repairs. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the reported ALC256 laptop with subsystem
`152d:1577` and the Realtek ALC269-family driver enabled. The hardware
report identifies both the PCI and codec subsystem IDs as `152d:1577`. |
| 8.2 Trigger | A deep S3 suspend/resume cycle reproduced the failure on
the reported machine. Failure frequency across other units is unknown.
The kernel’s direct suspend-control attribute is mode `0644`. The report
does not establish the user’s suspend authorization policy. [Suspend
control](/home/sasha/linux-cve/kernel/power/main.c:799) · [Attribute
mode](/home/sasha/linux-cve/kernel/power/power.h:89) |
| 8.3 Severity | **MEDIUM** — complete loss of internal-speaker output
after wake on the affected machine. The reporter verified silence even
with direct hardware playback. |
| 8.4 Trade-off | **High benefit on the affected model, very low
regression risk.** The workaround restores a commonly used hardware
function. Exposure is limited by an exact subsystem match, and the
helper preserves all other coefficient bits. |

### Phase 9 — Stable criteria and decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** matching hardware IDs, reproducible failure,
measured register difference, immediate recovery, existing helper,
upstream maintainer acceptance, clean application, and successful object
compilation. **Limitations:** one documented machine, no confirmed run
of the exact patched kernel on it, unknown introduction release, and
incomplete stable-list visibility. |
| 9.2 Stable rules | **1. Correct and tested — PASS** for the on-device
corrective operation, verified ID match and resume dispatch, and
compiled table change. **2. Real user bug — PASS**, demonstrated through
direct ALSA playback. **3. Important issue — PASS**, loss of speaker
output qualifies under the hardware-quirk rule. **4. Small and contained
— PASS**, one table row. **5. No new feature or API — PASS**, existing
driver behavior is selected by ID. **6. Applies locally — PASS**,
verified on v7.3.6. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 Exception | Model-specific hardware workaround in an existing
driver, explicitly covered by the stable rules. |
| 9.4 Decision | Include the one-line change in the local v7.3.6 tree.
It needs no adaptation or companion patch. |

### Verification

- **Phase 1.** Located the upstream commit by a path-limited subject
  search. `git show` confirmed the author, commit body, and four
  trailers. The project-specific memory directory had no `memory/`
  index.
- **Phase 2.** `git show --numstat` and the full diff confirmed `+1/−0`
  in one array. Read the match macro, fixup definition, callback, and
  masked-write implementation.
- **Phase 3.** Ran range-limited blame, inspected both attributed
  commits, checked release-tag ancestry of the helper, and searched
  recent file and author history. Confirmed the helper is an ancestor of
  local `HEAD` and the candidate is in mainline.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved
  thread and compared patch IDs from both submissions with the commit.
  Retrieved Bugzilla’s report, comments, and six attachments. The silent
  and recovered ALSA dumps contain the two coefficient values quoted
  above. Direct web and lore fetches had access errors, and some `b4`
  requests returned 503. The saved thread and Bugzilla were recovered.
  Stable-list mirror searches returned zero matches, while direct
  stable-lore coverage remains unverified.
- **Phase 5.** Used source search and direct reads to verify match
  selection, callback dispatch, PM operations, coefficient access, and
  sibling quirks. Resolved the codec-init wrapper in
  `sound/hda/common/hda_local.h`.
- **Phase 6.** Checked `git describe HEAD`, `HEAD` SHA, Makefile
  version, source agreement with `HEAD`, and local file history. Ran the
  applicability check and compiled the patched source in `/tmp`.
  Hardware execution of that object remains unverified.
- **Phase 7.** Read the SOUND maintainer entry, driver Kconfig and
  Makefile, and the latest 20 Realtek-subdirectory commits.
- **Phase 8.** Checked the reporter’s playback and S3 observations
  against the hardware IDs and dumps. Inspected the suspend-control
  permissions and the exact-ID match to bound reachability and
  regression risk.
- **Phase 9.** Compared the evidence with the checked-out stable rules.
  The decision relies on the verified hardware behavior, local code
  path, and clean application.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 6c86ff5441cc4..514f798ca51a9 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8354,6 +8354,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1462, 0xb171, "Cubi N 8GL (MS-B171)", ALC283_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x152d, 0x1082, "Quanta NL3", ALC269_FIXUP_LIFEBOOK),
 	SND_PCI_QUIRK(0x152d, 0x1262, "Huawei NBLB-WAX9N", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x152d, 0x1577, "THUNDEROBOT Gravity16G2Pro", ALC256_FIXUP_XIAOMI_PRO15_RESUME),
 	SND_PCI_QUIRK(0x1558, 0x0353, "Clevo V35[05]SN[CDE]Q", ALC256_FIXUP_SYSTEM76_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1558, 0x1323, "Clevo N130ZU", ALC293_FIXUP_SYSTEM76_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1558, 0x1325, "Clevo N15[01][CW]U", ALC293_FIXUP_SYSTEM76_MIC_NO_PRESENCE),
-- 
2.53.0

