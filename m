Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874087;
	b=o+cj6FPXyOMtYLVxjQ/pE1vKwF/y2X0gCC33Mvw2kqkhqT1USn0g7PN3Y1sj3O65wOgR
	 l4669g5fLzwP6pQWJ+EWpnf6CCOMiraqA7zBM3h6GLtTe9zm79oipPEGYIF2TLyxH0k+k
	 5ZdBW8zrrL+gvBRC4XAXruJo5twm8BjEXXVh4GTR9X4eqE1JIUAsy7iXreP1RZjGof1bn
	 W2ZWlctiOSnOCcSWEGaeMc5wNBt56ErdkxKhQpI9dCvSywoIWfmf1goLKmYF4WVUAb1L1
	 lbLPl2rOAgV1Ggv/wNIc3g0vkgZDZAFmOGj/0RT7PxelbpXh4lQjJqxgS9uE5QdnAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cbywxld6l7pWwvZuyqPhvdRUl+x7XoJVLxOJX44c6r4=;
	b=VXsb/PPfniKGZbgU/QrYNhG66ugk9F1t8nkmo0Vga1VINcEFH6rq5T2w58LKAJi/Ghsp
	 jbSz2ke858kqXH5u2Nq6LkQQg1EdjI+GyNZvKi6+hmcxU5s7pBPkqXf/i4DOTpptDwNPG
	 OxUhf3NkbMYq3pszk8bpBuQc3DhaOdK/RLwXERXnEnZDdktE/utiuPugxh7Q2YVMYAhZR
	 Ku4rr3A8BZFxhsjCw40KdsdkyEGPDWcWh7n98EMVt9URNzSw12ZJRXhhXt5ixv6pBtdE+
	 6F8b1V5VP7EqYQt5n/wQCmvKkChUvD4JNvXH2zwt8qu8KiCEkTrdPeA9OFDvV0OiQZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZYmbC1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6C46091243;
	Mon, 21 Dec 2026 17:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZYmbC1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D991F000D9;
	Mon, 21 Dec 2026 17:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874087;
	bh=cbywxld6l7pWwvZuyqPhvdRUl+x7XoJVLxOJX44c6r4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BZYmbC1hwhLfuIFpurTflAniau4UwUzfOk2DNgIwfltEhd5Fj8XWEw57QlTi0bM2t
	 wNRQaqvQ7t8zNaAsYonfFUm64X11QHZEgryNbFNNLfRhXoC/i+/KMJjaCFwlH1fTF8
	 HQAP9PkbgbFXAlBTyGJT/FG21UWIURDtNUWV6vEzcGMuYrVk8tthM6OIRK+GRjN9km
	 CLcmS2yshoa+clxbOiUEfF9cXUiZh3YFR9hWEQ19BFe8+YCuwcMdBgxe68054XSctQ
	 naaSjwVXGJcXg/ulEahkXtsSsmiK7ndEgCW/AITbWVWKcmITStDQD+RCGZ1lXzDl3U
	 tXNQaMvh1ctuw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: codecs: max98090: Move mclk acquisition to the i2c probe
Date: Mon, 21 Dec 2026 11:56:28 -0500
Message-ID: <20261221171316.1184659-473-sashal@kernel.org>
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

