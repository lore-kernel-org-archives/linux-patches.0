Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875432;
	b=xIwENj2srcu5B4fUSnR+Un4L+/TnPOZ66q3qtQKM65qsuWug7vBpSPRx3OrCbKEyCcn1
	 mmLj5K8Sf//NfwLWkFxx93bf38fBbF4ZarH+nPcB6HxYbyqHho1wnqEoI0ONA35AfewYb
	 IR5ru3wMiBXS0QWDuzh0VqPSScka5UiUawo+7LyR7sjZAljCGeqwx4DR0MejYnFNLJOia
	 1TXNhrddN5igQgZemW+jmUYYHbI5l42PJLeizgYlSIUzmZwDn7RBG+/yIBKKLAex/94aT
	 APQMNxVS34H//Q2fBQjcMIy/V9OwMwGapj0fyhQxU8h0LXg6NnR9sjuyFSkQ4oF7L/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=AD8EdzKDhd02gXimbPx43qJqWH4UouJfov+327/6c0M=;
	b=O+q7ZT7xxQlskMqlQczoyso7u/RKC6FSlVrY5xA202CYBACulgO90CHn08PHKokYR+9I
	 pIjUobJ6OLo24lL0O4qrTkRwmQS5NSucG6iQseo5ZJWDPgBIXerdmQWqX80Jbsk02q30v
	 oDZfUxzBA9wnzAqDfbJcM5ifj2egcsUHC7bzKRvjXFzWSiPRaotJ36XTQpAVLwlbOw0hb
	 boS3UFjQzW7zz+JzMcg59AH22ib4KflZKvNbrTYhUAw506TkIHj+CKzXDeB/g9k17tm0U
	 cTgTB7Mct/+4V4iFDUmgrWNyDVGeJalqY1/yIr+iFYvUygzy/ThtubFd5n36M7ePIBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4BVeI0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727A161AC6A0;
	Mon, 21 Dec 2026 17:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4BVeI0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15CA1F000DC;
	Mon, 21 Dec 2026 17:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875432;
	bh=AD8EdzKDhd02gXimbPx43qJqWH4UouJfov+327/6c0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e4BVeI0QRHGtpU2F3wl8VNoMKtuBNFKCRxwKCmNk2ekBTWOcAtxW9dHWCi8ZO+SIJ
	 Qsrw1uBm/G6S1QseaNhhiUblkwoxQEiBCLkgsQtlktXFXtBYnvwJkbcsiE6X/qx3y5
	 HGIJitPioLT/MKWzQu11F112IITvuaxpCsR/llU41LNdHGNd1xi5J3A7HORT+joyO/
	 7mk9Jq9b3xTisWl4pkHRqJirQIwqepRKB9BFns8Lu7V34iz2GQZeoNeMy6QbKagAPt
	 ROuU2yXyXbOS7irF/RGaqSWD1JKZRu8Y9JJ/ppNCQBcn6AwR6BXLs933/65/1PIRVs
	 G0U1tdEFp8wJw==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: codecs: tlv320aic32x4: Fix clock leak from runtime callbacks
Date: Mon, 21 Dec 2026 12:08:52 -0500
Message-ID: <20261221171316.1184659-1217-sashal@kernel.org>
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

[ Upstream commit ef8caf5d2784dabe090814e01694a57209273ed5 ]

component->dev is the underlying I2C/SPI device. The driver acquired
its codec clocks with devm_clk_get()/devm_clk_bulk_get(component->dev,
...) from the DAI set_sysclk runtime callback, from set_bias_level and
from the component .probe. Because devres on component->dev is only
released when the platform device is removed, each card bind/unbind
(and, for set_sysclk, each runtime invocation) leaked a fresh clock
reference.

