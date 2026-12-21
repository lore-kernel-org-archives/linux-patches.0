Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874289;
	b=BXim4KTQUaNiZVRJCx3RYepGNcSgGe4uSbWGG2EtZphesH6iPj1FYBvztetgfh41kUbM
	 RX5uPg2F1JpX1VsRm91PyxQ7Ys4N+2m1Iuu9bFyl6Zta/mbi5k7B3AvSlrXe6qprERtCP
	 BVz/b7DhZJW+2sbUUbNKdgu12jyjHtxfTk4fZ5hx9/Vf9/Hdq78s3Qpk3jTZaqbZ2YE1p
	 pPOugIIKttIvzeyUvD0aGyZldhsej3A6ZxcDPGwn8G7P922TfoNW19sIfGOJ5z1OJn+JF
	 THm5LiDh5x2JabLrRdp7spcdCM9kZqytMUeezf2HZnAD3BZ9bizLnhK2/zYRbbAxC1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=q1W3zaFihKT1TQ+21JDS0XVikfl6gexrKJuMOayH14s=;
	b=a7y7cv6D22XOi43xtdDgKr314k++4zLiI/IDD0zIb/bGOocPbpa/crT/rnjp4pZ9vwtu
	 dr6AlKxJNjiE+oUsfV5IS5ytP5YAGw1NeH2bmBwamuJ2SWltKqwsBw3kSB7NPqa3PZnQS
	 /by3ThDiP4NqmKrR+0BGx65nfikhaCSTRBzdoIfwEYuRsFYCdVD2mzLcKmem+uGh2txQv
	 e4BuhLQLmMnBk/QU0FB5dtzA1/ItFkTc8F4l5+JXTrfaylQlTtFxPBmroJM56dZ/8u/mM
	 q7+2nSG1Yh7SFJ910TyHZMOifMSdQZJt7idXkDVNmmv+hRBsm3KaKamsqNrQxsuFe/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J61403gg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBA66099C2C;
	Mon, 21 Dec 2026 17:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J61403gg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 906E91F000D9;
	Mon, 21 Dec 2026 17:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874289;
	bh=q1W3zaFihKT1TQ+21JDS0XVikfl6gexrKJuMOayH14s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J61403ggXQBFUYfzte0ZeWt+ldjne6W/Kci2Ea2WlqXBVRuivc4KdaXt9/e1UE1ye
	 E3jII3pliMA3Fjf29rHbfAacEC6NolKOOr1ET3h5L7IWx+zIW5J+EyoZDeUvDpsgef
	 ZXootdz/D4wfgXIdl8pajTr4hFBsccNgD8YO1LuAsNN/710f5R8t0kkccYafnafzbk
	 tjWrWYyRh95XZcNo1dokMQAyLX/pTia34/u6V+REJIeGanUuGOrJxXliZDK6+6rQwM
	 ZhIf8piE7QebAmFGsVwvuvYhctG7YXHqqZo/jK80TC4Rsmw4h1RXnnJHRP/mr8LJeS
	 nDUcFj41LdURg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: James Barnette <calmasacow@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: usb-audio: Add generic implicit feedback quirk for Elgato XLR Dock
Date: Mon, 21 Dec 2026 11:58:17 -0500
Message-ID: <20261221171316.1184659-582-sashal@kernel.org>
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

From: James Barnette <calmasacow@gmail.com>

[ Upstream commit 84ea739fa99f55d774817c885fc9deb69355d5c6 ]

The Elgato XLR Dock (0fd9:00a6) returns digital silence from its
microphone when the playback stream is started before the capture
stream. Starting capture first works.

Enforcing the generic implicit feedback mode
(quirk_flags=0fd9:00a6:0x20000) fixes it: with the flag set, capture
returned valid data in both start orders, while without it every
playback-first trial captured 0 nonzero samples.

Add a quirk entry for the device.

