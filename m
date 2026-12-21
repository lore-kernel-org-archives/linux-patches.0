Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873448;
	b=XkQdLhYjL3hnu4a077oYsx6yjxHqIaneyyYw4sXLHiEIM3qIu/WEuUp6fhFMOAxk+tQU
	 1Cf1e5Wau6OuoCf6VbWIS1j0cx7qLuFOLdC3Gllg2tGi9Gvz74u7K++e79NYiVYrlv9Y0
	 aFP7npUIoCbVql5hZlK8b1s/0gOnab+pVgrebxJfXMioXgXYX+B8J5c9sI8OKdEl61Vo/
	 1YNoBNUfWFXMWhCA8vubGYxPt27DG+mhC8NlFs/IZX4H/VpO6MDKWed2DPXrTxak+astK
	 Dd69YOscorUkUNBYBwg+Y9YmRWckJePl4HaNsp2CY0H5RB4UKYgSFHErMvY3ktPJruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jAVXRSRjYU68u0rDnAvw3ON0UKfE2cLGL0MiQSII4FE=;
	b=RQzIcDlj6vxsKLaVh+qqfblSy3xXlI5vsc7z1rMl2egd0WSBRqz+oZl3NLHP6LCVtDcW
	 Rw5fT+LWKZfqog3pby+klupmDUdvMVKjVvktepZlK3FRquxmTJeiR92Diq/P9V904UVf+
	 WfDiOMyPnus6acCQLHH71SsD0n3GlMj9wu5+uENuyAlQCZ2l+ODL/CxHFIhGdFLKwail0
	 MBbZ5+aqtz52cv31uuphrc8tHcsG1XmeVa59VY70OUx0+5NkVhBY193dfM7Fo17j//z5D
	 LeL6cfhyO0CLI27PDW6fg0zr006W2v8eFNCmmDXqKiGZqVL/KK+GwlLEEsNgC2Q91qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpnNAwIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EC7606B848;
	Mon, 21 Dec 2026 17:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpnNAwIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543301F000D9;
	Mon, 21 Dec 2026 17:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873448;
	bh=jAVXRSRjYU68u0rDnAvw3ON0UKfE2cLGL0MiQSII4FE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XpnNAwIeu0X9KlpKv7dkKvpZzOorhovLdYz3ldYCDXuNnU+XoUF1oiucRpkCzkXWJ
	 2BOgD1Aj6IKlUR//6sCLZEgzmUnPNjeqBk1/RUdxLeRWoSxFH8JaMOcEBwtcih/NnM
	 3UfxyIB/hwaaCiro4f3iK7HaEggAmQ5K+FUjfiF1G8jyxseUQICJWRax/wD4UdrkoI
	 Lm+Uy3FJNjTyFJzAoAXiOqpzzGeP2jt93OsO/wdXkRqc5TQJk6OUqSk9HSkV57Af6i
	 Xd1r3D7BsKcX2/EbBGb5Urh//xKYLlasY4PtxDRC74ihQa1HF7rmdFAhmUeOFVYPHo
	 6v1z8l/qcBKUw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: bui duc phuc <phucduc.bui@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	matthias.bgg@gmail.com,
	alsa-devel@alsa-project.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: mediatek: mt8173: Fix clock error handling
Date: Mon, 21 Dec 2026 11:50:49 -0500
Message-ID: <20261221171316.1184659-134-sashal@kernel.org>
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

From: bui duc phuc <phucduc.bui@gmail.com>

[ Upstream commit 7635a23cd6e7417a981c398cc5196dfac4afec6c ]

The error handling paths in mt8173_afe_runtime_resume() use incorrect
labels, specifically err_i2s1_m and err_i2s2_m.
When clk_prepare_enable() fails, the code jumps to a label that calls
clk_disable_unprepare() on the clock that failed to enable. Instead,
it should call clk_disable_unprepare() on the clock that was successfully
enabled before the failure.

Fix the labels and clk_disable_unprepare() calls to ensure the error
cleanup is handled correctly.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
Link: https://patch.msgid.link/20260818104344.37824-1-phucduc.bui@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The clock-cleanup change belongs in this tree. Linux 7.3.6 still has the
bad `mt8173_afe_runtime_resume()` labels, and the patch corrects them
without depending on the rest of its series.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [ASoC: mediatek: mt8173] [Fix] [runtime-resume
clock error labels unwind the wrong clocks]. The lore copy is `[PATCH
1/3]`; patches 2/3 and 3/3 are separate logging edits.

