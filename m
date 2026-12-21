Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873650;
	b=q54hZn0+4bAse00YS2lUJJdAcUymSLlr54HycVgd35ASTMpvzY1ZsAR2BfkS14bsB3O4
	 RPt0jyj7b0WyDfirdFaMXNkuacI53Jj4/TdVpdv7jBfuMNHe0SAwRV0xzRwRhs8gu750B
	 StZWVfcV9RMHPmlClarDMfDgQGKPpSLYM0jOOridKZBN3wHF1KUyTYD/cWW6KEbbJpD9E
	 Aq0wK2hCdOGfdzZORalh5ttMBqc0Jj6rNqOrvHrWEK8MKD3K9ZyVC0IhDozRTwe8EbBd7
	 fTMYRBjNRJpxuBjHtZYn1Wvo9JkVLNTq6KnmP8DOhx1p0Da5As1SGuXiMMRCf5wtAEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=wfzaX7XTLIBktNCYFLIACQW9s94FTLHCyg+XMjHskMk=;
	b=zBHM70X0bzQNRhAGAqTGJ5S/+OFFfUhLSJsw8xTKX0eUn4pK+WkL0xxnM15Sm3Q8hor9
	 Vh0mH1SC71jMndD6YiE+vqxmBj+EGGNxo6Qy2KXAUNz7fqynvXgOjJlg/bKwV2uCdycBo
	 mXqx9EqbOGoQ/4PNUdNFopMnNhkl0S5gqNbm2Ix8CBHFZP9z9vRHoEOXBilCaSZDK7Y/G
	 lxu+PApYRgEVRt/DDy8owva02jSBz/E7BIc5I8dmf52K7P5Bn73YqKP+Sv/tCgSIRcj7Z
	 Xg0OD3PDrrMJeunezrKfOZuh4jceNyu+jGc6fxoQlcb4PoeE0GPD9b5lX296PdoU4Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrGmn0FR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24642607B8E8;
	Mon, 21 Dec 2026 17:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrGmn0FR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6A021F000DB;
	Mon, 21 Dec 2026 17:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873650;
	bh=wfzaX7XTLIBktNCYFLIACQW9s94FTLHCyg+XMjHskMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NrGmn0FRHc+HBnJKfQX8b8rS7hkwYdN3MGZQ9eTzgRT0u7sPDci5KyfDrCk4u3Jv8
	 6Q8DeYjXItfgQunc0SdXmnj/xbQbuF97hJG7ys+rgHvB5gtmtoqATGiAzmCHiZ8Zqy
	 SfJmaqTpr0QRJk4k7glijfDEI9ToxfRmYEHV56uhuIrmiD7pPgEUUTJS+coH537t6D
	 0n9LMo6kE40ogANU0vuYJP/bVmm3/YrQM9KMyHT4o1ZHexVJAYCjMu4i0gNWt84jeC
	 49RQZEWL+hwnGmclGSvY6sUbc80HB2uQcPqi60w+HVY2aH7CDO61uczZ2zLD8nXjz9
	 Q1SaZak2WMuUg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yo-Jung <yo-jung@canonical.com>,
	Saranya Gopal <saranya.gopal@intel.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jdelvare@suse.com,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] i2c: i801: Gate SPD instantiation on SPD Write Disable bit
Date: Mon, 21 Dec 2026 11:52:41 -0500
Message-ID: <20261221171316.1184659-246-sashal@kernel.org>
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

From: Yo-Jung <yo-jung@canonical.com>

[ Upstream commit bf31dd72f0d50d5acc71d7777b5dae6c51b3ba17 ]

When DDR5 memory modules are present, probing the spd5118 hub requires
page-selection write transactions. If the BIOS has set the SPD Write
Disable (SPD_WD) bit in SMBHSTCFG, the transaction fails and wedges the
controller into an unrecoverable "SMBus is busy" state.

Pass the PCH SPD Write Disable status into the SMBus core via
i2c_register_spd_write_disable(). This safely skips spd5118 instantiation
under write-protection while leaving legacy DDR4 (ee1004) functional.

