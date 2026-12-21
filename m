Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874710;
	b=mwtKMozJFhVIkT7qBqGqicXnl+If2fWVl/a5Nuv5c5k+xKRfbPh7EE3zsfIYZ/KZ7cv1
	 HK+zUKf+1SKvyMqJvcEyHVgsmTMXuEMN5/YXdhNUSx0QPhDo2ksLt5bUheZTedFBiSsj5
	 8BNGATqoplVS5poBs/Yr33WfgMY3Oiv8c7BMJWSrjOvrNxLw9JzBLO6D9yJu4o+78TFh+
	 s8yNy8cNFnWZyCQHZhsDnTrrSarPqXn3la6Y6YAmny7FmLv87ZzNu8t6kHbYsSTPmDfMS
	 7rZq4+9PHlCIdUfSr7H94K659V0lIPKWa9ycYlM90p5stXShWmaIBfzbzsgfhMJzHAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=v7ZRp2pHotd/AF+pvOh4FSua7i4HQBrFMrfBL99CPcs=;
	b=EnHWRCdhBHAlLtdfPwdz6FSDaFsdhkX4duQmCWz69khsFbU06etE+gClAc7zWgGrGq2r
	 LOnaU/XR+fOgyTdU7LyBG707wWa8Fbaw6eogHLcFTipNFOipE9+ec/lxCCunNriZp2Hq8
	 YFlnx6PY9zDl1YiUjAFGd52M+ig4WogKKayDgFpdC+UyMhXevI+eY7wQCt5h3vuE911zc
	 UzYEV0txoeUs/zSROhl1EJYs+n4qCgrCXAyTHA14iTf0sx75zn4Ql+22LNXMuvFBPEKKM
	 84PmNLggWnxHGYs993T5ret2DRDYIVWxt4JrNtpZX2TKXq/f+jXeg+E1O8+EqlYHzRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KckcMZne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE27613D2EA;
	Mon, 21 Dec 2026 17:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KckcMZne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938B71F000E8;
	Mon, 21 Dec 2026 17:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874710;
	bh=v7ZRp2pHotd/AF+pvOh4FSua7i4HQBrFMrfBL99CPcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KckcMZne8mh0ExtlFgW/daP3Qi/VAz2iOEuLW4sO5WEwEMdL1I2uqVqeR/Z6fXN1I
	 A8dkPfZyZTf+0C4jEj3I8V1lIaz9TT6+9N3u2VW5PF8T0lDesgj6WhXFPIKY3YJu34
	 V8uVF+jXrP+jVc6nrs7oMMKnyK7jfa1Pvp4ulALisvTdVcTQ1MmQ2tWGsYxdWtkTYh
	 MztjbqbLuo+N5RSAkbF8I1VHQ2r8Tn+Wqeg51F+YLlEygQV/Ck4F3LrqA8pZTziGe4
	 5D9SYggjCu6FF+jh/2oGZh9iWePSDPa+VJ0jlsckV+VEvuJH20PbxWUA9ziSaonk0+
	 tBN49j0dWhUag==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jonas Jelonek <jonas@jonasjelonek.de>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] spi: realtek-rtl: add support for second CS
Date: Mon, 21 Dec 2026 12:02:13 -0500
Message-ID: <20261221171316.1184659-818-sashal@kernel.org>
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

From: Jonas Jelonek <jonas@jonasjelonek.de>

[ Upstream commit 1f82e6956faacc6e0c1b402838ba188e19af5a3c ]

The initial driver assumed that the controller's second chip select was
vestigial because none of the devices examined at the time used it. This
does not hold for all hardware: there are devices with a peripheral
connected to CS1. Since the controller only advertises one chip select
and keeps CS1 permanently deasserted, those peripherals cannot be used.

Advertise both native chip selects and select the appropriate CSBx bit in
->set_cs(). Build the initial SFCSR control value from zero. The
datasheet specifies CHIP_SEL for MMIO mode only, so keep it clear for
this PIO driver and set only the two active-low CSB bits to leave both
lines deasserted.

