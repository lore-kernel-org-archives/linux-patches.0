Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874288;
	b=sTYTF/WdTCAh1Tm3cwFMLzlnoIvOrqlTqjXN1M/SgWl4R8vRGT96gO+zht9Tp2fWkMF3
	 pGNDgRwu3r+jbav82ldDm0Nw1IW4+dlPuEY1R5g3JunxXbyYvd7aMIlVvCCo6/CfLW31Y
	 vhgRs2gFVqy9x5dM6/7alxCT27n0mqZ40VqCHn6RwC47xNiAi8PxtB0GX2Swah2oxHebO
	 3T/ZCPPhDXFprt4KHNQTl2JXPg1Ne2+xKLIPi1vW4V8AtJxUqCzhkkn1srLq9auOsvJDq
	 IH/PI1n1uJc6J3wbpnm49zL4ZDB8BnkJxwqsxIoY+7wdh0hEf/xkpMzHMDSk0ZQ3P3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GN1ydlA/cf1qdBn913q0navTMGgNdeEyb5ufoAKJri0=;
	b=hS+jjHMwxwdf9jFCp/oVfjg2zjccqY28FVXL7Om3m9WxNQ0yBFxBLQCUwP3hCcIkwc0Q
	 Z9McDYN+EWRSN5rF6UrJYts+Im81T3R1O6aDZYkeJYenvR03cVilyjc+A6EOTwORZ/dq1
	 ZDI7p1NM/Pp7q4CmoCPVKcOi8i811lbBVwneZPL2HNENL83pg+OCq/z+zwbzNUdR2ifVJ
	 y979wdu8zyCRd8w+7ys7PMNRMOtcKWvvYZEZOOh3vawztPywUxOgtRg31WBjQNc84fkc5
	 ekTSEihS8z6B1UHRbTnOePdT/hI92KHsn3ITDT8KxOoi2zpwZ+5zBR2rGbCPCDXQnNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UR68Kyl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769026102345;
	Mon, 21 Dec 2026 17:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UR68Kyl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4AEB1F000E4;
	Mon, 21 Dec 2026 17:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874288;
	bh=GN1ydlA/cf1qdBn913q0navTMGgNdeEyb5ufoAKJri0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UR68Kyl8YM84ZsxiXCf4ejQzsQITNqDRhfid/CdJRkX1/yb/+F71WoR7Kq4691cqW
	 2SzCrpbKJp/EaQrsYgLnahwTPATJ5Jmv6BSAubcTEp5VaBAiebkw1Zv0YEUFJPff3B
	 H+FDLWs8X9zgSMIXYREAObuTn/B3KIRNT9GT38/i3EvTip2E2tz+1CCwvCok/r9DGo
	 7CaGg2NVkBIqK9SjshnX/m5IUSxkylLZfk/oL6WLrzdNwkanCCUzuyXwjWd7pp5+iH
	 0ZkFFNHL1Eyp3tiHgrQVirZ6uaSfWErTmjRV8lnR7dh6M/ToRMANhgFDr/YHvqV6uq
	 ML+fCk/fUpp5A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	oder_chiou@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: codecs: rt5640: Move mclk acquisition to the i2c probe
Date: Mon, 21 Dec 2026 11:58:16 -0500
Message-ID: <20261221171316.1184659-581-sashal@kernel.org>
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

