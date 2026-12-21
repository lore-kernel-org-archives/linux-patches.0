Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874912;
	b=goCNxCf9QEPy+xhEijUWrCnmWzaU3CnvT8nCh6aQWcOeYqwwMMDwZQbpgSECC06AOGAs
	 MgF+WnYWalXFq7G5aGHPZvzz04e2IwwYhWSi2DRhhNm5VRJY0xfXbt3SHQ8g8YH8ElkLd
	 vxdjJHN8dMlCMKmW2Vnv5HMDQP2C8NjhDfuxpddtI0TvHi8QZb3REg1uvLLlKaMegpqWh
	 ch01LPySRAH+/6ZGK1k/bM9wXNtpmJqYYKyKBZU66nFLufi3p0I0JKPb/IeGykF9XrTZT
	 BuYkDAbYWeGH8ynPFmABQbr/7Fg6LYr8q3KoRO2Ox3X0H7kCsUfjNoN2dBwvSdUWzRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=z1Ep2qsnDswAN1ht3mUnKPHGrIotrttZ7v0lmNXtkhk=;
	b=WOkHfqMaEOlxuSoLSj1c04iG1V7vMmmgyQAjMefbivoKftJXn6pbgmb2ilidQ3N5Cpc6
	 M2cOGlRl+koGEBvXIPnyHM6av8Y72GVQMckSMTNevhRtoueIrPhpTXGBvsas+YoMydfo8
	 vL41sA+DcOb9IRDgnyhxQo8xxaEFVIia3SVxuwpBUNpfiO5gFkCJpxa0rDg6Dp8Mv8jwJ
	 3XWHsdBR+V8C+k+ajplFoMJk0q/MaTqQxhyCgIg02qzO3SmlHxw9/rJtWjE9wXEmQQQgN
	 LQhI3mhzje5U6RVOBfqhEJGTU16Po4VvQFYWWqwTR30JVWELqlWdn6LsWnLZvnsatBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceCCdsdg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E95F615F8E3;
	Mon, 21 Dec 2026 17:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceCCdsdg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA2051F000E7;
	Mon, 21 Dec 2026 17:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874911;
	bh=z1Ep2qsnDswAN1ht3mUnKPHGrIotrttZ7v0lmNXtkhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ceCCdsdgNTJXDBNissLHqUIw/LoLcKj18XJ8lLI+N4L1Ez35pjWTs0ZpXegmyzRGe
	 NNTWQBRp/gMUO6CmxW9nss4iszuxuchlMeuiT1Cq7dh5lzvlIHuC6IlL0IJjXWi+Mk
	 2vemm+1JNCrtN7V33TrvNudEYe0/ukcssQSRFKPDkxyMjWfs/yu1VwFTbgiBk/uALi
	 gOuZSC5i2egmnzFVNKiL+5MKpgL31cyPzIjuBnRmVvm5a48sfYebf4gcuKHftZnuMG
	 cL/L2FfV0a9zufX+PMJLwRvCVTeY1fWKuzSijbsS8oQOjNrz1o84j1ikSFD2inFclN
	 RCanun8PswnRg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: ahmad baghereslami <ahmad.b1995@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/conexant: Add mute LED quirk for HP ZBook 17 G3
Date: Mon, 21 Dec 2026 12:04:08 -0500
Message-ID: <20261221171316.1184659-933-sashal@kernel.org>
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

From: ahmad baghereslami <ahmad.b1995@gmail.com>

[ Upstream commit 84f01b7c17d32ead07cffe83992014e681130f8e ]

The HP ZBook 17 G3 (PCI SSID 103c:80d6, codec CX20724 with SSID
103c:80f8) has its speaker-mute LED on codec GPIO0 and its mic-mute LED
on GPIO1, both active high, like the HP ZBook 15u G3 that already uses
CXT_FIXUP_MUTE_LED_GPIO. HP's Windows driver agrees: chdrt.inf sets
EnableGPIO0MuteSignal for this model, and MicTray's MasterMute section
for SUBSYS_103C80D6/103C80F8 sets PlaybackGPIO = 0 and CaptureGPIO = 1.

Use CXT_FIXUP_MUTE_LED_GPIO for it.

Tested on an HP ZBook 17 G3 with Ubuntu's 7.0.0 kernel: with each GPIO
held high and low, GPIO0 switches only the speaker-mute LED and GPIO1
only the mic-mute LED; GPIO2-6 switch neither. With this quirk applied,
hda::mute and hda::micmute follow the speaker and mic mute, and sound
and the microphone keep working.

