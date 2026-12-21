Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874421;
	b=ukZ03U5ove/4f3iUfP1wBmwLbCAuoz6CRoVbNmhFwywH4pjxdx1cDxjd6cS6l45codPZ
	 9NX7n0vrQLPzhXKrWOiRBisGuvo58mhxggah+FUlogWcgRWfVOQrRlnNl7hX4ZYerFvyC
	 T9BzKnj7rF/Wb+dYfgSOBHAxwIrKyRYtBkhPNWPvy9RXMbaxtPDHIlqiIz1cKlzknEy2K
	 67i0u38qHji0YtQbEU5sOeoDJL5vLLOzi14wbqXFOQBDqjcC0HuAAdcJ7LavJOtStf9ay
	 G1+UVnyUMIfvqajYkaokcaoXBHCRYFXW2EWcLsN7IMtKhBkOUWP2kArJ7+2BPUM0bbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mf7em6ZJejQtzfIv0Aan8uTVwJ8T/iMKmKpYAMfxRCk=;
	b=p87sq+TcNoWMDgWDX1M08nBWhhW1W6u0OgzG02LkrBt0XrtIzW+F35JOVemfJn9HgiPd
	 4rHvhiGhi9kRfQUfdkJ06BeHTsxlaiZ2DIiTWmKsMk9qehp8JzkOjC0PPmTc09d/43zkt
	 JhaQGFL/wMYGFOPNoDz/2PPgjm+c7VquJA3L7OZ2esygnqvte6ke5STp+mCHc6KPyn0XS
	 9pL7PVKF+0bLxgE9bV1aObvI5dif4zmO566pSUdxHC3t3EXhaix0THARp0lPGoFF6DZfd
	 9sK1bttUkZ7uExX1fSPsj/VOoftPjIBL01wrzBFCXKbigRA1NofXD8X5pKrkM9Qu07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JLO5Vhac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887F5607C8B8;
	Mon, 21 Dec 2026 17:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JLO5Vhac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7C31F000DA;
	Mon, 21 Dec 2026 17:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874421;
	bh=mf7em6ZJejQtzfIv0Aan8uTVwJ8T/iMKmKpYAMfxRCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JLO5VhacVLAVBX5BtPKiTXD9ZYoCwyBnsBpaX0EwfsUfGOwCTtBkB8ps4ri13uAxU
	 3jL5FEyspRjM8nTrjTmI8xWtN70FGrQHYQf7hPdOvV/EfH96OFrwZbw4hkcoS4LzNe
	 rFa9xkq3mwnCjTNGG7S3qvScrlfQWF/VKL+ycUmYvCdiF9Kpe8LqSBoLG0dnNciDKy
	 iI10SKsWtdfTFzWCI3KUINgcfGooqfm6VYtjLJXsqFJLVmVaiOl1IPAp3Aypy31aRf
	 MUfcPZL2C6lgDJjRMgCmh5JqFUoFFh3CMBPOC+8bpfftMPeuxhywj578T7qk7nlSgS
	 1sYQheNgz6SVQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	patches@opensource.cirrus.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: wm8995: Register regulator notifiers from the bus probe
Date: Mon, 21 Dec 2026 11:59:27 -0500
Message-ID: <20261221171316.1184659-652-sashal@kernel.org>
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

[ Upstream commit 644914663c9f9820310d0384f61c42a836d3ed3a ]

wm8995 requests its regulator supplies and registers the regulator
disable notifiers from the ASoC component probe, but the associated
devres cleanup is tied to the underlying I2C/SPI device.

These resources are only mishandled when the sound card is unregistered
and re-registered while the bus device stays bound. On that path the
component probe runs again and re-registers the same notifier_block on
the still-registered regulator notifier chain and corrupts the chain.

