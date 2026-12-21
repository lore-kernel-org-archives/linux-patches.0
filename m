Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874083;
	b=eVtYKIXQM8dJGcqxujsZfVG2leqMTicZLd2MRxPGT++cu7Oynxn3OL3J10yuV7+/OjPp
	 d6aKM3wpnzMP/VB08Fnjor2G3nZj/5+xaCq9UXrcjpHg/UDsVhaJLJn4TwgrUzUMdfVAQ
	 3xkuPJsF6UikZDJaZ190SNw/nc0vfkLTZw2hEqSYKCvNj+0szgJ73L2HITV0DlLZylYKi
	 9k6MH2kwTHY+lkD1QTEELChkLDBmm7sNPX/mdld1sNBOWNDO8hosviPBe9GhiNz7zOlXb
	 4xGtHA+zVsZpTdRg0Tx3ExP3bPC23FKZQukZmnAEbfcw0NoofANQzPS/Nox+PPy1pvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hg75cfb5QWZ6TJLlxMSML5L2suWiEWBP9nxsIPmW0Zc=;
	b=rXdVRb3oitM8arzFHkv7JGPDviteUlHDIFzhKgLV7I9VKcpQBwwPaDih0iGyVX72HP8p
	 +yJEO7c3TGVR8uxEZdKXU84MXPJHYa+j+RaHRoI03cBVUrFwAnw5kx1N+rxknR7KtzVRT
	 v5UmHPT5OQZHKbt5x4tQyxUA2t+Bzvrbc6+zAzn9+vcefit/zmSjYHZ/TniwP3M714/YU
	 8p7eabiygaf9Cjb8mumXLw7O0sRr9CTulBv+58YE7UvHFTIleKyx8jfED//t+d+IeinUz
	 rFZEcv7Bw+XdZ+d+0iMX5JUAoBktKLJ86ALsdWLkkWH46jSr8ip45AiyrE0U8fmJ/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkhIOtMx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BF66090858;
	Mon, 21 Dec 2026 17:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkhIOtMx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8111F000DB;
	Mon, 21 Dec 2026 17:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874083;
	bh=hg75cfb5QWZ6TJLlxMSML5L2suWiEWBP9nxsIPmW0Zc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IkhIOtMx391OVyg9XcMpUiyNovsESc30lIFpuBnOa6NdAIHYcqYAyezqVfNWvVMWi
	 81DyAptJvXjGwsRbnfagVN7GBEslRKWTgMhag3D1X6YYn4C9FSBDPROkB/kPdR9VsR
	 P0BqKMCyns2oPNa9bo0Qqybxa44LnDNl3PEyoFnewkLlKmYXyssi7QakrWbrPBMCCT
	 FOHX3nMvzUTvdchwYHrPfdgd/sfO8cF7qK1LWRcqf8C0Px8joFmWfhss8ViXzkY0dG
	 fzOK1scjYOn6aZWGlNTdrt4yJy/J9+OarW/77YhDhgJlHKXO3EDcHK/N7MTK+upmfc
	 3cQsI+B0RN/cw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Anupama Kunkulagunta <akunkulagunt@nvidia.com>,
	Sheetal <sheetal@nvidia.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	thierry.reding@gmail.com,
	jonathanh@nvidia.com,
	alsa-devel@alsa-project.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda/tegra: Add Tegra268 HDMI/DP codec ID
Date: Mon, 21 Dec 2026 11:56:25 -0500
Message-ID: <20261221171316.1184659-470-sashal@kernel.org>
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

From: Anupama Kunkulagunta <akunkulagunt@nvidia.com>

[ Upstream commit 42bbdb212cb37d3653ef7542114b8cd3e6263657 ]

The Tegra268 HDMI/DP HDA codec reports codec ID 0x10de0037, which is
not present in the Tegra HDMI codec driver's device table. Add this
ID so the driver can bind to the Tegra268 codec.

Tegra268 uses the same HDMI/DP codec programming model as Tegra234.
Reuse MODEL_TEGRA234 to enable DP MST, dynamic pin output assignment
and HDMI interrupt trigger control for Tegra268.

