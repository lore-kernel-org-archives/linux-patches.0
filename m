Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873486;
	b=pIMGld8ZJNSrrszQH7v1RyqsHc626ePX1lFFM2RuP+xz5Yi1zXtcxtduigwvBZYHPQ6C
	 hbpsTq9DuvrejpoZrkhfiwrG/3g4dRLZB2WpQhjN/IsYpjxzTGn9/tsfwZqc978zQlixa
	 FkXvfCZJHrSEPHbo9IXUtl7qRaBzzDIE5gdjksOpkro7UoyizlVHsFjUleIhJ4pZxZdEa
	 UAW6iV2MtkxzGpSbiBNh1A+zqZWAWPBQztPu31b5MMAkbrLh5M4wDxeF+SzAEn3CwMzO2
	 p8ErYZ6v2yNzdU70xxv9hlB3GNlQbZpVebNUQ4CVSdQTKHdbSNyhKIQAi+i2NJ9MdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873486;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=YblKS+o6ODU/JIZ6XSb7S+ePtBhFEksqxvHiJQYvgao=;
	b=at2MWAP7+bfChdFoPGBLoLSfXPP2txHCCb0C+T8hHDFiZIeSMjylo9WLuWYZRgoBEyGX
	 d/3eaTFbiTF77z0JChCWb9g6XMvZvgcTU5kH35/KsCuAEkjmfux16ZSqLMz9sX0HFB7er
	 CYeOmuAXpBMDyVDCVa2z3OQdbybevrT3k4W04BLIkNwG4jf6iHBccH/kmw7etM2WVC7df
	 kBqRGuRvbsy9JJB0rrg4Q5hkG5BLTker89PuLnHEQ5rjbVpFRDBh7kqXySbC+NUWA2APp
	 Xa/CWjjJAG8ZLMOx9hGy7zVS4lo1UOQv/dRkwYuWVb8/1+rmiN1fEIwR0ZY9my8rHwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Stpe8wCm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F9A60726FE;
	Mon, 21 Dec 2026 17:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Stpe8wCm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDF11F000DB;
	Mon, 21 Dec 2026 17:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873486;
	bh=YblKS+o6ODU/JIZ6XSb7S+ePtBhFEksqxvHiJQYvgao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Stpe8wCmnabHoXwRMVatL98Weefd6yJC2Jhh9GPDRjeYikWW2vxoMASAPLW6E73/t
	 2bbt8kJdHhL0BJUxaDc8HTL1b1qprNUXzi7tl7Yvc6/E2nrp7kxMAwlbyHhYr4Z+ee
	 JGCIEih0/5+rlOG25LF5tkWwlkuDvXIcOxuZwzAtf+cvHsjaUImzkckLTKgp4+pptx
	 DIDg+f65YkhTIC+SDdIantl/146gjmUDwYMf9H9RF0C+1JHBdU2eQzEgN6aLCCl+NG
	 NPUapIz5FrK5yB46KMdcfCSHiSHPCLzTT3Dtm/os1eOK+HukAlcjm908uux6K4u1kL
	 LW22SemPj9DEg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Daniel Salmun <salmundani@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] platform/x86: thinkpad_acpi: Fix fan speed reporting on ThinkPad L440
Date: Mon, 21 Dec 2026 11:51:10 -0500
Message-ID: <20261221171316.1184659-155-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Daniel Salmun <salmundani@gmail.com>

[ Upstream commit ee9d80d1cc4a7d76b5bdfab2494a512fca31447e ]

The L440 (BIOS J4ET93WW) reports its fan as stopped: /proc/acpi/ibm/fan
shows "status: disabled" and "speed: 0", and hwmon fan1_input is 0 under
any load. EC registers 0x2F and 0x84/0x85 always read 0 on this model.

The EC uses the 0x93/0x95 layout handled by TPACPI_FAN_NS. 0x93 reads 4
(FAN_NS_CTRL_STATUS) and 0x95 goes from 255 at idle to about 111 at full
speed. The DSDT has no fan methods.

Add the J4 BIOS family to fan_quirk_table. The fan then reads about
1900 RPM at idle and 2900 RPM under load. The L540 shares the J4 BIOS
and the same EC firmware, so it is covered by the same entry.

Tested on a ThinkPad L440 20ASS20200 with BIOS J4ET93WW and EC J4HT30WW.

