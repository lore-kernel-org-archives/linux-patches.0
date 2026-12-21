Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875015;
	b=gY2ifVIr800hhk9btEK6uWpbcWFWlYUlW4bqY7ilpDHqpSxuJB15qPPeI7JAMbDU9O4s
	 aB8r4x3EtT8nxpqkuSmKl+Zn9ltHJfau/dkgD5w47lJdCpj81Esc4JLN8XmklMRH16FQG
	 wNhPYZsPfJqF5o3VfiudCpzp2I1tENSkggJeIvoHhNsgWru8GNYDj8GGzD4N9Qu/Bqt4/
	 k+ATlE8WyGGdZ6Kz5kGJYQVO8zKuj4q3psLf7OFINNfl5pQCIdNlEyBomGCiHvZ1+vgv1
	 VlUOZqCqcb5v3CbqRk+IuxfdSG+Y0IXNI80AGjNVShhkwECmAnY9CcocuZhb72BsiWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=InKAvGNnASAsPGTmW17j1wBSnPalPiRQB87fEoaBPZM=;
	b=VGwKz8oY0oQDej+u9h91JRIz+2tdp6mNfb47Ma5vJ+LAml75uKCS4xB5aJuKIHs4H1DC
	 GaelHmW0iHzIE3NkcoBmyupDObazxQOGuPpSOfDUbUd3imrRG5yKmG4Zt8RJAuYYq3+n3
	 lMMbbY3d6rFtB6ioxiMPBoG1Fr1OeJbCWOzYcwjgFgQ/eJnuBWknTp1PSYLkp85C5Z1ws
	 ErRA8D7IoGfC/oR5tzJpARjyMP7NMHpG2ckyeXvUAHFqLTHR8h/zh67rm1z4DcXh1XWYI
	 AC5XKrnwxGGLroKTk4tXW9GmYfn6y5bq3jXRuvTbwq5EZb3kmfossSmc/6uisbsRrjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaE4hjx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0F460C7B9C;
	Mon, 21 Dec 2026 17:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaE4hjx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D20C1F000D9;
	Mon, 21 Dec 2026 17:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875014;
	bh=InKAvGNnASAsPGTmW17j1wBSnPalPiRQB87fEoaBPZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LaE4hjx2kINIdr7EbG1a2c7fAH9mwmyjDmm5Vn60oUo24FzbnnzhQ8asT3B66ma2z
	 3ONFYsevGpIWkGjO2ItfzIqIQpVP0GIYEMGsIACFEgWOwKCeBsF+iE49zH0lQRCcdP
	 PJ4/7UA8i5gN29wupR68aLcde4cBfvynfaQFm0NrxEV0X6T9m5rnf8k6C0r3FivfKU
	 2gFBGA0nlqr2zwLtPWira7QQYyzjQIoo7cQcybrXPl7Qw38+UrbCZhLQN6u5hExw+5
	 +EXUzNrqnwV8N6yIlrGi7HnXEbEdf4dOTj25O5iad+0D7WKnazehM3zrfFMQWgyA5M
	 gXGAT2mXNiMrA==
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
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda: cs35l41: Add support for HP OmniBook 7 Laptop 16-ay0xxx
Date: Mon, 21 Dec 2026 12:05:08 -0500
Message-ID: <20261221171316.1184659-993-sashal@kernel.org>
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

[ Upstream commit fd86c06ad6147c07fe6dff2d548a70bc9dce5c91 ]

Add a configuration entry for the HP OmniBook 7 Laptop 16-ay0xxx,
which uses the HDA subsystem ID 103C8E13.