Acquire all codec clocks once in the bus probe with a single
devm_clk_bulk_get() into the private struct, and have the runtime
callbacks and both component probes reuse those stored references.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-4-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ef8caf5d2784` to the checked-out v7.3.6 tree.** On affected
hardware, each successful PCM clock setup retains six new clock handles
on the codec’s bus device. The local driver also gives managed cleanup a
pointer to a callback-local array that has gone out of scope by
teardown. The patch fixes both lifetime errors, applies without edits,
and passed a codec-enabled build and focused mock-clock tests. Hardware
operation remains unverified.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **ASoC / codecs / tlv320aic32x4**, verb **Fix**. Acquire codec
clocks once per bus probe and reuse them across runtime callbacks and
card bindings. |
| 1.2 | The complete trailers are `Signed-off-by: Chancel Liu
<chancel.liu@nxp.com>`, `Link: https://patch.msgid.link/20260923061305.4
041197-4-chancel.liu@oss.nxp.com`, and `Signed-off-by: Mark Brown
<broonie@kernel.org>`. There are no reporter, tester, reviewer,
acknowledgement, `Fixes`, or stable trailers. [Original submission](http
s://patch.msgid.link/20260923061305.4041197-4-chancel.liu@oss.nxp.com) |
| 1.3 | The author describes repeated clock acquisition in callbacks
whose device-managed resources survive card unbind. The message gives no
affected version, crash trace, or measured memory growth. The local bus
wrappers confirm that the device owning the resources is the I²C or SPI
device. |
| 1.4 | The leak is explicit. The diff also fixes repeated acquisition
in `aic32x4_setup_clocks()`, which the body omits, and the expired bulk-
array pointer described below. |

## Phase 2 — Diff and ownership

| Step | Record: |
|---|---|
| 2.1 | One file, `sound/soc/codecs/tlv320aic32x4.c`, with **44
insertions, 50 deletions, and seven hunks**. The change covers one
private structure and six existing functions. |
| 2.2 | **Private structure:** adds seven indexed clock entries.
**`aic32x4_set_dai_sysclk`:** uses the stored PLL to set its parent’s
rate. **`aic32x4_setup_clocks`:** replaces six acquisitions with the
same ordered six handles. **`aic32x4_set_bias_level`:** uses stored
MADC, MDAC, and BDIV handles for the existing power transitions.
**`aic32x4_component_probe` and `aic32x4_tas2505_component_probe`:**
each replaces four acquisitions while preserving both parent
assignments. **`aic32x4_probe`:** acquires the seven handles after clock
registration and before component registration, and takes the regulator
unwind path on failure. |
| 2.3 | **Resource leak and storage-lifetime error.** Each successful
managed get adds a device resource. For a bulk get, the framework saves
the caller’s array pointer. On bus-driver detach, `clk_bulk_put()` reads
and clears entries through that pointer. All four bulk-get sites in
v7.3.6 pass automatic arrays. Moving the owning array into device-
private storage makes it valid through cleanup. [Managed bulk
acquisition and release](/home/sasha/linux-cve/drivers/clk/clk-
devres.c:143) · [Bulk put implementation](/home/sasha/linux-
cve/drivers/clk/clk-bulk.c:74) |
| 2.4 | The provider defines all seven names for this driver. The patch
preserves the rate-programming order, bias-clock subset, and parent
pairs. The remaining local array in the bias callback is safe because
only synchronous enable and disable helpers receive it. The material
behavior change is earlier failure of bus probe if a required clock
cannot be acquired. [Clock provider](/home/sasha/linux-
cve/sound/soc/codecs/tlv320aic32x4-clk.c:401) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and release-tag ancestry place the original acquisitions
in **v5.2**: `514b044cba667` for rate setup, `fd2df3aeafa4b` for
component probe, `d25970b5fd51e` for bias, and `aa6a60f7be925` for
sysclk. `b4525b6196cd7` added the TAS2505 probe in **v5.14**.
`dfefa7dc25ee5` changed all four bulk arrays from static to automatic
storage in **v7.3**, introducing the teardown lifetime error present
here. |
| 3.2 | There is no `Fixes` target. Direct diffs and ancestry checks
independently establish the introductions above and their presence in
local `HEAD`. |
| 3.3 | Recent local changes include rate-helper extraction
`e86ba7c5f24fd`, the storage change `dfefa7dc25ee5`, and TAS2505 gain
correction `6695c6f77feea`. The candidate is patch 3 of a 21-patch
series. Its two predecessors change `cpcap.c` and `da7218.c`. |
| 3.4 | Chancel Liu has other codec contributions in local history,
including WM8962 and CS42xx8 changes, and authored the related lifetime-
fix series. `MAINTAINERS` lists Mark Brown and Liam Girdwood for ASoC.
Brown committed this patch. |
| 3.5 | The existing bus probe already registers the clocks before
registering the component, an ordering introduced by `1ca1156cfd695`.
All required structs and helpers exist locally. No sibling patch is
required. |

## Phase 4 — Mailing-list review

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v2 by patch ID. It found v1 on September 21 and
v2 on September 23, 2026. Both mailed codec diffs have the same patch
ID. The v2 cover letter credits Cezary Rojewski for the series-wide
subject-prefix change. The retrieved mail contained no direct objection,
stable nomination, or later revision of this codec patch. [v1](https://p
atch.msgid.link/20260921104640.1941554-4-chancel.liu@oss.nxp.com) · [v2]
(https://patch.msgid.link/20260923061305.4041197-4-
chancel.liu@oss.nxp.com) |
| 4.2 | `b4 dig -w` confirmed that Brown, Girdwood, Jaroslav Kysela,
Takashi Iwai, and the `linux-sound` and `linux-kernel` lists received
the patch. Brown’s series reply identifies this commit. There is no
individual `Reviewed-by` or `Tested-by` endorsement for it. [Maintainer
reply](https://lore.kernel.org/linux-
sound/179016644123.322763.10859857651424691180.b4-ty@b4/) |
| 4.3 | The commit link leads to the submission. The author explicitly
says the individual codecs were assessed by code inspection and were not
hardware-tested. Repeated bind/unbind testing was on **WM8962**. No
TLV320AIC32x4 incident count or crash report was verified. [Series cover
letter](https://lore.kernel.org/linux-
sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) |
| 4.4 | The series addresses similar ownership errors in distinct
codecs. Its file list and the clean standalone application confirm that
this driver can be fixed independently. [Series cover
letter](https://lore.kernel.org/linux-
sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) |
| 4.5 | Stable-list history is **unverified**. Direct archive requests
returned HTTP 403, including the retry outside the sandbox. List-scoped
archive queries returned HTTP 404, and the indexed search found no
result. The verdict does not depend on a prior nomination. |

## Phase 5 — Call paths

| Step | Record: |
|---|---|
| 5.1 | The six modified functions are the sysclk, clock-setup, and bias
callbacks or helpers, the two component probes, and the common bus probe
inventoried in step 2.2. |
| 5.2 | Both bus wrappers call `aic32x4_probe()`. Card binding
dispatches the selected component probe. DAPM dispatches
`set_bias_level`. `aic32x4_hw_params()` calls `aic32x4_setup_clocks()`.
Machine-driver clock configuration can reach `set_dai_sysclk()` through
`snd_soc_dai_set_sysclk()`. |
| 5.3 | The relevant callees are the consumer clock getters,
`clk_get_parent()`, the rate and parent setters, bulk enable/disable,
and device-managed component registration. The new bulk get occurs after
the device-private allocation, so reverse-order devres cleanup releases
the handles while their array is still alive. |
| 5.4 | A process with access to the PCM device can reach the leak
through ordinary stream configuration: `SNDRV_PCM_IOCTL_HW_PARAMS` → PCM
`hw_params` → ASoC `snd_soc_dai_hw_params()` → `aic32x4_hw_params()` →
`aic32x4_setup_clocks()`. This path requires neither card rebind nor a
timing race. [PCM ioctl dispatch](/home/sasha/linux-
cve/sound/core/pcm_native.c:3444) · [ASoC codec
dispatch](/home/sasha/linux-cve/sound/soc/soc-pcm.c:1243) · [Driver call
site](/home/sasha/linux-cve/sound/soc/codecs/tlv320aic32x4.c:830) |
| 5.5 | The local codec-directory search found four managed bulk gets in
this driver. The candidate removes all four callback acquisitions. The
other codec match, RK3308, acquires its clocks in platform probe. |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138e`. The local file contains the single PLL get at line 597
and the four bulk gets at lines 761, 887, 974, and 1131. [Local
driver](/home/sasha/linux-cve/sound/soc/codecs/tlv320aic32x4.c:597) |
| 6.2 | `git apply --check --verbose` passed. Three hunks moved by eight
lines and required no edits. An isolated v7.3.6 build with common-clock
support and both codec transports enabled compiled the patched codec,
clock provider, I²C, and SPI objects. |
| 6.3 | The local DAI-format and TAS2505 gain-control differences are
outside the edited clock logic. The local file and its history show the
original acquisition pattern still present. No equivalent ownership fix
was found. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **Peripheral, hardware-specific.** This is an ASoC codec-driver
change. The bus match tables cover TLV320AIC32x4 and x6, and the I²C
driver also matches TAS2505. |
| 7.2 | The 20-entry local codec history shows ongoing maintenance,
including clock-gating, runtime-PM, and codec-control corrections. The
target file’s history independently establishes the age of this
particular defect. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure requires a matching codec and enabled driver. Local
device trees include boards wired to these codecs. The checkout’s
existing `.config` disables ASoC and common-clock support, so
verification used a separate codec-enabled configuration. [Codec
Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:2340) · [Example
board](/home/sasha/linux-cve/arch/arm64/boot/dts/ti/k3-am625-tqma62xx-
mba62xx.dts:186) |
| 8.2 | Each successful clock-setup acquisition retains **six** handles,
a bias invocation **three**, either component probe **four**, and a
sysclk invocation **one**. Users with PCM device access can reach the
six-handle path. Actual field frequency is unknown. |
| 8.3 | **High** for affected systems. Retained clock consumers and
devres records grow with repeated use, and bus teardown accesses expired
array storage. The source establishes both defects. No observed OOM,
panic, or security exploit is claimed. |
| 8.4 | **High benefit and low regression risk.** One device-owned
acquisition removes growth on a normal PCM path and gives teardown valid
storage. The principal uncertainties are hardware validation and the
earlier failure point if a required clock is unavailable. |

## Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** a verified recurring leak, invalid teardown storage, an
ordinary PCM call path, a clean apply, a successful build, and passing
mock tests. **Against:** earlier probe failure, no codec hardware test,
and the literal patch-size limit below. **Unresolved:** hardware
behavior, field incidence, and separate stable-list discussion. |
| 9.2 | **1. Correct and tested — PASS** for source verification,
compilation, and mocked sysclk/bias behavior. **2. Real user-affecting
bug — PASS. 3. Important issue — PASS** for recurring resource loss and
invalid teardown access. **4. Small and contained — FAIL on the
documented numeric limit:** one driver and 94 changed lines, but 153
hunk-body lines with standard three-line context, above the local rule’s
100. **5. No new feature or API — PASS. 6. Applies to this tree — PASS**
without modification. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 | No device-ID, quirk, DT, build-fix, or documentation exception
applies. |
| 9.4 | The technical case for v7.3.6 outweighs the size concern. All
seven hunks serve one ownership correction, and keeping the change
together covers every affected callback and both codec variants. |

## Verification

- **Phase 1.** Matched the supplied blob IDs and subject to
  `ef8caf5d2784`; inspected the full commit message, author, committer,
  and trailers.
- **Phase 2.** Read all seven hunks, counted changes and context, and
  inspected clock-provider registration, `clk_get()`, consumer
  allocation, bulk-get failure cleanup, bulk release, and driver-core
  devres teardown.
