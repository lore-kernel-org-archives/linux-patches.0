Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873870;
	b=Wv/Gmet+mTRaPbUPP1AJOjTjpNfaMFikPeiLMnfK80BrNNtj3svEv40ezLOoziQgSnJw
	 OgKJNgWBPZRXQwewB4iUh+fOYOfwi8fqi6CNQvXqUpRghrvvu7sLOfoDqdI4kyk/ip2vO
	 rpnFPsG0zE5303br4lHDLOr19s8cgW2G0Yd4+wtjkD8b09fz7OoM8lD5/pAzKZ3yyMoWF
	 b+/dlJkqITFkPTC5ICIzLVHqvEHHHJyxEJE/ocT5L8PgZVFip2qp/2mjpndRAAp8DWPZP
	 C61ctjk5To1zGDdp6IepXIdbqb9rzSnnVj+onAAiIWH5dVKHlKiy7l++ghUSpK/okRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+Jvh8MMHzW4Pp1JCFS2w7wgQL/S1W89XiPYa6WexDw8=;
	b=bil/teazHVn4M4LqV1pnFoO9vJtF5o++Q2YrYasU15/Zrf8flRCgy1FO664r/YSg7J6/
	 1JxpOzY1RyIGq10W9x/+olQHDFAXuGX+dDN8YPP32GTyLwLPoXfvQJ4AL6QM3NQCFTtnc
	 Wjtr/FFMqSh6OEcc/tWs2luJZYc4v0Gl0srVq1pZjIljjJXe+B+KnNYH6cpM+6ru+OhEg
	 samR5ttz0IvkLajx0P9MZ3/q1OoqUNQ6gEa403eZoSbBKqaarYqtVAEs3N2oTHJTFxv1M
	 kS4AsSbzys1M5LT0u+a+tFbCKZkHygyVD2s/hOmk3eRyX2yDoQyYca5/D/V0AxfBILw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djPpnXWx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754C1608683D;
	Mon, 21 Dec 2026 17:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djPpnXWx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135D71F000E8;
	Mon, 21 Dec 2026 17:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873870;
	bh=+Jvh8MMHzW4Pp1JCFS2w7wgQL/S1W89XiPYa6WexDw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=djPpnXWxWvnuHRDqk/9YE6WRqSFYc1RUW5+X4T9sf15Lm1IXADwtoHBFNam989wD4
	 owoPwQfgMemI4NN1MIoTAA7QQXRZPW0egdsxfFr905hn64tdvgSltcT6kTPiOIswCi
	 r4ikoWDaQfFwtJuUb+8d/kVu/kcTFUwGlNv1HM52zCi8hvZgKE12Hr//UYWN+d2F15
	 ONbXNMEOtrEIGJN0E6UlvS+Y0sQtUce3DyjstQhxPzm+sCtTW3WhIhRBuRuBo/W3ax
	 Ww4sHneyyAG1/RQnXd8vFAItEK9n/1BpPV5XeSGCwcfEa0IeLtRqKSDAcydr5w1MX9
	 HLOGJ6R2doDZg==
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
Subject: [PATCH AUTOSEL 7.3-6.6] ASoC: codecs: rt5682s: Move mclk acquisition to the i2c probe
Date: Mon, 21 Dec 2026 11:54:41 -0500
Message-ID: <20261221171316.1184659-366-sashal@kernel.org>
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

