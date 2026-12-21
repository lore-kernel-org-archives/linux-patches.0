Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874302;
	b=y2qJvF+uniAyidgx7de4PR/ZyM0vMYsiAANyuxV7CgXXnxJ8D9YSr/FimcKVPnh+lgj0
	 mRImN2ur3wgnE8STIhhdU50FkOH9yAswVF4dJgHvwzyInVFUw3Z3c5PCPlecb7r0wMnJO
	 kFRoOhyAxaleHZCQUV1lr3tnFobSop8RMIBm2M7Q37KUcA4GoHE+/Yr+g9nRUB93t7E3L
	 O/zatoSuCOEQ+ZnnRmITWKTPbo2Kxkmd/ngYB5dtPg2t6zd05pFBeZud6uG2dCywgY92d
	 BeqmV9ng8qGxEcO6hDtUIhsUIRNB4Ekk8bUkgYYcu/RgM5EDteijvYkxLTbPLj0xvOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=V9sw3jyYO0BzprPYI2HhJwI1oKpdRwmU7f03gZLOPow=;
	b=hKEuMkVxEd0SiIWRkvJbzuDJEBrEowfJ1o1vI3HUwqwTLawOd8tiL1KdfBJXigQprT3p
	 0o3y+0bgf+OVho3ep9iJJmvm/2DOouvo/VEV2Pucu9V3RkwznabKjj4p/kAx/sHuv5PlM
	 hmC6jXWaaUimvyQruK9tuvdsYXuCuqRpS7Rfm9EXz13RD9OEilia7gO9LdsEBHXvHcCE3
	 6J6HMGF7+UTBcLNb9aYEDJLYnf4E6xDxdv8CwAD+iQgOzVLstufDPwwYuonHLPO99JQ5o
	 ZuiOYWG/fRoJg8QkHvH/T4lFbiSUQ54VkX8Bp9/kRcFeGcGezYSMNxR6TUbJ9HtRUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdHLpByU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272B4606E10E;
	Mon, 21 Dec 2026 17:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdHLpByU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9141F000DA;
	Mon, 21 Dec 2026 17:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874302;
	bh=V9sw3jyYO0BzprPYI2HhJwI1oKpdRwmU7f03gZLOPow=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PdHLpByUs6svoXdmBYGTBdbeQuhoTAkpUNp1l4z4ngStiRLg1HaAThv92GQ1TziXI
	 m4YepzZCpYS57Dn2xdBxMBdPetp4yaI7FkCqO+RO37wxIkIr8lcvO11MyMNHdVHUBl
	 qC674eDYze9Af5GrT3C4ckEwOS1e+wbkGgQH926+Ej/GkqAaQ3DGuHDvuVUBexXTGT
	 AzrWcD7BfAcPW3WslPQMoN8gC/kRWO8hjbzN3x8rOGUWM83ej/HgwppM0vzQKaoh/D
	 Me7SMVa4FT2VfOCzDooXRvP/L4CXtY74cQSzZ+ypqshCSg1DIEJCx24VnsuhR+AxXn
	 af1nTp+28FkPw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sandro Pischinger <kernel@sandropischinger.de>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Add iface reset quirk for TASCAM US-16x08
Date: Mon, 21 Dec 2026 11:58:24 -0500
Message-ID: <20261221171316.1184659-589-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Sandro Pischinger <kernel@sandropischinger.de>

[ Upstream commit 293821f3c53eb89d1ee6a92925750164d04826be ]

When suspending and resuming the playback stream, audible
glitching/chirping appears on the audio interface's output for several
seconds.

On playback stream resumption, I observed an increase in feedback rate
up to 48,038Hz. This stabilized back to 48,000Hz after ~20s.

This is mitigated by applying an interface reset on stream resumption,
as introduced by John Keeping on the TASCAM Model 12.

Link: https://lore.kernel.org/20221129130100.1257904-1-john@metanate.com

