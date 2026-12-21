Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875004;
	b=g3HXHE4yXQcVG/QXocKEoffK8hxDjevEiSHL6knFmPbzXfP47k5OJ9fbWFhHmxcrqT8X
	 UhBKmBDBhqOsXFlldwHRfN514pTviRQ5LKr9Jg/sdxDrptyHs2JrZgBMNHCVmaEs/PEeh
	 1nkfSr9yEazTCHwb4PLUfzZkpB89//oQlE/MotRgFZVIt4UUROabt6eYKRZU4vzLp2zdt
	 YTGcMv5cXDyMPkjUcKBfysq7SFE95cQhJ2Bm0SJAwNJDx7OqwpadQ+DsGJXGFeqfYZs4w
	 s3hXL3AC06kZyPOCM14ZPV5RsaaIIWMKt50N2iMsGlcymOF2RtdBGQVCLE+okf7PdNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0BQQbgNKK1uC5hjVRlbPcWxcazbZSJhUqvM4nqkPWig=;
	b=vd4n0jTFRvxUkvcgkNO4hRZ5Uy00PdJHiP6xy0bTDXwZtHpcGn64eyUGi45gr5lFNHht
	 tTJpV+jFXHgET/nbOUZrr8grnIkenZCvhU6/FcHYbsRhOgPIZLLZ0sbpLLtPKK8Q/7I7j
	 PEFm4gT6rWutHIRo91Xl5Ci40PoVQUXSzVS1dxZGdgqTgmoAfIZspg1yAc00e3vPc6Ol+
	 ZicZdoAld4oeRO5qcIKKUo11TIrMjSXiEupnZj59zwjGirfwdMsDlIoZLHIDdOfd+Z35s
	 VLHjwwiWCdl03ivz7bXA5VzQ6R565huA8TfpQNcR/9B64zQt5TvAri417ywHKcuokJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhelRTXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943D9616EF85;
	Mon, 21 Dec 2026 17:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhelRTXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782821F000DE;
	Mon, 21 Dec 2026 17:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875004;
	bh=0BQQbgNKK1uC5hjVRlbPcWxcazbZSJhUqvM4nqkPWig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mhelRTXZ3FlD883WVLdHjZWKh0f49XTvLdY7Vuarg0Yo0NwJH3F4JIhsuZHfRtFSJ
	 Wor/FAjaXqVpPutSe1PN3uxCUZivHfZ0E+amWGT4VWuBX2Nw7ROpqITWCk2VM29afJ
	 4T2o03/il8O0IczwjNlMlSUKXWZBjmBBelvX1axMekZtXjuM0SybIqOoRQmrPKmDvR
	 LqwbhYBEGICmEbY66JScVrzlPbhdoRC3AKKE5DSL1XmQFVPzB6c7y0ZcNaJrEOzAYo
	 2u6pqHB2lZSzOoAVIk5b212AYPadSHR9/Z+QrgHO6ms/KKTRrnp6zQLsLbd0TC2S29
	 Ld8M0+uOU8DrQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: renpanpan <renpanpan@kylinos.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda: Force MSI for Hygon H34M51A board
Date: Mon, 21 Dec 2026 12:05:02 -0500
Message-ID: <20261221171316.1184659-987-sashal@kernel.org>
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

From: renpanpan <renpanpan@kylinos.cn>

[ Upstream commit 677dc50304129465dc4626da01a3c0991dc89537 ]