Retain the original #ifdef CONFIG_I2C_I801_MUX preprocessor block around
mux_pdev to prevent compile-time regressions when the multiplexer driver
is disabled.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=213345
Co-developed-by: Saranya Gopal <saranya.gopal@intel.com>
Signed-off-by: Saranya Gopal <saranya.gopal@intel.com>
Signed-off-by: Yo-Jung <yo-jung@canonical.com>
Tested-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261013080603.808196-1-saranya.gopal@intel.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Analysis of "i2c: i801: Gate SPD instantiation on SPD Write Disable
bit" for 7.3.y

**Recommendation: backport to this tree (7.3.6).** The fix is 9 lines,
uses an API this tree already has, applies cleanly, and stops a
suspend/resume failure that users have reported on several platforms.

## Phase 1: Commit message forensics

**Step 1.1. Subject line**
- Record: subsystem `i2c: i801:`. Verb "Gate" (prevent or guard).
  Intent: don't instantiate the spd5118 device when the BIOS has set SPD
  Write Disable.

**Step 1.2. Tags**
- Record:
  - `Closes:` bugzilla.kernel.org #213345
  - `Co-developed-by:` and `Signed-off-by:` Saranya Gopal (Intel)
  - `Signed-off-by:` Yo-Jung (Canonical)
  - `Tested-by:` Mark Pearson (Lenovo)
  - `Reviewed-by:` Andy Shevchenko
  - `Signed-off-by:` Andi Shyti (i2c host maintainer)
  - `Link:` to the patch.msgid.link URL
  - No `Fixes:` or `Cc: stable` tag (expected for this review). No
    syzbot.

**Step 1.3. Commit body**
- Record: DDR5 spd5118 hubs need page-select writes. With SPD_WD set,
  the controller blocks writes to 0x50-0x57. The commit says this can
  wedge the controller into "SMBus is busy". The fix passes the SPD_WD
  state to `i2c_register_spd_write_disable()`, which skips spd5118 but
  still registers DDR4 ee1004. No version information is given.

**Step 1.4. Hidden bug fix?**
- Record: this is an explicit bug fix. It is the long-delayed second
  half of a 2025 two-patch series. Patch 1/2 (the API) was merged; patch
  2/2 was reverted at the time for a build failure with
  `CONFIG_I2C_I801_MUX=n`. This v3 is that patch with the build fixed.

## Phase 2: Diff analysis

**Step 2.1. Inventory**
- Record: one file, `drivers/i2c/busses/i2c-i801.c`, +9/-1.
  - New static helper `i801_register_spd()`.
  - One call site changed in `i801_probe_optional_targets()`.
  - Surgical, single-file change.

**Step 2.2. Code flow**
- Record: before, the driver always called
  `i2c_register_spd_write_enable()`. After, it calls
  `i2c_register_spd_write_disable()` when `original_hstcfg &
  SMBHSTCFG_SPD_WD` is set. This only runs on the probe path.

**Step 2.3. Bug mechanism**
- Record: logic/hardware-workaround category.
  - In `i2c-smbus.c:i2c_register_spd()`, `write_disabled` only affects
    the DDR5/LPDDR5 case (`instantiate = !write_disabled`).
    DDR/DDR2/DDR3/DDR4 handling is unchanged.
  - With spd5118 bound on a write-protected bus:
    - `spd5118_resume()` → `regcache_sync()` writes MR11 and fails with
      -ENXIO on every resume.
    - The page-select write in `spd5118_i2c_init()` fails.
    - NVMEM paging is unusable.
    - hwmon limit writes fail.

**Step 2.4. Fix quality**
- Record: obviously correct. It reads a bit the driver already caches
  (`original_hstcfg`, read at probe) and already uses for the block-read
  R/#W handling.
  - The `#ifdef CONFIG_I2C_I801_MUX` structure is kept, so the 2025
    build failure does not recur.
  - Regression risk is small. On affected systems the spd5118 hwmon
    device no longer appears, which is the outcome the hwmon maintainer
    recommends.

