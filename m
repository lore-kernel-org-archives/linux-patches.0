Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875426;
	b=44rxV7WHA165qxg1qqQBnMrN9hWEsJikeZkN8HDA5rU92EZY5rcSSY9Bdx3iKvC9lSD6
	 /tbu/+Kb5muqAP3x6sUimWWIK1Cfqiwp/sI4YzSll9DlEbVzo3baalgutRgVfB2czj76F
	 shHELhp3ctXLC048Z5dYkjJep//mUABsSZiULxH1OYtN5mRRyWexexomFeVkBQsPMm8oo
	 Ea47+0uchS/gb4efGDkkYVGULpi0ik3O1g/dsvYWCTptyU9PoU8DigxHpYvwVFbbS2/Yh
	 40vNDCD+TapPG5xQ8wqgRXOhLjEI94VbI9vfzAoY0ZzRKqDDShDOwwMK4Np95rK90Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UgwNTlw3GrPYc/OMC8gB5ywkEMJz4GowrTvK3cjXkLo=;
	b=OUNWGGXq5FrpZdR59G7D2PFnZ1B7nOdkhk4xrcfEOmmydI2FwEs4bDB3jSPNDuCRGcVk
	 tUAA1tQhDtviFhWDjnlcxOCxnxVyLp0e1puVK2ZSrUPgtk+ASjREzk3klUqYAsVT+kePK
	 AVaOZo8xn6bbbumWmqlEJYrmsHBHWDFvA+c/3hvcRg446F+LjxQcpA59qgWx2HbYyvNAn
	 8MxgwQGqHiaXbhlp6RS5L/YSA3GORsqP2Jw2U4EfU7uhGUc8m/c+AHmCx7cjSzkELUefU
	 gBl1EBGA0zkQMVlqK1xJjOrsEVBRmawxVs+AxDpM5//pKT02+zSduP1rXnrb8DKgIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYWah+wy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95BB60DAA24;
	Mon, 21 Dec 2026 17:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYWah+wy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947411F000DA;
	Mon, 21 Dec 2026 17:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875426;
	bh=UgwNTlw3GrPYc/OMC8gB5ywkEMJz4GowrTvK3cjXkLo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UYWah+wyIV3zQd/sY8kvlTbRmfFtkwO7v0Qt9U3JXmjCO7ahLuLNTAP2Tst0Zk3re
	 JHWSWuV1BPAQOEuIL5ugp2UEtZtJnI71O+hz2sT3qRHrBjnP0fOcYrRmC9DnUWkhDP
	 KL4d/v0Uj27FkkNFLA2mwrYYE8JuG8fszhOcubgcPJwtplAwxfKlLZ+S5k4KmMJh4U
	 Jt/wri5wQ6rfrCCmvncFJTcorqa+M7OG+XvWA0hdJ8B+wWYeBttQI0Jx8fNyLUOAS1
	 i4Z8GPNbjUYEO3z9CG0etgFJu6U1DSA1iqW8ozjO/sMKv5jm3cMKipM800KpSwu+I0
	 MZES0wF3dov6A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kuangyi Chiang <ki.chiang65@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Add delay quirk for HIK camera
Date: Mon, 21 Dec 2026 12:08:49 -0500
Message-ID: <20261221171316.1184659-1214-sashal@kernel.org>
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

From: Kuangyi Chiang <ki.chiang65@gmail.com>

[ Upstream commit 7786d2f00871d9647c5c5fd883580a2b570ffbd1 ]

Audio control requests that set the volume sometimes time out on the
HIK 1080P Camera (2bdf:0280).

Adding a 1ms delay between control messages avoids the issue. Apply
QUIRK_FLAG_CTL_MSG_DELAY_1M for this device.

