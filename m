Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873795;
	b=0csEPmox/tvGR+Ro711eQeacrn/l6cQFaWMfkOiUqn/DYxQxU4JAtM5o+tvI2Eo5ruDb
	 isd0lZU8lsA2gNaG/+1PWf7ttODmCmsr7aLZspPmog3TyXWDF4pilwNZfVn67XqLLjpA9
	 WeI7Ei2M2M7nK2OnyBaLL7Vk28ybkL6iIOAQH1Pv8fPqTzZGfYS0sU8zBVXnCgDQyg69z
	 wltk3uj/5+aDfQyj+yxAjm8hC3n1OqBWvZUAexK29qaXZKpa3FQAjjlbWoUS3UmXDZElb
	 uLmYniBRIn9FxOSaB51mPo3NsQQcYOseah/rJz/pBd8IOlHyn/ltixF1kp8dmN3Rxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UD1AQVvfBUnKXgN5CBwIF0PrIgl3/Se7QcbSv27eHsw=;
	b=WG/a493httgwdyyaMGUOaN4lckROqig3iiyGCXeFiMGX9QzGEvR0X9gWlJpEJmdPCRZR
	 I6UX7zad/eU8RXQ6SPtzfCGgXAmWojrhLqFnJSW8QYgDqVELb5SKCXsO08WzfSq9pyaht
	 2Hu7OonL3mzsB/Hq/P49vwXxZoQphw00J5b4i4yPtxMtBL4EP+AKUPYw4lFjvZkIDmFU6
	 gt0RZe0Hj5/bCDB7P8PNTA4CGA2S6i/f5L7PtXovJ8wShWF9O+oXzsHcBu92U0nLyEHdb
	 56CKnMpLCcrUo4oIy/Ha5IxsinCpHBWW4EWtlQd2iLWBGEeVDPYwGJlqUiDhhLGO4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezMrStWs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C138560B8329;
	Mon, 21 Dec 2026 17:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezMrStWs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9F41F000D9;
	Mon, 21 Dec 2026 17:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873795;
	bh=UD1AQVvfBUnKXgN5CBwIF0PrIgl3/Se7QcbSv27eHsw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ezMrStWsOc1m6PwpLwpaG+eW/LCtOmrr2mtUe0ptR2V8P7EOqepO9g/GGDeK9HsDx
	 1UDkZVL7xIKDBkEi5wqxY1o0M79iCp1/3jR0nM9VnzOZ62NW4O1796pP8cmItMbY7u
	 xtQvpZJfg/5EQ+5+gSFYJsMD7DBiXPXgWZAYqaR1G8qMZ8de5eeBDpumgahqv/jtiU
	 V0DgpVEGqQ+mh/MEwK36cxNDleUwu0mKNFb21WdD+fd854gv5Ldc7Q+BPWDbRRxbUO
	 XBRqnUY7Q0Wbr/iWAoyEGN7nIO2XHPMZ7IwKJJweiAretesy65/Irute+GK4VPXRy9
	 9pT6RgP/IEqwg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	patches@opensource.cirrus.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: codecs: wm8985: Move regulator acquisition to the bus probe
Date: Mon, 21 Dec 2026 11:54:01 -0500
Message-ID: <20261221171316.1184659-326-sashal@kernel.org>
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

[ Upstream commit fe15e876d9ee7a205aeafa3dbadd358954ffc901 ]

component->dev is the underlying i2c/spi device whose devres is only
released on physical device removal, not on ASoC card unbind.  Getting
the regulator supplies with devm_regulator_bulk_get(component->dev, ...)
in the component probe therefore leaks the regulator references on every
card bind/unbind cycle.

