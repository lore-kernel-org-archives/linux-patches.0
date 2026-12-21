Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874766;
	b=XBUscLt/SQDqzPhsoNW8dFVaDYLRgGW990MNh14q4CcUtu8STPsXbLG3BAwZQbDf7LMs
	 HBsQpliQZ3JAxXNTIMMWJYiYF6RTYME/eWuqstIEAoeqsozha3pM629014b83kI0XYvWs
	 Rbm8ODzEJ5LV1DAxyR0O4B2QHxxm/TcbdT0Mvjr+zzxsZmWmyilY1Ysu1KebYyzNq6udR
	 SIip9Xe6oPCVRYveKkyMyOeerB+WueM/KdlfRIhftdSELzu5NL6Ty6aelvJ6k3DYtFkTF
	 A4HSBGmsA0+80EGcaFsFHVFNdGkz5Qt3bCjjfPkorPUDN5n/ox2+8yCDruWvkcnNErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=z9wv10QYmOPPV6jsV3tBkulaFOhwdN1qyMBCZ/hNFdI=;
	b=NuGCEhhIREGUx89FHTIm7+a7PiwXJQJ+EeIkOvXsntqk6N2lDbURMMIcm6I0eMs29GS+
	 dBtB4NtPWw5yjii4chfm8pg4nqpTutHedNgfG4oU8nlbCgH4OlZn+vFgeeq8VVL8KFOS9
	 knfyplRwMFJTn8ZuRAIlQ+gqJ8pM+qMsRduZ/wzK+/MFWL8NKTtc7pp2d6A0mjsxoPntr
	 9cl8Pq7GnlCvlAovTacN6YaYscH6Rl4qpZq9Wj/uX5c699oQrLkPM5qDuEK5/hxPen7B6
	 2fXZAU/AxPglPzHxcxDWAuAqvWAXRHasZaqqxkgzSYbTm8pE8wa7BtSVIqND5zDUMiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1lbMKz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94A3606B9BD;
	Mon, 21 Dec 2026 17:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1lbMKz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 364F51F000D9;
	Mon, 21 Dec 2026 17:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874766;
	bh=z9wv10QYmOPPV6jsV3tBkulaFOhwdN1qyMBCZ/hNFdI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f1lbMKz3HG27x4/30T57Fv9C6CteI60bGbV6HdmIEvLyHaHHlmtU1Zqm+ysxvy2V8
	 +f7QoAPEvPcimKG8msiP0ubKo6d9GZY0gweE+j9UX1GctX6rHf6dxFEWB+Ebo9dn63
	 5i86Ty2VoyGLMycRBU6pRIoQ9p9Y0EUl1nedtID2ocYawZn0yFQCiBoBEsWmpqyAct
	 cCwzjCepDYOaYC/YLa7NTHaMQTLtWXERrQ87lDti/n32FPrrd964PX1XB54XtG5Ihi
	 y0Rrh6PbJrRRc9+SLyMAWFQUMbBb88xkuMw/49FQ3z7W7uNulOM3h7SfCFA1ripXbr
	 NokEUomjhILCg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andrew Udvare <audvare@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Fix speaker dropouts on MSI GE66 Raider 11UE
Date: Mon, 21 Dec 2026 12:02:44 -0500
Message-ID: <20261221171316.1184659-849-sashal@kernel.org>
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

From: Andrew Udvare <audvare@gmail.com>

[ Upstream commit e6e5b688f2aa5c899fe6d9d89eaffb4bd8d82e51 ]

The speakers on this laptop are driven by a Realtek ALC1316 smart amplifier
sitting behind the ALC298 processing-coefficient tunnel. Nothing configures
it, so it runs on its power-up defaults with silence detection enabled: the
speaker path is muted after roughly 0.2 s of quiet and takes roughly 0.4 s
to reopen. Anything arriving in that window is lost, so the beginning of
every sound that follows a pause is cut off. It is most obvious with speech
synthesis, where the first syllable of each utterance disappears, but it
affects music equally. Headphones do not pass through the amplifier and are
never affected.

