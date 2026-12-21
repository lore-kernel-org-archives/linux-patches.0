Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874485;
	b=t2hVD8HvyrXacAx1iascSmM+6ht0UPUrSGFWIqy3kInIrKFqoYEujXxFO2+dqDjMOs/E
	 SmcY2tFKM7Cx1J+1NhWkjShx/oo7vgdd2n1kQjjrmT5WV4MAMnLKyNWWvsl5P6XkIFxPn
	 wNImESx1doFk6g4uBOeUMgZCQEzQDjMkylTn5lrdY/nASyJvsZn3r5hqlSceTLd4Foyqk
	 dVs4zlnk3lv957eknvdpbUHZp/F3cqY0OBqSUzcT12Os0iIRN5nGh9QxONZ1mAM5pDlgW
	 PkidTouvO9+Dq26ZigNFGDTLFJQP/mQXbalVCMurz+AigibYxBqJCv5OhKx9b/BWiKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=L51hlcSPpJ2eWSDAnn3mCKkEkg3mbrIlWa6KCG9ix6g=;
	b=ftp8uAEZlC/uKPNs4mPhOYEE4nGB2ROmvr3Uvkyb+8HyDkOIdmmqJ1aYcVOaG09nCbwf
	 r0XFqC3LO/KCuBH0K327QJGLCmQA2QkAIqjz/13fOjPJUx2YL0aKK6+Y7Xl3s4JvXTd7q
	 bWzSaTNmsBnJXlfpScKFJJ9TyChsNYuQDNyFG47kp2yfmT4d0K9sTFmBi9HfvQfCTXNJP
	 zv8Y+PxY6ssMakxOfQWuyED730bq4ClxEWiEURINoM2EkhbylNDfNnJVLcF1Bz6SDpyaV
	 wP03oVbtY/3stjjH6hNjmbpUic/53/bykkT0YnNakTuSOY4nIJ0wuyI3kUOaRdVwYyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJJendfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5670A60A9A6F;
	Mon, 21 Dec 2026 17:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJJendfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76491F000DD;
	Mon, 21 Dec 2026 17:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874485;
	bh=L51hlcSPpJ2eWSDAnn3mCKkEkg3mbrIlWa6KCG9ix6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJJendfFMwx/kH3ZUKEZB5JMftghnqN5fslzce5cknc9UHnGyTzd8B5p7bTY5YB/b
	 ir1s/+Z8dwJWZnpdRntlbykiOU9ngVMr8I98k0fAHW8DfRD4otEK7Lwhj0+Mi5T60E
	 XB2ioamq3S6a+Nl3BsYtEE0TykUftSH3NFLwx1dgCudqROatgFfZaPgETkVdEsENoM
	 JSQjTjEGk6BSGchtEe3r1YqlN/vczfKEhJFkHDNfYS3vL94SUiXzaOuwl5zvh7sX3H
	 Z4wRTfzF4iYnhYJ6MWNkNKUHzBTDSX9kdjjr6824TtY3/WI7mRNdP/59x+c8bXa4UB
	 4bYRkfc3CAqRQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Fabio Estevam <festevam@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shengjiu.wang@gmail.com,
	Xiubo.Lee@gmail.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: fsl_utils: Tolerate fractional PLL rate residue
Date: Mon, 21 Dec 2026 12:00:08 -0500
Message-ID: <20261221171316.1184659-693-sashal@kernel.org>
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

From: Fabio Estevam <festevam@gmail.com>

[ Upstream commit cc3fc99f1bce93c3ae3771ef98cb91a566da857e ]

fsl_asoc_constrain_rates() admits a sample rate only when an audio PLL
divides it exactly. On i.MX8M Plus, fractional audio PLLs may read a few
hertz off their nominal rate after clk_set_rate(). For example,
audio_pll1 can read 393215997 Hz after restoring 393216000 Hz.

This residue can make the helper exclude a valid sample-rate family,
causing a 48 kHz stream to fail or be resampled after PLL trimming.
Accept remainders within 100 Hz of either end of the divisor range.
The other rate family differs by tens of kilohertz, so the tolerance
does not make the families overlap.

