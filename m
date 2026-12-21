Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873727;
	b=QCz0x6li001+5TxBzXd4yxYHwTUryqsuGtDsaShJDqPEenX3+VmTzSlNWwH3qYDsPqmR
	 Jp+YdOnVRh6wDF+x8vOzcSuXA6yeQlyq5qmp7GoxCoHYz3yo/6wOc5iIX6h6t7hQkbOZE
	 HbNmjCPBFb5q6brgStWoEdbXMy9S8yVF6PwkYn9hOC86xdt0nvYyYLhZI+7M13Uq6i3LC
	 /hB5VtV9nquG+VrAgyb9JX3rNTvU6qE/LsyuiVjxdBvGGb1+cpPlf/fqWrbHwaFIXd+aK
	 OYsY+cjnsW2cbux2dHrx/loM+LIgWONcdQYKCZvAwxuxKAlTIvabEzLbIHvBfAvw6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=VSuw+Gsgs8EzVzRm7Sb44C0TlALQ25B4Xz/ss08+Sjs=;
	b=mtlLeMUJozDDRe4Ft/12aUMdV9duxOE/khSDt5CGGn7lvM/Rix4K+dYSKq7zqahwRi0/
	 7HGhEQHivXwglAyy28ZLhb5ijPr55SH493XqV/pmGnc73NM7eKGqHBmNIdDQveIJgQZvP
	 5GoouE0Ll6ZWcEvjX+0EeIF/wu1STbayjJVexbDAxOeUGnTS5krphq/ikxDmkMnAAXQbG
	 Urm8XmZC1pkqaUrRoaILBPjRV2bI2S0zQd7kIARTKffz4sRcA8H92+PkzrdWoRrbwTtdc
	 FJFpF1GePRk5Kx/MH9LMvgkw0UseXcz9KV4rQU2W521NKbyot2vNUfcXqN7417JFuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMNO4rjJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C41607FD43;
	Mon, 21 Dec 2026 17:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMNO4rjJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DB0F1F000DC;
	Mon, 21 Dec 2026 17:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873727;
	bh=VSuw+Gsgs8EzVzRm7Sb44C0TlALQ25B4Xz/ss08+Sjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AMNO4rjJ1uxfqAmugmqQfNo46ZfwJrEmcJuTcaBCAocWM7qYAZDbOt28iSpBRU28e
	 Swy7GTcnhADERrwGdlZohURbym+/00qptIn1QeoU7pR9Wp3163liC+z2/rj+aWtVZw
	 JqbHzRVNra6cf4LAv8MddGMPRvMbZPE5djGnOXtm6Ykx6KAydYUZprDiQTdu+YXdOF
	 qPxCGADTnlwRy7slNeaKKPTt60+UBkdY2A0JJLbtrU27eqx3K11xl9TmyjWaRo6nOU
	 lR6qX7nEjKKzK53JWhkmwDAmcrkJWYC1mMrXtIxtKnpia8x4uh9YFxEjR8rlgaCEmZ
	 htwP66nuJp3nw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] spi: cadence-qspi: Prevent SPI NAND continuous reads
Date: Mon, 21 Dec 2026 11:53:24 -0500
Message-ID: <20261221171316.1184659-289-sashal@kernel.org>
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

From: Miquel Raynal <miquel.raynal@bootlin.com>

[ Upstream commit 3716c71d1c7783c6d731092403eb9f44c2a3a995 ]

TI AM62Ax errata i2351, entitled "OSPI: Direct Access Controller (DAC)
does not support Continuous Read mode with NAND Flash", explains that
the CS can be deasserted almost at any time during a transfer (basically
there is an interconnect arbitration every 1023 byte). This is an
expected internal behaviour of the controller, but this leads to
spurious CS deasserts. These are totally forbidden during SPI NAND
continuous read transfers, because they indicate an end of transfer and
the continuous read is then stopped on the flash side.

