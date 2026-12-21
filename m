Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873747;
	b=rV0NlFG/HX7atK1FNQRBQ8k6StXn6WZUP4A/fZzXyU7CoHz9b7CXKDENFi/mUPyqe84Y
	 1HLhdGDHN07PZApG9josy/J7ff9+lyiAWYqyzNbv9ZMxhSzVclM9u9NWFka61DXfDmRgg
	 t3zol2Mg9FH+U5DAjp6AgiNCA/D/tlxib8F8e6xO5ah1MsjJHZ5EqJ0nMADKjHirpi5QK
	 t0gv9xViktHEIrED7IDXzCsoak/l9JwGU30iLyh+znUVybB0PC9GGRyhzqMQQlOb22BQV
	 vFcozrOfk4vJBKE2pF3yONkKy0a9WHhFUvDv4XdqgRT1ckzxScGms6bui4nI0GrDSzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=skkHbTOX1HX9dtQSQdos3fdnI6dx7qBvFYmbaYEiC/0=;
	b=1B50xCGMdfUnSHKTtjZiaEA/UbB6h3JCU88bYz/j35vVFQtULCjXMxFgwmcV2xMT1WSx
	 cOvPtpqtz+wIDQ27JzVxuGotBL/FmMAp1jlsJbBHCZz8Fcs7PGnBpUoRbHcZmhbVo3Jl1
	 GSDRskGNrQumYtzewvatQ2duq9o2wfFrTjyRS1osBRAlXcplRzzKD+sDm6pX+xNZze3gw
	 xZ2MagbWKrQY2gZfesTlkQbb5Qzm69OY/3+ayiBIztUIc4qjYKa6DpYv1dmu1qG/Xsfyt
	 GM5Ao10KlEEQbWv2bVJWkuiTtlALR/+d2iQT0OHYM9NOzf2DCv2JdXFGuxElzH5V/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xrjshbc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B3E606B845;
	Mon, 21 Dec 2026 17:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xrjshbc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CCD1F000D9;
	Mon, 21 Dec 2026 17:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873747;
	bh=skkHbTOX1HX9dtQSQdos3fdnI6dx7qBvFYmbaYEiC/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xrjshbc/AwO88aWHgYvmGtk8lrDNbFTpD0mmZdCoPrABoft3yUg8sqRzoGDK8dZSd
	 JGpLe7fRzt2L+1Vr36H4+7fSRPaLyY4N5i57vIKqE6+4IUKhfYtMLc1nUQC54Nhf/L
	 /4tYVFWa7px9WH/PpKdIh67IcZOU+BdijiT5j1t2QI2rBD3m8e5iESs/HOEP9TtPXI
	 FOXYK3IC45VLD7P4Kue8ijBLgo2bUaaaHSKxBpv6clsqbFI5d/o5iywC3SwuYa3EqQ
	 POSh7988GYnEhXpPK3AcAUkipgEC98mUUCpGWyvdLBeeX4qeNdmNMAvIlqx8j0uCml
	 W9MpI/liQepgw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: codecs: es8316: Move mclk acquisition to the i2c probe
Date: Mon, 21 Dec 2026 11:53:35 -0500
Message-ID: <20261221171316.1184659-300-sashal@kernel.org>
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

