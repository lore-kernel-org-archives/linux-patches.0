Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874006;
	b=gj6cRGI8dmzqIEUCTbw3mizgKlPTKcogrJobpHmpD8aE9HeZpHi3GwchSRMXLp6374BB
	 AI6PP9OP6CeQUqDwvuDtO6U3SbW9EXH4goz1qJ083KRHDcxpvTtqt9mUa4dO7HiTA9eVH
	 1rd+45meOvwGySfHfPKqWOSGn4bhEfYbZ852qQfvHHI/NF6JR94EpITWh1fmJOv1dvt5e
	 LjT6aEh5/IILgLv7MRJAzdJl6pSHxvEH4aXiXXd7oGVktGTXcT4XVpCuFz6e6OhQWZgIN
	 VedOm/iuqNzVgUJa/4n8PHtr6gEbuqs1Q9T3GQaytKYGQcHdE32vZ3SDrHBC4U4yIhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=okXTwv7cBo4v1VMN0ZWDQ0q2ssEvVAv7n89TiuHpn9s=;
	b=tfFlq0n0lPIxJ+k59ev3U3fBoUaeO472tetYVBiZ/2cO24jRmWORxANziUskZR5Hbc2R
	 bxnndlQAAi5BjKRC29YS7ioRt7Ln5GhIxFpo0/lrpubbfuyYLx/OSsIccR/mLb+bmXbfx
	 IrF4kKnhYsiyxbVYqsHeOSDq5NpdJs9qYgtIvQAaIjc0KOuvBDtDLZ7vngkG5YAd5LaBL
	 i6wQb/n3nZWMRvY9KCw7wKpq4wC2dk++pJkFUxhkLvMA1x1vpziPIGgJ4BvgJ0sIcIaiV
	 +mcI22mFeYQNCLIn7yTSs1i+IYt4P5TRMWKBiYus2UmL5NuIGyxPZbj/itWWyxr2Eew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHhp13ub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E7D608DA8B;
	Mon, 21 Dec 2026 17:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHhp13ub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AD81F000DA;
	Mon, 21 Dec 2026 17:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874006;
	bh=okXTwv7cBo4v1VMN0ZWDQ0q2ssEvVAv7n89TiuHpn9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DHhp13ubpmrHItlV/YsoqJtrLBcRqGEo6Sj6z8e0ArzfSn5PPwUfzw3RJ7YXUIzMD
	 IUy1ercjkvBkpMe8HNsNDLXVZb2IQxY1k6XTfCmL84CwY0qdmENL78UcYhSwpyCBdh
	 WMTROdLIsA/GzeEADDTd2mo3lGF58r/L1pUiE1Wp4XTEeim4+/edAy2RhG79UxpqPj
	 W7iQjHN+Ndvg0G0pppILJ3++DpfG22cg56rne58aRPbCmRNI6RNNKI6CRHp4n5mTmc
	 NtedBavxB6a4O2X90QCj3LMpUgbXl9mDttxnpjpgFPp55TlNXaPE6DJ1hDo+utrkTZ
	 +Ebqxz70FZCMg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ilya Pavlukhin <i.pavluhin@ya.ru>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda: cs35l41: Add support for CLSA0102
Date: Mon, 21 Dec 2026 11:55:44 -0500
Message-ID: <20261221171316.1184659-429-sashal@kernel.org>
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

From: Ilya Pavlukhin <i.pavluhin@ya.ru>

[ Upstream commit 7cd9f9f4e1f5fdf22720e1dd13050c6de67cde9e ]

The Lenovo Yoga Slim 7 Carbon 14ACN6 (82L0) drives its bass speakers
with two CS35L41 amplifiers, described by ACPI HID CLSA0102 without a
_DSD. The node has the same layout as CLSA0100/CLSA0101: both amps in
one node, reset on GPIO index 0 and the interrupt on a GpioInt. Unlike
the Legion 7 there is no speaker ID GPIO, index 2 is the interrupt line.

The Windows driver runs the amps from an external VSPK supply
(ExternalVspkControl, boost converter disabled), so use
CS35L41_EXT_BOOST with the VSPK switch on GPIO1. With the internal
boost converter enabled the amps report "Amp short error" during
playback.

There is no _SUB in the ACPI node, so the firmware files are looked up
by the codec SSID, 17aa3856.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=215632
Assisted-by: Claude Opus 5
Signed-off-by: Ilya Pavlukhin <i.pavluhin@ya.ru>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20260920092808.17234-4-i.pavluhin@ya.ru
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I've finished checking. The series is self-contained and applies cleanly
to 7.3.6. Here is the write-up.

## Phase 1: Commit message