- **Phase 3.** Ran line-limited `git blame`, path-limited file and
  author histories, and `git show` on the storage change. Used `git
  merge-base --is-ancestor` to verify the introducing commits against
  local `HEAD` and the release boundaries. Checked the preceding series
  commits’ files and subsequent path history.
- **Phase 4.** Ran `b4 dig` in match, revision, recipient, and mbox
  modes. Read the cover letter, patch, replies, and maintainer response.
  Compared v1/v2 patch IDs. Some individual thread requests returned
  503, but the relevant messages were recovered. Direct web access and
  stable-list search limitations are recorded in step 4.5.
- **Phase 5.** Semcode was unavailable. Traced the PCM, DAI, DAPM, card-
  bind, and I²C/SPI call sites in source, checked component-to-device
  ownership, and searched sibling codecs for managed bulk gets.
- **Phase 6.** Verified the tag, Makefile version, local source
  differences, and clean application. Built all four objects in a
  temporary tree. The working checkout had no tracked changes afterward.
- **Phase 7.** Read `MAINTAINERS`, Kconfig, bus match tables, board
  device trees, and the latest 20 path-limited codec commits.
- **Phase 8.** Checked the acquisition counts and all seven provider
  names. Automated checks confirmed the six rate slots, three bias
  slots, both parent pairs, and acquisition order. A harness using the
  patched callback bodies passed PLL-parent rate changes, cold standby,
  repeated bias cycles, and enable-error propagation.
