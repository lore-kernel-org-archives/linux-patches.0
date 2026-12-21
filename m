Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873760;
	b=1mMOM2ViB/5ms1qPsPxLH6v6qOlKqa+bQqNkQP/MxAZU8R92V6kVqdES5W8O16JYraGB
	 /OVGEMDYHiAO6p+ZG0oDfScSiiXcyJ8H99J06BNGHPuI+2vYDyw6yf8zVrrLUTF0j4Cys
	 jJbVoUvDYhkVCRaeFIalXzdSrBxHh/7aCfjurQe6xKjmLu7rAYfRnC/kKZ5hafGwVmoil
	 ZUuynyu/rxvEvs9Y5rrqHnMHkrYAO+vtoJ/w3rE4jVAXR9FliQ1tdcXzL+7YtJMuk97Tp
	 V+JXokdj5jR3qNFj8/5RCJpx0ZkWAO9daNnek2RaJ+98TCcQ3LkL5qKw5djUelA78vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UdslqIJ1OJZEadmT0fPjEwuy1qcQTvoAi6LZS9UxBkY=;
	b=T9iKEhQRePVhEOHCpi6YxOd3fRozhY2uOr3XinHO5QlOCF5VHaR68sI4y5Mr+1Gs0hWY
	 nLNmWq6UtHxOzXU+0zxAbIK4rjMmKYbaUvBVRa/GH7NawYO2B94YOc2YoCA6jMmJdRHmx
	 nT7jZc6dK0m6FNNvwrFkurb4XWgP4R+QhpRCeJTyb9cTUmjAjK/OnuS49Ib5et145M1R4
	 a6dZ9QQ9BCruCr7puTDfRKd0zcEt1fkFr+/H4d+i2Po91JXki5CR0ZloiIxpQ7KTi3X0a
	 36yFtfR8ttRjjZhW3N19q5JPJXrtNReWXuzdq/YFkr0XDjweKP9M26SM8JUwUM5ENqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC3dllLV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCBF6081454;
	Mon, 21 Dec 2026 17:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC3dllLV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD6C1F000D9;
	Mon, 21 Dec 2026 17:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873760;
	bh=UdslqIJ1OJZEadmT0fPjEwuy1qcQTvoAi6LZS9UxBkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SC3dllLV10680W85ttqNo+n0upGTYX25j569XGe+jhnY0JB4AmvDpnZzOnLWvxGsD
	 jY2kT3IvKB0KXtpk1Q7dVYuWdam+BEyPbYBmCO4/cApw8puQfL9LEu7ycRWTrDWjpn
	 xfKh7+O45rqB4UK1pYtxuMUeXXpfgTDswIPsRNcz0QJkvQiMhmR0tT3GZH5GJKJjzC
	 FpibR3wExxxmbNv1VsYePjRl3OYA4BU857DDLlDeJhWrhRurIEdkkiaUxpuTU7pMdm
	 EYnyeOpKfRoNIRGjQ0QABG7MuCJr3H8nXXE8XZIHrfjRvkYWnuUcWtrHEfdUVWYbIF
	 LuXBUW9i6TLTA==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: codecs: ES8326: issue about capture pop
Date: Mon, 21 Dec 2026 11:53:42 -0500
Message-ID: <20261221171316.1184659-307-sashal@kernel.org>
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

[ Upstream commit 5541b1384d4c3ac781a774a0587d7aa78b4e37a9 ]

The original 40 ms setting did not work with all CPUs.
To achieve better recording performance on most platforms,
the 40 ms setting has been extended to 100 ms.

Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>
Link: https://patch.msgid.link/20261119112647.6728-3-zhangyi@everest-semi.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5541b1384d4c3` to the checked-out v7.3.6 tree.** The local
ES8326 driver still schedules ADC unmute after 40 ms. The codec vendor
reports that this is too early on some CPU platforms and leaves an
audible pop at recording startup. The one-line change applies cleanly
and the patched driver object compiles. Its trade-off is specific: all
ES8326 capture paths using this callback schedule unmute a nominal 60 ms
later. [Local capture path](/home/sasha/linux-
cve/sound/soc/codecs/es8326.c:665) · [Vendor
submission](https://lore.kernel.org/linux-
sound/20261119112647.6728-3-zhangyi@everest-semi.com/)

### Phase 1 — Commit message

