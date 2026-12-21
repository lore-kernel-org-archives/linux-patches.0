Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873253;
	b=rGTsHUc1g4NxfYZHh00f3+Q/m0LWGYRErpZ0sLmD7deE4DmAQfK+maguRTA+10/GeU9A
	 7+oUfA01gZwME4Kd8wgMYrFuIEtpFXHUZX5VNx/9J6CRyVpaLaYLOp+TatmDJwnld3aTY
	 MyvtCrgUJXcYG48KWuixs8LzmHgwBbZSeyn6ww/kQ4swOrbyX4TVsivPbZePqd8dBbqIn
	 lX1AJCboWpHzjbi2Wp4r/m8/TSAY1WhrrIrPKzpGfkQEi6jWo8uCs1mP4rBlZkoUHF4dH
	 ZQXybH88N5Cvr/W211oJwGN7UDZhzTr0s3ArfwNAFmnCPWzKOe25Cz3M/3U9FcKTTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=wRQYWxcLEqlWkAYVYLRWoLhUSrOUYZsx/nNBXQqpLOg=;
	b=5Lnljtfp2VcuXvv9dgrKnox1H3QzssJSXOT2OCLxNJl3ksVOpR/xsGouinUhxYRLunjy
	 +oS57S9Rab8fnXBt2P037cBHXLpby0602wfl+2pmcSbgObdblXUWPWJYNL07hYNrmSZDL
	 7BgZsknNilUSYSlN0gBrRUmrE87YN0ZNp7OZ8HCUHFrmlv+sWENEZZWQbfeL8V+mBgLAY
	 O2+/k5yJQhwhLC/OOS4gSYBQL7bBOVHYpSlDxUbF4UWlu2xZ3o3Htt+M/LxeSsVIeaOkB
	 9Ab0F23OwwZ6pLgUwCRzjQol6kY50lsVqsg6M8+uP1FgS1prFrDLmiDAnqqW+lNMHiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNMJ2nH7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BD160A381C;
	Mon, 21 Dec 2026 17:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNMJ2nH7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B4C1F000DB;
	Mon, 21 Dec 2026 17:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873253;
	bh=wRQYWxcLEqlWkAYVYLRWoLhUSrOUYZsx/nNBXQqpLOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NNMJ2nH7FT5+lHV5FZnLGJlwtyHvaiJJM85Ketu2HrMakG6GYB8q1tsQ/LV+ZLCn6
	 Z09UQnUrShzJwdr72leki81nH//1pTWP1g3g8tU0HFE9HZ2YtW59LfC5MzkBr2JuYY
	 +9s0bJneg9+UMss8n7ei6V495meozNq4pevhtgUfgFjhGB0JpiT5Z3xH6Jh813xuox
	 Qn4yte1+tkusqEwqJflLrJaFrTAf8FSjuKtasEwv2V01OjThsdBhCIhsjRJno3I1Ur
	 ysVmUPpi6iQq3sutx/7/zj9ogGeEgf4uI308XLFgiZ9hjyZwiagALD+oOhO4BBqKqJ
	 m1f5ajuNqyUOg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: codecs: wsa885x: Reset registers on teardown for B2B playback
Date: Mon, 21 Dec 2026 11:49:06 -0500
Message-ID: <20261221171316.1184659-31-sashal@kernel.org>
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

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

[ Upstream commit a17b02fa1d670d68952d3ffc1e82a6a4c73ac57f ]

During back-to-back speaker playback the PA sometimes fails to enable
because a few I2S/TDM and clock source registers retain their previous
state and are not reprogrammed on the next stream.

Reset the relevant I2S/TDM, clock source and bandgap override registers
in hw_free() so the codec is torn down cleanly and the speaker amplifier
comes up reliably on back-to-back use cases. Move the bandgap override
reset out of set_sysclk() into the teardown path where it belongs.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Link: https://patch.msgid.link/20261006053717.3455143-2-prasad.kumpatla@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: ASoC: codecs: wsa885x: Reset registers on teardown
for B2B playback

**Tree:** v7.3.6 (`git describe HEAD`; Makefile has 7.3.6). **Upstream
commit:** a17b02fa1d670, first in v7.4-rc1.

## Phase 1: Commit message forensics

**Step 1.1 (subject)**
- Subsystem is `ASoC: codecs: wsa885x`. The verb is "Reset", plus "for
  B2B playback".
- Record: the claimed intent is to restore codec registers on teardown
  so back-to-back playback works.

**Step 1.2 (tags)**
- Signed-off-by: Prasad Kumpatla (the author, who also wrote the
  driver).
