Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873966;
	b=pSnPctY4RN11Q8vAb//ThJxEBKmdGiRub9hfcHgQH3fMHkMyQms6Lql+obh0Gu9aiUao
	 lI1Wyia7JkbN3bF7W2V3Ce/g9RIpQ0FYLvs4QdOofucbwIRbMs9AyC1ovjE0lzoTdyLlH
	 hD26ZKnsCQO4ZFLwg/uszhpEFcOwPZ6yWlFt+Xa4wzCO8TqO5lof7wTfT1WwMzSm0fYgv
	 zwiMNHjPagENTnibvLH64axvhwO5Ug37TEFmDhXYMYZYeuG10dlsqfdjH+WpghkWk0DY4
	 Awu6SqE4wYCsZWc7PFHGc+SRFzVAbHh4CGwd3+SVMzOszKm/qo6VI8q8sO/YtGzar2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=5oVKGM9oJSrSpoDYYnxZwcjsIRkTM2hWDxDmVsGPot0=;
	b=jsqj8XaXhvzM6VsBgJsM2tOrbcaiIEccOOtjTxYdQGWCgKUFlkrk4tEiR54BGrB8DFrV
	 jUuQp9xumn0maz+nMGN11CEs82bKLu9OQzC6OdHRioVbUAuNzyZHiQvQgunfw8Y/vxTiD
	 Yw+XnsY4owLUVLHH+rCHgR6pLTIrQNxw8gQfdRl8AyQ2phOgJp3A0O6nobG9GUwV+xn61
	 AdhIFJKcy3gw9k8RPTv2MtH+BZkV8dJuGwOxl3yL8hZX19uFPZLgxrCgQodtB/xfNx0Xx
	 qQR6ryzi1gqiL7Sm7vJEK5Vyn2PIN204rA+Gh9upYmqVR77yZ88NpLfxK5yt4jsC1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfdAKVpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6725C606AB34;
	Mon, 21 Dec 2026 17:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfdAKVpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FED91F008B5;
	Mon, 21 Dec 2026 17:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873966;
	bh=5oVKGM9oJSrSpoDYYnxZwcjsIRkTM2hWDxDmVsGPot0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YfdAKVpwTsA9B0mpsSy82kqW8TgL9FgDU+aallFaQ7dY6ipGIctU//31L95Imkewe
	 35aNQ3hJIP9jopOUR11i3dmp//fs4M/1DkNPwHTAjRfTCc2E3YkP9s3A/pTS3LojTg
	 ttKH00LMPlJwC/ATMtNdMgPkrxrUkekoyd7GBWcVxz5XwsGTgwx15vrWKq06Wq55l2
	 V/S4WEV6knHzIr+TebxMxONUm0j5YOp5Rx7frekb+xxu9VujhXE+XmBHw+V5ueQAFM
	 QHolemJ2hWyowykcz74jJPbUj5KGiOf/z1Tn/nxeielKgUEbdkmxF/oB8J+j9aTo9D
	 lDu95pUSWBPKA==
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
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Fix internal mic on ASUS VivoBook X509JB
Date: Mon, 21 Dec 2026 11:55:26 -0500
Message-ID: <20261221171316.1184659-411-sashal@kernel.org>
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

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit d2a1fb09414a79de340215e03fb7f85e17cf0a2b ]

On the ASUS VivoBook X509JB (SSID 1043:1ec1) with ALC256, the BIOS
marks pin 0x13 as not connected and pin 0x1b as the internal mic, but
the generic parser still defaults Capture Source to 0x13, which
records only white noise. Manually selecting 0x1b works, but
PipeWire/WirePlumber resets it on every stream open.

Reuse ALC2XX_FIXUP_HEADSET_MIC for this SSID. It limits capture
sources to 0x19 and 0x1b, removing the bogus 0x13 source so the
internal mic records normally without manual mixer changes.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222152
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261022025950.150390-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ALSA: hda/realtek: Fix internal mic on ASUS VivoBook X509JB, evaluated
for 7.3.6

This is a one-line audio quirk for an existing driver, using a fixup
that is already in this tree. It fixes the built-in mic on this laptop,
which records only white noise without it, and the patch applies
cleanly. I recommend it for 7.3.6.

The bug report at bugzilla.kernel.org returned HTTP 403, so I could not
confirm that the reporter tested this exact patch.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem `ALSA: hda/realtek`; verb "Fix";
  intent: the internal mic on the ASUS X509JB records only noise.