I initially tried to query the flash type and geometry to decide whether
to apply a spi message size limit (there is a spi helper for that) but
we cannot reliably get up to the MTD structure to discriminate if it is
a NOR or a NAND we are playing with (it is not relevant to limit SPI NOR
transfers, they are not affected). If we actually take this path, what
limitation shall we enforce? The errata mentions 1023B, this is super
low, less than a typical page size (about 2k or 4k, for most of them),
so this is not usable. On my side, I only observed this problem on a
2-page read in octal DTR mode with more than 12 dummy cycles. The
writesize summed with the oobsize could be a relevant boundary, but it
is still quite arbitrary. Hence, I opted for implementing a controller
capability flag, which then is used to decide whether the SPI NAND
continuous read feature can be enabled.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://patch.msgid.link/20261001-winbond-v7-0-rc1-cadence-cont-read-v2-1-703e040b2d07@bootlin.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Backport analysis: spi: cadence-qspi: Prevent SPI NAND continuous
reads (upstream 3716c71d1c778, merged for v7.4)

**Local tree:** v7.3.6 (`git describe HEAD`, Makefile 7/3/6)

### Phase 1: Commit message forensics
- **1.1** Subsystem `spi: cadence-qspi`. Verb "Prevent". It works around
  a hardware erratum: SPI NAND continuous reads must not run on TI AM6x
  OSPI.
  Record: [spi/cadence-qspi] [prevent] [disable SPI NAND continuous read
  on TI am654-ospi because of erratum i2351]
- **1.2 Tags:**
  - Signed-off-by Miquel Raynal (the MTD/NAND maintainer; he applies to
    nand/next and created the `mtd/spi-mem-cont-read-for-7.2` tag).
  - Signed-off-by Mark Brown (SPI maintainer).
  - Link to the v2 posting.
  - No Fixes:, Reported-by:, Tested-by: or Cc: stable.
- **1.3 Bug:**
  - TI erratum i2351 says the OSPI DAC "does not support Continuous Read
    mode with NAND Flash".
  - The controller can drop CS during interconnect arbitration, roughly
    every 1023 bytes.
  - A CS deassert ends a SPI NAND continuous read, so the host then
    reads garbage.
  - The author reproduced it with a W35N chip on this controller in
    8D-8D-8D mode with extended dummy cycles: the first 6144 of 8192
    bytes were correct and the rest read as 0xFF.
  - Failure mode: silently wrong read data.
- **1.4** This is not a hidden fix. It is an explicit hardware-erratum
  workaround.

### Phase 2: Diff analysis
- **2.1** One file, `drivers/spi/spi-cadence-quadspi.c`, +8/-0.
  - Adds a new const `cqspi_am654_mem_caps`.
  - Adds a compatible check in `cqspi_probe()`.
  - Scope: single-file, surgical.
- **2.2** Before: every Cadence instance got `{dtr, per_op_freq}`.
  After: `ti,am654-ospi` instances get the same two plus
  `no_cs_assertion = true`. Probe path only.
- **2.3** Category (h), a hardware workaround or quirk.
  - The flag has exactly one consumer in this tree:
    `spinand_cont_read_init()` at `drivers/mtd/nand/spi/core.c:998`.
  - With the flag set, that function no longer sets
    `cont_read_possible`.
  - SPI NAND then falls back to ordinary page-by-page reads.
- **2.4** The fix is obviously correct: `dtr` and `per_op_freq` are
  copied unchanged, so only the new flag differs. Regression risk is
  very low.
  - SPI NOR is unaffected because only the spinand core reads the flag.
  - The only cost is losing the continuous-read speed-up on TI SoCs.

### Phase 3: Git history
- **3.1** What exposes the bug is the continuous-read support, not the
  line being changed:
  - Core continuous read: 631cfdd0520d1, nand/for-6.12.
  - Macronix: 11813857864f4, 6.12.
  - Winbond W35NxxJW: 5e85bff62bccf, 7.2.
  - Winbond W25NxxJW: e1ff8802ac57a, 7.2.
  - The capability itself is 38fbe4b3f66e5 (`mtd/spi-mem-cont-read-
    for-7.2`) and its spinand consumer is 9e3997d3ab661 (nand/for-7.2).
    Both are in this tree.
- **3.2** No Fixes: tag. Functionally, this completes 38fbe4b3f66e5 and
  9e3997d3ab661, which are present here.
