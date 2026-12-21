Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874081;
	b=nl7F4FO5xMR89l2B9cz+n5n9wgPguuEnsLTBWszRgC+KC+osEKKoujbOWeIW1BqNsfIo
	 8AVXXzAWgl67c99Nl6HY48VioaAxF0o+MLF79Yysctp6mpXO9BOiEk6+vqVJSqaM4F6b1
	 0xkv19MILcoXUnYGdExg7YHIDI/afvakNWDyBwWmaCq3NPGjzfhVVfVcEcxH043Fkgvnu
	 t1CTFDrdbIEIhp75l1CAArGSWgq0l587TWW7eztGHFrTaVanPj3GQIo5hD7K2h1N6Vlkc
	 gs84WCqC7NvfjFUOaxwh0e3Y7q6GJwwYHm+SP+/eVp6h5KbrIArmRdYszzSPAa9v0WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=T2poLZgTHBt1qXlSGyMel9dy3jHCH6Me1UJih8rEi2U=;
	b=y24foy1+o0+Ku9Wh99BQnoL21QFKf4FOfODaZ5CVJMbG2p+KObgWG+a8ZuBM2uAQJNtF
	 V35eBvd5XK+QQAhssDTmZ1e1YmJ97Uk3TcaNJ6K+NgiOlR7FHyLnFi41TJCGCkGxXKCv8
	 xncOwM5aPfb7zLggAB79+xLPHJLTopDVr8SEQzHbpjYB+rIGLk99/NWXqG9wuIRTo6qjV
	 4MZpqv2JDuLdriF3JGCe+79qfvYk22KpGBaGtBjllhShaCQCcgk/nRogJJKci8lIBHoTT
	 ui9Me9GQZJ1Ot7zyi6D25XecMlc5RYS6Elhk8eGvOG5DW44XM6d8AufYIRSJeRY0pKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUmhUOLG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C637360E0E7E;
	Mon, 21 Dec 2026 17:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUmhUOLG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956EE1F000DB;
	Mon, 21 Dec 2026 17:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874081;
	bh=T2poLZgTHBt1qXlSGyMel9dy3jHCH6Me1UJih8rEi2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XUmhUOLGSrtM0kUiY2DC0QwXEqfyzhu1KHjEFuUHNQ1TvXgtIWAXJwoEFdnhEH89C
	 6RZhrqNZULwUR2wqgsHjfQ/5QTQ0QkrxJsDKOBWgnFyVI7NYM3KRi4VuJR+Y83+sQr
	 rHy519muEf9EYsyYmpCQnzk/iAoztUVMPGNf8x/2HD8hBw5jrr4mgNu2uixaF+Y9Hh
	 98o7NSgy9se/8XT4dUCIGxQnSCpa6QD+xrb8fC8Ua536c2Aq+U5SHGNZMGn7JdZWPu
	 CqsL14edSpAu9KaKok7SorN9I6+sRen7oilznAzGEhdIDKQOzHsA9xZtOA5WrV+QbO
	 /5FkVij3JsAdA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Yi <zhangyi@everest-semi.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: codecs: ES8389: Fix the issue of hpf_freq keep increasing
Date: Mon, 21 Dec 2026 11:56:24 -0500
Message-ID: <20261221171316.1184659-469-sashal@kernel.org>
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

From: Zhang Yi <zhangyi@everest-semi.com>

[ Upstream commit a34544701067e82f00ac643cbf584c6daece1e8a ]

The problem is that on repeated stream runs the value of hpf_freq will keep on
getting updated and drift away from the original setting.
Until hpf_freq increases to a value higher than 1020, find_best_hpf_freq will return false.

Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>
Link: https://patch.msgid.link/20261030021312.2027-1-zhangyi@everest-semi.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `a34544701067` to the checked-out **Linux v7.3.6** tree. With
the driver’s default 16 Hz high-pass filter setting and a supported 16
kHz capture rate, the fourth capture setup returns `-EINVAL`. I
reproduced that failure with the local driver’s HPF code. With the patch
applied, ten consecutive setups succeeded, preserved the 16 Hz setting,
and selected the same coefficients each time.

## Phase 1 — Commit message

