Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873417;
	b=MRYfLIHCFfUV5Fu9Nl6+FtjU+YsZhxc3WIMLTaKDrO+2ZeWqASbQwwEEBKbt2JCIqadD
	 ZjTkuIX1wz/zOmcXaSDOI+kVn9smF/DqiiIqahzTCM8pgq3WWTzdAgzuuFYQwaSEH27/j
	 PnXueWI00OfocPDmkQCBQhiy/vuUQskf8NO62m4qWD2hjPSVn2Pdu06+jI7K6g/23JOTd
	 /hr5/2jleyUcTt8fRKhn/CKRcwTxNB8IzcDuMa8y6jRWWGa65J11lGg4vX+qUqO/0n/Gt
	 WpVC8Lx+tKs1lpLwqyQGFh6cGGHpBvAh26ys5oXEcsNMa46iCjFRiCOt36e/6m4eRpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8w8J7wzVvr7atqrCUnbBMUeIg0xfylQeVgBKMYvY/oE=;
	b=24RCkmyicv4ViA0U1z1048rRCu+iYODwewW6M75aKv6SsTzGa3Atbam8ZEYoQ7fi8g7F
	 5X7rv6wvJADwtUX7M27lBbg3PLAygZ8NbEh6eJrCpsT9B9nlEyIUClglMUxEmZCxDqizp
	 GosuD8jx7LbjAZN00nt1XaFIm29TkUxo16VmeT3SJ7ie9uTCs3dwV4XIURpLrjV78m1ax
	 QdtGAvg3A9d7VMoMjrUAzDV9aqx+b0/DHhNQs/vzVavolWcNHSvHXeSOnLI0OSynB3qLp
	 Ua0Ujmf7xAZqZz1/q+fQCy0qVfQSMnaeI1tpWP2NCiNQLZS/5qVgvV680QDH0u+LXCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZX+mWCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C49607C8B5;
	Mon, 21 Dec 2026 17:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZX+mWCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 138A01F000E7;
	Mon, 21 Dec 2026 17:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873417;
	bh=8w8J7wzVvr7atqrCUnbBMUeIg0xfylQeVgBKMYvY/oE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RZX+mWCbQU0fwqxRHfSDTdwcVmlDx2dEKamJZvukaBfZBe2BVuNNbu/eHBHGjMVPd
	 2TryJAoGjdsMWbZC75Rvd1aTpd7yjVsK6VnrKTFNvgG4OcRUnJghnn3Zn7CL1l6k9i
	 gf9+IkfAEvK/CG4z89hkI5biV4M4ltMd4D31h0O8QGtxn+dBy/7z1plVZya0NV4m79
	 XUZZjQV/q3cqdSSbLbciq3NZBflwDLB3u1q9ogrP2imXmQOiMzWVllzwaAut7wJZjD
	 Og1bjb93FaSsvkemY3x/e6e65g31J1xkvhqT0S1Pi9qUP2zbmlBesEokopm9hMdGjI
	 ocTf89wRqavrA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Harry Nixon <harryanixon@yahoo.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda: Fix speakers on ThinkBook Plus G3 IAP
Date: Mon, 21 Dec 2026 11:50:32 -0500
Message-ID: <20261221171316.1184659-117-sashal@kernel.org>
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

[ Upstream commit 12455e2b8c3ae5ca368f368d8169ca37e9f718be ]

Lenovo ThinkBook Plus G3 IAP shares PCI SSID 17aa:3891 with Yoga Pro
7 14AHP9, but has a different codec SSID (0x17aa3875). Use
HDA_CODEC_QUIRK to select ALC287_FIXUP_CS35L41_I2C_2 and add ACPI
_SUB values 17AA3845/17AA3846 to the CS35L41 property table, since
the BIOS provides no _DSD.