Move the devm_regulator_bulk_get() into a helper called from the i2c and
spi probes so the supplies are tied to the physical device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Link: https://patch.msgid.link/20260923061305.4041197-16-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `fe15e876d9ee` to the checked-out v7.3.6 tree.** Each
successful card rebind can lose the previous four regulator consumer
handles while the codec stays bound to I²C or SPI. The patch acquires
those handles once per bus probe. It applies cleanly, builds with both
transports enabled, and passed a focused test of the patched callbacks.
WM8985/WM8758 hardware testing remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: codecs: wm8985`. Action verb `Move`.
  The stated intent is to give regulator acquisition the same lifetime
  as the codec bus device.
- **1.2 Record:** The complete trailers are `Signed-off-by: Chancel Liu
  <chancel.liu@nxp.com>`, `Reviewed-by: Charles Keepax
  <ckeepax@opensource.cirrus.com>`, the linked submission, and `Signed-
  off-by: Mark Brown <broonie@kernel.org>`. There is no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer.
  [Submission recorded by the Link trailer](https://patch.msgid.link/202
  60923061305.4041197-16-chancel.liu@oss.nxp.com)
- **1.3 Record:** The author describes regulator references accumulating
  across card bind/unbind cycles because `component->dev` is the bus
  device. The message gives no affected version, crash trace, or WM8985
  field report.
- **1.4 Record:** The subject describes code movement, but the body
  identifies a resource leak. The local regulator implementation
  confirms that moving the lookup changes how many consumer handles the
  driver acquires.

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/soc/codecs/wm8985.c`, with 25
  insertions and 10 deletions. The patch adds `wm8985_get_regulators()`
  and changes `wm8985_probe()`, `wm8985_spi_probe()`, and
  `wm8985_i2c_probe()`.
- **2.2 Record:** The first hunk moves supply-name initialization and
  the managed bulk lookup out of the component probe. That probe still
  enables the supplies, resets the codec, and disables the supplies on
  reset failure. The second and third hunks call the helper after SPI or
  I²C regmap initialization and return any lookup error before
  registering the component.
- **2.3 Record:** This is a consumer-reference leak. Each successful
  bulk get creates four consumers. The managed cleanup record stores a
  pointer to the driver's supply array. A subsequent get overwrites that
  same array, so even eventual bus teardown cannot recover the earlier
  handles through those records. [Managed bulk
  acquisition](/home/sasha/linux-cve/drivers/regulator/devres.c:248) ·
  [Array overwrite](/home/sasha/linux-cve/drivers/regulator/core.c:5330)
  · [Bulk release](/home/sasha/linux-cve/drivers/regulator/core.c:5530)
- **2.4 Record:** The fix is narrow. Supply names, consumer device,
  power sequencing, and reset handling are preserved. The material
  behavior change is probe ordering. A supply error, including
  `-EPROBE_DEFER`, now reaches the bus driver before component
  registration. On bus teardown, reverse devres order unregisters the
  component before releasing its supplies. [Component
  registration](/home/sasha/linux-cve/sound/soc/soc-devres.c:29) ·
  [Devres release order](/home/sasha/linux-
  cve/drivers/base/devres.c:540)

### Phase 3 — Git history

- **3.1 Record:** Blame points to `cbc23b7424643`, the codec-to-
  component conversion, for the current spelling. Following the line
  through that conversion identifies `a0b148b423247` as the origin. It
  switched to `devm_regulator_bulk_get()` and removed the explicit
  `regulator_bulk_free()` from codec removal and probe error cleanup.
  The change first shipped in v3.16 and is an ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target. I inspected the
  introducing commit directly. The subsequent `7eced3ec080d7` removed an
  unused pointer from the remove callback and did not restore the
  release.
- **3.3 Record:** The most recent local WM8985 change, `b4ef733e0886d`,
  fixes an ADC control bit. Recent file history also includes DAI and
  I²C changes. None supplies a prerequisite for moving regulator
  acquisition.
- **3.4 Record:** Chancel Liu is a recurring ASoC contributor. Local
  history includes `d091132889c13` in FSL SAI and `3158f585f4f25` in
  CS42xx8. The neighboring upstream commits address analogous lifetime
  issues in other codecs.