Rename the callback argument from "active" to "level" while touching this
code. ->set_cs() receives the physical line level, not a logical assertion
state: after applying SPI_CS_HIGH, the core passes false to drive the line
low and true to drive it high. The CSBx bits directly encode that level,
and the native outputs are active-low, so clear the selected bit for a
low/asserted line and set it for a high/deasserted line.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
Link: https://patch.msgid.link/20260921213145.671282-1-jonas@jonasjelonek.de
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `1f82e6956faac` to the checked-out Linux v7.3.6 tree.** This
driver rejects a peripheral on native chip select 1 and programs the
wrong idle state at probe. OpenWrt documents a concrete affected board:
the Zyxel XGS2220-30HP has a secondary boot flash at `reg = <1>` on this
controller. The patch applies cleanly, cross-compiles for big-endian
MIPS, and passed targeted register tests. [Board device tree](https://gi
thub.com/openwrt/openwrt/blob/70247ad1c4f6cbf3b06f5d39a530ce0de95709f8/t
arget/linux/realtek/dts/rtl9311_zyxel_xgs2220-30hp.dts#L256) ·
[Controller compatible](https://github.com/openwrt/openwrt/blob/70247ad1
c4f6cbf3b06f5d39a530ce0de95709f8/target/linux/realtek/dts/rtl931x.dtsi#L
101)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `spi: realtek-rtl`. Action `add`. The stated
intent is to make the controller’s second native chip select usable. |
| 1.2 Tags | `Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>` ·
`Link:
https://patch.msgid.link/20260921213145.671282-1-jonas@jonasjelonek.de`
· `Signed-off-by: Mark Brown <broonie@kernel.org>`. These are the
complete trailers. |
| 1.3 Body | The author reports that peripherals wired to CS1 cannot be
used because the driver advertises one select and only controls CS0. The
submission gives no affected version, crash trace, or named board. One
detail needs correction: it describes CS1 as permanently *deasserted*,
whereas the local initialization actually writes its active-low bit
*clear*. |
| 1.4 Hidden fix | The `add support` subject understates the change.
Alongside enabling CS1, the patch fixes a register mask that discards
the idle state the driver just programmed. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/spi/spi-realtek-rtl.c`, **24
insertions and 12 deletions**. Four upstream hunks cover a register
definition and three functions: `rt_set_cs()`, `init_hw()`, and
`realtek_rtl_spi_probe()`. |
| 2.2 Before and after | **Definition:** removes `RTL_SPI_SFCSR_CS`, bit
24. **Callback:** replaces unconditional CSB0 updates with a CSB0 or
CSB1 mask selected by `spi_get_chipselect(spi, 0)`. An invalid index
returns before register I/O. **Initialization:** replaces the
read/OR/AND sequence with a write of `BIT(31) \| BIT(30)`. **Probe:**
sets `num_chipselect = 2` before registering the controller. |
| 2.3 Mechanism | The old expression is effectively `(old \| BIT(30)) &
BIT(24)`. Both active-low CSB bits therefore end up zero, regardless of
the previous register value. Subsequent CS0 callbacks only modify bit
31. The fix starts both outputs inactive and changes only the addressed
bit on each callback. |
| 2.4 Quality | The CS0 transfer polarity is preserved. The
initialization write affects every matched controller, which is the main
regression surface. V2 explicitly initializes the other control fields,
addressing the maintainer’s concern about retaining arbitrary firmware
values. The transfer and error-handling code are untouched. [Local
driver](/home/sasha/linux-cve/drivers/spi/spi-realtek-rtl.c:132) ·
[Maintainer review](https://lore.kernel.org/linux-
spi/aq68SNTdUKzIm0K5@sirena.org.uk/) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both the CS0-only logic and the erroneous initialization
mask trace to Bert Vermeulen’s original driver, `a8af5cc2ff1e8`. It
first appeared in the v5.12 development cycle and is an ancestor of this
checkout. The original message explicitly says the second select was
omitted because the author had not seen hardware using it. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspection of the original commit and subsequent file history
independently established the origin. None of the four intervening
changes corrected the select logic. |
| 3.3 File history | The intervening changes covered managed host
allocation, a duplicate OF-node assignment, headers, and raw register
access. The most recent, `4bc5a274edab3`, supplies the `__raw_readl()`
and `__raw_writel()` context present locally. |
| 3.4 Author | The path-limited author search found this candidate as
Jelonek’s only `drivers/spi/` commit in the examined mainline history.
Local `MAINTAINERS` lists Mark Brown as SPI maintainer. Brown reviewed
v1 and signed off the resulting commit. |
| 3.5 Prerequisites | The chip-select accessor, controller count field,
raw accessors, and both CSB definitions exist locally. The patch is
standalone. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the exact patch ID to v2. It found
v1 on September 18 and v2 on September 21, 2026. Brown questioned v1’s
preservation of unspecified register values. Jelonek agreed that the
length and I/O mode fields needed known zero values. V2 implements that
change. Brown accepted v2. No NAK or stable nomination appeared in
either retrieved thread. [V1 discussion](https://lore.kernel.org/linux-
spi/20260918214740.3963349-1-jonas@jonasjelonek.de/) · [V2 submission](h
ttps://patch.msgid.link/20260921213145.671282-1-jonas@jonasjelonek.de) |
| 4.2 Recipients | `b4 dig -w` identified Jonas Jelonek, Mark Brown,
`linux-spi@vger.kernel.org`, and `linux-kernel@vger.kernel.org`. Brown’s
review is documented in his reply. There is no formal `Reviewed-by:` or
`Tested-by:` trailer. |
| 4.3 Report and impact | The submission links to the patch itself.
Separate board evidence identifies two SPI NOR chips on the Zyxel
XGS2220-30HP. Its DT describes CS1 as secondary boot flash exposed for
raw backups. I found no separate failure log or count of affected users.
[Board support commit](https://github.com/openwrt/openwrt/commit/a516fe3
151abf787a4b1e428d692700a86626d3f) |
| 4.4 Series | V1 and v2 are revisions of one patch. The maintainer’s
reply identifies it as `[1/1]`. No companion patch is required by this
driver change. [Maintainer reply](https://lore.kernel.org/linux-
spi/179007403654.322763.9451673825610613813.b4-ty@b4/) |
| 4.5 Stable discussion | Stable-list searches by subject and by driver
filename plus `CS1` returned zero matches. I found no stable-specific
objection or nomination in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `realtek_rtl_spi_probe()`, `init_hw()`, and
`rt_set_cs()`. |
| 5.2 Callers | The platform driver installs `realtek_rtl_spi_probe()`
as `.probe`. Probe calls `init_hw()` and installs `rt_set_cs()` as
`ctrl->set_cs`. The SPI core invokes the callback during device setup
and normal message processing. |
| 5.3 Callees | Probe allocates the host, maps its registers,
initializes the hardware, and registers the controller. `init_hw()`
programs SFCR and SFCSR. `rt_set_cs()` reads and writes SFCSR. The
existing SPI core applies `SPI_CS_HIGH` polarity and passes `!enable` to
the native callback, which explains the `active` to `level` rename. [SPI
core polarity handling](/home/sasha/linux-cve/drivers/spi/spi.c:1286) |
| 5.4 Reachability | Controller registration enumerates DT children.
`of_spi_parse_dt()` reads `reg`; `spi_add_device()` reaches
`__spi_add_device()`. For `reg = <1>` and the old controller count of
one, the core returns `-EINVAL` at `cs >= ctlr->num_chipselect`, before
the peripheral driver can bind. For a registered device,
`spi_transfer_one_message()` drives the select through `spi_set_cs()`.
[Registration bounds check](/home/sasha/linux-cve/drivers/spi/spi.c:879)
· [Transfer path](/home/sasha/linux-cve/drivers/spi/spi.c:1803) |
| 5.5 Similar patterns | `spi-ath79.c` likewise derives a per-device
select mask and updates one output bit. A search for the Realtek CSB
symbols found the offending mask sequence confined to this driver. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **`v7.3.6`**, at
`1a0388846138e`. The checked-out driver contains the original mask and
CS0-only callback. Its entire file blob matches the candidate’s parent,
`e1c40ff2e49d3`. |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded on
the upstream diff. No adaptation was necessary. The patched driver
object also built against this tree with `CONFIG_MACH_REALTEK_RTL=y`,
`CONFIG_SPI=y`, and big-endian MIPS32r2. |
| 6.3 Equivalent fixes | Local file history and source inspection found
no equivalent fix. The local Realtek DTS search found a CS0 flash
example and no CS1 child on this controller. The named Zyxel hardware
example comes from OpenWrt’s board DT. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, a platform-specific SPI controller
driver. The affected peripheral can be boot flash. The patch changes
only the Realtek driver. |
| 7.2 Activity | The latest 20 local `drivers/spi/` commits show active
maintenance across controllers. This particular driver has only five
commits in the local file history, including its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of a controller matched by `spi-realtek-rtl`
with a peripheral wired to native CS1. The corrected probe-time idle
state also applies to CS0-only boards using the driver. |
| 8.2 Trigger | Deterministic on enumeration of a native CS1 child. No
race, unusual load, or unprivileged action is required. The optional
`CONFIG_SPI_DYNAMIC` creation path also checks the controller count and
exposes an owner-write-only `new_device` attribute. |
| 8.3 Severity | **HIGH for the affected peripheral:** its registration
fails completely. On the documented board that prevents access to the
secondary flash through this driver. I found no evidence of a failed
boot, flash corruption, or security impact. |
| 8.4 Trade-off | High benefit on affected boards and low regression
risk. The change fixes the registration limit and the idle-state error
together. The remaining uncertainty is physical behavior across
controller variants. The build and register tests do not measure signals
on hardware. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting is the reproducible
registration failure in this exact tree, the independently documented
CS1 flash, the incorrect probe write, and a small patch that applies
without prerequisites. The evidence against is limited to the scope of
the initialization change and the lack of a physical test on this
checkout. Neither a claim of data corruption nor an assumption about how
many boards are affected is needed for the decision.

**9.2 Record:** I applied the six requested criteria against the local
[stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Verified the core polarity
contract, cross-compiled the driver, and exercised the old and new
register logic. Physical testing remains unverified. |
| Fixes a real user-visible bug | PASS | The local core rejects CS1, and
a documented board has flash there. |
| Important issue | PASS | An entire hardware peripheral is
inaccessible. |
| Small and contained | PASS | One driver, +24/−12, 73 lines in the
standard diff including headers and context. |
| No new feature or API | PASS | It corrects how an existing controller
exposes and drives its native hardware through the existing SPI and DT
interfaces. |
| Applies to the local tree | PASS | Identical preimage, clean apply
check, successful target-architecture object build. |

**9.3 Record:** This is an existing-driver hardware correctness fix. It
qualifies on the demonstrated failure without invoking an automatic
device-ID, quirk-table, DT, build, or documentation exception.

**9.4 Record:** The full patch is justified for v7.3.6. Changing only
the advertised count would leave transfers toggling CS0 for either
device. Changing only the callback would leave CS1 rejected before that
callback could run.

### Verification

- **Phase 1:** Located the exact subject on `origin/master`, read `git
  show`, and parsed the trailers with `git interpret-trailers`. The
  commit message and trailers matched the supplied candidate.
- **Phase 2:** Read the complete diff, `--numstat`, local register
  definitions, and all SFCSR writes. A compiled harness exercised the
  actual `init_hw()` and `rt_set_cs()` bodies with mocked register I/O.
  All **56 cases per revision** passed, confirming the old behavior and
  checking the patched idle state, both line levels, preservation of
  unrelated bits, and invalid-index handling.
- **Phase 3:** Blamed the callback and probe lines, inspected the
  introducing commit, and checked ancestry against v5.11, v5.12-rc1, and
  `HEAD`. Ran file-limited history, author, and subject searches,
  checked the accessor definition, and read `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both
  revisions and their replies. Direct web fetches of the mail failed, so
  I retrieved the messages with `b4` and `lei`. Initial `lei` output and
  limit options were rejected; corrected queries completed. Checked the
  board-support commit, board DTS, and parent controller DTS from
  OpenWrt source after the web viewer missed those pages.
- **Phase 5:** No semcode tool was available. Traced platform probe, DT
  enumeration, registration, setup, polarity handling, and message
  transfer in local source. Checked the corresponding select-mask
  pattern in the ath79 driver.
- **Phase 6:** Verified the tag, Makefile version, blob identity, and
  clean apply. Built the patched object in isolation and confirmed it
  was a 32-bit big-endian MIPS32r2 ELF object. Its source hash matched
  the candidate. The reviewed checkout files had no tracked
  modifications.
- **Phase 7:** Read the driver build rule, MIPS Kconfig, SPI maintainer
  entry, binding, OF match table, and the latest 20 path-limited SPI
  subsystem commits.
- **Phase 8:** Checked the controller allocator’s default of one, both
  registration bounds checks, the sysfs attribute permissions, and the
  board’s CS1 flash description. These establish the trigger and loss of
  access.
- **Phase 9:** Read the checked-out stable rules, measured the
  contextual diff, and checked the candidate’s mainline ancestry.
  **Unverified:** electrical behavior on a physical switch running this
  checkout, the number of affected users, and independent datasheet
  confirmation of the author’s MMIO-only `CHIP_SEL` statement. The
  verdict rests on the verified registration and register-state defects.

**YES**

 drivers/spi/spi-realtek-rtl.c | 36 +++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/drivers/spi/spi-realtek-rtl.c b/drivers/spi/spi-realtek-rtl.c
index e1c40ff2e49d3..7b250b447abfd 100644
--- a/drivers/spi/spi-realtek-rtl.c
+++ b/drivers/spi/spi-realtek-rtl.c
@@ -18,7 +18,6 @@ struct rtspi {
 #define RTL_SPI_SFCSR_CSB0		BIT(31)
 #define RTL_SPI_SFCSR_CSB1		BIT(30)
 #define RTL_SPI_SFCSR_RDY		BIT(27)
-#define RTL_SPI_SFCSR_CS		BIT(24)
 #define RTL_SPI_SFCSR_LEN_MASK		~(0x03 << 28)
 #define RTL_SPI_SFCSR_LEN1		(0x00 << 28)
 #define RTL_SPI_SFCSR_LEN4		(0x03 << 28)
@@ -29,17 +28,31 @@ struct rtspi {
 #define REG(x)		(rtspi->base + x)
 
 
-static void rt_set_cs(struct spi_device *spi, bool active)
+static void rt_set_cs(struct spi_device *spi, bool level)
 {
 	struct rtspi *rtspi = spi_controller_get_devdata(spi->controller);
-	u32 value;
+	unsigned int cs = spi_get_chipselect(spi, 0);
+	u32 cs_mask, value;
+
+	switch (cs) {
+	case 0:
+		cs_mask = RTL_SPI_SFCSR_CSB0;
+		break;
+	case 1:
+		cs_mask = RTL_SPI_SFCSR_CSB1;
+		break;
+	default:
+		return;
+	}
 
-	/* CS0 bit is active low */
 	value = __raw_readl(REG(RTL_SPI_SFCSR));
-	if (active)
-		value |= RTL_SPI_SFCSR_CSB0;
+
+	/* CSBx is active low */
+	if (level)
+		value |= cs_mask;
 	else
-		value &= ~RTL_SPI_SFCSR_CSB0;
+		value &= ~cs_mask;
+
 	__raw_writel(value, REG(RTL_SPI_SFCSR));
 }
 
@@ -138,11 +151,9 @@ static void init_hw(struct rtspi *rtspi)
 	value |= RTL_SPI_SFCR_RBO | RTL_SPI_SFCR_WBO;
 	__raw_writel(value, REG(RTL_SPI_SFCR));
 
-	value = __raw_readl(REG(RTL_SPI_SFCSR));
-	/* Permanently disable CS1, since it's never used */
-	value |= RTL_SPI_SFCSR_CSB1;
-	/* Select CS0 for use */
-	value &= RTL_SPI_SFCSR_CS;
+	/* CHIP_SEL is only used in MMIO mode; CSB0/CSB1 are active low. */
+	value = 0;
+	value |= RTL_SPI_SFCSR_CSB0 | RTL_SPI_SFCSR_CSB1;
 	__raw_writel(value, REG(RTL_SPI_SFCSR));
 }
 
@@ -171,6 +182,7 @@ static int realtek_rtl_spi_probe(struct platform_device *pdev)
 	ctrl->flags = SPI_CONTROLLER_HALF_DUPLEX;
 	ctrl->set_cs = rt_set_cs;
 	ctrl->transfer_one = transfer_one;
+	ctrl->num_chipselect = 2;
 
 	err = devm_spi_register_controller(&pdev->dev, ctrl);
 	if (err) {
-- 
2.53.0