The laptop has a malformed _DSD which causes the cirrus,dev-index
property to fail to parse, so it needs to be supported using the
configuration table.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222202
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261105014535.47907-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport the HP OmniBook 7 16-ay0xxx quirk to the checked-out Linux
v7.3.6 tree, using the corrected upstream peak boost current of 4,000
mA.** Two owners reported that both speaker amplifiers failed to probe.
One verified that the quirk restored stereo playback through suspend and
resume. The submitted commit uses 4,500 mA, which Cirrus subsequently
changed for this exact board. I verified that the corrected two-line
backport applies and compiles on v7.3.6 without any prerequisite commit.
[Verified two-line
backport](/tmp/cs35l41-review.23E8fuOC/corrected.patch) · [Hardware
test](https://bugzilla.kernel.org/show_bug.cgi?id=222202#c5) · [Cirrus c
orrection](https://patch.msgid.link/20261105170341.219204-1-
sbinding@opensource.cirrus.com)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: hda: cs35l41`, action `Add`. Commit
  `fd86c06ad614` adds a board configuration for the HP OmniBook 7 Laptop
  16-ay0xxx, subsystem ID `103C8E13`. [Upstream commit](https://linux.go
  oglesource.com/linux/kernel/git/torvalds/linux/+/fd86c06ad6147c07fe6df
  f2d548a70bc9dce5c91)
- **1.2 Record:** The complete trailers are `Closes:
  https://bugzilla.kernel.org/show_bug.cgi?id=222202`, `Signed-off-by:
  Zhang Heng <zhangheng@kylinos.cn>`, `Link:
  https://patch.msgid.link/20261105014535.47907-1-zhangheng@kylinos.cn`,
  and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  `Cc` trailers. The hardware test is recorded in Bugzilla.
- **1.3 Record:** The author identifies a malformed ACPI `_DSD` that
  prevents parsing `cirrus,dev-index`. The proposed remedy is to supply
  the amplifier configuration from the driver table. The commit body
  gives no kernel version, trace, or listening-test result.