Signed-off-by: Kuangyi Chiang <ki.chiang65@gmail.com>
Link: https://patch.msgid.link/20261029032856.7100-1-ki.chiang65@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7786d2f00871` to the checked-out v7.3.6 tree.** The HIK
1080P Camera (`2bdf:0280`) has a documented intermittent volume-control
timeout. The patch enables an existing ALSA workaround for that exact
USB ID. It applies cleanly, and the patched `quirks.o` builds. The main
uncertainty is hardware verification on v7.3.6 itself. The author tested
on 7.2.4, and no matching camera was attached locally. [Author’s
hardware test report](https://lore.kernel.org/linux-
usb/CAHN5xi3NY2AUQK2=M80RYkx1N-bA8=zPEE6Y5400EYyMv1=aCg@mail.gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ALSA: usb-audio:` is the subsystem. “Add” enables a
control-message delay for one camera. |
| 1.2 Tags | `Signed-off-by: Kuangyi Chiang <ki.chiang65@gmail.com>` ·
`Link:
https://patch.msgid.link/20261029032856.7100-1-ki.chiang65@gmail.com` ·
`Signed-off-by: Takashi Iwai <tiwai@suse.de>`. These are the complete
trailers. |
| 1.3 Body | Setting volume sometimes times out. The author reports that
spacing control messages by 1 ms avoids the failure. The commit gives no
affected kernel version, failure rate, or underlying hardware diagnosis.
|
| 1.4 Hidden fix | The subject describes a table addition. The body
identifies the user-visible operation it repairs. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `sound/usb/quirks.c`, **+2/−0**. One initializer in
`quirk_flags_table[]`. No function changes. |
| 2.2 Before and after | The default lookup currently finds no HIK
entry. With the patch, device initialization sets
`QUIRK_FLAG_CTL_MSG_DELAY_1M` for `2bdf:0280`. Subsequent USB audio
class control transfers through `snd_usb_ctl_msg()` request a 1–2 ms
sleep after the transfer. |
| 2.3 Mechanism | This is a hardware timing workaround. It spaces
successive requests from the caller. The USB transfer timeout and retry
logic stay as implemented. |
| 2.4 Quality and risk | The product ID is nonzero, so this entry
requires an exact vendor/product match. The cost is added latency on all
qualifying audio class control requests for this camera, including
requests other than volume writes. [Local delay
implementation](/home/sasha/linux-cve/sound/usb/quirks.c:1993) · [Local
matching logic](/home/sasha/linux-cve/sound/usb/quirks.c:2739) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The missing HIK entry has no line to blame.
`f748385471f72` introduced the flag-based delay in the v5.15 development
cycle and is an ancestor of local `HEAD`. The adjacent VIVO entries date
to 2024. The first kernel on which the HIK audio symptom occurred is
unknown. |
| 3.2 Introducing commit | There is no `Fixes:` target. The author
describes a device timing requirement and identifies no kernel
regression that introduced it. |
| 3.3 File history | The last 20 local changes include other device-
specific workarounds, including `19eadf550ba51` for SPACETOUCH control-
message timing. The HIK change has no companion change in its diff. |
| 3.4 Authorship | The path-limited author search found this commit on
`origin/master` and no earlier `sound/usb` commit by Kuangyi Chiang on
local `HEAD`. Takashi Iwai, listed as a sound maintainer, committed it
upstream. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25610) |
| 3.5 Prerequisites | `DEVICE_FLG`, the flag definition, the table
lookup, and the post-transfer sleep all exist locally. The ALSA
workaround can be backported on its own. |