Move the supply request and notifier registration into a helper,
wm8995_hw_init(), and call it from wm8995_i2c_probe() and
wm8995_spi_probe() so they run once per bus device bind. The regulator
enable and the register accesses that need the component stay in
wm8995_probe().

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260913101531.2787654-3-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `644914663c9f` to the checked-out **v7.3.6** tree. Rebinding a
sound card while its WM8995 bus device stays bound makes the current
driver acquire eight regulator consumers again and attempt to register
the same eight notifier blocks. The local notifier core detects each
duplicate and returns `-EEXIST` before modifying the chain. The warning
and the leaked regulator consumers are sufficient grounds for
backporting. [WM8995 probe](/home/sasha/linux-
cve/sound/soc/codecs/wm8995.c:1996) · [Notifier duplicate
check](/home/sasha/linux-cve/kernel/notifier.c:17) · [Regulator bulk
acquisition](/home/sasha/linux-cve/drivers/regulator/core.c:5330)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: wm8995`. Action verb `Register`. The
intent is to register regulator notifiers once per bus-device bind. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>`, `Link:
https://patch.msgid.link/20260913101531.2787654-3-
chancel.liu@oss.nxp.com`, `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete commit trailers. |
| 1.3 Body | The author identifies a lifetime mismatch between the
repeatable component probe and bus-device cleanup. The message claims
notifier-chain corruption on card rebind. It gives no affected version
or WM8995 crash trace. The local duplicate check establishes a warning
and rejected registration. |
| 1.4 Hidden fix | The subject describes moving registration. The
functional fix is to give regulator acquisition, notifier registration,
and their cleanup the same lifetime. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/wm8995.c`, **27 additions
and 14 deletions**. The patch adds the private helper `wm8995_hw_init()`
and changes `wm8995_probe()`, `wm8995_spi_probe()`, and
`wm8995_i2c_probe()`. |
| 2.2 Hunk behavior | The first hunk moves supply naming and acquisition
into the helper. The second moves notifier registration there, returns
the first registration error, and leaves supply enable, ID read, reset,
and register programming in component probe. The third and fourth call
the helper from SPI and I²C respectively, after regmap creation and
before component registration. |
| 2.3 Mechanism | On a second probe, `_regulator_bulk_get()` overwrites
the reusable consumer array with fresh handles. Each managed bulk-
cleanup record points to that **same array**. At teardown,
`regulator_bulk_free()` releases and clears the current entries, so the
earlier handles escape bulk cleanup. Separately, the notifier core warns
on the duplicate blocks, and the old driver logs the errors and
continues. [Managed bulk cleanup](/home/sasha/linux-
cve/drivers/regulator/devres.c:241) · [Bulk release](/home/sasha/linux-
cve/drivers/regulator/core.c:5530) |
| 2.4 Quality and risk | The move is safe for callbacks that arrive
before component probe. Each disable callback uses the already-created
regmap. Managed cleanup runs in reverse acquisition order. The material
behavior change is that a notifier registration error now fails bus
probe, preventing the codec from binding with incomplete notification
coverage. [Callback](/home/sasha/linux-
cve/sound/soc/codecs/wm8995.c:394) · [Devres release
order](/home/sasha/linux-cve/drivers/base/devres.c:540) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `0bb423f2eaaf` introduced this lifetime mismatch. It
converted WM8995 to managed supply and notifier APIs and removed the
matching component-remove cleanup. It is an ancestor of local `HEAD` and
first appeared in the v5.1 release cycle. |
| 3.2 Fixes target | No `Fixes:` trailer. Inspection of the blame-
identified commit confirmed both sides of the change. The earlier
`5992c58781a3` had explicitly added notifier unregister and bulk free to
WM8995 removal. |
| 3.3 Related history | The subsequent local file history includes
regcache, DAPM, and bus-API changes. The acquisition and registration
identified by blame are still in component probe. The candidate was
submitted as patch 2 of 6. |
| 3.4 Author | Chancel Liu has multiple earlier ASoC commits, including
FSL card and SAI fixes, and authored the sibling WM8962 fix. Local
`MAINTAINERS` lists Liam Girdwood and Mark Brown for ASoC. Brown signed
off this commit. [ASoC maintainers](/home/sasha/linux-
cve/MAINTAINERS:25662) |
| 3.5 Prerequisites | The helper is private, both bus probes exist
locally, and all called APIs are present. The sibling patches change
other codec drivers. The WM8995 patch applies and compiles
independently. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID.
Its revision search found v1 only. Charles Keepax replied directly to
patch 2 with `Reviewed-by`. The retrieved thread contains no objection
or requested revision for WM8995. [Original submission](https://patch.ms
gid.link/20260913101531.2787654-3-chancel.liu@oss.nxp.com) · [Keepax
review](https://lore.kernel.org/linux-
sound/aqftXSqnbrdM2lFE@opensource.cirrus.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed Girdwood, Brown, Keepax, the
Cirrus patches list, `linux-sound`, and `linux-kernel` among the
recipients. Brown acknowledged application of the series. [Maintainer
reply](https://lore.kernel.org/linux-
sound/178939428864.1239410.292115422550832572.b4-ty@b4/) |
| 4.3 Bug report | The author verified the rebind problem on **WM8962**
and identified WM8995 by the same code pattern. The thread documents a
duplicate-notifier warning. It gives no WM8995 hardware test, crash
report, or affected-user count. [Series cover letter](https://patch.msgi
d.link/20260913101531.2787654-1-chancel.liu@oss.nxp.com) |
| 4.4 Series | The five siblings address WM8962, TLV320AIC31xx,
TLV320AIC3x, CS42L52, and CS42L56. None supplies code needed by WM8995.
[Series cover letter](https://patch.msgid.link/20260913101531.2787654-1-
chancel.liu@oss.nxp.com) |
| 4.5 Stable discussion | The retrieved 12-message thread contains no
stable nomination or stable-specific objection. Targeted stable-list
searches yielded no matching discussion. Direct archive access returned
HTTP 403, so a broader absence is unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `wm8995_hw_init()`, `wm8995_probe()`,
`wm8995_i2c_probe()`, and `wm8995_spi_probe()`. |
| 5.2 Callers | The I²C and SPI cores invoke the respective bus-driver
probe callbacks. In the patched driver, each calls `wm8995_hw_init()`.
ASoC invokes `wm8995_probe()` through `soc_component_dev_wm8995.probe`
during card binding. [Driver callbacks](/home/sasha/linux-
cve/sound/soc/codecs/wm8995.c:2175) · [ASoC probe
dispatch](/home/sasha/linux-cve/sound/soc/soc-component.c:328) |
| 5.3 Callees | The helper calls `devm_regulator_bulk_get()` and
`devm_regulator_register_notifier()`. Component probe still calls
`regulator_bulk_enable()` and performs codec register I/O. Failed bus
probe invokes driver-core managed cleanup for resources already
acquired. [Notifier ownership](/home/sasha/linux-
cve/drivers/regulator/devres.c:646) · [Driver-core
cleanup](/home/sasha/linux-cve/drivers/base/dd.c:765) |
| 5.4 Reachability | Card unregistration reaches
`soc_remove_component()`, which clears `component->card`. A later card
bind reaches `soc_probe_link_components()` → `soc_probe_component()` →
`snd_soc_component_probe()` → `wm8995_probe()`. This path can run while
the codec bus device remains bound. [Component removal and
probe](/home/sasha/linux-cve/sound/soc/soc-core.c:1425) · [Card
bind](/home/sasha/linux-cve/sound/soc/soc-core.c:2063) |
| 5.5 Similar patterns | Local WM8962 and both TLV320 drivers also
register managed regulator notifiers from component probe. WM8996
provides a local example of acquiring supplies and registering notifiers
in I²C probe. [WM8962](/home/sasha/linux-
cve/sound/soc/codecs/wm8962.c:3546) · [WM8996](/home/sasha/linux-
cve/sound/soc/codecs/wm8996.c:2786) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile independently reports `7.3.6`. The affected
calls are present in local `wm8995_probe()`. [Kernel
version](/home/sasha/linux-cve/Makefile:2) · [Affected
calls](/home/sasha/linux-cve/sound/soc/codecs/wm8995.c:2008) |
| 6.2 Backport difficulty | **Clean apply.** Local `HEAD` and the
candidate parent have the identical WM8995 file blob, `799989a5bf0f2`.
`git apply --check --verbose` passed. No adjustment is needed. |
| 6.3 Equivalent fix | File history and direct inspection found no
equivalent local repair. Both local bus probes still go directly from
regmap setup to component registration. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, confined to the WM8995 ASoC codec.
The patch changes one codec driver and exposes no new interface. |
| 7.2 Activity | The last 20 local codec-subsystem commits include
active probe, power-management, clock, and control fixes. The last local
WM8995 change was a May 2026 I²C ID initializer update. The affected
regulator code dates to the 2019 conversion. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | WM8995 systems using I²C or SPI and the regulator
framework. With `CONFIG_REGULATOR` disabled, the relevant acquisition
and registration APIs are stubs. The checkout’s current `.config`
disables ASoC and regulators. The verdict covers supported
configurations of this source tree. [Codec
configuration](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:2723) ·
[Regulator stubs](/home/sasha/linux-
cve/include/linux/regulator/consumer.h:446) |
| 8.2 Trigger | The card is removed and bound again while the codec bus
driver stays attached. Timing or concurrent execution is unnecessary.
Driver bind/unbind attributes are owner-write-only (`0200`). An
unprivileged trigger and the frequency in deployed systems are
unverified. [Driver bind attributes](/home/sasha/linux-
cve/drivers/base/bus.c:235) |
| 8.3 Severity | **MEDIUM** for a repeatable kernel warning and leaked
regulator consumers on an affected rebind. On systems configured with
`panic_on_warn=1`, the warning can panic the kernel. The ordinary same-
chain duplicate returns before the list insertion. [Duplicate
handling](/home/sasha/linux-cve/kernel/notifier.c:21) · [Warning-to-
panic policy](/home/sasha/linux-cve/kernel/panic.c:528) |
| 8.4 Trade-off | **Meaningful benefit, low regression risk.** The patch
prevents both repeated acquisitions and duplicate registrations. The
risk is concentrated at bus probe, where supply availability is checked
earlier and notifier failure now stops binding. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the local warning, the
independently traced handle leak, correct resource ownership after the
change, a direct reviewer endorsement, and an exact preimage match. The
limitations are the narrow trigger, stricter probe failure behavior, and
lack of a WM8995 hardware run. Neither chain corruption nor a field
crash is needed to justify the fix.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Callback and cleanup
ordering verified. The patched object compiled with both transports.
Mocked tests exercised repeated component probes and setup failures on
both buses. WM8995 hardware testing remains unverified. |
| Fixes a real user-affecting bug | **PASS** | A supported card
lifecycle repeats regulator acquisition and provokes a kernel warning. |
| Important issue | **PASS** | Leaked consumers persist beyond their
intended lifetime, and the warning is fatal under `panic_on_warn=1`. |
| Small and contained | **PASS** | One driver, 27 additions and 14
deletions. |
| No new feature or API | **PASS** | One private helper reorganizes
existing calls. |
| Applies to this tree | **PASS** | Identical preimage, successful apply
check, and successful object build. |

**9.3 Record:** No exception is required. This is a driver resource-
lifetime fix.

**9.4 Record:** Take the upstream change as written for v7.3.6.

### Verification

- **Phase 1.** Matched the supplied subject against path-limited
  upstream history. `git show` confirmed the full message, author,
  committer, and three trailers for `644914663c9f`.
- **Phase 2.** Compared the preimage and postimage, checked `--numstat`,
  and read each hunk. Traced regulator allocation, bulk devres storage,
  notifier registration, duplicate detection, and bulk release to
  establish the local warning and leak.
- **Phase 3.** Ran line-bounded `git blame`, inspected `0bb423f2eaaf`
  and `5992c58781a3`, and checked ancestry. The managed conversion is
  absent from v5.0, present in v5.1-rc1, and present in local `HEAD`.
  File- and subsystem-limited logs established subsequent changes,
  author history, and sibling scope.
- **Phase 4.** Ran `b4 dig` with the commit, revision, recipient, and
  mbox options. Read all 12 messages, including Keepax’s WM8995 review
  and Liu’s WM8962 testing statement. Web retrieval failed and direct
  archive requests returned 403. The b4 archive search recovered the
  original discussion. An initial archive API query lacked b4
  configuration and was retried after initialization. Stable-list
  queries returned no match.
- **Phase 5.** Semcode was unavailable. Source searches and function
  reads verified both bus dispatch paths, card teardown and re-probe,
  callback dependencies, devres release order, and sibling
  implementations.
- **Phase 6.** Checked `git describe HEAD`, Makefile version fields,
  file blob IDs, local file history, and `git apply --check`. Built the
  patched `wm8995.o` against the checkout’s generated headers with both
  bus paths and regulator support enabled for the compile. `nm`
  confirmed both probe functions and references to the real regulator
  APIs.
- **Phases 7–8.** Checked `MAINTAINERS`, the last 20 codec changes,
  Kconfig, the local `.config`, bind-attribute permissions, notifier
  code, and the warning-to-panic path.
- **Phase 9.** Checked the local stable rules. A temporary harness ran
  the four patched function bodies with mocked kernel and hardware
  calls. On each bus, two component probes produced one bulk acquisition
  and eight total registrations. A failed bulk acquisition and failures
  at each of the eight notifier positions propagated without registering
  the component. This tests driver control flow. Physical WM8995
  behavior, deployment frequency, and a WM8995 field crash remain
  unverified. [Stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

**YES**

 sound/soc/codecs/wm8995.c | 41 ++++++++++++++++++++++++++-------------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/wm8995.c b/sound/soc/codecs/wm8995.c
index 799989a5bf0f2..35cbd0fb7f1a5 100644
--- a/sound/soc/codecs/wm8995.c
+++ b/sound/soc/codecs/wm8995.c
@@ -1993,23 +1993,17 @@ static int wm8995_set_bias_level(struct snd_soc_component *component,
 	return 0;
 }
 
-static int wm8995_probe(struct snd_soc_component *component)
+static int wm8995_hw_init(struct device *dev, struct wm8995_priv *wm8995)
 {
-	struct wm8995_priv *wm8995;
-	int i;
-	int ret;
-
-	wm8995 = snd_soc_component_get_drvdata(component);
-	wm8995->component = component;
+	int i, ret;
 
 	for (i = 0; i < ARRAY_SIZE(wm8995->supplies); i++)
 		wm8995->supplies[i].supply = wm8995_supply_names[i];
 
-	ret = devm_regulator_bulk_get(component->dev,
-				      ARRAY_SIZE(wm8995->supplies),
+	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(wm8995->supplies),
 				      wm8995->supplies);
 	if (ret) {
-		dev_err(component->dev, "Failed to request supplies: %d\n", ret);
+		dev_err(dev, "Failed to request supplies: %d\n", ret);
 		return ret;
 	}
 
@@ -2024,16 +2018,27 @@ static int wm8995_probe(struct snd_soc_component *component)
 
 	/* This should really be moved into the regulator core */
 	for (i = 0; i < ARRAY_SIZE(wm8995->supplies); i++) {
-		ret = devm_regulator_register_notifier(
-						wm8995->supplies[i].consumer,
-						&wm8995->disable_nb[i]);
+		ret = devm_regulator_register_notifier(wm8995->supplies[i].consumer,
+						       &wm8995->disable_nb[i]);
 		if (ret) {
-			dev_err(component->dev,
+			dev_err(dev,
 				"Failed to register regulator notifier: %d\n",
 				ret);
+			return ret;
 		}
 	}
 
+	return 0;
+}
+
+static int wm8995_probe(struct snd_soc_component *component)
+{
+	struct wm8995_priv *wm8995;
+	int ret;
+
+	wm8995 = snd_soc_component_get_drvdata(component);
+	wm8995->component = component;
+
 	ret = regulator_bulk_enable(ARRAY_SIZE(wm8995->supplies),
 				    wm8995->supplies);
 	if (ret) {
@@ -2216,6 +2221,10 @@ static int wm8995_spi_probe(struct spi_device *spi)
 		return ret;
 	}
 
+	ret = wm8995_hw_init(&spi->dev, wm8995);
+	if (ret)
+		return ret;
+
 	ret = devm_snd_soc_register_component(&spi->dev,
 				     &soc_component_dev_wm8995, wm8995_dai,
 				     ARRAY_SIZE(wm8995_dai));
@@ -2249,6 +2258,10 @@ static int wm8995_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	ret = wm8995_hw_init(&i2c->dev, wm8995);
+	if (ret)
+		return ret;
+
 	ret = devm_snd_soc_register_component(&i2c->dev,
 				     &soc_component_dev_wm8995, wm8995_dai,
 				     ARRAY_SIZE(wm8995_dai));
-- 
2.53.0

