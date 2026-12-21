Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874334;
	b=QlTTpJ73cBdQyhlhheuhxszoGlYt3nSuEXNWpP1LyjUeVkIjKjFsSUttfn4CnkVVZ8JV
	 RFy33jC1PVCQdBak4iySrmPJd2yD96r36+V3ZkgeB8jFEa56fY5xKJNHTZMT7TR8jo8mB
	 7ZJtI+adaMbborPnMF0fYyTnixWLcYcbvTijOxpk9aHluJh1bZnH1DjW866t+W8nJe6xn
	 wI5NDz9AxRvr3wh1kf/P/6d13h1xhFDxIyzuVSNF5cpwq9yMO2oCu0SkFpZ+9ajo74DzM
	 ykyzOTukX0UIgpZAFogzY6sCbLco97sR2PNtGsCmQhlTm0/3irZn75vTdDLFpyVKYVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=681pM895WQwf13WlcxDz8uLs/gOeXELMVz1TXC3QCWY=;
	b=40FuZXIJjFZ7o8CK28iuAL5ByGPaaryZPlhqcnMinm7twZNC+SthfOY2dTB0sJnVQT0i
	 VvK6x+r7DPzGSsnxsIzzT5MO26IMgnz89gI35ecgFcliRmxdI6OKj7/Z/UpEATp8KIY9r
	 2AK9D0BpjBFSTDQ/r6AaI1C6yrIa6aGe1hTdkB2yCm4hh4XlJCh9p0AYSpoj8FoGsW9Uy
	 DkgwWWlyS7iiiO3uTdRmr6lTvuZ9o6AEs/27/tnxc/5wMOOeFDD5/ftmRqySu1Pi/0KYK
	 eRI2Mp8YctMNZ2ONlhZGDx1KwzpSVkkSdJcw0uCfMEQXhBbanLf29smJ14lAXs8Iu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7DmgPGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7042606A675;
	Mon, 21 Dec 2026 17:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7DmgPGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469A91F00AC4;
	Mon, 21 Dec 2026 17:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874334;
	bh=681pM895WQwf13WlcxDz8uLs/gOeXELMVz1TXC3QCWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E7DmgPGnShBcTewrGi6DQW1BJLyuTuV5vKAKuKWTxFAMccBAVCtc0gEqFhKw6dYNy
	 MVCD0KTZq4oQrBeMuNbEyIn2PPVoSDMWRLNjciLJGzQfYL1a90rOY8c0940tm4ZkIw
	 5eVcF5xaaLXw00MWE6LbiGGN2zx7wm/icXKoFaQAA+SNxOfaA6bTt7QfzDORHq7YFn
	 JD5YKUoeVzJ0naxJUDWDdWZk6iXB97IsT3fXpjwNzCEjSfiCbWnCqoemHXrrgSwoue
	 Z8Z7kxVP182ZYPsCM93h7mLN9ATIq6ujgF8fodsiiCwmRMfvqk/dWsEZDYu/xsCsCQ
	 McA0LJHSvrSsw==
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
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: tlv320aic31xx: Register regulator notifier from the I2C probe
Date: Mon, 21 Dec 2026 11:58:40 -0500
Message-ID: <20261221171316.1184659-605-sashal@kernel.org>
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

[ Upstream commit 10e2ccaae4971fa1812b40d37d7d6ed3fcfb9102 ]

aic31xx registers its regulator disable notifiers from the ASoC
component probe, but the associated devres cleanup is tied to the
underlying I2C device.

The notifiers are only mishandled when the sound card is unregistered
and re-registered while the I2C device stays bound. On that path the
component probe runs again and re-registers the same notifier_block on
the still-registered regulator notifier chain and corrupts the chain.