- **3.5 Record:** The helper is private to WM8985 and calls an API the
  local driver already uses. The individual patch applies and builds
  without any other series member.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID to v2, patch 15 of
  21. It found v1 on September 21 and v2 on September 23, 2026. Charles
  Keepax asked that the duplicate bus-probe error message move into the
  helper. V2 implements that request and received his `Reviewed-by`. No
  later revision, WM8985 objection, or stable nomination appeared in the
  retrieved discussion. [V1 feedback](https://lore.kernel.org/linux-
  sound/arEalD61KwxqRt1g@opensource.cirrus.com/) · [V2
  review](https://lore.kernel.org/linux-
  sound/arOUInKl4Nax1IGm@opensource.cirrus.com/)
- **4.2 Record:** `b4 dig -w` confirmed that ASoC maintainers Mark Brown
  and Liam Girdwood, reviewer Charles Keepax, `linux-sound`, `linux-
  kernel`, and the Cirrus patches list received the submission. Brown
  was the upstream committer. [Submission](https://patch.msgid.link/2026
  0923061305.4041197-16-chancel.liu@oss.nxp.com)
- **4.3 Record:** The author explicitly described this series as a code
  audit. Hardware testing on WM8962 had established the broader card-
  rebind lifetime problem with notifier and input-device resources. The
  author had no hardware test for this WM8985 regulator fix. No
  affected-user count was reported. [V2 cover
  letter](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) · [Earlier
  WM8962 report](https://lore.kernel.org/linux-
  sound/20260913101531.2787654-1-chancel.liu@oss.nxp.com/)
- **4.4 Record:** The adjacent patches address MAX98095 clocks and
  WM8955 regulators in their respective drivers. Patch 15 contains the
  complete WM8985 change. [Series cover
  letter](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/)
- **4.5 Record:** Targeted stable-archive searches found no matching
  discussion of this fix or a reason to withhold it. That finding is
  limited to the accessible archive and carries no weight in the
  verdict.

### Phase 5 — Code semantics

- **5.1 Record:** The four functions under review are the new regulator
  helper, the component probe, and the two bus probes.
- **5.2 Record:** The I²C and SPI cores dispatch their respective driver
  `.probe` callbacks. Those callbacks are the helper's only callers.
  ASoC invokes `wm8985_probe()` through the component driver's `.probe`
  callback during card binding. [I²C dispatch](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-base.c:592) · [SPI
  dispatch](/home/sasha/linux-cve/drivers/spi/spi.c:621) · [WM8985
  component driver](/home/sasha/linux-
  cve/sound/soc/codecs/wm8985.c:1107)
- **5.3 Record:** `devm_regulator_bulk_get()` obtains the consumers.
  `regulator_bulk_enable()` controls power using those handles. The
  component probe also calls `wm8985_reset()`, updates registers, and
  adds widgets. Disabling supplies on power-down or reset failure does
  not release consumer references. [Component probe](/home/sasha/linux-
  cve/sound/soc/codecs/wm8985.c:1027) · [Bias-off
  path](/home/sasha/linux-cve/sound/soc/codecs/wm8985.c:1003)
- **5.4 Record:** The bind path is `snd_soc_bind_card()` →
  `soc_probe_link_components()` → `soc_probe_component()` →
  `snd_soc_component_probe()` → `wm8985_probe()`. Card cleanup removes
  the component from the card and clears `component->card`, permitting
  another probe while the bus device persists. The machine driver's
  owner-writable sysfs bind/unbind controls provide an administrative
  route. [Bind path](/home/sasha/linux-cve/sound/soc/soc-core.c:2063) ·
  [Component removal](/home/sasha/linux-cve/sound/soc/soc-core.c:1425) ·
  [Sysfs permissions](/home/sasha/linux-cve/drivers/base/bus.c:235)
- **5.5 Record:** Local WM8993 already acquires bulk supplies from its
  I²C probe. Local WM8955 has the analogous component-probe lookup
  addressed separately by series patch 16. [WM8993](/home/sasha/linux-
  cve/sound/soc/codecs/wm8993.c:1655) · [WM8955](/home/sasha/linux-
  cve/sound/soc/codecs/wm8955.c:878)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile independently reports 7.3.6. The managed
  lookup remains inside the local component probe. [Local
  lookup](/home/sasha/linux-cve/sound/soc/codecs/wm8985.c:1038)
