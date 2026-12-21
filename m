Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873711;
	b=4x0Zv6DN/T6LOryTLDx+iNRBWPyB4XNYiPG+2l54D0I3ivGDjsyLN/1FHYGPUxT1Rehz
	 w5e5nmPnwDJetfcP/4nzj/pwxGh78LbpnwjMsHNfs9ZyaIeofX362ZPMM5AG/TpXAIdN/
	 UAJ0AXYdu6eDJbg+Vql7ZSXRjNSseVv60v7XJ9hro79D76gbGiSso3XZXMfQUdcYco8Wl
	 ZkqMuwc8HzZDTkFpWGk/bDZT0bkrrY5++BpLqN86amRamN2HqWJiTP/gpy187lLUySmFO
	 nWrMdpobzCz/AErWR7z5RnVtMzbTf7NCxwAWIABWh9/5Pmh1iHIzdAGU2wgkhAsr3Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bQVUKLFhMWRMQ4L994WdPOfrAXSPXEFpVNGNExW0jJk=;
	b=F5RBdyH7fHMVpZ4lP8t0R+cU5tlVWi7jWmynGV6KhfZH561hkosGuQRwNXUo2BpHsZM1
	 xa88Ek78sE3yBgdYp0ry1q6L7zL8riWZNMImtSMGu81Yaeje8nan4PlQiTPc7SPASAdfK
	 VQNoSTOhL08KD42ku5LQtXUqaqjyQ7sgzeihU416COgGqEMmpu9Vt7Y6q4CrLlYq52f7N
	 F0gf6GfsiOsgOybedw3G0gsBfc8K87ZEAqozoSBWDwl1VM1FdiTFxGhcUjFD42v/TioJd
	 fKtNEK/Tvx4EN4DlRGPCgZ32/LYNz2yxdq19aaZTJjg1tKWAZ+tGqIYiGRlt9mDeRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoKDYoiK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE0A606F3AB;
	Mon, 21 Dec 2026 17:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoKDYoiK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E231F000DB;
	Mon, 21 Dec 2026 17:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873711;
	bh=bQVUKLFhMWRMQ4L994WdPOfrAXSPXEFpVNGNExW0jJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SoKDYoiKqEkRXUtqA7VmmVMaTfkB94TXnzLMwgScbvCooWS6LeaQa6chPVs++LR3g
	 A80Jzi2ic8U6OfJkNN0OLsJjFFetHchiIxTIArJCTkgFjcHZsd2bL8af6GVaN7I4qJ
	 CaynFd2uDGgdYLXGbOdJzFUVtZP5je2HYAokBR+uCVrJ+8W0Nt1zYQaF7jOwql0EYm
	 6OnCKhsz2cgCKbQlNqgxEyDXpxR/UKaSJUYZsrTViHpp2txlERZ68nwVrMwk6LHXJF
	 1Ya35bGWN4THXLp2hZZ8ava8sXk96QiJhWUm0qWEiHUUQnsc/FlLWNedspfZSLvX3Z
	 yDAW7Ic2QVvBw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	oder_chiou@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: codecs: rt5616: Move mclk acquisition to the i2c probe
Date: Mon, 21 Dec 2026 11:53:14 -0500
Message-ID: <20261221171316.1184659-279-sashal@kernel.org>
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

From: Chancel Liu <chancel.liu@nxp.com>