**Step 1.2.** Record: Tags present are `Signed-off-by: bui duc phuc
<phucduc.bui@gmail.com>`, `Link:
https://patch.msgid.link/20260818104344.37824-1-phucduc.bui@gmail.com`,
and `Signed-off-by: Mark Brown <broonie@kernel.org>`. There is no
`Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`, or
`Cc: stable`. That absence is expected for this review and is not a
reason to reject the patch.

**Step 1.3.** Record: On `clk_prepare_enable()` failure for
`MT8173_CLK_I2S1_M` or `MT8173_CLK_I2S2_M`, resume jumps to a label that
disables the clock that just failed, and it never disables
`MT8173_CLK_BCK1`, which did enable. No stack trace, reproducer, or
version range is given. The author describes the label mismatch; the
failure mode is wrong cleanup after a failed enable.

**Step 1.4.** Record: This is an explicit bug fix, not a disguised
cleanup. The other two patches in the series (`dev_err_probe()`,
dropping probe `dev_err()`s) are logging-only and are not part of this
commit.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `sound/soc/mediatek/mt8173/mt8173-afe-
pcm.c`, about 4 lines changed inside `mt8173_afe_runtime_resume()`.
Single-function, surgical.

**Step 2.2.** Record: Enable order is infra, top bus, top aud, BCK0,
BCK1, I2S1_M, I2S2_M.

- Before: I2S1_M failure goes to `err_i2s1_m`, which disables I2S1_M
  (not enabled) and then falls through and disables I2S2_M (never
  attempted). BCK1 stays enabled. I2S2_M failure goes to `err_i2s2_m`,
  which disables I2S2_M (not enabled) and skips both I2S1_M and BCK1.
  Earlier failures (through BCK1) already unwind correctly and are
  unchanged.
- After: I2S1_M failure goes to `err_bck1` and disables BCK1, then BCK0
  and the clocks enabled before it. I2S2_M failure goes to `err_i2s1_m`
  and disables I2S1_M, then BCK1, then the rest. The success path is
  untouched.

**Step 2.3.** Record: Error-path resource bug. `clk_disable_unprepare()`
runs on clocks whose `clk_prepare_enable()` failed, and clocks that did
enable (always BCK1; also I2S1_M if I2S2_M fails) are left enabled. In
`drivers/clk/clk.c`, `clk_core_disable()` and `clk_core_unprepare()`
`WARN` and return when the count is already 0, so the bad disable does
not drive the count negative. It does emit `already disabled` / `already
unprepared`. The leaked enables are not repaired by runtime PM:
`snd_soc_pcm_component_pm_runtime_get()` uses `pm_runtime_put_noidle()`
on failure, so `runtime_suspend` is not called to drop those counts. A
later successful resume/suspend pair only drops each count by one, so
BCK1 (and I2S1_M in the I2S2 failure case) can stay on.

