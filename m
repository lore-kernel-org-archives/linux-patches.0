Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874861;
	b=iyFtVVIUNizLfR+VAV7VrpMMqaxEEjcP4vdVc8UaN588U8hkT2IvFyUUI2kZbuzKJvKS
	 W91C4CK0oTEpmHBdfyh/ca21ozZiBz9uZagFBWdU/YvGUnDyrNRlsDb5BOzvBzwyrSifQ
	 55RE0D3/v+Wx7OgIctZukoCCUkSLPn0eyHqQyboSPNHnCSGlj5X8PrgHuBf9hp81wr5KP
	 n928v+fAVVduFen6ZCRm7hHdb1fLLZEx/P3kTuzjpO4c4LzA7MDNywkJ3+jZiIqLgYwRH
	 zhMosfgBjp8lONj1GhSO6VOQJnLwBqtoXbSflK0JGeYrt0rHMhCgr2Fzr4RcskAZhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3kOTSvTh+wHMskO0cB3RLMqKyX66R3YUUZbrFXlWgIM=;
	b=Bc9tuLqcW9nB57PA6/RJVkRK18cYYuEwWlLL+aN8aua8COt8TufPC+CrtJ4/jVvLD7Lu
	 tv+uzjb/yeDDkPC3arBO7HIIvLXuzZU9yZMVgd+MD8Qu2YKDlsHaiiIrcLTlYWNENw6JK
	 lQg8CiMXghk9AahQPJEnguLa6bBWJcysGkBiHdpzDR0gI7MzSWQakQia6PShrJRiyi3HB
	 5BASUvDrQ9I1YdNdFLPQ4ERccbkqZPpmu9awLJ8QdZmWl0k9xbF1ZgT0P3v3kgrU3cZMo
	 /8ADO7S8C4E5GulN4Vq2Ugicr1nZGsN3rJEMDFaABwAtIucK75AAY2AfFvnzEZBhzCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfQovIr0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498F3615692F;
	Mon, 21 Dec 2026 17:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfQovIr0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2DCD1F000D9;
	Mon, 21 Dec 2026 17:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874860;
	bh=3kOTSvTh+wHMskO0cB3RLMqKyX66R3YUUZbrFXlWgIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SfQovIr04sJ0eKxQOF1MWdhhVoeF9PH6wAjSlQA+KO9/YH0rhkm9nY6shsLGa6O2z
	 kcyzEDBLdiLvHlt9Dc31fMq0pkjTnmsjpBnZJ3DdC6A7zETEGM7TXABX9y5iskpf5n
	 4A50cETKDY2hoANFNVMe8lnybcAbYMjT3174t4BYBEVDWgTypwUVE+dVT3JInHgcRe
	 Skds7Q8FG818bRxNhZrXeAFQGSBUwAWm4WzCtEx0GW5ObDBkZPkN/VsDsJAYbao8uw
	 BlYIyi7i1tnEPb6vJYND9/5QvUcyAbWOoYi/vs7aSAE91zBBzpfP2yiIJ8DJqarJsb
	 Ij+wSJR62ZAbg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chuan Liu <chuan.liu@amlogic.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Sasha Levin <sashal@kernel.org>,
	khilman@baylibre.com,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] soc: amlogic: clk-measure: Support more measurement channels
Date: Mon, 21 Dec 2026 12:03:38 -0500
Message-ID: <20261221171316.1184659-903-sashal@kernel.org>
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

From: Chuan Liu <chuan.liu@amlogic.com>

[ Upstream commit abb63af22300c59e0e8dca322c21ed186ba7e51f ]

On S4 and C3, as well as later SoCs, the clk-measure IP expands the
number of supported measurement channels from 128 to 256. Accordingly,
the MSR_CLK_SRC field in the register is extended from 7 bits to 8 bits.

To support both the old and new implementations, the driver now
uniformly defines the valid MSR_CLK_SRC field as bits[27:20].

For SoCs where MSR_CLK_SRC is only 7 bits wide, the driver never sets
bit27, and on those SoCs bit27 is read-only. Therefore, using
bits[27:20] as the unified field definition does not introduce any
behavioral change or compatibility issue for existing SoCs.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Link: https://patch.msgid.link/20260920-more-socs-to-support-clk_measure-v2-3-224382a429e8@amlogic.com
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The change looks like hardware enablement, but in this tree it is a
correctness fix. The C3, S4 and T7 measurement tables already list 231
channels with IDs 128–223. The 7-bit `MSR_CLK_SRC` field cuts each of
those IDs down to `id & 0x7f`. So every one of those entries measures a
different clock (channel `id - 128`) and debugfs shows that rate under
the wrong clock's name. The fix is one line and changes nothing on older
SoCs.

## Phase 1: Commit message forensics
- **1.1 Record:** Subsystem `soc: amlogic: clk-measure`. Verb:
  "Support". Stated intent: widen `MSR_CLK_SRC` from bits [26:20] to
  [27:20] for SoCs with 256 channels.