## Phase 3: Git history

**Step 3.1. Blame**
- Record:
  - The unconditional SPD registration has been in i801 for many
    releases.
  - The write-disable-aware API, `4d6d35d3417dc` ("i2c: smbus: introduce
    Write Disable-aware SPD instantiating functions"), went in for v6.16
    and is in this tree.
  - The SPD_WD print in probe and the cached `original_hstcfg` are also
    in the tree.

**Step 3.2. Fixes: tag**
- Record: none. The functional gap dates from when spd5118 auto-
  instantiation via `i2c_register_spd()` began, and that is present in
  this tree.

**Step 3.3. File history**
- Record: recent i801 commits in 7.3.6 include `10dd1a736d557` and
  `cfc69c2e6c699`, plus device IDs. None conflict.
  - `HEAD:drivers/i2c/busses/i2c-i801.c` is blob `b29c99ed3883`,
    identical to the upstream pre-image (`bf31dd72f0d50~1`).
  - The commit stands alone.

**Step 3.4. Author**
- Record: the Canonical engineer who wrote the 2025 series, plus Intel
  co-developer Saranya Gopal. Applied by Andi Shyti, the i2c host
  maintainer.

**Step 3.5. Dependencies**
- Record: `i2c_register_spd_write_disable()` and
  `i2c_register_spd_write_enable()` exist in `drivers/i2c/i2c-smbus.c`
  and `include/linux/i2c-smbus.h`. `SMBHSTCFG_SPD_WD` and
  `original_hstcfg` exist in i801. No other prerequisites.

## Phase 4: Mailing list research

**Step 4.1. Original thread**
- Record: `b4 dig` found [PATCH v3] (2026-10-13), the only revision
  under that subject.
  - Its changelog records v2 → v3: build fix for `CONFIG_I2C_I801_MUX=n`
    and the helper Andy asked for.
  - Andy Shevchenko: "LGTM now, Reviewed-by". Andi Shyti: "pushed to
    i2c/i2c".
  - No NAKs.

**Step 4.2. Reviewers**
- Record: sent to linux-i2c and Andi Shyti, Cc Andy Shevchenko and Mark
  Pearson (Lenovo, tester).

**Step 4.3. Bug reports**
- Record: lore shows repeated independent user reports of `spd5118 …:
  Failed to write b = 0: -6 / PM: failed to resume async: error -6` on
  systems logging "SPD Write Disable is set":
  - Lenovo ThinkPad T14 Gen 6, kernel 7.0.13 (Delaida Muminović,
    2026-06-30). She tested the v2 patch, confirmed it removes the
    failure, and gave Tested-by.
  - Gigabyte Z790 AORUS PRO X, kernel 7.1.8 (2026-08-17). It fails on
    every suspend cycle.
  - Dell Precision 7670, kernel 7.1.5 (2026-10-29).
  - Dell and HP platforms (2025 cover letter).
  - Armin Wolf, 2026-01-27: "yet another user having problems with
    resuming from suspend".
- Guenter Roeck (hwmon maintainer):
  - "The driver must be black-listed on affected systems."
  - Read-only mode cannot be supported because the BIOS may change the
    page selection across suspend.
- Armin Wolf, 2026-10-29: the upcoming 7.4 kernel "should contain a fix
  that disables the spd5118 driver on platforms where the write-disable
  bit is set". Guenter: "Correct."
- The bugzilla #213345 content could not be fetched (bot challenge).

**Step 4.4. Related patches**
- Record:
  - Earlier abandoned approaches: an adapter-quirk series (Tinsae
    Tadesse, Feb 2026) and a read-only spd5118 mode (Kean Ren, Sep 2026,
    rejected by Guenter).
  - A separate driver-side fix landed in mainline v7.4: `d2e24a5bc9f18`
    "hwmon: (spd5118) Select page 0 unconditionally during probe". It is
    not in this tree. It complements this fix but neither depends on the
    other.

**Step 4.5. Stable discussion**
- Record: no stable nomination or objection found for this commit.

## Phase 5: Semantic analysis

**Step 5.1. Functions**
- Record: `i801_register_spd()` (new) and
  `i801_probe_optional_targets()`.

**Step 5.2. Callers**
- Record: `i801_probe_optional_targets()` is called once, from
  `i801_probe()` (line 1677). That is the boot/probe path on every Intel
  PCH system with DMI.

**Step 5.3. Callees**
- Record: `i2c_register_spd()` walks DMI memory devices and calls
  `i2c_new_scanned_device()` for 0x50 to 0x57. This change only affects
  that path.

**Step 5.4. Reachability**
- Record: reached at boot. The failure then shows on every system
  suspend/resume (s2idle/S3) through `spd5118_resume()`. No privilege
  needed beyond normal suspend.

**Step 5.5. Similar patterns**
- Record: the mux notifier path (`i801_notifier_call`) still uses
  `_write_enable`. That is unchanged upstream too, and only applies to
  old ASUS Z8 multiplexed server boards.

## Phase 6: Local tree

**Step 6.1. Buggy code present?**
- Record: yes. 7.3.6 calls `i2c_register_spd_write_enable()`
  unconditionally, and spd5118 has the regcache-sync resume path
  (`spd5118_resume` → `regcache_sync`).

**Step 6.2. Backport complications**
- Record: `git apply --check` succeeds. The pre-image blob is identical
  to upstream's, so the result is byte-identical to mainline.

**Step 6.3. Related fixes already here?**
- Record: neither `d2e24a5bc9f18` nor any other SPD_WD gating is in this
  tree.

## Phase 7: Subsystem context

**Step 7.1. Subsystem**
- Record: i2c host driver i801 (Intel PCH SMBus) plus hwmon spd5118.
  IMPORTANT tier: covers a very large share of Intel desktops and
  laptops.

**Step 7.2. Activity**
- Record: actively maintained. The DDR5 SPD_WD issue has been open since
  2025.

## Phase 8: Impact and risk

**Step 8.1. Who is affected**
- Record: Intel PCH systems with DDR5/LPDDR5 whose BIOS sets SPD Write
  Disable. Reports cover Dell, HP, Lenovo and Gigabyte machines, so this
  is common on current laptops and desktops.

**Step 8.2. Trigger**
- Record: every suspend/resume cycle on affected systems, deterministic.
  Also any hwmon limit write or NVMEM read beyond page 0.

**Step 8.3. Failure mode**
- Record:
  - Device resume failure reported on every suspend cycle.
  - Possibly wrong or inaccessible temperature data if the BIOS changes
    the page.
  - Broken NVMEM.
  - The commit claims the SMBus controller can be wedged ("SMBus is
    busy"); this is unverified.
  - Severity: MEDIUM-HIGH (suspend/resume regression on common laptops).

**Step 8.4. Risk vs benefit**
- Record: benefit is high (common hardware, the maintainer-endorsed
  remedy). Risk is very low: 9 lines on the probe path, and the only
  behaviour change is not instantiating spd5118 on write-protected DDR5
  systems, which the maintainer says is required.

## Phase 9: Synthesis

**Evidence for:**
- Several independent user reports across vendors; Tested-by from Lenovo
  and from a ThinkPad user (on v2).
- The hwmon maintainer says the driver must not bind in this
  configuration.
- The fix is tiny, uses an API that has been in-tree since v6.16,
  applies cleanly with an identical pre-image, and is reviewed and
  maintainer-applied. In mainline since v7.4-rc1 with no follow-up
  fixes.

**Evidence against:**
- Affected users lose the spd5118 temperature sensor. The maintainer
  considers that sensor unreliable when writes are blocked.

**Unresolved:**
- The bugzilla #213345 contents.
- The "SMBus is busy" wedge claim.

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (Tested-by, R-b, in mainline
since 7.4-rc1) |
| 2 | Fixes a real bug | PASS (multiple user reports) |
| 3 | Important issue | PASS (resume failure on every suspend; broken
device state) |
| 4 | Small and contained | PASS (+9/-1, one file) |
| 5 | No new features or APIs | PASS (uses existing API) |
| 6 | Applies to the local tree | PASS (clean apply, identical pre-
image) |

**Exception category:** effectively a hardware workaround for a BIOS-
configured controller restriction.

## Verification
- [Phase 1] Parsed the tags in the provided message. The upstream commit
  is `bf31dd72f0d50` in `origin/master`; it is in v7.4-rc1 (merged via
  `i2c-7.4-part1`, bb436f2a8568d).
- [Phase 2] Read `i2c-smbus.c` lines 374-487. `write_disabled` only
  gates the DDR5/LPDDR5 case; other memory types are unaffected.
- [Phase 2] Read `spd5118.c`. `spd5118_i2c_init` can write MR11 on
  probe, and `spd5118_resume` calls `regcache_sync`, which issues
  writes.
- [Phase 3] `4d6d35d3417dc` (API) is in this tree, `SMBHSTCFG_SPD_WD` is
  defined at line 163, and `original_hstcfg` is read at line 1599.
- [Phase 3] `git rev-parse` shows HEAD and the upstream parent have the
  same i801 blob (`b29c99ed3883`).
- [Phase 3] No later commits in `origin/master` reference
  `bf31dd72f0d5`.
- [Phase 4] `b4 dig -c bf31dd72f0d50 -a`: v3 thread found. Andy R-b,
  Andi applied, no objections.
- [Phase 4] lei/lore search: 2025 v1/v2 history (v2 2/2 reverted for the
  MUX=n build break); user reports from Lenovo T14 Gen 6, Gigabyte Z790,
  Dell Precision 7670; Guenter's "must be black-listed"; Armin's "7.4
  should contain a fix".
- [Phase 4] `d2e24a5bc9f18` (spd5118 page-0 probe) and `720e4bd86c656`
  are not in this tree; neither is needed by this commit.
- [Phase 5] `i801_probe_optional_targets` is called only from
  `i801_probe` (line 1677). The header provides stubs when
  `!CONFIG_DMI`, and `I2C_I801` selects `I2C_SMBUS`.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` of the upstream
  diff succeeds.
- UNVERIFIED: bugzilla #213345 contents (Anubis bot challenge blocked
  the fetch).
- UNVERIFIED: the "SMBus is busy" controller wedge from the commit
  message. The resume -ENXIO failure is confirmed by several user logs
  and does not depend on it.
- Not build-tested locally. The post-image is identical to mainline's
  and every symbol it uses exists in this tree.

**YES**

 drivers/i2c/busses/i2c-i801.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-i801.c b/drivers/i2c/busses/i2c-i801.c
index b29c99ed38839..810f61e39cad9 100644
--- a/drivers/i2c/busses/i2c-i801.c
+++ b/drivers/i2c/busses/i2c-i801.c
@@ -1170,6 +1170,14 @@ static void dmi_check_onboard_devices(const struct dmi_header *dm, void *adap)
 	}
 }
 
+static void i801_register_spd(struct i801_priv *priv)
+{
+	if (priv->original_hstcfg & SMBHSTCFG_SPD_WD)
+		i2c_register_spd_write_disable(&priv->adapter);
+	else
+		i2c_register_spd_write_enable(&priv->adapter);
+}
+
 /* Register optional targets */
 static void i801_probe_optional_targets(struct i801_priv *priv)
 {
@@ -1193,7 +1201,7 @@ static void i801_probe_optional_targets(struct i801_priv *priv)
 #ifdef CONFIG_I2C_I801_MUX
 	if (!priv->mux_pdev)
 #endif
-		i2c_register_spd_write_enable(&priv->adapter);
+		i801_register_spd(priv);
 }
 #else
 static void __init input_apanel_init(void) {}
-- 
2.53.0

