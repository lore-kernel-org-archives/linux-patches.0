Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873807;
	b=p30oRr588l8SvhRMMJQ5dwISJFdVraTcX7M9cKux32p1kt6pcSLQz1JS7tab+LJIpKVL
	 bqC7GEK031po1w6eVGeFtaOn4WumayH1JTd/lW13tWgNvoVWlkurP8Ekv0hDO15D9X0+Q
	 D6Xxfj9Op3Bm2qXmtbG0kJSmR2ZcH/bXePWoEYmJ7p6dQLvKFLN2mPArrb1L0ah3wqual
	 UVYR9ueqBHsr6EIYHeHNlKT2B6mXXAC14sVPlzYbeAkiK5PU8sEgAqIS21chZcx9W/0L2
	 wmTvpglfTiPHA8E0N0t7wPZ75tDCHkB2lvwxJp/jfvV3N5UUaJB9LjeRSgUt2jM02cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PxI8voKRYlQjfllv9KWTSMsPKy83Mr45E0cIFuoeemQ=;
	b=UPqMwuIYiFOC9EVnU2a5U7A5at0xsk1Us2asF1rhZzNllrjnkWkjylaiOwQ33UJlFSiD
	 sYg4d1uxfsVvgkkWh9AReln4+HoaAvgrMSl2rWAnp1jvZmXwQKM8IRVqflUI26Hq2kb16
	 rp1Gsf+CvwsFgxl8rlX1h01pgHaB7CFNS0yFKHIKTo0ynEYypoUxVvuYHAdg7sCRmjHAK
	 Hf2+P1lB1f6BDbkrtLfCg53vaUiqpfDNy8JlubqC9Lj88N5AcaQTFIgFgdPf0EUA0n7da
	 JtSoC25hqN3XgwZ7pgNN+4KvjQxcvCZCVU6t9OeYTrFhi4db+T7IfXwwsOsPEWgBlUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcdPKCJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AA2607207D;
	Mon, 21 Dec 2026 17:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcdPKCJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D48C1F000DC;
	Mon, 21 Dec 2026 17:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873807;
	bh=PxI8voKRYlQjfllv9KWTSMsPKy83Mr45E0cIFuoeemQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DcdPKCJLgqsuv2NClqoFl7ExS6gT1qscJL9qBPWI0wXgso+cgHROeIrd/emtznf77
	 xtywQCkL+QpfRGuCeGKF+K8kfcnMxflj4fvvEZgvxZa+6TEi6wPWXaykZ+G/UlbQY0
	 7DZqcZTBcrSzs9yEAm3p8JZ8nzhleZNxvfejACaiqMWwKMg9lOHzoQ1TDI1qJ/iZbV
	 UsHustgGElqU1nP6uZjsGIRGNaEfDwdir0IBlDpn+3xqZn/mRRNwU379tRIAg3e/5Y
	 gjNeRGmFnxVhCIbZ+rVO5oacZScQ8RmrM0dzh8fdn93+HiiJ4lgl6to5FVZKDTo5qM
	 qCvKH3DjIjsWg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shengyu Qu <wiagn@4d2.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Add native DSD support for NiceHCK Octave
Date: Mon, 21 Dec 2026 11:54:07 -0500
Message-ID: <20261221171316.1184659-332-sashal@kernel.org>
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

From: Shengyu Qu <wiagn@4d2.org>

[ Upstream commit d2636407bf8c056619e0d975f49bd27778e0dca6 ]

NiceHCK Octave is an OEM of TTGK TT39039F01-PROMAX[1] and supports DSD64/
DSD128/DSD256/DSD512[2].

It advertises the UAC2 RAW_DATA format on altsetting 4 of its playback
interface, but without the DSD_RAW quirk flag the driver exposes it only as
a SPECIAL format that cannot be used.

Add QUIRK_FLAG_DSD_RAW for the device (USB ID 3302:39c3), so the altsetting
is exposed as DSD_U32_BE, enabling native DSD playback.

[1] https://www.audiosciencereview.com/forum/index.php?threads/nicehck-octave-dongle-dac.65535/post-2390027
[2] https://szttgk.com/product/HIFIAUDIOMODULE/846.html

