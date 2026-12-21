Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874867;
	b=krlMtwuSMo6DB1DzCN8sO925a8SVyopHta+E/5p5b30cw178UYxINdq4EYH1kLvVyaw1
	 ZMfvpQ/pqdzZpNl9JQaGqoPRnbqtr9YiHbrpy6SEfPjaYMU7CLnkBtA3+z0UXuOTcezOT
	 8y8YQCmcXP+KJMK+O3SZBOem5CpfkO1cw4WiGVwMUu5j8MZUnbfUSXn27rRbNL6kwhsfB
	 EEKiIFMIupympYOWw01wAlu+Yg3bHqDaaeDTEe9Pg6GZTshLPXAfTn7vnyOdBthZ9vXK/
	 DicVGgLlKr+iS55aRCDN3uLQ9l/faTmG5u2lHhybPBReGbEkUbLhsT66l7xGJpJhMSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0pAAhDci4bXr2aC6qB04QkgJJeht6O31tWsuJhgQuq0=;
	b=keUvPffgtZKofyXaKa9ex0p6pBB+W3OowOiFVtnzhZRpxKvBOLE1xoZ90YDZe/U+DO9d
	 LXv+ns+EbXDwn8fziRm3uc7NPzZWaTu/x42QEuGsTvvsGzjgfI/4pFaVdQyPluj9YsEql
	 CtP6XiE1ZZ9Ptkw8TQtS3FbrfoY7xVPeGAWVX7/x1zI/yiXipfeoAEB0BxEnySzAU4RZ+
	 1f6U0We5jlb7WZ0GjhdDyV5CLtqrxURa6DGiP0HVj4wJdHpcbfX5Z5AXM2brKdysZZlsv
	 LhzDLL3bOzWcPBHX9TFA0Svry5/0YtPkSxSI3ctnhxLwz/m8kcXeDW2Hgkg5uiY7zSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAuGVW81;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934526084E81;
	Mon, 21 Dec 2026 17:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAuGVW81
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46AE31F000DA;
	Mon, 21 Dec 2026 17:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874867;
	bh=0pAAhDci4bXr2aC6qB04QkgJJeht6O31tWsuJhgQuq0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FAuGVW81sUPeop+G7q0xQOSDQFaMzy3C7HcwBNtRsdYtiQXzYBD57GZLfOo9HyqBn
	 JSmiOjR9KOkyzXY3AjsiZFECRUtVsge7P7lGReG+EQMuUugy7jFkGnN83c8c50sPpC
	 Kq5b7bUUcoYhPEQGA9su5S9jLwRG/D/1HF1RTQw7rR5tIx10Lbf27pcCxJBbL4GpyA
	 yPduFzlxQclxvIEWFOXZ/PHWbOWbpGGVg1jTu3/Jz4vGkzgD1SewdqsBrB8sydzn3h
	 v61PlixMKIVUSI9hnihUKFbVMU+BAxHqHybGMsXRBeprbutXB9W+xnGqxbZHo6bs8N
	 S+xRRkmGC2D8A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Khanh Le <khanh.le.xr@renesas.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: ak4619: Add suspend and resume callbacks
Date: Mon, 21 Dec 2026 12:03:42 -0500
Message-ID: <20261221171316.1184659-907-sashal@kernel.org>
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

From: Khanh Le <khanh.le.xr@renesas.com>

[ Upstream commit d5212d2d50f36a132568534ca637b56ae50f3f02 ]

After resuming from S2R, the register cache is out of sync with
the hardware.
Implement suspend and resume callbacks to properly restore
the configuration of the codec on resume.

Signed-off-by: Khanh Le <khanh.le.xr@renesas.com>
Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Link: https://patch.msgid.link/87a4pgzijx.wl-kuninori.morimoto.gx@renesas.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d5212d2d50f3` to the checked-out v7.3.6 tree.** ASoC already
marks the AK4619 register cache dirty on suspend, but the driver has no
resume callback to write the saved settings back to the codec. The patch
supplies that missing operation. It applies cleanly, compiles against
this checkout, and restored a non-default DAC volume in a mocked
suspend/resume test. Physical AK4619 testing remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: ak4619`. Action `Add`. The stated
  intent is to restore the codec configuration after suspend-to-RAM.
- **1.2 Record:** `Signed-off-by` entries are Khanh Le
  `<khanh.le.xr@renesas.com>`, Kuninori Morimoto
  `<kuninori.morimoto.gx@renesas.com>`, and Mark Brown
  `<broonie@kernel.org>`. The sole other trailer is `Link`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  stable `Cc` trailers. [Commit’s Link
  trailer](https://patch.msgid.link/87a4pgzijx.wl-
  kuninori.morimoto.gx@renesas.com)
- **1.3 Record:** The author reports that the register cache and
  hardware disagree after resume. The message identifies the missing
  configuration restore. It gives no affected kernel version, board
  name, register dump, crash trace, or specific audible symptom.
- **1.4 Record:** This is a bug fix under an additive subject. The codec
  already exposes volume and other controls. The callbacks preserve the
  settings those controls programmed across a system sleep cycle.
  [AK4619 controls](/home/sasha/linux-cve/sound/soc/codecs/ak4619.c:299)

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/soc/codecs/ak4619.c`, with 19
  insertions and zero deletions. One hunk adds `ak4619_suspend()` and
  `ak4619_resume()` and registers them in `soc_component_dev_ak4619`.