- **1.4 Record:** “Add support” describes a hardware bug fix. The
  existing driver already recognizes the amplifiers, but the board
  firmware prevents their initialization.

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/hda/codecs/side-
  codecs/cs35l41_hda_property.c`, **+2/−0**. Both hunks add static table
  entries. No function changes.
- **2.2 Record:** The first hunk supplies a two-amplifier, left/right,
  internal-boost configuration for `103C8E13`. The second maps `CSC3551`
  plus that subsystem ID to `generic_dsd_config()`. On successful
  lookup, probe bypasses the malformed firmware properties. Both rows
  are needed.
- **2.3 Record:** This is a board-specific firmware workaround. The
  reporter’s decoded ACPI shows two GPIO name/value pairs packed into
  one four-element property. The local ACPI validator requires two
  elements per property and skips the malformed property set. That
  explains why even `cirrus,dev-index` becomes unavailable. [Decoded
  firmware
  report](https://bugzilla.kernel.org/show_bug.cgi?id=222202#c2) ·
  [Local ACPI validator](/home/sasha/linux-
  cve/drivers/acpi/property.c:322)
- **2.4 Record:** The exact device match and reuse of an existing helper
  keep the change narrow. The material concern is the `4500` value. The
  local driver writes it to the amplifier’s peak-current register, and
  upstream commit `e0f6c0c60adc` changed this board to `4000`. [Register
  programming](/home/sasha/linux-
  cve/sound/soc/codecs/cs35l41-lib.c:1060) · [Upstream correction](https
  ://patch.msgid.link/20261105170341.219204-1-
  sbinding@opensource.cirrus.com)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the generic configuration table and
  lookup to `8c4c216db8fb`, first present in v6.7. The neighboring HP
  entries came from `33e5e648e631`. The Realtek-side entry for this
  exact board came from `29951021367f`, first present in v6.15 and an
  ancestor of this checkout. Blame cannot date the firmware defect
  itself.
- **3.2 Record:** No `Fixes` trailer identifies a kernel regression. The
  documented defect is in the board firmware.
- **3.3 Record:** Local file history includes other model quirks and a
  board-specific boost correction. The upstream neighboring entries came
  from `e72cc359a603` and `85ef6509bfc1` for different OmniBooks. Their
  absence here affects patch context only.
- **3.4 Record:** Zhang Heng is a recurring HDA quirk contributor. The
  path-limited author history includes the related OmniBook 7 14-hg0xxx
  change, `85ef6509bfc1`. `MAINTAINERS` lists Takashi Iwai under SOUND
  and David Rhodes and Richard Fitzgerald under Cirrus codec drivers.
- **3.5 Record:** The table types, lookup helper, I²C driver, and
  matching Realtek fixup are present. The later Cirrus correction
  changes one field for this board and can be folded into the new row.
  The subsequent boost patch `2aa774d278af` changes four *other* IDs and
  leaves `103C8E13` at 4,000 mA.

### Phase 4 — Mailing list and bug report

- **4.1 Record:** `b4 dig` matched the submission by patch ID. It found
  one revision, v1. Takashi Iwai replied that he had applied it. The
  retrieved thread contained no objection, requested revision, or stable
  nomination. [Original submission](https://lore.kernel.org/all/20261105
  014535.47907-1-zhangheng@kylinos.cn/) · [Maintainer
  reply](https://lore.kernel.org/all/871p8zu37u.wl-tiwai@suse.de/)
- **4.2 Record:** The submission went to Iwai, with `linux-sound`, the
  Cirrus patches list, `linux-kernel`, and `robin.traftec@gmail.com`
  copied. Iwai’s reply establishes maintainer acceptance. There was no
  formal reviewer trailer.
- **4.3 Record:** Two owners reported both amplifier instances failing
  with `-EINVAL`. One described quiet, distorted speakers and errors on
  every boot. The other reported a silent right speaker, then tested the
  exact two added lines on Fedora kernel `7.2.15-200.fc44.x86_64`. Both
  channels worked in `speaker-test`, audio survived suspend/resume, and
  both amplifiers loaded speaker-protection firmware and applied
  calibration. The tested attachment’s patch ID matches the candidate.
  [Original
  report](https://bugzilla.kernel.org/show_bug.cgi?id=222202#c0) ·
  [Second report](https://bugzilla.kernel.org/show_bug.cgi?id=222202#c2)
  · [Test result](https://bugzilla.kernel.org/show_bug.cgi?id=222202#c5)
- **4.4 Record:** The candidate was a standalone submission. The
  separate Cirrus posting explicitly includes `103C8E13` and changes its
  peak current from 4,500 to 4,000 mA. The later four-model correction
  preserves that value. [Cirrus board settings](https://patch.msgid.link
  /20261105170341.219204-1-sbinding@opensource.cirrus.com) · [Later
  four-model correction](https://patch.msgid.link/20261118120932.61495-
  1-sbinding@opensource.cirrus.com)
- **4.5 Record:** A stable-list search for `103C8E13` or `16-ay0xxx`
  returned no matches. I found no stable-specific objection or
  nomination in the retrieved discussions.

### Phase 5 — Code semantics

- **5.1 Record:** The changed objects are `cs35l41_config_table[]` and
  `cs35l41_prop_model_table[]`. The consumers are `generic_dsd_config()`
  and `cs35l41_add_dsd_properties()`. [Configuration
  lookup](/home/sasha/linux-cve/sound/hda/codecs/side-
  codecs/cs35l41_hda_property.c:243) · [Model
  dispatch](/home/sasha/linux-cve/sound/hda/codecs/side-
  codecs/cs35l41_hda_property.c:576)
- **5.2 Record:** On this board, `cs35l41_hda_i2c_probe()` calls
  `cs35l41_hda_probe()`, which calls `cs35l41_hda_read_acpi()`. That
  function tries the model table before calling the firmware parser. The
  common probe also has an SPI caller, but the local Realtek quirk
  explicitly selects two I²C components for this board. [I²C
  probe](/home/sasha/linux-cve/sound/hda/codecs/side-
  codecs/cs35l41_hda_i2c.c:14) · [Realtek board
  entry](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:7884)
- **5.3 Record:** `generic_dsd_config()` derives the amplifier index
  from the I²C address, handles GPIO and speaker-ID lookup, assigns the
  channel and boost settings, and marks the configuration valid. Later,
  `cs35l41_hda_apply_properties()` calls `cs35l41_init_boost()`, which
  programs the peak current. [Property application](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/cs35l41_hda.c:1698)
- **5.4 Record:** The failure occurs during device probe. Without the
  quirk, the reported `cirrus,dev-index` error propagates back through
  probe before `component_add()`. Ordinary playback exposes the
  resulting speaker problem. No userspace race or special privilege is
  required. [Probe error path](/home/sasha/linux-
  cve/sound/hda/codecs/side-codecs/cs35l41_hda.c:1985)
- **5.5 Record:** Existing entries such as `10431433` use the same two-
  table pattern. The differing boost currents across HP models explain
  why copying a neighboring board’s current is insufficient evidence for
  this board.

### Phase 6 — Checked-out tree

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The amplifier tables lack `103C8E13`. The separate
  Realtek table already matches `103c:8e13` to
  `ALC287_FIXUP_CS35L41_I2C_2`. The local tree therefore has both the
  affected path and the codec-side prerequisite.
- **6.2 Record:** The unchanged upstream diff fails `git apply --check`
  because `103C8E60` and `103C8F07` are absent from the surrounding
  context. I placed the two rows after `103C8CDE` in each table. Both
  the original-value and corrected-value variants passed `git apply
  --check` and compiled as x86-64 `cs35l41_hda_property.o` against this
  checkout. The tracked source was unchanged. [Corrected
  backport](/tmp/cs35l41-review.23E8fuOC/corrected.patch)
- **6.3 Record:** A search of the local sound tree found this ID only in
  the Realtek quirk. That entry arranges the two codec components but
  does not supply the amplifier properties. I found no equivalent local
  fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, ALSA HDA Cirrus CS35L41 side codec.
  The change affects a specific laptop board’s built-in audio.
- **7.2 Record:** The side-codec directory is actively maintained. Its
  local history includes an October CS35L41 ACPI probe-error fix and
  November side-codec fixes. Changes to this particular property table
  are comparatively infrequent and include targeted model additions and
  corrections.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of `CSC3551`
  amplifiers on board `103C8E13` with the CS35L41 HDA I²C driver
  enabled. The board match limits the behavior change.
- **8.2 Record:** Normal device enumeration is sufficient. The original
  reporter saw the failure on every boot, and a second owner confirmed
  it on another unit. The first reported Ubuntu kernels
  `6.11.0-29-generic` and `7.0.0-38-generic`, and the second reported
  Fedora `7.2.12-200.fc44.x86_64`. These are observations from the
  reports. The backport decision is for v7.3.6 only.
- **8.3 Record:** **MEDIUM severity.** Both amplifier probes fail and
  built-in speaker output is materially impaired. The reports establish
  an audio failure without a kernel crash or data loss.
- **8.4 Record:** **High benefit for affected owners, low regression
  risk for the corrected backport.** The hardware test establishes the
  benefit of the quirk. The exact-ID match bounds its reach. The 500 mA
  discrepancy matters because it reaches a hardware register, so the
  recommended backport uses the later Cirrus value.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes two independent
  reports, matching probe logs, a successful hardware test, existing
  local driver support, and a two-line implementation. Evidence against
  taking the submitted diff unchanged is the superseded boost value and
  the failed context check. The remaining uncertainty is on-device
  validation of the corrected 4,000 mA row on v7.3.6.
- **9.2 Record:** Stable criteria for this candidate and its local
  backport are assessed below.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **FAIL for the unchanged candidate** |
The exact patch passed a hardware test, but Cirrus superseded its
current setting. The corrected row matches upstream and compiled
locally. Its on-device test remains unverified. |
| Fixes a real user-visible bug | **PASS** | Two owners reported probe
failures and impaired speakers. One confirmed recovery. |
| Important issue | **PASS** | Persistent loss or distortion of built-in
speaker output qualifies as a hardware quirk under the local stable
rules. |
| Small and contained | **PASS** | Two added rows in one driver file. |
| No new feature or API | **PASS** | Uses the existing board-match,
configuration, and probe paths. |
| Applies to this tree | **PASS with the supplied backport** | The
corrected two-line diff passed `git apply --check` and object
compilation. |

- **9.3 Record:** The applicable exception is a hardware-specific
  firmware workaround in an existing driver. The local stable rules
  explicitly include hardware quirks. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)
- **9.4 Record:** Select the board quirk for v7.3.6 with
  `boost_peak_milliamp = 4000` folded into the configuration row. The
  two-line backport is self-contained.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located the candidate by path-limited subject search on
`origin/master`. `git show` confirmed the subject, author, body, and
four trailers. |
| 2 | `git show --numstat --patch` confirmed both hunks and +2/−0. Read
the configuration structure, ACPI validator, and register-write path to
verify field meanings and effects. |
| 3 | Ran line-limited `git blame`, path-limited file and author logs,
targeted `git show`, and `git merge-base --is-ancestor` checks against
`HEAD` and release tags. Inspected both later boost commits to identify
which one changed this ID. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, and read the saved thread.
Direct web-tool retrieval failed, but `curl` retrieved the Bugzilla
page, comments, and tested attachment. `git patch-id --stable` matched
the attachment and commit at `411717bc09d53ca9939ba56dc8da8de5c139c3ad`.
`lei` retrieved the follow-up discussions and searched the stable
archive. |
| 5 | Semcode was unavailable. `git grep` and direct source reads traced
the I²C and SPI callers, board-specific Realtek dispatch, property
parser, configuration helper, component registration, and boost register
write. |
| 6 | Checked `git describe HEAD`, the Makefile version, local ID
matches, and file history. Dry-ran the original and adapted patches.
Built both adapted objects and verified that the corrected object
contains `103C8E13`. `git diff HEAD` showed no change to the tracked
driver file. |
| 7 | Read the SOUND and Cirrus `MAINTAINERS` entries, the side-codec
Kconfig, and the last 20 path-limited subsystem commits. |
| 8 | Cross-checked the two owners’ symptoms and test results against
local probe behavior. Verified that `boost_peak_milliamp` feeds
`CS35L41_BSTCVRT_PEAK_CUR`. |
| 9 | Compared the corrected rows with `e0f6c0c60adc` and the upstream
tree, rechecked the final diff’s +2/−0 count and applicability, and read
the checked-out stable rules. **Unverified:** a physical v7.3.6 test at
4,000 mA. The recorded listening and suspend/resume test used 4,500 mA.
|

**YES**

 sound/hda/codecs/side-codecs/cs35l41_hda_property.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
index c50c7e6895336..9584320582854 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
@@ -85,6 +85,7 @@ static const struct cs35l41_config cs35l41_config_table[] = {
 	{ "103C8C51", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8CDD", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8CDE", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
+	{ "103C8E13", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
 	{ "103C8E60", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
 	{ "103C8F07", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
 	{ "104312AF", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 1, 2, 0, 1000, 4500, 24 },
@@ -543,6 +544,7 @@ static const struct cs35l41_prop_model cs35l41_prop_model_table[] = {
 	{ "CSC3551", "103C8C6A", hp_i2c_int_2amp_dual_spkid },
 	{ "CSC3551", "103C8CDD", generic_dsd_config },
 	{ "CSC3551", "103C8CDE", generic_dsd_config },
+	{ "CSC3551", "103C8E13", generic_dsd_config },
 	{ "CSC3551", "103C8E60", generic_dsd_config },
 	{ "CSC3551", "103C8F07", generic_dsd_config },
 	{ "CSC3551", "104312AF", generic_dsd_config },
-- 
2.53.0