Suggested-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: James Barnette <calmasacow@gmail.com>
Link: https://patch.msgid.link/20261123081549.2237366-1-calmasacow@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `84ea739fa99f` to the checked-out Linux v7.3.6 tree.**
The Elgato XLR Dock can deliver a recording of the expected length
containing nothing but zeros when playback starts first. The reporter
tested both stream orders on the physical dock and found that the
existing implicit-feedback flag restored microphone audio. The candidate
enables that flag for one USB ID. It applies cleanly to v7.3.6, and the
patched `quirks.o` compiles. [Hardware test
results](https://lore.kernel.org/linux-sound/CAOUQ8cqRBXwhrQRN1ASgNZGrAF
k=JXv9zNyrYg67a7U7Ng0QDQ@mail.gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: usb-audio`. Action `Add`. The stated
intent is to enable generic implicit feedback for the Elgato XLR Dock. |
| 1.2 Tags | `Suggested-by: Takashi Iwai <tiwai@suse.de>` · `Signed-off-
by: James Barnette <calmasacow@gmail.com>` · `Link:` [original submissio
n](https://patch.msgid.link/20261123081549.2237366-1-
calmasacow@gmail.com) · `Signed-off-by: Takashi Iwai <tiwai@suse.de>`.
These are all the trailers. |
| 1.3 Body | Playback followed by capture produces digital silence.
Capture followed by playback works. Forcing the flag produced valid
capture in both orders. The body gives no affected-version range and
makes no claim about an internal firmware defect. |
| 1.4 Hidden fix | The subject describes a table addition. The body
identifies the user-visible bug it corrects: a microphone that stops
delivering audio during normal duplex use. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/usb/quirks.c`, **+2/−0**. One hunk
adds one initializer to `quirk_flags_table[]`. No function body changes.
|
| 2.2 Before and after | At probe, the built-in table previously
supplied no flag for `0fd9:00a6`. The new `DEVICE_FLG` entry makes the
existing lookup set `QUIRK_FLAG_GENERIC_IMPLICIT_FB` for that exact
vendor/product pair. |
| 2.3 Mechanism | Hardware-specific feedback selection. On the tested
dock, the active playback feedback source changed from explicit endpoint
`0x81` to capture endpoint `0x82`. Clearing the override and rebinding
restored `0x81`. [Reporter’s endpoint
observations](https://lore.kernel.org/linux-sound/CAOUQ8cqRBXwhrQRN1ASgN
ZGrAFk=JXv9zNyrYg67a7U7Ng0QDQ@mail.gmail.com/) |
| 2.4 Quality | The initializer sets the same bit tested on hardware.
Its nonzero product ID makes it an exact match. Regression exposure is
confined to that ID, including operating modes the reporter did not
test. [Local table lookup](/home/sasha/linux-
cve/sound/usb/quirks.c:2739) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame on local `HEAD` and the candidate’s parent
attributes the neighboring Hauppauge and SteelSeries rows to
`ce47d47e5cc8` and `b98b69c38512`. Neither establishes when the dock
first needed the missing entry. The enabling flag came from
`0f1f7a666139`, first present in the v5.19 development cycle and an
ancestor of local `HEAD`. The first affected kernel is unknown. |
| 3.2 Fixes target | The commit has no `Fixes:` trailer. The original
reporter also could not identify a regression. [Original bug
report](https://lore.kernel.org/linux-
sound/CAOUQ8cqoTYm-0xeh1jk6bPo7Qd81+rFBz+my-
ByMudzZ_6E0wQ@mail.gmail.com/) |
| 3.3 File history | Recent local changes include a Behringer boot-quirk
correction (`e1fc6021ada9`) and a PreSonus sample-rate quirk
(`b732d57875d8`). The candidate is a standalone entry. |
| 3.4 Author | The path-limited author search found this candidate as
James Barnette’s only `sound/usb` commit through the candidate revision.
He supplied the hardware tests. Takashi Iwai, who suggested the flag and
signed the commit, is listed as a sound maintainer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25610) |
| 3.5 Prerequisites | The macro, flag, table lookup and feedback
implementation all exist locally. `sound/usb/implicit.c` is identical
between v7.3.6 and the candidate’s parent. No prerequisite backport was
identified. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v2 by patch ID and
found v1 and v2. Iwai requested a resend because the mailer damaged v1’s
whitespace. V2 corrected the formatting, and Iwai accepted it. Neither
review reply raised a technical objection or requested stable inclusion.
[V1 review](https://lore.kernel.org/linux-sound/877bi56zxa.wl-
tiwai@suse.de/) · [V2 review](https://lore.kernel.org/linux-
sound/87zeuzdiro.wl-tiwai@suse.de/) |
| 4.2 Recipients | `b4 dig -w` identified `linux-sound`, Takashi Iwai
and Jaroslav Kysela. Both maintainers are listed in `MAINTAINERS`. Iwai
replied. There is no formal `Reviewed-by:` or independent `Tested-by:`
trailer. |
| 4.3 Bug report | One dock owner reported repeated desktop microphone
failures and reproduced them with direct ALSA access. On
`7.2.5-3-omarchy`, playback-first failed 4/4 times and capture-first
worked 4/4. In the controlled 48 kHz retest on `7.2.15-1-omarchy`,
baseline playback-first returned **0/96,000 nonzero samples twice**.
With the flag it returned **95,993 and 95,990**. Capture-first also
worked in both flagged trials. [Initial
report](https://lore.kernel.org/linux-
sound/CAOUQ8cqoTYm-0xeh1jk6bPo7Qd81+rFBz+my-
ByMudzZ_6E0wQ@mail.gmail.com/) · [Controlled
retest](https://lore.kernel.org/linux-sound/CAOUQ8cqRBXwhrQRN1ASgNZGrAFk
=JXv9zNyrYg67a7U7Ng0QDQ@mail.gmail.com/) |
| 4.4 Related patches | V1 and v2 are revisions of one patch. A later
submission applies the same flag to the Elgato Wave:3, a different
product (`0fd9:0070`). The dock entry has no dependency on it. [Wave:3
submission](https://lore.kernel.org/linux-sound/20261124-b4-implicit-
fb-v1-1-99c0526a01f0@dennis.gg/) |
| 4.5 Stable discussion | The stable archive returned “No results found”
for `"XLR Dock" OR "0fd9:00a6"`. No stable-specific nomination or
objection was found in the messages examined. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The changed object is the static quirk
table. |
| 5.2 Callers | During USB probe, `usb_audio_probe()` calls
`snd_usb_audio_create()`. Card creation calls
`snd_usb_init_quirk_flags()`, which consults
`snd_usb_init_quirk_flags_table()` on the default configuration path.
[Card initialization](/home/sasha/linux-cve/sound/usb/card.c:710) |
| 5.3 Callees | Stream parsing calls
`snd_usb_audioformat_set_sync_ep()`, which checks the implicit-feedback
quirk before ordinary explicit-feedback handling. For asynchronous
playback, the generic helper checks neighboring interfaces for an
asynchronous isochronous IN endpoint and records the matching endpoint
in the playback format. [Sync selection](/home/sasha/linux-
cve/sound/usb/pcm.c:330) · [Endpoint checks](/home/sasha/linux-
cve/sound/usb/implicit.c:237) |
| 5.4 Reachability | ALSA PCM hardware-parameter setup finds the
matching capture format, opens the synchronization endpoint and
associates it with playback. PCM preparation or trigger starts the
endpoints. A user with access to the PCM device can encounter the
failure through ordinary playback and recording, as the reporter
demonstrated with `aplay` and `arecord`. [PCM setup](/home/sasha/linux-
cve/sound/usb/pcm.c:506) · [Endpoint startup](/home/sasha/linux-
cve/sound/usb/pcm.c:283) |
| 5.5 Similar uses | Local entries for the Yamaha THR5, Steinberg UR22
and M-Audio Fast Track C400 already use this flag on its own. [Existing
entries](/home/sasha/linux-cve/sound/usb/quirks.c:2296) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and affected code | `git describe HEAD` returned
**`v7.3.6`**, commit `1a0388846138`. The Makefile agrees. The driver and
feedback path are present. The local USB-audio sources contain an entry
for Hauppauge `0fd9:0008` and none for the dock’s `0fd9:00a6`. [Local
insertion point](/home/sasha/linux-cve/sound/usb/quirks.c:2410) |
| 6.2 Application and build | `git apply --check --verbose` succeeded at
line 2409 with a 275-line offset. No edit was needed. The patched
`quirks.o` compiled against the prepared v7.3.6 tree. The checkout’s
`.config` disables `CONFIG_SND_USB_AUDIO`, so the isolated object build
explicitly selected it as a module. |
| 6.3 Equivalent fixes | The local ID search, path-limited history
search and feedback code inspection found no equivalent built-in dock
fix. The existing manual override is how the reporter tested the change.
|

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects ALSA USB-
audio operation for one hardware ID. |
| 7.2 Activity | The latest 20 local `sound/usb` commits include device
quirks, mixer fixes and stream-locking fixes. The subsystem is actively
maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of `0fd9:00a6` on kernels built with
`CONFIG_SND_USB_AUDIO=y` or `m`. [Driver
configuration](/home/sasha/linux-cve/sound/usb/Kconfig:13) |
| 8.2 Trigger | Playback is running when microphone capture starts. The
reporter observed this during desktop use and reproduced it with direct
PCM access. Triggering the audio failure requires access to the sound
device. |
| 8.3 Severity | **HIGH for affected users.** Recording appears to
proceed, yet an entire capture can contain only zeros. The reporter
observed completed USB capture transfers carrying silence. [USB and
sample measurements](https://lore.kernel.org/linux-
sound/CAOUQ8cqoTYm-0xeh1jk6bPo7Qd81+rFBz+my-
ByMudzZ_6E0wQ@mail.gmail.com/) |
| 8.4 Trade-off | **High benefit for dock users, low backport risk.**
The controlled test restored a primary device function in the failing
order and preserved capture-first operation. The two-line change uses
the existing driver mechanism and matches one product. |