- **2.2 Record:** Before the patch, component suspend could mark the map
  dirty, but component resume had no AK4619 callback. After the patch,
  suspend switches the map to cache-only mode and marks it dirty. Resume
  enables hardware access before calling `regcache_sync()`. This
  ordering matters because `regcache_sync()` rejects a map still in
  cache-only mode. [ASoC suspend dispatch](/home/sasha/linux-
  cve/sound/soc/soc-core.c:733) · [Regcache sync](/home/sasha/linux-
  cve/drivers/base/regmap/regcache.c:415)
- **2.3 Record:** The bug is failure to restore hardware state. When a
  register returns to its reset default, the cache can still hold its
  previous, non-default value. Marking the map dirty records the need to
  restore it. Syncing the maple cache performs the writes for eligible
  registers. [Register selection](/home/sasha/linux-
  cve/drivers/base/regmap/regcache.c:340) · [Maple
  sync](/home/sasha/linux-cve/drivers/base/regmap/regcache-maple.c:238)
- **2.4 Record:** The fix is narrow. Probe successfully creates the
  device regmap before registering the component, and the driver uses
  existing callback signatures. The repeated dirty mark sets the same
  flags. One limitation matters on I²C failure: the new callback returns
  the sync error, but the local ASoC wrapper discards it and clears the
  component’s suspended flag. [AK4619 probe](/home/sasha/linux-
  cve/sound/soc/codecs/ak4619.c:866) · [Dirty
  marking](/home/sasha/linux-cve/drivers/base/regmap/regcache.c:634) ·
  [ASoC resume wrapper](/home/sasha/linux-cve/sound/soc/soc-
  component.c:316)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the component registration and maple-
  cache configuration to `ca73d314363d`, “ASoC: Add ak4619 codec
  support.” The callback omission dates to that driver introduction.
  Ancestry checks place it after v6.10 and in v6.11-rc1, as well as in
  local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. I checked the
  introducing commit identified by blame directly.
- **3.3 Record:** The local file history contains six commits. The most
  recent, `23ad6257cea2d`, changes automatic DAI format selection. None
  supplies a resume restore. Upstream’s later optional powerdown-GPIO
  change, `f38638f5181ab`, concerns probe and is not a prerequisite.
- **3.4 Record:** Khanh Le authored both the original driver and this
  fix and is named in `MODULE_AUTHOR`. Those were the two matching
  commits in the scoped ASoC author history through the candidate.
- **3.5 Record:** No prerequisite emerged from the file history or
  callback-name searches. The exact source file the candidate was
  written against is present locally, and the required ASoC and regmap
  interfaces compile here.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the patch by patch ID. It found one
  revision, v1. Morimoto suggested using `snd_soc_component_to_regmap()`
  and mentioned a v2, then withdrew the suggestion after checking that
  the accessor did not exist. Brown acknowledged applying v1 upstream.
  The four-message thread contains no NAK, outstanding change request,
  or stable nomination. [Original discussion](https://lore-
  kernel.gnuweeb.org/linux-sound/87a4pgzijx.wl-
  kuninori.morimoto.gx@renesas.com/T/)
