Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874357;
	b=HV5EYbVonIwqJNuJeIECxjIvkrGdSxNXAmF0hiSRGxLEaHV6NK1GXNh054dlkCVoHNJW
	 Ejt1huUwEu0jxK3VTpJOfnL4HTxmpCNowNcqeQO97mtCNLAqsK1SBHEbrrYbu5mK1trQk
	 cBQmCKD3/GR9co/H1mJuXaJahsXv6pJK7CWJT7cjYuvnHvbu2SuRHqig0tQH+kAlXLpBX
	 5wPspDnX0ziRlBkyZEmVV+azaz8fffxQeoOfaGBdSzDuK9xRnFHbIhwfMCMktPpXqXDdo
	 VE0RwWREXJiXLuWQ5feeNbNqkxHP/osVqiRhClYwXCV3rKj5T3lAqBAYc6kz+FvH5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ib5Zq4tszHLdi4g4Y5cdZkguM0z8P20TZLrTDnLWBnk=;
	b=Edvw4gZn4XX+arqxEvMb4TWvSLPkm7n2bVOEzq6YtQkWwin2xn8Y1qytTydjlugF/092
	 zYYDJuZHPXgun+4XRUGYSZYMRb0jQqM+wSIqZ/BIicTOK0V21LrClOscoCJ0PoGd82bcj
	 QurJh1VrB+Yip3cHLNHKQ1X/C8L0j2NcvKDnT6ZgS46HGM+Dxz1eFVlLqkaLCqGzwA0/5
	 UKhg7pXgI8quUVBbMq9Z2aZqrWZlDJ2sCVJK8n1RjpimAs94QkncVw9u0PrQF7DGpBozH
	 d+1WyWjfCuL75vg9bktjX5ypxHiJEk5i8QtdJZdwrCD0ayJh+Dcidouw7W8YNRls+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5KqJNBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD770610CD57;
	Mon, 21 Dec 2026 17:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5KqJNBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D171F000DB;
	Mon, 21 Dec 2026 17:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874357;
	bh=Ib5Zq4tszHLdi4g4Y5cdZkguM0z8P20TZLrTDnLWBnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j5KqJNBKoN+S43c6UVKvtViURHLTUH5XvtdzI02x4zq4fQiJYc1OR+u8S0duFIY5s
	 DhvuB8MBrwHHR5HBx8OxYRTIZSETAwJHWyDy1bl///cuYoFADL+JP3S+Uw94tJlhhe
	 nnF2m2vmoYQ2aORBxlSdPnJeiCd2yAu6UHO5L/XX1KUlundZszdRVuAaF1Rpf3m8dj
	 zwmiMhKwx/GkEEIge4p5NGlAzcp4AC70COsDnkwuOE+u4v3CWzQE3F8HC2a6dLaih8
	 LRWNNF32G6cLBCkWXM77+NGMpO2rq0NOLpf/Sa8Cdyt9Bdik/L5vhJV6pgtLsW/j4N
	 Lm+PFI7G8krLQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ilya Pavlukhin <i.pavluhin@ya.ru>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] platform/x86: serial-multi-instantiate: Add CLSA0102
Date: Mon, 21 Dec 2026 11:58:53 -0500
Message-ID: <20261221171316.1184659-618-sashal@kernel.org>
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

[ Upstream commit 5a0f971766c276f4efbafbc5d6d9b2f60181d08e ]

Instantiate both CS35L41 amplifiers of the CLSA0102 node found on the
Lenovo Yoga Slim 7 Carbon 14ACN6 (82L0), the same way as for CLSA0100
and CLSA0101.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=215632
Assisted-by: Claude Opus 5
Signed-off-by: Ilya Pavlukhin <i.pavluhin@ya.ru>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20260920092808.17234-3-i.pavluhin@ya.ru
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Verdict for 7.3.6: **YES**, as long as the three sibling patches are
taken with it. On its own this commit does nothing.

The patch adds one ACPI ID (`CLSA0102`) to serial-multi-instantiate. It
is patch 2 of a 4-patch series that makes the bass speakers work on the
Lenovo Yoga Slim 7 Carbon 14ACN6 (82L0). Today only the two tweeters
play on that laptop (bugzilla 215632, open since 2022). It is the
standard device-ID exception: a new ID for an existing driver, matching
the `CLSA0100` and `CLSA0101` entries already there.

**The series (all upstream, applied together by Takashi Iwai):**

| # | Upstream | Change | Applies to 7.3.6 |
|---|---|---|---|
| 1 | e4f960371ffdc | ACPI: scan: add `CLSA0102` to the serial bus
ignore list (+1) | clean |
| 2 | 5a0f971766c27 | **this commit** (+1) | clean |
| 3 | 7cd9f9f4e1f5f | ALSA: hda: cs35l41: add support for `CLSA0102`
(+31) | clean |
| 4 | 2afb053cf1e92 | ALSA: hda/realtek: codec quirk for the 14ACN6
(+28) | clean, offsets only |

