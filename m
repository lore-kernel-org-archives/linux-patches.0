Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874342;
	b=ZjKWRyK9HtO0F3plOvJ4d6CC4EVgu60LX3xs5Eve+UBSMHIgoLJB+mXaLpFtcb0yOhkV
	 HNeRzHltpj9qwA0jnI+2wWn7wZx86DZtkwWP4tyK1ZSXZ6gBj4FpNpcF2rwF9AZnTiNvW
	 YLRZTKqJw/DsSdaebaKeZAT9HwP2Y0LCTz7afbmrRT45PbsoPe+kOQkdll97mU7h1E/vs
	 orRXx0Mcl+KL2DDnveardRz/eMXzuYfVfe/ZurWU/wFOD/WemhQ0dGzmx9RfjSexy0huK
	 vmJmTxL2vkbRBYqI8C28nMQO7z+zGGpiHA8Bs4NFLjSF4vBcmDz5AftPlGaB1VGsKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GnUW8aVdkdssUIL689C9BuZfmrDmhYA5GtINSzhkWJs=;
	b=DSQ5QQd4GT/N2R1FZi78dwg/9j4pqBASe7st+fLe2hPqdDY4C1knXHLgrkqhQDocNpSj
	 uunG0K13sX90Mig11Xsp2Fq6ay9oQy/MDnQP0hDbuwGjNGaoldvCZoxcloJWtjo/p1oBG
	 tXKsbZ+3/sR75zJSRzrGMg8w2lKgR9Hrt/HZzld4clYqmGxl1mRHf/2c5E4QSfIgyWeEk
	 R3x11TR2S9UlmtIJ+Gy3Zmn0Vxulm3NvP3zDyhKhdmMorLKeD2eLeF0vX7//1CFhXHznk
	 2mmeNHwbsLy/fuotxHBLkzgvSa9XIEQQGcp8I1RpByhbYe9MV94vCXu589QOqccgA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxUZPANG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99968609BFDD;
	Mon, 21 Dec 2026 17:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxUZPANG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8171F000E8;
	Mon, 21 Dec 2026 17:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874342;
	bh=GnUW8aVdkdssUIL689C9BuZfmrDmhYA5GtINSzhkWJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LxUZPANGiWiFkYJfbflQzZBVKedcA2A0xwcDt44YK+h2r9I0QIfYDzbYIC9abUSWb
	 Ms7w6gIqe0cSoHwJgd4BvuZ35d9DHI2/MBVuDiZ1phNA/yIxFyhZNJTSVuCNtEKkxL
	 N7BvxGjIiLI0BWci7Z8H4q0SREasEGuSBneAae84uuLJVtXSakXX62/Wu7OMDkMJX3
	 LrJDHv2ghxwaYMnpd8LqraVTMWuA4P+1mOQJrzAzx0duXoEbL5EPU+ms4ZqtTQnX2S
	 rCAPOSuf0kY2ejEgnyEDdPGWOi6eVpcm/eLgvThhnV7bGlKrebOvt5hoqF/5Z9zcHf
	 7gJarfcNWMP4g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Stefan Binding <sbinding@opensource.cirrus.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda: cs35l41: Override malformed _DSD properties for various laptops
Date: Mon, 21 Dec 2026 11:58:44 -0500
Message-ID: <20261221171316.1184659-609-sashal@kernel.org>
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

From: Stefan Binding <sbinding@opensource.cirrus.com>

[ Upstream commit e0f6c0c60adc73582b40803a5c172077c5a4e84f ]

Several HP laptops have malformed and incorrect _DSD properties used by
the CS35L41 HDA driver. This results in audio for those laptops being
broken. We can fix this by overriding the _DSD for those laptops,
ensuring the driver uses the correct settings.

The laptops whose _DSD will be overridden are:

- 103C8E11
- 103C8E12
- 103C8E13
- 103C8E3A
- 103C8E3B
- 103C8E60
- 103C8E61
- 103C8E62
- 103C8E75
- 103C8F57

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
Link: https://patch.msgid.link/20261105170341.219204-1-sbinding@opensource.cirrus.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e0f6c0c60adc` to **Linux 7.3.6** with a 20-line table
adjustment. This tree already recognizes all ten HP laptops as two-
amplifier CS35L41 systems, but its amplifier driver has no property
override for any of them. The adjusted patch applies cleanly, compiles
against 7.3.6, and selects the upstream configuration for all ten IDs.
[Verified backport patch](/tmp/cs35l41-hp-
review.XBrGju5G/cs35l41-hp-7.3.6.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `ALSA: hda: cs35l41`. The verb is **Override**. The
intent is to restore laptop audio by overriding malformed ACPI `_DSD`
properties. |
| 1.2 | The complete trailers are `Signed-off-by: Stefan Binding
<sbinding@opensource.cirrus.com>`, the submission `Link`, and `Signed-
off-by: Takashi Iwai <tiwai@suse.de>`. There are no `Fixes`, reporter,
tester, reviewer, acknowledgment, or stable trailers. [Submission link](
https://patch.msgid.link/20261105170341.219204-1-
sbinding@opensource.cirrus.com) |
| 1.3 | The author identifies broken audio on ten HP subsystem IDs and
attributes it to incorrect firmware properties. The message gives
neither a kernel version nor a probe log. |
| 1.4 | This is an explicit hardware bug fix. The tables supply
configuration that the existing driver would otherwise try to obtain
from firmware. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `sound/hda/codecs/side-codecs/cs35l41_hda_property.c`,
with 19 insertions and 3 deletions upstream. Two static tables change.
No function changes. |
| 2.2 | The first hunk adds eight configurations and changes the boost
peak from 4,500 to 4,000 mA for `103C8E13` and `103C8E60`. All ten
specify two internal-boost amplifiers, left then right, with 1,000 nH
inductance and 24 µF capacitance. The `103C8F07` edit is whitespace
only. The second hunk adds the eight missing `CSC3551` matches to
`generic_dsd_config`. |
| 2.3 | The failure occurs during normal device probe. Without a
matching override, the driver parses firmware. On the documented
`103C8E13`, both amplifiers failed to read `cirrus,dev-index` and probe
returned `-EINVAL`. A successful override bypasses that parser.
[Hardware report and
logs](https://bugzilla.kernel.org/show_bug.cgi?id=222202#c0) |
| 2.4 | The change is confined to matching hardware. The residual risk
is the electrical configuration specified for those boards. The local
boost code accepts 4,000 mA, and three existing HP entries use the same
complete configuration. Independent hardware testing of the final values
remains unverified. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the upstream 4,500 mA entries to `fd86c06ad614`
for `103C8E13` and `e72cc359a603` for `103C8E60`. Neither is an ancestor
of the target, and neither row exists there. The generic table
implementation, `8c4c216db8fb`, was present by v6.7. A first affected
kernel release cannot be assigned from blame because the underlying
defect is in laptop firmware. |
| 3.2 | No `Fixes` target. I inspected both earlier model commits
directly. Each describes a malformed `_DSD` causing `cirrus,dev-index`
parsing to fail. |
| 3.3 | File history also identifies `85ef6509bfc1` as the source of the
neighboring `103C8F07` row. All three earlier model commits added table
entries only. None supplies executable code required by this fix. |
| 3.4 | Stefan Binding authored the generic configuration table and
earlier HP quirks. Local `MAINTAINERS` lists Takashi Iwai, who committed
this patch, as a sound maintainer. |
| 3.5 | The matcher, callback, configuration fields, and all ten Realtek
companion fixups exist in 7.3.6. The missing upstream rows cause a
textual conflict that can be resolved entirely within the two tables. |

### Phase 4 — Mailing lists and hardware reports

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by exact patch ID. It found one
revision, v1. The thread contains the patch and Iwai’s acceptance, with
no objection, requested change, or stable nomination. [Original
thread](https://lore.kernel.org/linux-
sound/20261105170341.219204-1-sbinding@opensource.cirrus.com/) ·
[Maintainer reply](https://lore.kernel.org/linux-sound/87h5huqs03.wl-
tiwai@suse.de/) |
| 4.2 | `b4 dig -w` identified Jaroslav Kysela and Takashi Iwai as
recipients, alongside the Linux sound, Linux kernel, and Cirrus patches
lists and Binding. Iwai’s reply establishes maintainer acceptance. |
| 4.3 | Two users reported probe failures on `103C8E13`. One verified
both stereo channels and playback after suspend/resume with the earlier
single-ID patch. I checked the actual test attachment: it used **4,500
mA**. That validates the override mechanism on hardware. Testing of this
candidate’s **4,000 mA** setting is unverified. [Second
report](https://bugzilla.kernel.org/show_bug.cgi?id=222202#c2) ·
[Playback test](https://bugzilla.kernel.org/show_bug.cgi?id=222202#c5) ·
[Tested patch](https://bugzilla.kernel.org/attachment.cgi?id=311357) |
| 4.4 | `b4 dig -a` found a standalone patch. The earlier OmniBook
changes were separate submissions. |
| 4.5 | A stable-list search by subject and representative board IDs
returned no matches. I found no stable-specific objection or nomination
in that search. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The affected data are `cs35l41_prop_model_table` and
`cs35l41_config_table`. Their consumers are
`cs35l41_add_dsd_properties()` and `generic_dsd_config()`, respectively.
|
| 5.2 | Both I²C and SPI probes call `cs35l41_hda_probe()`. The ten HP
Realtek fixups select two **I²C** `CSC3551` companions. `103C8E60`
reaches the same fixup through its mute-LED quirk. |
| 5.3 | `cs35l41_hda_read_acpi()` obtains the subsystem ID and tries the
override first. The generic callback selects the matching configuration,
assigns the speaker channel and boost parameters, and marks the
configuration valid. `cs35l41_hda_apply_properties()` passes those
settings to boost initialization. |
| 5.4 | The relevant path is I²C probe → HDA probe → ACPI read →
property-table lookup. A successful lookup skips
`cs35l41_hda_parse_acpi()`. Device probing triggers this path
automatically. An ordinary user encounters the consequence during
speaker playback. |
| 5.5 | Existing HP entries `103C8C15`, `103C8C16`, and `103C8C17` use
the identical configuration and callback. `103C89C6` provides another
local example of overriding incorrect firmware properties. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | The checkout initially pointed to `1a0388846138`, tagged
**v7.3.6**. A concurrent checkout moved `HEAD` during inspection, as
confirmed by the reflog. I pinned the assessment and final build to the
initial commit. Its Realtek table contains all ten IDs, and its CS35L41
property tables contain none. |
| 6.2 | The upstream diff fails `git apply --check` because its context
assumes `103C8E13`, `103C8E60`, and `103C8F07` already exist. The local
backport inserts all ten final configurations and all ten matches. It
passes `git apply --check --whitespace=error`, adds exactly 20 lines,
and preserves every pre-existing line byte-for-byte. [Verified backport
patch](/tmp/cs35l41-hp-review.XBrGju5G/cs35l41-hp-7.3.6.patch) |
| 6.3 | The existing Realtek fixups identify companion amplifiers. They
do not supply the missing CS35L41 properties. The unmodified local
matcher missed all ten IDs in a dispatch test. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** in kernel-wide scope. This affects ALSA HDA
speaker-amplifier support on specific HP laptops. |
| 7.2 | The recent local side-codec history includes active probe,
firmware, calibration, and model-specific fixes. The matching mechanism
itself predates the affected models. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users of the ten identified HP boards
with the CS35L41 HDA I²C driver enabled. |
| 8.2 | The trigger is ordinary amplifier probe with affected firmware.
The `103C8E13` reporter observed the error on every boot. No user action
or timing window was required. [Boot
report](https://bugzilla.kernel.org/show_bug.cgi?id=222202#c0) |
| 8.3 | **HIGH for speaker functionality.** Both amplifiers can fail
probe, leaving the built-in speakers quiet and distorted. The documented
impact is loss of usable audio. [Hardware
report](https://bugzilla.kernel.org/show_bug.cgi?id=222202) |
| 8.4 | **High benefit for affected users, low regression risk.** The
adaptation restores a configuration path with demonstrated playback
benefit, matches specific IDs, and changes no shared driver logic. The
remaining uncertainty is physical validation of the final settings
across the ten boards. |

### Phase 9 — Stable rules and decision

**9.1 Record:** The strongest evidence for backporting is the
combination of reproducible probe failures, an independently
demonstrated playback recovery, existing local support for all ten
companion devices, and a verified table-only adaptation. The
qualifications are the raw patch conflict and limited hardware coverage
for the final settings.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** for table placement, dispatch,
and compilation. The earlier hardware test establishes playback recovery
on one model. Exact-value hardware coverage is unverified. |
| Fixes a real user-visible bug | **PASS** — two reports on `103C8E13`,
including probe logs. |
| Important issue | **PASS** — persistent loss of usable built-in
speaker audio qualifies as a hardware quirk under the local stable
rules. |
| Small and contained | **PASS** — one file, two tables, 20 insertions
in the backport. |
| No new feature or API | **PASS** — the patch reuses the existing
callback and data structures. |
| Applies to the local tree | **PASS** — the adjusted patch applies and
the affected object builds on the pinned target. |

**9.3 Record:** The applicable exception is a hardware-specific firmware
workaround in an existing driver.

**9.4 Record:** Backport the ten final upstream configurations directly.
The older 4,500 mA rows and the unrelated `103C8F07` entry are
unnecessary.

### Verification

- **Phase 1.** Located the exact candidate with a path-limited subject
  search. `git show` verified the subject, body, author, committer, and
  trailers.
- **Phase 2.** `git show --numstat`, the two diff hunks, and the
  configuration struct verified the counts, IDs, units, and field order.
  `git diff --check` identified the upstream `103C8F07` indentation
  change.
- **Phase 3.** Scoped blame, file and author logs, commit inspection,
  ancestry checks, release tags, and `MAINTAINERS` verified the origins
  of the rows, the existing framework, and maintainer roles.
- **Phase 4.** Ran `b4 dig` in match, revision, recipient, and mbox
  modes and read both messages. Direct web fetches were blocked.
  Bugzilla’s REST API supplied the report, comments, and test
  attachment. After correcting a local-store access issue and a command-
  line error, `lei` completed the stable-list search.
- **Phase 5.** With semcode unavailable, used `git grep` and source
  inspection in the pinned tree to trace bus probe, Realtek fixup
  chaining, ACPI parsing, GPIO handling, channel assignment, boost
  programming, and sibling configurations.
- **Phase 6.** Verified the initial SHA, tag, Makefile, and checkout
  movement. Tested raw and adjusted patch application on source from
  that SHA. Compared all 20 inserted rows with upstream and all other
  lines with the target. Compiled and ran the original and adapted table
  matchers with hardware callbacks stubbed. All ten target IDs and six
  control cases passed their expected results in each version.
- **Phase 7.** Read the 20 most recent path-limited side-codec commits
  and checked local driver Kconfig and Makefile entries.
- **Phase 8.** Cross-checked the reported error against the local ACPI
  validator, parser, and probe error path. Checked each of the ten
  Realtek IDs and the accepted boost-current range.
- **Phase 9.** Checked the local stable rules and mainline ancestry. An
  initial object build used shared checkout headers, so I repeated it
  from pinned 7.3.6 sources. After supplying headers omitted from the
  temporary source snapshot, the x86-64 build succeeded with
  `CONFIG_SND_HDA_SCODEC_CS35L41_I2C=y`. No physical test of the final
  4,000 mA backport was verified.

**YES**

 .../codecs/side-codecs/cs35l41_hda_property.c | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
index 9584320582854..46744457b8550 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
@@ -85,9 +85,17 @@ static const struct cs35l41_config cs35l41_config_table[] = {
 	{ "103C8C51", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8CDD", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8CDE", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
-	{ "103C8E13", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
-	{ "103C8E60", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
-	{ "103C8F07", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
+	{ "103C8E11", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8E12", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8E13", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8E3A", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8E3B", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8E60", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8E61", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8E62", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+	{ "103C8E75", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
+ 	{ "103C8F07", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
+	{ "103C8F57", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4000, 24 },
 	{ "104312AF", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 1, 2, 0, 1000, 4500, 24 },
 	{ "10431433", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
 	{ "10431463", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
@@ -544,9 +552,17 @@ static const struct cs35l41_prop_model cs35l41_prop_model_table[] = {
 	{ "CSC3551", "103C8C6A", hp_i2c_int_2amp_dual_spkid },
 	{ "CSC3551", "103C8CDD", generic_dsd_config },
 	{ "CSC3551", "103C8CDE", generic_dsd_config },
+	{ "CSC3551", "103C8E11", generic_dsd_config },
+	{ "CSC3551", "103C8E12", generic_dsd_config },
 	{ "CSC3551", "103C8E13", generic_dsd_config },
+	{ "CSC3551", "103C8E3A", generic_dsd_config },
+	{ "CSC3551", "103C8E3B", generic_dsd_config },
 	{ "CSC3551", "103C8E60", generic_dsd_config },
+	{ "CSC3551", "103C8E61", generic_dsd_config },
+	{ "CSC3551", "103C8E62", generic_dsd_config },
+	{ "CSC3551", "103C8E75", generic_dsd_config },
 	{ "CSC3551", "103C8F07", generic_dsd_config },
+	{ "CSC3551", "103C8F57", generic_dsd_config },
 	{ "CSC3551", "104312AF", generic_dsd_config },
 	{ "CSC3551", "10431433", generic_dsd_config },
 	{ "CSC3551", "10431463", generic_dsd_config },
-- 
2.53.0