Signed-off-by: Anupama Kunkulagunta <akunkulagunt@nvidia.com>
Signed-off-by: Sheetal <sheetal@nvidia.com>
Link: https://patch.msgid.link/20261104102955.1089991-1-sheetal@nvidia.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `42bbdb212cb37` to the checked-out v7.3.6 tree.** Its Tegra
HDMI driver already implements the required codec model, but its device
table cannot match `0x10de0037`. The patch applies cleanly and the
patched driver object compiles. A test using v7.3.6’s actual HDA
matching function confirmed that the new ID selects `MODEL_TEGRA234` and
all 13 existing entries retain their mappings. Physical playback on
Tegra268 remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: hda/tegra`. Action `Add`. The stated
  intent is to bind the existing Tegra HDMI/DP driver to the Tegra268
  codec.
- **1.2 Record:** The trailers, in order, are `Signed-off-by: Anupama
  Kunkulagunta <akunkulagunt@nvidia.com>`, `Signed-off-by: Sheetal
  <sheetal@nvidia.com>`, `Link:
  https://patch.msgid.link/20261104102955.1089991-1-sheetal@nvidia.com`,
  and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  `Cc` trailers. [Original submission](https://patch.msgid.link/20261104
  102955.1089991-1-sheetal@nvidia.com)
- **1.3 Record:** The author identifies the hardware-reported ID and
  states that Tegra268 uses Tegra234’s programming model. The described
  failure is specific to driver binding. The message gives no affected
  kernel version, crash trace, or playback test result.