[ Upstream commit e68e66353b8e3eb9e7d88c398a11af0cc4d2915d ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the codec clock with devm_clk_get_optional(component->dev, ...) in the
component probe therefore leaks a clk reference on every card
bind/unbind cycle.

Move the devm_clk_get_optional() to rt5640_i2c_probe() so the clk
reference is tied to the physical device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Reviewed-by: Cezary Rojewski <cezary.rojewski@intel.com>
Link: https://patch.msgid.link/20260923061305.4041197-10-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e68e66353b8e` to the checked-out Linux v7.3.6 tree.** Each
successful RT5640 card rebind acquires another MCLK consumer reference
while the codec’s I²C driver remains bound. Card teardown resets the
codec but leaves those references on the I²C device. The patch moves the
lookup to the probe that owns its lifetime. It applies cleanly, compiles
locally, and passed a focused callback test. RT5640 hardware testing
remains unverified.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `ASoC: codecs: rt5640`. Action **Move**. Acquire the
optional master clock once during I²C probe. |
| 1.2 | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>` · `Reviewed-
by: Cezary Rojewski <cezary.rojewski@intel.com>` · `Link: https://patch.
msgid.link/20260923061305.4041197-10-chancel.liu@oss.nxp.com` · `Signed-
off-by: Mark Brown <broonie@kernel.org>`. These are all four trailers. |
| 1.3 | The author describes a clock reference retained across card
unbind because `component->dev` is the underlying I²C device. The
message identifies the triggering lifecycle and gives no affected
version, crash trace, or measured memory loss. |
| 1.4 | The subject describes a code move. Its standalone effect is to
stop repeated resource acquisition on card rebind. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `sound/soc/codecs/rt5640.c`, **5 additions and 5
deletions**. Two existing functions change. |
| 2.2 | Hunk 1 removes the clock lookup and error return from
`rt5640_probe()`, the component callback. Hunk 2 inserts them in
`rt5640_i2c_probe()` after client data is set and before the LDO GPIO
lookup and conditional 400 ms delay. |
| 2.3 | **Resource lifetime bug.** A successful lookup registers a
devres entry. With an MCLK provider, the common clock framework also
allocates a consumer and takes a clock-core reference. Overwriting
`rt5640->mclk` on the next bind leaves the previous acquisition on the
device’s devres list. |
| 2.4 | The consumer device, clock name, optional-clock semantics, and
error propagation are preserved. The material behavior change is timing.
A lookup error now fails or defers I²C probe before hardware
initialization. Clock rate programming, enable/disable operations, and
card-time property parsing remain in their existing callbacks. [Local
driver](./sound/soc/codecs/rt5640.c) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and the original diffs identify `6049af00fc2f` as
introducing the per-codec-probe managed MCLK lookup, first released in
v4.6. `6413849b678b` converted it to the current optional helper, first
released in v6.9. Both are ancestors of local `HEAD`. |
| 3.2 | No `Fixes:` trailer to follow. The older change is relevant
because it established the lifetime mismatch even before the helper
became optional. |
| 3.3 | Recent local RT5640 changes include IRQ handling, 0 Hz sysclk
handling, and I²C ID initialization. The candidate is patch 9 of a
21-patch codec series. Its two hunks are independent of the other
patches. |
| 3.4 | Chancel Liu is a recurring ASoC contributor, including
`de27e0cadcce0` and `9f86aea992568`. The listed Realtek codec maintainer
is Oder Chiou. Reviewer Cezary Rojewski authored the earlier optional-
MCLK conversion and is listed as an Intel ASoC maintainer. |
| 3.5 | The local tree already supplies the helper, private `mclk`
field, and both callbacks. Comparing the local driver with the
candidate’s parent showed a comment correction and DAI format
declarations outside the affected code. Neither is a prerequisite. |

## Phase 4 — Mailing list and reports

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the committed diff by patch ID to v2, patch
9/21. It found v1 on September 21 and v2 on September 23, 2026. Cezary
requested the `codecs:` subject prefix in v1 and renewed his review for
v2. The author moved the lookup earlier within I²C probe so clock
deferral would avoid repeating the hardware delay. No RT5640 technical
objection or later revision appeared in the retrieved discussion. [v1 re
view](https://lore.kernel.org/r/e0825225-9616-4c3e-82de-
346da017d600@intel.com) · [v2 review](https://lore.kernel.org/r/1690dddf
-02ba-4a30-b490-d9e317303b6f@intel.com) · [Author’s reply](https://lore.
kernel.org/r/da815d65-335f-4a5b-b62b-3a64eef5a845@oss.nxp.com) |
| 4.2 | `b4 dig -w` confirmed the recipients included ASoC maintainers
Mark Brown and Liam Girdwood, Realtek maintainer Oder Chiou, reviewer
Cezary Rojewski, `linux-sound`, and `linux-kernel`. Cezary supplied the
review recorded on the commit. |
| 4.3 | The commit link leads to the submission. The cover letter
explicitly says the author identified RT5640 by code analysis. The
hardware test was on WM8962 and concerned related resource-lifetime
bugs. I found no RT5640-specific field report or affected-user count.
[Series cover letter](https://lore.kernel.org/r/20260923061305.4041197-
1-chancel.liu@oss.nxp.com) · [Earlier hardware report](https://lore.kern
el.org/r/20260913101531.2787654-1-chancel.liu@oss.nxp.com) |
| 4.4 | The adjacent RT5616 and RT5514 patches move clock acquisition in
their respective drivers. Each changes a separate file. The RT5640 patch
consumes no code from either. |
| 4.5 | Stable-list searches for the RT5640 patch subject and for
`rt5640`, `clk reference`, and `unbind` returned no matches. The
retrieved RT5640 reviews contained no stable nomination or stable-
specific objection. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The modified functions are `rt5640_probe()` and
`rt5640_i2c_probe()`. `rt5640_remove()` is the corresponding component
teardown callback. |
| 5.2 | `i2c_device_probe()` dispatches through the I²C driver’s
`.probe` to `rt5640_i2c_probe()`. On card bind,
`soc_probe_link_components()` calls `soc_probe_component()`, which calls
`snd_soc_component_probe()` and then the codec’s `.probe`. These are
device and card initialization paths. |
| 5.3 | The I²C probe registers the component with `&i2c->dev`, and
`snd_soc_component_alloc()` stores that device in `component->dev`. On
card unbind, `soc_remove_component()` invokes component removal, and
`rt5640_remove()` only resets the codec. I²C driver removal releases the
devres group, whose clock release callback calls `clk_put()`. [Component
allocation](/home/sasha/linux-cve/sound/soc/soc-component.c:32) · [Codec
removal](/home/sasha/linux-cve/sound/soc/codecs/rt5640.c:2798) · [I²C
teardown](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:623) |
| 5.4 | The RK3399 Firefly device tree supplies a concrete
configuration. Its `simple-audio-card` references the RT5640, and its
separate codec node declares `clock-names = "mclk"`. The platform card
driver registers the card on its own device. Its administrative
unbind/rebind path can therefore rerun component probe while the I²C
codec stays bound. [Board wiring](/home/sasha/linux-
cve/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts:555) · [Card
registration](/home/sasha/linux-cve/sound/soc/generic/simple-card.c:732)
|
| 5.5 | Local `rt5616_probe()` contains the same component-time
`devm_clk_get_optional()` pattern. Its separate upstream fix,
`b5c9df40ca56`, makes the analogous move. |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The old lookup is present at [rt5640.c line 2671](/home/sasha/linux-
cve/sound/soc/codecs/rt5640.c:2671). |
| 6.2 | `git apply --check --verbose` succeeded. The second hunk matched
with a ten-line offset. No edit was needed. The patched driver object
compiled with `CONFIG_SND_SOC_RT5640=m`, `CONFIG_I2C=y`, and
`CONFIG_COMMON_CLK=y`. |
| 6.3 | The local clock-related history and current teardown code show
no equivalent fix. `6413849b678b` improved lookup error handling while
retaining the acquisition in component probe. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **Peripheral, driver-specific.** The patch changes the Realtek
RT5640-family ASoC codec driver. The shared ASoC, I²C, and clock
implementations supply the lifetime semantics and receive no changes. |
| 7.2 | Local codec maintenance is active. The 20-entry subsystem
history includes recent clock-gating, runtime-PM-on-unbind, and
powerdown-GPIO fixes. Blame establishes the age of this particular bug
independently. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected systems use this I²C codec driver and rebind the sound
card while the codec driver stays attached. With a supplied MCLK, both a
consumer reference and a devres entry accumulate. With the real managed-
clock implementation and an absent optional MCLK, the successful `NULL`
result still leaves a devres entry. [Managed clock
implementation](/home/sasha/linux-cve/drivers/clk/clk-devres.c:22) |
| 8.2 | The trigger is a repeated card bind, independent of audio stream
count or a timing race. The verified manual bind/unbind sysfs attributes
have mode `0200`. No ordinary unprivileged trigger or field frequency
was established. [Driver bind attributes](/home/sasha/linux-
cve/drivers/base/bus.c:235) |
| 8.3 | **Medium severity.** Kernel resources grow with the number of
rebinds until I²C driver teardown. The verified consequence is retained
memory and clock references. I found no RT5640 crash, outage, or
exhaustion report. |
| 8.4 | **Moderate benefit, low regression risk.** The patch eliminates
cumulative growth with a five-line move. A successfully bound codec now
holds one lookup even before a card binds. The main residual risk is the
earlier lookup on real boards. The optional-clock and deferred-probe
cases passed the local control-flow test. |

## Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the verified lifetime
mismatch, a concrete supported board configuration, independent review,
clean application, and successful local tests. The limiting factors are
the driver-specific trigger and the absence of RT5640 hardware
validation. Field frequency and hardware behavior across all boards are
unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Resource ownership follows the
I²C binding. The patched object compiled, and a mocked test executed the
patched callbacks for present, absent, deferred, and failed clock
lookups. |
| Fixes a real bug affecting users | PASS | Rebinding a supported card
retains resources on the still-bound codec device. |
| Important issue | PASS | The leak accumulates on each rebind. This is
a concrete resource loss of medium severity. |
| Small and contained | PASS | One driver, two callbacks, `+5/−5`. |
| No new features or APIs | PASS | The existing private field and
existing API implement the fix. |
| Applies to this tree | PASS | Clean application and successful v7.3.6
driver-object build. |

**9.3 Record:** No exception category is needed. This is a resource-leak
fix.

**9.4 Record:** The demonstrated resource loss and low integration risk
warrant backporting the commit as written to v7.3.6.

## Verification

- **Phase 1:** Matched the subject in path-limited upstream history.
  Read `git show` for `e68e66353b8e` and checked the full message and
  four trailers.
- **Phase 2:** Inspected the patch, `--numstat`, both local probe
  bodies, and all `rt5640->mclk` uses. Confirmed the lookup move, error
  return, GPIO ordering, and existing clock consumers.
- **Phase 3:** Blamed both hunk regions, read `6049af00fc2f` and
  `6413849b678b`, and checked ancestry against `HEAD` and release
  boundaries. Path-limited file, author, and clock-related logs plus
  `MAINTAINERS` verified the history and contributor roles.
- **Phase 4:** Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately
  after `b4` rejected combining those options. Read both revisions, the
  review replies, the cover letter, and the earlier WM8962 report.
  Direct web reads failed, but lore’s mbox interface returned the
  threads and explicit no-match responses for both stable-list searches.
- **Phase 5:** Semcode was unavailable. Traced the callback tables and
  function bodies in ASoC, I²C, driver core, devres, and the clock
  framework. Checked the Firefly device tree and simple-card
  registration, then compared the sibling RT5616 driver and fix.
- **Phase 6:** Confirmed the release using both `git describe` and the
  Makefile. Checked the old code, candidate ancestry, and local file
  history. Applied the diff to a temporary source copy and built
  `rt5640.o`. `objdump` found exactly one `devm_clk_get_optional` call
  site, in `rt5640_i2c_probe()`.
- **Phase 7:** Checked codec Kconfig, `MAINTAINERS`, and the 20 most
  recent non-merge commits under `sound/soc/codecs`.
- **Phase 8:** Checked the clock allocation, reference acquisition,
  release, optional-`NULL` handling, I²C devres-group lifetime, and
  sysfs permissions. A host test using the patched probe/remove bodies
  with mocked kernel and hardware services passed four cases. With a
  clock or `NULL`, two component probe/remove pairs shared one I²C
  lookup. `-EPROBE_DEFER` and `-ENOMEM` propagated before GPIO lookup or
  component registration.
- **Phase 9:** Compared those findings with the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:6). **Unverified:** RT5640 hardware operation after the
  change, field incidence, and any customer-visible outage. The verdict
  relies on the demonstrated resource lifetime and the tested control
  flow.

**YES**

 sound/soc/codecs/rt5640.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/rt5640.c b/sound/soc/codecs/rt5640.c
index 74fd05176eff7..1bf5e95a9c3be 100644
--- a/sound/soc/codecs/rt5640.c
+++ b/sound/soc/codecs/rt5640.c
@@ -2667,11 +2667,6 @@ static int rt5640_probe(struct snd_soc_component *component)
 	bool dmic_en = false;
 	u32 val;
 
-	/* Check if MCLK provided */
-	rt5640->mclk = devm_clk_get_optional(component->dev, "mclk");
-	if (IS_ERR(rt5640->mclk))
-		return PTR_ERR(rt5640->mclk);
-
 	rt5640->component = component;
 
 	snd_soc_dapm_force_bias_level(dapm, SND_SOC_BIAS_OFF);
@@ -3002,6 +2997,11 @@ static int rt5640_i2c_probe(struct i2c_client *i2c)
 		return -ENOMEM;
 	i2c_set_clientdata(i2c, rt5640);
 
+	/* Check if MCLK provided */
+	rt5640->mclk = devm_clk_get_optional(&i2c->dev, "mclk");
+	if (IS_ERR(rt5640->mclk))
+		return PTR_ERR(rt5640->mclk);
+
 	rt5640->ldo1_en = devm_gpiod_get_optional(&i2c->dev,
 						  "realtek,ldo1-en",
 						  GPIOD_OUT_HIGH);
-- 
2.53.0