Observed on a custom i.MX8MP-based board: after 44.1 kHz playback and
PLL trimming, subsequent 48 kHz playback was silently resampled.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
Link: https://patch.msgid.link/20261019224724.236388-1-festevam@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: ASoC: fsl_utils: Tolerate fractional PLL rate residue
(upstream cc3fc99f1bce9)

### Phase 1: Commit message forensics
- **1.1** Subsystem `ASoC: fsl_utils`. The verb is "Tolerate", which
  here means it corrects an over-strict check. The commit stops the
  helper from rejecting valid sample-rate families when an audio PLL
  reads a few Hz off its nominal rate.
- **1.2** Tags: only the author's SoB (Fabio Estevam), `Link:
  patch.msgid.link/20261019224724.236388-1-festevam@gmail.com`, and Mark
  Brown's SoB. There is no Reported-by, Tested-by, Reviewed-by, Fixes:
  or Cc: stable.
- **1.3** The bug: `fsl_asoc_constrain_rates()` only admits a rate when
  a PLL rate divides it exactly. i.MX8MP fractional PLLs can read
  slightly off after `clk_set_rate()`, for example 393215997 instead of
  393216000. When that happens the whole 48 kHz family is dropped from
  the hw constraint. The commit reports this was observed on a custom
  i.MX8MP board: after 44.1 kHz playback and PLL trimming, 48 kHz
  playback was silently resampled, and the message says the stream could
  also fail.
- **1.4** This is an explicit functional bug fix. It is not a feature.

### Phase 2: Diff analysis
- **2.1** One file, `sound/soc/fsl/fsl_utils.c`, +22/-3. It adds the
  `FSL_RATE_CONSTR_TOL_HZ` define and changes only
  `fsl_asoc_constrain_rates()`. Surgical.
- **2.2** Before, a rate was accepted only if `do_div(clk_rate[j], rate)
  == 0`. After, it is accepted if the remainder is ≤100 or ≥rate−100.
  The rest of the logic is unchanged: zero-rate clocks are skipped, and
  an empty result still falls back to the original list.
- **2.3** Logic/correctness fix: exact-match arithmetic was applied to
  clocks whose readback is quantized.
- **2.4** The fix is obviously correct. `rate` is at least 8000, so
  `rate - 100` cannot underflow, and the u32 remainder from `do_div` is
  handled correctly. I simulated every rate in the SAI, MICFIL and XCVR
  lists against 393216000/393215997, 361267200/361267197,
  24.576M/22.5792M and 49.152M/45.1584M. The tolerance accepts exactly
  the same set as an exact match, and the two families never mix. The
  worst cross-family remainder for the PLLs is 3200 Hz or more.
  Regression risk is very low.

### Phase 3: Git history
- **3.1** git blame: every line of the loop comes from 820bcaeb1ff57
  "ASoC: fsl_utils: Add function to constrain rates" (Nov 2024, v6.14
  cycle). SAI and XCVR started using it through 4edc98598be43 and
  b622b677d255b; MICFIL was switched to it by daf7a173fc7c4.
- **3.2** There is no Fixes: tag. Logically the bug dates back to
  820bcaeb1ff57, which is in this tree.
- **3.3** The file has had no churn since. The blob in v7.3.6
  (`7651c64bc8373`) is identical to the upstream parent, so there are no
  prerequisites. It is a standalone single patch.
- **3.4** The author, Fabio Estevam, is a long-time i.MX contributor.
  The patch was applied by Mark Brown, the ASoC maintainer.
- **3.5** There are no dependencies.

### Phase 4: Mailing list
- **4.1** `b4 dig`: only v1 exists, and the applied version is that v1.
  The thread has two messages: the patch and Mark's "Applied to
  for-7.4". It then reached Linus through `asoc-fix-v7.4-merge-window`,
  a fixes pull. There were no objections and no review comments.
- **4.2** Recipients were Mark Brown, Shengjiu Wang (fsl ASoC reviewer)
  and linux-sound.
- **4.3** There is no external bug report beyond the author's own
  observation.
- **4.4** Not part of a series.
- **4.5** A lei search found no stable-list discussion. 7.3.7, 6.18.66
  and 6.12.120 do not carry it.

### Phase 5: Semantic analysis
- **5.1–5.2** The one modified function, `fsl_asoc_constrain_rates()`,
  has three callers. All of them call it at probe:
  - `fsl_sai.c:1608`, with pll8k/pll11k
  - `fsl_micfil.c:1548`, with pll8k/pll11k/clkext3
  - `fsl_xcvr.c:1657`, spdif_only parts
- **5.3** The result feeds `snd_pcm_hw_constraint_list()` at stream
  startup (`fsl_sai.c:999`, `fsl_micfil.c:714`). Whatever rate list is
  computed at probe is what userspace can open.
- **5.4** The bug is reached whenever one of these drivers probes while
  a PLL reads a non-exact rate. That can happen through a module load or
  a deferred probe after audio clock activity.
  - I checked `clk-pll14xx.c` in this tree.
    `imx_pll14xx_calc_settings()` takes a "kdiv-only" path when the
    target is within range of the current m/p/s. That path produces
    quantized rates; for example, m=262, p=2, s=3 gives 393215995.
  - The full search happens to land on exact readings: 393216000 with
    m=655, p=5, s=3, and 361267200 with m=497, p=33, s=0.
  - So whether the bug shows up depends on prior PLL state.
- **5.5** No other driver repeats this exact-division pattern; the
  helper is the single shared implementation.

### Phase 6: Local tree
- **6.1** The tree is v7.3.6. The helper and all three callers are
  present, so the buggy code exists here.
- **6.2** The patch passes `git apply --check` cleanly, and the base
  blob is identical to upstream.
- **6.3** No other fix for this problem is present.

### Phase 7: Subsystem
- **7.1** ASoC driver for NXP i.MX8M/i.MX9 SoC audio. It is a peripheral
  subsystem, but widely deployed in embedded and industrial boards.
- **7.2** Active subsystem with steady fixes.

### Phase 8: Impact and risk
- **8.1** Affected users: i.MX8MM, 8MN, 8MP and i.MX9x boards using SAI,
  MICFIL or XCVR.
- **8.2** Trigger: a PLL reads non-exact at probe time because of
  earlier rate changes or bootloader PLL settings that steer the kdiv-
  only path. It is not triggerable by unprivileged users in a security
  sense.
- **8.3** Failure mode: a whole sample-rate family is silently removed.
  `hw:` opens at 48 kHz fail, or the plug layer resamples, which
  degrades audio. Severity is MEDIUM: a functional audio regression with
  no crash.
- **8.4**
  - Benefit: moderate. Correct rate exposure restores native 48k-family
    playback and capture.
  - Risk: very low. The change is 22 lines in one function, the
    tolerance only widens acceptance by ≤100 Hz, and I verified that
    rate families cannot overlap.

### Phase 9: Synthesis
- **For:**
  - It fixes a real, observed bug that is visible to users.
  - It is tiny, self-contained and applies cleanly.
  - It went upstream through a fixes pull from the ASoC maintainer.
  - The buggy helper has been present since v6.14 and is in this tree.
  - There is no API or behavior change beyond correct rate admission.
- **Against:**
  - It is not a crash, security or corruption issue.
  - The trigger depends on PLL state at probe time.
  - There is a single reporter on a custom board.
- **Stable rules:**
  1. Correct: PASS, verified by reading the code and by arithmetic
     simulation.
  2. Real bug: PASS, observed by the author.
  3. Important: PASS in its borderline form; audio streams fail or are
     silently resampled.
  4. Small: PASS, +22/-3 in one function.
  5. No new feature or API: PASS.
  6. Applies: PASS, clean.
- **Exception category:** this is close to a hardware workaround, since
  it tolerates fractional-PLL quantization.

### Verification
- [Phase 1] Read the commit message and the patch mail in the thread
  mbox. No below-fold notes; tags as listed above.
- [Phase 2] Read the diff and the in-tree function at
  `fsl_utils.c:168-199`. A Python simulation of the rate lists against
  nominal and off-by-3 Hz PLL rates shows the tolerance never admits the
  other family.
- [Phase 3] `git describe HEAD` gives v7.3.6. git blame attributes the
  loop to 820bcaeb1ff57, and `git describe --contains` places that in
  the v6.14 cycle. The file blob equals
  `cc3fc99f1bce9~1:sound/soc/fsl/fsl_utils.c`. Callers were adopted via
  4edc98598be43, b622b677d255b and daf7a173fc7c4.
- [Phase 4] `b4 dig -a` shows only v1. `b4 dig -w` shows broonie,
  shengjiu.wang and linux-sound as recipients. The mbox shows only
  Mark's "Applied" reply. `git log v7.3..origin/master` shows the commit
  landed with the asoc-fix-v7.4-merge-window merge. The lei search found
  no stable discussion and no stable release containing the fix.
- [Phase 5] git grep found the three callers, all in probe paths, and
  the constraint use at stream startup. Read `clk-pll14xx.c:110-238`:
  the kdiv-only path and floor division in `pll14xx_calc_rate()` explain
  the non-exact readback.
- [Phase 6] `git apply --check` of the upstream patch on this tree
  succeeds.
- UNVERIFIED: I did not trace the exact upstream clock path by which
  "PLL trimming" happens at runtime on i.MX8MP. The author's scenario
  may involve board-specific or userspace-driven PLL rate changes. In
  mainline, as in this tree, the helper only runs at probe, so in-tree
  exposure needs a probe after the PLL was moved, or a bootloader-
  dependent kdiv-only setting at boot.
- UNVERIFIED: whether specific shipping boards hit this at boot.

Conclusion: a small, clearly correct fix for a real audio bug in code
this tree carries. It applies cleanly, and the regression risk is
negligible.

**YES**

 sound/soc/fsl/fsl_utils.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/sound/soc/fsl/fsl_utils.c b/sound/soc/fsl/fsl_utils.c
index 7651c64bc8373..74c6ebc0e3d9f 100644
--- a/sound/soc/fsl/fsl_utils.c
+++ b/sound/soc/fsl/fsl_utils.c
@@ -153,6 +153,9 @@ void fsl_asoc_reparent_pll_clocks(struct device *dev, struct clk *clk,
 }
 EXPORT_SYMBOL(fsl_asoc_reparent_pll_clocks);
 
+/* Fractional audio PLLs may sit a few Hz off nominal */
+#define FSL_RATE_CONSTR_TOL_HZ	100
+
 /**
  * fsl_asoc_constrain_rates - constrain rates according to clocks
  *
@@ -172,6 +175,7 @@ void fsl_asoc_constrain_rates(struct snd_pcm_hw_constraint_list *target_constr,
 {
 	int i, j, k = 0;
 	u64 clk_rate[3];
+	u32 rate, rem;
 
 	*target_constr = *original_constr;
 	if (pll8k_clk || pll11k_clk || ext_clk) {
@@ -181,10 +185,25 @@ void fsl_asoc_constrain_rates(struct snd_pcm_hw_constraint_list *target_constr,
 			clk_rate[0] = clk_get_rate(pll8k_clk);
 			clk_rate[1] = clk_get_rate(pll11k_clk);
 			clk_rate[2] = clk_get_rate(ext_clk);
+			rate = original_constr->list[i];
 			for (j = 0; j < 3; j++) {
-				if (clk_rate[j] != 0 &&
-				    do_div(clk_rate[j], original_constr->list[i]) == 0) {
-					target_rates[k++] = original_constr->list[i];
+				if (clk_rate[j] == 0)
+					continue;
+				rem = do_div(clk_rate[j], rate);
+				/*
+				 * The audio PLLs are fractional and cannot
+				 * always reproduce their nominal rate: after
+				 * any clk_set_rate() they may sit a few Hz
+				 * off (observed on i.MX8M Plus: audio_pll1
+				 * reads 393215997 after restoring 393216000),
+				 * which must not disqualify the entire rate
+				 * family. Accept near-integer ratios; the
+				 * other family misses by tens of kHz, so a
+				 * small tolerance cannot mix families.
+				 */
+				if (rem <= FSL_RATE_CONSTR_TOL_HZ ||
+				    rem >= rate - FSL_RATE_CONSTR_TOL_HZ) {
+					target_rates[k++] = rate;
 					target_constr->count++;
 					break;
 				}
-- 
2.53.0