- **1.1 Record:** The prefix is `ASoC: codecs: ES8326`. The subject
  names the capture pop without an action verb. The body gives the
  action as extending the delay from 40 to 100 ms.
- **1.2 Record:** The complete trailers, in order, are `Signed-off-by:
  Zhang Yi <zhangyi@everest-semi.com>`, `Link:
  https://patch.msgid.link/20261119112647.6728-3-zhangyi@everest-
  semi.com`, and `Signed-off-by: Mark Brown <broonie@kernel.org>`. There
  are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`,
  or `Cc` trailers. [Upstream commit](https://git.kernel.org/linus/5541b
  1384d4c3ac781a774a0587d7aa78b4e37a9)
- **1.3 Record:** Zhang reports that 40 ms was insufficient on some
  CPUs. The earlier patch explains that the pop occurs when the audio
  frame clock, LRCK, becomes active. The November submission identifies
  no CPU model, affected kernel version, measured settling time, or
  reproduction procedure. [November
  patch](https://lore.kernel.org/linux-
  sound/20261119112647.6728-3-zhangyi@everest-semi.com/) · [Original
  explanation](https://lore.kernel.org/linux-
  sound/20260901104946.20114-1-zhangyi@everest-semi.com/)
- **1.4 Record:** “Better recording performance” refers to an audible
  defect. Both the subject and the series cover letter identify pop
  suppression as the purpose of the delay changes. [Series cover
  letter](https://lore.kernel.org/linux-
  sound/20261119112647.6728-1-zhangyi@everest-semi.com/)

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/soc/codecs/es8326.c`, with one
  insertion and one deletion in `es8326_mute()`. One integer literal
  changes.
- **2.2 Record:** On capture unmute, the driver sleeps for 300 ms,
  applies the existing revision-dependent register settings, then queues
  `capture_pop_work`. The patch changes that last delay from 40 to 100
  ms. The worker clears the four low bits of `ES8326_ADC_MUTE`. [Capture
  unmute](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:665) ·
  [Worker](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:779)
- **2.3 Record:** This is a hardware timing workaround. Deferring the
  register write gives the reported startup transient more time to pass
  while the ADC is muted. The code uses a timer and does not measure
  clock readiness.
- **2.4 Record:** The edit is confined to the existing deferred
  operation. The concrete regression risk is a longer muted interval at
  the beginning of capture on systems where 40 ms already sufficed. The
  extra 60 ms is a nominal workqueue delay, not an additional
  synchronous sleep in PCM prepare.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both the queue call and the 40 ms
  value to `4cb4aead98380`, an earlier commit with the **same subject**.
  Ancestry checks place that implementation first in v7.3-rc3 and
  confirm it is in local `HEAD`. The recording-noise issue itself
  predates that timer. [Original timer
  change](https://git.kernel.org/linus/4cb4aead98380) · [Earlier
  capture-noise fix](https://git.kernel.org/linus/8c99a0a607b5e)
- **3.2 Record:** There is no `Fixes:` target. Following blame instead
  showed that `4cb4aead98380` replaced an immediate ADC unmute with
  delayed work. The two subsequent local file changes concern resume
  error reporting and ALC recovery.
- **3.3 Record:** Local history includes earlier capture-noise and mic-
  bias fixes. The November candidate is patch 2 of 4. Its hunk uses the
  existing worker and register path.
- **3.4 Record:** Zhang Yi is a recurring Everest codec contributor and
  authored the original delayed unmute. Local author history also shows
  ES8326 ALC recovery and ES8389 fixes. `MAINTAINERS` lists Mark Brown
  and Liam Girdwood for ASoC. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:25662)
- **3.5 Record:** The required prerequisite is `4cb4aead98380`.
  Inspection of the sibling diffs found no code dependency on their
  clock-table, filter, or calibration changes. Applying and compiling
  patch 2 alone confirms that conclusion for this checkout.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the exact patch ID. `b4 dig -a` found
  v1. The six-message thread contains the cover letter, four patches,
  and Mark Brown’s upstream application reply. It contains no NAK,
  revision request, stable nomination, or independent test report.
  [Patch thread](https://lore.kernel.org/linux-
  sound/20261119112647.6728-1-zhangyi@everest-semi.com/T/)
- **4.2 Record:** `b4 dig -w` and the message headers confirm that the
  patch went to `linux-sound@vger.kernel.org` and Mark Brown, with
  `tiwai@suse.com` and Zhang Yi copied. Brown signed and applied it.
  [Maintainer reply](https://lore.kernel.org/linux-
  sound/179511021913.116416.5542166973790534976.b4-ty@b4/)