- Signed-off-by: Mark Brown (ASoC maintainer).
- Link: patch.msgid.link/20261006053717.3455143-2-…
- There is no Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- Record: one author SoB and the maintainer's SoB. No syzbot report and
  no reporter.

**Step 1.3 (body)**
- During back-to-back speaker playback, "the PA sometimes fails to
  enable" because the I2S/TDM and clock-source registers keep their old
  state and are not reprogrammed.
- The fix resets them in `hw_free()` and moves the bandgap override
  clear from `set_sysclk()` into teardown.
- Record: the symptom is intermittent loss of speaker output on the
  second and later streams. The root cause is stale register state plus
  a wrong ordering of the bandgap override clear.

**Step 1.4 (hidden fix?)**
- Record: this is not hidden. It is an explicit functional fix for a
  hardware sequencing bug.

## Phase 2: Diff analysis

**Step 2.1 (scope)**
- Record: one file (`sound/soc/codecs/wsa885x.c`), +10/−1, in
  `wsa885x_codec_set_sysclk()` and `wsa885x_codec_hw_free()`. It is a
  single-file surgical change.

**Step 2.2 (hunks)**
- `set_sysclk`: the `BG_TVP_OVRD_CTL = 0x00` write after PLL lock is
  removed. The PLL-lock-failure cleanup path still clears it.
- `hw_free` (playback only, under `state_lock`): before this change it
  only cleared `PA_FSM_CTL`. After it, it also writes 10 registers back
  to reset values (I2S reset/CFG/TDM/CH_RX/CH_TX/CTL0,
  CLK_SOURCE_ENABLE, BG_TVP_OVRD_CTL).
- Record: only the normal teardown path and the sysclk setup path
  change.

**Step 2.3 (mechanism)**
- The regmap uses `REGCACHE_MAPLE` (line 1142). There is no runtime PM
  and no `regcache_sync`.
- `hw_params()` and `set_tdm_slot()` program the enable bits with
  `regmap_update_bits()`: I2S_CTL0 ENABLE, TDM_CTL0 TDM_EN, CH_TX bits,
  and the I2S_RESET pulse. On a cached map, `regmap_update_bits()` skips
  the bus write when the value is unchanged.
- So on a second stream those registers are not rewritten, which matches
  "retain their previous state and are not reprogrammed".
- The author's reply on the list adds that `BG_TVP_OVRD_CTL` must be
  cleared only after the PLL is off and the device is in PS3. Clearing
  it in `set_sysclk()` breaks that sequence and causes the failure.
- Record: a logic/hardware-sequencing bug. The PA fails to start on
  back-to-back streams.

**Step 2.4 (quality)**
- Every value written in `hw_free` equals the driver's own
  `reg_defaults` entry: I2S_CTL0 0x06, TDM_CTL1 0x05, TDM_CH_RX 0x08
  (CH3_EN), the others 0.
- The one risk is that clearing CLK_SOURCE_ENABLE and the TDM config
  would break the next stream unless they are reprogrammed. I checked:
  in v7.3 the Hawi/Maili card (`hawi_priv_data`, `codec_sysclk_set =
  true`) calls the codec's `set_sysclk` and `set_tdm_slot` from per-
  stream `hw_params` (sc8280xp.c:162/291 and common.c:154). `set_sysclk`
  always writes CLK_SOURCE_ENABLE=0x02.
- Record: obviously correct relative to the driver's defaults and per-
  stream programming. Regression risk is confined to this driver.

## Phase 3: Git history