Finding the LEDs (the GPIO tests and reading HP's driver) and writing
this patch were done with the help of an AI coding assistant (Claude);
I checked the LEDs on the machine.

Signed-off-by: ahmad baghereslami <ahmad.b1995@gmail.com>
Link: https://patch.msgid.link/20261030045626.1608040-1-ahmad.b1995@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport commit `84f01b7c17d3` to the checked-out **v7.3.6** tree. Its
Conexant driver already implements the tested speaker- and microphone-
mute LED wiring. It lacks the entry that selects that wiring for the HP
ZBook 17 G3. A three-way merge adds exactly one line, and the resulting
codec source compiled against the local kernel headers.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: hda/conexant`. Action `Add`. The
  patch selects an existing mute LED quirk for one HP laptop.
- **1.2 Record:** The complete trailers are `Signed-off-by: ahmad
  baghereslami <ahmad.b1995@gmail.com>`, `Link: https://patch.msgid.link
  /20261030045626.1608040-1-ahmad.b1995@gmail.com`, and `Signed-off-by:
  Takashi Iwai <tiwai@suse.de>`. The author reports testing in the body.
  There are no separate `Tested-by`, `Reported-by`, `Reviewed-by`,
  `Acked-by`, `Fixes`, or `Cc` trailers.
- **1.3 Record:** The author tested an HP ZBook 17 G3 on Ubuntu’s 7.0.0
  kernel. Holding each GPIO high and low identified GPIO0 as the
  speaker-mute LED and GPIO1 as the mic-mute LED, both active high.
  GPIO2–6 operated neither indicator. With the quirk, both LEDs followed
  mute state, and playback and microphone operation still worked. The
  author also reports corroborating the wiring against HP’s Windows
  driver and discloses AI assistance and personal hardware verification.
  [Original submission](https://lore.kernel.org/linux-
  sound/20261030045626.1608040-1-ahmad.b1995@gmail.com/)
- **1.4 Record:** The word “Add” describes a table insertion. The user-
  visible fix is automatic mute indication on existing hardware.

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/hda/codecs/conexant.c`, **+1/−0**.
  The only change is a row in `cxt5066_fixups[]`. No function changes.
- **2.2 Record:** Before the change, automatic lookup finds no entry for
  either the reported PCI subsystem ID `103c:80d6` or codec subsystem ID
  `103c:80f8`. Afterward, the PCI ID selects `CXT_FIXUP_MUTE_LED_GPIO`
  during normal codec probe. [Local quirk table](/home/sasha/linux-
  cve/sound/hda/codecs/conexant.c:1110) · [SSID
  lookup](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:962)
- **2.3 Record:** This is a missing hardware quirk. The existing
  callback passes masks `0x01` and `0x02` to `cxt_setup_mute_led()`,
  which sets non-inverted polarity. Those values match the physical
  test. [GPIO setup](/home/sasha/linux-
  cve/sound/hda/codecs/conexant.c:770)
- **2.4 Record:** Regression risk is very low. The new row uses an exact
  subsystem ID, and the same table already selects the same callback for
  the HP ZBook 15u G3. The patch changes no shared callback, audio
  routing, or API. [Quirk macro](/home/sasha/linux-
  cve/include/sound/core.h:433) · [Existing ZBook
  entry](/home/sasha/linux-cve/sound/hda/codecs/conexant.c:1119)

### Phase 3 — Git history

- **3.1 Record:** `6ffc0898b29a` added CX20724 support, first present in
  v4.1. `5cd5b1bdfb01` added the GPIO LED fixup and the ZBook 15u G3
  entry, first present in v4.12. The 17 G3 entry is absent from that
  historical table as well. Blame identifies the origin of the reusable
  code. It cannot date the first affected 17 G3 installation.
- **3.2 Record:** There is no `Fixes:` target to follow. Both historical
  implementation commits are ancestors of local `HEAD`.
- **3.3 Record:** Recent local precedents include `191fe151eb85` for the
  HP ProBook 440 G5 and `1585cf83e98d` for the HP ZBook Studio G4. Both
  use the same fixup. The candidate is standalone.
- **3.4 Record:** The scoped author search through the candidate found
  only this HDA commit under the author’s email. `MAINTAINERS` lists
  signatory Takashi Iwai and Jaroslav Kysela as sound maintainers.
  [SOUND entry](/home/sasha/linux-cve/MAINTAINERS:25610)
- **3.5 Record:** All code dependencies exist locally. The candidate’s
  upstream context includes an Acer Aspire Go 16 row from
  `dbfd3fb74ce4`. The HP entry has no dependency on that Acer quirk, as
  the merge and compile checks confirm.

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig` matched v2 by patch ID. It found v1 on
  October 29 and v2 on October 30, 2026. V1 proposed a speaker-only
  fixup. The author explained that the GPIO pulses in the first test
  were too brief to see the mic LED. The sustained-level test corrected
  that finding and reduced the patch from 13 added lines to one. Iwai
  accepted v2. The retrieved thread contains no objection or stable
  nomination. [Revision notes](https://lore.kernel.org/linux-
  sound/20261030045626.1608040-1-ahmad.b1995@gmail.com/) · [Maintainer
  reply](https://lore.kernel.org/linux-sound/87jymxrgqs.wl-
  tiwai@suse.de/)
- **4.2 Record:** `b4 dig -w` identified both sound maintainers, `linux-
  sound`, and `linux-kernel` among the recipients. Iwai’s reply confirms
  his involvement. [Submission headers and
  thread](https://lore.kernel.org/linux-
  sound/20261030045626.1608040-1-ahmad.b1995@gmail.com/)
- **4.3 Record:** The submission documents one person’s physical test on
  one affected laptop. The archive search found no separate report of
  this LED fault. The number of affected users is unknown.
- **4.4 Record:** V1 and v2 are revisions of one patch. There is no
  companion patch to backport. [First
  revision](https://lore.kernel.org/linux-
  sound/20261029174446.1412118-1-ahmad.b1995@gmail.com/) · [Second
  revision](https://lore.kernel.org/linux-
  sound/20261030045626.1608040-1-ahmad.b1995@gmail.com/)
- **4.5 Record:** Searches of the stable archive by model name and the
  combined archive by stable list ID and subsystem ID found no stable-
  specific discussion of this quirk.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The relevant
  existing functions are `cx_probe()`, `cxt_fixup_mute_led_gpio()`,
  `cxt_setup_mute_led()`, and the two GPIO brightness callbacks.
- **5.2 Record:** The HDA binding code calls the Conexant driver’s
  `cx_probe()`. CX20724 takes the default branch that searches
  `cxt5066_fixups[]`. `cx_probe()` then applies the selected pre-probe
  fixup. [HDA binding](/home/sasha/linux-
  cve/sound/hda/common/bind.c:124) · [Conexant probe](/home/sasha/linux-
  cve/sound/hda/codecs/conexant.c:1275)
- **5.3 Record:** `cxt_setup_mute_led()` registers the speaker and
  microphone LED callbacks. `cx_init()` initializes the combined GPIO
  mask. Each brightness callback passes its own mask to
  `cxt_update_gpio_led()`, which updates the codec GPIO data when the
  state changes. [GPIO initialization](/home/sasha/linux-
  cve/sound/hda/codecs/conexant.c:152) · [Brightness
  callbacks](/home/sasha/linux-cve/sound/hda/codecs/conexant.c:728)
- **5.4 Record:** The path is reachable through ordinary mixer use. A
  successful ALSA control write that changes a mute value sends a
  notification. The control LED layer updates the corresponding trigger,
  and the HDA LED class device supplies the GPIO callback. [Control
  write](/home/sasha/linux-cve/sound/core/control.c:1394) · [LED
  notification](/home/sasha/linux-cve/sound/core/control_led.c:216) ·
  [HDA LED registration](/home/sasha/linux-
  cve/sound/hda/codecs/generic.c:3917)
- **5.5 Record:** Model names alone would be insufficient here. The
  ZBook 15u G3 uses GPIO0/1, while the separate ZBook Studio G5 fixup
  uses masks `0x10`/`0x20`. The author’s test distinguishes the two and
  supports the selected entry. [Fixups side by side](/home/sasha/linux-
  cve/sound/hda/codecs/conexant.c:797)

### Phase 6 — Applicability to the local tree

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. This checkout contains the codec,
  quirk table, LED implementation, and neighboring HP entries. It lacks
  the target match. [Kernel version](/home/sasha/linux-cve/Makefile:2) ·
  [Local table](/home/sasha/linux-cve/sound/hda/codecs/conexant.c:1110)
- **6.2 Record:** The default `git apply --check` failed because the
  unrelated Acer row is missing from the hunk context. A two-context-
  line diff passed. A three-way file merge against `HEAD` completed
  without conflict and produced exactly the intended HP row. The merged
  `conexant.o` compiled in isolation against the local headers with
  generic HDA LEDs enabled.
- **6.3 Record:** Searches of the current HDA source and both historical
  Conexant file paths found no equivalent entry for `80d6`, `80f8`, or
  the 17 G3. The existing `mute-led-gpio` model override confirms that
  the implementation is available locally. [Existing model
  override](/home/sasha/linux-cve/sound/hda/codecs/conexant.c:1187)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this change. It affects board-
  specific LED handling in the ALSA Conexant HDA codec driver.
- **7.2 Record:** The subsystem is actively maintained. The last 20
  local HDA history entries include codec quirks, mute LED fixes, and
  driver lifecycle fixes. The Conexant file history includes comparable
  one-model additions.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of the matching HP
  laptop with the Conexant HDA driver enabled. Its Kconfig entry selects
  generic HDA LED support. [Conexant Kconfig](/home/sasha/linux-
  cve/sound/hda/codecs/Kconfig:38)
- **8.2 Record:** Automatic selection happens at probe. The symptom is
  observable when a user changes speaker or microphone mute state. An
  unprivileged user with write access to the relevant mixer control can
  exercise it. There is no timing requirement in the quirk match.
- **8.3 Record:** **LOW severity.** The two physical indicators fail to
  track mute state through the expected codec GPIOs. The evidence
  establishes an indication fault, with no reported loss of playback or
  microphone function.
- **8.4 Record:** The benefit is concrete for the affected model. The
  risk is very low because the backport changes one exact-match row and
  reuses hardware-tested logic already present in this tree.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the sustained GPIO
  test, confirmation of both indicators and continued audio operation,
  maintainer acceptance, exact ID matching, and the successful local
  merge and compile. The limitations are one reported test machine, no
  runtime test on v7.3.6, and minor patch-context drift. I did not
  independently inspect HP’s Windows package.
- **9.2 Record:** The following results apply to this checkout. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The existing masks and
  polarity match the author’s hardware measurements. |
  | Fixes a real user-visible bug | PASS | Both mute indicators followed
  their respective controls in the patched hardware test. |
  | Qualifying stable issue | PASS | The rules explicitly include
  hardware quirks. The observed severity is low. |
  | Small and contained | PASS | One table row, +1/−0. |
  | No new feature or API | PASS | Reuses the existing fixup and LED
  interfaces. |
  | Applies to the local tree | PASS | Clean three-way result and
  successful compilation of the merged codec object. |

- **9.3 Record:** The applicable exception is a **hardware quirk for an
  existing driver**.
- **9.4 Record:** The tested board-specific correction merits
  backporting to v7.3.6. No prerequisite commit or semantic adjustment
  is needed.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master`. Read the commit
body, authorship, trailers, and linked submission. |
| 2 | Inspected `git show --numstat --patch`, the complete local quirk
table, the match macro, and the GPIO setup. Confirmed one insertion and
the two active-high masks. |
| 3 | Ran line-limited blame, path-limited file and author histories,
commit inspection, and release-tag ancestry checks. Verified the codec
and helper origins, sibling entries, and local ancestry. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both revisions and
Iwai’s reply from the thread mailbox. The browser and direct archive GET
searches failed. Lore’s mailbox search succeeded for the sound,
combined, and stable archives. A separate known-model query confirmed
the stable search endpoint worked. |
| 5 | Traced the probe, SSID lookup, fixup dispatch, GPIO
initialization, control-write notification, LED trigger, and brightness
callback in local source. Compared sibling GPIO mappings. |
| 6 | Checked `git describe HEAD`, the Makefile, source IDs, historical
paths, and ancestry. Tested normal apply, reduced-context apply, and a
three-way merge. Compiled the merged object in a temporary directory and
confirmed the tracked driver still matched `HEAD`. The local `.config`
disables this codec, so the compile was an isolated object check. |
| 7 | Read the SOUND `MAINTAINERS` entry and the latest path-limited HDA
and Conexant histories. |
| 8 | Checked Kconfig selection, mixer write-access checks, trigger
dispatch, exact subsystem matching, and the author’s physical
observations. |
| 9 | Compared the verified change with the local stable rules.
**Unverified:** runtime on v7.3.6 hardware, the Windows package
contents, and the total affected population. The verdict relies on the
local code and the documented physical test. |

**YES**

 sound/hda/codecs/conexant.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index a141c94eee13b..88651a36dd337 100644
--- a/sound/hda/codecs/conexant.c
+++ b/sound/hda/codecs/conexant.c
@@ -1193,6 +1193,7 @@ static const struct hda_quirk cxt5066_fixups[] = {
 	SND_PCI_QUIRK(0x1025, 0x1937, "Acer Aspire Go 16", CXT_FIXUP_ACER_ASPIRE_GO_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8079, "HP EliteBook 840 G3", CXT_FIXUP_HP_DOCK),
 	SND_PCI_QUIRK(0x103c, 0x807C, "HP EliteBook 820 G3", CXT_FIXUP_HP_DOCK),
+	SND_PCI_QUIRK(0x103c, 0x80d6, "HP ZBook 17 G3", CXT_FIXUP_MUTE_LED_GPIO),
 	SND_PCI_QUIRK(0x103c, 0x80FD, "HP ProBook 640 G2", CXT_FIXUP_HP_DOCK),
 	SND_PCI_QUIRK(0x103c, 0x8115, "HP Z1 Gen3", CXT_FIXUP_HP_GATE_MIC),
 	SND_PCI_QUIRK(0x103c, 0x814f, "HP ZBook 15u G3", CXT_FIXUP_MUTE_LED_GPIO),
-- 
2.53.0

