Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873640;
	b=Df+T7fH6ajP6kdA+oMEw+dG9TSxKTNSwBO+5QDkjpz/lHFQKUIHoR3qrBD76ZgvVzWpu
	 7kpq1mcDlOznH9huO5UHupB+RtOVbnyQqsVo9jwyVjpEVti8LKdtyxSxXbzXZPkXcxWRL
	 RnsMj6NYvhgd4w4Dk6L6oocd6vo1B+kXvfnG2GBW3sw90E/kMMnw70D5Jf8Lwg1D4Hh4k
	 NieTg+fIm7p0+A0miPDE2QbcgFIcdPYL7yKYMMXRETQ5fSEIMai1BzvFGDCahvQAjDgCI
	 sgJUypJT+6fwWhlSUixtYdoWQAXURlMOItT0o02qa3zuysrycNiiT/bCeZVG5TFTYIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=L77loDlRFGVgSNjARhZ7kMnzYPnAJdtsq7KOVSnHFec=;
	b=geG+LsqRmod9QkWKN/HnHytlojPa4+dCKXM+xT9vIPIm5w85iV7AXcot3rpbU0h0Yy8K
	 BTLqOVGgv39YX8nQN6ZsTPP9Jd23idqIVcCof/yuuJUxMvqZTR4uV4tT7/ahe1rmax2No
	 V2uKD7BhTXW0z/MQWVamK358nyWy/k1HFDuKoHZrMXYMuSIf1SAji9fhsLV8g7YdE98AY
	 /LnH159sG6dybrF8PW5E+wPDoGrDIRKJbQTtnj3SaafXbEKh0QY2n3lB4AsSHNnG7H/K9
	 Tl2GTuZEyedGuK/XxAuc886eosw8b06p+3eVK8rDYLhH56lDkToa+qJzsg4mK0O0W6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="atQ/LVPd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADBD609BFF2;
	Mon, 21 Dec 2026 17:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atQ/LVPd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99B121F00AEC;
	Mon, 21 Dec 2026 17:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873640;
	bh=L77loDlRFGVgSNjARhZ7kMnzYPnAJdtsq7KOVSnHFec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=atQ/LVPdodQJKIFyxxNRDVHvbyzl/Ji7g758Pdw2f98gtmr9k5N0JCVke0hLzyjg7
	 ovQMLaoWX+V/LGr6NNN5hTWrOLAKDkIiYBH5OGr2Tn1tD7HymHY2fOMsXdoUFUkSAu
	 ukGbeweyYpfM/Mw1hy7slNc6z8YYc6nNUfv5dXKVYh9yBLhTD/YGrrnICmVBoWZd6M
	 C3oB6+sig6OwlFUz/Um6eW56Ml35yZYX2GAHarSQEEkuYWuPf+QpRcBNXeCht4oGlg
	 F4q/5zRplLbvo0Ujo2p6+awW8ssVa23O23tjFx+0dtMUYLG4AnWXrgJuvMrCQDPMPB
	 krhyA3Mfrr5XA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andrew Gaylard <ag@ffroot.co.za>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ulf.hansson@linaro.org,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] mmc: sunplus: initialise rd_crc_dly=1 for DDR modes
Date: Mon, 21 Dec 2026 11:52:36 -0500
Message-ID: <20261221171316.1184659-241-sashal@kernel.org>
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

From: Andrew Gaylard <ag@ffroot.co.za>

[ Upstream commit e16268a118e75cde4eda6bc5a95d8e959aec582c ]

After spmmc_controller_init() resets the controller, all timing
fields are zero.  The hs_en path initialises the write timing
delays (wr_cmd_dly, wr_dat_dly) but leaves the read side at zero.

In DDR52 mode, rd_crc_dly=0 causes the first write to fail with
CRC_TOKEN_CHECK_ERROR, triggering the auto-tuning retry loop and
causing a multi-second delay on the first cold-boot write.

Set rd_crc_dly=1 when enabling DDR mode to avoid this.