**Step 2.4.** Record: The fix matches the enable order and is obviously
correct. It does not change the success path, add locking, or change an
API. Regression risk is low. Suspend still disables BCK0 before BCK1;
that order predates this patch and is outside the hunk.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` attributes the bad gotos to
`33d919bd51ad12` ("ASoC: mediatek: Change the order of MCLK clock
configuration", PC Liao, 2016-05-26). That commit is an ancestor of
`HEAD`. The file later moved in `6b1e19d91d0bf3` (2016-06-17). The bug
has been in this lineage since the 4.8 era.

**Step 3.2.** Record: No `Fixes:` tag. The introducing commit was read
directly. Its resume hunk added `err_i2s1_m` / `err_i2s2_m` in the wrong
order and never added a BCK1 unwind label.

**Step 3.3.** Record: Recent history of this file is unrelated (debugfs
prefix, local `dev` pointer, buffer preallocation, `RUNTIME_PM_OPS`).
`git log --grep` on this path found no earlier fix for these labels. Not
a multi-patch dependency. Lore shows a 3-patch series, but patches 2 and
3 only change probe logging and are not required for this hunk.

**Step 3.4.** Record: Author is bui duc phuc, not the MediaTek ASoC
maintainer. The same author has a run of mt8195/mt8196 clock error-
handling fixes already applied in this tree. Mark Brown, the ASoC
maintainer, committed this patch upstream.

**Step 3.5.** Record: No prerequisite commit. The local blob of
`mt8173-afe-pcm.c` is `69cadc91c97f`, the same index as the submitted
patch, so it applies as written. `mt8173_afe_runtime_resume()`, the
clock enums, and `clk_prepare_enable()` / `clk_disable_unprepare()` are
all present.

## Phase 4: Mailing list

**Step 4.1.** Record: Thread is https://lore.kernel.org/linux-
sound/20260818104344.37824-1-phucduc.bui@gmail.com/ (msgid
`20260818104344.37824-1-phucduc.bui@gmail.com`). One revision only. No
NAK and no review discussion. Mark Brown applied the series on 30 Aug
2026 to `broonie/sound.git for-7.4` (`7635a23cd6e7` for this patch). No
`Cc: stable` in the thread.

**Step 4.2.** Record: To Mark Brown and Matthias Brugger. Cc Liam
Girdwood, AngeloGioacchino Del Regno, Jaroslav Kysela, Takashi Iwai,
`linux-sound`, `linux-arm-kernel`, `linux-mediatek`, `linux-kernel`. The
ASoC maintainer applied it. No separate `Reviewed-by` from the MediaTek
maintainer appears in the thread.

**Step 4.3.** Record: No bug-report `Link:` or `Reported-by:`. This was
found by inspection, not by a user report or syzbot.

**Step 4.4.** Record: Patch 2/3 replaces `dev_err()` with
`dev_err_probe()` on `devm_clk_get()` failure. Patch 3/3 drops redundant
probe `dev_err()`s. Neither is needed for the resume fix, and neither is
stable material on its own.

**Step 4.5.** Record: The patch thread has no stable discussion. A
stable-list subject search did not turn up this patch.

## Phase 5: Call chain

**Step 5.1.** Record: Only `mt8173_afe_runtime_resume()` is modified.

**Step 5.2.** Record: Callers in this tree:

- `RUNTIME_PM_OPS` on the `mt8173-afe-pcm` platform driver, so runtime
  resume of that device.
- Direct call from `mt8173_afe_pcm_dev_probe()` only when runtime PM is
  not enabled.
- `afe->runtime_resume`, invoked from `mtk_afe_resume()` during
  component system resume. Both the PCM and HDMI components set `.resume
  = mtk_afe_resume`. `mtk_afe_resume()` calls it only when the device is
  not runtime-suspended and `afe->suspended` is set, and it ignores the
  return value. That ignored return is a separate issue and is not what
  this patch changes.

**Step 5.3.** Record: The function calls `clk_prepare_enable()`,
`clk_disable_unprepare()`, and `regmap_update_bits()`. The regmap writes
sit after the last clock enable and are not touched.

**Step 5.4.** Record: Reachable from userspace. Opening a PCM calls
`__soc_pcm_open()` → `snd_soc_pcm_component_pm_runtime_get()` →
`pm_runtime_get_sync()` on the component device, which runs this resume
callback. The bad cleanup runs only if `clk_prepare_enable()` fails for
I2S1_M or I2S2_M. Those clocks are topckgen muxes (`i2s1_m_ck_sel`,
`i2s2_m_ck_sel`); BCK1 is `apll2_div0`. Enable failure there is uncommon
(parent enable or clock-controller runtime PM failure), not the normal
playback path. Anyone who can open the sound device can reach the resume
call; hitting the bug still requires that enable to fail.

**Step 5.5.** Record: The same wrong-label pattern is local to this
function. I2S3 clocks are enabled on the HDMI DAI path via
`mt8173_afe_dais_enable_clks()`, not in this resume sequence. No second
copy of this bug in the file.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`, tagged 2026-11-23). The buggy function
is at `sound/soc/mediatek/mt8173/mt8173-afe-pcm.c` lines 998–1022, still
using `goto err_i2s1_m` / `goto err_i2s2_m` and still missing a BCK1
disable on those paths. The bug dates from 2016 and is in this tree. The
fix was applied upstream to the 7.4 branch and is not in 7.3.6.