Reported-by: Harry Nixon <harryanixon@yahoo.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222053
Tested-by: Harry Nixon <harryanixon@yahoo.com>
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261001033920.111061-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `12455e2b8c3a` to the locally checked-out **v7.3.6** tree. Its
current driver selects the Yoga speaker fixup on the ThinkBook and lacks
both amplifier property entries. The reporter confirmed audible playback
after applying all five table entries. The commit applies to v7.3.6
without code changes, and both patched source files compiled. [Hardware
test report](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c12)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | **ALSA / HDA**, verb **Fix**. Restore the built-in
speakers on the Lenovo ThinkBook Plus G3 IAP. |
| 1.2 Tags | `Reported-by` and `Tested-by` both name Harry Nixon
`<harryanixon@yahoo.com>`. `Signed-off-by` names Zhang Heng
`<zhangheng@kylinos.cn>` and Takashi Iwai `<tiwai@suse.de>`. There are
no `Fixes`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers. The
remaining two trailers are [Closes — Bugzilla
222053](https://bugzilla.kernel.org/show_bug.cgi?id=222053) and [Link —
original submission](https://patch.msgid.link/20261001033920.111061-1-
zhangheng@kylinos.cn). |
| 1.3 Body | The ThinkBook and Yoga Pro 7 14AHP9 share PCI subsystem ID
`17aa:3891`. The ThinkBook has codec subsystem ID `17aa:3875`, and its
firmware omits the amplifier `_DSD` properties. The message gives no
affected version or crash trace. The report identifies silent speakers
and two failed amplifier probes on Ubuntu `7.0.0-34-generic`. [Original
report](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c0) |
| 1.4 Hidden fix | The subject states the bug directly. The reason both
drivers need entries is independently demonstrated by the reporter’s
partial-patch and complete-patch tests. [Partial
test](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c7) · [Complete
test](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c12) |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `sound/hda/codecs/realtek/alc269.c` adds four lines.
`sound/hda/codecs/side-codecs/cs35l41_hda_property.c` adds four. Total
**+8/−0**, comprising five table entries and three comment lines. No
function changes. |
| 2.2 Hunk behavior | **Hunk 1** inserts codec `17aa:3875` before the
shared Yoga PCI entry, selecting `ALC287_FIXUP_CS35L41_I2C_2` during
codec probe. **Hunk 2** supplies two externally boosted amplifiers, left
then right, with reset GPIO index 0 for `_SUB` values `17AA3845` and
`17AA3846`. **Hunk 3** maps `CSC3551` with either `_SUB` to
`generic_dsd_config`, making those settings reachable during amplifier
probe. |
| 2.3 Mechanism | Two hardware-description problems combine. The first
matching PCI entry selects the Yoga fixup, and the amplifier driver
falls back to firmware that lacks `cirrus,dev-index`. On the reported
machine, fixing only the properties let both amplifiers probe, but the
speakers remained silent while the Yoga fixup was active. [Probe
results](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c7) ·
[Diagnosis of the PCI
match](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c11) |
| 2.4 Quality and risk | The new codec entry uses a full device-ID mask.
Other codec IDs skip that entry and can still match the existing Yoga
PCI rule. Both ACPI IDs reuse an existing configuration also used by
Lenovo `17AA3865` and `17AA3866`. The main validation limit is physical
playback coverage for `17AA3845`. [Local match logic](/home/sasha/linux-
cve/sound/hda/common/auto_parser.c:1023) · [Existing amplifier
profiles](/home/sasha/linux-cve/sound/hda/codecs/side-
codecs/cs35l41_hda_property.c:127) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame through the Realtek driver split `aeeb85f26c3b`
traces the shared PCI entry to `ad22051afdad9`, present in mainline
**v6.10** and in this checkout. That dates the conflicting Yoga match.
The first kernel on which this ThinkBook had silent speakers is
unverified. The neighboring Lenovo amplifier fallback entries trace to
`7a62ab9180196`. |
| 3.2 Fixes target | No `Fixes` trailer to follow. I inspected
`ad22051afdad9` directly. It added the `17aa:3891` bass-speaker quirk
for the Yoga, which explains why replacing that entry outright would
risk regressing the Yoga. |
| 3.3 File history | Local history includes `6485da8579e2b`, a similar
Lenovo Legion CS35L41 quirk. Recent Realtek changes concern other
machines. The candidate is a standalone patch. |
| 3.4 Author | Zhang Heng is a recurring HDA quirk contributor. The
path-limited author history includes ThinkBook G8+ support
(`4322ac247f4ce`) and a previous Lenovo quirk-order correction
(`7e77c09e23dae`). Sound maintainer Takashi Iwai committed this patch.
[Sound maintainers](/home/sasha/linux-cve/MAINTAINERS:25611) |
| 3.5 Prerequisites | v7.3.6 contains `HDA_CODEC_QUIRK`, codec-aware
first-match lookup, the two-amplifier I²C fixup, the property
dispatcher, and `generic_dsd_config`. No prerequisite backport was
identified. |