The Hygon HDA controller (PCI 1d94:14a9) has AZX_DCAPS_NO_MSI set in
the PCI ID table to use legacy INTx, as MSI may lose interrupts under
heavy load on some Hygon platforms (commit 41212ff3e4ed ("ALSA: hda:
Add support for Hygon family 18h model 5h HD-Audio")).

However, on the Kunlun H34M51A board (PCI subsystem 1d94:c950) the
INTx interrupt line is not wired.  /proc/interrupts shows zero count
for the HDA IRQ from boot, so the RIRB interrupt handler is never
called.  Without RIRB processing, azx_rirb_get_response() times out
after 1 s, switches to polling mode, and the resulting slow codec
communication delays card registration by ~20 s and breaks
unsolicited jack-detection event delivery.

Force MSI on for subsystem 1d94:c950 by adding it to msi_deny_list
with value 1.  The list is consulted in check_msi() before the
AZX_DCAPS_NO_MSI check, so H34M51A gets MSI enabled while other
Hygon platforms retain INTx.

Signed-off-by: renpanpan <renpanpan@kylinos.cn>
Link: https://patch.msgid.link/20261022085438.1315679-1-rppxj178543@163.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

My recommendation is to backport this to the local v7.3.6 tree. It is a
one-line PCI subsystem-ID quirk that fixes a board-specific problem
caused by the Hygon HDA controller support, which first shipped in v7.3.
The patch applies cleanly.

## Phase 1: Commit message

- **1.1 Subject:** `ALSA: hda:`; the verb is "Force". It turns on MSI
  for one Hygon board (subsystem ID 1d94:c950) because that board's
  legacy INTx interrupt line is not wired.
  Record: [ALSA/HDA controller] [force] [hardware quirk enabling MSI on
  Kunlun H34M51A]
- **1.2 Tags:**
  - Author: renpanpan (Kylin). SoB from the ALSA maintainer, Takashi
    Iwai.
  - Link: patch.msgid.link/20261022085438.1315679-1-rppxj178543@163.com.
  - No Reported-by, Tested-by, Fixes or Cc: stable.
  - The body names commit 41212ff3e4ed as the context.
  Record: maintainer-applied quirk, references 41212ff3e4ed.
- **1.3 Body:**
  - The Hygon controller 1d94:14a9 carries AZX_DCAPS_NO_MSI, so the
    driver uses INTx.
  - On the H34M51A the INTx line is not connected, so /proc/interrupts
    shows zero for the HDA IRQ and the RIRB handler never runs.
  - `azx_rirb_get_response()` then times out after 1 s and falls back to
    polling mode.
  - User-visible effect: card registration is delayed by about 20 s, and
    jack-detection events no longer arrive.
  Record: broken audio-controller interrupts on a specific board;
concrete, measured symptoms.
- **1.4 Hidden fix?** It is not hidden. This is a standard hardware
  quirk for a board whose wiring does not match the driver default.

## Phase 2: Diff

- **2.1** One file, +1/-0. The only change is an entry in the static
  table `msi_deny_list[]`; no function code changes. Record: one-line
  table addition.
- **2.2** `check_msi()` (`sound/hda/controllers/intel.c:1674`) looks up
  the subsystem ID in `msi_deny_list` and returns before it reaches the
  `AZX_DCAPS_NO_MSI` check at line 1693.
  - Before: H34M51A gets `chip->msi = 0`, so INTx is used and no
    interrupts arrive.
  - After: `chip->msi = 1`, so `azx_acquire_irq()` (line 797) allocates
    an MSI vector.
- **2.3** Category (h): hardware quirk table entry.
- **2.4** Obviously correct.
  - `snd_pci_quirk_lookup_id()` (`sound/core/misc.c:40`) matches the
    exact subvendor/subdevice pair, so no other Hygon board's behaviour
    changes.
  - If MSI allocation fails, line 797 already falls back to INTx.
  - Regression risk is effectively zero outside boards with SSID
    1d94:c950.

## Phase 3: Git history

- **3.1 Blame:** `msi_deny_list` dates back to 2009–2013, so the
  mechanism is long established. The Hygon PCI ID entry with
  `AZX_DCAPS_NO_MSI` (lines 2870–2872) comes from 41212ff3e4ed4 (Fu Hao,
  2026-06-15).
- **3.2** No Fixes: tag. The commit the body refers to, 41212ff3e4ed4,
  is an ancestor of v7.3 and is in this tree. The related Hygon fix
  e096c24e7f97f is also in v7.3.
- **3.3** Since v7.3 this file changed only through the probe/card-free
  fixes, which are already in 7.3.y. There are no prerequisites; the
  patch is standalone, not part of a series.
- **3.4** The author has a few ALSA quirk-type commits. The patch was
  applied by the subsystem maintainer.
- **3.5** No dependencies. `SND_PCI_QUIRK` and `msi_deny_list` both
  exist here. `git apply --check` of 677dc50304129 succeeds on HEAD.

## Phase 4: Mailing list

- **4.1** `b4 dig` finds a single revision (v1, 2026-10-22). Takashi
  Iwai replied "Applied now. Thanks." on 2026-10-23. There were no
  objections and nobody nominated it for stable.
- **4.2** Recipients: alsa-devel, Takashi, Jaroslav Kysela, Fu Hao
  (author of the Hygon support) and LKML.
- **4.3** There is no separate bug report; the evidence is the author's
  /proc/interrupts observation in the commit message.
- **4.4** A lore search for "H34M51A" finds only the patch, Takashi's
  reply, and the "[GIT PULL] sound fixes for 7.4-rc1" pull, which lists
  "Force MSI for Hygon H34M51A board" among the fixes.
- **4.5** There is no stable-list discussion.

## Phase 5: Code semantics

- **5.1** Only the data table changes; the function that consumes it is
  `check_msi()`.
- **5.2** `check_msi()` is called once, from `azx_create()` (line 1814)
  during PCI probe.
- **5.3** Its result decides between
  `pci_alloc_irq_vectors(PCI_IRQ_MSI)` and shared INTx in
  `azx_acquire_irq()`.
- **5.4** The path runs at every boot on the affected hardware; no user
  action is needed to trigger it.
- **5.5** The same idiom is used elsewhere in the table: ten existing
  entries (value 0) override MSI per board, so this follows an
  established pattern.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6. The Hygon controller ID with
  `AZX_DCAPS_NO_MSI` has been here since v7.3, so H34M51A boards running
  7.3.y hit the bug.
- **6.2** The patch applies cleanly; `git apply --check` passed.
- **6.3** No other fix for this board is in the tree.

## Phase 7: Subsystem

The HDA controller driver is an important subsystem, but this change
only affects one board. ALSA HDA is actively maintained, and quirks like
this go to stable routinely.

## Phase 8: Impact and risk

- **Who is affected:** H34M51A (Kunlun, Hygon) users only.
- **Trigger:** every boot.
- **Failure mode:** about 20 s audio probe delay, codec communication
  stuck in degraded polling mode, broken headphone/mic jack detection.
  Severity is MEDIUM–HIGH: the hardware works badly, but nothing
  crashes.
- **Benefit vs. risk:** clear benefit for affected users at essentially
  zero risk.

## Phase 9: Synthesis

**For backporting:**
- It is a hardware quirk, which the stable rules explicitly allow.
- It is one line, applied by the maintainer, and sent to Linus as a fix
  in the 7.4-rc1 sound pull.
- The bug exists in this tree because the Hygon `NO_MSI` entry first
  shipped in v7.3.
- It applies cleanly.

**Against:** it affects a single board model, and it has no Tested-by
beyond the author's own measurements.

**Unresolved:** none that affects the decision.

**Stable rules checklist:**
1. Obviously correct: PASS
2. Real bug: PASS (non-working INTx, measured symptoms)
3. Important enough: PASS (quirk exception; audio badly broken on the
   board)
4. Small: PASS (+1 line)
5. No new feature or API: PASS
6. Applies to this tree: PASS

**Exception category:** hardware quirk/workaround (PCI SSID quirk
table).

## Verification

- [Phase 1] Read the commit message of upstream 677dc50304129. It has no
  Reported-by or Tested-by; it references 41212ff3e4ed.
- [Phase 2] The diff is +1 line in `msi_deny_list[]`. Confirmed that
  `check_msi()` consults the list before `AZX_DCAPS_NO_MSI` (lines
  1683–1696).
- [Phase 2] `snd_pci_quirk_lookup_id()` matches the exact SSID, so the
  quirk applies only to 1d94:c950.
- [Phase 3] `git describe HEAD` gives v7.3.6. 41212ff3e4ed4 and
  e096c24e7f97f are ancestors of v7.3 and present in this tree.
- [Phase 3] `git blame`: the Hygon entry with `AZX_DCAPS_NO_MSI` comes
  from 41212ff3e4ed4. The `msi_deny_list` entries date from 2009–2013.
- [Phase 3] Upstream commit 677dc50304129 was first contained in
  v7.4-rc1.
- [Phase 4] `b4 dig -a`: single v1 revision. The thread mbox shows
  Takashi Iwai replying "Applied now." with no objections.
- [Phase 4] `lei` search for "H34M51A": only the patch, the reply and
  the sound fixes pull for 7.4-rc1 (listed under fixes).
- [Phase 5] `check_msi()` is called only from `azx_create()` (line
  1814). `azx_acquire_irq()` (line 797) uses `chip->msi` and falls back
  to INTx if MSI allocation fails.
- [Phase 6] `git apply --check` of the upstream patch succeeds on HEAD.
- UNVERIFIED: the ~20 s delay and the broken jack detection come from
  the author's commit message; I could not reproduce them without the
  hardware.

**YES**

 sound/hda/controllers/intel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
index 7d3f2b6030788..9686684abf2e5 100644
--- a/sound/hda/controllers/intel.c
+++ b/sound/hda/controllers/intel.c
@@ -1668,6 +1668,7 @@ static const struct snd_pci_quirk msi_deny_list[] = {
 	SND_PCI_QUIRK(0x1179, 0xfb44, "Toshiba Satellite C870", 0), /* AMD Hudson */
 	SND_PCI_QUIRK(0x1849, 0x0888, "ASRock", 0), /* Athlon64 X2 + nvidia */
 	SND_PCI_QUIRK(0xa0a0, 0x0575, "Aopen MZ915-M", 0), /* ICH6 */
+	SND_PCI_QUIRK(0x1d94, 0xc950, "Hygon H34M51A", 1), /* INTx broken */
 	{}
 };
 
-- 
2.53.0