Link: https://github.com/lm-sensors/lm-sensors/issues/510
Signed-off-by: Daniel Salmun <salmundani@gmail.com>
Link: https://patch.msgid.link/20260915021154.23252-1-salmundani@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Verdict: YES for 7.3.y. This is a one-line hardware quirk: it adds the
J4 BIOS family (L440/L540) to the fan quirk table and uses a code path
that already exists. The same kind of quirk for the Edge E330 was
already backported to older stable trees.

## Phase 1: Commit message

- **1.1 Subject:** `platform/x86: thinkpad_acpi:`, verb "Fix". The
  intent is to make the driver read the fan speed correctly on the
  ThinkPad L440.
- **1.2 Tags:**
  - Link to lm-sensors GitHub issue #510 (the user report).
  - Link to the patch on lore.
  - Reviewed-by and Signed-off-by from Ilpo Järvinen, the pdx86
    maintainer.
  - No Fixes:, Cc: stable, Reported-by: or Tested-by: tags. The author
    tested it on real hardware, as the body says.
- **1.3 Body:**
  - **Symptom:** `/proc/acpi/ibm/fan` shows "status: disabled, speed:
    0", and hwmon `fan1_input` reads 0 under any load.
  - **Cause:** the EC uses the non-standard 0x93/0x95 register layout.
    The legacy registers 0x2F and 0x84/0x85 always read 0.
  - **Testing:** done on an L440 with BIOS J4ET93WW and EC J4HT30WW.
    Afterwards the fan reads about 1900 RPM at idle and 2900 RPM under
    load.
- **1.4 Hidden fix?** Not hidden. It is openly a hardware quirk that
  fixes wrong reporting.

## Phase 2: Diff

- **2.1** One file, +1 line, in `fan_quirk_table[]` (`__initconst`).
- **2.2**
  - **Before:** on J4 BIOS machines, `fan_init()` picks
    `TPACPI_FAN_RD_TPEC` and reads 0x2F and 0x84/0x85, which return 0.
  - **After:** `TPACPI_FAN_NS` is set, so `fan_with_ns_addr = 1`,
    `fan_ctrl_status_undef = 1`, and the access mode is
    `TPACPI_FAN_RD_TPEC_NS`. The speed comes from register 0x95 as
    `FAN_RPM_CAL_CONST / lo`.
- **2.3** Category (h): a hardware quirk table entry.
- **2.4** Obviously correct. It reuses a mode that about 10 other models
  already use. It only affects machines whose BIOS ID starts with "J4".

## Phase 3: Git history

- **3.1** The table context comes from 8d840dad456f8 (the Edge E330
  quirk, in 7.3). The `TPACPI_FAN_NS` mechanism is long-standing and
  present in this tree.
- **3.2** No Fixes: tag. The problem is missing hardware support, not a
  regression.
- **3.3** Upstream there is a later revert, 8667bd30fd033, of the X9-14
  Gen 1 entry. That entry was never in 7.3.y. Its line appears in the
  upstream patch context, which is why the patch needs fuzz here. No
  follow-up fix or revert of the L440 entry exists in origin/master.
- **3.4** The author is a first-time contributor. The patch was reviewed
  and applied by the subsystem maintainer.