[ Upstream commit b5c9df40ca561ac61df68834c667400640a24f75 ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the codec clock with devm_clk_get_optional(component->dev, ...) in the
component probe therefore leaks a clk reference on every card
bind/unbind cycle.

Move the devm_clk_get_optional() to rt5616_i2c_probe() so the clk
reference is tied to the physical device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-11-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b5c9df40ca56` to the checked-out v7.3.6 tree.** Each time an
ASoC card binds while its RT5616 codec stays attached, the current
driver acquires another managed clock handle. Card unbind leaves that
handle on the I²C device’s resource list. The patch moves acquisition to
the callback that owns the resource, applies without modification, and
passed a driver-object build and a targeted callback test. RT5616
hardware testing remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: codecs: rt5616`. Action `Move`. The
  stated intent is to acquire the optional master clock once per I²C
  driver binding.
- **1.2 Record:** The three trailers are `Signed-off-by: Chancel Liu
  <chancel.liu@nxp.com>`, `Link:` to the submission below, and `Signed-
  off-by: Mark Brown <broonie@kernel.org>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc`
  trailers. [Original submission](https://patch.msgid.link/2026092306130
  5.4041197-11-chancel.liu@oss.nxp.com)
- **1.3 Record:** The author describes a clock reference retained across
  card unbind because `component->dev` is the codec’s I²C device. The
  message identifies repeated binding as the trigger and gives no
  affected version, crash trace, or observed audio failure.
- **1.4 Record:** The subject describes a code move, but the body
  explicitly identifies a resource leak. The local allocation and
  teardown paths confirm it.

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/soc/codecs/rt5616.c`, with five
  insertions and five deletions across two probe callbacks. This is a
  single-driver change.
- **2.2 Record:** The first hunk removes the clock lookup and error
  return from `rt5616_probe()`, which still stores the component
  pointer. The second inserts the lookup and the same error check in
  `rt5616_i2c_probe()`, after private data is installed and before
  regmap setup or hardware access. [Component probe](/home/sasha/linux-
  cve/sound/soc/codecs/rt5616.c:1221) · [I²C probe](/home/sasha/linux-
  cve/sound/soc/codecs/rt5616.c:1336)
- **2.3 Record:** This is a resource-lifetime bug. With a supplied
  clock, each successful lookup allocates a clock consumer, takes a
  clock-core reference, and registers a managed release. A later bind
  overwrites `rt5616->mclk` while the earlier acquisition remains on the
  device’s list. With the real managed-clock helper, even an absent
  optional clock can leave a devres record containing `NULL`. [Clock
  acquisition](/home/sasha/linux-cve/drivers/clk/clk.c:4261) · [Managed
  lookup and release](/home/sasha/linux-cve/drivers/clk/clk-devres.c:22)
- **2.4 Record:** The lookup uses the same device and clock name. Its
  meaningful behavior change is timing: a provider error, including
  `-EPROBE_DEFER`, now exits I²C probe before component registration. An
  absent optional clock still succeeds. Clock enable and disable remain
  in the bias callback. [Optional-clock semantics](/home/sasha/linux-
  cve/include/linux/clk.h:1251) · [Bias handling](/home/sasha/linux-
  cve/sound/soc/codecs/rt5616.c:1178)

### Phase 3 — Git history

- **3.1 Record:** `76d3204eaa93` introduced managed MCLK acquisition in
  the codec probe, first released in v4.6. `01f8902fe451` carried it
  into the component probe. Blame attributes the current optional-get
  lines to `f76de61ad1eb`, first released in v6.9. That change preserved
  the original lifetime mismatch. Both clock changes are ancestors of
  local `HEAD`.
- **3.2 Record:** There is no `Fixes:` target to follow. Blame, the
  introducing diffs, and release ancestry establish provenance
  independently.
- **3.3 Record:** Recent local driver history includes `83a32d22b509`,
  which propagates a resume cache-sync error, and `910714d4e79b`, which
  changes I²C ID initializers. Neither changes clock ownership. The
  submission belongs to a series of codec fixes.
- **3.4 Record:** Chancel Liu is a recurring ASoC contributor. Local
  history includes `4c51a83a4fe8` on machine-driver MCLK management, and
  upstream history includes the corresponding RT5640 fix `e68e66353b8e`.
  `MAINTAINERS` lists Oder Chiou for Realtek codecs and Mark Brown and
  Liam Girdwood for ASoC. [Realtek maintainership](/home/sasha/linux-
  cve/MAINTAINERS:22991) · [ASoC maintainership](/home/sasha/linux-
  cve/MAINTAINERS:25662)
- **3.5 Record:** The candidate uses an existing private field, helper,
  and I²C callback. The neighboring series patches modify other codecs.
  The RT5616 change builds on this checkout independently.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched v2 patch 10/21 by patch ID. It found
  v1 on September 21 and v2 on September 23, 2026. The v1 RT5616 diff
  has the same patch ID as the commit. The cover letter credits Cezary
  Rojewski with requesting the subject-prefix change. Mark Brown
  confirmed upstream application. I found no RT5616-specific objection,
  stable nomination, or newer revision in the retrieved discussion. [v1
  patch](https://patch.msgid.link/20260921104640.1941554-11-
  chancel.liu@oss.nxp.com) · [v2 cover
  letter](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) · [Maintainer
  reply](https://lore.kernel.org/linux-
  sound/179016644123.322763.10859857651424691180.b4-ty@b4/)
- **4.2 Record:** `b4 dig -w` confirmed recipients included Brown,
  Girdwood, Chiou, Rojewski, `linux-sound`, and `linux-kernel`. Rojewski
  reviewed neighboring codec patches. I found no individual review tag
  for RT5616. [Submission](https://patch.msgid.link/20260923061305.40411
  97-11-chancel.liu@oss.nxp.com)
- **4.3 Record:** The author explicitly says the series came from code
  inspection after observing the pattern during repeated WM8962 card
  binding. The author did not hardware-test the individual codecs. I
  found no RT5616-specific user report, affected-user count, or measured
  memory loss. [Testing account in cover
  letter](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/)
- **4.4 Record:** The 21-patch series addresses resources retained
  across card unbind in several codecs. RT5616 needs no shared
  infrastructure or sibling fix. [Series](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/)
- **4.5 Record:** Stable-list searches produced no matching discussion
  in the retrieved subjects. Direct archive access and narrower queries
  returned HTTP errors, so a separate stable discussion remains
  unverified. This carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** The two modified functions are `rt5616_probe()` and
  `rt5616_i2c_probe()`. Both already exist locally.
- **5.2 Record:** `snd_soc_bind_card()` probes link components through
  `soc_probe_link_components()` → `soc_probe_component()` →
  `snd_soc_component_probe()`, which dispatches to `rt5616_probe()`. The
  I²C core separately dispatches to `rt5616_i2c_probe()` through the I²C
  driver’s `.probe`. [ASoC dispatch](/home/sasha/linux-
  cve/sound/soc/soc-core.c:1582) · [Component
  callback](/home/sasha/linux-cve/sound/soc/soc-component.c:328) · [I²C
  dispatch](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:592)
- **5.3 Record:** RT5616 registers its component using `&i2c->dev`, and
  `snd_soc_component_alloc()` stores that device in `component->dev`.
  Card teardown clears `component->card`. RT5616 provides no component
  `.remove` callback to put the clock. The I²C core releases the
  client’s managed resources on driver removal or failed probe.
  [Registration](/home/sasha/linux-cve/sound/soc/codecs/rt5616.c:1383) ·
  [Device assignment](/home/sasha/linux-cve/sound/soc/soc-
  component.c:32) · [Card teardown](/home/sasha/linux-cve/sound/soc/soc-
  core.c:1425) · [I²C cleanup](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-base.c:598)
- **5.4 Record:** The RK3036 Kylin board describes a `simple-audio-card`
  linked to an RT5616 with a named `mclk`. Its machine driver registers
  the card on a separate platform device. Driver bind and unbind are
  reachable through owner-writable sysfs attributes, so an
  administrative machine-driver rebind can exercise the path while the
  codec stays attached. [Board wiring](/home/sasha/linux-
  cve/arch/arm/boot/dts/rockchip/rk3036-kylin.dts:334) · [Machine
  driver](/home/sasha/linux-cve/sound/soc/generic/simple-card.c:732) ·
  [Bind permissions](/home/sasha/linux-cve/drivers/base/bus.c:251)
- **5.5 Record:** Local `rt5640_probe()` has the same component-device
  clock lookup. Its separate upstream fix confirms that the series
  handled the two drivers independently. [RT5640
  lookup](/home/sasha/linux-cve/sound/soc/codecs/rt5640.c:2671)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`; the Makefile independently reports 7.3.6. The affected
  lookup is present at line 1226. [Local version](/home/sasha/linux-
  cve/Makefile:2) · [Local lookup](/home/sasha/linux-
  cve/sound/soc/codecs/rt5616.c:1226)
- **6.2 Record:** `git apply --check --verbose` succeeded. The second
  hunk had an 11-line offset and required no edit. I applied the exact
  diff to a temporary copy and built `sound/soc/codecs/rt5616.o` with
  RT5616, ASoC, I²C, and the common clock framework enabled.
- **6.3 Record:** Comparison with the candidate’s parent showed local
  differences in resume handling and DAI format declarations. Neither
  changes either probe’s clock handling. Path-limited history and the
  current code show no equivalent repair.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** under the requested classification. The
  patch changes only the Realtek RT5616 ASoC codec driver, behind
  `CONFIG_SND_SOC_RT5616`, which depends on I²C.
  [Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1854)
- **7.2 Record:** The local codec subsystem is active. Its last 20
  commits include clock, power, and unbind fixes across several drivers.
  The RT5616 acquisition itself is long-standing, as established by
  blame and release ancestry.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are owners of RT5616-equipped systems
  whose sound card rebinds while the codec driver remains attached. The
  Kylin and NanoPC T6 device trees both describe the relevant hardware
  and clock. [Kylin](/home/sasha/linux-
  cve/arch/arm/boot/dts/rockchip/rk3036-kylin.dts:334) · [NanoPC
  T6](/home/sasha/linux-
  cve/arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dtsi:561)
- **8.2 Record:** Each fresh component probe can add another
  acquisition. Ordinary audio playback does not call that probe. The
  verified manual trigger requires write access to the driver’s bind
  controls. Deployment frequency and an unprivileged trigger remain
  unverified.
- **8.3 Record:** **MEDIUM severity.** Retained resources grow with
  successive binds and are reclaimed at codec-driver detach. The code
  establishes the leak; the available evidence establishes no crash,
  data loss, or playback failure.
- **8.4 Record:** **Moderate, targeted benefit and low regression
  risk.** The fix stops cumulative retention using the same device,
  clock name, and error handling. Earlier provider lookup is the
  material change. A userspace harness exercised the patched probe
  bodies with mocked hardware and provider calls. Present, absent,
  deferred, and hard-error cases passed. The successful cases made one
  lookup across three component probes and released the managed state at
  simulated device teardown.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a demonstrable
  lifetime mismatch, real board wiring, a clean standalone application,
  and passing build and callback checks. The limitations are the driver-
  specific rebind trigger, earlier error timing, and lack of RT5616
  hardware testing. Field frequency and measured impact remain unknown.
- **9.2 Record:** The six requested checks give the following results.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Device ownership and release
order verified. Patched driver compiled and callback tests passed.
Hardware coverage remains unverified. |
| Fixes a real bug | PASS | A card rebind acquires a new handle while
the previous acquisition remains attached to the I²C device. |
| Important issue | PASS | Repeatable cumulative kernel resource
retention on supported hardware. |
| Small and contained | PASS | Five lines moved within one driver. |
| No new feature or API | PASS | Existing clock helper, field,
callbacks, and clock name. |
| Applies to this tree | PASS | Exact diff passed the applicability
check and compiled against v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  resource-leak fix.
- **9.4 Record:** The verified leak and low-risk, independently
  applicable fix justify backporting to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked project-memory discovery; the matching project has no
`memory/` directory. Read the upstream commit with `git show` and
matched its subject, full message, and trailers to the submission. |
| 2 | Inspected both diff hunks, blob IDs, diffstat, and whitespace
check. Read the clock getter, managed cleanup, optional-clock semantics,
and bias callback. |
| 3 | Ran line-limited blame on both probes, inspected the three
historical diffs, checked release and `HEAD` ancestry, and searched
path-limited file and author histories. Cross-checked contributor roles
against `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved v2 thread,
checked the v1 patch ID, and searched stable-list results. Direct web
fetches failed, some lore requests returned 503, and an initial
uninitialized `b4` library query was rerun successfully. The core
submission, cover letter, and maintainer reply were recovered. |
| 5 | Semcode was unavailable. Traced the callbacks and registration,
allocation, teardown, and sysfs paths in local source. Checked the
sibling codec and board descriptions. |
| 6 | Checked `HEAD`, Makefile version, recent driver history,
candidate-parent differences, and exact patch application. Built the
patched object in a temporary tree and verified that it references
`devm_clk_get_optional`. The checkout has no tracked changes. |
| 7 | Checked driver Kconfig and Makefile selection, subsystem
ownership, and the 20 most recent local codec changes. |
| 8 | Checked board clock declarations, bind permissions, reference
acquisition and release, and probe error handling. Ran all four
callback-harness cases. No RT5616 device was available for a hardware
run. |
| 9 | Compared the verified scope, behavior, applicability, and test
coverage with the checked-out stable rules. The decision does not depend
on selection markers, an inferred crash, or a presumed user report. |

**YES**

 sound/soc/codecs/rt5616.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/rt5616.c b/sound/soc/codecs/rt5616.c
index 73a3d1d008f41..6242deed25c6f 100644
--- a/sound/soc/codecs/rt5616.c
+++ b/sound/soc/codecs/rt5616.c
@@ -1222,11 +1222,6 @@ static int rt5616_probe(struct snd_soc_component *component)
 {
 	struct rt5616_priv *rt5616 = snd_soc_component_get_drvdata(component);
 
-	/* Check if MCLK provided */
-	rt5616->mclk = devm_clk_get_optional(component->dev, "mclk");
-	if (IS_ERR(rt5616->mclk))
-		return PTR_ERR(rt5616->mclk);
-
 	rt5616->component = component;
 
 	return 0;
@@ -1346,6 +1341,11 @@ static int rt5616_i2c_probe(struct i2c_client *i2c)
 
 	i2c_set_clientdata(i2c, rt5616);
 
+	/* Check if MCLK provided */
+	rt5616->mclk = devm_clk_get_optional(&i2c->dev, "mclk");
+	if (IS_ERR(rt5616->mclk))
+		return PTR_ERR(rt5616->mclk);
+
 	rt5616->regmap = devm_regmap_init_i2c(i2c, &rt5616_regmap);
 	if (IS_ERR(rt5616->regmap)) {
 		ret = PTR_ERR(rt5616->regmap);
-- 
2.53.0