**1.1** Record: `ALSA: hda: cs35l41:`, verb "Add support for". It
enables a new ACPI HID (CLSA0102) for the bass-speaker amplifiers of the
Lenovo Yoga Slim 7 Carbon 14ACN6 (82L0).

**1.2** Record: tags:
- `Link:` bugzilla 215632
- `Assisted-by: Claude Opus 5`
- SoB from Ilya Pavlukhin (author) and Takashi Iwai (maintainer)
- `Link:` patch.msgid `20260920092808.17234-4`, which makes it patch 3/4
- No Reported-by, Tested-by, Fixes or Cc: stable tags.

**1.3** Record: the symptom is that on Linux only the two tweeters work
and the two bass speakers stay silent. The ACPI node has no `_DSD`, and
its layout matches CLSA0100/0101 except that index 2 is the interrupt
line, not a speaker ID GPIO. Windows runs the amps with an external VSPK
supply. With the internal boost the amps report "Amp short error". There
is no `_SUB`, so firmware lookup uses the codec SSID 17aa3856.

**1.4** Record: this is hardware enablement (a new ID plus a board
config), not a hidden bug fix. It belongs to the device-ID/quirk class.

## Phase 2: Diff

**2.1** Record: 2 files, +31/-0.
- `cs35l41_hda_i2c.c` +3: a new `strstr` branch in
  `cs35l41_hda_i2c_probe()` and an ACPI match entry.
- `cs35l41_hda_property.c` +28: a new static
  `lenovo_yoga_slim7_carbon_no_acpi()` and one table entry.

It is a surgical, driver-local change.

**2.2** Record: before the patch, CLSA0102 does not match and the probe
returns `-ENODEV`. After it, the probe binds, and
`cs35l41_add_dsd_properties()` sends HID CLSA0102 (ssid NULL, so any
SSID matches) to the new function. That function sets:
- the index from the I2C address
- the reset GPIO at index 0
- `speaker_id = -ENOENT`
- `CS35L41_EXT_BOOST`
- GPIO1 as the VSPK switch and GPIO2 as the interrupt

**2.3** Record: category (h), hardware enablement. It copies
`lenovo_legion_no_acpi()`'s CLSA0101 branch, minus the speaker-ID GPIO
lookup.

**2.4** Record: obviously correct by comparison with the existing Legion
handler. Code paths run only for HID CLSA0102, so the regression risk
for other systems is nil.

## Phase 3: Git history

**3.1** Record: the code it extends (`lenovo_legion_no_acpi`, the prop-
model table, the i2c probe matching) is present in 7.3.6
(`cs35l41_hda_property.c:416-439`, `:464-465`;
`cs35l41_hda_i2c.c:22-47`).

**3.2** Record: no Fixes: tag, which is expected for enablement.

**3.3** Record: this is patch 3/4 of a series. Mainline commits:
- 1/4 `e4f960371ffdc` ACPI: scan: Add CLSA0102 to the serial bus ignore
  list (Rafael ack)
- 2/4 `5a0f971766c27` platform/x86: serial-multi-instantiate: Add
  CLSA0102
- 3/4 `7cd9f9f4e1f5f` (this patch)
- 4/4 `2afb053cf1e92` ALSA: hda/realtek: Add quirk for Lenovo Yoga Slim
  7 Carbon 14ACN6

All four are in v7.4-rc1 and none are in HEAD. This patch does nothing
useful on its own:
- Without 1/4 and 2/4 the I2C clients for both amps are never created.
- Without 4/4 the codec never binds the amps and never clocks I2S, so
  the amps fail with `Enable(1) failed: -110`.

**3.4** Record: the author is a first-time contributor. Takashi Iwai
(maintainer) applied the series after Stefan Binding (Cirrus) confirmed
it.

**3.5** Record: prerequisites in this tree:
- `CS35l41_VSPK_SWITCH` and `CS35L41_EXT_BOOST` handling exist
  (`cs35l41_hda.c:697,1716`).
- The codec-SSID fallback for a missing `_SUB` exists
  (`cs35l41_hda.c:1489-1491`).
- For 4/4, `comp_generic_fixup` exists (`alc269.c:3292`) and
  HDA_CODEC_QUIRK is used in the local table.

## Phase 4: Mailing list

**4.1** Record: b4 dig finds only v1 (4 patches plus cover). In the
thread:
- Takashi asked for Cirrus confirmation.
- Stefan Binding replied "Looks all OK to me" and said he will send
  firmware to linux-firmware.