Signed-off-by: Sandro Pischinger <kernel@sandropischinger.de>
Link: https://patch.msgid.link/20261012124255.10485-1-kernel@sandropischinger.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Analysis: ALSA: usb-audio: Add iface reset quirk for TASCAM US-16x08
(upstream 293821f3c53eb), for the local v7.3.6 tree

This is a hardware quirk entry for a device the tree already supports.
It applies cleanly and has a clear failure mode the user can hear. My
answer is YES.

## Phase 1: Commit message

**1.1 Subject.** Record: subsystem `ALSA: usb-audio`; verb "Add"; it
adds an interface-reset quirk for the TASCAM US-16x08 (USB ID
0644:8047).

**1.2 Tags.** Record:
- `Link:` to John Keeping's 2022 Tascam Model 12 patch, which introduced
  the flag.
- Author's SoB: Sandro Pischinger.
- `Link:` to the patch.msgid of the submission.
- Maintainer SoB: Takashi Iwai.
- There is no Reported-by, Tested-by, Fixes: or Cc: stable tag. The
  missing Fixes:/Cc: stable is expected for this review and is not held
  against it.

**1.3 Body.** Record:
- Symptom: after the playback stream is paused and resumed, the output
  glitches and chirps for several seconds.
- The author measured the explicit-feedback rate climbing to 48,038 Hz
  and taking about 20 s to settle back to 48,000 Hz.
- Fix: force an interface reset when the stream restarts. This is the
  same workaround as the Model 12.

**1.4 Hidden fix?** Record: it is not hidden. It is an openly stated
hardware workaround for a misbehaving device.

## Phase 2: Diff analysis

**2.1 Inventory.** Record: one file, `sound/usb/quirks.c`, +3 lines in
`quirk_flags_table[]`. No functions change; it is a single table entry.

**2.2 Behaviour change.** `snd_usb_init_quirk_flags_table()`
(quirks.c:2739) stops at the first entry that matches.
- Before: 0644:8047 fell through to `VENDOR_FLG(0x0644, /* TEAC Corp. */
  QUIRK_FLAG_CTL_MSG_DELAY | QUIRK_FLAG_IFACE_DELAY)`.
- After: the new `DEVICE_FLG` entry matches first. It carries
  `CTL_MSG_DELAY | IFACE_DELAY | FORCE_IFACE_RESET`.
- So the two flags the device already had are kept. The only new
  behaviour is `FORCE_IFACE_RESET`.

**2.3 Mechanism.** Record: hardware workaround (category h). In
`snd_usb_endpoint_stop()` (endpoint.c:1711), the flag makes playback
(OUT) endpoints set `ep->need_prepare = true` and `iface_ref->need_setup
= true`. On the next start, the interface is switched to alt 0 and back,
which clears the device's stale feedback state.

**2.4 Quality.** Record: the patch is obviously correct and minimal. The
flag only acts on this device, and only on playback-endpoint stop. The
same flag is already used here by Esoteric D-05X, TEAC Model 12, UD-701,
UD-507, Esoteric XD, AB13X and SPACETOUCH. Regression risk is very low:
at worst one device does an extra interface re-setup on stream restart.

## Phase 3: Git history

**3.1 Blame.** Record: `QUIRK_FLAG_FORCE_IFACE_RESET` and its consumer
came from 67df411db3f02, "ALSA: usb-audio: Add quirk for Tascam Model
12" (in for-linus-2022122101, the v6.2 cycle). It is in this tree.

**3.2 Fixes: tag.** Record: none. This adds a quirk entry, so there is
no buggy commit to trace.

**3.3 File history.** Record: recent changes to `quirks.c` in v7.3..HEAD
are all independent quirk entries. Upstream, the commit sits among other
standalone quirk additions in the v7.4 merge window. It is not part of a
series and has no prerequisites.

**3.4 Author.** Record: this is Sandro Pischinger's only commit under
`sound/`. It was applied by subsystem maintainer Takashi Iwai.