---

## Phase 1: Commit message
- **1.1** Subsystem is `platform/x86: serial-multi-instantiate`. The
  action is "Add": a new ACPI HID so both CS35L41 amps on this laptop
  get created.
- **1.2** Tags: Link to bugzilla 215632, `Assisted-by: Claude Opus 5`,
  SoB from the author (Ilya Pavlukhin), SoB from Takashi Iwai (sound
  maintainer, who took the series), patch.msgid Link (`-3` = patch 2/4).
  No Fixes:, Reported-by: or Tested-by: tags. The cover letter says the
  author tested all four speakers on the hardware.
- **1.3** The ACPI node `CLSA0102` describes two CS35L41 amps (I2C 0x40
  and 0x41) in one node, like the Legion 7's `CLSA0100`/`CLSA0101`.
  Without this, the bass speakers stay silent.
- **1.4** Not a hidden bug fix. This is hardware enablement through a
  device ID.

## Phase 2: Diff
- **2.1** One file, one line added, in the `smi_acpi_ids[]` table.
  Surgical.
- **2.2** Before: no platform device with this HID binds to SMI. After:
  SMI binds and creates `cs35l41-hda` I2C clients through the existing
  `cs35l41_hda` node (`IRQ_RESOURCE_AUTO`, `SMI_AUTO_DETECT`).
- **2.3** Category (h), device ID addition.
- **2.4** Obviously correct. It reuses the node already used by
  `CSC3551`, `CLSA0100` and `CLSA0101`, and only touches machines with
  this HID. The comment above the table says new IDs must also be added
  to `ignore_serial_bus_ids` in `drivers/acpi/scan.c`, which is patch
  1/4.

## Phase 3: Git history
- **3.1** `git blame`: `CLSA0100` came in with d9c01c530cc5e3 (2022-01)
  and `CLSA0101` with 88392a0dd0ab26 (2022-07). The table and the
  `cs35l41_hda` node are long-standing and present here.
- **3.2** No Fixes: tag. It is an ID addition.
- **3.3** It belongs to the 4-patch series above. Alone it is a no-op:
  - Without patch 1, ACPI lets the I2C core enumerate the node directly,
    so no platform device exists for SMI to match.
  - Without patch 3, `cs35l41_hda_i2c_probe()` doesn't recognise the
    name and returns `-ENODEV`.
  - Without patch 4, the amps get no I2S clock, and the series commit
    reports `Enable(1) failed: -110`.

  None of these partial states can crash anything.
- **3.4** The author is an outside contributor and these four are their
  only commits here. The series was approved by Stefan Binding (Cirrus
  Logic) and Rafael Wysocki (ACPI), and applied by Takashi Iwai.