Signed-off-by: Shengyu Qu <wiagn@4d2.org>
Link: https://patch.msgid.link/20261112173131.86655-1-wiagn@4d2.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d2636407bf8c` to the checked-out Linux v7.3.6 tree
(`1a0388846138`).** The driver already knows how to expose native DSD.
It is missing the NiceHCK Octave’s USB ID. I tested the reported
descriptor against the local parser before and after applying the two-
line change. The Octave’s format changed from `SPECIAL` to `DSD_U32_BE`,
and all three control cases passed. The patched kernel object also
compiled. Physical playback remains unverified.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: usb-audio`. Action `Add`. The stated
intent is to enable native DSD playback on the NiceHCK Octave. |
| 1.2 Tags | `Signed-off-by: Shengyu Qu <wiagn@4d2.org>` · `Link:
https://patch.msgid.link/20261112173131.86655-1-wiagn@4d2.org` ·
`Signed-off-by: Takashi Iwai <tiwai@suse.de>`. These are the complete
trailers. |
| 1.3 Body | The author reports that playback altsetting 4 advertises
UAC2 `RAW_DATA`. Without the device quirk, ALSA exposes only `SPECIAL`
for that setting, so an application cannot select native DSD. The
message gives the USB ID `3302:39c3`, identifies the OEM module, and
cites its supported rates. It gives no affected kernel version or crash
report. [Original submission](https://patch.msgid.link/20261112173131.86
655-1-wiagn@4d2.org) |
| 1.4 Hidden fix | The word *Add* describes the table edit. The user-
visible problem is a missing format on an already-supported USB DAC. The
local before-and-after test reproduced that distinction. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `sound/usb/quirks.c`, **+2/−0**, one hunk in the
static `quirk_flags_table[]` initializer. No function body changes.
[Upstream commit](https://linux.googlesource.com/linux/kernel/git/torval
ds/linux/+/d2636407bf8c056619e0d975f49bd27778e0dca6) |
| 2.2 Behavior | Before the change, the default table lookup supplies no
DSD flag for `3302:39c3`. Afterward, that exact ID receives
`QUIRK_FLAG_DSD_RAW`. During format discovery, the existing helper
returns `DSD_U32_BE` when the parsed altsetting also has `fp->dsd_raw`.
|
| 2.3 Mechanism | Device identification and format classification. The
parser already recognizes `RAW_DATA` and records it as potentially DSD-
capable. The missing table entry prevents the second half of that check
from succeeding. [UAC2 parser](/home/sasha/linux-
cve/sound/usb/format.c:60) · [DSD quirk check](/home/sasha/linux-
cve/sound/usb/quirks.c:2113) |
| 2.4 Quality | The patch follows an existing exact-ID pattern. The flag
applies to raw-marked settings on that device. It adds no rate, transfer
operation, lock, or allocation. Regression risk is very low. The
physical device’s interpretation of the selected wire format is the
remaining hardware assumption. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `3a572d94bcff` introduced the UAC2 raw-DSD marker, first
present in v4.18. `68e851ee4cfd` moved recognition into
`QUIRK_FLAG_DSD_RAW`, first present in v5.15. Both are ancestors of
local HEAD. These date the mechanism. An omitted device ID has no
identifiable introducing line or first affected release. |
| 3.2 Fixes target | No `Fixes:` trailer, so there is no claimed
regression commit to follow. Blame and ancestry independently establish
that the necessary code is local. |
| 3.3 File history | Local commit `d24b03248ac6` added the adjacent HiBy
FC4 DSD quirk. `2149c011510c` added reset and delay flags for the
different TTGK product `3302:17c2`. Neither supplies a DSD match for the
Octave. |
| 3.4 Author | The path-limited author search found this submission in
its upstream history and no earlier `sound/usb` commit by Shengyu Qu in
local HEAD. `MAINTAINERS` lists Jaroslav Kysela and Takashi Iwai for
sound. Iwai signed off and replied to the submission. |
| 3.5 Prerequisites | The device-entry macro, flag, parser, and format-
mask replacement are all present locally. The commit references no
prerequisite patch. Applying and compiling it standalone confirmed that
no accompanying table edits are needed. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the submission by patch ID. Its
revision search found only **v1**. The complete thread contains the
patch and Iwai’s acceptance. Neither message raises an objection,
requests a revision, nominates it for stable, or reports a playback
test. [Submission](https://patch.msgid.link/20261112173131.86655-1-
wiagn@4d2.org) · [Maintainer reply](https://lore.kernel.org/linux-
sound/87h5hlrj16.wl-tiwai@suse.de/) |
| 4.2 Review coverage | `b4 dig -w` and the message headers confirm both
sound maintainers were addressed and `linux-sound` and `linux-kernel`
were copied. Iwai is the maintainer who replied. |
| 4.3 Report and specifications | The author documents the Linux
symptom. An owner identifies the OEM module, and an independent device
table corroborates the exact USB ID. NiceHCK lists **DSD64, DSD128, and
DSD256** for the retail Octave. TTGK also lists **DSD512** for its
module. DSD512 on the retail unit is unverified. The patch adds no
sample rates, so that discrepancy does not affect applicability. No
affected-user count was established. [Owner’s post](https://www.audiosci
encereview.com/forum/index.php?threads/nicehck-octave-dongle-
dac.65535/post-2390027) · [Device ID
table](https://github.com/Mooling0602/nicehck-linux) · [NiceHCK
specifications](https://www.nicehck.cn/en/store/octave) · [TTGK
specifications](https://szttgk.com/product/HIFIAUDIOMODULE/846.html) |
| 4.4 Series | The archive and `b4` identify one standalone patch. The
author-and-DSD search on `linux-sound` returned that submission alone. |
| 4.5 Stable discussion | Targeted stable-list searches for the product
name and `3302:39c3` returned no matches. The technical assessment rests
on the local code and tests. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | Only table data changes. The relevant functions are
`snd_usb_init_quirk_flags_table()`, `parse_audio_format_i_type()`, and
`snd_usb_interface_dsd_format_quirks()`. |
| 5.2 Callers | During USB probe, `snd_usb_audio_create()` calls
`snd_usb_init_quirk_flags()`, which reads the built-in table on the
default path. USB stream discovery later reaches the type-I parser,
which calls the DSD helper. [Card initialization](/home/sasha/linux-
cve/sound/usb/card.c:724) · [Format parser](/home/sasha/linux-
cve/sound/usb/format.c:158) |
| 5.3 Callees and results | The table lookup ORs the matching flags into
`chip->quirk_flags`. The parser sets `fp->dsd_raw` from the descriptor.
For this combination, the helper returns `SNDRV_PCM_FMTBIT_DSD_U32_BE`,
and the parser uses it as the setting’s format mask. A separate function
discovers supported rates. [Table lookup](/home/sasha/linux-
cve/sound/usb/quirks.c:2739) · [Rate discovery](/home/sasha/linux-
cve/sound/usb/format.c:790) |
| 5.4 Userspace reachability | Probe creates the streams, the UAC2 path
reads `bmFormats`, and `snd_usb_add_audio_stream()` accumulates the
format bits. On PCM open, `setup_hw_info()` exposes that mask to
applications. Local ALSA defines a 32-bit physical width for
`DSD_U32_BE`. `SPECIAL` has no defined physical width. [Stream
registration](/home/sasha/linux-cve/sound/usb/stream.c:520) · [PCM
hardware capabilities](/home/sasha/linux-cve/sound/usb/pcm.c:1119) ·
[ALSA format definitions](/home/sasha/linux-
cve/sound/core/pcm_misc.c:149) |
| 5.5 Similar patterns | The local HiBy FC4 entry uses the same single
flag. It served as a positive control. The neighboring TTGK product
served as a same-vendor negative control. |

### Phase 6 — Applicability to the local tree

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, consistent
with the Makefile. The local driver has the reported default behavior.
Searches found neither `3302:39c3` nor a vendor-wide `0x3302` DSD match.
|
| 6.2 Application | The upstream commit’s ordinary diff passes `git
apply --check` at a line offset of −272 and applies cleanly to a copy of
the local file. The expanded 20-line-context diff in the question fails
strict matching because surrounding entries differ. It passes with
`-C3`. **Use the upstream commit as-is.** |
| 6.3 Equivalent fixes | Local ID, product-name, and path-history
searches found no equivalent built-in fix. The unpatched test returned
exactly `SPECIAL` for the reported raw descriptor. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this decision. The code belongs
to the maintained ALSA USB-audio driver, while the changed behavior is
scoped to one DAC ID. |
| 7.2 Activity | The last 20 local `sound/usb` changes include ongoing
device quirks, descriptor handling, and mixer fixes. The local quirk-
file history includes comparable native-DSD additions. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Owners of USB device `3302:39c3` using
`CONFIG_SND_USB_AUDIO` and native DSD playback. |
| 8.2 Trigger | With default quirks, enumeration classifies the reported
raw setting as `SPECIAL`. An application with access to the playback PCM
encounters the missing format when requesting native DSD. The tested
result is deterministic and requires no timing race. |
| 8.3 Severity | **MEDIUM**, a complete loss of a documented playback
mode for affected users. The reported symptom is confined to that
function. |
| 8.4 Risk–benefit | **High benefit for affected owners, very low
regression risk.** In the test, the two-line entry corrected the Octave
raw setting. Ordinary PCM on the Octave, raw data on the other TTGK
product, and native DSD on the HiBy all retained their expected results.
|

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes a documented hardware
capability, a confirmed local format mismatch, an exact-ID fix, an
existing driver precedent, a successful object build, and a passing
behavioral test. The main limitation is the absence of end-to-end
playback evidence. The retail DSD512 claim and the first affected
release remain unresolved. Neither is required for this format fix.

**9.2 Record:** The local stable rules expressly include device IDs and
hardware quirks. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Patched `quirks.o`
compiled. Before-and-after parser tests passed for the target and three
controls. Test coverage ends at format selection. |
| 2. Real user-visible bug | **PASS** | The local parser lacks the
native DSD format bit for the author-reported descriptor on a DAC sold
with DSD support. |
| 3. Important issue | **PASS** | Device-specific loss of native DSD
qualifies under the documented hardware-quirk rule. |
| 4. Small and contained | **PASS** | Two added lines in one existing
table. |
| 5. No new feature or API | **PASS** | The driver flag, native DSD
implementation, and userspace format already exist. |
| 6. Applies to this tree | **PASS** | The upstream commit applies
directly to v7.3.6 and the patched object builds. |

**9.3 Record:** The applicable exception is an exact device ID enabling
an existing hardware quirk.

**9.4 Record:** Backport the upstream commit without modification to
this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository and version with `git rev-parse`, `git
describe HEAD`, and the Makefile. Located the candidate with a path-
limited subject search on `origin/master`. Read its full message and
trailers with `git show`. |
| 2 | Inspected the complete diff, stat, table initializer, flag lookup,
and parser branches. Confirmed one file, one hunk, +2/−0. `git diff
--check` passed. |
| 3 | Ran targeted blame on the table neighbors, raw marker, flag
predicate, and mask replacement. Rechecked against the pinned checkout
SHA. Compared release-tag source for the historical first appearances,
checked ancestry with `git merge-base --is-ancestor`, and searched file,
author, and function history with paths restricted to USB audio. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read both messages.
Initial web and Atom archive requests did not return the thread or
search results. The `b4` mailbox and archive mailbox searches succeeded.
Retrieved the cited owner post and OEM page directly, and checked the
retail specifications and independent USB ID listing. |
| 5 | Semcode was unavailable. Used `git grep` and pinned source reads
to trace probe, descriptor parsing, stream registration, PCM open,
hardware-parameter handling, physical widths, and separate rate
discovery. |
| 6 | Compared the working file’s blob hash to pinned HEAD. Checked the
ordinary and expanded diffs, applied the ordinary diff to a temporary
copy, and searched local code and history for the ID or an equivalent
match. The checkout’s source file remained clean. |
| 7 | Read the sound entry in `MAINTAINERS`, USB-audio `Kconfig`, and
the last 20 path-limited subsystem and quirk-file commits. |
| 8 | Built the patched `quirks.o` with Kbuild. Compiled and ran an
isolated host test using the local quirk table, lookup, and parser
function bodies with synthetic descriptors. The Octave raw mask changed
from `0x80000000` (`SPECIAL`) to `0x10000000000000` (`DSD_U32_BE`). All
three controls passed before and after. |
| 9 | Checked the six criteria against the local stable rules.
**Unverified:** physical USB descriptors, audible playback, retail
DSD512 operation, and affected-user count. No Octave was attached to the
test host. |

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index d94422e1b424f..1ed7e84ae7474 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2751,6 +2751,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_DSD_RAW),
 	DEVICE_FLG(0x3302, 0x17c2, /* TTGK Technology USB-C Audio */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
+	DEVICE_FLG(0x3302, 0x39c3, /* NiceHCK Octave */
+		   QUIRK_FLAG_DSD_RAW),
 	DEVICE_FLG(0x339b, 0x3a07, /* Synaptics HONOR USB-C HEADSET */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x3443, 0x930d, /* NexiGo N930W 60fps Webcam */
-- 
2.53.0