### Phase 4 — Mailing lists and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the upstream patch by
patch ID and found one revision, v1. The audio thread contains the
submission and Iwai’s acceptance. Neither message raised an objection or
requested stable inclusion. [Original
patch](https://lore.kernel.org/linux-
sound/20261029032856.7100-1-ki.chiang65@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/linux-sound/875wyhswk6.wl-tiwai@suse.de/)
|
| 4.2 Recipients | `b4 dig -w` identified Kuangyi Chiang, sound
maintainers Jaroslav Kysela and Takashi Iwai, `linux-sound`, and `linux-
kernel`. Iwai replied. There is no formal `Reviewed-by` or independent
`Tested-by` trailer. |
| 4.3 Bug evidence | The author reported failures on ASMedia ASM1142,
Etron EJ168, Etron EJ188, and Intel xHCI. The tested EHCI host worked
without the delay. A published log records an audio control request
returning `-110`. These are observations from one reporting team. An
affected-user count is unavailable. [Controller results and audio error
log](https://lore.kernel.org/linux-
usb/CAHN5xi1M+g3Sy8YkRKpZuU7EtTxiyi0ZD6y5TCcAZTrpxUpHNw@mail.gmail.com/)
|
| 4.4 Related work | A separate UVC patch addressed video controls on
the same camera. The author tested delays in each driver and reported
that the other driver could still time out. Delaying both paths
prevented both symptoms in their tests. A media reviewer requested root-
cause analysis for the UVC change. The ALSA entry has no code dependency
on it. [Cross-driver tests](https://lore.kernel.org/linux-media/CAHN5xi1
_T=C1v=hDqoHxLtc9uuZO5Evsv2hS2-ZSGd3_mo=qSA@mail.gmail.com/) · [Media
review](https://lore.kernel.org/linux-
media/20261029085610.GC2673734@killaraus.ideasonboard.com/) |
| 4.5 Stable discussion | Stable archive searches by camera name and USB
ID returned no match. I found no stable-specific objection or nomination
in the reviewed material. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | The sole changed object is
`quirk_flags_table[]`. Its direct consumer is
`snd_usb_init_quirk_flags_table()`. |
| 5.2 Callers | At probe, `usb_audio_probe()` calls
`snd_usb_audio_create()`, which calls `snd_usb_init_quirk_flags()`. The
default initialization path consults the table. At transfer time,
`snd_usb_ctl_msg()` calls `snd_usb_ctl_msg_quirk()`. [Card
initialization](/home/sasha/linux-cve/sound/usb/card.c:710) · [Transfer
wrapper](/home/sasha/linux-cve/sound/usb/helper.c:71) |
| 5.3 Callees | The lookup ORs the matched flags into
`chip->quirk_flags`. The transfer wrapper calls `usb_control_msg()` and
then the quirk hook. With an initialized chip, a class request, and this
flag, the hook calls `usleep_range(1000, 2000)`. |
| 5.4 Reachability | An ALSA `SNDRV_CTL_IOCTL_ELEM_WRITE` on a writable
volume control reaches `mixer_ctl_feature_put()`. A changed value goes
through `snd_usb_set_cur_mix_value()` and
`snd_usb_mixer_set_ctl_value()` to the USB class request. The setter
returns `-ETIMEDOUT` immediately on that error. A user with the
requisite control-device access can exercise this path. [ALSA
ioctl](/home/sasha/linux-cve/sound/core/control.c:2057) · [Mixer
callback](/home/sasha/linux-cve/sound/usb/mixer.c:1569) · [USB
setter](/home/sasha/linux-cve/sound/usb/mixer.c:474) |
| 5.5 Precedent | The two adjacent VIVO products, `2d95:8011` and
`2d95:8021`, already select the same flag. [Existing
entries](/home/sasha/linux-cve/sound/usb/quirks.c:2546) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree and code | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The driver contains the affected control path and lacks
a HIK device or vendor match. The checkout’s `.config` disables
`CONFIG_SND_USB_AUDIO`. The issue concerns users who enable that driver
when building this tree. |
| 6.2 Application | `git apply --check --index --verbose` accepted the
upstream diff at line 2543 with a −266-line offset. No edits were
needed. I also applied the patch to a temporary copy of the local source
and compiled `quirks.o`. |
| 6.3 Other fixes | Local history and source searches found no
equivalent HIK workaround. The reporter was asked about `7c0c31c66a7f9`,
which **is** in this tree. It changes xHCI dequeue handling after
transfer cancellation. It adds no inter-request delay, and the thread
provides no HIK retest establishing that it resolves the symptom.
[Reporter’s response about the test
kernel](https://lore.kernel.org/linux-
usb/CAHN5xi3NY2AUQK2=M80RYkx1N-bA8=zPEE6Y5400EYyMv1=aCg@mail.gmail.com/)
|

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — ALSA USB audio. The patch’s runtime
impact is limited to one camera ID within that subsystem. |
| 7.2 Activity | The last 20 local `sound/usb` commits include mixer,
probe, and device-quirk fixes. The subsystem is actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of camera `2bdf:0280` with `snd-usb-audio`
enabled. The author’s tests show that the host controller also affects
whether the symptom appears. |
| 8.2 Trigger | Changing a writable hardware volume control can produce
the timeout intermittently. It is reachable in ordinary userspace with
ALSA device access. Its frequency on v7.3.6 is unverified. |
| 8.3 Severity | **MEDIUM** — a requested volume change can fail. The
audio evidence establishes a functional failure. It provides no evidence
of a kernel crash, corruption, or security impact. |
| 8.4 Trade-off | The benefit is reliable hardware volume control on
affected setups. Regression risk is low. The observable cost is the 1–2
ms sleep requested for each qualifying transfer, including on HIK setups
that previously worked. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For** — documented audio timeout, physical-
device tests, exact-ID scope, existing mechanism, clean application,
successful object build. **Against** — added control latency on this
camera. **Unresolved** — underlying hardware cause, first affected
release, and physical reproduction on v7.3.6. The video-control symptom
has separate coverage. |
| 9.2 Stable criteria | **1 PASS** — the implementation matches the
workaround tested by the author. **2 PASS** — a real volume-control
operation fails. **3 PASS** — the local rules expressly recognize
hardware quirks. **4 PASS** — two added lines in one table. **5 PASS** —
the existing flag and API suffice. **6 PASS** — the patch applies
cleanly and the changed object compiles. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 Exception | Device-specific hardware timing workaround in an
existing driver. |
| 9.4 Decision basis | The demonstrated audio benefit and exact device
match justify the small latency cost. The local tree has every
prerequisite. |