- **4.3 Record:** The candidate’s `Link:` leads to the patch itself. The
  September RFC documents the original noise, and the November
  submission reports the remaining platform dependence. I found no
  independent reporter, recording, affected-user count, or hardware test
  result for 100 ms. [September RFC](https://lore.kernel.org/linux-
  sound/20260901104946.20114-1-zhangyi@everest-semi.com/)
- **4.4 Record:** Patch 1 changes a clock coefficient, patch 3 changes
  high-pass filter initialization, and patch 4 extends a calibration
  wait. The series’ explicit test result concerns **200 ms in patch 4**.
  It does not establish that the 100 ms capture delay was tested.
  [Calibration patch](https://lore.kernel.org/linux-
  sound/20261119112647.6728-5-zhangyi@everest-semi.com/)
- **4.5 Record:** No stable-specific discussion was verified. Direct web
  access to lore returned HTTP 403, and targeted stable-archive queries
  returned HTTP 404. `b4` successfully retrieved both original sound-
  list threads.

### Phase 5 — Code semantics

- **5.1 Record:** `es8326_mute()` is the only modified function.
  `es8326_capture_pop_handler()` performs the deferred register write.
- **5.2 Record:** The codec registers `es8326_mute` as its DAI
  `.mute_stream` callback with `.no_capture_mute = 0`.
  `snd_soc_dai_digital_mute()` dispatches to it. For this codec, ASoC
  requests unmute during PCM prepare and mute during hardware cleanup.
  [Codec operations](/home/sasha/linux-
  cve/sound/soc/codecs/es8326.c:729) · [DAI dispatch](/home/sasha/linux-
  cve/sound/soc/soc-dai.c:561) · [PCM prepare](/home/sasha/linux-
  cve/sound/soc/soc-pcm.c:1082)
- **5.3 Record:** The relevant calls are `queue_delayed_work()` and the
  worker’s `regmap_update_bits()`. I²C probe initializes the worker.
  Capture mute and codec suspend each call `cancel_delayed_work_sync()`.
  [Capture mute](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:632) ·
  [Suspend](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:1165) ·
  [Probe](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:1317)
- **5.4 Record:** An application with capture-device access can reach
  this through `SNDRV_PCM_IOCTL_PREPARE`, the PCM prepare operation,
  ASoC `__soc_pcm_prepare()`, and DAI mute dispatch. Dynamic PCM also
  prepares its codec back end through `__soc_pcm_prepare()`. [ALSA
  ioctl](/home/sasha/linux-cve/sound/core/pcm_native.c:3460) · [Dynamic
  PCM back end](/home/sasha/linux-cve/sound/soc/soc-pcm.c:2621)