**Step 3.1 (blame)**
- Record: all touched code comes from 1d0368c9873cd ("ASoC: codecs: add
  Qualcomm WSA885X codec driver"). That commit is in v7.3 and not in
  v7.2.

**Step 3.2 (Fixes:)**
- Record: there is no Fixes: tag. The implicit target is 1d0368c9873cd,
  which is present in this tree.

**Step 3.3 (file history)**
- Record: v7.3..origin/master touches this file only with this commit
  and a treewide devm_kmalloc_obj conversion. Nothing else is needed;
  this is standalone.

**Step 3.4 (author)**
- Record: Prasad Kumpatla wrote the driver itself and many Qualcomm ASoC
  sc8280xp/common patches.

**Step 3.5 (dependencies)**
- Record: none. Every register macro is already defined in v7.3, and
  `git apply --check` on v7.3.6 succeeds cleanly.

## Phase 4: Mailing list

**Step 4.1 (`b4 dig -a`)**
- v1 1/8 (2026-09-23) was part of a Hawi/Maili audio enablement series.
  Mark Brown dropped the series because its dependencies were not
  merged.
- It was reposted as 1/3 (2026-10-06) in a "self-contained" split
  series. That version was applied.
- Reviewer Ajay Kumar Nandam asked whether leaving BG_TVP_OVRD at 0x03
  during the active stream was intentional. The author said yes, and
  that the early clear "violates that sequence and causes the back-to-
  back playback issue".
- There were no NAKs and no stable nomination.
- Record: the applied version is the latest. The review concern was
  answered by the author.

**Step 4.2 (`b4 dig -w`)**
- Record: Srinivas Kandagatla, Liam Girdwood, Mark Brown, Jaroslav
  Kysela, Takashi Iwai, linux-sound and linux-arm-msm were on Cc. Mark
  applied it.

**Step 4.3 (bug report)**
- Record: there is no external report. The bug was found by the vendor
  on MTP reference boards.

**Step 4.4 (series)**
- Record: patches 2/3 (Maili card config) and 3/3 (defconfig) are
  independent. 1/3 stands alone.

**Step 4.5 (stable list)**
- Record: a lei search for wsa885x on stable@ found 0 matches.

## Phase 5: Semantic analysis

**Step 5.1**
- Record: `wsa885x_codec_set_sysclk()` and `wsa885x_codec_hw_free()`,
  both DAI ops.

**Step 5.2 (callers)**
- `set_sysclk` is called from `sc8280xp_tdm_hw_params` /
  `sc8280xp_snd_hw_params` on every stream.
- `hw_free` is called by the ASoC core on every stream close/stop.
- Record: both run on every playback stream for this codec.

**Step 5.3 (callees)**
- Record: `regmap_multi_reg_write` / `regmap_write` only.

**Step 5.4 (reachability)**
- Record: an ordinary userspace audio open → play → close → play
  sequence reaches this.

**Step 5.5 (similar patterns)**
- Record: not applicable. This is device-specific register sequencing.

## Phase 6: Local tree

**Step 6.1**
- Record: the driver and the exact buggy code are present in v7.3.6
  (`git diff v7.3 HEAD` on the file is empty). The bug dates from v7.3,
  when the driver was introduced.

**Step 6.2**
- Record: it applies cleanly.

**Step 6.3**
- Record: no alternative fix is present.

## Phase 7: Subsystem

**Step 7.1**
- Record: ASoC codec driver, peripheral criticality. It only affects
  Qualcomm Hawi/Maili platforms with WSA8855 amplifiers.
- In v7.3 the Hawi/Maili sound-card compatibles and clock drivers exist,
  but no in-tree DTS instantiates `qcom,wsa8855`.
- hawi.dtsi only arrives in 7.4, and its audio nodes are not upstream
  even in 7.4-rc5. Users therefore need vendor DTs.

**Step 7.2**
- Record: a very active area, with lots of new Qualcomm audio
  enablement.

## Phase 8: Impact and risk

**Step 8.1**
- Record: driver-specific, Hawi/Maili WSA8855 users.

**Step 8.2**
- Record: triggered by any back-to-back speaker playback, which is a
  common use pattern on affected devices. It is intermittent.

**Step 8.3**
- Record: the speaker PA fails to enable, so there is no audio output.
  That is a functional failure, MEDIUM severity. It is not a crash or
  corruption.

**Step 8.4**
- Record: benefit is moderate for affected hardware users (speakers
  working reliably). Risk is very low: 11 lines, no new API, the values
  written are the driver's own defaults, and per-stream reprogramming is
  verified.

## Phase 9: Synthesis

**For:**
- A real, user-visible hardware failure (no speaker output) in a driver
  that exists in this tree since v7.3.
- A tiny, self-contained fix by the driver's author with hardware
  knowledge, applied by the ASoC maintainer.
- It applies cleanly, has no dependencies and no follow-up fixes
  upstream, and the code analysis supports the mechanism.

**Against:**
- No Tested-by or Reviewed-by on the final patch.
- A small user base: no in-tree DT uses the codec in v7.3.
- It changes active-stream bandgap override behavior, which the author
  confirmed is intentional per the hardware sequence.

**Unresolved:**
- The hardware sequencing requirement (BG_TVP_OVRD clear only after PS3)
  can't be checked without the datasheet. I am taking the vendor
  author's word for it.

**Stable rules checklist:**
1. Obviously correct: PASS (defaults match, per-stream reprogramming
   verified).
2. Real bug: PASS (PA fails to enable on back-to-back playback).
3. Important: PASS, moderate severity (audio output loss on affected
   hardware).
4. Small: PASS (+10/−1, one file).
5. No new features: PASS.
6. Applies: PASS (clean).

**Exception category:** effectively a hardware workaround/sequencing fix
for an existing driver.

**Decision:** a small, low-risk fix for a functional failure in a driver
present in v7.3, with no dependencies. The benefit for affected users
outweighs the minimal risk.

## Verification
- [Phase 1] Read the upstream commit a17b02fa1d670 message: it has only
  the author SoB, the maintainer SoB and a Link: tag.
- [Phase 2] Read the diff and the current v7.3.6 code: `hw_free`
  previously reset only `PA_FSM_CTL`, and `set_sysclk` cleared
  `BG_TVP_OVRD_CTL` after PLL lock.
- [Phase 2] Grepped register uses: the `hw_free` values match the
  `wsa885x_codec_reg_defaults` entries at lines 349, 380 and 391-398.
  `hw_params` and `set_tdm_slot` use `regmap_update_bits`. The cache is
  `REGCACHE_MAPLE` and there is no regcache_sync or runtime PM.
- [Phase 3] `git log v7.3..origin/master -- wsa885x.c`: only this commit
  and a treewide conversion. The driver commit 1d0368c9873cd is an
  ancestor of v7.3 and not of v7.2.
- [Phase 3] `git describe --contains`: the fix is first in v7.4-rc1.
- [Phase 3] `git apply --check` of the format-patch on v7.3.6 succeeded.
- [Phase 4] `b4 dig -a`: v1 1/8 (09-23, the series Mark dropped) and v1
  1/3 (10-06, applied).
- [Phase 4] Read the thread mbox: one reviewer question on BG_TVP_OVRD
  and the author's answer that it is intentional and is the cause of the
  bug. No NAKs. Krzysztof objected only to the defconfig patch 3/3.
- [Phase 4] `b4 dig -w`: the ASoC maintainers and lists were on Cc.
- [Phase 4] Stable-list lei search for wsa885x: 0 hits. No commit
  referencing a17b02fa1d67 exists upstream.
- [Phase 5] In v7.3 sc8280xp.c, `hawi_priv_data` has `codec_sysclk_set =
  true`, and codec `set_sysclk` is called from per-stream `hw_params`
  (lines 162 and 291). common.c:154 calls codec `set_tdm_slot`.
- [Phase 6] `git ls-tree` for v7.3 dts/qcom: no hawi or maili DTS. `git
  grep qcom,wsa8855` in origin/master `arch/`: none, only the binding.
- UNVERIFIED: the hardware requirement that BG_TVP_OVRD is cleared only
  after PLL-off/PS3. This rests on the author's statement because the
  datasheet is not available.

**YES**

 sound/soc/codecs/wsa885x.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa885x.c b/sound/soc/codecs/wsa885x.c
index 1faa8541a872e..5ffbf9e89fd93 100644
--- a/sound/soc/codecs/wsa885x.c
+++ b/sound/soc/codecs/wsa885x.c
@@ -896,7 +896,6 @@ static int wsa885x_codec_set_sysclk(struct snd_soc_dai *dai, int clk_id,
 
 	regmap_write(wsa885x->regmap, WSA885X_DIG_CTRL0_SYS_CLK_SEL, 0x00);
 	regmap_write(wsa885x->regmap, WSA885X_DIG_CTRL0_POWER_FSM_CTL1, 0x01);
-	regmap_write(wsa885x->regmap, WSA885X_ANA_TOP_BG_TVP_OVRD_CTL, 0x00);
 
 	return 0;
 }
@@ -1006,6 +1005,16 @@ static int wsa885x_codec_hw_free(struct snd_pcm_substream *substream,
 				 struct snd_soc_dai *dai)
 {
 	static const struct reg_sequence regs[] = {
+		{ WSA885X_DIG_CTRL1_I2S_RESET_CTL, 0x00 },
+		{ WSA885X_DIG_CTRL1_I2S_CFG0_TDM_TX, 0x00 },
+		{ WSA885X_DIG_CTRL1_I2S_CFG1_TDM_TX, 0x00 },
+		{ WSA885X_DIG_CTRL1_I2S_TDM_CTL1, 0x05 },
+		{ WSA885X_DIG_CTRL1_I2S_TDM_CTL0, 0x00 },
+		{ WSA885X_DIG_CTRL1_I2S_TDM_CH_TX, 0x00 },
+		{ WSA885X_DIG_CTRL1_I2S_CTL0, 0x06 },
+		{ WSA885X_DIG_CTRL1_I2S_TDM_CH_RX, 0x08 },
+		{ WSA885X_DIG_CTRL0_CLK_SOURCE_ENABLE, 0x00 },
+		{ WSA885X_ANA_TOP_BG_TVP_OVRD_CTL, 0x00 },
 		{ WSA885X_DIG_CTRL0_PA_FSM_CTL, 0x00 },
 	};
 	struct wsa885x_priv *wsa885x;
-- 
2.53.0

