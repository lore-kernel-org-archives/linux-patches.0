Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874537;
	b=Aqf5REf9gKWbw7X+K1LGUxRMiaPm/9k5thmep2HzjeMemoDZrKIi0i5MAGLFdFo7rvgN
	 /FD/DnfyYYC1svx0aoMD0P+E+CKSCUJVaO/pr+HDxX29U/IDOc6xkCMM55PHdOFhwT7af
	 ODPbdXbttHULEuv8ojcR8vJUnId0YeCA2b5l3zLDMtJzhd5uQcFmf8YMlTBgH00/kTyNr
	 Z3I0IivM1YhDcEkzWLkRGm/LeNx6xT3MHNt51OE34cjcmdmcEdakWUelj2rzHLbl5ukHt
	 Ul96IU6aY9ctp8tnCbCF+GNyRSRyj22w9uWI17lZDAqUephm+57TIxR4idunW+7a+XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=m29i8KYvE19KuOQzNtalgEwW8F7YpcW2aOot0Xy1oiY=;
	b=w0igtYqlrEaq9fvtw466ivF5NcvYoKq3vC8kpUYHONxWYn6IO1F+2AyybQ1o1Z1W5zZU
	 HA1Qyadrrij8S2bymNjRVo6LjUUkMrM0sX+6gLOhDvAzX1n42juMfhKHGBG6OmKakKgD9
	 A4ecp69eMh2Nxa7DdAcHS/RfrQB1jlaTYeF3zOaQdaOMHZYdetPkQ2CsOSu56kknfBODH
	 L+SvJIHJ+PMkI1ssGi8X3gAdHPFG5bduF8yUf5ccl1rzPySchGV9rDOnLtGeSAuJslqfU
	 brzEqcsj4Jk0PnV8WvBJADMX7FyxWKapIb3ea45p2DjaYxLvgGGQMCcfao1rLE0vL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFkz0uF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4EE61273C2;
	Mon, 21 Dec 2026 17:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFkz0uF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C5C1F000E8;
	Mon, 21 Dec 2026 17:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874537;
	bh=m29i8KYvE19KuOQzNtalgEwW8F7YpcW2aOot0Xy1oiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lFkz0uF3u80g74rylf7vuaUId2C+4SM1mIGJFeOXzU8YdAhzzYzpKjwoGF2ZhFJdp
	 0M9xkEiw1Qfi5dctCBTrGUAl+CmoKxyYtfVZwm83VhUVgk6oukAmeXpgR3pxjD0mzc
	 N5HQcHf6Pi8ilWzd1aiTqRG7n2a4Hjvd9aSoLIH/iOyQwtfV7ALfNm2mVq/17n7JbR
	 uV7qNeB3U5MjXAi/SUgdoQmNQj2LufQivWb3aipTyjP8EAO675+KgtaygAn+55NK+I
	 JNBE9jGXQbYZdLsL5UUMyH6J6TDjtM9YyLAzuQpBsx4jmaudlcTppf+jwRsP1uHSb7
	 FXp5VujCCGuXw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ziyang Huang <hzyitc@outlook.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] spi: spi-qpic-snand: reject when no enough OOB space
Date: Mon, 21 Dec 2026 12:00:39 -0500
Message-ID: <20261221171316.1184659-724-sashal@kernel.org>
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

From: Ziyang Huang <hzyitc@outlook.com>

[ Upstream commit 2a252105e03411e9a5fed78ad4a99e3b6dc98afd ]

Print a clear error when the flash doesn't have enough space, instand of
return -EBADMSG silently in read or write functions.

ECC4 requires 64B OOB space.
ECC8 requires 80B OOB space.