**3.5 Dependencies.** Record: none. The flag, the vendor entry and the
endpoint logic are all present. `git apply --check` succeeds on v7.3.6
with only a -246 line offset.

## Phase 4: Mailing list

**4.1 Thread.** Record:
- `b4 dig -a` found one revision only: v1 on 2026-10-12. lore returned
  503 for the full thread fetch.
- I fetched the thread with `lei` instead: two messages, the patch and
  Takashi's reply "Applied to for-next branch now. Thanks."
- No NAKs, objections or stable nominations.

**4.2 Reviewers.** Record: sent to tiwai, with Cc to perex, John Keeping
(author of the original flag), linux-sound and LKML. The maintainer
applied it.

**4.3 Bug report.** Record: no separate report. The author describes
their own hardware with measured feedback rates, which is effectively
their testing.

**4.4 Series.** Record: standalone patch.

**4.5 Stable list.** Record: searching lore/stable for "US-16x08" found
only stable postings of unrelated US-16x08 mixer fixes. This commit has
no stable discussion and no known rejection.

## Phase 5: Code semantics

**5.1 Functions.** Record: none modified. Data-only change.

**5.2 Callers.** Record: `snd_usb_init_quirk_flags_table()` runs at
device probe. The flag is read in `snd_usb_endpoint_stop()` on every
stream stop.

**5.3 Callees.** Record: the flag drives `need_prepare` and
`need_setup`, which the endpoint prepare path (endpoint.c:1369/1429)
handles by re-running interface setup.

**5.4 Reachability.** Record: any user who pauses or resumes playback,
or hits an xrun, on this device triggers the path. That is ordinary use.

**5.5 Similar patterns.** Record: 7+ existing TEAC/Esoteric and other
entries use the same flag. The Model 12 precedent describes the
identical feedback-rate climb after a stream pause.

## Phase 6: Local tree

**6.1 Code present?** Record:
- The tree is v7.3.6 (`git describe`, Makefile).
- US-16x08 is supported: mixer_quirks.c:4431 handles `USB_ID(0x0644,
  0x8047)`.
- The flag and its consumer exist.
- The upstream commit is not an ancestor of HEAD.

**6.2 Backport difficulty.** Record: applies cleanly with an offset.

**6.3 Related fixes already here.** Record: none for this device ID.

## Phase 7: Subsystem

**7.1 Subsystem.** Record: `sound/usb`, a common USB audio driver,
PERIPHERAL. Only this device is affected.

**7.2 Activity.** Record: active subsystem, with frequent quirk
additions that routinely go to stable.

## Phase 8: Impact and risk

**8.1 Who is affected.** Record: owners of the TASCAM US-16x08 only.

**8.2 Trigger.** Record: pausing or resuming playback, or an xrun. This
is common in normal use, especially pro-audio and DAW workflows.

**8.3 Severity.** Record: audible glitches lasting several seconds on a
professional audio interface, a functional defect. The Model 12 commit
also reports occasional cases where the rate never recovers and output
goes silent. That was observed on the Model 12, not verified on the
US-16x08. Severity: MEDIUM.

**8.4 Risk vs. benefit.** Record: medium benefit for affected users,
very low risk (3-line table entry, one device, existing well-used flag).
The ratio is favourable.

## Phase 9: Synthesis

**9.1 Evidence.**
- For:
  - Device-specific quirk, which is an explicit stable exception
    category.
  - Fixes a real defect the author measured.
  - Uses an existing flag already applied to six other TEAC/Esoteric
    entries in the same table.
  - Keeps the device's existing vendor flags.
  - Maintainer-applied with no objections.
  - Applies cleanly.
- Against:
  - The severity is audio glitches, not a crash.
  - It went to for-next rather than for-linus, so Takashi did not treat
    it as urgent.
- Unresolved: whether US-16x08 playback and capture use separate
  interfaces. Model 12 does, and that is why the reset there doesn't
  disturb capture. The author tested on real hardware.