- **3.5** No dependencies. The patch is standalone.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` finds v1 and v2 (both 2026-09-14). The applied
  version is v2, which only adds the L540 note. The v2 notes say the RPM
  constant was not checked against a tachometer, and that manual fan
  control was left out on purpose.
- **4.2** Ilpo applied it (b4-ty, 2026-09-18). There were no objections
  or NAKs.
- **4.3** The report is lm-sensors GitHub issue #510. I did not fetch
  it.
- **4.4** It is a single patch, not part of a series.
- **4.5** The sibling E330 quirk (8d840dad456f8) shipped in stable
  6.18.61 and 6.12.117, per `~/stable-queue/releases`.

## Phase 5: Code semantics

- **5.1–5.3** Only data changes. The table is used by
  `tpacpi_check_quirks()` in `fan_init()`. The NS mode changes
  `fan_get_status()`, `fan_get_speed()` and `fan2_get_speed()`. In NS
  mode, `fan2_get_speed()` returns -EIO unless bit 2 of 0x96 is set.
- **5.4** Runs once at module init on J4 BIOS ThinkPads. The fixed
  readings are used by hwmon and `/proc/acpi/ibm/fan`, which tools like
  lm-sensors and fan daemons read.
- **5.5** It follows the same pattern as the E330/H3 entry and the other
  NS entries.

## Phase 6: This tree

- **6.1** The tree is v7.3.6. The file, `fan_quirk_table`, and all of
  the `TPACPI_FAN_NS` code are present. Register offsets 0x93/0x95 are
  confirmed at lines 7917–7919.
- **6.2** `git apply --check` fails only because the X9-14 context line
  is missing here. `patch --dry-run` applies it with fuzz 2, and `git
  apply -C1` succeeds. The new line lands right after the E330 entry. It
  is a trivial context fixup.
- **6.3** No other fix for the L440 exists in this tree.

## Phase 7: Subsystem

- **7.1** `thinkpad_acpi`, a platform driver. Peripheral, but widely
  used on ThinkPads.
- **7.2** Active subsystem, with frequent quirk additions.

## Phase 8: Impact and risk

- **8.1** Only L440/L540 owners (BIOS prefix J4).
- **8.2** Happens on every boot on those machines: the fan always
  reports 0 RPM and "disabled".
- **8.3** Wrong monitoring data. Fan daemons and monitoring tools see a
  dead fan. Severity is MEDIUM.
- **8.4** Benefit is moderate for the affected users. Risk is very low:
  one table entry, a mode already proven on other models, and no effect
  on other machines unless some other model also had a J4 BIOS prefix. I
  know of none, and the commit says the L540 uses the same J4 BIOS and
  EC firmware.

## Phase 9: Synthesis

- **For:**
  - Fits the hardware quirk exception exactly.
  - One line, reviewed by the maintainer, tested on hardware.
  - The E330 sibling quirk was taken into older stable trees.
  - No follow-up fixes or reverts upstream.
- **Against:** it needs a small context fuzz, and the bug is wrong
  reporting, not a crash.
- **Stable rules checklist:**
  1. Obviously correct and tested: PASS
  2. Fixes a real user-visible bug: PASS
  3. Important issue: PASS under the quirk exception
  4. Small and contained: PASS (+1 line)
  5. No new features or APIs: PASS
  6. Applies to this tree: PASS with fuzz
- **Exception category:** hardware quirk.

## Verification

- [Phase 1] Read ee9d80d1cc4a7 in origin/master: tags as listed, +1
  line.
- [Phase 2] Read `fan_init()`, `fan_get_speed()`, `fan2_get_speed()` and
  `TPACPI_Q_LNV` in the local tree to confirm what NS mode does.
- [Phase 3] Blamed the E330 context line to 8d840dad456f8 (in v7.3).
  Read revert 8667bd30fd033 (X9-14 entry, absent here). Found no L440
  follow-ups after ee9d80d1cc4a7.
- [Phase 4] `b4 dig -a`: v1 and v2, v2 applied. Read the v2 notes and
  Ilpo's applied reply; no objections.
- [Phase 4] `~/stable-queue/releases`: the E330 quirk is in 6.18.61 and
  6.12.117.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` fails on
  context; `patch --dry-run` applies with fuzz 2; `git apply -C1`
  succeeds.
- UNVERIFIED: no other ThinkPad uses a J4-prefixed BIOS (based on the
  commit's claim plus my own knowledge). I did not read lm-sensors issue
  #510.

**YES**

 drivers/platform/x86/lenovo/thinkpad_acpi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 1661f070c5718..c7c905e658660 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -8846,6 +8846,7 @@ static const struct tpacpi_quirk fan_quirk_table[] __initconst = {
 	TPACPI_Q_LNV3('R', '1', 'D', TPACPI_FAN_NS),	/* 11e Gen5 GL-R */
 	TPACPI_Q_LNV3('R', '0', 'V', TPACPI_FAN_NS),	/* 11e Gen5 KL-Y */
 	TPACPI_Q_LNV('H', '3', TPACPI_FAN_NS),		/* Edge E330 */
+	TPACPI_Q_LNV('J', '4', TPACPI_FAN_NS),		/* L440 / L540 */
 	TPACPI_Q_LNV3('N', '1', 'O', TPACPI_FAN_NOFAN),	/* X1 Tablet (2nd gen) */
 	TPACPI_Q_LNV3('R', '0', 'Q', TPACPI_FAN_DECRPM),/* L480 */
 	TPACPI_Q_LNV('8', 'F', TPACPI_FAN_TPR),		/* ThinkPad x120e */
-- 
2.53.0

