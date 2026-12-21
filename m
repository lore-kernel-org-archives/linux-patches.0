Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873585;
	b=L+YROR6R05lzgpqa0lMcr1E/O8LekhST5pZeVW5dd/Y/rkyHQKqGpWD8GgX8M4+ZqnUY
	 LurFmUt1g1CZvzpdXKWv9FstRYrguCqA+zddEkWpJm5cyAW2reW6rc1l5L3KzgsMpbu8u
	 ZrRI9WRbSFVhRk+nv0dtSdDuEvVGv1L0p7wdHS4V/0FM6q4Cab45lrs/Uy3LMx2Sd3sTu
	 Xbwt+mRtwgu3Kwhu+U02fgPPKmK3B1isztTIWToCDUNRjidpgYh2jk6SziEq2o8bFM2l5
	 ApoIMJ0HXYuluFsvySXcKFXptZyv7250zfH8SybqWe24BKnUv2Zg0MnBUllp8Fkc85w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tDLrDWknbc2aSg3BO2M4se9oMESKx9VkQstB6NbKvIM=;
	b=psuUcGxcFoJey00x1JySDwT3g2mzonJrMXFuExqYL8EmEHiD3yb/TQ9EApp+cRan+OSs
	 9CoOluLoyosN8hi3kEUO9gZnCgyH0a4A8K7+Tusk/hAB/HhGuw4gUNJDnzv03VLR8CUUn
	 tkQTv3+eAas6m7ghEdrF5GZBlRWVa0NUFnLdBFdMOHAGc64JkcB5hh7zAIPduU8GQO5JT
	 Xoxe9HEk+xUmvJYM/62Y980z3NGLzPzyI3IsZv+sXh+WnYNqvSSdgu1lqFkJT1n1EkpEZ
	 +txnLsZKbfoUgxv1oqVJr4fKI884Vn/fd/hQGxS6ZDXwN2ep0K5+DidLPV4YZZk4xxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMKdFEnF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE81606CBBE;
	Mon, 21 Dec 2026 17:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMKdFEnF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9085F1F000E8;
	Mon, 21 Dec 2026 17:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873584;
	bh=tDLrDWknbc2aSg3BO2M4se9oMESKx9VkQstB6NbKvIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aMKdFEnFt3WIpBpWF3eqr+4SaAgIw0xoQrVJXrJvM0dSTs3oGPAPL0T7q9b3aOqoZ
	 YywVLEcazIHB9PR69oTKgMKwoN0eym4FfKIpGQJuW6GYZOJN2pjIo0TfMS010pTPf2
	 a4iAI1bykQj1yX4JSlVwa4+pblj6skAwGsIW/pXskDgiqxstGWT987lzh0SxzD6HMb
	 mBb4ZG8rPjPET3XDZK6oZYLijP0+Ox8Az3UzOhIAelZJGUwoKeAM0NEgNJVeO5mZod
	 ovn6fhf02TXP0coMHvPBa31BIqUDUZBp6BMfcFzr7TcM42e4GOC9nPWV2J3Vf4iJXp
	 GQougZFqCX/hQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Catalonia_State <alejandrolibre@disroot.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Fix pop noise on ASUS PRIME B650M-K
Date: Mon, 21 Dec 2026 11:52:03 -0500
Message-ID: <20261221171316.1184659-208-sashal@kernel.org>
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

[ Upstream commit 81c4b0e3545805f18334273d1d0f72ac50f633ef ]

The ASUS PRIME B650M-K motherboard with the ALC897 codec produces a
loud "pop" noise from the audio outputs when the driver initializes
the codec during boot.

Add a specific fixup to toggle the EAPD pin (disable, wait 200ms,
then re-enable) during the initialization phase to eliminate the pop.