Signed-off-by: Ziyang Huang <hzyitc@outlook.com>
Link: https://patch.msgid.link/SEYPR01MB5882463D860A9670617D5834C9A72@SEYPR01MB5882.apcprd01.prod.exchangelabs.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2a252105e034` to the checked-out Linux v7.3.6 tree.** The
QPIC SPI-NAND driver accepts ECC layouts that exceed the flash page’s
physical capacity. The local chip table contains a concrete example: the
Macronix MX35LF2GE4AD has 2,048 data bytes and 64 out-of-band (OOB)
bytes, but its 8-bit ECC requirement produces a QPIC layout needing 80
OOB bytes. The patch rejects that configuration before MTD registration.
It applies cleanly, compiles, and passed twelve host-side geometry
tests. [Chip definition](/home/sasha/linux-
cve/drivers/mtd/nand/spi/macronix.c:204) · [Local ECC
initializer](/home/sasha/linux-cve/drivers/spi/spi-qpic-snand.c:256)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `spi: spi-qpic-snand`. Action verb `reject`. The
intent is to diagnose insufficient OOB space during ECC initialization.
|
| 1.2 | The complete trailers are `Signed-off-by: Ziyang Huang
<hzyitc@outlook.com>`, the `Link:` to the v2 submission, and `Signed-
off-by: Mark Brown <broonie@kernel.org>`. There are no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc` trailers.
[Original Link trailer](https://patch.msgid.link/SEYPR01MB5882463D860A96
70617D5834C9A72@SEYPR01MB5882.apcprd01.prod.exchangelabs.com) |
| 1.3 | The author reports late `-EBADMSG` failures on reads or writes.
The body gives 64-byte and 80-byte OOB requirements, without naming a
page size, affected release, device, or reproducer. The code confirms
those figures for 2 KiB pages and confirms the error on ECC reads. The
write-side errno remains unverified. |
| 1.4 | The subject describes a correctness fix. The diagnostic is only
part of it: the new branch stops the driver from publishing an
impossible layout. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/spi/spi-qpic-snand.c`, one hunk, **9
additions and 0 deletions**. Only `qcom_spi_ecc_init_ctx_pipelined()`
changes. |
| 2.2 | Previously, initialization calculated the codeword size and
immediately installed the OOB layout. The new branch compares `cw_size *
cwperpage` with `writesize + oobsize`. If the required size is larger,
it logs both sizes and returns `-EINVAL` through `err_free_ecc_cfg`,
before installing the layout or replacing the BAM transaction. Equality
passes. |
| 2.3 | This fixes missing geometry validation. Each 512-byte data step
occupies `516 + 7 + 4 + 1 = 528` bytes with ECC4, or `516 + 13 + 2 + 1 =
532` with ECC8. The OOB cost is therefore **16 or 20 bytes per step**.
On a 2 KiB/64-byte chip with ECC8, the existing layout callback also
calculates an ECC region starting at offset 65 and subtracts that offset
from 64 into an unsigned length. The layout is demonstrably invalid
before considering any hardware error. [ECC geometry](/home/sasha/linux-
cve/drivers/spi/spi-qpic-snand.c:306) · [OOB region
calculation](/home/sasha/linux-cve/drivers/spi/spi-qpic-snand.c:211) |
| 2.4 | The comparison uses the driver’s existing codeword calculation
and scales with page size. The local error label frees the OOB buffer
and ECC allocation. Although `nand->ecc.ctx.priv` was assigned earlier,
the SPI-NAND failure path skips the ECC cleanup callback, so it does not
free that allocation twice. [Driver unwind](/home/sasha/linux-
cve/drivers/spi/spi-qpic-snand.c:419) · [Probe
unwind](/home/sasha/linux-cve/drivers/mtd/nand/spi/core.c:1970) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and the introducing diff trace the unchecked calculation
and layout installation to `7304d1909080`, which added the driver.
Ancestry checks place it in v6.15-rc1 and v6.15, after v6.14, and
confirm it is an ancestor of local `HEAD`. `913bf8d50cbd` subsequently
added ECC8. |
| 3.2 | There is no `Fixes:` target to follow. The introducing commit
was identified independently by blame and inspection. |
| 3.3 | Relevant local changes include `65cb56d49f6e` for ECC property
validation, `5504e50ffbcf` for OOB buffer cleanup, and `ed4b52b24c55`
for automatic strength upgrades. None checks whether the final codewords
fit the page. |
| 3.4 | The path-limited author search found this candidate in Ziyang
Huang’s SPI history through the candidate commit and no earlier SPI
commit by that author in local `HEAD`. `MAINTAINERS` lists Mark Brown as
SPI maintainer. [SPI maintainership](/home/sasha/linux-
cve/MAINTAINERS:25838) |
| 3.5 | The calculation, fields, and cleanup label used by the hunk all
exist locally. The neighboring upstream read-helper refactor is outside
the changed function. No prerequisite backport was identified. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v2 by patch ID. `b4 dig -a` found v1 on August
16 and v2 on August 17, 2026. V2 dropped an unrelated end-of-file blank-
line deletion. The guard itself was identical. Mark Brown’s reply
records upstream application. Neither retrieved thread contains a NAK,
technical objection, or stable nomination. [v1
submission](https://lists.openwall.net/linux-kernel/2026/08/16/354) ·
[v2 discussion](https://lore-kernel.gnuweeb.org/linux-spi/SEYPR01MB58824
63D860A9670617D5834C9A72%40SEYPR01MB5882.apcprd01.prod.exchangelabs.com/
T/) |
| 4.2 | `b4 dig -w` listed the author, driver author
`quic_mdalam@quicinc.com`, contributor `j4g8y7@gmail.com`, Mark Brown,
`linux-spi`, and `linux-kernel`. Brown’s reply confirms maintainer
involvement. The thread contains no independent test report. |
| 4.3 | The `Link:` leads to the patch submission. I found the author’s
I/O failure description, but no separate device report, hardware test
log, or affected-user count. |
| 4.4 | Brown identifies this as a one-patch submission. Huang
separately proposed changing the **default ECC selection**. That
proposal edits how strength is chosen. The candidate validates the
strength already chosen and works independently. [Separate default-
selection proposal](https://lists.openwall.net/linux-
kernel/2026/08/16/360) |
| 4.5 | Direct lore search requests returned HTTP 403. The stable
archive mirror returned no exact-subject match. A broader driver-and-
errno search returned release and review summaries. I found no stable-
specific technical objection or nomination for this guard. [Stable
archive subject search](https://lore-
kernel.gnuweeb.org/stable/?q=s%3A%22reject+when+no+enough+OOB+space%22)
|

### Phase 5 — Call paths and reachability

| Step | Record: |
|---|---|
| 5.1 | The sole modified function is
`qcom_spi_ecc_init_ctx_pipelined()`. It is registered as the QPIC on-
host ECC engine’s `.init_ctx` callback. [Callback
table](/home/sasha/linux-cve/drivers/spi/spi-qpic-snand.c:490) |
| 5.2 | The caller chain is `spinand_probe()` → `spinand_init()` →
`nanddev_ecc_engine_init()` → `nanddev_find_ecc_configuration()` →
`nand_ecc_init_ctx()` → QPIC `.init_ctx`. It runs during flash probe.
[SPI-NAND probe](/home/sasha/linux-cve/drivers/mtd/nand/spi/core.c:2071)
· [NAND configuration](/home/sasha/linux-
cve/drivers/mtd/nand/core.c:406) · [Callback
dispatch](/home/sasha/linux-cve/drivers/mtd/nand/ecc.c:112) |
| 5.3 | The initializer allocates the ECC context and OOB buffer. A
fitting geometry proceeds to `mtd_set_ooblayout()` and BAM transaction
setup. Rejection invokes `dev_err()` and the existing allocation
cleanup. |
| 5.4 | An initialization error propagates out of `spinand_probe()`
before `mtd_device_register()`. On the old I/O path, regular MTD reads
reach `spinand_read_page()`, and QPIC read completion returns `-EBADMSG`
for a recorded uncorrectable ECC failure. The same completion function
immediately returns zero for writes and raw requests. [MTD
registration](/home/sasha/linux-cve/drivers/mtd/nand/spi/core.c:2075) ·
[QPIC completion](/home/sasha/linux-cve/drivers/spi/spi-qpic-
snand.c:470) |
| 5.5 | The sibling Qualcomm raw-NAND driver already gives
`nand_ecc_choose_conf()` an explicit per-page OOB budget and rejects an
invalid selection. [Raw-NAND attach](/home/sasha/linux-
cve/drivers/mtd/nand/raw/qcom_nandc.c:1390) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
Makefile agrees. The unchecked transition from geometry calculation to
layout installation is present. [Local source](/home/sasha/linux-
cve/drivers/spi/spi-qpic-snand.c:343) |
| 6.2 | `git apply --check --verbose` succeeded with a one-line offset.
An independent application to a temporary copy succeeded with zero fuzz.
The patched driver compiled to an object containing both the callback
and the new diagnostic. No backport edits were needed. |
| 6.3 | Source inspection and path-limited history found no equivalent
guard. In particular, the local rule that upgrades ECC to 8 bits when
OOB is at least 128 bytes does not account for page size. A 4 KiB page
needs **160** OOB bytes at ECC8. [Local strength
selection](/home/sasha/linux-cve/drivers/spi/spi-qpic-snand.c:285) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** in deployment scope. This is the Qualcomm QPIC
SPI-NAND controller’s pipelined ECC path, gated by
`CONFIG_SPI_QPIC_SNAND`. The IPQ9574 reference-board firmware explicitly
selects this engine. [Kconfig](/home/sasha/linux-
cve/drivers/spi/Kconfig:991) · [Board configuration](/home/sasha/linux-
cve/arch/arm64/boot/dts/qcom/ipq9574-rdp-common.dtsi:249) |
| 7.2 | The subsystem and driver are active. The last twenty local SPI
commits include QPIC fixes for bad-block-marker handling, read-location
registers, and the controller version flag. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are those whose SPI-NAND flash uses QPIC host ECC
with an oversized selected layout. In addition to the 2 KiB Macronix
example, the local MX35LF4GE4AD entry specifies a 4 KiB page, 128 OOB
bytes, and ECC8 per 512 bytes. Both are concrete chip geometries.
Deployment of either on a particular QPIC board remains unverified.
[Macronix entries](/home/sasha/linux-
cve/drivers/mtd/nand/spi/macronix.c:204) |
| 8.2 | The check is deterministic on each affected probe. Its inputs
come from detected flash geometry, chip ECC requirements, firmware
settings, and the driver’s strength-selection rule. Ordinary
unprivileged MTD I/O does not select these probe-time inputs. Fleet
prevalence is unknown. |
| 8.3 | **HIGH for the affected flash device.** The old driver can
publish an invalid OOB layout and report uncorrectable ECC on reads. I
found no evidence establishing a kernel crash, persistent data
corruption, or security impact from this issue. |
| 8.4 | **High benefit for affected devices, low backport risk.** Exact-
fit and larger layouts pass. The operational trade-off is that a
rejected flash device is unavailable through MTD, including for raw
access. A 4 KiB/128-byte device also fails if the existing driver
upgrades a requested ECC4 configuration to ECC8. One pre-existing
teardown concern applies to rejected probes: on-host lookup takes a
device reference, while the generic put checks `ctx.conf.engine_type`,
which QPIC does not set. The driver does free both of its own
allocations. [Engine reference acquisition](/home/sasha/linux-
cve/drivers/mtd/nand/ecc.c:696) · [Generic release
condition](/home/sasha/linux-cve/drivers/mtd/nand/core.c:386) |

### Phase 9 — Synthesis

**9.1 Record:** The affirmative evidence is the invalid layout
demonstrated from local code and chip definitions, the verified ECC
read-error path, and a nine-line guard that applies and builds cleanly.
The costs are loss of raw access on rejected devices and use of the
existing probe unwind. Physical QPIC behavior, write-side `-EBADMSG`,
and deployment frequency remain unverified. The decision rests on the
demonstrated geometry error.

**9.2 Record:** The six requested stable criteria give the following
results. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exact size comparison,
successful object build, and twelve host-side tests of the patched
initialization logic. Hardware testing remains unverified. |
| Fixes a real bug affecting users | PASS | Real chip definitions select
layouts larger than the available page. The old code can advertise an
invalid ECC region. |
| Important issue | PASS | ECC reliability and availability of the
affected storage device. |
| Small and contained | PASS | Nine added lines in one driver
initialization function. |
| No new feature or API | PASS | Validates an existing configuration
using an existing error path. |
| Applies to the local tree | PASS | Clean application to v7.3.6 with no
prerequisite or adjustment. |

**9.3 Record:** No exception category is needed. This qualifies as a
driver correctness fix.

**9.4 Record:** Backport the candidate unchanged to v7.3.6.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Matched the supplied subject and blob IDs to upstream
`2a252105e03411e9a5fed78ad4a99e3b6dc98afd`. Read the full message and
trailers with `git show`. |
| 2 | Inspected the hunk, numstat, ECC constants, region types,
initializer, and error label. Derived the per-step footprint and checked
the unsigned region calculation. |
| 3 | Ran line-limited blame, path-limited file, symbol, and author
histories, and inspected the original driver and related changes. Used
`git merge-base --is-ancestor` to verify introduction and local
ancestry. Checked `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Read the v1 and v2 thread
mailboxes, compared their diffs, and checked the separate ECC-selection
proposal. Recovered the blocked lore search through the archive mirror.
|
| 5 | Semcode was unavailable. Used source searches and direct reads to
trace callback registration, probe, error unwind, MTD reads, completion,
and the sibling raw-NAND implementation. |
| 6 | Verified the tag, Makefile, driver blob, clean applicability,
zero-fuzz application, and object build. Checked the compiled callback
symbol and diagnostic. The initial sandbox and temporary patch run
encountered exhausted `/tmp` inodes. Both checks were retried
successfully. The checked-out driver was untouched. |
| 7 | Read the driver’s Kconfig entry, compatible match and board
firmware, and the twenty most recent path-limited subsystem commits. |
| 8 | Ran twelve host-side cases against the extracted patched
initialization logic with kernel services stubbed. Cases covered one
byte below, exactly at, and one byte above the 2 KiB ECC4/ECC8 and 4 KiB
ECC8 thresholds, both Macronix geometries, and the local automatic
strength upgrade. All passed. Rejections logged once and freed both
allocations. Separately traced the generic engine-reference handling in
source. |
| 9 | Compared the results with the checked-out stable rules. The build
was an x86-64 object compile; the runtime tests exercised geometry and
cleanup on the host. No physical flash I/O or write-side errno was
verified. |

**YES**

 drivers/spi/spi-qpic-snand.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index efea3657a6d70..a02fcc3299a87 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -344,6 +344,15 @@ static int qcom_spi_ecc_init_ctx_pipelined(struct nand_device *nand)
 	ecc_cfg->cw_size = ecc_cfg->cw_data + ecc_cfg->bytes;
 	bad_block_byte = mtd->writesize - ecc_cfg->cw_size * (cwperpage - 1) + 1;
 
+	if ((ecc_cfg->cw_size * cwperpage) > (mtd->writesize + mtd->oobsize)) {
+		dev_err(snandc->dev,
+			"Current ECC settings require %d bytes, but the flash only has %d+%d bytes.\n",
+			(ecc_cfg->cw_size * cwperpage), mtd->writesize,
+			mtd->oobsize);
+		ret = -EINVAL;
+		goto err_free_ecc_cfg;
+	}
+
 	mtd_set_ooblayout(mtd, &qcom_spi_ooblayout);
 
 	/*
-- 
2.53.0