- **4.2 Record:** Morimoto sent the patch to Brown and Le and copied
  `linux-sound@vger.kernel.org`. `MAINTAINERS` lists Brown as an ASoC
  maintainer. His reply confirms maintainer handling. The thread
  contains no independent test report. [ASoC
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **4.3 Record:** The commit links to the submission itself. Searching
  the archive for the codec and cache-mismatch description found the
  submission and replies, with no separate corroborating AK4619 bug
  report identified. The number of affected users is unknown.
- **4.4 Record:** The submission was a standalone patch. `b4 dig -a`,
  the original subject, and Brown’s `1/1` acknowledgment agree. [Patch
  thread](https://patch.msgid.link/87a4pgzijx.wl-
  kuninori.morimoto.gx@renesas.com)
- **4.5 Record:** Searches of the stable-list mirror by codec subject
  and cache description found no matching discussion. Direct lore access
  was intermittently unavailable. This search result carries no weight
  in the verdict. [Stable-list subject search](https://lore-
  kernel.gnuweeb.org/stable/?q=s%3Aak4619)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The two new functions are `ak4619_suspend()` and
  `ak4619_resume()`. The component driver table is the only existing
  object changed.
- **5.2 Record:** `snd_soc_suspend()` dispatches through
  `snd_soc_component_suspend()` for eligible components. The AK4619 sets
  `idle_bias_on = 1`, so standby qualifies, as does bias-off. Links
  marked `ignore_suspend` are skipped. On wake, `snd_soc_resume()`
  schedules `soc_resume_deferred()`, which calls
  `snd_soc_component_resume()` for suspended components before resuming
  DAPM streams and unmuting playback. [Suspend
  eligibility](/home/sasha/linux-cve/sound/soc/soc-core.c:704) · [Resume
  ordering](/home/sasha/linux-cve/sound/soc/soc-core.c:775)
- **5.3 Record:** Both callbacks obtain the device’s regmap with
  `dev_get_regmap()`. Suspend calls `regcache_cache_only(true)` and
  `regcache_mark_dirty()`. Resume calls `regcache_cache_only(false)` and
  `regcache_sync()`. The existing AK4619 bias callback writes only
  `PWR_MGMT`, so it cannot restore a DAC volume register. [Bias
  callback](/home/sasha/linux-cve/sound/soc/codecs/ak4619.c:509)
- **5.4 Record:** System suspend is reachable through
  `/sys/power/state`, the kernel PM core, and the sound card’s PM
  operations. The local Geist and Gray Hawk Single device trees wire
  this codec to audio-graph cards, whose drivers use `snd_soc_pm_ops`.
  These are concrete configurations for the call path. Physical
  reproduction on either board is unverified. [Geist
  codec](/home/sasha/linux-cve/arch/arm64/boot/dts/renesas/r8a779md-
  geist.dts:317) · [Gray Hawk Single codec](/home/sasha/linux-
  cve/arch/arm64/boot/dts/renesas/gray-hawk-single.dtsi:534)
- **5.5 Record:** The local AK4613 and AK4642 drivers use the same
  regmap lookup and the same sequence in both callbacks.
  [AK4613](/home/sasha/linux-cve/sound/soc/codecs/ak4613.c:793) ·
  [AK4642](/home/sasha/linux-cve/sound/soc/codecs/ak4642.c:522)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. Its AK4619 component has the affected registration and
  cache configuration. [Local component driver](/home/sasha/linux-
  cve/sound/soc/codecs/ak4619.c:802)
- **6.2 Record:** The working file, the `HEAD` blob, and the candidate’s
  parent blob all hash to `d9c9f6b200284a97b14d7d5faf44283ffeda52d8`.
  `git apply --check` passed on the upstream diff. No adaptation is
  needed.
- **6.3 Record:** The local driver contains no `regcache_sync()` or
  equivalent resume callback. The scoped history search found no
  alternative fix, and the generic component resume wrapper provides no
  fallback sync.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** in the requested reach classification.
  The change affects one I²C audio codec under `CONFIG_SND_SOC_AK4619`.
  It changes no common ASoC or regmap code. [Codec
  configuration](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:619)
- **7.2 Record:** The latest 20 local commits under `sound/soc/codecs/`
  show active work across several drivers. The six commits in the AK4619
  file’s local history show comparatively little churn there.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are those running an AK4619 on a system
  that suspends the codec and loses its programmed register state. The
  driver exposes DAC and ADC volume, input selection, and other settings
  backed by those registers.
- **8.2 Record:** The trigger is a qualifying system sleep/resume with a
  hardware register returning to a different value from the cached
  setting. Its frequency on deployed boards is unknown. The direct
  `/sys/power/state` interface is mode `0644`, writable by its owner.
  Ordinary audio I/O is not the trigger identified in the report.
  [Power-state handler](/home/sasha/linux-cve/kernel/power/main.c:799) ·
  [Attribute permissions](/home/sasha/linux-cve/kernel/power/power.h:89)
- **8.3 Record:** **MEDIUM** severity. The established failure is
  incorrect codec configuration after wake. In the mocked test, the
  original path left the DAC volume register at `0x18` while its cache
  held `0x28`. The patched path restored `0x28` on two successive
  cycles. No physical audio measurement, system crash, security impact,
  or persistent data loss was established.
- **8.4 Record:** **Meaningful benefit for affected systems, low
  regression risk.** Restoring user-programmed state fixes a functional
  PM defect. The change is confined to the codec’s sleep callbacks, uses
  a sequence already present in sibling drivers, and applies verbatim.
  The principal remaining uncertainty is physical-board validation.

### Phase 9 — Stable criteria and synthesis

- **9.1 Record:** Evidence for backporting includes the author’s failure
  report, the missing restore in local code, the exact preimage match,
  sibling-driver precedent, a successful object build, and the callback
  test. Limitations are the absence of a physical S2R result, unknown
  field incidence, and the core wrapper’s handling of sync errors.
- **9.2 Record:** The six requested checks are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Verified regcache ordering,
compiled the patched object, and exercised the callbacks with a mocked
regmap. Hardware validation remains open. |
| Fixes a real user-affecting bug | PASS | The author reports lost
synchronization. Local code confirms that programmed mixer state lacks a
resume restore. |
| Important issue | PASS | An existing hardware function loses its
configuration across suspend. This is a functional audio defect of
medium severity. |
| Small and contained | PASS | One codec file, 19 insertions, zero
deletions. |
| No new feature or API | PASS | Two private callbacks use existing
interfaces to preserve existing settings. |
| Applies to this tree | PASS | Identical preimage and successful `git
apply --check` on v7.3.6. |

- **9.3 Record:** No special exception is needed. This qualifies as an
  ordinary hardware-specific suspend/resume correctness fix.
- **9.4 Record:** The demonstrated restore gap and low-risk, directly
  applicable fix warrant backporting to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject and blobs to upstream `d5212d2d50f3`.
Read the full Git message and trailers and compared them with the
supplied candidate. |
| 2 | Inspected the parent-to-candidate diff, numstat, probe, bias
callback, regcache implementation, and maple backend. Confirmed one
hunk, `+19/-0`, the map lifetime, and the required operation order. |
| 3 | Ran line-limited `git blame`, inspected `ca73d314363d`, checked
release and `HEAD` ancestry with `git merge-base --is-ancestor`, and ran
path-limited file, author, and function-history searches. Inspected the
later powerdown-GPIO change for dependency direction. |
| 4 | Initial `b4 dig` returned HTTP 503. The retry and `-a`, `-w`, and
`-m` succeeded. Read all four messages, checked `MAINTAINERS`, and
searched the lore mirror for revisions, bug reports, and stable
discussion after direct archive requests failed. |
| 5 | Semcode was unavailable. Traced callers and callees in the local
PM, ASoC, codec, and regmap sources. Checked audio-graph PM
registration, both board descriptions, and both sibling drivers. |
| 6 | Checked `git describe HEAD`, Makefile version fields, blob
identities, local history, and the absence of a generic resume sync. The
exact upstream patch passed `git apply --check` and `git diff --check`.
|
| 7 | Inspected codec Kconfig and Kbuild entries and compared the latest
20 codec-subsystem changes with the local AK4619 history. |
| 8 | Built the patched driver as an isolated x86 object with `W=1`
against v7.3.6 headers. The workspace configuration disables ASoC, so
this was a targeted compile. Exercised the candidate callback bodies and
local ASoC wrappers with a mocked regmap, including two restore cycles
and an injected `-EIO`. The callback returned the error and the wrapper
cleared its suspended flag. [Test
harness](/tmp/ak4619-review.in7DZ1IV/exercise.c) |
| 9 | Read the checkout’s stable rules and applied them to the verified
scope, failure, test coverage, and applicability. Physical AK4619
operation, the precise audible symptom, and field incidence remain
**unverified**. |

**YES**

 sound/soc/codecs/ak4619.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/sound/soc/codecs/ak4619.c b/sound/soc/codecs/ak4619.c
index d9c9f6b200284..5252b30669d48 100644
--- a/sound/soc/codecs/ak4619.c
+++ b/sound/soc/codecs/ak4619.c
@@ -799,7 +799,26 @@ static const struct snd_soc_dai_ops ak4619_dai_ops = {
 	.num_auto_selectable_formats	= ARRAY_SIZE(ak4619_dai_formats),
 };
 
+static int ak4619_suspend(struct snd_soc_component *component)
+{
+	struct regmap *regmap = dev_get_regmap(component->dev, NULL);
+
+	regcache_cache_only(regmap, true);
+	regcache_mark_dirty(regmap);
+	return 0;
+}
+
+static int ak4619_resume(struct snd_soc_component *component)
+{
+	struct regmap *regmap = dev_get_regmap(component->dev, NULL);
+
+	regcache_cache_only(regmap, false);
+	return regcache_sync(regmap);
+}
+
 static const struct snd_soc_component_driver soc_component_dev_ak4619 = {
+	.suspend		= ak4619_suspend,
+	.resume			= ak4619_resume,
 	.set_bias_level		= ak4619_set_bias_level,
 	.controls		= ak4619_snd_controls,
 	.num_controls		= ARRAY_SIZE(ak4619_snd_controls),
-- 
2.53.0