[ Upstream commit d009170e12addcaba9fb42b6be000ed4b901144e ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the mclk with devm_clk_get_optional(component->dev, ...) in the
component probe therefore leaks a clk reference on every card
bind/unbind cycle.

Move the devm_clk_get_optional() to es8316_i2c_probe() so the clk
reference is tied to the i2c device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Reviewed-by: Cezary Rojewski <cezary.rojewski@intel.com>
Link: https://patch.msgid.link/20260923061305.4041197-6-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d009170e12add` to the checked-out Linux v7.3.6 tree.** Each
sound-card rebind can acquire another clock consumer while the ES8316
I²C driver remains bound. The patch acquires the clock once in I²C probe
and keeps clock enable and disable paired with card bind and unbind. It
applies cleanly, builds, and passed focused callback tests. ES8316
hardware testing remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **ASoC / codecs / es8316.** The verb is *Move*. The stated
intent is to acquire the optional master clock at I²C probe. |
| 1.2 | The four trailers are `Signed-off-by: Chancel Liu
<chancel.liu@nxp.com>`, `Reviewed-by: Cezary Rojewski
<cezary.rojewski@intel.com>`, `Signed-off-by: Mark Brown
<broonie@kernel.org>`, and the [Link trailer](https://patch.msgid.link/2
0260923061305.4041197-6-chancel.liu@oss.nxp.com). |
| 1.3 | The author describes a clock reference retained across card
unbind because `component->dev` is the I²C device. The message
identifies the triggering lifecycle and gives no affected version, crash
trace, or user report. |
| 1.4 | The subject sounds like code movement, but the body explicitly
identifies a repeatable resource leak. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `sound/soc/codecs/es8316.c`, with **6 insertions and 8
deletions** across `es8316_probe()` and `es8316_i2c_probe()`. |
| 2.2 | Hunk 1 removes the lookup, error check, and missing-clock
warning from component probe. That probe still enables the clock before
resetting the codec. Hunk 2 moves the lookup before regulator
acquisition in I²C probe. A lookup error returns its original errno
through `dev_err_probe()`. An absent optional clock still permits probe
to continue. [Submitted diff](https://lkml.iu.edu/2609.2/19241.html) |
| 2.3 | **Resource lifetime bug.** A successful managed lookup adds a
devres entry. With a real clock, the common clock framework also
allocates a consumer and takes a clock-core reference. Component removal
calls `clk_disable_unprepare()`. The `clk_put()` that releases the
consumer belongs to the I²C device’s devres cleanup. [Managed clock
implementation](/home/sasha/linux-cve/drivers/clk/clk-devres.c:12) ·
[Clock consumer allocation](/home/sasha/linux-
cve/drivers/clk/clk.c:4261) · [Codec removal](/home/sasha/linux-
cve/sound/soc/codecs/es8316.c:801) |
| 2.4 | The fix aligns acquisition with its existing release owner. Its
material behavior change is timing: the codec now requests a handle even
before a card binds, and provider errors can defer or fail I²C probe
earlier. The clock is still enabled only when the component probes. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and the original diffs trace the lifetime mismatch to
`6dd567dc9648`, which added `devm_clk_get()` in component probe.
`0db0c62c88b8` converted it to `devm_clk_get_optional()` in the same
location. The first change was absent from v5.3, both were present by
v5.4-rc1, and both are ancestors of local `HEAD`. |
| 3.2 | There is no `Fixes:` trailer. I inspected both introducing
changes directly. |
| 3.3 | Recent local changes include regulator support and
`2b2c908ef687`, which propagates resume cache-sync errors. Neither
changes clock acquisition. The candidate is part of a multi-codec
series. |
| 3.4 | Chancel Liu is a recurring ASoC contributor. Path-limited
history shows prior card-lifecycle and MCLK work, including
`de27e0cadcce` and `4c51a83a4fe8`, as well as the companion codec fixes.
|
| 3.5 | The candidate uses helpers and fields already present locally.
The differences between local ES8316 and the candidate’s parent concern
DAI format selection and resume handling. Neither is a prerequisite. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the committed diff to **v2, patch 5 of 21**,
dated September 23, 2026. It also found v1 dated September 21. Both
ES8316 diffs have the same patch ID. The subject gained the `codecs:`
prefix. Cezary Rojewski supplied a review tag. I found no
ES8316-specific objection or later revision.
[V1](https://lists.openwall.net/linux-kernel/2026/09/21/1348) ·
[V2](https://lkml.iu.edu/2609.2/19241.html) · [Review
reply](https://lkml.iu.edu/2609.2/19594.html) |
| 4.2 | `b4 dig -w` confirmed recipients included Mark Brown, Liam
Girdwood, Cezary Rojewski, `linux-sound`, and `linux-kernel`. Local
`MAINTAINERS` lists Brown and Girdwood for ASoC and Rojewski for Intel
ASoC. Rojewski reviewed this patch and Brown signed it. [ASoC
maintainers](/home/sasha/linux-cve/MAINTAINERS:25662) · [Intel ASoC
maintainers](/home/sasha/linux-cve/MAINTAINERS:12988) |
| 4.3 | The author explicitly said the individual fixes came from code
inspection. Hardware testing established the broader card-rebind leak
pattern on **WM8962**. I found no independent ES8316 incident, affected-
user count, or hardware test. [Series cover
letter](https://lore.kernel.org/linux-
sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) |
| 4.4 | The series includes analogous clock moves for ES8323, ES8311,
and ES8328. Those patches touch separate drivers. ES8316 applies and
compiles independently. |
| 4.5 | The exact-subject stable-list search returned no match. A
broader archive search found no candidate-specific nomination,
objection, or reason to withhold it. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The two modified functions are the codec’s I²C probe and ASoC
component probe. The existing component remove callback supplies the
other half of the clock-enable lifetime. |
| 5.2 | The I²C core invokes `es8316_i2c_probe()` through
`i2c_driver.probe`. On card bind, `snd_soc_bind_card()` reaches
`soc_probe_link_components()`, `soc_probe_component()`, and
`snd_soc_component_probe()`, which dispatches to `es8316_probe()`. These
are driver and card lifecycle paths. [I²C dispatch](/home/sasha/linux-
cve/drivers/i2c/i2c-core-base.c:593) · [ASoC card
bind](/home/sasha/linux-cve/sound/soc/soc-core.c:2063) · [Component
dispatch](/home/sasha/linux-cve/sound/soc/soc-component.c:328) |
| 5.3 | The codec registers the component with `&i2c_client->dev`, and
ASoC stores that device in `component->dev`. Card cleanup invokes
component removal and clears `component->card`, permitting another
probe. The I²C core releases its devres group on probe failure or driver
detach. Physical unplug is unnecessary. [Component
allocation](/home/sasha/linux-cve/sound/soc/soc-component.c:32) · [Card
removal](/home/sasha/linux-cve/sound/soc/soc-core.c:1425) · [I²C
cleanup](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:599) |
| 5.4 | The Pinebook Pro provides a concrete configuration. Its
separately registered `simple-audio-card` references the ES8316, and the
codec’s I²C node names an actual `mclk` from the Rockchip clock
controller. Administrative card-driver rebind can therefore revisit
component probe while the codec remains bound. [Card
link](/home/sasha/linux-
cve/arch/arm64/boot/dts/rockchip/rk3399-pinebook-pro.dts:161) · [Codec
clock](/home/sasha/linux-
cve/arch/arm64/boot/dts/rockchip/rk3399-pinebook-pro.dts:654) · [Card
registration](/home/sasha/linux-cve/sound/soc/generic/simple-card.c:732)
|
| 5.5 | Local ES8311 and ES8323 also acquire optional MCLK in component
probe. Their companion commits `5cc3c8f7264e` and `be9bc47e2569`
independently make the same correction. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` reports **v7.3.6**, commit `1a0388846138`.
The affected lookup is present at [es8316.c:765](/home/sasha/linux-
cve/sound/soc/codecs/es8316.c:765). |
| 6.2 | `git apply --check --verbose` accepted both hunks with line
offsets only. I applied the unmodified diff to an isolated copy and
built `sound/soc/codecs/es8316.o` with `CONFIG_SND_SOC_ES8316=m` and
`CONFIG_COMMON_CLK=y`. |
| 6.3 | The candidate is outside local `HEAD` ancestry. File history and
the current probe/remove bodies show no alternative fix for this
lifetime mismatch. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL**, in the scope of this decision. The change
affects the ES8316 I²C codec driver. |
| 7.2 | The local ASoC codec subtree is active. Its latest 20 commits
include power-management, clock, and audio-control fixes. Blame
independently establishes that this particular acquisition pattern dates
to 2019. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure is driver- and configuration-specific. A board with a
provider-backed MCLK retains a real clock consumer. With the managed
clock implementation, even an absent optional clock leaves a devres
entry per successful lookup. The `!CONFIG_HAVE_CLK` stub simply returns
`NULL`. [Managed lookup](/home/sasha/linux-cve/drivers/clk/clk-
devres.c:22) · [Clock stub](/home/sasha/linux-
cve/include/linux/clk.h:1034) |
| 8.2 | Accumulation requires repeated component probes during one
codec-driver binding. The verified userspace route is administrative:
the driver bind and unbind attributes are mode `0200`. I found no
ordinary playback or unprivileged trigger. Field frequency is unknown.
[Driver attributes](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 8.3 | **MEDIUM severity.** Each additional successful rebind can
retain another allocation and clock reference until I²C driver detach. I
found no evidence of a crash, data loss, or audio outage from this
ES8316 bug. |
| 8.4 | **Moderate benefit, low regression risk.** The fix stops
cumulative retention with a single-driver change. Earlier lookup is the
principal risk. Focused tests covered present and absent clocks, a
deferred provider, a hard lookup failure, and an enable failure. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 | **For backporting:** verified lifetime mismatch, a concrete in-
tree board, subsystem review, clean application, successful build, and
focused tests. **Against:** the trigger requires a card lifecycle event,
lookup moves earlier, and ES8316 hardware coverage is unverified. |
| 9.2 | The six stable criteria are assessed below against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9). |
| 9.3 | No exception category is needed. This is an ordinary resource-
leak fix. |
| 9.4 | Include the commit in this tree. The verified accumulation and
small, independently applicable correction outweigh the probe-order
risk. |

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS.** Source inspection
establishes ownership. The patched object built, and the patched
callbacks passed a mocked lifecycle test. Hardware coverage remains
open. |
| 2. Fixes a real bug affecting users | **PASS.** A supported card
configuration reaches a path that retains a consumer on each rebind. |
| 3. Important issue | **PASS.** Repeatable kernel resource retention
accumulates for the codec-driver binding’s lifetime. |
| 4. Small and contained | **PASS.** One driver, two functions, +6/−8
lines. |
| 5. No new feature or API | **PASS.** The patch moves an existing clock
request. |
| 6. Applies to this tree | **PASS.** Both hunks applied without edits
and the resulting object compiled. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the local Makefile, `git describe HEAD`, the upstream
commit object, and its complete trailers. A path-limited search found
the candidate on `origin/master`. |
| 2 | Inspected `git show --stat --patch`, `--numstat`, both local
callback bodies, and `dev_err_probe()`. Confirmed two initialization
hunks, the +6/−8 count, and propagation of the lookup errno. |
| 3 | Blamed both probe regions, inspected `6dd567dc9648` and
`0db0c62c88b8`, checked release and `HEAD` ancestry, and searched path-
limited file, author, and clock history. Compared the candidate’s parent
against the checkout. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Direct
archive pages and some thread requests returned access or server errors.
The downloadable v1/v2 mailboxes and mailing-list mirrors supplied the
submissions, replies, and cover letters. Both posted diffs and the
commit produced patch ID `f7c6152043105489e33a4d9a5413603b9fe23a86`.
Archive searches found the submissions and review, with no independent
ES8316 report or stable-specific discussion identified. |
| 5 | Traced I²C dispatch, component registration, card bind/unbind,
clock get/put, and devres release in source. Cross-checked the Pinebook
Pro clock provider, the simple-card driver, Intel machine-driver
registration, and the sibling codec diffs. |
| 6 | Checked candidate ancestry, recent local file history, patch
applicability, and an isolated x86-64 Kbuild. Object relocations placed
`devm_clk_get_optional()` in I²C probe and the enable/disable operations
in the component callbacks. |
| 7 | Read codec Kconfig, the applicable `MAINTAINERS` entries, and the
latest 20 local codec-subtree commits. |
| 8 | Verified sysfs permissions, optional-clock and stub behavior,
consumer allocation, and release. A userspace harness ran the three
**patched callback bodies** with mocked kernel services. Two component
cycles used one lookup and balanced their enables. Missing-clock,
deferred-lookup, hard-error, and enable-error checks passed. |
| 9 | Compared the findings with the local stable rules. **Unverified:**
ES8316 hardware behavior after the patch, field incidence, and affected-
user count. The verdict relies on the local ownership and call paths. |

**YES**

 sound/soc/codecs/es8316.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/es8316.c b/sound/soc/codecs/es8316.c
index 4c33a243c1e1c..ab8a90129e56a 100644
--- a/sound/soc/codecs/es8316.c
+++ b/sound/soc/codecs/es8316.c
@@ -762,14 +762,6 @@ static int es8316_probe(struct snd_soc_component *component)
 
 	es8316->component = component;
 
-	es8316->mclk = devm_clk_get_optional(component->dev, "mclk");
-	if (IS_ERR(es8316->mclk)) {
-		dev_err(component->dev, "unable to get mclk\n");
-		return PTR_ERR(es8316->mclk);
-	}
-	if (!es8316->mclk)
-		dev_warn(component->dev, "assuming static mclk\n");
-
 	ret = clk_prepare_enable(es8316->mclk);
 	if (ret) {
 		dev_err(component->dev, "unable to enable mclk\n");
@@ -872,6 +864,12 @@ static int es8316_i2c_probe(struct i2c_client *i2c_client)
 
 	i2c_set_clientdata(i2c_client, es8316);
 
+	es8316->mclk = devm_clk_get_optional(dev, "mclk");
+	if (IS_ERR(es8316->mclk))
+		return dev_err_probe(dev, PTR_ERR(es8316->mclk), "unable to get mclk\n");
+	if (!es8316->mclk)
+		dev_warn(dev, "assuming static mclk\n");
+
 	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(es8316_supply_names),
 					     es8316_supply_names);
 	if (ret)
-- 
2.53.0