- Takashi then applied the series to sound for-next.
- Rafael acked 1/4 and objected only to the Assisted-by tag ("Come
  on."), not to the code.
- Nobody NAKed it or nominated it for stable.

**4.2** Record: the maintainers who reviewed it are Takashi Iwai (ALSA),
Rafael Wysocki (ACPI) and Stefan Binding (Cirrus).

**4.3** Record: the cover letter says it was tested on the 14ACN6 (BIOS
H5CN42WW) with all four speakers working. Tuned firmware
(`cs35l41-dsp1-spk-prot-17aa3856*`) is not in linux-firmware yet, so the
driver falls back to the default spk-prot firmware. I did not fetch the
bugzilla page.

**4.4** Record: all four patches are needed together (see 3.3).

**4.5** Record: no stable-list discussion found. Precedent: the similar
per-laptop CS35L41 enablement "ALSA: hda: Add Lenovo Legion 7i 16IAX7
17AA3874 quirk" went into both 6.12.y (`2e2a77d9fe9d1`) and 6.18.y
(`6b3d24620ed7a`).

## Phase 5: Code semantics

**5.1** Record: functions touched are `cs35l41_hda_i2c_probe()` and the
new `lenovo_yoga_slim7_carbon_no_acpi()`. The latter is reached through
`cs35l41_add_dsd_properties()` (`property.c:576-590`).

**5.2–5.4** Record: called during I2C probe of the amp clients. That
happens at boot on this laptop only.

**5.5** Record: the pattern is the same as CLSA0100/0101 at every layer
(scan.c, SMI, cs35l41, realtek).

## Phase 6: Local tree

**6.1** Record: the tree is v7.3.6. The driver and all surrounding
infrastructure exist here. CLSA0102 is absent from every layer.

**6.2** Record: all four series patches pass `git apply --check` on
7.3.6. 1/4 to 3/4 apply exactly; 4/4 applies with line offsets only.

**6.3** Record: no earlier CLSA0102 support exists, and no other table
entry for SSID 0x3856 exists in `alc269.c`.

## Phase 7: Subsystem

**7.1** Record: ALSA HDA side-codec driver. Peripheral criticality: one
laptop model.

**7.2** Record: actively maintained. Per-model CS35L41 entries are
routinely backported.

## Phase 8: Impact and risk

**8.1** Record: affects owners of the Yoga Slim 7 Carbon 14ACN6, a 2021
Ryzen 5000 laptop. The bugzilla report dates from 2022.

**8.2** Record: no trigger is involved. On every boot of that laptop,
half the speakers don't work.

**8.3** Record: failure mode is non-working hardware (bass speakers
silent). Severity: medium for the affected users. No crash.

**8.4** Record: benefit is moderate for a real user population. Risk is
very low: the code only matches HID CLSA0102, and the realtek quirk only
matches codec SSID 17aa:3856.

## Phase 9: Synthesis

**9.1** Evidence:
- **For:**
  - device-ID/quirk-class enablement for existing drivers
  - tiny and isolated, cannot affect other machines
  - tested on the hardware and confirmed by the Cirrus maintainer
  - the whole series applies cleanly to 7.3.6
  - same-type precedent shipped in 6.12.y and 6.18.y
- **Against:**
  - useless without its three siblings
  - adds a new (small) board-config function, not just a table line
  - tuned firmware not yet in linux-firmware (default firmware fallback
    works)

**9.2** Stable rules checklist:
1. Obviously correct and tested: PASS (hardware-tested, Cirrus OK,
   mirrors the CLSA0101 path)
2. Fixes a real bug that affects users: PASS (silent bass speakers,
   bugzilla 215632)
3. Important issue: FAIL on its own (no crash or corruption), but
   covered by the hardware-enablement exception
4. Small and contained: PASS (+31 lines; series is +61)
5. No new features or APIs: PASS (new HID for an existing driver, no
   user API)
6. Applies to the local tree: PASS (all four apply)

**9.3** Exception category: new device ID plus hardware quirk for an
existing driver.

**9.4** Decision: backport as part of the full 4-patch series. 1/4
(`e4f960371ffdc`), 2/4 (`5a0f971766c27`) and 4/4 (`2afb053cf1e92`) must
go with it. Taking this patch alone would add a match that never
produces working audio.

## Verification

- [Phase 1] Read the full commit message. It is patch -4 of msgid
  `20260920092808.17234`, with no Reported-by or Tested-by.
- [Phase 2] Read the diff: +3 lines in i2c.c, +28 in property.c, all
  keyed on "CLSA0102".
- [Phase 3] `git log --grep CLSA0102 origin/master`: found the 4-commit
  series. `merge-base --is-ancestor`: all four are in v7.4-rc1 and none
  are in HEAD.
- [Phase 3] grep in 7.3.6: CLSA0100/0101 exist in scan.c:1765, serial-
  multi-instantiate.c:427 and the cs35l41 files. CLSA0102 is absent
  everywhere.
- [Phase 3] `cs35l41_hda.c:1489-1491`: the codec-SSID fallback for a
  missing `_SUB` is present. `CS35l41_VSPK_SWITCH` and EXT_BOOST
  handling are present.
- [Phase 4] `b4 dig -a`: only v1 exists. I saved the thread mbox and
  read the cover letter, Rafael's ack, Takashi's request, Stefan
  Binding's OK, and Takashi's "applied to for-next".
- [Phase 4] Precedent: `git log stable/linux-6.12.y` and
  `stable/linux-6.18.y` contain the Legion 7i 17AA3874 quirk backport.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` succeeds for all
  four series patches; 4/4 needs only offsets.
- [Phase 6] grep `alc269.c` for 0x3856: no existing entry, so no
  collision.
- UNVERIFIED: I did not open the bugzilla 215632 page, so I can't say
  how many users are affected.
- UNVERIFIED: no build or boot test of the series on 7.3.6.

This is per-laptop hardware enablement in the device-ID/quirk class,
with no effect on other systems. It is worth taking for 7.3.y only
together with the other three CLSA0102 patches.

**YES**

 .../hda/codecs/side-codecs/cs35l41_hda_i2c.c  |  3 ++
 .../codecs/side-codecs/cs35l41_hda_property.c | 28 +++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda_i2c.c b/sound/hda/codecs/side-codecs/cs35l41_hda_i2c.c
index fdf406e92fca4..59b82238f2b8b 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda_i2c.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda_i2c.c
@@ -23,6 +23,8 @@ static int cs35l41_hda_i2c_probe(struct i2c_client *clt)
 		device_name = "CLSA0100";
 	else if (strstr(dev_name(&clt->dev), "CLSA0101"))
 		device_name = "CLSA0101";
+	else if (strstr(dev_name(&clt->dev), "CLSA0102"))
+		device_name = "CLSA0102";
 	else if (strstr(dev_name(&clt->dev), "CSC3551"))
 		device_name = "CSC3551";
 	else
@@ -45,6 +47,7 @@ static const struct i2c_device_id cs35l41_hda_i2c_id[] = {
 static const struct acpi_device_id cs35l41_acpi_hda_match[] = {
 	{"CLSA0100", 0 },
 	{"CLSA0101", 0 },
+	{"CLSA0102", 0 },
 	{"CSC3551", 0 },
 	{}
 };
diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
index 416d7bf3e289c..c4f2bbed07480 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
@@ -439,6 +439,33 @@ static int lenovo_legion_no_acpi(struct cs35l41_hda *cs35l41, struct device *phy
 	return 0;
 }
 
+/*
+ * Device CLSA0102 (Lenovo Yoga Slim 7 Carbon 14ACN6) has the same ACPI layout as CLSA010(0/1):
+ * no _DSD, both amps in one node, reset on GPIO index 0. It has no speaker ID GPIO, the
+ * interrupt GPIO sits at index 2. The speakers use an external VSPK supply switched by GPIO1
+ * (the Windows driver sets ExternalVspkControl and keeps the boost converter off).
+ */
+static int lenovo_yoga_slim7_carbon_no_acpi(struct cs35l41_hda *cs35l41, struct device *physdev,
+					    int id, const char *hid)
+{
+	struct cs35l41_hw_cfg *hw_cfg = &cs35l41->hw_cfg;
+
+	/* check I2C address to assign the index */
+	cs35l41->index = id == 0x40 ? 0 : 1;
+	cs35l41->channel_index = 0;
+	cs35l41->reset_gpio = gpiod_get_index(physdev, NULL, 0, GPIOD_OUT_HIGH);
+	cs35l41->speaker_id = -ENOENT;
+	hw_cfg->spk_pos = cs35l41->index;
+	hw_cfg->bst_type = CS35L41_EXT_BOOST;
+	hw_cfg->gpio1.func = CS35l41_VSPK_SWITCH;
+	hw_cfg->gpio1.valid = true;
+	hw_cfg->gpio2.func = CS35L41_INTERRUPT;
+	hw_cfg->gpio2.valid = true;
+	hw_cfg->valid = true;
+
+	return 0;
+}
+
 static int missing_speaker_id_gpio2(struct cs35l41_hda *cs35l41, struct device *physdev, int id,
 				    const char *hid)
 {
@@ -463,6 +490,7 @@ struct cs35l41_prop_model {
 static const struct cs35l41_prop_model cs35l41_prop_model_table[] = {
 	{ "CLSA0100", NULL, lenovo_legion_no_acpi },
 	{ "CLSA0101", NULL, lenovo_legion_no_acpi },
+	{ "CLSA0102", NULL, lenovo_yoga_slim7_carbon_no_acpi },
 	{ "CSC3551", "10251826", generic_dsd_config },
 	{ "CSC3551", "1025182C", generic_dsd_config },
 	{ "CSC3551", "10251844", generic_dsd_config },
-- 
2.53.0