- **5.5 Record:** A search of the ES83xx codec sources found
  `capture_pop_work` only in ES8326. The neighboring ES8389 driver
  clears its capture mute directly. [ES8389 capture
  unmute](/home/sasha/linux-cve/sound/soc/codecs/es8389.c:900)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138e`. The checked-out source passes `msecs_to_jiffies(40)`
  to this worker. [Local timer](/home/sasha/linux-
  cve/sound/soc/codecs/es8326.c:672)
- **6.2 Record:** `git apply --check --verbose` succeeded with a
  115-line offset and no edit required. I applied the upstream diff to a
  temporary copy of the local source and compiled `es8326.o` against the
  checkout’s prepared kernel headers.
- **6.3 Record:** The local file contains earlier pop mitigations. Its
  current timer, blame, and path-limited history establish that it still
  uses the original 40 ms workaround.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, in the requested classification. The
  change affects one ASoC codec. Its driver is built under
  `CONFIG_SND_SOC_ES8326`, which depends on I²C. The Intel SOF machine
  driver explicitly binds the `ESSX8326` device to its capture-capable
  DAI. [Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1293) ·
  [Machine binding](/home/sasha/linux-
  cve/sound/soc/intel/boards/sof_es8336.c:698)
- **7.2 Record:** The codec subsystem is active. The latest 20 local
  commits under `sound/soc/codecs` include clocking, power, control, and
  codec-specific fixes. The age of this particular timer is established
  by blame and release ancestry.

### Phase 8 — Impact and risk

- **8.1 Record:** Users recording through an ES8326 are the affected
  population. The vendor reports the defect on a subset of CPU platforms
  but does not name them.
- **8.2 Record:** The trigger is normal capture preparation on affected
  hardware. A user with ordinary permission to record can reach it. The
  frequency of audible pops on any particular machine is unverified.
- **8.3 Record:** **MEDIUM** severity. The reported failure is an
  audible artifact in captured audio at startup. That directly affects
  the recording.
- **8.4 Record:** **Moderate benefit, low implementation risk.** The
  benefit is suppressing the vendor-reported pop. The cost is that valid
  audio arriving early may remain muted longer. Actual lost audio
  duration depends on when recording starts relative to the queued work
  and was not measured.

### Phase 9 — Synthesis

- **9.1 Record:** The case for backporting rests on the vendor’s report,
  the exact 40 ms path in this tree, the established purpose of that
  worker, and a clean one-line backport. The counterweight is the extra
  mute time for every ES8326 capture unmute. The affected CPU models,
  independent hardware validation, and measured improvement remain
  unknown.
- **9.2 Record:** The six requested criteria are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8).

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | FAIL | The code change is direct and
  compiles. Functional verification of 100 ms on hardware was
  unavailable. |
  | Fixes a real user-visible bug | PASS | The codec vendor documents a
  residual capture pop. |
  | Important issue | PASS | Audible recording defect, medium severity,
  covered by the hardware-workaround rule. |
  | Small and contained | PASS | One literal in one codec callback. |
  | No new feature or API | PASS | Only the existing workqueue delay
  changes. |
  | Applies to this tree | PASS | Clean apply check and successful
  patched-object compilation. |

- **9.3 Record:** The applicable exception is a **hardware timing
  workaround** in an existing driver.
- **9.4 Record:** The reported recording defect and the narrow, verified
  local change justify backporting despite the gap in hardware test
  evidence.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied blob IDs, subject, body, and trailers to
`5541b1384d4c3` with `git log` and `git show`. Distinguished it from the
September commit with the identical subject. |
| 2 | Inspected the upstream blob diff, commit diff, `--numstat`, and
local callback and worker. Confirmed one replacement and the ADC mute-
register operation. `git diff --check` passed. |
| 3 | Ran line-limited blame, inspected the original commit, checked
release ancestry with `git merge-base --is-ancestor`, and read path-
limited file, function, and author history. Confirmed the prerequisite
and inspected all three sibling changes. |
| 4 | Ran `b4 dig` with `-a`, `-w`, and `-m`, read both archived
threads, checked recipients against `MAINTAINERS`, and searched by
subject, author, and stable-list scope. An initial archive-library query
needed configuration initialization. After retry, sound-list searches
succeeded. The targeted stable searches returned 404. |
| 5 | Traced the capture ioctl, PCM and dynamic PCM prepare paths, DAI
dispatch and flags, work initialization, cancellation, and ADC unmute.
Searched neighboring codec sources for the same pattern. |
| 6 | Checked `git describe HEAD`, the Makefile version, and local
source. Dry-ran the exact patch, compiled the patched temporary copy to
an x86-64 relocatable object, and verified the checkout’s driver file
remained clean. |
| 7 | Read the ASoC maintainer entry, codec Kconfig and Makefile, Intel
SOF binding, and the latest 20 codec-subsystem commits. |
| 8 | Compared the author’s symptom report with the reachable capture
branch and calculated the nominal 60 ms difference. No `/dev/snd` device
was available for a recording test. |
| 9 | Read the checked-out stable rules and confirmed the candidate is
an ancestor of `origin/master`. **Unverified:** hardware effectiveness
of 100 ms, affected CPU models and user count, measured leading-audio
loss, and stable-list discussion outside the retrieved threads. |

**YES**

 sound/soc/codecs/es8326.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8326.c b/sound/soc/codecs/es8326.c
index 78330b6799981..19a8e8e5ed9ed 100644
--- a/sound/soc/codecs/es8326.c
+++ b/sound/soc/codecs/es8326.c
@@ -670,7 +670,7 @@ static int es8326_mute(struct snd_soc_dai *dai, int mute, int direction)
 			}
 
 			queue_delayed_work(system_dfl_wq, &es8326->capture_pop_work,
-				   msecs_to_jiffies(40));
+				   msecs_to_jiffies(100));
 		}
 	}
 	return 0;
-- 
2.53.0