- **6.2 Record:** `git apply --check --verbose` passed. The two bus
  hunks applied with an 18-line offset from unrelated DAI-format code.
  No edits were required. I applied and built the patch in an isolated
  checkout of the same commit.
- **6.3 Record:** The path-limited history search and direct inspection
  found no equivalent fix. The local component driver has no remove
  callback that releases these consumers. [Component
  callbacks](/home/sasha/linux-cve/sound/soc/codecs/wm8985.c:1107)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in the requested impact classification.
  This change affects the Wolfson WM8985/WM8758 ASoC codec driver.
  [Driver Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:2699)
- **7.2 Record:** The codec subsystem is active. Its latest 20 local
  changes include power-down GPIO handling, runtime PM on unbind, clock
  fixes, and control corrections. WM8985 file history independently
  establishes the age of this particular defect.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected systems use `CONFIG_SND_SOC_WM8985`, a
  supported codec on I²C or SPI, and `CONFIG_REGULATOR`. The I²C table
  covers WM8985 and WM8758. The SPI probe selects WM8985. With regulator
  support disabled, the bulk-get stub returns success without allocating
  consumers. [Bus support](/home/sasha/linux-
  cve/sound/soc/codecs/wm8985.c:1134) · [Regulator
  stub](/home/sasha/linux-cve/include/linux/regulator/consumer.h:446)
- **8.2 Record:** The trigger is another card bind while the codec bus
  driver remains bound. Ordinary audio playback does not invoke the
  component probe. Field frequency and an unprivileged trigger are
  unverified.
- **8.3 Record:** **MEDIUM severity.** Each additional successful lookup
  loses the prior four handles and leaves regulator open counts
  elevated. The regulator core allocates a consumer and increments
  `open_count` on get, then frees it and decrements the count on put. A
  crash, audio outage, or memory exhaustion on this codec was not
  established. [Consumer allocation](/home/sasha/linux-
  cve/drivers/regulator/core.c:2042) · [Open count
  increment](/home/sasha/linux-cve/drivers/regulator/core.c:2520) ·
  [Release](/home/sasha/linux-cve/drivers/regulator/core.c:2657)
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  prevents cumulative loss on affected machines. Its principal
  compatibility consideration is earlier supply lookup. Both transports
  passed a test that checked successful handle reuse and propagation of
  deferred probe before component registration.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes the demonstrable
  leak in this checkout, a private single-driver fix, review by a
  Wolfson codec contributor, clean application, compilation, and focused
  callback testing. The counterweights are the narrower rebind trigger,
  earlier supply lookup, and lack of a physical codec test. Field
  incidence remains unknown.
- **9.2 Record:** The six requested stable criteria are assessed below.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Ownership and teardown order
verified in source. Patched object built and callback tests passed with
mocked services. Hardware coverage remains unverified. |
| Fixes a real bug | PASS | Rebinding overwrites four outstanding
consumer handles. |
| Important issue | PASS | Repeatable, cumulative kernel resource loss
on a supported driver lifecycle path. |
| Small and contained | PASS | One driver, +25/−10, 67 lines in the
standard diff including context and headers. |
| No new feature or API | PASS | One private helper using the existing
regulator API. |
| Applies to this tree | PASS | Exact upstream patch applied to v7.3.6
and compiled. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  resource-leak fix.
- **9.4 Record:** The verified lifetime defect and low-risk correction
  justify backporting to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit with a subject- and path-limited `git log`.