Tested on a LTPP3G2, booting via eMMC in DDR52 mode,
on linux-next-20260915.

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: backport to 7.3.y (YES). It's a small, low-risk hardware
timing fix for one SoC. The bug costs a multi-second stall on the first
eMMC write after a cold boot in DDR52 mode, but the auto-tuning retry
recovers and no data is lost.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `mmc: sunplus:`. The verb is "initialise",
  which is a hidden-fix verb. The stated intent is to program the read
  CRC delay to 1 when DDR mode is enabled.
- **1.2 Tags.**
  - Author SoB: Andrew Gaylard. Committer SoB: Ulf Hansson, the MMC
    maintainer.
  - There are no Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Link:
    or Cc: stable tags.
  - The body has an in-text "Tested on a LTPP3G2, booting via eMMC in
    DDR52 mode".
- **1.3 Body.**
  - After the controller reset every timing field is zero. The `hs_en`
    path sets the write delays but not the read delays.
  - In DDR52, `rd_crc_dly=0` makes the first write fail with
    CRC_TOKEN_CHECK_ERROR. That enters the auto-tuning retry loop and
    stalls the first cold-boot write for several seconds.
  - The author tested on real hardware (a Tibbo LTPP3G2 board, which
    uses the SP7021).
- **1.4 Hidden fix?** Yes. The patch sets a hardware timing register
  that was left at a value that does not work for DDR52 on the tested
  board.

Record: hardware timing fix for DDR modes; the symptom is CRC errors
plus a multi-second I/O stall on cold boot.

## Phase 2: Diff

- **2.1 Inventory.** One file, `drivers/mmc/host/sunplus-mmc.c`, +5/-0,
  in `spmmc_set_bus_timing()` inside the `if (ddr_enabled)` branch. It
  is a surgical, single-function change.
- **2.2 Before and after.** Before, DDR mode set only
  `SPMMC_SD_DDR_MODE` and `SPMMC_SD_READ_CRC_DELAY` (bits 22:20 of
  TIMING_CONFIG0) stayed at its reset value of 0. After, the patch does
  a read-modify-write that sets that field to 1. Non-DDR paths are
  unchanged.
- **2.3 Mechanism.** Hardware timing workaround (category h). I verified
  the auto-tuning path in `spmmc_check_error()` (lines 516-602 here):
  - A CRC_TOKEN_CHECK_ERROR whose token is not 0x5 does `rd_crc_dly++`.
  - On the first error, if tuning is enabled, it sets `cmd->retries =
    SPMMC_MAX_RETRIES` (64).
  - It soft-resets the controller and writes the incremented delays
    back.
  - So 0 turns into 1 only after a failed transfer and a retry. That is
    the stall the commit describes.
- **2.4 Quality.** The change uses the same read-modify-write pattern as
  the neighbouring `hs_en` hunk and `spmmc_execute_tuning()`, and
  `SPMMC_SD_READ_CRC_DELAY` already exists (line 137).
  - Side effect: `set_ios` in DDR mode now resets `rd_crc_dly` to 1 and
    drops any value tuning had learned. The `hs_en` path already does
    the same to the write delays, and the auto-tuning still adjusts
    afterwards.
  - Worst case for a board that really needs 0: `rd_crc_dly` is a 3-bit
    bitfield (line 152), so it wraps 7→0, and tuning reaches 0 within
    the 64 retries. That gives that board the same kind of recoverable
    delay this board has today, not a hard failure.

## Phase 3: Git history

- **3.1 Blame.** All 50 lines of `spmmc_set_bus_timing()` come from
  4e268fed8b186 ("mmc: Add mmc driver for Sunplus SP7021"), which
  entered in the v6.2 merge window. The bug has existed since the driver
  was added.
- **3.2 Fixes: tag.** None to follow. The implicit origin is
  4e268fed8b186, which is in this tree.
- **3.3 File history.** The only later changes are cleanups and probe
  fixes (117d73b184416, cf3f15b8c6601, dce6d8f985fa1, renames). No
  earlier fix touched these timing fields. The patch is standalone.
- **3.4 Author.** No other commits by Andrew Gaylard under drivers/mmc.
  He is a board user, not the driver maintainer. Ulf Hansson applied the
  patch.