**9.2 Stable rules.**
1. Obviously correct and tested: PASS. Trivial table entry, tested by
   the author on the device.
2. Fixes a real bug: PASS. Reproducible glitching with measured
   feedback-rate drift.
3. Important issue: PASS under the hardware-quirk exception. The
   device's audio is broken after a pause or resume.
4. Small and contained: PASS. +3 lines.
5. No new features or APIs: PASS. Existing flag, existing driver.
6. Applies to the local tree: PASS. Clean apply verified.

**9.3 Exception category.** Record: hardware quirk/workaround (USB audio
quirk flag).

**9.4 Decision.** This is a classic hardware quirk for a device the 7.3
tree already supports. The flag it relies on has been here since v6.2,
it keeps the device's existing flags, and it applies cleanly. It fits
the stable rules' hardware-quirk exception and the risk is minimal.

## Verification
- [Phase 1] Parsed tags: two Link:s and the author/maintainer SoBs. No
  Reported-by, Tested-by or Fixes:.
- [Phase 2] Read `snd_usb_init_quirk_flags_table()`
  (quirks.c:2739-2761): first match returns, so the device entry
  overrides the TEAC vendor entry. The new entry keeps
  CTL_MSG_DELAY|IFACE_DELAY, so only FORCE_IFACE_RESET is new.
- [Phase 2] Read `snd_usb_endpoint_stop()` (endpoint.c:1700-1716): the
  flag sets need_prepare/need_setup only for OUT pipes.
- [Phase 2] Read the flag documentation in usbaudio.h:215.
- [Phase 3] `git show 67df411db3f02`: the Model 12 commit added the
  flag, in for-linus-2022122101. It describes the same feedback-rate
  climb after a pause.
- [Phase 3] Upstream commit 293821f3c53eb found on origin/master, first
  in next-20261013 (v7.4 merge window).
- [Phase 3] The author has only this one commit under `sound/`.
- [Phase 4] `b4 dig -a`: one revision only (v1). The full thread fetch
  got 503, so I used `lei q`: the patch plus Takashi's "Applied to for-
  next branch now".
- [Phase 4] Cc list includes John Keeping, perex, linux-sound and LKML.
- [Phase 4] lore/stable search for "US-16x08": only unrelated mixer-fix
  postings.
- [Phase 5] grep found the flag used by D-05X, Model 12, UD-701, UD-507,
  Esoteric XD, AB13X and SPACETOUCH entries in this tree.
- [Phase 6] `git describe HEAD` = v7.3.6. `merge-base --is-ancestor`
  says the commit is not in the tree. `git apply --check` succeeds
  (offset -246). mixer_quirks.c:4431 confirms US-16x08 support.
- UNVERIFIED: whether US-16x08 uses separate playback and capture
  interfaces (it matters for whether the reset could disturb a running
  capture). The author's hardware testing reduces the concern.
- UNVERIFIED: whether the "rate never recovers" case seen on the Model
  12 also happens on the US-16x08. It did not affect the decision.

**YES**

 sound/usb/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index b16d510463cba..7f5e2cd9c1786 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2503,6 +2503,9 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 	DEVICE_FLG(0x0644, 0x8044, /* Esoteric D-05X */
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY |
 		   QUIRK_FLAG_IFACE_DELAY | QUIRK_FLAG_FORCE_IFACE_RESET),
+	DEVICE_FLG(0x0644, 0x8047, /* TASCAM US-16x08 */
+		   QUIRK_FLAG_CTL_MSG_DELAY | QUIRK_FLAG_IFACE_DELAY |
+		   QUIRK_FLAG_FORCE_IFACE_RESET),
 	DEVICE_FLG(0x0644, 0x804a, /* TEAC UD-301 */
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY |
 		   QUIRK_FLAG_IFACE_DELAY),
-- 
2.53.0