- **1.2 Record:** Tags:
  - Signed-off-by: Chuan Liu (Amlogic).
  - Reviewed-by and Signed-off-by: Neil Armstrong, the Amlogic SoC
    maintainer.
  - Link to the v2 series, patch 3/12.
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Record:** On S4, C3 and later SoCs the IP has 256 channels, so
  the source field is 8 bits. The message says bit 27 is read-only on
  the older SoCs and the driver never sets it there, so it claims no
  behaviour change for them. It does not mention that the tables already
  in the tree use IDs ≥128.
- **1.4 Record:** This is a hidden fix. The commit reads as enablement,
  but in this tree the >127 channel IDs are already in the tables and
  get programmed wrongly (Phase 2).

## Phase 2: Diff analysis
- **2.1 Record:** One file, +1/−1, a macro change at
  `drivers/soc/amlogic/meson-clk-measure.c:23`. Surgical.
- **2.2 Record:** `meson_measure_id()` programs the source with
  `regmap_update_bits(..., MSR_CLK_SRC, FIELD_PREP(MSR_CLK_SRC, id))`
  (lines 1063-1064).
  - Before: for IDs ≥128, `__FIELD_PREP` does `(val << shift) & mask`,
    which silently drops bit 7. The compile-time check only applies to
    constant values. The hardware then measures channel `id - 128`.
  - After: the full 8-bit ID reaches the register.
- **2.3 Record:** Category (g), logic/correctness: wrong field width, so
  the wrong hardware measurement source is selected.
- **2.4 Record:** Obviously correct. The register is written to 0 just
  before, and the IDs in the older-SoC tables are ≤127, so bit 27 is
  always written as 0 there. Regression risk is essentially nil.

## Phase 3: Git history
- **3.1 Record:** The 7-bit mask dates from the driver's introduction
  (2b45ebef39a2c). It only became a bug when tables with IDs >127 were
  added:
  - C3 (57c1da85160fd) and S4 (0acf15d0a9e52) arrived in v6.16.
  - A1 and T7 (8bfdc0393b3f3) arrived in v7.3.
- **3.2 Record:** No Fixes: tag. The effective culprits are the C3, S4
  and T7 table commits above, and all of them are in this tree.
- **3.3 Record:** In mainline it is followed by 8c6e2215b7ce7 (align
  compatibles), 5508eab53e4b7 (A5/A4/S7/S7D/S6/A9 tables) and
  a848d72aab71e (memory optimisation). Those are features or cleanups
  and are not needed. This patch stands alone.
- **3.4 Record:** The author is an Amlogic engineer and a regular
  contributor to Amlogic clock code. The fix was reviewed and applied by
  the subsystem maintainer.