- **3.5 Dependencies.** None. It uses only existing macros and the
  existing register.

## Phase 4: Mailing list

- **4.1** `b4 dig` found a single v1 at
  https://patch.msgid.link/20260917104959.662433-1-ag@ffroot.co.za. The
  thread has two messages: the patch, and Ulf's reply on 2026-09-29,
  "Applied for next, thanks!". There were no review comments, NAKs or
  stable nomination. He applied it to the next branch, not the fixes
  branch.
- **4.2** Recipients were linux-mmc, Ulf, and the original SP7021 driver
  authors (tonyhuang.sunplus, lhjeff911). Neither driver author replied.
- **4.3** No separate bug report. The author is the reporter.
- **4.4** It is a standalone single patch, not part of a series.
- **4.5** A `lei` search of 2026 postings that touch the file found only
  this thread. I found no stable discussion.

## Phase 5: Code semantics

- **5.1** The changed function is `spmmc_set_bus_timing()`.
- **5.2** Its only caller is `spmmc_set_ios()` (line 777). The MMC core
  calls that on card init, timing switches (`mmc_select_hs_ddr`), power
  cycles and resume.
- **5.3** It only does register reads and writes. There are no locks or
  allocations.
- **5.4** The path is reached on every boot of an SP7021 board with eMMC
  in DDR52 (or SD in UHS DDR50). The first write after init triggers the
  error and retry. It needs no userspace action, so it hits every such
  boot.
- **5.5** The `hs_en` branch already initialises the write delays the
  same way. The new code is the missing read-side counterpart.

## Phase 6: This tree

- **6.1** The tree is v7.3.6 (Makefile 7.3.6). The buggy code is
  identical to the pre-patch upstream code, and the driver has been here
  since v6.2.
- **6.2** `git apply --check` of the upstream patch applies cleanly.
- **6.3** No related fix is present. The commit is in v7.4-rc1, and I
  found no upstream follow-ups or reverts (checked origin/master and
  linux-next).

## Phase 7: Subsystem

- **7.1** MMC host driver for a single ARM SoC (Sunplus SP7021). This is
  peripheral.
  - The in-tree `sunplus-sp7021.dtsi` has eMMC pinmux but no MMC
    controller node, so users rely on vendor or out-of-tree DTs such as
    the LTPP3G2's.
- **7.2** The driver gets low, maintenance-only activity.

## Phase 8: Impact and risk

- **8.1 Who is affected.** SP7021 users running eMMC in DDR52 (or SD in
  DDR50).
- **8.2 Trigger.** Every cold boot, on the first write. It needs no
  privileges.
- **8.3 Severity.** MEDIUM. Each cold boot logs CRC errors and stalls
  I/O for several seconds. Per the author, the tuning loop then
  recovers, so the write does complete. There is no crash and no
  corruption.
- **8.4 Benefit and risk.** The benefit is moderate for the affected
  boards. The risk is very low: 5 lines, confined to the DDR branch of
  one driver for one SoC, and the worst case is recoverable by the
  existing tuning.

## Phase 9: Synthesis

**For:**
- Real, hardware-tested fix for a problem users see on every cold boot.
- The bug dates back to driver introduction (v6.2), so it is present
  here.
- Tiny and self-contained, with no dependencies, and it applies cleanly.
- Accepted by the MMC maintainer and in mainline since v7.4-rc1 with no
  follow-ups.

**Against:**
- Not crash, corruption or security class; it is latency plus logged
  errors.
- The maintainer routed it via next rather than fixes.
- Niche hardware.
- Tested on one board only.

**Unresolved:**
- Whether `rd_crc_dly=1` suits every SP7021 board and eMMC combination.
  Tuning makes a mismatch recoverable.
- The exact block-layer recovery path behind the "multi-second" stall.

**Stable rules:**

| # | Criterion | Result |
|---|---|---|
| 1 | Correct and tested | PASS (tested on LTPP3G2, obvious read-modify-
write) |
| 2 | Real bug | PASS (CRC error on every cold boot in DDR52) |
| 3 | Important | PASS, weak: hardware timing workaround for a user-
visible boot stall, not a crash |
| 4 | Small | PASS (+5 lines) |
| 5 | No new features | PASS |
| 6 | Applies to this tree | PASS (clean apply on v7.3.6) |