**Step 6.2.** Record: Clean apply. The file blob prefix is
`69cadc91c97f`, matching the patch index. The surrounding resume code
matches the pre-image line for line.

**Step 6.3.** Record: No other commit in this file fixes these labels.
`git log --grep='clock error' -- sound/soc/mediatek/mt8173/` is empty.

## Phase 7: Subsystem

**Step 7.1.** Record: ASoC platform driver for MediaTek MT8173 audio,
`CONFIG_SND_SOC_MT8173`, which depends on `ARCH_MEDIATEK`. Criticality
is peripheral: one SoC’s audio frontend, used on MT8173 boards (the DT
node is `mediatek,mt8173-afe-pcm`).

**Step 7.2.** Record: The driver is old and lightly touched. The last
substantive clock change in this function was 2016. Recent commits are
small mechanical updates. The bug is long-standing, not a regression
from a recent refactor.

## Phase 8: Impact and risk

**Step 8.1.** Record: Platform-specific and config-specific. Only MT8173
systems with this AFE driver built in or loaded.

**Step 8.2.** Record: Trigger is `clk_prepare_enable()` failing for
`i2s1_m` or `i2s2_m` during runtime resume (PCM open) or during the
system-resume path that calls `mtk_afe_resume()`. That failure is rare.
An unprivileged user who can open the PCM can invoke resume; they cannot
force the clock enable to fail by themselves.

**Step 8.3.** Record: On that failure, the clock core emits `WARN`
(`already disabled` / `already unprepared`), and BCK1 (and I2S1_M if
I2S2_M failed) stays prepared and enabled. Runtime PM does not run the
suspend callback to balance it, so a later successful cycle leaves the
extra enable in place. That is a persistent audio-clock leak and a
kernel warning, not an oops, hang, data corruption, or privilege
escalation. Severity is medium.

**Step 8.4.** Record: Benefit is real but limited to a rare error path
on one old audio driver: it stops the warning and the stuck clock. Risk
is very low: four lines, success path unchanged, no new API, patch
applies cleanly. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For: the labels are wrong and have been wrong since 2016;
the local file still has them; failure produces a clock-core `WARN` plus
an enable leak that PM will not undo; the fix is tiny and correct; the
ASoC maintainer applied it; it does not need patches 2/3.

Against: no user or syzbot report in the thread; the trigger is an
uncommon `clk_prepare_enable()` failure; impact is a warning and a stuck
clock, not a crash or corruption; the driver is MT8173-only.

Unresolved: no separate test report beyond the maintainer applying the
patch. No evidence in the thread that this failure has been seen on
hardware.

**Step 9.2.** Stable-rules checklist from `Documentation/process/stable-
kernel-rules.rst`:

1. Obviously correct and tested? **PASS** on correctness by inspection.
   **FAIL** on an independent `Tested-by`; Mark Brown applied the v1
   patch as written.
2. Fixes a real bug that affects users? **PASS**. The cleanup is wrong
   whenever those enables fail, and that path is reachable from PCM open
   and from system resume.
3. Important issue? **PASS** as an "oh, that's not good" issue: `WARN`
   plus a clock enable that stays on. Not an oops, hang, or corruption.
4. Small and contained? **PASS**. One function, four lines.
5. No new features or APIs? **PASS**.
6. Applies to this tree? **PASS**. Blob `69cadc91c97f` matches, and the
   pre-image is present.

**Step 9.3.** Record: Not a device ID, quirk, DT update, build fix, or
documentation fix. It qualifies as a normal bug fix.

**Step 9.4.** Backport this commit to 7.3.6. Do not pull patches 2/3
with it; they only change probe log text.

`mt8173_afe_runtime_resume()` enables BCK1 and then the two I2S master
clocks, but its error labels were written backwards in 2016. If `i2s1_m`
or `i2s2_m` fails to enable, the driver disables a clock that never
turned on (`WARN` in `clk_core_disable()` / `clk_core_unprepare()`) and
leaves BCK1 running. Runtime PM then drops the usage count with
`pm_runtime_put_noidle()`, so nothing disables that clock later. The
replacement labels unwind only the clocks that actually enabled. The
change is confined to that error path, matches the file in this checkout
exactly, and does not depend on the logging patches that followed it.