- **Phase 9.** Compared the patch against the checked-out stable rules
  and counted 44 additions, 50 deletions, and 59 context lines.
  **Unverified:** physical codec behavior, observed field failures, and
  independent stable-list discussion.

**YES**

 sound/soc/codecs/tlv320aic32x4.c | 94 +++++++++++++++-----------------
 1 file changed, 44 insertions(+), 50 deletions(-)

diff --git a/sound/soc/codecs/tlv320aic32x4.c b/sound/soc/codecs/tlv320aic32x4.c
index 1695441a1f202..31cbaceeaca84 100644
--- a/sound/soc/codecs/tlv320aic32x4.c
+++ b/sound/soc/codecs/tlv320aic32x4.c
@@ -48,8 +48,18 @@ struct aic32x4_priv {
 	enum aic32x4_type type;
 
 	unsigned int fmt;
+
+	struct clk_bulk_data clocks[7];
 };
 
+#define AIC32X4_CLK_CODEC_CLKIN	0
+#define AIC32X4_CLK_PLL		1
+#define AIC32X4_CLK_NADC	2
+#define AIC32X4_CLK_MADC	3
+#define AIC32X4_CLK_NDAC	4
+#define AIC32X4_CLK_MDAC	5
+#define AIC32X4_CLK_BDIV	6
+
 static int aic32x4_reset_adc(struct snd_soc_dapm_widget *w,
 			     struct snd_kcontrol *kcontrol, int event)
 {
@@ -591,14 +601,10 @@ static int aic32x4_set_dai_sysclk(struct snd_soc_dai *codec_dai,
 				  int clk_id, unsigned int freq, int dir)
 {
 	struct snd_soc_component *component = codec_dai->component;
+	struct aic32x4_priv *aic32x4 = snd_soc_component_get_drvdata(component);
 	struct clk *mclk;
-	struct clk *pll;
-
-	pll = devm_clk_get(component->dev, "pll");
-	if (IS_ERR(pll))
-		return PTR_ERR(pll);
 
-	mclk = clk_get_parent(pll);
+	mclk = clk_get_parent(aic32x4->clocks[AIC32X4_CLK_PLL].clk);
 
 	return clk_set_rate(mclk, freq);
 }
@@ -750,17 +756,7 @@ static int aic32x4_setup_clocks(struct snd_soc_component *component,
 	unsigned long adc_clock_rate, dac_clock_rate;
 	int ret;
 
-	struct clk_bulk_data clocks[] = {
-		{ .id = "pll" },
-		{ .id = "nadc" },
-		{ .id = "madc" },
-		{ .id = "ndac" },
-		{ .id = "mdac" },
-		{ .id = "bdiv" },
-	};
-	ret = devm_clk_bulk_get(component->dev, ARRAY_SIZE(clocks), clocks);
-	if (ret)
-		return ret;
+	struct clk_bulk_data *clocks = &aic32x4->clocks[AIC32X4_CLK_PLL];
 
 	ret = aic32x4_configure_rate(component, sample_rate, &aosr,
 				     &adc_resource_class, &dac_resource_class,
@@ -876,18 +872,15 @@ static int aic32x4_set_bias_level(struct snd_soc_component *component,
 				  enum snd_soc_bias_level level)
 {
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	struct aic32x4_priv *aic32x4 = snd_soc_component_get_drvdata(component);
 	int ret;
 
 	struct clk_bulk_data clocks[] = {
-		{ .id = "madc" },
-		{ .id = "mdac" },
-		{ .id = "bdiv" },
+		aic32x4->clocks[AIC32X4_CLK_MADC],
+		aic32x4->clocks[AIC32X4_CLK_MDAC],
+		aic32x4->clocks[AIC32X4_CLK_BDIV],
 	};
 
-	ret = devm_clk_bulk_get(component->dev, ARRAY_SIZE(clocks), clocks);
-	if (ret)
-		return ret;
-
 	switch (level) {
 	case SND_SOC_BIAS_ON:
 		ret = clk_bulk_prepare_enable(ARRAY_SIZE(clocks), clocks);
@@ -962,23 +955,16 @@ static int aic32x4_component_probe(struct snd_soc_component *component)
 {
 	struct aic32x4_priv *aic32x4 = snd_soc_component_get_drvdata(component);
 	u32 tmp_reg;
-	int ret;
 
-	struct clk_bulk_data clocks[] = {
-		{ .id = "codec_clkin" },
-		{ .id = "pll" },
-		{ .id = "bdiv" },
-		{ .id = "mdac" },
-	};
-
-	ret = devm_clk_bulk_get(component->dev, ARRAY_SIZE(clocks), clocks);
-	if (ret)
-		return ret;
+	struct clk *codec_clkin = aic32x4->clocks[AIC32X4_CLK_CODEC_CLKIN].clk;
+	struct clk *pll = aic32x4->clocks[AIC32X4_CLK_PLL].clk;
+	struct clk *bdiv = aic32x4->clocks[AIC32X4_CLK_BDIV].clk;
+	struct clk *mdac = aic32x4->clocks[AIC32X4_CLK_MDAC].clk;
 
 	aic32x4_setup_gpios(component);
 
-	clk_set_parent(clocks[0].clk, clocks[1].clk);
-	clk_set_parent(clocks[2].clk, clocks[3].clk);
+	clk_set_parent(codec_clkin, pll);
+	clk_set_parent(bdiv, mdac);
 
 	/* Power platform configuration */
 	if (aic32x4->power_cfg & AIC32X4_PWR_MICBIAS_2075_LDOIN) {
@@ -1119,23 +1105,16 @@ static int aic32x4_tas2505_component_probe(struct snd_soc_component *component)
 {
 	struct aic32x4_priv *aic32x4 = snd_soc_component_get_drvdata(component);
 	u32 tmp_reg;
-	int ret;
-
-	struct clk_bulk_data clocks[] = {
-		{ .id = "codec_clkin" },
-		{ .id = "pll" },
-		{ .id = "bdiv" },
-		{ .id = "mdac" },
-	};
 
-	ret = devm_clk_bulk_get(component->dev, ARRAY_SIZE(clocks), clocks);
-	if (ret)
-		return ret;
+	struct clk *codec_clkin = aic32x4->clocks[AIC32X4_CLK_CODEC_CLKIN].clk;
+	struct clk *pll = aic32x4->clocks[AIC32X4_CLK_PLL].clk;
+	struct clk *bdiv = aic32x4->clocks[AIC32X4_CLK_BDIV].clk;
+	struct clk *mdac = aic32x4->clocks[AIC32X4_CLK_MDAC].clk;
 
 	aic32x4_setup_gpios(component);
 
-	clk_set_parent(clocks[0].clk, clocks[1].clk);
-	clk_set_parent(clocks[2].clk, clocks[3].clk);
+	clk_set_parent(codec_clkin, pll);
+	clk_set_parent(bdiv, mdac);
 
 	/* Power platform configuration */
 	if (aic32x4->power_cfg & AIC32X4_PWR_AVDD_DVDD_WEAK_DISABLE)
@@ -1354,6 +1333,21 @@ int aic32x4_probe(struct device *dev, struct regmap *regmap,
 	if (ret)
 		goto err_disable_regulators;
 
+	aic32x4->clocks[AIC32X4_CLK_CODEC_CLKIN].id = "codec_clkin";
+	aic32x4->clocks[AIC32X4_CLK_PLL].id = "pll";
+	aic32x4->clocks[AIC32X4_CLK_NADC].id = "nadc";
+	aic32x4->clocks[AIC32X4_CLK_MADC].id = "madc";
+	aic32x4->clocks[AIC32X4_CLK_NDAC].id = "ndac";
+	aic32x4->clocks[AIC32X4_CLK_MDAC].id = "mdac";
+	aic32x4->clocks[AIC32X4_CLK_BDIV].id = "bdiv";
+
+	ret = devm_clk_bulk_get(dev, ARRAY_SIZE(aic32x4->clocks),
+				aic32x4->clocks);
+	if (ret) {
+		dev_err(dev, "Failed to get clocks\n");
+		goto err_disable_regulators;
+	}
+
 	switch (aic32x4->type) {
 	case AIC32X4_TYPE_TAS2505:
 		ret = devm_snd_soc_register_component(dev,
-- 
2.53.0