- **1.1 Record:** `ASoC: codecs: ES8389` is the subsystem prefix. The
  verb is “Fix.” The stated intent is to stop repeated stream runs from
  changing the saved HPF frequency.
- **1.2 Record:** The complete trailers are `Signed-off-by: Zhang Yi
  <zhangyi@everest-semi.com>`, `Link:
  https://patch.msgid.link/20261030021312.2027-1-zhangyi@everest-
  semi.com`, and `Signed-off-by: Mark Brown <broonie@kernel.org>`. There
  are no reporter, tester, reviewer, acknowledgment, `Fixes`, or stable
  trailers. [Original submission](https://patch.msgid.link/2026103002131
  2.2027-1-zhangyi@everest-semi.com)
- **1.3 Record:** The author describes frequency drift followed by a
  failed lookup. The code clarifies which value exceeds 1020. The saved
  table entry can reach at most 1020, but rescaling that entry for the
  next capture can produce a larger lookup target. The message gives no
  affected version or stack trace.
- **1.4 Record:** This is an explicit functional fix. The diff also
  validates mixer writes against the control’s published 0–1020 Hz
  range.

## Phase 2 — Diff

- **2.1 Record:** One file, `sound/soc/codecs/es8389.c`, changes by **7
  insertions and 10 deletions**. The three affected functions are
  `find_best_hpf_freq()`, `es8389_hpf_set()`, and
  `es8389_pcm_hw_params()`. [Commit
  diff](https://gitorious.ti.com/cgit/ti-linux-kernel/ti-linux-
  kernel/commit/sound?id=a34544701067e82f00ac643cbf584c6daece1e8a)
- **2.2 Record:** The first two hunks remove the helper’s frequency
  output parameter and its `*out = f` assignment. The mixer-setter hunk
  rejects out-of-range input with `-EINVAL`, saves the requested value
  after a successful active or idle write, and removes the debug message
  about the rounded value. The final hunk updates capture setup to
  obtain only the two hardware coefficients.
- **2.3 Record:** This is a state-management bug. The driver used
  `hpf_freq` for both the requested cutoff and a rounded table value
  normalized to 48 kHz. The next setup multiplied that rounded value by
  `48000 / capture_rate` again. The patch keeps the request in
  `hpf_freq` and the coefficient choices in `hpfl` and `hpfr`. [Local
  lookup and mixer code](/home/sasha/linux-
  cve/sound/soc/codecs/es8389.c:102)
- **2.4 Record:** The coefficient table, nearest-entry search, tie
  handling, register masks, and scaled-target limit are preserved. The
  intentional user-visible changes are stable mixer readback and
  explicit rejection of values outside the advertised range. Regression
  risk is low.

## Phase 3 — Git history

- **3.1 Record:** Local blame attributes the writeback and both callers
  to `87592da1a490` (“ASoC: codecs: ES8389: Add private members about
  HPF”). Ancestry checks place its first mainline release in **v7.3**.
  It was absent from v7.2, present in v7.3-rc1, and is an ancestor of
  this checkout.
- **3.2 Record:** There is no `Fixes:` trailer. Inspecting the blame-
  identified commit directly confirmed that it added the mixer control,
  the `*out = f` assignment, and both uses of `&es8389->hpf_freq`.
- **3.3 Record:** The intervening local changes include `acc414eda8e9`,
  which removed a redundant unsigned comparison, `c1e01ea35093`, which
  addressed clock underflow, and `e588e2a1bab0`, which addressed resume
  errors. The frequency writeback survived all three.
- **3.4 Record:** Zhang Yi authored the original HPF implementation and
  other ES8389 clock, initialization, and mixer changes. Mark Brown is a
  listed ASoC maintainer. [Local maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:25662)
- **3.5 Record:** All required fields, register definitions, and callers
  exist locally. The candidate references no companion commit, and the
  unmodified diff passes the local application check.

## Phase 4 — Mailing-list review