### Phase 4 — Mailing list and hardware report

| Step | Record: |
|---|---|
| 4.1 Submission | `b4 dig` matched the exact patch ID. It found one
revision, posted October 1, 2026. The thread contains the patch and
Iwai’s acceptance reply. Neither message raises an objection, requests
changes, or nominates the patch for stable. [Submission](https://lore.ke
rnel.org/all/20261001033920.111061-1-zhangheng@kylinos.cn/) ·
[Maintainer reply](https://lore.kernel.org/all/87cxtrxggx.wl-
tiwai@suse.de/) |
| 4.2 Recipients | `b4 dig -w` identified sound maintainers Takashi Iwai
and Jaroslav Kysela, Cirrus maintainers David Rhodes and Richard
Fitzgerald, the sound and kernel lists, the Cirrus patches list, and the
reporter. The thread documents Iwai’s response. [Original submission](ht
tps://lore.kernel.org/all/20261001033920.111061-1-zhangheng@kylinos.cn/)
|
| 4.3 Bug report | One identified user reported that the speaker sink
showed active playback while both amp probes failed with `-EINVAL`.
After restoring the missing codec hunk, the reporter heard the startup
sound and music. The working `7.0.14` log shows codec match `17aa:3875`
and separate left and right amplifier bindings for `17AA3846`.
[Report](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c0) ·
[Playback
confirmation](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c12) ·
[Working boot log](https://bugzilla.kernel.org/attachment.cgi?id=310975)
|
| 4.4 Series | `b4 dig -a` found a single v1 patch. All five functional
entries in the Bugzilla test patch match the commit. The reporter’s ACPI
dump independently confirms that the same `CSC3551` device can return
**either** `_SUB` value and declares two I²C addresses, `0x40` and
`0x41`. [Test
patch](https://bugzilla.kernel.org/attachment.cgi?id=310941) · [ACPI
dump](https://bugzilla.kernel.org/attachment.cgi?id=310937) |
| 4.5 Stable discussion | Searches by subject and bug reference found no
separate stable-list discussion. This is a search result only and
carries no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The affected objects are
`alc269_fixup_tbl`, `cs35l41_config_table`, and
`cs35l41_prop_model_table`. |
| 5.2 Callers | `alc269_probe()` passes the codec table to
`snd_hda_pick_fixup()`. On the amplifier side, `cs35l41_hda_read_acpi()`
calls `cs35l41_add_dsd_properties()`, which walks the model table. Its
selected callback, `generic_dsd_config()`, walks the configuration
table. [Codec probe](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9458) · [ACPI
probe](/home/sasha/linux-cve/sound/hda/codecs/side-
codecs/cs35l41_hda.c:1914) · [Property dispatcher](/home/sasha/linux-
cve/sound/hda/codecs/side-codecs/cs35l41_hda_property.c:576) |
| 5.3 Callees | The selected fixup invokes `cs35l41_fixup_i2c_two()`.
During pre-probe, `comp_generic_fixup()` initializes component matching
for two `CSC3551` I²C amplifiers and installs the PCM playback hook.
`generic_dsd_config()` supplies GPIO mapping, channel position and boost
configuration. [Component setup](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:3292) · [Two-amp
fixup](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:3407) ·
[Property handling](/home/sasha/linux-cve/sound/hda/codecs/side-
codecs/cs35l41_hda_property.c:243) |
| 5.4 Reachability | These are normal codec and I²C driver probe paths.
`cs35l41_hda_i2c_probe()` calls `cs35l41_hda_probe()`, which reads ACPI
and propagates a property failure as a probe error. Users experience the
result during ordinary playback. [I²C entry point](/home/sasha/linux-
cve/sound/hda/codecs/side-codecs/cs35l41_hda_i2c.c:13) · [Probe error
handling](/home/sasha/linux-cve/sound/hda/codecs/side-
codecs/cs35l41_hda.c:1985) |
| 5.5 Similar patterns | The same local codec table places specific
Legion codec entries before a shared PCI entry. The Lenovo 13X entries
demonstrate the corresponding two-amp property fallback. [Codec ordering
precedent](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8375)
· [Property precedent](/home/sasha/linux-cve/sound/hda/codecs/side-
codecs/cs35l41_hda_property.c:127) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Yoga PCI entry is present. A search of `HEAD` found
neither the ThinkBook codec entry nor either amplifier `_SUB` entry
under `sound/hda`. [Local Yoga entry](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:8393) |
| 6.2 Application | The commit’s standard Git diff passes `git apply
--check` against both the checkout and index. The supplied 20-line-
context rendering fails on an unrelated `0x3856` context row absent
locally. The ordinary commit diff needs **no adjustment**. I applied it
to temporary copies of the v7.3.6 files and compiled both patched
objects. |
| 6.3 Equivalent fixes | Searches by model, IDs and bug reference found
no equivalent local fix. The local automatic Cirrus companion detector
handles `CSC3554`, `CSC3556`, and `CSC3557`. Its device table does not
cover this machine’s `CSC3551`. [Companion detector](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:3313) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in scope. The affected subsystem is
ALSA HDA, specifically the Realtek ALC287 codec and Cirrus CS35L41 I²C
speaker amplifiers on this laptop. |
| 7.2 Activity | The most recent 20 local HDA commits include speaker,
headset, LED and probe fixes. Recent changes to the two candidate files
include comparable model-specific speaker quirks. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Platform- and driver-specific. Affected users run the
ThinkBook Plus G3 IAP with the ALC269-family codec driver and CS35L41
I²C side-codec support. [Realtek Kconfig](/home/sasha/linux-
cve/sound/hda/codecs/realtek/Kconfig:45) · [Cirrus
Kconfig](/home/sasha/linux-cve/sound/hda/codecs/side-codecs/Kconfig:43)
|
| 8.2 Trigger | Normal driver probe on the affected hardware. An
ordinary playback attempt exposes the silence without requiring
privileged user action or a timing race. [Observed
behavior](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c0) |
| 8.3 Severity | **HIGH for the affected device function.** Both built-
in speakers are unusable even though the audio stack presents a running
speaker sink. [Reporter’s
diagnostics](https://bugzilla.kernel.org/show_bug.cgi?id=222053#c0) |
| 8.4 Trade-off | **High benefit for affected owners, low regression
risk.** Playback recovery is demonstrated. The change adds five exact
table entries, reuses working driver paths, and preserves the existing
Yoga PCI fallback. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes the reproduced
failure, the partial test showing why both drivers need the change, the
working stereo binding log, the firmware evidence for both IDs, and a
clean local application and object build. The remaining uncertainty is
runtime coverage. The documented hardware test used `17AA3846` on
`7.0.14`. Playback on `17AA3845` and a hardware boot of the patched
v7.3.6 tree were not independently verified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — match order verified in
source, five functional rows matched to the hardware test patch,
playback confirmed by the reporter. |
| Fixes a real user-visible bug | **PASS** — both amp probes failed and
the built-in speakers were silent. |
| Important issue | **PASS** — complete loss of a hardware function. The
local stable rules explicitly recognize hardware quirks. [Stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10) |
| Small and contained | **PASS** — eight additions across three existing
tables in two HDA driver files. |
| No new feature or API | **PASS** — the patch selects and parameterizes
existing driver behavior. |
| Applies to the local tree | **PASS** — standard diff applied to v7.3.6
source copies and both patched objects compiled. |

**9.3 Record:** The applicable exception is a hardware-specific audio
quirk for existing drivers.

**9.4 Record:** The hardware test and the local probe paths support
taking the complete commit for v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository and detached `HEAD` with `git rev-
parse`, `git describe HEAD`, and the Makefile version fields. The
matching project directory had no memory index. A path-limited subject
search on `origin/master` located `12455e2b8c3a`. `git show` verified
the author, committer, body and trailers. |
| 2 | Inspected `git show --numstat`, the full diff, quirk macros,
configuration struct and neighboring rows. Confirmed three hunks, five
functional entries, three comment lines and no removals. `git diff
--check` passed. |
| 3 | Ran line-limited blame on both files. Following the Realtek split
required correcting the historical pathname to
`sound/hda/codecs/realtek.c`. Blame there and `git show ad22051afdad9`
confirmed the Yoga entry’s origin. Ancestry checks placed it in v6.10
and `HEAD`, outside v6.9. Path-limited file, function, subject and
author histories established the neighboring fixes and contributor
record. |
| 4 | Ran `b4 dig` with the commit, `-a`, `-w`, and `-m`. Read both
messages in the saved thread. Direct web fetches failed, but Bugzilla
HTML, REST comments and attachments were retrieved separately. Compared
the test patch’s five rows with the commit, inspected the working boot
log, and disassembled the DSDT with `acpixtract` and `iasl`. Verified
both `_SUB` returns, two I²C addresses and no `_DSD` in the speaker
device. The archive subject search returned the two sound-list messages.
Stable-specific searches returned no match. |
| 5 | Semcode was unavailable. Source searches and direct reads traced
the codec registry, match loop, pre-probe callback, playback hook, I²C
entry point, ACPI fallback and property dispatcher. Inspected sibling
codec and amplifier entries for precedent. |
| 6 | Searched `HEAD` for the model and all relevant IDs, checked
candidate ancestry, and inspected the automatic companion detector. Ran
standard, cached and 20-line-context apply checks. Compared surrounding
source to identify the wide-context mismatch. Built both patched sources
as x86-64 relocatable objects against the checkout’s prepared v7.3.6
headers. Verified both ACPI strings in the amplifier object. The tracked
driver files remained clean. |
| 7 | Read the `SOUND` and Cirrus `MAINTAINERS` entries and reviewed the
last 20 path-limited HDA commits. |
| 8 | Checked the driver Kconfig entries and compared the reporter’s
initial failures, partial fix, successful playback and final left/right
binding log. Physical coverage is documented for one machine using
`17AA3846`. |
| 9 | Checked the findings against the local stable rules. The local
build covered the two changed objects. Full-kernel boot and second-
variant playback remain unverified. |

**YES**

 sound/hda/codecs/realtek/alc269.c                   | 4 ++++
 sound/hda/codecs/side-codecs/cs35l41_hda_property.c | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a0e0405d713d3..2c03c9eeee4bb 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8461,6 +8461,10 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x17aa, 0x3870, "Lenovo Yoga 7 14ARB7", ALC287_FIXUP_YOGA7_14ARB7_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x3871, "Lenovo ThinkBook 16p Gen 3 ARH", ALC287_FIXUP_YOGA7_14ARB7_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x3874, "Legion 7i 16IAX7", ALC287_FIXUP_CS35L41_I2C_2),
+	/* Lenovo ThinkBook Plus G3 IAP shares PCI SSID 17aa:3891 with Lenovo Yoga
+	 * Pro 7 14AHP9; use codec SSID to distinguish them.
+	 */
+	HDA_CODEC_QUIRK(0x17aa, 0x3875, "ThinkBook Plus G3 IAP", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x3877, "Lenovo Legion 7 Slim 16ARHA7", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x3878, "Lenovo Legion 7 Slim 16ARHA7", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x387d, "Yoga S780-16 pro Quad AAC", ALC287_FIXUP_TAS2781_I2C),
diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
index c4f2bbed07480..272421d1bc8bf 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
@@ -126,6 +126,8 @@ static const struct cs35l41_config cs35l41_config_table[] = {
 	{ "10433A60", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 1, 2, 0, 1000, 4500, 24 },
 	{ "17AA3865", 2, EXTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, -1, -1, 0, 0, 0 },
 	{ "17AA3866", 2, EXTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, -1, -1, 0, 0, 0 },
+	{ "17AA3845", 2, EXTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, -1, -1, 0, 0, 0 },
+	{ "17AA3846", 2, EXTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, -1, -1, 0, 0, 0 },
 	{ "17AA386E", 2, EXTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 2, -1, 0, 0, 0 },
 	{ "17AA386F", 2, EXTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, -1, -1, 0, 0, 0 },
 	{ "17AA3874", 2, EXTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, -1, -1, 0, 0, 0 },
@@ -579,6 +581,8 @@ static const struct cs35l41_prop_model cs35l41_prop_model_table[] = {
 	{ "CSC3551", "10433A40", generic_dsd_config },
 	{ "CSC3551", "10433A50", generic_dsd_config },
 	{ "CSC3551", "10433A60", generic_dsd_config },
+	{ "CSC3551", "17AA3845", generic_dsd_config },
+	{ "CSC3551", "17AA3846", generic_dsd_config },
 	{ "CSC3551", "17AA3865", generic_dsd_config },
 	{ "CSC3551", "17AA3866", generic_dsd_config },
 	{ "CSC3551", "17AA386E", generic_dsd_config },
-- 
2.53.0