- **3.3** This was v1 patch 4/4 of the March 2026 series. Patches 1–3
  landed in 7.2. Patch 4 fell through the cracks:
  - Mark said "they don't apply to even v7.3-rc1".
  - It was resent as v2 on 2026-10-01 and applied for v7.4.
  - Without it, 7.2 and 7.3 ship the flag with no controller setting it
    (`grep` finds no setter in `drivers/spi`).
- **3.4** The author is the NAND maintainer and wrote the whole series.
- **3.5** All prerequisites (struct field,
  `spi_mem_controller_is_capable()` check in spinand) are present. `git
  apply --check` succeeds cleanly on v7.3.6.

### Phase 4: Mailing list
- **4.1**
  - `b4 dig -a` found v1 (2026-03-26, 4-patch series) and v2
    (2026-10-01, this patch alone).
  - The code in v1 4/4 matches v2.
  - Mark Brown applied v2 on 2026-10-13. No NAKs.
  - On 2026-09-28 Miquel warned: "Without these, people using this
    controller with continuous read capable devices may observe spurious
    issues hard to debug".
- **4.2** Santhosh Kumar K of TI pinged on 2026-06-10 asking why it had
  not been picked up, so the SoC vendor wants it. Michael Walle reviewed
  patch 1 of v1.
- **4.3** The bug comes from the TI erratum (sprz544c) plus the author's
  own reproduction. There is no external user report.
- **4.4** Patches 1–3 are already in this tree. This is the last piece.
- **4.5** A lei search found no stable-list discussion of this patch.

### Phase 5: Semantic analysis
- **5.1** Touches `cqspi_probe()` and a new const struct.
- **5.2** Effect path: `cqspi_probe` → `host->mem_caps` → spinand probe
  → `spinand_cont_read_init()` → `spinand_use_cont_read()` on every
  multi-page MTD read (UBI/UBIFS, `mtd_read`).
- **5.3** No new callees beyond `of_device_is_compatible()`, which the
  same function already uses for jh7110 and rzn1.
- **5.4** Ordinary filesystem or MTD reads of more than one page trigger
  it on affected boards. No special privilege is needed beyond normal
  file access.
- **5.5** The `ti,am654-ospi` compatible appears in AM62, AM62A,
  AM62P/J722S, AM64, AM65, J7200, J721E, J721S2 and J784S4 DTSI files.
  - `k3-am62a7-sk.dts` puts a `spi-nand` octal flash on OSPI.
  - The 7.3 W35N01JW entry has `cont_read_cache_octal_variants` starting
    with the 8D-8D-8D/24-dummy variant, which is the configuration the
    author saw corrupt.

### Phase 6: Local tree
- **6.1** The buggy combination exists here: Winbond continuous read
  (7.2), the capability (7.2) and the TI DTs. Macronix exposure exists
  since 6.12.
- **6.2** Applies cleanly (`git apply --check` passed). No conflicting
  churn.
- **6.3** No other fix for this is present. No driver sets
  `no_cs_assertion` in v7.3.6.

### Phase 7: Subsystem
- **7.1** SPI controller and SPI NAND storage. Peripheral to important:
  it affects TI K3 embedded platforms, which are widely used in
  industrial products.
- **7.2** The driver is actively maintained. It received many fixes in
  7.2 and 7.3.

### Phase 8: Impact and risk
- **8.1** Affected: TI K3 SoC users (`ti,am654-ospi`) with a continuous-
  read-capable SPI NAND (Winbond W35N/W25N, Macronix, GigaDevice).
- **8.2** Trigger: multi-page reads, a normal operation. It is timing-
  and arbitration-dependent, and was reproduced reliably in octal DTR
  with extended dummy cycles.
- **8.3** Failure: reads return 0xFF instead of the stored data. That is
  data corruption on read, which can break UBI/UBIFS and boot or rootfs
  on NAND. Severity HIGH.
- **8.4** Benefit is high for affected users. Risk is very low: an
  8-line probe-time flag that falls back to the pre-7.2 read path.

### Phase 9: Synthesis
**For backporting:**
- It is the missing final patch of a 7.2 series whose infrastructure is
  already in 7.3.6 but has no effect without it.
- Continuous reads on TI OSPI were newly exposed for Winbond in 7.2.
- It works around a documented vendor erratum, and the SoC vendor asked
  for it.