- **1.4 Record:** The subject describes the change directly. It corrects
  a missing device match without changing executable code.

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/hda/codecs/hdmi/tegrahdmi.c`, changes
  by **+1/−0**. The sole hunk edits `snd_hda_id_tegrahdmi[]`. No
  function changes.
- **2.2 Record:** Before the patch, an ordinary lookup of `0x10de0037`
  reaches the table terminator. Afterward, it finds the new entry with
  `driver_data = MODEL_TEGRA234`. This affects normal codec enumeration.
  [Local table]( /home/sasha/linux-
  cve/sound/hda/codecs/hdmi/tegrahdmi.c:292) · [HDA
  matcher](/home/sasha/linux-cve/sound/hda/common/bind.c:21)
- **2.3 Record:** This is a hardware-identification fix. The existing
  probe sets `dp_mst`, `dyn_pin_out`, and `hdmi_intr_trig_ctrl` when the
  matched model is `MODEL_TEGRA234`. [Tegra probe](/home/sasha/linux-
  cve/sound/hda/codecs/hdmi/tegrahdmi.c:261)
- **2.4 Record:** Regression risk is very low for existing devices. The
  vendor/codec ID match is exact, and the test preserved every earlier
  mapping. The remaining hardware-specific uncertainty is whether
  Tegra268 behaves as the author describes during playback.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the split Tegra table to
  `73cd0490819d2` and the present model-selection code to
  `ad781b550f9a8`. This driver path and model check are present in
  v6.17. A missing ID has no line to blame, and the history examined
  identifies no commit that removed `0x10de0037`. There is no
  established regression-introduction release.
- **3.2 Record:** There is no `Fixes` target to follow. The
  superficially similar `1148bb0c5827e` restored Tegra IDs `0x10de0033`
  and `0x10de0035`.
- **3.3 Record:** The closest local precedent is `5f4338e5633dc`, which
  added Tegra238 to this same table with `MODEL_TEGRA234`. The candidate
  is a standalone change.
- **3.4 Record:** Anupama Kunkulagunta has prior sound contributions in
  this checkout, including Tegra MVC change `116c535ea4770` and codec
  IRQ change `b613e2b407503`. Takashi Iwai, the candidate’s committer
  and final signatory, is a listed sound maintainer.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25610)
- **3.5 Record:** The upstream parent contains high-bit-rate audio
  change `91efff289f410`, which is absent locally. It adds a separate
  pin-setup callback. The ID entry uses none of its additions, as
  confirmed by applying and compiling the candidate against v7.3.6
  alone.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. It found one
  revision, an unnumbered single patch submitted November 4, 2026.
  Takashi Iwai replied that he had applied it. The two-message thread
  contains no objections, requested changes, test results, or stable
  nomination. [Submission](https://patch.msgid.link/20261104102955.10899
  91-1-sheetal@nvidia.com) · [Maintainer
  reply](https://lore.kernel.org/linux-sound/87y0b8u08g.wl-
  tiwai@suse.de/)
- **4.2 Record:** Original recipients included sound maintainers
  Jaroslav Kysela and Takashi Iwai, Tegra maintainers Thierry Reding and
  Jonathan Hunter, and the `linux-sound`, `linux-tegra`, and `linux-
  kernel` lists. Iwai’s reply is the only review response in the
  retrieved thread. [Original submission](https://patch.msgid.link/20261
  104102955.1089991-1-sheetal@nvidia.com)
- **4.3 Record:** The `Link` points to the patch submission. The archive
  search found no separate user bug report or count of affected systems.
- **4.4 Record:** The revision and sender searches identified one patch.
  Neither the submission nor the reply names a companion patch.
- **4.5 Record:** Stable-list searches for `Tegra268 HDMI codec` and
  `0x10de0037` both returned “No results found.” [Stable archive
  query](https://lore.kernel.org/stable/?q=0x10de0037)

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The affected objects
  are the ID table, its HDA module-device-table export, and the codec
  driver that references it. [Driver registration](/home/sasha/linux-
  cve/sound/hda/codecs/hdmi/tegrahdmi.c:308)
- **5.2 Record:** `hda_bus_match()` dispatches to `hda_codec_match()`.
  On a match, the latter saves the entry in `codec->preset`.
  `hda_codec_driver_probe()` passes that entry to the registered
  `tegrahdmi_probe()` callback. [Bus match](/home/sasha/linux-
  cve/sound/hda/core/hda_bus_type.c:45) · [Probe
  dispatch](/home/sasha/linux-cve/sound/hda/common/bind.c:124)
- **5.3 Record:** `tegrahdmi_probe()` calls
  `snd_hda_hdmi_generic_alloc()`, sets the three model flags, and calls
  `tegra_hdmi_init()`. Initialization parses the codec and sets up its
  converters and pins. [Tegra initialization and
  probe](/home/sasha/linux-cve/sound/hda/codecs/hdmi/tegrahdmi.c:230)
- **5.4 Record:** The Tegra controller’s probe worker calls
  `azx_probe_codecs()` and `azx_codec_configure()`, which invokes
  `snd_hda_codec_configure()` for each codec. Driver selection happens
  during device setup, before an application opens an audio stream. The
  core can try a generic fallback after a vendor match fails, so the
  demonstrated impact is loss of the Tegra-specific path. Total audio
  loss is unverified. [Controller worker](/home/sasha/linux-
  cve/sound/hda/controllers/tegra.c:589) · [Per-codec
  configuration](/home/sasha/linux-
  cve/sound/hda/common/controller.c:1245) · [Generic
  fallback](/home/sasha/linux-cve/sound/hda/common/bind.c:290)
- **5.5 Record:** Five existing entries, `0x10de0031` through
  `0x10de0035`, already use `MODEL_TEGRA234`. The candidate follows that
  same pattern. [Local table](/home/sasha/linux-
  cve/sound/hda/codecs/hdmi/tegrahdmi.c:301)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. Both the Tegra driver and the required probe branch
  exist. The ID is absent. [Local Makefile](/home/sasha/linux-
  cve/Makefile:2) · [Local driver](/home/sasha/linux-
  cve/sound/hda/codecs/hdmi/tegrahdmi.c:271)
- **6.2 Record:** `git apply --check --verbose` succeeded at line 303
  with a −35-line offset. The same patch applied to a temporary copy of
  the checked-out source and compiled without edits.
- **6.3 Record:** Searches of local HDA code and path-limited history
  found no equivalent match for `0x10de0037`. The before-patch matcher
  test independently confirmed the miss.

### Phase 7 — Subsystem context

- **7.1 Record:** ALSA HDA, NVIDIA Tegra HDMI/DisplayPort codec.
  Criticality is **peripheral** because this change affects one hardware
  ID.
- **7.2 Record:** The HDA subsystem is actively maintained. Its 20 most
  recent local commits include probe, unbind, and hardware-specific
  fixes. The Tegra codec file itself has only four commits in the
  checked-out history.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems that expose codec
  `0x10de0037` and enable `CONFIG_SND_HDA_CODEC_HDMI_TEGRA`. [Driver
  Kconfig](/home/sasha/linux-cve/sound/hda/codecs/hdmi/Kconfig:80)
- **8.2 Record:** The trigger is deterministic whenever the codec is
  enumerated and normal vendor matching runs. HDA reads the ID from the
  codec. The traced path requires no unprivileged application action or
  timing window. [Hardware ID read](/home/sasha/linux-
  cve/sound/hda/core/device.c:71)
- **8.3 Record:** **Medium severity** for affected hardware. The missing
  match prevents the Tegra driver from selecting its display-audio
  configuration. Neither the code change nor the report establishes a
  crash, corruption, security issue, or complete playback failure.
- **8.4 Record:** Benefit is direct for the affected codec. Risk to
  other devices is very low. The before-and-after test preserved all 13
  old entries, selected the intended model for the new ID at two
  revision values, and left the neighboring unlisted IDs unmatched.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for inclusion is the verified matching
  failure, an existing compatible model identified by the submitter, a
  one-line diff, a clean application, a successful compile, and a
  passing matcher test. The material limitation is the absence of a
  Tegra268 hardware test. End-to-end board enumeration and playback
  remain unverified.
- **9.2 Record:** The six requested criteria are assessed below. The
  local stable rules explicitly admit device-ID additions independently
  of the serious-bug criterion. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The driver object compiled and
the actual matching logic passed before-and-after tests. Physical
playback was outside the test. |
| Fixes a real functional issue | PASS | The unpatched table misses the
hardware ID identified in the submission. |
| Important crash, security, corruption, or deadlock issue | FAIL | The
established impact is hardware recognition. The device-ID exception
applies. |
| Small and contained | PASS | One insertion in one existing table. |
| No new feature implementation or API | PASS | The entry selects an
existing probe branch. |
| Applies to the local tree | PASS | Clean application and successful
object build on v7.3.6. |

- **9.3 Record:** The qualifying exception is **a new device ID for an
  existing driver**.
- **9.4 Record:** Include the commit as written for this checkout. No
  prerequisite or backport adjustment was identified.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. Read
the Git author, committer, full message, and trailers. Confirmed the
commit is an ancestor of `origin/master`. |
| 2 | Inspected `git show`, `--numstat`, the local ID macro, table, and
probe. Confirmed one insertion and no function changes. `git diff
--check` passed. |
| 3 | Blamed the table and model branch. Read file and author histories,
inspected the prior ID restoration and high-bit-rate change, and checked
ancestry with `git merge-base --is-ancestor`. The historical path lookup
at v6.16 found no such file. The v6.17 lookup found the model check. |
| 4 | Ran `b4 dig -c 42bbdb212cb37` with its revision, recipient, and
mbox options. Read both thread messages. Direct archive-page fetches
failed, but public-inbox mbox queries succeeded for the submission,
related mail, and stable-list searches. |
| 5 | With no semcode tool available, traced registration, matching,
probe dispatch, controller enumeration, generic fallback, and the model
flags through local source. Compared the five sibling model entries. |
| 6 | Checked HEAD and the Makefile, searched local code and file
history for the ID, and compared the local file to the upstream parent.
Ran the apply check and compiled the patched translation unit as an
x86-64 object using the v7.3.6 build environment. The tracked driver
file remained unchanged. |
| 7 | Checked `MAINTAINERS`, the 20-entry `sound/hda` history, and the
history of `tegrahdmi.c`. |
| 8 | Ran a host-side harness with the checkout’s `hda_codec_match()`,
ID macros, and before-and-after tables. All assertions passed. Checked
the host’s enumerated HDA IDs. Neither was Tegra268, so physical
playback and generic-fallback behavior on that codec remain
**unverified**. |
| 9 | Checked the six criteria against the local stable rules, including
their explicit device-ID provision. |

**YES**

 sound/hda/codecs/hdmi/tegrahdmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/hdmi/tegrahdmi.c b/sound/hda/codecs/hdmi/tegrahdmi.c
index ebb6410a48313..0b9bed98e8cdf 100644
--- a/sound/hda/codecs/hdmi/tegrahdmi.c
+++ b/sound/hda/codecs/hdmi/tegrahdmi.c
@@ -303,6 +303,7 @@ static const struct hda_device_id snd_hda_id_tegrahdmi[] = {
 	HDA_CODEC_ID_MODEL(0x10de0033, "SoC 33 HDMI/DP",	MODEL_TEGRA234),
 	HDA_CODEC_ID_MODEL(0x10de0034, "Tegra264 HDMI/DP",	MODEL_TEGRA234),
 	HDA_CODEC_ID_MODEL(0x10de0035, "SoC 35 HDMI/DP",	MODEL_TEGRA234),
+	HDA_CODEC_ID_MODEL(0x10de0037, "Tegra268 HDMI/DP",	MODEL_TEGRA234),
 	{} /* terminator */
 };
 MODULE_DEVICE_TABLE(hdaudio, snd_hda_id_tegrahdmi);
-- 
2.53.0