- **4.1 Record:** `b4 dig` matched the commit by patch ID. It found v1
  on October 23 and v2 on October 30, 2026. Mark Brown asked for
  `-EINVAL` on out-of-range mixer input. Zhang Yi agreed and made that
  change in v2. Brown then accepted v2 upstream. The retrieved threads
  contain no outstanding objection or reviewer stable nomination. [v1
  review](https://lore.kernel.org/linux-
  sound/179330025628.62540.5715888103847414987.b4-review@b4/) · [v2
  thread](https://lore.kernel.org/linux-
  sound/20261030021312.2027-1-zhangyi@everest-semi.com/T/)
- **4.2 Record:** `b4 dig -w` and the message headers identify `linux-
  sound@vger.kernel.org` and Mark Brown as direct recipients, with
  Takashi Iwai and Zhang Yi copied. Brown’s substantive review is
  visible in the v1 thread.
- **4.3 Record:** The commit link leads to the patch submission. A lore
  search for the author’s drift description returned the two patch
  threads. I found no separate user report, hardware test result, or
  affected-user count.
- **4.4 Record:** The fix was submitted as a single patch in both
  revisions. The earlier six-patch driver series contained the original
  HPF implementation, which is present locally. [Original HPF submission
  ](https://patch.msgid.link/20260630072311.8427-6-zhangyi@everest-
  semi.com)
- **4.5 Record:** A stable-archive search for ES8389 returned nine
  distinct ES8389 subjects. None mentioned HPF, capture, or drift.
  Narrower archive queries returned HTTP 404. I found no stable-specific
  technical objection or nomination in the material retrieved.

## Phase 5 — Code semantics and reachability

- **5.1 Record:** All three modified functions are private to the codec
  driver. The existing mixer getter, capture teardown, and capture
  unmute path establish how the saved state is read, retained, and
  programmed.
- **5.2 Record:** The lookup has exactly two local callers, the HPF
  mixer setter and capture `hw_params`. The setter is the `put` callback
  for `ADC HPF Freq Select`. The PCM callback is registered in
  `es8389_ops.hw_params`. [Mixer registration](/home/sasha/linux-
  cve/sound/soc/codecs/es8389.c:376) · [DAI
  registration](/home/sasha/linux-cve/sound/soc/codecs/es8389.c:913)
- **5.3 Record:** The helper searches the upper triangle of `hpf_table`
  and returns two register coefficients. An active mixer write programs
  them through `regmap_update_bits()`. Capture setup caches them for
  capture unmute. `es8389_pcm_hw_free()` clears `capture_rate` and
  leaves `hpf_freq` in place for the next run. [Capture setup and
  teardown](/home/sasha/linux-cve/sound/soc/codecs/es8389.c:790) ·
  [Capture unmute](/home/sasha/linux-cve/sound/soc/codecs/es8389.c:898)
- **5.4 Record:** The normal userspace capture path runs from
  `SNDRV_PCM_IOCTL_HW_PARAMS` through `snd_pcm_hw_params()`, ASoC PCM
  setup, and `snd_soc_dai_hw_params()` to the codec callback. A negative
  codec return propagates to the PCM request. Mixer writes reach the
  setter through `SNDRV_CTL_IOCTL_ELEM_WRITE`. [PCM
  ioctl](/home/sasha/linux-cve/sound/core/pcm_native.c:3444) · [ASoC
  codec dispatch](/home/sasha/linux-cve/sound/soc/soc-pcm.c:1243) ·
  [Control ioctl](/home/sasha/linux-cve/sound/core/control.c:2057)
- **5.5 Record:** Searching the local codec drivers found both uses of
  this helper in ES8389. A search of neighboring Everest drivers found
  no additional instance of this HPF calculation.

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The local mixer setter and capture setup both pass
  `&es8389->hpf_freq` to the lookup. [Local capture
  call](/home/sasha/linux-cve/sound/soc/codecs/es8389.c:793)
- **6.2 Record:** The exact upstream diff passed `git apply --check
  --verbose`. It also applied to a temporary copy of the local driver,
  and Kbuild compiled the patched `es8389.o` against the checkout.
  Backport difficulty is **clean apply**.
- **6.3 Record:** A path-limited HPF history search and inspection of
  the current function bodies found no equivalent fix. The temporary
  build and test left the tracked driver untouched.

## Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** under the requested classification.
  This is the Everest ES8389 ASoC codec. `CONFIG_SND_SOC_ES8389` depends
  on I²C and controls the driver’s inclusion.
  [Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1314) ·
  [Build rule](/home/sasha/linux-cve/sound/soc/codecs/Makefile:586)
- **7.2 Record:** The last 20 local `sound/soc/codecs` commits include
  codec power, clock, mixer, and channel-count fixes. The subsystem is
  active, and the file-specific history identifies the HPF defect’s
  origin independently.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users recording through an
  ES8389 on a system configured with this driver. The failing branch is
  specific to capture.
- **8.2 Record:** Ordinary capture setup is sufficient for a user with
  access to the PCM device. The driver initializes the cutoff to 16 Hz
  and advertises 16 kHz capture. At that rate, repeated setup and
  teardown trigger the defect deterministically without a mixer write or
  timing race. [Default cutoff](/home/sasha/linux-
  cve/sound/soc/codecs/es8389.h:109) · [Probe
  initialization](/home/sasha/linux-cve/sound/soc/codecs/es8389.c:1099)
  · [16 kHz clock coefficients](/home/sasha/linux-
  cve/sound/soc/codecs/es8389.c:556)
- **8.3 Record:** **MEDIUM severity**, a repeatable loss of recording
  functionality. The compiled logic test produced the following results.
  The fourth original lookup rejects **1104**, while the saved mixer
  value is still **368**.

  | Capture setup at 16 kHz | Original lookup target | Original mixer
  readback | Original result | Patched result |
  |---|---:|---:|---|---|
  | 1 | 48 | 45 Hz | Success | Success, 16 Hz |
  | 2 | 135 | 136 Hz | Success | Success, 16 Hz |
  | 3 | 408 | 368 Hz | Success | Success, 16 Hz |
  | 4 | 1104 | 368 Hz | `-EINVAL` | Success, 16 Hz |

- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The patch restores repeatable capture with the default cutoff.
  A genuinely unrepresentable frequency at a given rate still takes the
  existing error path, and the first valid setup selects the same
  coefficients before and after the change.

## Phase 9 — Synthesis

- **9.1 Record:** The local failure, passing patched test, clean
  application, successful object build, and resolved maintainer feedback
  favor backporting. The user-visible trade-off is that mixer readback
  now consistently reports the requested cutoff. Physical-device
  behavior and field prevalence remain unverified.
- **9.2 Record:** The six requested criteria give the following results.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Removing the writeback
  preserves the request. Repeated-setup and mixer-boundary tests passed.
  |
  | Fixes a real user-visible bug | PASS | A supported capture
  configuration reaches `-EINVAL` on the fourth setup. |
  | Important issue | PASS | Normal recording setup fails with the
  driver default. |
  | Small and contained | PASS | One codec file, three private
  functions, +7/−10. |
  | No new feature or API | PASS | Uses the existing mixer control, DAI
  callback, and register fields. |
  | Applies to the local tree | PASS | Exact diff applies cleanly and
  the patched object compiles. |

- **9.3 Record:** No exception is needed. This qualifies as a driver
  correctness fix.
- **9.4 Record:** The verified capture failure and the small,
  independently applicable correction justify backporting this commit to
  v7.3.6.

## Verification

| Phase | Verification action and result |
|---|---|
| 1 | Matched the supplied subject against path-limited history and read
the full commit message and trailers with `git show`. |
| 2 | Checked the complete changed-file list, `--numstat`, all four diff
hunks, `git diff --check`, and the surrounding local code. Confirmed one
file and +7/−10. |
| 3 | Ran line-range `git blame`, inspected the introducing commit and
the later comparison change, checked release ancestry with `git merge-
base --is-ancestor`, and searched file, author, and helper history with
path limits. |
| 4 | Ran `b4 dig` by commit, then `-a`, `-w`, and `-m` separately after
the installed version rejected combined modes. Read all three v1
messages, both v2 messages, and the earlier HPF review. Direct web
fetches were inaccessible. `b4` retrieved the threads, and a broader
archive query supplied the stable subjects after narrow searches failed.
|
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to verify both helper callers, callback registration, ioctl
dispatch, error propagation, teardown, unmute, and neighboring codec
patterns. |
| 6 | Checked `git describe`, the Makefile version, local HPF history,
exact patch application, and tracked-file status. Kbuild produced the
patched x86-64 object, and `nm` confirmed the mixer setter and PCM
callback were compiled. |
| 7 | Read `MAINTAINERS`, Kconfig, the codec Makefile, and the last 20
path-limited codec commits. |
| 8 | Compiled and ran the original and patched table lookup, getter,
setter, capture HPF block, and teardown in a userspace harness with
hardware I/O stubbed. Confirmed the fourth-run failure, ten successful
patched runs, stable coefficients, active and idle mixer writes, range
endpoints, invalid inputs, and rate-dependent rejection. |
| 9 | Compared those results with the local stable rules. Verification
covers the driver object and HPF logic. A physical ES8389 capture test,
the number of affected users, and independent hardware testing remain
unverified. |