### Verification

- **Phase 1.** Matched the supplied subject and blob IDs to upstream
  commit `7786d2f00871d9647c5c5fd883580a2b570ffbd1`. Read the complete
  message and trailers with `git show` and verified upstream ancestry.
- **Phase 2.** Inspected `git show --numstat` and the full diff.
  Confirmed one table entry, +2/−0. `git diff --check` passed.
  `checkpatch.pl` reported 0 errors and 0 warnings.
- **Phase 3.** Blamed the neighboring entries, flag branch, and table
  macro. Used path-limited file, function-name, flag, and author
  history. Ancestry checks placed `f748385471f72` between v5.14 and
  v5.15-rc1 and in local `HEAD`. Checked the sound maintainer listing.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the matched
  two-message mailbox and the related linux-usb and linux-media threads.
  Direct browser access failed and archive feed requests returned HTTP
  403. Lore’s mailbox interface succeeded. Stable searches returned no
  matches, and a known release query confirmed the stable archive was
  responding.
- **Phase 5.** Traced probe, table lookup, ALSA ioctl dispatch, the
  writable mixer callback, USB transfer, timeout return, and delay hook
  in local source. Checked both neighboring VIVO entries.
- **Phase 6.** Checked `git describe`, `HEAD`, Makefile version,
  `.config`, file status, patch applicability, local HIK history, and
  relevant ALSA, USB core, xHCI, and UVC source. Read `7c0c31c66a7f9`
  and verified its ancestry. Compiled the patched object in `/tmp`. With
  Python ELF tooling unavailable, used `objdump` and `objcopy` to verify
  exactly one compiled HIK entry with flag `0x200`, identical to both
  VIVO entries.
- **Phase 7.** Checked `MAINTAINERS`, the driver’s Kconfig and Makefile,
  and the last 20 local subsystem commits.
- **Phase 8.** Cross-checked the reported controllers and timeouts
  against the author’s test reports and the local control-write path.
  USB sysfs enumeration found no attached `2bdf:0280`. **Unverified:** a
  hardware run on v7.3.6, the failure rate on this tree, and the
  underlying hardware cause.
- **Phase 9.** Compared those results with the checkout’s stable rules,
  including their explicit hardware-quirk provision.

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 7ce242ba0461d..bab30b0a4b223 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2727,6 +2727,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
 	DEVICE_FLG(0x2b73, 0x0047, /* AlphaTheta EUPHONIA */
 		   QUIRK_FLAG_PLAYBACK_FIRST | QUIRK_FLAG_GENERIC_IMPLICIT_FB),
+	DEVICE_FLG(0x2bdf, 0x0280, /* HIK 1080P Camera */
+		   QUIRK_FLAG_CTL_MSG_DELAY_1M),
 	DEVICE_FLG(0x2d95, 0x8011, /* VIVO USB-C HEADSET */
 		   QUIRK_FLAG_CTL_MSG_DELAY_1M),
 	DEVICE_FLG(0x2d95, 0x8021, /* VIVO USB-C-XE710 HEADSET */
-- 
2.53.0