### Phase 9 — Decision

**9.1 Record:** The evidence for backporting is the measured failure and
recovery, the endpoint change observed on hardware, the exact device
match, and the clean local application and compile. The remaining
uncertainty is hardware coverage. The published dock tests used 48 kHz
on distribution kernels. Dock behavior at 96 kHz, the first affected
release and a physical run on this exact checkout remain unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — the entry sets bit 17, the
exact bit verified on the physical dock. |
| Fixes a real user-visible bug | **PASS** — the reporter reproduced
silent recordings during ordinary duplex use. |
| Important issue | **PASS** — complete loss of microphone audio on
affected starts. Hardware quirks are explicitly covered by the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15). |
| Small and contained | **PASS** — two added lines in one device table.
|
| No new feature or API | **PASS** — selects existing driver behavior
for one USB ID. |
| Applies to the local tree | **PASS** — clean apply check and
successful patched-object compilation. |

**9.3 Record:** The hardware-workaround exception applies. The driver
already supports the dock, and the entry corrects its duplex behavior.

**9.4 Record:** Backport the candidate unchanged to the checked-out
v7.3.6 tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Resolved the exact subject in upstream history. `git show`
confirmed the author, committer, message and four trailers. |
| 2 | `git show --stat --numstat` and the full diff confirmed one hunk,
one exact-ID initializer and +2/−0. Read the `DEVICE_FLG` definition and
table matching code. |
| 3 | Blamed the insertion site on both trees and the flag consumer
locally. Inspected the flag-introduction commit. Ancestry checks placed
it in local `HEAD` and v5.19-rc1, after v5.18. Examined path-limited
file, function and author histories, plus `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w` and `-m`. Read both submission
threads, the original report, the hardware retest, Iwai’s replies and
the separate Wave:3 submission. Direct web access failed. B4 retrieved
the messages and the stable archive’s explicit no-results response. |
| 5 | Semcode was unavailable. Searched local definitions and call sites
and read USB probe, stream parsing, feedback selection, PCM operations,
endpoint startup and sibling quirk entries. Confirmed bit 17 is
`0x20000`. |
| 6 | Verified `HEAD`, the Makefile version, absence of the dock ID and
identical `implicit.c` contents. Dry-applied the upstream diff, then
applied it to a temporary copy of the local driver. A fresh out-of-tree
configuration was declined because the checkout was already prepared.
Used its existing v7.3.6 build headers to compile the temporary patched
object and verified the resulting ELF object. |
| 7 | Read the sound maintainer entry, USB-audio Kconfig and Makefile,
and the latest 20 path-limited subsystem commits. |
| 8 | Cross-checked the sample counts, endpoint addresses and tested
rate against the reporter’s messages. Local USB enumeration found no
`0fd9:00a6`, so local verification covers compilation and code paths
only. |
| 9 | Checked the six requested criteria against the local stable rules,
hardware evidence and applicability results. The verdict does not depend
on an inferred firmware cause, untested sample rate or assumed first
affected release. |

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 5817f44564dd5..6dfa262ab853d 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2594,6 +2594,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_FIXED_RATE),
 	DEVICE_FLG(0x0fd9, 0x0008, /* Hauppauge HVR-950Q */
 		   QUIRK_FLAG_SHARE_MEDIA_DEVICE | QUIRK_FLAG_ALIGN_TRANSFER),
+	DEVICE_FLG(0x0fd9, 0x00a6, /* Elgato XLR Dock */
+		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
 	DEVICE_FLG(0x1038, 0x1294, /* SteelSeries Arctis Pro Wireless */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x1101, 0x0003, /* Audioengine D1 */
-- 
2.53.0