**YES**

 sound/soc/codecs/es8389.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index fcf5db7bfcdfd..9e275516e619f 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -99,7 +99,7 @@ static const u32 hpf_table[10][10] = {
 	{496, 244, 121, 60, 31, 17, 11, 8, 0, 0}
 };
 
-static bool find_best_hpf_freq(u32 target_hz, u8 *hpf1, u8 *hpf2, u32 *out)
+static bool find_best_hpf_freq(u32 target_hz, u8 *hpf1, u8 *hpf2)
 {
 	int best_row = -1, best_col = -1;
 	u32 min_diff = U32_MAX;
@@ -118,7 +118,6 @@ static bool find_best_hpf_freq(u32 target_hz, u8 *hpf1, u8 *hpf2, u32 *out)
 				min_diff = diff;
 				best_row = i;
 				best_col = j;
-				*out = f;
 			}
 		}
 	}
@@ -147,27 +146,25 @@ static int es8389_hpf_set(struct snd_kcontrol *kcontrol,
 	u32 freq;
 	bool hpf;
 
+	if ((ucontrol->value.integer.value[0] > 1020) || (ucontrol->value.integer.value[0] < 0))
+		return -EINVAL;
+
 	if (es8389->hpf_freq == ucontrol->value.integer.value[0])
 		return 0;
 
 	if (es8389->capture_rate) {
 		freq = (ucontrol->value.integer.value[0] * 48000) / es8389->capture_rate;
 
-		hpf = find_best_hpf_freq(freq, &es8389->hpfl, &es8389->hpfr, &es8389->hpf_freq);
+		hpf = find_best_hpf_freq(freq, &es8389->hpfl, &es8389->hpfr);
 		if (!hpf)
 			return -EBUSY;
 
-		if (es8389->hpf_freq != ucontrol->value.integer.value[0])
-			dev_dbg(component->dev, "At the %u Hz sampling rate, %ld Hz could not be obtained."
-				"the frequency has been set to the closest value, %u Hz\n",
-				es8389->capture_rate, ucontrol->value.integer.value[0], es8389->hpf_freq);
-
 		regmap_update_bits(es8389->regmap, ES8389_ADC_HPF1, 0x0f, es8389->hpfl);
 		regmap_update_bits(es8389->regmap, ES8389_ADC_HPF2, 0x0f, es8389->hpfr);
 	} else {
-		es8389->hpf_freq = ucontrol->value.integer.value[0];
 		dev_dbg(component->dev, "PCM_STREAM_CAPTURE is not active.retain the input frequency\n");
 	}
+	es8389->hpf_freq = ucontrol->value.integer.value[0];
 
 	return 1;
 }
@@ -790,7 +787,7 @@ static int es8389_pcm_hw_params(struct snd_pcm_substream *substream,
 	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE) {
 		es8389->capture_rate = params_rate(params);
 		freq = (es8389->hpf_freq * 48000) / params_rate(params);
-		hpf = find_best_hpf_freq(freq, &es8389->hpfl, &es8389->hpfr, &es8389->hpf_freq);
+		hpf = find_best_hpf_freq(freq, &es8389->hpfl, &es8389->hpfr);
 		if (!hpf) {
 			dev_err(component->dev, "The HPF frequency is invalid\n");
 			return -EINVAL;
-- 
2.53.0