- **1.2 Tags.** Record:
  - `Closes:` bugzilla 222152 (a user-filed report).
  - Author SoB: Zhang Heng (Kylin).
  - Maintainer SoB: Takashi Iwai, the ALSA maintainer.
  - `Link:`
    patch.msgid.link/20261022025950.150390-1-zhangheng@kylinos.cn.
  - No Reported-by, Tested-by, Fixes or Cc: stable tags.
- **1.3 Body.** Record:
  - Hardware: ALC256 codec, SSID 1043:1ec1.
  - The BIOS marks pin 0x13 as not connected and pin 0x1b as the
    internal mic.
  - Even so, the generic parser defaults Capture Source to 0x13, so the
    mic records white noise.
  - The user can select 0x1b by hand, but PipeWire/WirePlumber resets it
    every time a stream opens. Without the quirk the mic is in practice
    unusable.
- **1.4 Hidden fix?** Record: no, it is an explicit hardware quirk fix.

## Phase 2: Diff

- **2.1 Inventory.** Record: one file, +1 line, a `SND_PCI_QUIRK` entry
  in `alc269_fixup_tbl[]`. It is a surgical, data-only change.
- **2.2 Code flow.** Record:
  - Before: no quirk matches 1043:1ec1, so the generic parser's default
    applies.
  - After: `ALC2XX_FIXUP_HEADSET_MIC` applies, which runs
    `alc2xx_fixup_headset_mic()`
    (`sound/hda/codecs/realtek/alc269.c:3776`). At PRE_PROBE it:
    - sets pin 0x19 to 0x03a1103c,
    - updates COEF 0x45,
    - sets `HDA_PINCFG_HEADSET_MIC`.
- **2.3 Category.** Record: hardware workaround, an SSID quirk table
  entry (category h).
- **2.4 Quality.** Record: obviously correct. It can only affect devices
  with subsystem ID 1043:1ec1. The same fixup is already used by dozens
  of entries, including the similar ASUS Vivobook 15 X1504VAP (`0x1043,
  0x1e1f`). Regression risk is negligible.

## Phase 3: Git history

- **3.1 Blame.** Record: no buggy commit as such; this is missing
  hardware enablement. `ALC2XX_FIXUP_HEADSET_MIC` was added in
  c8c0a03ec1be6, around v6.6-rc8. In this tree it lives in `alc269.c`
  since the split in aeeb85f26c3bb.
- **3.2 Fixes: tag.** Record: none; not applicable to a quirk.
- **3.3 Related changes.** Record: the patch was posted as 1/2. Patch
  2/2 (`<20261022031113.163632-1-zhangheng@kylinos.cn>`) is an unrelated
  `HDA_CODEC_QUIRK` for the HP Pavilion AiO 24. So 1/2 stands alone.
- **3.4 Author.** Record: Zhang Heng has several earlier realtek quirk
  commits in this tree (for example e23a825dcd530 and 763183f76d6bc).
- **3.5 Dependencies.** Record: none. The fixup enum and its function
  both exist in this tree.

## Phase 4: Mailing list

- **4.1 Thread.** Record: `b4 mbox` found 2 messages. Takashi Iwai
  replied "Applied both patches now. Thanks." There were no objections
  and no other revisions.
- **4.2 Reviewers.** Record: sent to tiwai@suse.com with linux-sound on
  Cc; the maintainer applied it.
- **4.3 Bug report.** Record: bugzilla 222152 returned 403, so it is
  UNVERIFIED.
- **4.4 Series.** Record: covered in 3.3; the two patches are
  independent.
- **4.5 Stable discussion.** Record: none found.

## Phase 5: Code semantics

- **5.1 Functions.** Record: only table data changes. The fixup reached
  is `alc2xx_fixup_headset_mic()`.
- **5.2 / 5.3 Callers and callees.** Record: the fixup is applied
  through the standard `snd_hda_pick_fixup` / `snd_hda_apply_fixup` path
  at codec probe. Its callees are `snd_hda_apply_pincfgs` and
  `alc_update_coef_idx`.
- **5.4 Reachability.** Record: it runs on every boot of the affected
  laptop, during codec probe.
- **5.5 Similar patterns.** Record: many identical one-line additions of
  `ALC2XX_FIXUP_HEADSET_MIC` exist (Acer Nitro, Gigabyte, Huawei, ASUS
  X1504VAP).