Verification:
- [Phase 1] Parsed the supplied message and the lore copy: subject is a
  fix; only SOB and Link tags; no Fixes/Reported-by/stable tag.
- [Phase 2] Read `mt8173_afe_runtime_resume()` at lines 973–1032 and
  compared it to the diff. Confirmed wrong gotos and the missing BCK1
  disable.
- [Phase 2] Read `clk_core_disable()` (`drivers/clk/clk.c` around line
  1258) and `clk_core_unprepare()` (around line 1116): count of 0 warns
  and returns.
- [Phase 2] Read `snd_soc_pcm_component_pm_runtime_get()`: failure uses
  `pm_runtime_put_noidle()`, so suspend is not invoked.
- [Phase 3] `git blame -L 960,1060` and `git show 33d919bd51ad12`: bad
  labels added 2016-05-26. `git merge-base --is-ancestor 33d919bd51ad12
  HEAD` succeeded.
- [Phase 3] `git log --oneline -30 --
  sound/soc/mediatek/mt8173/mt8173-afe-pcm.c` and a path-limited grep:
  no prior fix for these labels.
- [Phase 4] Fetched the lore mbox for
  `20260818104344.37824-1-phucduc.bui@gmail.com`. Single revision; Mark
  Brown applied 1/3–3/3 to `for-7.4`; patches 2 and 3 are logging only;
  no NAK and no stable nomination.
- [Phase 4] Stable-list subject search did not contain this patch. No
  user bug report was linked.
- [Phase 5] Callers: `RUNTIME_PM_OPS` and probe in `mt8173-afe-pcm.c`;
  `mtk_afe_resume()` in `mtk-afe-fe-dai.c`; component `.resume` hooks at
  lines 677 and 686. PCM open path confirmed in `sound/soc/soc-pcm.c`
  `__soc_pcm_open()`.
- [Phase 5] DT and clk driver: `i2s1_m` / `i2s2_m` / `bck1` in
  `mt8173.dtsi`; mux/div in `clk-mt8173-topckgen.c`.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Blob prefix of the file is
  `69cadc91c97f`, matching the patch. Buggy gotos still present. Fix is
  not in this tree.
- [Phase 7] `SND_SOC_MT8173` depends on `ARCH_MEDIATEK`
  (`sound/soc/mediatek/Kconfig`).
- [Phase 8] Failure mode verified as clock-core `WARN` plus a leaked
  enable, not a crash. Trigger is a failed `clk_prepare_enable()` on an
  uncommon error path.
- UNVERIFIED: No hardware test report and no user report that this
  enable has actually failed in the field. That did not decide the
  verdict; the wrong cleanup is visible in the code and the warning
  behavior is in `clk.c`.

**YES**

 sound/soc/mediatek/mt8173/mt8173-afe-pcm.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c b/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c
index 69cadc91c97fe..b4c6ef6f0845a 100644
--- a/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c
+++ b/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c
@@ -997,10 +997,10 @@ static int mt8173_afe_runtime_resume(struct device *dev)
 		goto err_bck0;
 	ret = clk_prepare_enable(afe_priv->clocks[MT8173_CLK_I2S1_M]);
 	if (ret)
-		goto err_i2s1_m;
+		goto err_bck1;
 	ret = clk_prepare_enable(afe_priv->clocks[MT8173_CLK_I2S2_M]);
 	if (ret)
-		goto err_i2s2_m;
+		goto err_i2s1_m;
 
 	/* enable AFE clk */
 	regmap_update_bits(afe->regmap, AUDIO_TOP_CON0, AUD_TCON0_PDN_AFE, 0);
@@ -1018,8 +1018,8 @@ static int mt8173_afe_runtime_resume(struct device *dev)
 
 err_i2s1_m:
 	clk_disable_unprepare(afe_priv->clocks[MT8173_CLK_I2S1_M]);
-err_i2s2_m:
-	clk_disable_unprepare(afe_priv->clocks[MT8173_CLK_I2S2_M]);
+err_bck1:
+	clk_disable_unprepare(afe_priv->clocks[MT8173_CLK_BCK1]);
 err_bck0:
 	clk_disable_unprepare(afe_priv->clocks[MT8173_CLK_BCK0]);
 err_top_aud:
-- 
2.53.0

