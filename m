Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873525;
	b=eKTdPP7dkGphL78KU/Fh1ELTCa+oTukf437eu035hr2Sj27Us6SHV1FyjVc7WKljVg6g
	 4xdE7fWYjNBzi5NmFUDMhxV+vW6d1PI6IPEqKQrqGH2W6PHbrKqkWvMCFirVIg5rB8ChL
	 HlQ1T47UB+h2EXH/mpOu8bKErbvUF2ZFVCkm/VjXpVb4MrTB0+ncylb1Oo76UwN8yCkn2
	 9DjVXiFtXmXmqWcx9Ek8fUVUiAbGPLWIIY0p82woexYV4Upcs/xPOcrTyKfVMKNT7jyBU
	 NMDJ6wZK4bhmBAjqTaec7nYxTGazUe3rMWwthxTkdTKA5GgnHhWrEzvCfJsbA+FI0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=aUHwfgD4hTthtjhYTjv7yWI9V3XgCYiIZc6uAc3LIME=;
	b=Wdbzc7NBAEw4nIabQnAaMjyCx/9v96Xb5+tVkHVlg2O/c+BpXhOGT0roxpBAS4V/a1Jb
	 ZiS3FRknEhoiQ6l7Yc0jJoiAIKCvzged0E2rH07RrKqOFblKOAEjS/VkoSZIKgSWQ0t2i
	 GxM4VE4WS8NFsTXzM7fT3e1owUtCk5g1zo53w0w2kWxXLTom20axxmPMeJxzFSr87+WTf
	 rOIgfioycLbImLjKZcEhQHbSUaR0ytTOS5d+Qcz8NkNRyaTz8e49+P1vWll3kf+BTo4uM
	 lAVXXePsItgP6GpWF9o5eseDMoGKGJSCiZ1c1XD7Cz0Jljd6XWJbLbVlXzpE7PdIUyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiK56YeG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664A76074FBD;
	Mon, 21 Dec 2026 17:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiK56YeG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3951F00AEA;
	Mon, 21 Dec 2026 17:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873525;
	bh=aUHwfgD4hTthtjhYTjv7yWI9V3XgCYiIZc6uAc3LIME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XiK56YeGCfUO3nMkX6KfaK1JtwYyErVwbBe3WMoUdJOGLnkwtgDW5cjtVqQXEG7fO
	 30rLMNBQJIO1B0ytumEe4ixeyqNWxbgVsVULOqq3uGSQ0ZKFHUOo03BUQ2rKXI+v9K
	 7jhb6iyYPM2RFdgPCKvhqGaE7Ki8g4K3mCv5cmlP2zfJ+TeMKFM72RMdX4gN3yZ+IV
	 W7sduwGDJVZUG/fGmtrcPEO6AmhTEk36N0r+Kj0eSl97HrEeAclMzq0NStLUuqICsc
	 MUCnFLO+xioQFwDmQM+lKt2Lwbne38BHkM8R2jOg3Ao2E/rIsfcZYJBPqADUcETCtV
	 02wCZPKLNEtXw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexey Charkov <alchark@flipper.net>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] power: supply: bq257xx: Convert parameters setup to the new .init callback
Date: Mon, 21 Dec 2026 11:51:32 -0500
Message-ID: <20261221171316.1184659-177-sashal@kernel.org>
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

From: Alexey Charkov <alchark@flipper.net>

[ Upstream commit 455e49c6700c8111d492923952a1fe3b98da0195 ]