[ Upstream commit bf4379a7195ea1133cb0672b94878c65419aa5b9 ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the codec clock with devm_clk_get(component->dev, ...) in the component
probe therefore leaks a clk reference on every card bind/unbind cycle.

Move the devm_clk_get() to max98090_i2c_probe() so the clk reference is
tied to the physical device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-14-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bf4379a7195e` to the checked-out Linux v7.3.6 tree
(`1a0388846138`).** Each successful card rebind acquires another `mclk`
handle while the previous handle remains attached to the I²C device.
Moving the lookup to I²C probe gives the codec one handle for the
lifetime of that driver binding. The patch applies cleanly, the patched
driver compiles, and a mocked callback test verified one lookup across
four card bind/unbind cycles. Physical MAX98090 operation remains
untested.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: codecs: max98090`. Action `Move`. The
  stated intent is to acquire the master clock during I²C probe.
- **1.2 Record:** The complete trailers are `Signed-off-by: Chancel Liu
  <chancel.liu@nxp.com>`, `Link: https://patch.msgid.link/20260923061305
  .4041197-14-chancel.liu@oss.nxp.com`, and `Signed-off-by: Mark Brown
  <broonie@kernel.org>`. There are no reporter, tester, reviewer,
  acknowledgment, `Fixes`, or stable trailers.
- **1.3 Record:** The author describes a clock reference accumulating
  each time the card binds while the codec stays bound to I²C. The
  message gives the trigger and ownership error. It reports no crash,
  audio failure, or affected version.
- **1.4 Record:** The subject sounds like code movement, but the body
  identifies a concrete resource leak. Moving the call changes how often
  it allocates a clock handle. [Original submission](https://patch.msgid
  .link/20260923061305.4041197-14-chancel.liu@oss.nxp.com)

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/soc/codecs/max98090.c`, with five
  lines added and five removed. The two hunks modify `max98090_probe()`
  and `max98090_i2c_probe()`.
- **2.2 Record:** The first hunk removes the lookup and deferred-probe
  check from component initialization. The second inserts them after
  successful regmap setup and before IRQ request and component
  registration. `-EPROBE_DEFER` now defers the I²C probe. Other clock
  lookup errors still allow initialization to proceed.
- **2.3 Record:** This fixes a resource-lifetime mismatch. A successful
  `devm_clk_get()` adds a managed release record to the I²C device. Card
  teardown calls `max98090_remove()`, which cancels work and clears the
  component pointer. The I²C device retains the clock release record,
  and the next card bind allocates another. [Codec remove
  callback](/home/sasha/linux-cve/sound/soc/codecs/max98090.c:2527) ·
  [Managed clock acquisition and release](/home/sasha/linux-
  cve/drivers/clk/clk-devres.c:12)
- **2.4 Record:** The move is surgical. The lookup uses the same device
  and clock name, and both clock consumers already guard error pointers.
  One timing difference matters for risk assessment: after a non-
  deferred lookup error, subsequent card binds reuse that result until
  the I²C driver is reprobed. [Bias handling](/home/sasha/linux-
  cve/sound/soc/codecs/max98090.c:1769) · [Clock-rate
  handling](/home/sasha/linux-cve/sound/soc/codecs/max98090.c:2030)

### Phase 3 — Git history

- **3.1 Record:** `b10ab7b838bd` introduced the managed clock lookup in
  codec probe, first released in **v3.16**. Blame attributes the present
  `component->dev` spelling to `4c66b9d165e0`, the codec-to-component
  conversion. The original driver also registered the codec with
  `&i2c->dev`.
- **3.2 Record:** The candidate has no `Fixes:` target. A path-limited
  history search independently identified `b10ab7b838bd`, and an
  ancestry check confirmed it is in local `HEAD`.
- **3.3 Record:** Local commit `a792ce0fad61` added the `IS_ERR()` guard
  at the same lookup. It left acquisition in component probe. The
  candidate carries that guard forward. An upstream DAI-format change
  accounts for the line offsets between the candidate and this checkout.
- **3.4 Record:** Chancel Liu is a recurring ASoC contributor. Local
  author history includes `4c51a83a4fe8` on MCLK management and
  `d091132889c1` on clock behavior after resume. Mark Brown, the second
  signatory, is a listed ASoC maintainer.
  [Maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** The fix is standalone. Both callbacks, the private
  `mclk` field, and the guarded lookup exist locally. The other codec
  patches in the series supply no code this change uses.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the patch by patch ID. It found v1 on
  September 21 and v2 on September 23, 2026. The MAX98090 diffs are
  identical. The subject gained the `codecs:` prefix after series
  review. The retrieved threads contain no MAX98090-specific objection,
  NAK, or stable nomination. [v1
  submission](https://lists.openwall.net/linux-kernel/2026/09/21/1294) ·
  [v2 submission](https://patch.msgid.link/20260923061305.4041197-14-
  chancel.liu@oss.nxp.com)
- **4.2 Record:** The v2 recipients included both ASoC maintainers, Mark
  Brown and Liam Girdwood, as well as `linux-sound` and `linux-kernel`.
  Brown acknowledged applying the series upstream. No individual
  `Reviewed-by` for MAX98090 was found. [Maintainer
  reply](https://lore.kernel.org/linux-
  sound/179016644123.322763.10859857651424691180.b4-ty@b4/)
- **4.3 Record:** The commit link leads to the patch submission. The
  author explicitly says the individual codecs were assessed by source
  inspection and that the underlying lifetime pattern was observed on
  WM8962 hardware. The archive supplies neither a MAX98090 hardware
  report nor an affected-user count. [Series cover
  letter](https://lists.openwall.net/linux-kernel/2026/09/23/611)
- **4.4 Record:** This is patch 13 of 21. Adjacent patches make
  analogous clock moves in RT5682S and MAX98095, each in its own driver.
  The MAX98090 patch applies independently. [Series
  contents](https://lists.openwall.net/linux-kernel/2026/09/23/611)
- **4.5 Record:** The stable archive mirror returned no exact subject or
  SHA match. A broader search returned one unrelated release diff. I
  found no stable-specific technical objection or nomination in those
  results. [Stable archive search](https://lore-
  kernel.gnuweeb.org/stable/?q=max98090+mclk+acquisition)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The modified functions are the codec component probe
  `max98090_probe()` and the I²C driver probe `max98090_i2c_probe()`.
  Both are registered callbacks. [Component callback](/home/sasha/linux-
  cve/sound/soc/codecs/max98090.c:2553) · [I²C
  callback](/home/sasha/linux-cve/sound/soc/codecs/max98090.c:2714)
- **5.2 Record:** Card bind reaches the codec through
  `snd_soc_bind_card()` → `soc_probe_link_components()` →
  `soc_probe_component()` → `snd_soc_component_probe()` →
  `max98090_probe()`. Separately, `i2c_device_probe()` invokes the I²C
  driver's `.probe`. [Card bind](/home/sasha/linux-cve/sound/soc/soc-
  core.c:2063) · [Component dispatch](/home/sasha/linux-
  cve/sound/soc/soc-component.c:328) · [I²C dispatch](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-base.c:593)
- **5.3 Record:** Component registration passes `&i2c->dev` through to
  `snd_soc_component_alloc()`, which assigns it to `component->dev`.
  With the common clock framework, successful lookup allocates a
  consumer and takes a clock-core reference. The managed release
  callback calls `clk_put()`. The I²C core releases the device’s
  resource group on probe failure or driver removal. [Device
  assignment](/home/sasha/linux-cve/sound/soc/soc-component.c:32) ·
  [Clock consumer allocation](/home/sasha/linux-
  cve/drivers/clk/clk.c:4261) · [I²C resource group](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-base.c:582)
- **5.4 Record:** Rockchip Veyron provides a concrete path. Its device
  tree connects the sound card to a MAX98090 with a named `mclk`, and
  its machine driver registers the card against the platform device.
  Unbinding that driver tears down the card while the separate I²C codec
  can stay bound. The standard driver bind/unbind attributes are owner-
  writable, mode `0200`. [Board wiring](/home/sasha/linux-
  cve/arch/arm/boot/dts/rockchip/rk3288-veyron-analog-audio.dtsi:10) ·
  [Card registration](/home/sasha/linux-
  cve/sound/soc/rockchip/rockchip_max98090.c:435) · [Sysfs
  permissions](/home/sasha/linux-cve/drivers/base/bus.c:235)
- **5.5 Record:** Local MAX98095 has the same component-probe lookup
  pattern. Local MAX98088 provides an example of acquiring `mclk` from
  I²C probe. [MAX98095](/home/sasha/linux-
  cve/sound/soc/codecs/max98095.c:1994) · [MAX98088](/home/sasha/linux-
  cve/sound/soc/codecs/max98088.c:1744)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` reports `v7.3.6`, and the Makefile
  confirms `7.3.6`. The old lookup is present at line 2426. [Local
  lookup](/home/sasha/linux-cve/sound/soc/codecs/max98090.c:2426)
- **6.2 Record:** `git apply --check --verbose` passed against both the
  working tree and index. Each hunk applied with a 25-line offset. The
  unchanged upstream patch also applied to an isolated source copy and
  compiled with `CONFIG_SND_SOC_MAX98090=y` and `CONFIG_COMMON_CLK=y`.
- **6.3 Record:** The local guard fix is present, and the component
  probe still reacquires the clock. File history and source inspection
  found no equivalent lifetime fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in impact scope. This is a hardware-
  specific ALSA SoC codec driver. Its I²C table covers MAX98090 and
  MAX98091. [Device IDs](/home/sasha/linux-
  cve/sound/soc/codecs/max98090.c:2576)
- **7.2 Record:** The codec subsystem is active. The latest 20 local
  `sound/soc/codecs/` commits include clock, runtime-PM, and GPIO fixes.
  The history of this lookup nevertheless traces back to 2014.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected systems use this driver and successfully
  obtain a codec `mclk`. Veyron is a verified in-tree example. A failed
  lookup frees its temporary managed record. [Clock error
  path](/home/sasha/linux-cve/drivers/clk/clk-devres.c:50)
- **8.2 Record:** Accumulation requires repeated component probes during
  one I²C binding. Ordinary PCM playback does not invoke the
  acquisition. An administrator can reach the path through machine-
  driver rebinding. Field frequency and an unprivileged trigger are
  unverified.
- **8.3 Record:** **MEDIUM severity.** Each extra successful bind
  retains a clock consumer, a core reference, and a managed allocation
  until I²C teardown. Growth follows the number of rebinds. The
  available evidence establishes resource consumption without
  establishing a panic, hang, or audio outage.
- **8.4 Record:** **Moderate benefit, low regression risk.** The change
  eliminates repeatable resource growth on affected hardware. The main
  behavior change is earlier clock lookup. The mocked test exercised
  success, an absent clock, and deferred probe. Physical clock-provider
  timing remains unverified.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the verified
  ownership mismatch, a concrete board configuration, clean application,
  a successful build, and callback testing. The case against is limited
  to the narrower rebind trigger, the change in lookup timing, and the
  lack of MAX98090 hardware testing. Field incidence remains unknown.
- **9.2 Record:** Applying the local [stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7) gives the following results.

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Device ownership and release
  paths verified. Patched object compiled and mocked callbacks passed.
  Hardware testing remains open. |
  | Fixes a real bug | PASS | Each extra successful component probe adds
  a clock handle that survives card unbind. |
  | Important issue | PASS | Repeatable kernel resource leak on a
  supported device lifecycle, assessed as medium severity. |
  | Small and contained | PASS | Five additions and five removals in one
  driver. |
  | No new feature or API | PASS | Relocates an existing lookup and its
  existing error check. |
  | Applies to the local tree | PASS | Both hunks applied unchanged and
  the resulting local driver compiled. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  resource-leak fix.
- **9.4 Record:** Backport the upstream patch unchanged to the local
  tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `git describe HEAD`, Makefile version,
and commit identity. Matched the supplied message and trailers to
upstream `bf4379a7195e`. The matching project directory had no memory
index to consult. |
| 2 | Read `git show --numstat --patch`, both probe bodies, component
removal, and every local use of `max98090->mclk`. Confirmed the two
hunks and the guarded clock consumers. |
| 3 | Ran bounded blame, file-scoped history and pickaxe searches,
author history, `git show`, and ancestry checks. Verified the
introducing commit, first release, component conversion, and local guard
fix. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Some individual lore fetches
returned HTTP 503 and direct web or search requests were blocked.
Retrieved and read both thread mboxes, confirmed identical patch diffs
and checked recipients and replies. Recovered the earlier WM8962 report
and stable-list searches through an archive mirror. |
| 5 | Semcode was unavailable. Traced callback registration, dispatch,
card teardown, clock allocation, I²C resource release, board wiring, and
sysfs permissions directly in source. Compared sibling codec lookups. |
| 6 | Checked local ancestry, recent file history, and differences from
the upstream parent. Tested patch application to the working tree and
index without modifying either. Built the patched x86-64 driver object
in isolation and verified that it references the real `devm_clk_get`
symbol. |
| 7 | Checked `MAINTAINERS`, Kconfig, I²C IDs, and the latest 20 local
codec-subsystem commits. |
| 8 | Ran the patched probe and remove callback bodies with mocked
hardware and kernel services. Four component probe/remove cycles made
one lookup with a valid clock and one lookup with `-ENOENT`. Injecting
`-EPROBE_DEFER` stopped I²C probe before IRQ or component registration.
|
| 9 | Checked the local stable rules and upstream ancestry.
**Unverified:** physical MAX98090 bind/unbind behavior after the fix,
field incidence, and any unprivileged trigger. |

**YES**

 sound/soc/codecs/max98090.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/max98090.c b/sound/soc/codecs/max98090.c
index 696ea68e38f80..d365a08c8bd29 100644
--- a/sound/soc/codecs/max98090.c
+++ b/sound/soc/codecs/max98090.c
@@ -2425,11 +2425,6 @@ static int max98090_probe(struct snd_soc_component *component)
 
 	dev_dbg(component->dev, "max98090_probe\n");
 
-	max98090->mclk = devm_clk_get(component->dev, "mclk");
-	if (IS_ERR(max98090->mclk))
-		if (PTR_ERR(max98090->mclk) == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
-
 	max98090->component = component;
 
 	/* Reset the codec, the DSP core, and disable all interrupts */
@@ -2610,6 +2605,11 @@ static int max98090_i2c_probe(struct i2c_client *i2c)
 		goto err_enable;
 	}
 
+	max98090->mclk = devm_clk_get(&i2c->dev, "mclk");
+	if (IS_ERR(max98090->mclk))
+		if (PTR_ERR(max98090->mclk) == -EPROBE_DEFER)
+			return -EPROBE_DEFER;
+
 	ret = devm_request_threaded_irq(&i2c->dev, i2c->irq, NULL,
 		max98090_interrupt, IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
 		"max98090_interrupt", max98090);
-- 
2.53.0