Measured on the affected machine with generated tones: isolated 150 ms
bursts spaced one second apart are inaudible, the same bursts spaced 100 ms
apart are heard, and a continuous tone loses only its first 0.4 s.

Add a fixup that programs the amplifier's initialisation sequence at codec
init, which turns silence detection off. Writes go through the tunnel with
coefficient 0x22 selecting the amplifier, 0x23 carrying the 16-bit
register, 0x24 and 0x25 the value's high and low halves, and 0x26
committing.

Link: https://github.com/thesofproject/sof/issues/5842
Signed-off-by: Andrew Udvare <audvare@gmail.com>
Link: https://patch.msgid.link/20260909193104.26508-1-audvare@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e6e5b688f2aa5` to the checked-out Linux v7.3.6 tree.** A
GE66 Raider owner measured complete loss of short sounds on the built-in
speakers and later confirmed that this patch fixed the problem on that
laptop. The local driver supports the ALC298 but lacks the MSI amplifier
setup. All five hunks apply unchanged, and the patched driver object
compiles against this checkout. [Original submission](https://patch.msgi
d.link/20260909193104.26508-1-audvare@gmail.com) · [Owner’s post-fix con
firmation](https://github.com/thesofproject/sof/issues/10475#issuecommen
t-5612401024)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: hda/realtek`. Action `Fix`. The claimed
intent is to restore speaker audio lost after quiet intervals on the MSI
GE66 Raider 11UE. |
| 1.2 Tags | In order, `Link:` [SOF issue
5842](https://github.com/thesofproject/sof/issues/5842), `Signed-off-by:
Andrew Udvare <audvare@gmail.com>`, `Link:` [original submission](https:
//patch.msgid.link/20260909193104.26508-1-audvare@gmail.com), `Signed-
off-by: Takashi Iwai <tiwai@suse.de>`. There are no `Fixes:`, `Reported-
by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`, or stable `Cc:`
trailers. |
| 1.3 Body | The author attributes the dropout to the ALC1316
amplifier’s default silence detection. After about 0.2 seconds of quiet,
reopening the speaker path takes about 0.4 seconds. A 150 ms tone was
inaudible when repeated one second apart and audible when repeated 100
ms apart. Continuous audio lost its beginning. Headphones played
normally. The message gives no affected kernel version or crash trace.
[Original submission](https://patch.msgid.link/20260909193104.26508-1-
audvare@gmail.com) |
| 1.4 Hidden fix | The fix is explicit. The timing measurements explain
why the user loses whole short sounds as well as the first syllable of
speech. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/hda/codecs/realtek/alc269.c`, **50
insertions, 0 deletions**, five hunks. The patch adds one function,
`alc298_fixup_alc1316_amp()`, and four entries that register or select
it. |
| 2.2 Before and after | **Hunk 1** adds the missing amplifier setup,
guarded by `HDA_FIXUP_ACT_INIT`. **Hunk 2** allocates its internal fixup
ID. **Hunk 3** maps that ID to the callback. **Hunk 4** adds automatic
selection for subsystem ID `1462:12fb`. **Hunk 5** adds
`alc298-alc1316-amp` to the existing manual `model=` choices. |
| 2.3 Mechanism | Hardware initialization quirk. The callback selects
amplifier `0x10` with coefficient `0x22`. For each of 39 register/value
pairs, it writes the register through `0x23`, zero through `0x24`, the
low value through `0x25`, and commit word `0xb031` through `0x26`. |
| 2.4 Quality and risk | The loop is bounded by `ARRAY_SIZE(init_seq)`.
The driver already uses the same coefficient-write helper for model-
specific amplifier initialization. The material risk is the hardware-
specific register sequence. The author says it came from the Windows
driver and confirms the result on the target machine. Automatic
selection uses one exact subsystem ID. [Hardware-test confirmation](http
s://github.com/thesofproject/sof/issues/10475#issuecomment-5612401024) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame attributes the adjacent Samsung fixup and
MSI table entries to `aeeb85f26c3bb`, the Realtek driver split. History
traces ALC298 support to `506b62c33a744`, present in v3.19 and in this
checkout. Neither identifies when the GE66 first needed its missing
setup. The earliest verified symptom is the user’s report on 5.17.7.
[Original bug report](https://github.com/thesofproject/sof/issues/5842)
|
| 3.2 `Fixes:` target | No `Fixes:` trailer to follow. The evidence
establishes an omitted board configuration. An exact regression commit
is unknown. |
| 3.3 Related history | The last 20 local changes to the file include
speaker fixes for other laptops. A later upstream change,
`c5acc61d8e486`, extends this quirk to the GE76 by adding another ID.
The GE66 fix stands alone. |
| 3.4 Author | Scoped HDA history through the upstream candidate
returned this patch as Andrew Udvare’s only hit. He is the reporter and
hardware tester. `MAINTAINERS` lists Takashi Iwai and Jaroslav Kysela
for sound. Iwai committed the patch. [Local maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:25610) |
| 3.5 Prerequisites | The candidate names no prerequisite. The local
tree has the fixup dispatcher, coefficient-write helper, model table,
and ALC298 binding it uses. Clean application and compilation confirm
source compatibility. |

### Phase 4 — Mailing lists and bug reports

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the exact patch ID.
`b4 dig -a` found one standalone v1. Iwai called the change non-trivial
and took it through `for-next`. The seven-message thread contains no
objection to the GE66 fix or explicit stable nomination. [Original
thread](https://lore.kernel.org/linux-
sound/20260909193104.26508-1-audvare@gmail.com/T/) · [Maintainer’s
reply](https://lore.kernel.org/linux-sound/87y0d9je36.wl-tiwai@suse.de/)
|
| 4.2 Recipients | `b4 dig -w` listed Udvare, Iwai, Kysela, `linux-
sound@vger.kernel.org`, and `linux-kernel@vger.kernel.org`. Both sound
maintainers received the submission. Iwai replied. [Submission
headers](https://lists.openwall.net/linux-kernel/2026/09/09/2590) |
| 4.3 User evidence | One GE66 owner reported repeatable clipped speech
in 2022, confirmed normal headphone playback, and reported persistence
in 2025. In September 2026 the same owner explicitly confirmed that the
submitted patch fixed the laptop. This provides evidence of both the
fault and the repair. [Bug
report](https://github.com/thesofproject/sof/issues/5842) · [Post-fix re
sult](https://github.com/thesofproject/sof/issues/10475#issuecomment-
5612401024) |
| 4.4 Related work | Benjamin Pryor independently built and tested the
same callback on a GE76 after substituting that machine’s ID,
`1462:1305`. Iwai’s later questions in the thread concerned submission
of that extra ID. It is outside this candidate and provides
corroboration on related hardware. [GE76 test](https://github.com/thesof
project/sof/issues/10475#issuecomment-6381547704) |
| 4.5 Stable discussion | Stable-archive searches for `GE66` and
`ALC1316` returned no matches. I found no stable-specific technical
objection or nomination in the sources checked. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `alc298_fixup_alc1316_amp()` is the sole new function.
All four remaining hunks are registration data. |
| 5.2 Callers | `alc269_probe()` selects the fixup through
`snd_hda_pick_fixup()`. `alc_init()` requests `HDA_FIXUP_ACT_INIT`.
`snd_hda_apply_fixup()` reaches `__snd_hda_apply_fixup()`, whose
`HDA_FIXUP_FUNC` case invokes the callback. [Probe and
selection](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9458)
· [Codec init](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:782) ·
[Dispatcher](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:783) |
| 5.3 Callees | `alc_write_coef_idx()` targets codec node `0x20`. Its
implementation takes the existing coefficient mutex for each index/value
write and issues the HDA set-index and set-processing-coefficient verbs.
[Helper definition](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.h:144) · [Write
implementation](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:28) |
| 5.4 Reachability | Codec setup calls `snd_hda_codec_build_controls()`
→ `snd_hda_codec_init()` → `alc_init()`. `alc269_resume()` also calls
`snd_hda_codec_init()`, so the selected sequence is reapplied on that
path. Ordinary user playback exposes the audible fault. The new loop
executes at codec initialization. [Initial setup](/home/sasha/linux-
cve/sound/hda/common/codec.c:3097) · [Resume](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:1001) |
| 5.5 Similar patterns | The adjacent `alc298_fixup_samsung_amp()` also
selects an amplifier and writes a model-specific sequence at
`HDA_FIXUP_ACT_INIT`. Its addresses and commit word differ. It
establishes the driver pattern and cannot supply the missing GE66 setup.
[Samsung fixup](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:1838) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138e`. The driver binds codec ID `0x10ec0298`. Its local MSI
table entries cover `b120` and `b171`; a search of `HEAD:sound` found no
GE66, `1462:12fb`, or ALC1316 setup. [Codec binding](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9558) · [Local MSI
entries](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8170) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted all five hunks with both standard context and the
supplied 20-line context. I applied the patch to a temporary copy of the
v7.3.6 file, compiled `alc269.o` against this checkout, and verified the
new callback in the object. |
| 6.3 Equivalent fixes | Searches of local sound code and path-limited
history found no alternate GE66 fix. Recent changes to the same tables
did not conflict. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects built-in
speaker playback for one automatically matched laptop in the ALSA
Realtek HDA codec driver. |
| 7.2 Activity | The Realtek directory is active. Its 20 most recent
local commits include speaker, microphone, and mute-LED corrections,
with multiple changes dated November 23, 2026. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the GE66 Raider 11UE with matching subsystem
ID and the ALC269-family codec driver enabled. The checkout’s current
build configuration disables the Realtek driver, but v7.3.6 supports it
through `CONFIG_SND_HDA_CODEC_ALC269`. [Local
Kconfig](/home/sasha/linux-cve/sound/hda/codecs/realtek/Kconfig:45) |
| 8.2 Trigger | Ordinary playback through the built-in speakers after a
quiet interval. A user with playback access can encounter it through
browser speech synthesis or music. The reporter reproduced it
consistently. [Playback
report](https://github.com/thesofproject/sof/issues/5842) |
| 8.3 Severity | **MEDIUM** functional failure. Entire short sounds can
disappear, making spoken output unintelligible. The report establishes
an audible failure without a kernel crash or data-corruption symptom. |
| 8.4 Trade-off | **High benefit on the affected hardware, low overall
regression risk.** The exact match limits automatic exposure. The
owner’s successful test addresses the main uncertainty about the
register values. A runtime test on v7.3.6 covering suspend/resume
remains unverified. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The evidence for backporting is a longstanding user-
visible failure, measured loss of whole sounds, a successful on-device
test, exact hardware matching, and a clean local apply and compile. The
evidence for caution is the length and hardware-specific nature of the
register sequence, which the maintainer also treated as non-trivial. The
exact first affected kernel and the result of a hardware resume test on
v7.3.6 remain unknown.

**9.2 Record:** The checkout’s stable rules explicitly recognize
hardware quirks that fix real user problems. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | The match, lifecycle, and
write sequence are verifiable in code. The owner confirmed the repair on
the target laptop. |
| 2. Real user-affecting bug | PASS | The reporter documented clipped
speech and measured missing short tones. |
| 3. Important issue | PASS | Repeated loss of audible content is a
functional hardware defect covered by the quirk criterion. |
| 4. Small and contained | PASS | One driver file, 50 insertions, 80
hunk-body lines with standard context. |
| 5. No new feature or API | PASS | The new name selects a quirk through
the existing `model=` mechanism. The patch adds no module parameter or
userspace API. |
| 6. Applies to the local tree | PASS | All five hunks apply unchanged
and the patched object compiles. |

**9.3 Record:** The applicable exception is a board-specific audio
amplifier initialization quirk for an existing driver.

**9.4 Record:** The exact-model hardware result and local compatibility
checks justify backporting the commit unchanged to v7.3.6.

### Verification

- **Phase 1.** Matched the subject in path-limited Git history. `git
  show -s` verified the upstream hash, author, committer, complete body,
  and four trailers.
- **Phase 2.** `git show --numstat` and the five-hunk diff verified the
  file, line count, callback, tables, and selector. Counting the
  register pairs returned 39.
- **Phase 3.** Bounded `git blame`, path-limited `git log`, `git show`,
  and `git merge-base --is-ancestor` verified the driver split, ALC298
  support history, local ancestry, author history, and upstream
  presence. Inspection of `c5acc61d8e486` verified that the GE76 change
  only extends the ID table.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants.
  Read all seven archived messages and the two SOF issue discussions.
  Direct Lore HTML access failed, but the thread mbox succeeded. The
  stable archive’s mbox searches returned no results. The original
  `alsa-info` attachments timed out or returned HTTP 504, so I did not
  independently extract the subsystem ID from those attachments.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection traced probe, model and subsystem-ID matching, init,
  resume, fixup dispatch, coefficient writes, and the neighboring
  Samsung implementation.
- **Phase 6.** `git describe HEAD`, the Makefile, and the release commit
  independently identified v7.3.6. `git grep` and scoped history checked
  for an equivalent fix. Both patch-context checks passed. The temporary
  Kbuild object compiled and `nm` found `alc298_fixup_alc1316_amp`. The
  tracked driver file matched `HEAD`.
- **Phase 7.** Read `MAINTAINERS`, the codec Kconfig and Makefile, and
  the last 20 Realtek directory commits to verify ownership,
  configuration, and activity.
- **Phase 8.** Cross-checked the reported speaker/headphone difference,
  tone timings, exact-target result, and separate GE76 result against
  the submission and issue comments. Severity and risk are judgments
  based on those observations and the match scope.
- **Phase 9.** Checked the six requested criteria against the local
  stable rules. Local testing covered the patched object. Full-kernel
  boot, playback, and suspend/resume on physical GE66 hardware were not
  independently tested in this review.

**YES**

 sound/hda/codecs/realtek/alc269.c | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 6cf053bd99383..e3e6f1ec3cd15 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -1848,6 +1848,48 @@ struct alc298_samsung_amp_desc {
 	unsigned short init_seq[2][2];
 };
 
+/*
+ * The MSI GE66 Raider 11UE drives its speakers through a Realtek ALC1316 smart
+ * amplifier, reached over the ALC298 coefficient tunnel. Left unconfigured the
+ * amplifier's silence detection mutes the speaker path after about 0.2 s of
+ * quiet and takes about 0.4 s to reopen, so the start of every sound that
+ * follows a pause is lost. Headphones do not pass through the amplifier and are
+ * unaffected.
+ *
+ * Tunnel layout for ALC286/ALC298: coefficient 0x22 selects the amplifier, 0x23
+ * carries the 16-bit register, 0x24 and 0x25 the value's high and low halves,
+ * and 0x26 commits. Bit 4 of the commit word is a self-clearing go bit.
+ */
+static void alc298_fixup_alc1316_amp(struct hda_codec *codec,
+				     const struct hda_fixup *fix, int action)
+{
+	static const unsigned short init_seq[][2] = {
+		{ 0x0000, 0x01 }, { 0xc001, 0x14 }, { 0xc003, 0x00 }, { 0xc004, 0x11 },
+		{ 0xc005, 0x00 }, { 0xc006, 0x00 }, { 0xc007, 0x11 }, { 0xc008, 0x11 },
+		{ 0xc009, 0x00 }, { 0xc730, 0x06 }, { 0xc612, 0x16 }, { 0xc00f, 0xf7 },
+		{ 0xc00a, 0xd8 }, { 0xc00b, 0xb7 }, { 0xc60b, 0xff }, { 0xc60c, 0x37 },
+		{ 0xc605, 0xf0 }, { 0xc020, 0x00 }, { 0xc022, 0xd6 }, { 0xc023, 0x00 },
+		{ 0xc025, 0xd6 }, { 0xc602, 0x07 }, { 0xc603, 0x07 }, { 0xd101, 0x00 },
+		{ 0xc093, 0x80 }, { 0xc090, 0x87 }, { 0xc091, 0x11 }, { 0xc614, 0x20 },
+		{ 0xc615, 0x0a }, { 0xc616, 0x02 }, { 0xc617, 0x00 }, { 0xc050, 0x80 },
+		{ 0xc051, 0x7f }, { 0xc052, 0x00 }, { 0xc053, 0x70 }, { 0xc054, 0x00 },
+		{ 0xc0a2, 0x01 }, { 0xc09d, 0x80 }, { 0xc09c, 0x71 }
+	};
+	int i;
+
+	if (action != HDA_FIXUP_ACT_INIT)
+		return;
+
+	alc_write_coef_idx(codec, 0x22, 0x0010);
+
+	for (i = 0; i < ARRAY_SIZE(init_seq); i++) {
+		alc_write_coef_idx(codec, 0x23, init_seq[i][0]);
+		alc_write_coef_idx(codec, 0x24, 0x0000);
+		alc_write_coef_idx(codec, 0x25, init_seq[i][1]);
+		alc_write_coef_idx(codec, 0x26, 0xb031);
+	}
+}
+
 static void alc298_fixup_samsung_amp(struct hda_codec *codec,
 				     const struct hda_fixup *fix, int action)
 {
@@ -4298,6 +4340,7 @@ enum {
 	ALC236_FIXUP_HP_15_FD0XXX,
 	ALC236_FIXUP_LENOVO_INV_DMIC,
 	ALC298_FIXUP_SAMSUNG_AMP,
+	ALC298_FIXUP_MSI_GE66_ALC1316_AMP,
 	ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS,
 	ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS,
 	ALC298_FIXUP_LG_GRAM_STYLE_14,
@@ -6177,6 +6220,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc295_fixup_hp_pavilion_mute_led_1b,
 	},
+	[ALC298_FIXUP_MSI_GE66_ALC1316_AMP] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc298_fixup_alc1316_amp,
+	},
 	[ALC298_FIXUP_SAMSUNG_AMP] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc298_fixup_samsung_amp,
@@ -8170,6 +8217,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x144d, 0xc1cc, "Samsung Galaxy Book3 Ultra (NT960XFH)", ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS),
 	SND_PCI_QUIRK(0x1458, 0x900e, "Gigabyte G5 KF5 (2023)", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1458, 0xfa53, "Gigabyte BXBT-2807", ALC283_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1462, 0x12fb, "MSI GE66 Raider 11UE",
+		      ALC298_FIXUP_MSI_GE66_ALC1316_AMP),
 	SND_PCI_QUIRK(0x1462, 0xb120, "MSI Cubi MS-B120", ALC283_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1462, 0xb171, "Cubi N 8GL (MS-B171)", ALC283_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x152d, 0x1082, "Quanta NL3", ALC269_FIXUP_LIFEBOOK),
@@ -8765,6 +8814,7 @@ static const struct hda_model_fixup alc269_fixup_models[] = {
 	{.id = ALC298_FIXUP_HUAWEI_MBX_STEREO, .name = "huawei-mbx-stereo"},
 	{.id = ALC256_FIXUP_MEDION_HEADSET_NO_PRESENCE, .name = "alc256-medion-headset"},
 	{.id = ALC298_FIXUP_SAMSUNG_AMP, .name = "alc298-samsung-amp"},
+	{.id = ALC298_FIXUP_MSI_GE66_ALC1316_AMP, .name = "alc298-alc1316-amp"},
 	{.id = ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS, .name = "alc298-samsung-amp-v2-2-amps"},
 	{.id = ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS, .name = "alc298-samsung-amp-v2-4-amps"},
 	{.id = ALC256_FIXUP_SAMSUNG_HEADPHONE_VERY_QUIET, .name = "alc256-samsung-headphone"},
-- 
2.53.0