Move the notifier registration to aic31xx_i2c_probe() so it runs once
per I2C device bind, right after the supplies are requested there.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260913101531.2787654-4-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `10e2ccaae497` to the checked-out Linux v7.3.6 tree.** When
the sound card rebinds while its I2C codec stays bound, the driver tries
to register the same regulator notifier twice. On this tree, the
notifier core warns and returns `-EEXIST` before modifying the chain.
ASoC propagates that error and the sound card fails to register. This
loss of audio is sufficient grounds for the backport. [Notifier
duplicate check](/home/sasha/linux-cve/kernel/notifier.c:17) · [Card
bind error path](/home/sasha/linux-cve/sound/soc/soc-core.c:2063)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: tlv320aic31xx`. Verb `Register`. The
intent is to register regulator disable notifiers once per I2C bind. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>`, `Link:
https://patch.msgid.link/20260913101531.2787654-4-
chancel.liu@oss.nxp.com`, and `Signed-off-by: Mark Brown
<broonie@kernel.org>` are the complete trailers. There are no reporter,
tester, reviewer, acknowledgement, `Fixes`, or stable Cc trailers. |
| 1.3 Body | The author identifies a mismatch between component-probe
registration and I2C-device cleanup. The message claims chain corruption
on card rebind. It gives no affected version or codec-specific trace.
The local code establishes the warning and failed card bind. |
| 1.4 Hidden fix | This is a lifecycle fix. Moving the loop changes how
often the driver registers a persistent notifier block. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/tlv320aic31xx.c`, with 14
insertions and 16 deletions across two functions. |
| 2.2 Hunks | `aic31xx_codec_probe()` loses the notifier loop and its
loop index. It still sets up the regcache, controls, widgets, and output
voltage. `aic31xx_i2c_probe()` gains the loop immediately after
successful supply acquisition. A registration error is logged against
the I2C device and returned before the component is published. |
| 2.3 Mechanism | Each of the six notifier blocks lives in the I2C
driver's private data. Managed registration attaches cleanup to the
regulator consumer device, which is the I2C device. Card teardown clears
the component's card association while those registrations remain live.
|
| 2.4 Quality and risk | The callback uses the private data, optional
reset GPIO, regmap, and device, all initialized before the new
registration point. It can handle a disable event before component
probe. Reverse devres release order removes successful registrations
before releasing the supplies, including on partial I2C probe failure.
[Callback](/home/sasha/linux-cve/sound/soc/codecs/tlv320aic31xx.c:1199)
· [Managed registration](/home/sasha/linux-
cve/drivers/regulator/devres.c:646) · [Devres release
order](/home/sasha/linux-cve/drivers/base/devres.c:540) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `e00447fafbf7` introduced the loop in v3.15 and
paired it with explicit codec removal. **`0bb423f2eaaf` introduced the
mismatch in v5.1** by switching to managed registration and deleting the
component remove callback. Both commits are ancestors of local `HEAD`. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. The diff of
`0bb423f2eaaf` independently establishes where the lifetime changed. |
| 3.3 File history | Recent local changes include firmware cleanup
(`e420e87ddc9a`), I2C ID initializers (`910714d4e79b`), and DAPM updates
(`1ddafb83a431`). The registration loop remains in component probe. |
| 3.4 Author | Chancel Liu has prior ASoC work in `fsl-asoc-card`,
`fsl_sai`, and codec drivers. The local `MAINTAINERS` lists signatory
Mark Brown and Liam Girdwood for ASoC. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 Dependencies | The change reuses the existing notifier API,
callback, private data, supply array, and I2C probe. The other five
series commits touch different codec files. This patch stands alone. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
patch 3/6. `b4 dig -a` found v1 only. Mark Brown acknowledged applying
the series upstream. The retrieved thread contains no objection, change
request, or stable nomination for patch 3. [Original patch](https://patc
h.msgid.link/20260913101531.2787654-4-chancel.liu@oss.nxp.com) ·
[Maintainer reply](https://lore.kernel.org/all/178939428864.1239410.2921
15422550832572.b4-ty@b4/) |
| 4.2 Review | `b4 dig -w` confirmed both ASoC maintainers, `linux-
sound`, and `linux-kernel` were included. Charles Keepax reviewed
patches 1, 2, 5, and 6. His replies do not cover patch 3. |
| 4.3 Bug report and testing | The commit link leads to the submission.
The cover letter reports a duplicate-notifier warning and identifies
**WM8962** as the codec tested. I found no TLV320AIC31xx hardware test,
separate user report, or affected-user count in the thread. [Author’s
cover letter](https://lists.openwall.net/linux-kernel/2026/09/13/380) |
| 4.4 Series context | WM8962, WM8995, and TLV320AIC3x had related
notifier fixes. CS42L52 and CS42L56 had beep-device lifetime fixes. None
supplies code required by this patch. |
| 4.5 Stable discussion | An exact-subject stable archive query returned
“No results found”. A broader codec/notifier query returned 33 messages
and yielded no discussion specific to this fix. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The two modified functions are `aic31xx_codec_probe()`
and `aic31xx_i2c_probe()`. `aic31xx_regulator_event()` is the existing
callback whose timing changes. |
| 5.2 Callers | The I2C core dispatches the bus probe through
`i2c_driver.probe`. ASoC dispatches the codec probe through
`snd_soc_component_probe()` during card binding. These are driver and
card lifecycle paths. [I2C dispatch](/home/sasha/linux-
cve/drivers/i2c/i2c-core-base.c:593) · [ASoC
dispatch](/home/sasha/linux-cve/sound/soc/soc-component.c:328) |
| 5.3 Callees | `devm_regulator_register_notifier()` calls
`regulator_register_notifier()`, which uses the blocking notifier chain.
An identical block produces `WARN` and `-EEXIST` before either link
assignment. The codec probe returns that error. [Regulator
core](/home/sasha/linux-cve/drivers/regulator/core.c:5279) · [Notifier
insertion](/home/sasha/linux-cve/kernel/notifier.c:17) |
| 5.4 Reachability | The local FSL machine driver supports `fsl,imx-
audio-tlv320aic31xx` and registers its card against the platform device.
Card teardown clears `component->card`. Rebinding reaches
`snd_soc_bind_card()` → `soc_probe_link_components()` →
`soc_probe_component()` → codec probe. A duplicate-registration error
takes the cleanup path before `snd_card_register()`. [Machine
driver](/home/sasha/linux-cve/sound/soc/fsl/fsl-asoc-card.c:1374) ·
[Component teardown](/home/sasha/linux-cve/sound/soc/soc-core.c:1425) ·
[ALSA registration](/home/sasha/linux-cve/sound/soc/soc-core.c:2172) |
| 5.5 Siblings | Local WM8962, WM8995, and TLV320AIC3x sources also
register managed regulator notifiers in component probe. The series
addresses those drivers separately. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and presence | `git describe HEAD` reports **v7.3.6**,
commit `1a0388846138`. Its codec probe still contains the affected loop.
[Local driver](/home/sasha/linux-
cve/sound/soc/codecs/tlv320aic31xx.c:1375) |
| 6.2 Application and build | The local driver blob exactly matches the
candidate’s preimage, `43bcbc5449e1`. `git apply --check` passed. The
patched codec object compiled in an isolated v7.3.6 build with ASoC,
I2C, this codec, and real regulator support enabled. No backport
adjustment is needed. |
| 6.3 Equivalent fixes | The notifier core already guards against
duplicate insertion. The driver still propagates `-EEXIST`, and local
file history and source show no equivalent fix for card registration. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, specific to the TI codec driver. The
failure affects the sound card using that codec. |
| 7.2 Activity | The latest 20 local `sound/soc/codecs/` commits include
power-management, GPIO, and control fixes. The subsystem is active,
while blame dates this particular mismatch to 2019. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using this codec with
`CONFIG_SND_SOC_TLV320AIC31XX` and `CONFIG_REGULATOR`. With regulator
support disabled, the registration stub returns success. The checkout’s
existing `.config` disables ASoC and regulators, so the compile check
used a separate enabled configuration. [Codec
Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:2335) ·
[Regulator stub](/home/sasha/linux-
cve/include/linux/regulator/consumer.h:608) |
| 8.2 Trigger | A subsequent card bind while the codec’s I2C binding
persists. This requires no timing race. The driver-core bind controls
are owner-write-only (`0200`). I verified an administrative path. An
unprivileged trigger and field frequency are unverified. [Driver bind
controls](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 8.3 Severity | **High for availability of the affected card.** The
warning is followed by failed card instantiation, leaving the card
unavailable after rebind. The local duplicate check prevents the chain
corruption claimed in the message. |
| 8.4 Trade-off | **High benefit on affected rebinds, low regression
risk.** The main behavior change is earlier callback availability and
earlier reporting of registration failures. Source inspection and a
mocked probe test verified the callback’s prerequisites at that point. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is a verified card-
registration failure, an identifiable introducing commit in local
ancestry, an exact preimage match, and a small fix that aligns
registration with cleanup. The limits are the hardware-specific trigger
and the absence of a direct TLV320AIC31xx hardware test. Field frequency
remains unknown.

**9.2 Record:** Stable rules assessment follows the checkout’s [stable
kernel rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Callback dependencies and
teardown order checked. Patched object compiled. Mocked probe tests
passed. Hardware testing reported for the related WM8962 case only. |
| Real user-visible bug | PASS | The propagated `-EEXIST` prevents ALSA
card registration. |
| Important issue | PASS | The affected sound card loses functionality
after rebind. |
| Small and contained | PASS | One driver, two functions, +14/−16 lines.
|
| No new feature or API | PASS | Moves existing registration using the
same callback and API. |
| Applies to this tree | PASS | Identical preimage, clean apply check,
successful object build. |

**9.3 Record:** No exception category is needed. This qualifies as a
functional driver fix.

**9.4 Record:** Backport the upstream change as written to v7.3.6.

### Verification

- **Phase 1.** Matched the supplied subject on `origin/master` and
  `v7.4-rc1` with path-limited history. Read the full commit, author,
  committer, and trailers with `git show`.
- **Phase 2.** Checked `git show --numstat --patch`, both complete probe
  bodies, the disable callback, regulator devres ownership, and reverse
  cleanup order.
- **Phase 3.** Blamed both modified regions, inspected the original
  driver and managed-registration conversion, and checked release
  boundaries and local ancestry with `git merge-base --is-ancestor`.
  Inspected path-limited file, author, function, and series history.
- **Phase 4.** Ran `b4 dig -c`, `-a`, and `-w`. The web reader could not
  open lore directly, so I retrieved and read the 12-message thread
  mbox. Initial stable archive requests returned HTTP 403. A subsequent
  archive query succeeded, and the exact-subject search returned an
  explicit empty result.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection verified I2C dispatch, card bind and teardown,
  callback dependencies, notifier duplicate detection, error
  propagation, and sibling patterns.
- **Phase 6.** Checked the release and `HEAD`, compared driver blobs,
  ran the apply check, and built `tlv320aic31xx.o`. `nm` confirmed
  references to real regulator functions. Disassembly placed notifier
  registration in the I2C probe after supply acquisition and before
  component publication.
- **Phase 7.** Checked the ASoC `MAINTAINERS` entry and the latest 20
  codec-subsystem commits.
- **Phase 8.** Checked Kconfig, the disabled-regulator stub, machine-
  driver support, and bind permissions. A temporary harness exercised
  the patched probe and callback bodies with mocked services. One I2C
  probe followed by two component probes registered each of six supplies
  exactly once. All six early disable callbacks marked the cache dirty
  and asserted the mock reset. A simulated third registration failure
  propagated `-ENOMEM` before component publication.
- **Phase 9.** Compared the results with the local stable rules. Direct
  TLV320AIC31xx hardware behavior, field frequency, and the number of
  affected users remain unverified. The decision rests on the local code
  path and the verified loss of card registration.

**YES**

 sound/soc/codecs/tlv320aic31xx.c | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/sound/soc/codecs/tlv320aic31xx.c b/sound/soc/codecs/tlv320aic31xx.c
index 43bcbc5449e1a..b0df6e6435e7c 100644
--- a/sound/soc/codecs/tlv320aic31xx.c
+++ b/sound/soc/codecs/tlv320aic31xx.c
@@ -1366,27 +1366,12 @@ static int aic31xx_set_jack(struct snd_soc_component *component,
 static int aic31xx_codec_probe(struct snd_soc_component *component)
 {
 	struct aic31xx_priv *aic31xx = snd_soc_component_get_drvdata(component);
-	int i, ret;
+	int ret;
 
 	dev_dbg(aic31xx->dev, "## %s\n", __func__);
 
 	aic31xx->component = component;
 
-	for (i = 0; i < ARRAY_SIZE(aic31xx->supplies); i++) {
-		aic31xx->disable_nb[i].nb.notifier_call =
-			aic31xx_regulator_event;
-		aic31xx->disable_nb[i].aic31xx = aic31xx;
-		ret = devm_regulator_register_notifier(
-						aic31xx->supplies[i].consumer,
-						&aic31xx->disable_nb[i].nb);
-		if (ret) {
-			dev_err(component->dev,
-				"Failed to request regulator notifier: %d\n",
-				ret);
-			return ret;
-		}
-	}
-
 	regcache_cache_only(aic31xx->regmap, true);
 	regcache_mark_dirty(aic31xx->regmap);
 
@@ -1791,6 +1776,19 @@ static int aic31xx_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return dev_err_probe(aic31xx->dev, ret, "Failed to request supplies\n");
 
+	for (i = 0; i < ARRAY_SIZE(aic31xx->supplies); i++) {
+		aic31xx->disable_nb[i].nb.notifier_call = aic31xx_regulator_event;
+		aic31xx->disable_nb[i].aic31xx = aic31xx;
+		ret = devm_regulator_register_notifier(aic31xx->supplies[i].consumer,
+						       &aic31xx->disable_nb[i].nb);
+		if (ret) {
+			dev_err(aic31xx->dev,
+				"Failed to request regulator notifier: %d\n",
+				ret);
+			return ret;
+		}
+	}
+
 	aic31xx_configure_ocmv(aic31xx);
 
 	if (aic31xx->irq > 0) {
-- 
2.53.0