- **3.5** Every symbol the series uses exists in 7.3.6:
  `HDA_CODEC_QUIRK`, `comp_generic_fixup()`,
  `snd_hda_override_conn_list()`, `CS35L41_EXT_BOOST`, and
  `CS35l41_VSPK_SWITCH`/`CS35L41_INTERRUPT` (`cs35l41_hda.h:50`). All
  four patches pass `git apply --check` on 7.3.6.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` found a single revision (v1 4/4, 2026-09-20).
  Thread `20260920092808.17234-1-i.pavluhin@ya.ru`, 9 messages.
- **4.2** Rafael acked patch 1/4 and objected only to the `Assisted-by:`
  tag ("Come on."). Takashi asked for Cirrus confirmation. Stefan
  Binding replied "Looks all OK to me" and said he would send the
  firmware to linux-firmware. Takashi then applied all four. No NAKs.
- **4.3** Bugzilla 215632, "No woofers Yoga Slim 7 Carbon Gen 6 (14"
  AMD) - 14ACN6": status NEW since 2022-02-22, 15 people on Cc, 54
  comments, 8 of them about this model.
- **4.4** All four patches are needed together (see 3.3).
- **4.5** No stable discussion in the thread. Nobody asked for stable
  and nobody objected to it.

## Phase 5: Code semantics
- **5.1–5.3** No function changes. The table feeds `smi_probe()` through
  `acpi_match_table`, which creates the I2C clients that the
  `cs35l41-hda` driver binds to.
- **5.4** Reached during ACPI enumeration at boot, and only on machines
  whose firmware has `CLSA0102`.
- **5.5** Same pattern as the `CLSA0100`/`CLSA0101` entries in all four
  files.

## Phase 6: This tree
- **6.1** The tree is v7.3.6. The file, the `cs35l41_hda` node and the
  neighbouring CLSA entries are all present. `CLSA0102` is absent from
  all four files.
- **6.2** All four series patches apply cleanly here, patch 4 with line
  offsets only.
- **6.3** No earlier support for `CLSA0102` exists in this tree.

## Phase 7: Subsystem
- **7.1** `drivers/platform/x86` glue for HDA side codecs. Peripheral:
  it only matters for one laptop model.
- **7.2** The file is mature and changes rarely, mostly ID additions.

## Phase 8: Impact and risk
- **8.1** Only owners of the Lenovo Yoga Slim 7 Carbon 14ACN6 (82L0).
- **8.2** Applies at every boot on that machine. It doesn't make
  anything reachable from userspace.
- **8.3** Without the series, two of the four speakers are silent. That
  is broken hardware support, MEDIUM severity, and a long-standing user
  complaint.
- **8.4** High benefit for affected users. Very low risk: the change
  does nothing on any other machine.

## Phase 9: Synthesis
**For:**
- It is a device-ID addition to an existing driver.
- It is part of a small (61-line) hardware enablement series, tested on
  the hardware, approved by Cirrus, acked by Rafael for the ACPI part,
  and applied by the sound maintainer.
- The bug has been open since 2022 with many affected users.
- The whole series applies cleanly to 7.3.6.

**Against:**
- It does nothing without patches 1, 3 and 4.
- The model-specific DSP tuning firmware wasn't in linux-firmware when
  the series was posted. The driver falls back to the default spk-prot
  firmware, and Cirrus said they would upstream the tuning.

**Unresolved:**
- I didn't check whether the 17aa3856 firmware has since landed in
  linux-firmware.

**Stable rules:**
1. Obviously correct and tested: PASS
2. Real bug for users: PASS (silent bass speakers)
3. Important: PASS under the device-ID/quirk exception
4. Small: PASS (1 line; 61 for the series)
5. No new feature or API: PASS (ID addition)
6. Applies here: PASS, with the three siblings

**Exception category:** new device ID for an existing driver.

**Decision:** YES, as part of the full series. Queue patches 1/4, 3/4
and 4/4 with it. Taken alone it changes nothing.

### Verification
- [Phase 1] Read the full commit messages of all four series commits
  from `git show`.
- [Phase 2] Diff is +1 line in `smi_acpi_ids[]`; confirmed the
  `cs35l41_hda` smi_node at line 351.
- [Phase 3] `git blame`: `CLSA0100` from d9c01c530cc5e3 (2022-01),
  `CLSA0101` from 88392a0dd0ab26 (2022-07).
- [Phase 3] `git log --author=Pavlukhin` found the series:
  e4f960371ffdc, 5a0f971766c27, 7cd9f9f4e1f5f, 2afb053cf1e92. `git
  describe --contains` gives `next-20260930`.
- [Phase 3] `cs35l41_hda_i2c_probe()` returns `-ENODEV` for names it
  doesn't know, so the commit alone is harmless.
- [Phase 3] Confirmed in-tree: `HDA_CODEC_QUIRK` (`hda_local.h:315`),
  `comp_generic_fixup` (`alc269.c:3292`), `snd_hda_override_conn_list`,
  `CS35L41_EXT_BOOST`, `CS35l41_VSPK_SWITCH`/`CS35L41_INTERRUPT`
  (`cs35l41_hda.h:50-51`).
- [Phase 4] `b4 dig -a`: single v1 series. `b4 mbox`: 9 messages; Rafael
  acked 1/4, Stefan Binding (Cirrus) approved, Takashi applied all four;
  no NAKs and no stable discussion.
- [Phase 4] Bugzilla REST API: bug 215632 is NEW since 2022-02-22, 15 on
  Cc, 54 comments.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` passes
  for all four series patches.
- UNVERIFIED: whether the 17aa3856 tuning firmware is in linux-firmware
  yet. It doesn't affect the decision, since the driver falls back to
  the default firmware.

**YES**

 drivers/platform/x86/serial-multi-instantiate.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/serial-multi-instantiate.c b/drivers/platform/x86/serial-multi-instantiate.c
index 3e89fcdd45f78..d535025a3f733 100644
--- a/drivers/platform/x86/serial-multi-instantiate.c
+++ b/drivers/platform/x86/serial-multi-instantiate.c
@@ -426,6 +426,7 @@ static const struct acpi_device_id smi_acpi_ids[] = {
 	/* Non-conforming _HID for Cirrus Logic already released */
 	{ "CLSA0100", (unsigned long)&cs35l41_hda },
 	{ "CLSA0101", (unsigned long)&cs35l41_hda },
+	{ "CLSA0102", (unsigned long)&cs35l41_hda },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, smi_acpi_ids);
-- 
2.53.0