Read the full message and trailers with `git show`. |
| 2 | Read all three diff hunks, checked `--numstat`, counted the
standard diff, and inspected regulator allocation, overwrite, release,
and devres ordering. |
| 3 | Blamed the component and bus probes, followed blame through the
component conversion, used path-limited history and pickaxe searches,
and inspected the introducing diff. `git merge-base --is-ancestor`
confirmed the introduction is in local `HEAD` and v3.16-rc1, and absent
from v3.15. Checked the author's subsystem history and the neighboring
upstream commits. |
| 4 | `b4 dig -c`, `-a`, `-w`, and `-m` found the exact submission,
revisions, recipients, and discussion. Read the v1 and v2 mailboxes and
the earlier WM8962 report. Direct browser fetches failed and direct
archive queries returned HTTP 403. The `b4` archive backend retrieved
the threads and returned no match for the targeted stable queries. |
| 5 | Semcode was unavailable. Used source searches to trace both bus
dispatchers, component allocation and dispatch, card registration and
teardown, regulator get/put, sysfs permissions, and sibling drivers. The
inspected lifecycle and driver files matched `HEAD`. |
| 6 | Checked `git describe`, the Makefile, the local file history, the
diff from the upstream parent, and `git apply --check`. Applied the
patch to a temporary checkout at the verified SHA. `git diff --check`
passed. |
| 7 | Read the local Kconfig and `MAINTAINERS` entries and inspected the
20 most recent codec-subsystem commits. |
| 8 | Built `wm8985.o` with WM8985 as a module and I²C, SPI master, and
regulators enabled. An initial sparse build lacked a SELinux host-tool
header. The build passed after including that source directory. `nm`
confirmed both bus probes and the real regulator API references. A
temporary harness using the patched callback bodies passed supply-name,
single-acquisition, repeated component-probe, reset-error cleanup, and
deferred-probe checks on both transports. |
| 9 | Compared the evidence with the local stable rules. Physical
WM8985/WM8758 behavior, field frequency, and an unprivileged trigger
remain unverified and were excluded from the decision. |

**YES**

 sound/soc/codecs/wm8985.c | 35 +++++++++++++++++++++++++----------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/wm8985.c b/sound/soc/codecs/wm8985.c
index f400f528321db..4d628e03418aa 100644
--- a/sound/soc/codecs/wm8985.c
+++ b/sound/soc/codecs/wm8985.c
@@ -1024,23 +1024,30 @@ static int wm8985_set_bias_level(struct snd_soc_component *component,
 	return 0;
 }
 
-static int wm8985_probe(struct snd_soc_component *component)
+static int wm8985_get_regulators(struct device *dev,
+				 struct wm8985_priv *wm8985)
 {
 	size_t i;
-	struct wm8985_priv *wm8985;
 	int ret;
 
-	wm8985 = snd_soc_component_get_drvdata(component);
-
 	for (i = 0; i < ARRAY_SIZE(wm8985->supplies); i++)
 		wm8985->supplies[i].supply = wm8985_supply_names[i];
 
-	ret = devm_regulator_bulk_get(component->dev, ARRAY_SIZE(wm8985->supplies),
-				 wm8985->supplies);
-	if (ret) {
-		dev_err(component->dev, "Failed to request supplies: %d\n", ret);
-		return ret;
-	}
+	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(wm8985->supplies),
+				      wm8985->supplies);
+	if (ret)
+		dev_err(dev, "Failed to request supplies: %d\n", ret);
+
+	return ret;
+}
+
+static int wm8985_probe(struct snd_soc_component *component)
+{
+	size_t i;
+	struct wm8985_priv *wm8985;
+	int ret;
+
+	wm8985 = snd_soc_component_get_drvdata(component);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(wm8985->supplies),
 				    wm8985->supplies);
@@ -1153,6 +1160,10 @@ static int wm8985_spi_probe(struct spi_device *spi)
 		return ret;
 	}
 
+	ret = wm8985_get_regulators(&spi->dev, wm8985);
+	if (ret)
+		return ret;
+
 	ret = devm_snd_soc_register_component(&spi->dev,
 				     &soc_component_dev_wm8985, &wm8985_dai, 1);
 	return ret;
@@ -1189,6 +1200,10 @@ static int wm8985_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	ret = wm8985_get_regulators(&i2c->dev, wm8985);
+	if (ret)
+		return ret;
+
 	ret = devm_snd_soc_register_component(&i2c->dev,
 				     &soc_component_dev_wm8985, &wm8985_dai, 1);
 	return ret;
-- 
2.53.0