Tested-by: Catalonia_State <alejandrolibre@disroot.org>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222096
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261104100427.474270-3-zhangheng@kylinos.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `81c4b0e35458` to the checked-out v7.3.6 tree.** The ASUS
PRIME B650M-K owner reported a loud pop on every boot and a quiet boot
with the corrected driver. The quirk matches the board’s exact subsystem
ID. Two upstream hunks need a context adjustment, but all 21 added lines
can be preserved unchanged. I verified that the adjusted patch applies
and that the affected driver object builds. [Verified v7.3.6
patch](/tmp/alc897-review.xx8809ht/asus-b650m-k-v7.3.6.patch) ·
[Hardware test
report](https://bugzilla.kernel.org/show_bug.cgi?id=222096#c15)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: hda/realtek`. Verb `Fix`. The stated
intent is to suppress a loud pop during boot on the ASUS PRIME B650M-K.
|
| 1.2 Tags | `Tested-by: Catalonia_State <alejandrolibre@disroot.org>` ·
`Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222096` · `Signed-
off-by: Zhang Heng <zhangheng@kylinos.cn>` · `Signed-off-by: Takashi
Iwai <tiwai@suse.de>` · `Link:
https://patch.msgid.link/20261104100427.474270-3-zhangheng@kylinos.cn`.
No `Fixes`, `Reported-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
trailer. |
| 1.3 Body | The author identifies ALC897 initialization as the point
where the audio outputs pop and describes an external-amplifier control
sequence that suppresses it. The message gives no affected kernel
version or electrical diagnosis. |
| 1.4 Hidden fix | The fix is explicit. The symptom, board, codec, and
workaround are all named. [Upstream commit](https://linux.googlesource.c
om/linux/kernel/git/torvalds/linux/+/81c4b0e3545805f18334273d1d0f72ac50f
633ef) |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/hda/codecs/realtek/alc662.c`, **21
additions, 0 deletions**. The only new function is
`alc897_fixup_asus_b650m_depop()`. |
| 2.2 Four hunks | **1.** Add the callback. On `HDA_FIXUP_ACT_INIT`, it
disables the usual EAPD outputs and explicitly disables node `0x1b`,
sleeps 200 ms, then re-enables both. Other actions return immediately.
**2.** Append a fixup ID. **3.** Map that ID to the callback. **4.**
Select it for subsystem ID `1043:87fb`. |
| 2.3 Mechanism | Board-specific amplifier sequencing. The local generic
EAPD helper skips node `0x1b`. The reporter’s codec dump identifies
`0x1b` as the front headphone output and confirms that it supports EAPD.
[EAPD helper](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:343) · [Reporter’s codec
dump](https://bugzilla.kernel.org/attachment.cgi?id=311007) |
| 2.4 Quality and risk | The callback uses existing driver operations
and an exact subsystem match. The material cost is the 200 ms sleep each
time this board runs codec initialization, including reinitialization on
resume. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame traces the surrounding quirk table to the
Realtek driver split, `aeeb85f26c3b`. Following the codec ID into the
old driver identifies `e5782a5d5054` as introducing ALC897 support in
v5.10. That establishes the age of codec support. The first kernel
exhibiting the board-specific pop is unknown. |
| 3.2 Introducing commit | There is no `Fixes:` target to follow. The
bug report also marks the issue as non-regressive. |
| 3.3 File history | Local history includes a timed amplifier quirk for
the CSL Unity BF24B (`de65275fc94e`, simplified by `ef27d8ce0a3b`) and a
Beelink amplifier quirk (`2ce1d17dcbb3`). The upstream parent also
contains `159294c01a0d`, a DECENTA line-in gain fix absent from HEAD. |
| 3.4 Author | Zhang Heng previously contributed the CSL amplifier quirk
and other Realtek fixes. `MAINTAINERS` lists Takashi Iwai, the committer
and second signatory, as a sound maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:25609) |
| 3.5 Dependencies | The ASUS callback uses no symbol from the DECENTA
change. The other two patches in the submission change Lenovo DAC
routing in `alc269.c`. The ASUS fix stands alone. |

## Phase 4 — Mailing list and hardware report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch by patch ID as
**v1, patch 3/3**. `b4 dig -a` found one revision. In the four-message
thread, Iwai accepted all three patches upstream. The thread contains no
objection, requested revision, or stable nomination. [Submission](https:
//patch.msgid.link/20261104100427.474270-3-zhangheng@kylinos.cn) ·
[Maintainer reply](https://lore.kernel.org/r/87zevou09a.wl-
tiwai@suse.de) |
| 4.2 Recipients | `b4 dig -w` identified both sound maintainers,
Takashi Iwai and Jaroslav Kysela, as well as `kailang@realtek.com`,
`linux-sound`, `linux-kernel`, Zhang Heng, and the hardware tester. The
thread records Iwai’s acceptance. |
| 4.3 Bug report | One board owner reported the pop on **every boot**
with default parameters on Bazzite `7.2.7-ogc1.1.fc44.x86_64`. An
initial test with module blacklisting still popped. After repeating the
test without blacklisting, the owner reported a quiet boot and
apparently normal audio. Other system functions failed during that test,
and the owner could not repeat it. The attached codec patch contains the
same hardware operations and subsystem match as the candidate. [Initial
report](https://bugzilla.kernel.org/show_bug.cgi?id=222096#c0) ·
[Corrected test](https://bugzilla.kernel.org/show_bug.cgi?id=222096#c15)
· [Final follow-
up](https://bugzilla.kernel.org/show_bug.cgi?id=222096#c17) |
| 4.4 Series | Patches 1 and 2 are `df6cc85923d9` and `994cd0af4dcd`.
Neither changes the ASUS driver file or supplies a helper used by patch
3. |
| 4.5 Stable discussion | Searches of the stable archive for the board
name and of the stable list index for the board name or bug number
returned no matches. A control query returned results from the same
archive. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `alc897_fixup_asus_b650m_depop()` is the only added or
modified function. |
| 5.2 Callers | `alc662_probe()` selects the matching fixup.
`alc_init()` requests `HDA_FIXUP_ACT_INIT`, and
`__snd_hda_apply_fixup()` dispatches the registered function pointer.
[Quirk selection](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc662.c:1047) ·
[Dispatch](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:784) |
| 5.3 Callees | `alc_auto_setup_eapd()` handles EAPD-capable pins in its
fixed list. `snd_hda_codec_write()` sends values `0` and `2` to node
`0x1b`. `msleep(200)` separates disable from enable. |
| 5.4 Reachability | At boot, HDA probe builds controls, which calls
`snd_hda_codec_init()` and reaches `alc_init()`. `alc_resume()` also
calls `snd_hda_codec_init()`. Opening an accessible PCM device can wake
a runtime-suspended codec and take that resume path.
[Probe](/home/sasha/linux-cve/sound/hda/common/bind.c:124) · [Control
initialization](/home/sasha/linux-cve/sound/hda/common/codec.c:3097) ·
[Realtek resume](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:818) · [PCM power-
up](/home/sasha/linux-cve/sound/hda/common/controller.c:630) |
| 5.5 Similar patterns | The adjacent CSL initialization quirk sleeps
between amplifier GPIO writes. The shared Realtek shutdown helper
already uses EAPD disable and a 200 ms delay for pop suppression. [CSL
quirk](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc662.c:258) ·
[Realtek shutdown helper](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:441) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. This tree binds codec ID `0x10ec0897` to the
ALC662-family driver and lacks the ASUS sequence. The checkout’s
existing `.config` disables Realtek codec support. The issue applies to
builds of this tree that enable the driver. [Codec
ID](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc662.c:1126) ·
[Driver configuration](/home/sasha/linux-
cve/sound/hda/codecs/realtek/Kconfig:54) |
| 6.2 Backport difficulty | **Minor context adjustment.** The unmodified
patch failed `git apply --check` because it expects the DECENTA enum and
table entry. I placed the ASUS entries after the local Beelink entries,
preserving all 21 upstream additions exactly. The adjusted patch passed
`git apply --check --whitespace=error` and `checkpatch.pl`. With Realtek
and ALC662 enabled as modules in an isolated build configuration,
`alc662.o` compiled and contained the new callback. [Verified
patch](/tmp/alc897-review.xx8809ht/asus-b650m-k-v7.3.6.patch) |
| 6.3 Equivalent fix | Board-name, subsystem-ID, and file-history
searches found no equivalent local quirk. The generic initialization
code enables EAPD but lacks the board-specific off/wait/on sequence.
[Local initialization](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:765) |

## Phase 7 — Subsystem and maintainer context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects analog
audio on matching hardware in the ALSA Realtek HDA driver. |
| 7.2 Activity | The 20 most recent local Realtek driver commits include
board-specific fixes for hiss, silent speakers, headset microphones, and
LEDs. The ASUS change follows the driver’s established quirk mechanism.
|

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the affected ASUS board with the ALC897
codec and its Realtek driver enabled. The quirk uses the full 16-bit
subdevice mask for `1043:87fb`. |
| 8.2 Trigger | The documented failure occurs during normal boot without
user action. An ordinary PCM user with device access can also cause
codec reinitialization through runtime resume. The report establishes
the audible symptom at boot only. |
| 8.3 Severity | **MEDIUM.** A loud transient through connected analog
outputs on every reported boot is a recurring hardware defect. The
report documents an audible disturbance. |
| 8.4 Trade-off | **High benefit on the affected board, low regression
risk.** The principal cost is 200 ms on each matching initialization,
potentially noticeable on a runtime wake. The exact match confines that
cost, and the reporter verified relief in one corrected test. |

## Phase 9 — Synthesis

**9.1 Record:** The case for inclusion rests on the reproducible boot
symptom, matching codec dump, successful hardware test, narrow scope,
and verified local build. The limitations are the single successful
test, the reporter’s other system failures during that test, and the
extra resume latency. The first affected release, independent hardware
reproduction on v7.3.6, and the measured effect on resume remain
unverified.

**9.2 Record:** I applied the criteria against the [checked-out stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The dump confirms EAPD on the
explicitly addressed pin. The board owner reported a quiet boot with the
equivalent sequence. The adjusted object compiled. |
| Fixes a real user bug | PASS | The reporter documented a loud pop on
every default boot. |
| Important enough for stable | PASS | A recurring audible hardware
defect falls within the rules’ explicit hardware-quirk category. |
| Small and contained | PASS | 21 additions in one codec file. |
| No new feature or API | PASS | One internal callback, registered
through existing tables. |
| Applies to this tree | PASS | The context-adjusted backport applies
and compiles on v7.3.6. |

**9.3 Record:** The applicable exception is a hardware-specific audio
quirk for an already-supported codec.

**9.4 Record:** Include the context-adjusted ASUS fix by itself. The
DECENTA gain change and the Lenovo series members are unnecessary.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, HEAD, Makefile version, and project-
memory location. The matching project had no memory index. A path-
limited subject search found the candidate on `origin/master`; `git
show` verified its message and trailers. |
| 2 | Read all four diff hunks and checked `git show --numstat`.
Verified one file, 21 additions, and the exact verb and delay sequence.
|
| 3 | Used line-range blame, path-limited file and author histories, a
codec-ID history search, `git show`, and `git merge-base --is-ancestor`.
These established codec-support history, neighboring quirks, the missing
DECENTA context, and the scope of the Lenovo commits. |
| 4 | Ran `b4 dig` and its `-a`, `-w`, and `-m` modes and read the four-
message mbox. Direct web views failed; the mbox, Bugzilla HTML and REST
responses, and attachments provided the original evidence. Compared the
attached test patch with the candidate and inspected the codec dump.
Verified the stable search’s empty response and a successful control
query. |
| 5 | Semcode was unavailable. Used source searches and function-body
inspection to trace quirk selection, dispatch, boot initialization, PCM
power-up, and runtime resume. Checked neighboring amplifier sequences
and the EAPD helper’s pin list. |
| 6 | Verified the exact tag and kernel version, compared HEAD with the
upstream parent, checked ancestry, and searched for an equivalent fix.
Tested raw and adjusted patch application. The bare diff produced a
missing-description warning; the formatted backport passed checkpatch.
Built the object in isolation and verified the callback with `nm`. |
| 7 | Read the sound entry in `MAINTAINERS`, the codec Kconfig and
Makefile, and the 20 most recent path-limited Realtek commits. |
| 8 | Cross-checked the reported frequency and test outcome against
Bugzilla, the exact match against `SND_PCI_QUIRK`, and the latency
exposure against the resume call chain. No local hardware or latency
test was performed. |
| 9 | Compared those results with the local stable rules, including
their explicit provision for hardware quirks and adjusted upstream
backports. |

**YES**

 sound/hda/codecs/realtek/alc662.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc662.c b/sound/hda/codecs/realtek/alc662.c
index c1c7277b6754a..a0efd4596c880 100644
--- a/sound/hda/codecs/realtek/alc662.c
+++ b/sound/hda/codecs/realtek/alc662.c
@@ -284,6 +284,21 @@ static void alc662_fixup_csl_amp(struct hda_codec *codec,
 	}
 }
 
+static void alc897_fixup_asus_b650m_depop(struct hda_codec *codec,
+					  const struct hda_fixup *fix, int action)
+{
+	if (action != HDA_FIXUP_ACT_INIT)
+		return;
+
+	alc_auto_setup_eapd(codec, false);
+	snd_hda_codec_write(codec, 0x1b, 0,
+			    AC_VERB_SET_EAPD_BTLENABLE, 0);
+	msleep(200);
+	alc_auto_setup_eapd(codec, true);
+	snd_hda_codec_write(codec, 0x1b, 0,
+			    AC_VERB_SET_EAPD_BTLENABLE, 2);
+}
+
 enum {
 	ALC662_FIXUP_ASPIRE,
 	ALC662_FIXUP_LED_GPIO1,
@@ -345,6 +360,7 @@ enum {
 	ALC662_FIXUP_CSL_GPIO,
 	ALC897_FIXUP_BEELINK_SER6_AMP,
 	ALC897_FIXUP_LIMIT_LINEIN_BOOST,
+	ALC897_FIXUP_ASUS_B650M_DEPOP,
 };
 
 static const struct hda_fixup alc662_fixups[] = {
@@ -810,6 +826,10 @@ static const struct hda_fixup alc662_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc897_fixup_limit_linein_boost,
 	},
+	[ALC897_FIXUP_ASUS_B650M_DEPOP] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc897_fixup_asus_b650m_depop,
+	},
 };
 
 static const struct hda_quirk alc662_fixup_tbl[] = {
@@ -858,6 +878,7 @@ static const struct hda_quirk alc662_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1043, 0x1b73, "ASUS N55SF", ALC662_FIXUP_BASS_16),
 	SND_PCI_QUIRK(0x1043, 0x1bf3, "ASUS N76VZ", ALC662_FIXUP_BASS_MODE4_CHMAP),
 	SND_PCI_QUIRK(0x1043, 0x8469, "ASUS mobo", ALC662_FIXUP_NO_JACK_DETECT),
+	SND_PCI_QUIRK(0x1043, 0x87fb, "ASUS PRIME B650M-K", ALC897_FIXUP_ASUS_B650M_DEPOP),
 	SND_PCI_QUIRK(0x105b, 0x0cd6, "Foxconn", ALC662_FIXUP_ASUS_MODE2),
 	SND_PCI_QUIRK(0x144d, 0xc051, "Samsung R720", ALC662_FIXUP_IDEAPAD),
 	SND_PCI_QUIRK(0x14cd, 0x5003, "USI", ALC662_FIXUP_USI_HEADSET_MODE),
-- 
2.53.0