[ Upstream commit c580cd416b684a4411a842010ce88bd114b75340 ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind.  Getting
the codec clock with devm_clk_get_optional(component->dev, ...) in the
component probe chain therefore leaks a clk reference on every card
bind/unbind cycle.

Move the devm_clk_get_optional() to rt5682s_i2c_probe() so the clk
reference is tied to the physical device lifetime.

Reviewed-by: Cezary Rojewski <cezary.rojewski@intel.com>
Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-13-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c580cd416b684` to the checked-out Linux `v7.3.6` tree.**
Each card bind that reaches the RT5682S clock lookup acquires another
MCLK reference when the clock exists. Card unbind leaves that reference
on the still-bound I²C device. The patch acquires MCLK once per codec
probe, applies cleanly, and compiles with `CONFIG_COMMON_CLK` both
enabled and disabled. RT5682S hardware testing remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ASoC: codecs: rt5682s`. The verb is **Move**. The
stated intent is to acquire the codec master clock during I²C probe. |
| 1.2 Tags | `Reviewed-by: Cezary Rojewski <cezary.rojewski@intel.com>`
· `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>` · `Link: https://pa
tch.msgid.link/20260923061305.4041197-13-chancel.liu@oss.nxp.com` ·
`Signed-off-by: Mark Brown <broonie@kernel.org>`. These are all four
trailers. |
| 1.3 Body | The author describes references accumulating across card
bind/unbind cycles because `component->dev` belongs to the I²C codec.
The message gives no affected version, crash trace, or measured user
symptom. |
| 1.4 Hidden fix | The subject sounds like code movement, but the body
explicitly identifies a resource leak. Changing which probe performs the
lookup changes how often the driver acquires the resource. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/rt5682s.c`, with **7
insertions and 5 deletions** across two functions. |
| 2.2 Hunks | `rt5682s_dai_probe_clks()` drops the optional MCLK lookup
and its error check. It still registers the DAI clocks and initializes
LRCK. `rt5682s_i2c_probe()` gains the same lookup and error check after
regmap setup and before regulator acquisition, under
`CONFIG_COMMON_CLK`. Both changes affect initialization. |
| 2.3 Mechanism | The managed clock helper adds a devres record to the
codec device on every successful lookup. A real clock also gains a
consumer handle and a clock-core reference. The old component-probe path
can repeat while those resources remain live. |
| 2.4 Quality | The device, clock name, optional-clock semantics, and
error propagation are preserved. The meaningful timing change is that a
lookup error, including `-EPROBE_DEFER`, now stops I²C probe before
regulator setup. The patch changes no locking, clock rates, or public
interfaces. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `bdd229ab26be9` introduced the driver and its component-
probe `devm_clk_get()` in the v5.16 development cycle. `17cf9faeba463`
later converted it to `devm_clk_get_optional()` in place. Both commits
are ancestors of local `HEAD`. |
| 3.2 Fixes target | No `Fixes:` trailer. Inspection of the original
driver and the helper conversion establishes that the lifetime mismatch
predates the conversion. |
| 3.3 File history | Local changes include jack-work shutdown
(`4771f7d61e069`) and clock-provider error propagation
(`3ff810b9bebe5`). Neither moves or releases MCLK. The candidate belongs
to a codec-wide series. |
| 3.4 Author | Chancel Liu is a recurring ASoC contributor. Local
history includes `fsl-asoc-card` clock management and `fsl_sai` resume
fixes. `MAINTAINERS` lists Oder Chiou for Realtek codecs and Mark Brown
among the ASoC maintainers. |
| 3.5 Prerequisites | The local driver already has the clock field,
helper, configuration guard, and I²C callback. The patch applies and
compiles independently of the other series members. |

### Phase 4 — Mailing-list review

| Step | Record: |
|---|---|
| 4.1 Submission | `b4 dig` matched patch **12/21**. It found v1 on
September 21 and v2 on September 23, 2026. Both revisions and the commit
have identical patch IDs. Cezary Rojewski requested the `codecs:`
subject prefix and gave his review. No technical objection or stable
nomination appeared in the patch-specific replies found.
[Review](https://lists.openwall.net/linux-kernel/2026/09/21/2686) · [v2
submission](https://patch.msgid.link/20260923061305.4041197-13-
chancel.liu@oss.nxp.com) |
| 4.2 Reviewers | `b4 dig -w` confirmed recipients included Realtek
maintainer Oder Chiou, ASoC maintainers Mark Brown and Liam Girdwood,
Intel ASoC maintainer Cezary Rojewski, `linux-sound`, and `linux-
kernel`. Rojewski supplied the review trailer. |
| 4.3 Bug report and testing | The author explicitly says the individual
codec fixes came from code analysis. Repeated bind/unbind testing
confirmed the pattern on **WM8962**. The author had no RT5682S hardware
for this test. No independent RT5682S report or affected-user count was
found. [Series cover letter](https://lore.kernel.org/linux-
sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) |
| 4.4 Series | The series applies lifetime fixes to multiple codec
drivers. The RT5682S patch touches only its own driver and uses existing
local APIs. |
| 4.5 Stable discussion | Scoped `lei` searches of the stable archive
returned no matching RT5682S MCLK or card-unbind discussion. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The two modified functions are
`rt5682s_dai_probe_clks()` and `rt5682s_i2c_probe()`. |
| 5.2 Callers | `rt5682s_probe()` calls the DAI clock helper as the ASoC
component’s `.probe` callback. The I²C core independently invokes
`rt5682s_i2c_probe()` through the codec’s `i2c_driver.probe`. |
| 5.3 Callees and ownership | The codec registers its component with
`&i2c->dev`, which ASoC stores in `component->dev`. Card removal invokes
`rt5682s_remove()`, which resets the codec. The I²C core releases the
codec’s devres group on driver removal or failed I²C probe. [Component
allocation](file:///home/sasha/linux-cve/sound/soc/soc-component.c) |
| 5.4 Reachability | The Intel SOF RT5682 machine driver supports
RT5682S and registers its card on a separate platform device. Card bind
reaches `soc_probe_link_components()` → `soc_probe_component()` →
`snd_soc_component_probe()` → `rt5682s_probe()`. The machine driver's
owner-writable sysfs bind/unbind attributes provide an administrative
path to this lifecycle. |
| 5.5 Similar code | The sibling RT5682 I²C driver already acquires MCLK
in bus probe. Local RT5640, RT5616, and RT5514 drivers show the
component-probe pattern addressed by separate patches in the series.
[RT5682 sibling](/home/sasha/linux-
cve/sound/soc/codecs/rt5682-i2c.c:280) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` reports `v7.3.6`, commit
`1a0388846138e`. The lookup is still in component probe. [Local
lookup](/home/sasha/linux-cve/sound/soc/codecs/rt5682s.c:2850) |
| 6.2 Backport difficulty | `git apply --check --verbose` passed. The
second hunk matched with a 22-line offset. Applying the original patch
to a temporary copy required no edits. |
| 6.3 Equivalent fix | File history and direct inspection of component
removal, card cleanup, and I²C teardown found no equivalent MCLK
lifetime fix in this checkout. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. The affected code
belongs to one Realtek ASoC codec driver. |
| 7.2 Activity | The latest 20 local `sound/soc/codecs/` commits include
active work on power-down handling, runtime PM during unbind, and MCLK
gating. The RT5682S lookup itself dates to the original driver. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using the RT5682S I²C driver with
`CONFIG_COMMON_CLK=y`. The codec’s DT binding explicitly supports an
input named `mclk`. |
| 8.2 Trigger | Another card bind reaches clock setup while the codec
I²C driver remains attached. This is a card-lifecycle operation. The
verified manual path requires owner-write access to driver sysfs
attributes. No unprivileged trigger or field frequency was established.
|
| 8.3 Severity | **MEDIUM.** Each successful lookup of a supplied MCLK
retains another reference until codec-driver teardown. Even when the
optional clock is absent, this tree’s helper adds a devres record for
the successful `NULL` result. No crash, OOM, or audio outage was
verified. |
| 8.4 Trade-off | **Moderate benefit, low risk.** The patch prevents
cumulative retention at a verified call site with a small, independently
buildable change. The principal uncertainty is hardware behavior with
the earlier lookup. DAI clock-provider registration still runs at
component probe, so this finding is specific to MCLK acquisition. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** the local ownership and call paths demonstrate
repeated retention, the original diff applies, both clock configurations
compile, and the patch received subsystem review. **Against:** the
affected path is limited to card binding, and the lookup moves earlier.
**Unresolved:** RT5682S runtime validation and field incidence. |
| 9.2 Stable rules | **1. Correct and tested — PASS** for source
verification and local compile testing, with the hardware limit above.
**2. Real bug — PASS** for demonstrated resource retention. **3.
Important issue — PASS** for a repeatable kernel resource leak of
moderate severity. **4. Small and contained — PASS** for one file,
+7/−5. **5. No new feature or API — PASS. 6. Applies locally — PASS** by
direct application and compilation. |
| 9.3 Exceptions | No exception is needed. This qualifies as a resource-
lifetime fix. |
| 9.4 Decision basis | The local tree contains the bug, and the
candidate removes the repeated acquisition without needing companion
patches. |

### Verification

- **Phase 1.** Matched the subject to `c580cd416b684` and read the full
  Git commit object. Its body and four trailers match the supplied
  candidate.
- **Phase 2.** `git show --numstat --patch` established the line count
  and both hunks. Read the complete clock helper, registration path, I²C
  probe, and guarded `mclk` field.
- **Phase 3.** Ran line-scoped `git blame`, inspected both historical
  implementations, and used `git merge-base --is-ancestor` against
  `HEAD` and release boundaries. Path-limited file, subject, and author
  histories established the related changes. Checked maintainer roles in
  `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, and `-w`. Direct web fetches
  failed and some `b4` thread requests returned HTTP 503. `lei`
  retrieved the individual submissions, review, and cover letter. `git
  patch-id --stable` returned `b2c489b8e447` for both submissions and
  the commit. Separate stable-archive queries returned no matches.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection traced the SOF machine driver, card bind/unbind, codec
  callbacks, sysfs permissions, and I²C devres cleanup. Checked sibling
  codec acquisition sites. [Card bind](/home/sasha/linux-
  cve/sound/soc/soc-core.c:2063) · [Codec removal](/home/sasha/linux-
  cve/sound/soc/codecs/rt5682s.c:2880) · [I²C
  teardown](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:623)
- **Phase 6.** Checked the release tag and Makefile version, compared
  the local file with the upstream parent, and dry-applied the patch.
  Built the patched `rt5682s.o` in two isolated x86-64 configurations
  with `CONFIG_SND_SOC_RT5682S=m`. Both builds exited successfully.
  `objdump` located the sole `devm_clk_get_optional` call in
  `rt5682s_i2c_probe()` with common clocks enabled. `nm` confirmed the
  reference was absent with common clocks disabled. The checkout’s codec
  source still matched `HEAD` afterward.
- **Phase 7.** Inspected codec Kconfig, Makefile, maintainer coverage,
  and the 20 most recent path-limited codec commits.
- **Phase 8.** Checked `clk_get_optional()`, `__devm_clk_get()`,
  `clk_hw_create_clk()`, and the release callback. These establish the
  `NULL` case, devres allocation, real-clock reference increment, and
  eventual `clk_put()`. [Managed clock acquisition](/home/sasha/linux-
  cve/drivers/clk/clk-devres.c:22) · [Clock reference
  acquisition](/home/sasha/linux-cve/drivers/clk/clk.c:4261)
- **Phase 9.** Checked the local stable rules against the diff,
  applicability check, and build results. RT5682S hardware behavior,
  field frequency, and system-level failure remain **unverified**.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

**YES**

 sound/soc/codecs/rt5682s.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/rt5682s.c b/sound/soc/codecs/rt5682s.c
index 7a196fab623a9..034ca93a012ba 100644
--- a/sound/soc/codecs/rt5682s.c
+++ b/sound/soc/codecs/rt5682s.c
@@ -2846,11 +2846,6 @@ static int rt5682s_dai_probe_clks(struct snd_soc_component *component)
 	struct rt5682s_priv *rt5682s = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	/* Check if MCLK provided */
-	rt5682s->mclk = devm_clk_get_optional(component->dev, "mclk");
-	if (IS_ERR(rt5682s->mclk))
-		return PTR_ERR(rt5682s->mclk);
-
 	/* Register CCF DAI clock control */
 	ret = rt5682s_register_dai_clks(component);
 	if (ret)
@@ -3130,6 +3125,13 @@ static int rt5682s_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+#ifdef CONFIG_COMMON_CLK
+	/* Check if MCLK provided */
+	rt5682s->mclk = devm_clk_get_optional(&i2c->dev, "mclk");
+	if (IS_ERR(rt5682s->mclk))
+		return PTR_ERR(rt5682s->mclk);
+#endif
+
 	for (i = 0; i < ARRAY_SIZE(rt5682s->supplies); i++)
 		rt5682s->supplies[i].supply = rt5682s_supply_names[i];
 
-- 
2.53.0