- It is tiny, applies cleanly, and the fallback is the conservative read
  path.

**Against:** no external user bug report, and the trigger is
configuration-dependent. It also gives up a performance feature on TI
SoCs, but that only reverts to the behaviour that applied before
continuous-read support for these chips.

**Unresolved:**
- I did not confirm which NAND part ships on AM62A7-SK.
- I did not reproduce the failure myself.

**Stable rules:**
1. Obviously correct and tested: PASS (the author tested on a W35N with
   this controller).
2. Fixes a real bug: PASS (erratum plus reproduction).
3. Important issue: PASS (silent read corruption).
4. Small and contained: PASS (+8 lines).
5. No new features or APIs: PASS (sets an existing capability).
6. Applies to the local tree: PASS (clean).

**Exception category:** hardware quirk or erratum workaround.

### Verification
- [Phase 1] Read the full commit message of 3716c71d1c778. Tags: two
  SoBs and a Link only.
- [Phase 2] Diff: +8 lines, one new const caps struct and a compatible
  check. `dtr`/`per_op_freq` unchanged.
- [Phase 3] `git describe --contains`:
  - 38fbe4b3f66e5 → `mtd/spi-mem-cont-read-for-7.2`.
  - 9e3997d3ab661 → nand/for-7.2.
  - 5e85bff62bccf and e1ff8802ac57a → nand/for-7.2.
  - 631cfdd0520d1 and 11813857864f4 → nand/for-6.12.
- [Phase 3] `grep no_cs_assertion`: defined at `include/linux/spi/spi-
  mem.h:402`, consumed only at `drivers/mtd/nand/spi/core.c:998`. No
  setter in `drivers/spi` in v7.3.6.
- [Phase 3] Checked upstream (origin/master, v7.4-rc5): no later commit
  references 3716c71d1c778 as fixed.
- [Phase 4] `b4 dig -a` found v1 4/4 (2026-03-26) and v2 (2026-10-01).
  Read both threads: Mark's "don't apply to v7.3-rc1", Miquel's warning
  about hard-to-debug issues, TI's ping, Mark's apply notice. No
  objections.
- [Phase 4] lei search turned up no stable-list discussion.
- [Phase 5] `git grep ti,am654-ospi`: nine K3 DTSI files.
  `k3-am62a7-sk.dts` has an octal `spi-nand` on OSPI.
- [Phase 5] `winbond.c`: W35N01JW has `cont_read_cache_octal_variants`
  with 8D-8D-8D/24 dummy first.
- [Phase 6] `git apply --check` of the upstream patch on v7.3.6: clean.
- UNVERIFIED: the exact NAND part on AM62A7-SK; whether other Cadence
  integrations (non-TI) are affected (the patch deliberately limits the
  flag to TI).

The patch is a small, low-risk erratum workaround. It completes a fix
series already in this tree, and it prevents silent read corruption on
TI K3 boards with continuous-read-capable SPI NAND, a combination this
tree already enables.

**YES**

 drivers/spi/spi-cadence-quadspi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index c31e225f240a8..d272b43d298f6 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -1741,6 +1741,12 @@ static const struct spi_controller_mem_caps cqspi_mem_caps = {
 	.per_op_freq = true,
 };
 
+static const struct spi_controller_mem_caps cqspi_am654_mem_caps = {
+	.dtr = true,
+	.per_op_freq = true,
+	.no_cs_assertion = true,
+};
+
 static int cqspi_setup_flash(struct cqspi_st *cqspi)
 {
 	struct platform_device *pdev = cqspi->pdev;
@@ -1798,6 +1804,8 @@ static int cqspi_probe(struct platform_device *pdev)
 	host->mode_bits = SPI_RX_QUAD | SPI_RX_DUAL;
 	host->mem_ops = &cqspi_mem_ops;
 	host->mem_caps = &cqspi_mem_caps;
+	if (of_device_is_compatible(pdev->dev.of_node, "ti,am654-ospi"))
+		host->mem_caps = &cqspi_am654_mem_caps;
 
 	cqspi = spi_controller_get_devdata(host);
 	if (of_device_is_compatible(pdev->dev.of_node, "starfive,jh7110-qspi"))
-- 
2.53.0