Switch the battery parsing and hardware initialization from happening
inside the probe routine (after the power supply is registered) to the new
.init callback which gets run during the registration, thus avoiding the
exposure of a not-yet-fully-configured power supply to the rest of the
system.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
Link: https://patch.msgid.link/20260910-bq257xx-init-v3-3-4e219a1a04a5@flipper.net
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `455e49c6700c` to the checked-out Linux v7.3.6 tree.**
A supplier notification can reach the bq257xx driver after registration
enables callbacks but before probe has loaded the board’s current and
voltage limits. On BQ25703A, a still-zero input-current ceiling can make
the driver request the **maximum** host limit, 6.4 A with a 10 mΩ sense
resistor. That is a register-setting consequence derived from the code
and datasheet. Actual current draw was not measured. [Charger
setter](/home/sasha/linux-
cve/drivers/power/supply/bq257xx_charger.c:608) · [TI datasheet,
§8.6.6.1](https://www.ti.com/lit/ds/symlink/bq25703a.pdf#page=57)

The exact upstream patch applies and compiles. Its code movement takes
it over the local stable guide’s 100-line limit. I also verified a
smaller backport that keeps the parser in place, uses the same
registration callback, and fits in 98 changed and context lines.
[Compact v7.3.6 backport](/tmp/bq257xx-
review.vtQo9I5O/bq257xx-v7.3.6.patch)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `power: supply: bq257xx`. The verb is
  “Convert.” The intent is to finish charger setup before publishing the
  power supply.
- **1.2 Record:** The complete trailers are `Signed-off-by: Alexey
  Charkov <alchark@flipper.net>`, `Link:` to the submission below, and
  `Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>`.
  There are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`,
  `Acked-by`, or stable `Cc` trailers. [Original
  submission](https://patch.msgid.link/20260910-bq257xx-
  init-v3-3-4e219a1a04a5@flipper.net)
- **1.3 Record:** The body identifies the cause and symptom. Probe
  registers the supply first, so other components can see it before
  battery parsing and hardware initialization finish. The message gives
  no affected version, crash trace, or reproduction report.
- **1.4 Record:** The conversion fixes a real ordering bug. The diff
  also adds a missing battery-info release on validation failure. For a
  firmware `simple-battery`, those allocations are device-managed, so
  the added release alone does not establish a permanent leak. [Battery-
  info allocation and release](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_core.c:728)

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `drivers/power/supply/bq257xx_charger.c`,
  changes by **+58/−64**. The patch adds `bq257xx_charger_init()`,
  removes `bq257xx_parse_dt()`, edits `bq257xx_charger_probe()`, and
  updates the private data structure and supply descriptor.
- **2.2 Record:** Probe stores the platform device before registration.
  The descriptor installs `.init`. The callback receives the registering
  `psy`, validates the same three battery limits, releases the battery
  information on both success and invalid data, reads the input-current
  limit or its chip default, and calls the same chip-specific hardware
  initializer. Probe drops the duplicate driver-data assignment. IRQ
  registration still follows successful supply registration, returns its
  error directly, and the no-IRQ path returns zero.
- **2.3 Record:** The defect is publication before initialization. The
  local core sets the firmware node and driver data before `.init`,
  propagates an initialization error, and calls `device_add()` only
  after success. This closes the interval for both property access and
  supplier notifications. [Core registration order](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_core.c:1754)
- **2.4 Record:** The callback uses the supplied `psy` before
  `pdata->charger` has been assigned. Both hardware initializers operate
  on the chip data and regmap. One regression consideration is that
  hardware can now be programmed before a later registration failure,
  such as `device_add()` failing. The upstream patch also produces a
  kernel-doc warning for the new `dev` member, corrected upstream by
  `9c034b714ff9`. [Chip initialization](/home/sasha/linux-
  cve/drivers/power/supply/bq257xx_charger.c:705)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes register-before-parse and register-
  before-hardware-init to Chris Morgan’s original driver commit
  `1cc017b7f9c7`. Ancestry checks place its first mainline release at
  **v6.18**. It is an ancestor of local `HEAD`.
- **3.2 Record:** The candidate has no `Fixes` target. Blame and the
  original driver commit independently establish the origin.
- **3.3 Record:** The candidate is v3 patch 3/3. Local history includes
  BQ25792 support (`13cf94703737`) and the preceding driver fix that
  uses the callback’s `psy` argument (`73afa5509c81` locally). The
  latter corrects pointer selection and leaves initialization after
  registration. [Local callback](/home/sasha/linux-
  cve/drivers/power/supply/bq257xx_charger.c:1049) · [Local
  probe](/home/sasha/linux-
  cve/drivers/power/supply/bq257xx_charger.c:1251)
- **3.4 Record:** Alexey Charkov is a contributor to this driver. His
  path-limited history includes BQ25792 support, current-limit defaults,
  and voltage-clamping work. `MAINTAINERS` lists Sebastian Reichel for
  the power-supply subsystem. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:21775)
- **3.5 Record:** The required core callback, `c1eb5905fdce`, is in
  `HEAD`. The local tree also contains teardown protection
  `5b4bd13e0552` and the driver pointer correction. No prerequisite
  needs importing. [Callback contract](/home/sasha/linux-
  cve/include/linux/power_supply.h:289)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID and found v1, v2,
  and v3. Sebastian Reichel directed the author to use the existing
  `.init` callback in place of the proposed core helper. V3 follows that
  advice. I found no later revision, NAK against v3 patch 3, or reviewer
  stable nomination in the retrieved threads. [Maintainer
  review](https://lore.kernel.org/r/aqG3p_GKtncRCRI8@venus) · [V3
  submission](https://patch.msgid.link/20260910-bq257xx-
  init-v3-3-4e219a1a04a5@flipper.net)
- **4.2 Record:** `b4 dig -w` lists Reichel, original driver author
  Chris Morgan, Lee Jones, Pavel Machek, Krzysztof Kozlowski, Bartlomiej
  Zolnierkiewicz, `linux-pm`, and `linux-kernel` among the recipients.
  Reichel’s reply and sign-off establish his involvement. [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/10/04/836)
- **4.3 Record:** The author reported a Flipper One oops in supplier
  change work during teardown. The trace accompanies **patch 1/3**. It
  confirms that the supplier workqueue reaches this driver on hardware.
  It does not establish a crash, electrical overcurrent, or affected-
  user count for patch 3’s initialization race. [Series cover
  letter](https://lkml.iu.edu/hypermail/linux/kernel/2609.1/07964.html)
  · [Teardown report](https://patch.msgid.link/20260910-bq257xx-
  init-v3-1-4e219a1a04a5@flipper.net)
- **4.4 Record:** Patch 1 serializes callbacks against unregister. Patch
  2 corrects the power-supply pointer passed by the driver. Patch 3
  fixes when the limits become valid. Inspection of v7.3.6 confirms that
  the first two protections leave this third issue reachable. [Series
  description](https://patch.msgid.link/20260910-bq257xx-
  init-v3-0-4e219a1a04a5@flipper.net)
- **4.5 Record:** A stable-list subject search for `bq257xx` returned
  discussion of the related pointer fix. I found no stable-specific
  technical objection or nomination for this conversion. The exact-
  subject archive query returned a server error, so this finding is
  limited to the results retrieved.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The affected functions are `bq257xx_charger_probe()`,
  old `bq257xx_parse_dt()`, and new `bq257xx_charger_init()`.
- **5.2 Record:** The parent I²C MFD creates the `bq257xx-charger`
  platform child. Its driver’s `.probe` is the old parser’s sole caller.
  With the patch, `__power_supply_register()` invokes the new callback
  synchronously during that probe. The charger’s own threaded IRQ is
  requested afterward. [MFD child creation](/home/sasha/linux-
  cve/drivers/mfd/bq257xx.c:85) · [Platform driver](/home/sasha/linux-
  cve/drivers/power/supply/bq257xx_charger.c:1294)
- **5.3 Record:** The callback calls the battery-info get/put helpers,
  `device_property_read_u32()`, and either `bq25703_hw_init()` or
  `bq25792_hw_init()`. These program charge current, charge voltage,
  minimum system voltage, and input current. [BQ25703A
  initializer](/home/sasha/linux-
  cve/drivers/power/supply/bq257xx_charger.c:705) · [BQ25792
  initializer](/home/sasha/linux-
  cve/drivers/power/supply/bq257xx_charger.c:770)
- **5.4 Record:** A TCPM current-limit update calls
  `power_supply_changed()`. The supplier’s workqueue walks dependent
  supplies and dispatches `external_power_changed()`. Once registration
  increments `use_cnt`, the bq257xx callback can run while probe is
  still parsing. For an online supplier with the required properties, it
  passes driver limits to register-writing setters. The parent-device
  lock in the charger’s own deferred notification does not cover this
  independent supplier work. Sysfs property reads are also reachable
  during the interval. [TCPM notification](/home/sasha/linux-
  cve/drivers/usb/typec/tcpm/tcpm.c:1293) · [Supplier
  dispatch](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_core.c:68) · [Charger register
  updates](/home/sasha/linux-
  cve/drivers/power/supply/bq257xx_charger.c:1086)
- **5.5 Record:** The local BQ25630 driver already uses `.init =
  bq25630_setup` for pre-publication setup that includes battery-info
  parsing. Reichel cited that implementation in review. [Sibling
  driver](/home/sasha/linux-
  cve/drivers/power/supply/bq25630_charger.c:668)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The Makefile agrees. Local probe registers at line
  1251, parses at 1258, and initializes hardware at 1262.
  [Makefile](/home/sasha/linux-cve/Makefile:2) · [Affected
  sequence](/home/sasha/linux-
  cve/drivers/power/supply/bq257xx_charger.c:1251)
- **6.2 Record:** The local driver and the candidate’s parent have the
  identical blob `ab3519454193`. The exact diff passed `git apply
  --check`, and the patched driver compiled against the configured
  v7.3.6 tree.
- **6.3 Record:** The local `epc_sem` protects driver lifetime during
  removal. The pointer correction supplies a valid `psy`. Neither orders
  battery-limit initialization before an incoming supplier event. [Local
  lifetime guard](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_core.c:1527)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in scope. The change affects the TI
  bq257xx charger driver. The power-supply core provides the existing
  callback and requires no modification.
- **7.2 Record:** The last 20 local commits under
  `drivers/power/supply/` include fixes to several active drivers,
  including bq257xx. File-specific history dates this ordering to the
  driver’s introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected systems use `CONFIG_CHARGER_BQ257XX` with the
  BQ25703A or BQ25792 MFD. One concrete in-tree configuration is the
  GameForce ACE, whose device tree sets a **5 A** input limit and names
  a USB-C supplier. [Kconfig](/home/sasha/linux-
  cve/drivers/power/supply/Kconfig:818) · [Board
  configuration](/home/sasha/linux-
  cve/arch/arm64/boot/dts/rockchip/rk3588s-gameforce-ace.dts:742)
- **8.2 Record:** The timing condition is a supplier update or property
  access during probe. A kernel-generated supplier update needs no
  userspace action. The sysfs properties have unprivileged read
  permissions and owner-only write permissions. How often the overlap
  occurs in service is unverified. [Sysfs
  permissions](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_sysfs.c:464)
- **8.3 Record:** **HIGH for charger-control correctness.** On BQ25703A,
  a nonnegative input request clamped against the still-zero maximum
  yields zero. The setter subtracts the 50 mA offset and divides by the
  50 mA step, yielding `-1`. Masking that into the seven-bit `IIN_HOST`
  field selects its maximum code. This can request a limit above the
  board configuration. Actual current draw, damage, and a crash
  attributable to this patch’s bug remain unverified.
  [Setter](/home/sasha/linux-
  cve/drivers/power/supply/bq257xx_charger.c:608) · [Clamp
  implementation](/home/sasha/linux-cve/include/linux/minmax.h:181) ·
  [Register constants](/home/sasha/linux-
  cve/include/linux/mfd/bq257xx.h:66) · [TI register
  definition](https://www.ti.com/lit/ds/symlink/bq25703a.pdf#page=58)
- **8.4 Record:** **High benefit on affected hardware, low regression
  risk.** The change makes the configured limits available before any
  consumer can use the device. It preserves the existing limit values
  and chip-specific register sequences. The main residual risk is the
  earlier hardware programming on a later registration failure.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a reachable supplier
  callback, a demonstrably incorrect register setting, an existing core
  hook, exact source compatibility, and a successful build. Evidence
  against taking the upstream diff verbatim includes its size and a
  kernel-doc warning. Physical charger testing, field frequency, and the
  electrical outcome remain unverified.
- **9.2 Record:** The six requested checks are below. The local guide
  explicitly counts context toward its 100-line limit. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Core ordering and callback
inputs verified. The exact driver compiled, and seven mocked callback
cases passed. Hardware testing remains unverified. |
| Fixes a real bug affecting users | PASS | A published charger can
service a supplier event using zero-initialized limits. |
| Important issue | PASS | The driver can request a hardware input limit
above the configured board limit. |
| Small and contained | **FAIL for the upstream diff. PASS for the
compact backport.** | Upstream has 122 changed lines before context. The
equivalent one-file backport has +18/−21 and 98 source lines including
context. |
| No new features or APIs | PASS | Uses an existing descriptor callback
and existing driver operations. |
| Applies to this tree | PASS | Both forms passed `git apply --check`
and compiled against v7.3.6. |

- **9.3 Record:** No exception category is needed. This is a driver
  correctness fix.
- **9.4 Record:** Backport the initialization-order fix to **v7.3.6**.
  The compact form meets the documented size criterion and preserves the
  tested behavior.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `455e49c6700c` by subject and driver path. Read the full
Git message and checked its three trailers against the original
submission. |
| 2 | Inspected the patch, `--numstat`, both hardware initializers,
battery-info allocation/release, and registration error handling. `git
diff --check` passed. `scripts/kernel-doc -none` identified the missing
`dev` description, and `git show 9c034b714ff9` confirmed its one-line
correction. |
| 3 | Blamed the parser, probe, and core callback. Checked the driver’s
introduction against v6.17 and v6.18-rc1 with `merge-base --is-
ancestor`. Read path-limited file, function, and author history, the
relevant commits, and `MAINTAINERS`. |
| 4 | Ran `b4 dig` by commit, then `-a`, `-w`, and `-m`. The tool
requires separate invocations for `-w` and `-m`. Read the v1, v2, and v3
mailboxes, including the cover letters, review, and crash report. Direct
Lore web/raw requests failed, but `b4` retrieved the threads. After
broad archive queries failed, a stable-list-scoped `s:bq257xx` query
succeeded. The exact-subject stable query remained unavailable. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to trace MFD probe, descriptor dispatch, TCPM notifications,
workqueue dispatch, sysfs access, setters, IRQ registration, and the
BQ25630 precedent. |
| 6 | Checked `git describe HEAD`, Makefile version, source blobs,
prerequisite ancestry, local history, and clean application. Kbuild
produced the patched x86-64 driver object against v7.3.6. |
| 7 | Checked Kconfig, the maintainer entry, and the last 20 path-
limited subsystem commits. |
| 8 | Checked the board DT, supplier properties, sysfs mode bits,
`clamp()`, field mask, current offset and step, and TI’s register
definition. These verify the requested register setting. No physical
current measurement was performed. |
| 9 | Compared both forms against the local stable guide. The compact
backport applies, compiles, and passes kernel-doc. Both callback
implementations passed the same seven mocked cases covering battery
lookup failure, each of the three invalid battery fields, configured and
default input limits, and hardware-init failure. Test artifacts were
built in `/tmp`. |

**YES**

 drivers/power/supply/bq257xx_charger.c | 122 ++++++++++++-------------
 1 file changed, 58 insertions(+), 64 deletions(-)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index ab35194541935..2177cee29a4f8 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -73,6 +73,7 @@ struct bq257xx_chg {
 	const struct bq257xx_chip_info *chip;
 	struct bq257xx_device *bq;
 	struct power_supply *charger;
+	struct device *dev;
 	bool online;
 	bool charging;
 	bool fast_charge;
@@ -1112,6 +1113,54 @@ static irqreturn_t bq257xx_irq_handler_thread(int irq, void *private)
 	return IRQ_HANDLED;
 }
 
+/**
+ * bq257xx_charger_init() - Initialization for charger power supply device
+ * @psy: power supply device
+ *
+ * Set device parameters during registration, before the power supply becomes
+ * accessible to the broader system.
+ *
+ * Return: Returns 0 on success or error code on failure.
+ */
+static int bq257xx_charger_init(struct power_supply *psy)
+{
+	struct bq257xx_chg *pdata = power_supply_get_drvdata(psy);
+	struct power_supply_battery_info *bat_info;
+	struct device *dev = pdata->dev;
+	int ret;
+
+	ret = power_supply_get_battery_info(psy, &bat_info);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Unable to get battery info\n");
+
+	if ((bat_info->voltage_min_design_uv <= 0) ||
+	    (bat_info->constant_charge_voltage_max_uv <= 0) ||
+	    (bat_info->constant_charge_current_max_ua <= 0)) {
+		power_supply_put_battery_info(psy, bat_info);
+		return dev_err_probe(dev, -EINVAL,
+				     "Required bat info missing or invalid\n");
+	}
+
+	pdata->vsys_min = bat_info->voltage_min_design_uv;
+	pdata->vbat_max = bat_info->constant_charge_voltage_max_uv;
+	pdata->ichg_max = bat_info->constant_charge_current_max_ua;
+
+	power_supply_put_battery_info(psy, bat_info);
+
+	ret = device_property_read_u32(dev,
+				       "input-current-limit-microamp",
+				       &pdata->iindpm_max);
+	if (ret)
+		pdata->iindpm_max = pdata->chip->default_iindpm_uA;
+
+	ret = pdata->chip->bq257xx_hw_init(pdata);
+	if (ret)
+		return dev_err_probe(dev, ret, "Cannot initialize the charger\n");
+
+	return 0;
+}
+
 static const struct power_supply_desc bq257xx_power_supply_desc = {
 	.name = "bq257xx-charger",
 	.type = POWER_SUPPLY_TYPE_USB,
@@ -1126,6 +1175,7 @@ static const struct power_supply_desc bq257xx_power_supply_desc = {
 	.set_property = bq257xx_set_charger_property,
 	.property_is_writeable = bq257xx_property_is_writeable,
 	.external_power_changed = bq257xx_external_power_changed,
+	.init = bq257xx_charger_init,
 };
 
 static const struct bq257xx_chip_info bq25703_chip_info = {
@@ -1160,58 +1210,12 @@ static const struct bq257xx_chip_info bq25792_chip_info = {
 		.bq257xx_get_min_vsys = &bq25792_get_min_vsys,
 };
 
-/**
- * bq257xx_parse_dt() - Parse the device tree for required properties
- * @pdata: driver platform data
- * @psy_cfg: power supply config data
- * @dev: device struct
- *
- * Read the device tree to identify the minimum system voltage, the
- * maximum charge current, the maximum charge voltage, and the maximum
- * input current.
- *
- * Return: Returns 0 on success or error code on error.
- */
-static int bq257xx_parse_dt(struct bq257xx_chg *pdata,
-		struct power_supply_config *psy_cfg, struct device *dev)
-{
-	struct power_supply_battery_info *bat_info;
-	int ret;
-
-	ret = power_supply_get_battery_info(pdata->charger,
-					    &bat_info);
-	if (ret)
-		return dev_err_probe(dev, ret,
-				     "Unable to get battery info\n");
-
-	if ((bat_info->voltage_min_design_uv <= 0) ||
-	    (bat_info->constant_charge_voltage_max_uv <= 0) ||
-	    (bat_info->constant_charge_current_max_ua <= 0))
-		return dev_err_probe(dev, -EINVAL,
-				     "Required bat info missing or invalid\n");
-
-	pdata->vsys_min = bat_info->voltage_min_design_uv;
-	pdata->vbat_max = bat_info->constant_charge_voltage_max_uv;
-	pdata->ichg_max = bat_info->constant_charge_current_max_ua;
-
-	power_supply_put_battery_info(pdata->charger, bat_info);
-
-	ret = device_property_read_u32(dev,
-				       "input-current-limit-microamp",
-				       &pdata->iindpm_max);
-	if (ret)
-		pdata->iindpm_max = pdata->chip->default_iindpm_uA;
-
-	return 0;
-}
-
 /**
  * bq257xx_charger_probe() - Probe routine for charger platform device
  * @pdev: platform device
  *
  * Probe the charger device, allocate driver data structure, select the
  * appropriate chip-specific function pointers, register the power supply,
- * parse device tree properties for battery limits, initialize hardware,
  * and set up the interrupt handler if available.
  *
  * Return: Returns 0 on success or error code on failure.
@@ -1222,7 +1226,6 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 	struct bq257xx_device *bq = dev_get_drvdata(pdev->dev.parent);
 	struct bq257xx_chg *pdata;
 	struct power_supply_config psy_cfg = { };
-	int ret;
 
 	device_set_of_node_from_dev(dev, pdev->dev.parent);
 
@@ -1231,6 +1234,7 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	pdata->bq = bq;
+	pdata->dev = dev;
 
 	switch (bq->type) {
 	case BQ25703A:
@@ -1255,26 +1259,16 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(pdata->charger),
 				     "Power supply register charger failed\n");
 
-	ret = bq257xx_parse_dt(pdata, &psy_cfg, dev);
-	if (ret)
-		return ret;
-
-	ret = pdata->chip->bq257xx_hw_init(pdata);
-	if (ret)
-		return dev_err_probe(dev, ret, "Cannot initialize the charger\n");
-
-	platform_set_drvdata(pdev, pdata);
-
 	if (bq->client->irq) {
-		ret = devm_request_threaded_irq(dev, bq->client->irq, NULL,
-						bq257xx_irq_handler_thread,
-						IRQF_TRIGGER_RISING |
-						IRQF_TRIGGER_FALLING |
-						IRQF_ONESHOT,
-						dev_name(&bq->client->dev), pdata);
+		return devm_request_threaded_irq(dev, bq->client->irq, NULL,
+						 bq257xx_irq_handler_thread,
+						 IRQF_TRIGGER_RISING |
+						 IRQF_TRIGGER_FALLING |
+						 IRQF_ONESHOT,
+						 dev_name(&bq->client->dev), pdata);
 	}
 
-	return ret;
+	return 0;
 }
 
 /**
-- 
2.53.0