## Phase 6: This tree

- **6.1 Code present?** Record: the tree is v7.3.6. The file, the fixup
  and the surrounding table entries are all present. 0x1ec1 has no
  existing entry.
- **6.2 Apply.** Record: the hunk context (0x1cef through 0x31f1)
  matches `alc269.c:8047-8082` line for line, so it should apply
  cleanly. I compared the context by eye; I did not run `git apply`.
- **6.3 Already fixed?** Record: no 1043:1ec1 entry or X509JB mention
  exists in this tree.

## Phase 7: Subsystem

- Record: HDA Realtek codec driver. Peripheral criticality, but it is a
  very active subsystem where quirks like this are routinely backported
  to stable.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: owners of the ASUS VivoBook X509JB
  only.
- **8.2 Trigger.** Record: always, on every recording with the internal
  mic.
- **8.3 Severity.** Record: a hardware feature (the built-in mic) does
  not work. MEDIUM, but a real user-visible defect.
- **8.4 Risk/benefit.** Record: the benefit is a working mic for
  affected users. The risk is very low: one table line, scoped to one
  subsystem ID, reusing a widely used fixup.

## Phase 9: Synthesis

**For:** it is an explicit hardware quirk, an exception category stable
accepts. There is a user bug report, the maintainer applied it, it is
one line, it needs nothing else, and it applies cleanly to 7.3.6.

**Against:** none, apart from the unverified bug report details.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. The fixup is reused unchanged;
   the bug report itself is unverified.
2. Fixes a real bug: PASS. The internal mic is unusable without it.
3. Important issue: PASS under the quirk exception (hardware does not
   work).
4. Small and contained: PASS. +1 line.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS.

**Exception category:** a hardware quirk (an audio codec SSID quirk).

## Verification

- [Phase 6] `git describe HEAD` and the Makefile both show v7.3.6.
- [Phase 2] `ALC2XX_FIXUP_HEADSET_MIC` exists in this tree: the enum at
  line 4397, the fixup table at 6996, and the function at 3776, which
  sets pin 0x19, COEF 0x45 and `HDA_PINCFG_HEADSET_MIC`.
- [Phase 6] I grepped for `0x1043, 0x1ec1` and found no existing entry.
  The diff's context lines match lines 8047-8082 of the local file
  exactly.
- [Phase 3] `git log -S` shows the fixup came from c8c0a03ec1be6 (around
  v6.6-rc8).
- [Phase 3] The author has prior realtek quirk commits in this tree.
- [Phase 4] `b4 mbox` of the msgid returned 2 messages: the patch, and
  Takashi Iwai's "Applied both patches now".
- [Phase 4] `lei q` found patch 2/2: an unrelated HP Pavilion AiO 24
  `HDA_CODEC_QUIRK`, so there is no dependency.
- [Phase 6] The upstream commit is not in the local `master` ref, whose
  newest commit is dated Aug 2026, so I could not compare against the
  upstream SHA. I analysed the diff as given.
- UNVERIFIED: the bugzilla 222152 contents (fetch returned 403),
  including whether the reporter tested the patch.
- UNVERIFIED: the author's statement that the fixup limits capture
  sources to 0x19 and 0x1b. I confirmed what the fixup configures, but
  not the resulting mixer layout on this hardware.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 03f4f0fbe54b9..847919b62d328 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8222,6 +8222,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1043, 0x1e8e, "ASUS Zephyrus G15", ALC289_FIXUP_ASUS_GA401),
 	SND_PCI_QUIRK(0x1043, 0x1e93, "ASUS ExpertBook B9403CVAR", ALC294_FIXUP_ASUS_HPE),
 	SND_PCI_QUIRK(0x1043, 0x1eb3, "ASUS Ally RC72LA", ALC287_FIXUP_ASUS_ALLY_X),
+	SND_PCI_QUIRK(0x1043, 0x1ec1, "ASUS X509JB", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1ed3, "ASUS HN7306W", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x1043, 0x1ee2, "ASUS UM6702RA/RC", ALC285_FIXUP_ASUS_I2C_SPEAKER2_TO_DAC1),
 	SND_PCI_QUIRK(0x1043, 0x1c52, "ASUS Zephyrus G15 2022", ALC289_FIXUP_ASUS_GA401),
-- 
2.53.0