**Exception category:** hardware timing workaround for existing
hardware.

**Decision:** the fix misconfigures nothing new, cannot fail worse than
the current behaviour on any board, and removes a stall plus CRC errors
on every cold boot for DDR52 eMMC users. On this tree the tiny, well-
contained risk outweighs the modest severity, so it should be
backported.

## Verification
- [Phase 1] `git show e16268a118e75`: author Andrew Gaylard, committer
  Ulf Hansson, no Fixes/Reported-by/Cc stable tags, tested on LTPP3G2 in
  DDR52.
- [Phase 2] Read `spmmc_set_bus_timing()` (lines 251-298): DDR branch
  sets only `SPMMC_SD_DDR_MODE`; DDR timings keep `hs_en=1` from the
  initializer, so write delays are set and read delays are not.
- [Phase 2] Read `spmmc_check_error()`: CRC_TOKEN_CHECK_ERROR (token not
  0x5) does `rd_crc_dly++`, sets `cmd->retries=64`, soft-resets and
  writes the delays back.
- [Phase 2] `rd_crc_dly` is `u32 :3` (line 152), so increments wrap 7→0.
- [Phase 3] `git blame -L 251,300`: all 50 lines from 4e268fed8b186;
  `git describe --contains` gives `block-6.2-2022-12-19~24^2~29` (v6.2
  merge window).
- [Phase 3] `git log -- drivers/mmc/host/sunplus-mmc.c`: no prior change
  to these timing fields.
- [Phase 4] `b4 dig -c`, `-a` and `-w`: single v1, recipients linux-mmc,
  Ulf and the two driver authors. Thread mbox has 2 messages; Ulf
  replied "Applied for next, thanks!" with no review comments.
- [Phase 4] `lei q` on the file for 2026: only this thread, no stable
  discussion.
- [Phase 5] Only caller is `spmmc_set_ios()` (line 777);
  `spmmc_controller_init()` runs from probe (line 923) and resets the
  controller.
- [Phase 6] Makefile shows 7.3.6 / `git describe` gives v7.3.6; `git
  apply --check` succeeds; the commit is in v7.4-rc1 and rc2; no later
  commits to the file in origin/master or linux-next.
- [Phase 7] `git grep` of arch/arm/boot/dts/sunplus: eMMC pinmux only,
  no in-tree `sp7021-mmc` node.
- UNVERIFIED: the exact source of the multi-second delay (block-layer
  recovery versus retries), and whether the writes always complete in
  the end. This relies on the author's description.
- UNVERIFIED: whether `rd_crc_dly=1` is a controller-wide DDR
  requirement (for example, set in the vendor BSP) or specific to this
  board.

**YES**

 drivers/mmc/host/sunplus-mmc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mmc/host/sunplus-mmc.c b/drivers/mmc/host/sunplus-mmc.c
index 63279760239cd..e947c84eef943 100644
--- a/drivers/mmc/host/sunplus-mmc.c
+++ b/drivers/mmc/host/sunplus-mmc.c
@@ -294,6 +294,11 @@ static void spmmc_set_bus_timing(struct spmmc_host *host, unsigned int timing)
 		value = readl(host->base + SPMMC_SD_CONFIG0_REG);
 		value |= SPMMC_SD_DDR_MODE;
 		writel(value, host->base + SPMMC_SD_CONFIG0_REG);
+		/* DDR mode needs rd_crc_dly=1 */
+		value = readl(host->base + SPMMC_SD_TIMING_CONFIG0_REG);
+		value &= ~SPMMC_SD_READ_CRC_DELAY;
+		value |= FIELD_PREP(SPMMC_SD_READ_CRC_DELAY, 1);
+		writel(value, host->base + SPMMC_SD_TIMING_CONFIG0_REG);
 	} else {
 		value = readl(host->base + SPMMC_SD_CONFIG0_REG);
 		value &= ~SPMMC_SD_DDR_MODE;
-- 
2.53.0