- **3.5 Record:** No prerequisites. `git apply --check` of the upstream
  patch (abb63af22300c) on v7.3.6 succeeds.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig -a` finds v1 (2026-09-11, 10 patches) and v2
  (2026-09-20, 12 patches). The applied version is v2 3/12.
  - I read the saved thread. The only reply touching this patch is the
    maintainer's "applied" mail of 2026-10-02.
  - No objections or NAKs. The only mention of stable is the generic
    text in the b4 "applied" mail.
- **4.2 Record:** It went to Neil Armstrong, Kevin Hilman, Jerome Brunet
  and Martin Blumenstingl, plus the linux-amlogic, linux-arm-kernel and
  devicetree lists.
- **4.3 Record:** No bug report or Reported-by.
- **4.4 Record:** The rest of the series adds new SoC tables, DT nodes
  and bindings, which are not stable material. This patch does not
  depend on any of them.
- **4.5 Record:** I did not search the lore stable list separately. The
  saved thread shows no stable request.

## Phase 5: Code semantics
- **5.1 Record:** The affected path is `meson_measure_id()`, through the
  `MSR_CLK_SRC` macro.
- **5.2 Record:** Call chain: `meson_measure_best_id()` ←
  `clk_msr_show()` (per-clock debugfs file) and `clk_msr_summary_show()`
  (summary file).
- **5.3 Record:** The callees are regmap writes, polls and reads under
  `measure_lock`.
- **5.4 Record:** It is reached by reading the debugfs files on C3, S4
  or T7 boards, which needs root and debugfs.
- **5.5 Record:** I counted the per-table maximum IDs in this tree:

| Table | Max ID | Entries with ID ≥128 |
|---|---|---|
| C3 | 203 | 72 |
| S4 | 223 | 75 |
| T7 | 222 | 84 |
| m8, gx, axg, g12a, sm1, a1 | 127 or less | 0 |

## Phase 6: This tree (v7.3.6)
- **6.1 Record:** The bug is present. The C3, S4 and T7 tables with high
  IDs exist and the mask is still `GENMASK(26, 20)`. It has been there
  since v6.16 for C3/S4 and since v7.3 for T7.
- **6.2 Record:** Applies cleanly.
- **6.3 Record:** No other fix for this is in the tree.

## Phase 7: Subsystem
- **7.1 Record:** Amlogic SoC debug driver. Peripheral, ARM64 boards
  only.
- **7.2 Record:** Moderately active; new SoC tables are added each
  cycle.

## Phase 8: Impact and risk
- **8.1 Record:** Affects users of C3, S4 and T7 boards who use clk-
  measure.
- **8.2 Record:** Triggered every time a channel ≥128 is read through
  debugfs. Deterministic, root only.
- **8.3 Record:** About a third of the channels on these three SoCs show
  another clock's frequency under the wrong name. This misleads anyone
  debugging the clock tree, which is the tool's whole purpose. No crash
  or corruption. Severity: LOW–MEDIUM.
- **8.4 Record:** The benefit is moderate: the tool works correctly on
  SoCs this tree already claims to support. The risk is near zero: a
  one-line mask change, and older SoCs never use bit 27.

## Phase 9: Synthesis
- **For:**
  - Real, deterministic bug in this tree: the wrong hardware source is
    programmed for 231 listed channels.
  - One-line, obviously correct fix, reviewed by the maintainer.
  - Applies cleanly, no dependencies, no new API.
- **Against:**
  - Debugfs-only diagnostic impact.
  - Worded as enablement.
  - No user report.
- **Unresolved:** I could not check the hardware myself, so the claim
  that bit 27 is the source MSB on C3, S4 and T7 rests on the Amlogic
  author and the maintainer's review.

Stable rules checklist:
1. Obviously correct: PASS.
2. Real bug: PASS. Wrong channels are measured in this tree.
3. Important: borderline FAIL to weak PASS. It is wrong diagnostic
   output, not a crash.
4. Small: PASS (+1/−1).
5. No new features or APIs: PASS. In this tree it only makes channels
   already in the tables work.
6. Applies: PASS.

- **9.3 Record:** Close to the hardware-workaround category: it corrects
  how existing hardware is programmed.
- **9.4 Record:** The impact is minor, but it is a real, deterministic
  defect in code this tree ships. At one line with essentially no risk,
  the trade-off favours taking it.

## Verification
- [Phase 1] Parsed tags. Only Neil Armstrong's Reviewed-by and the Link:
  are present. No Reported-by, Fixes: or Cc: stable.
- [Phase 2] Read `meson_measure_id()` (lines 1044-1091). The source ID
  is programmed through `FIELD_PREP(MSR_CLK_SRC, id)`.
- [Phase 2] Read `include/linux/bitfield.h:89-93,135-139`.
  `__FIELD_PREP` masks the value at runtime, and the value check is
  compile-time only, so it truncates silently.
- [Phase 3] `git log` on the file: C3 (57c1da85160fd) and S4
  (0acf15d0a9e52) are in v6.16, A1/T7 (8bfdc0393b3f3) is in v7.3, and
  all are in HEAD.
- [Phase 3] Mainline commit abb63af22300c is +1/−1. The series siblings
  8c6e2215b7ce7, 5508eab53e4b7 and a848d72aab71e are not needed.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6
  succeeded.
- [Phase 4] `b4 dig -a` found v1 (10 patches) and v2 (12 patches); the
  applied version is v2 3/12.
- [Phase 4] `b4 dig -m` thread: no objections. The maintainer's
  "applied" mail is dated 2026-10-02; the only stable text in it is b4
  boilerplate.
- [Phase 5] awk over the tables: C3 has 72 IDs ≥128 (max 203), S4 has 75
  (max 223), T7 has 84 (max 222). m8, gx, axg, g12a, sm1 and a1 all max
  out at 127 or below.
- [Phase 6] `git describe` gives v7.3.6, and `MSR_CLK_SRC` is still
  `GENMASK(26, 20)` at line 23.
- UNVERIFIED: the hardware register layout (bit 27 being the source MSB
  on C3, S4 and T7, and read-only on older SoCs). This relies on the
  Amlogic author's statement.
- UNVERIFIED: no separate search of the lore stable list.

**YES**

 drivers/soc/amlogic/meson-clk-measure.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/amlogic/meson-clk-measure.c b/drivers/soc/amlogic/meson-clk-measure.c
index 8a1a9fed0e744..0d4ba2555d175 100644
--- a/drivers/soc/amlogic/meson-clk-measure.c
+++ b/drivers/soc/amlogic/meson-clk-measure.c
@@ -20,7 +20,7 @@ static DEFINE_MUTEX(measure_lock);
 #define MSR_CONT		BIT(17) /* continuous measurement */
 #define MSR_INTR		BIT(18) /* interrupts */
 #define MSR_RUN			BIT(19)
-#define MSR_CLK_SRC		GENMASK(26, 20)
+#define MSR_CLK_SRC		GENMASK(27, 20)
 #define MSR_BUSY		BIT(31)
 
 #define MSR_VAL_MASK		GENMASK(15, 0)
-- 
2.53.0

