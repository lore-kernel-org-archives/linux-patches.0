Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874459;
	b=tHYPP7EZdU2PZARsJyOJTb5vGqyoWoxAXKh6zD+dBMg+S861uM8n9ZvA8DKMqWF4jauo
	 5MSd4euAZRY3WYhVxTxDKV8K5hjAzYM6cDGWrAjsYIV8Em/c0YOKelnHyZJa6t63Y77S9
	 GzrxXim8TcBEL/2Du5x/pnWHuOkT5JngxOSyC6LaZekyimZJ9mxv9VWoEKl3F4uoAnjyW
	 6o/KRQeGbhFfIhkrDg5T2YHRMYKqx+ZuphhG51HYROA2rGayGyAfpOIbXP4LvZQO7zoY+
	 Ljufi09CKid8hdIxtAEbDBqhP5u4IXB2aL3+XuuWxHWJdu7JWFL7iZQi8/BnDrGZNTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874459;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=m3Z+szZiwx1ptXsfw/QrLh8RLKQ6wvq4Sg/zQsk9YUM=;
	b=23f3qbXNy8OYstO8SwdqNQEdpqRry6D8fMcAbDkOg3xCqcF43zujpxu2UnnsdVBbyQx4
	 y5Jn89327ZIbkn5nUqo9Xn3kYygTsT1aJ38MtCjS2/6KSSqJIrZ6bjOBCT+6+tZ8Sbj0N
	 /0Z7TH4DE5SQ/RG4hO0Y8fAG2X2KksRBxYKw3/QFqunN6AevDxo1KHQTlQXy88TtKvkl4
	 NJeJWMpQRZtioyMwbRA0cLQyjjg/f6OG+WupLbPKLNKBOAvFRQE7FwDYHU1q4fTK6rPwO
	 Ga1zMjS4wgrTAUqxUTw5XZGTqY6zWYnzhPH7CuVbFyI57Q8Ja5AT/GjaMwVJRJ3QQxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcXZQe53;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFB760A7C2F;
	Mon, 21 Dec 2026 17:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcXZQe53
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF8E1F000D9;
	Mon, 21 Dec 2026 17:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874459;
	bh=m3Z+szZiwx1ptXsfw/QrLh8RLKQ6wvq4Sg/zQsk9YUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mcXZQe53As6UFZt3RkPpOSV/vx1Ewq8CaM2WwDgX1P8pCVEyCw5YACf3JmwMcRCLL
	 dAbfyN8cppHvTOJtlimpQwvmxLkCzAtz2g1suvRzmAf0MPjxT05/5k+QiStYT3i5Ql
	 Uzp8A/c7jlC1f/r+dWcJ+PqRhDe7Gsm0LmX+1AbyXUVbalqKlhZZsHd7WiBciAUnnq
	 W2LC3rBobyEun/9lX+nZfBPql9LHF6hNqU1/OaONX084Z8fb7GVj+CrUs8JMT+bltx
	 ldt4qrRQlbzLoOlpX6mszxFly7guqUqcV6AJ2vIdNz3MN5yR+ofADeT6+sQwh8lECR
	 qLi8rzOdXMxzA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	support.opensource@diasemi.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ASoC: codecs: da7218: Fix devm resource leaks across card bind/unbind
Date: Mon, 21 Dec 2026 11:59:51 -0500
Message-ID: <20261221171316.1184659-676-sashal@kernel.org>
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

[ Upstream commit 116f1bd60ae33ed794c502f56152a0384a80a2d6 ]

component->dev is the underlying I2C device, so resources requested
with devm_*(component->dev, ...) in the component .probe are only
released when the I2C device is removed, not on card unbind. This
leaks the mclk clock, the regulator bulk, the platform data parsed
from the device tree and the IRQ on every card bind/unbind cycle.

Move the mclk clock and the regulator supplies (pure hardware
resources tied to the I2C device) to da7218_i2c_probe() using devm on
&i2c->dev. Likewise move the device tree parsing (da7218_of_to_pdata()),
which also allocates with devm, to da7218_i2c_probe() and store the
result in da7218->pdata; the OF helpers now take a struct device so
they no longer depend on the component. Keep the IRQ in the component
.probe (it feeds the component) but request it with the non-devm API
and free it in da7218_remove().

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-3-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `116f1bd60ae3` to the checked-out Linux v7.3.6 tree.** On an
IRQ-equipped DA7217 or DA7218, unbinding the sound card leaves the
codec’s non-shared IRQ registered. If the I²C device stays bound, the
next card bind requests the same IRQ, gets `-EBUSY`, and fails to
instantiate the card. The patch fixes that failure and the repeated
acquisition of regulator, clock, and device-tree resources. It applies
cleanly and the patched driver compiles. The principal evidence gap is
runtime testing on physical hardware. [Local codec probe and
remove](/home/sasha/linux-cve/sound/soc/codecs/da7218.c:2955) · [IRQ
sharing check](/home/sasha/linux-cve/kernel/irq/manage.c:1635) · [ASoC
card-bind error path](/home/sasha/linux-cve/sound/soc/soc-core.c:2063)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: codecs: da7218`. Action `Fix`. The
  claimed intent is to give each resource the lifetime of the device or
  component that uses it.
- **1.2 Record:** The complete trailers are `Signed-off-by: Chancel Liu
  <chancel.liu@nxp.com>`, `Link: https://patch.msgid.link/20260923061305
  .4041197-3-chancel.liu@oss.nxp.com`, and `Signed-off-by: Mark Brown
  <broonie@kernel.org>`. There are no reporter, tester, reviewer,
  acknowledgment, `Fixes`, or stable-copy trailers. [Original submission
  ](https://patch.msgid.link/20260923061305.4041197-3-
  chancel.liu@oss.nxp.com)
- **1.3 Record:** The author identifies four resources acquired at card
  bind and owned by the longer-lived I²C device. The body describes
  accumulation across bind cycles. It gives no affected version, crash
  trace, or DA7218 hardware report. The `-EBUSY` consequence follows
  independently from the local code.
- **1.4 Record:** This is an explicit bug fix. The function-signature
  changes allow device-tree parsing to run once during I²C probe, which
  fixes one of the reported leaks.

### Phase 2 — Diff and correctness

- **2.1 Record:** One file, `sound/soc/codecs/da7218.c`, with **65
  insertions and 64 deletions**. The patch changes 13 static functions:
  eight DT value decoders, the DT parser, the supply helper, component
  probe and remove, and I²C probe.
- **2.2 Record:** The five supplied hunks have the following effects, in
  order.

  | Hunk | Before | After |
  |---|---|---|
  | DT helpers | The parser and eight decoders took a component and
  obtained its device from it. | They use the I²C device directly.
  Property mappings, defaults, and child-node puts are preserved. |
  | Supply handling | Each component probe fetched three regulator
  handles, then enabled the supplies. | The component uses previously
  acquired handles. Voltage selection and supply enablement still occur
  at card bind. |
  | Component initialization | Each bind parsed DT or fetched platform
  data, then acquired optional MCLK. | Each bind programs the codec from
  the saved platform data. |
  | IRQ and removal | Component probe requested a device-managed IRQ.
  Remove only disabled supplies. | Probe requests the same threaded IRQ
  with the same flags and cookie. Remove frees it before disabling
  supplies. An IRQ-request failure still unwinds the supply enable. |
  | I²C probe | The driver registered the component after regmap setup.
  | It acquires the supplies and optional MCLK and obtains platform data
  before registering the component. |

- **2.3 Record:** This is a resource-ownership bug. There is an
  additional reason the regulator fix matters:
  `devm_regulator_bulk_get()` saves a pointer to the caller’s array, and
  the next bulk get overwrites that same array’s consumer pointers.
  Older devres records therefore cannot recover the overwritten handles
  at I²C detach. [Regulator devres implementation](/home/sasha/linux-
  cve/drivers/regulator/devres.c:241) · [Bulk get
  implementation](/home/sasha/linux-cve/drivers/regulator/core.c:5330)
- **2.4 Record:** IRQ acquisition is the last fallible operation in
  component probe. ASoC records whether probe succeeded and invokes the
  driver’s remove callback accordingly. `free_irq()` waits for executing
  handlers before the supplies are disabled. Two behavioral changes
  merit attention: provider errors now surface during I²C probe, and a
  failed DT allocation that leaves null or partial platform data is
  retried only at the next I²C probe. [ASoC probe
  unwind](/home/sasha/linux-cve/sound/soc/soc-core.c:1493) · [IRQ
  teardown contract](/home/sasha/linux-cve/kernel/irq/manage.c:2004) ·
  [DT allocation paths](/home/sasha/linux-
  cve/sound/soc/codecs/da7218.c:2433)

### Phase 3 — Git history

- **3.1 Record:** The ownership pattern dates to `4d50934abd226`, “ASoC:
  da7218: Add da7218 codec driver,” first present in the v4.5 release
  cycle. The original source already acquired the clock, regulators, DT
  allocations, and IRQ against `codec->dev`. Blame identifies
  `bc596c4256507` as the component conversion and `c6c3581a3e178` as the
  optional-clock helper conversion.
- **3.2 Record:** There is no `Fixes:` target. I checked the original
  driver commit directly and verified that it is an ancestor of local
  `HEAD`.
- **3.3 Record:** The recent file history contains changes to I²C
  matching, DAPM helpers, and DAI formats. The only source difference
  between the local driver and the candidate’s parent is a 12-line DAI-
  format addition outside the affected functions.
- **3.4 Record:** Chancel Liu is a recurring ASoC contributor. The
  scoped author history includes card binding, clock, and resume fixes.
  Mark Brown is listed as an ASoC maintainer and signed the commit.
  [ASoC maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** The submission was patch 2 of 21. Its implementation
  uses APIs present in v7.3.6 and builds independently. Neither the
  earlier CPCAP patch nor the DAI-format change is a prerequisite.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the committed diff to **v2 02/21** by
  exact patch ID. It found v1 and v2. Mark Brown identified the DT
  allocations omitted from v1 and clarified that his comment applied to
  DA7218. V2 incorporated that feedback. I found no DA7218-specific NAK
  or stable nomination in either thread. [Brown’s
  clarification](https://lore.kernel.org/linux-
  sound/arEup68eG4XrhnpI@sirena.co.uk/) · [V2 submission](https://patch.
  msgid.link/20260923061305.4041197-3-chancel.liu@oss.nxp.com)
- **4.2 Record:** `b4 dig -w` confirmed that Mark Brown, Liam Girdwood,
  Dialog’s support address, `linux-sound`, and `linux-kernel` were
  included. Brown’s reply establishes substantive review. The review
  trailers on neighboring codec patches belong to those patches.
- **4.3 Record:** The author explicitly says the DA7218 fix came from
  code analysis and that the individual codecs were not hardware-tested.
  The reported physical bind/unbind testing was on **WM8962**. I found
  no independent DA7218 incident report or affected-user count. [V2
  cover letter](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) · [Earlier
  hardware report](https://lore.kernel.org/linux-
  sound/20260913101531.2787654-1-chancel.liu@oss.nxp.com/)
- **4.4 Record:** The series addresses similar ownership errors in
  separate codec drivers. The DA7218 patch contains its own acquisition,
  cleanup, and error-path changes. [Series and maintainer
  response](https://lore.kernel.org/linux-
  sound/179016644123.322763.10859857651424691180.b4-ty@b4/)
- **4.5 Record:** I found no stable-specific discussion of this fix in
  the retrieved results. Direct archive access and some searches
  returned errors, so the absence of such discussion is **unverified**
  and carries no weight in the verdict.

### Phase 5 — Callers, callees, and reachability

- **5.1 Record:** The eight `da7218_of_*` decoders handle `micbias_lvl`,
  `mic_amp_in_sel`, `dmic_data_sel`, `dmic_samplephase`, `dmic_clkrate`,
  `jack_rate`, `jack_debounce`, and `jack_thr`. The other functions are
  `da7218_of_to_pdata`, `da7218_handle_supplies`, `da7218_probe`,
  `da7218_remove`, and `da7218_i2c_probe`.
- **5.2 Record:** The DT parser calls all eight decoders. Component
  probe calls the supply helper. The patch moves the parser’s caller
  from component probe to I²C probe. The I²C driver and ASoC component
  driver register their respective probe and remove callbacks. [Driver
  callback table](/home/sasha/linux-cve/sound/soc/codecs/da7218.c:3015)
  · [I²C driver](/home/sasha/linux-cve/sound/soc/codecs/da7218.c:3291)
- **5.3 Record:** The parser reads properties and allocates platform
  data. The supply helper reads VDDIO voltage, enables the bulk
  supplies, and programs registers. The IRQ thread reads and clears
  codec events and can report headphone status through the jack object.
  That handler has a concrete dependency on component configuration.
  [Supply handling](/home/sasha/linux-
  cve/sound/soc/codecs/da7218.c:2624) · [IRQ handler](/home/sasha/linux-
  cve/sound/soc/codecs/da7218.c:2253)
- **5.4 Record:** Card registration reaches `snd_soc_bind_card()` →
  `soc_probe_link_components()` → `soc_probe_component()` →
  `snd_soc_component_probe()` → `da7218_probe()`. Unregistering an
  instantiated card removes its components and clears `component->card`,
  permitting a later bind. The machine driver can be detached and
  attached through owner-write-only driver sysfs attributes. [Card
  cleanup](/home/sasha/linux-cve/sound/soc/soc-core.c:1944) · [Component
  removal](/home/sasha/linux-cve/sound/soc/soc-core.c:1425) · [Driver
  sysfs permissions](/home/sasha/linux-cve/drivers/base/bus.c:235)
- **5.5 Record:** The neighboring DA7219 driver already uses a threaded
  IRQ request paired with `free_irq()` in its accessory-detection
  initialization and exit paths. [DA7219 IRQ
  lifecycle](/home/sasha/linux-cve/sound/soc/codecs/da7219-aad.c:1019)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138e`. The checked-out driver contains all four problematic
  acquisitions. Its remove callback only calls
  `regulator_bulk_disable()`. [Local remove callback](/home/sasha/linux-
  cve/sound/soc/codecs/da7218.c:2976)
- **6.2 Record:** `git apply --check --verbose` accepted all five
  supplied-context hunks at a uniform 12-line offset. No edits were
  required. I compiled the patched `da7218.o` in a temporary build with
  the codec, I²C regmap, OF, regulator, and common-clock support
  enabled.
- **6.3 Record:** The local file history and the current implementations
  of component probe, component remove, and ASoC card teardown show no
  equivalent fix. The codec source in the checkout matched `HEAD`
  throughout verification.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by affected population. This is the
  ASoC codec driver for DA7217 and DA7218 I²C devices. The patch touches
  one driver. [Device matches](/home/sasha/linux-
  cve/sound/soc/codecs/da7218.c:3282) · [Driver
  configuration](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1243)
- **7.2 Record:** The local 20-commit codec-directory history shows
  active maintenance, including power-down and unbind fixes. The
  DA7218-specific history traces this ownership issue back to driver
  introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using this codec
  driver. The IRQ failure requires a configured IRQ. DT allocation
  growth applies to DT-described devices, and clock-reference growth
  depends on a supplied MCLK.
- **8.2 Record:** The trigger is card teardown and another bind while
  the codec’s I²C driver remains attached. One such cycle suffices for
  the IRQ conflict. The failure does not require a timing race. The
  verified manual route requires permission to write driver sysfs
  attributes. I found no ordinary unprivileged audio-operation trigger
  or field-frequency measurement.
- **8.3 Record:** **HIGH for the affected card.** A retained non-shared
  IRQ causes `-EBUSY` when probe requests it again, and ASoC propagates
  the failure during card instantiation. Repeated probes also accumulate
  resources acquired before that request. The evidence establishes loss
  of audio-card availability. A kernel crash, security impact, or
  system-wide OOM is unverified.
- **8.4 Record:** **High benefit for affected systems, low-to-moderate
  regression risk.** The patch restores card rebinding and bounds
  resource acquisition. The main risks are the change in probe timing
  and the lack of physical codec testing. A local test of the patched
  callbacks passed repeated binds across both device IDs, DT and
  platform-data paths, and IRQ-present and IRQ-absent configurations.
  Four injected failure paths also passed using mocked providers.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a longstanding local
  bug, a traceable card-registration failure, correct IRQ teardown
  ordering, maintainer feedback incorporated into v2, clean application,
  and successful compile and callback tests. Evidence against includes
  patch length, earlier provider acquisition, and the DT allocation
  retry change. Physical-hardware behavior and field incidence remain
  unverified.
- **9.2 Record:** Applying the requested criteria and the checkout’s
  written size rule gives the following results. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | 1. Obviously correct and tested | **PASS** | Ownership and error
  unwind agree with the local core. The object compiled and the mocked
  callback tests passed. Physical validation remains open. |
  | 2. Fixes a real user-affecting bug | **PASS** | The retained IRQ
  prevents an affected card from rebinding. |
  | 3. Fixes an important issue | **PASS** | Loss of the sound card and
  repeated resource acquisition. |
  | 4. Small and contained | **FAIL** on the written size limit | One
  driver, but 129 added/deleted lines before context already exceed the
  documented 100-line limit. Much of the diff passes the device to DT
  helpers. |
  | 5. No new feature or API | **PASS** | Existing hardware, properties,
  register mappings, and public interfaces are preserved. |
  | 6. Applies to the local tree | **PASS** | Clean application and
  successful v7.3.6 object build. |

- **9.3 Record:** No device-ID, quirk, DT-description, build, or
  documentation exception applies. The technical case is the driver
  lifecycle failure.
- **9.4 Record:** I recommend the backport on technical merit despite
  the size-limit miss. The changes that account for much of its length
  address a separate, verified allocation leak in the same bind path,
  and the entire fix applies without dependencies.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, `git describe HEAD`, and
Makefile version. The matching project directory had no `memory/` index.
A path-limited subject search found `116f1bd60ae3`. `git show` confirmed
the message, author, trailers, and file. |
| 2 | Resolved both supplied blob IDs. Compared the full diff, zero-
context diff, hunk headers, and `--numstat`. Read the clock, regulator,
IRQ devres, and device-detach implementations to check ownership and
cleanup. |
| 3 | Ran targeted blame on allocation, IRQ, and removal lines. Read the
original driver. `merge-base --is-ancestor` placed its introduction
after v4.4 and by v4.5-rc1 and confirmed ancestry to local `HEAD`.
Checked path-limited file, function-name, series, and author history. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both revision threads,
Brown’s clarification, the v2 cover letter, and the earlier WM8962
report. Direct web fetch failed and direct HTTP returned 403. The first
archive-library query needed configuration initialization, then
retrieved subject matches. Some stable searches returned 404 or server
errors. An exhaustive negative stable-list finding remains unverified. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace callback registration, card bind/unbind, error propagation, IRQ
conflict handling, sysfs permissions, and the DA7219 comparison. |
| 6 | Compared `HEAD` with the upstream parent, checked standard and
supplied-context patches, applied the change to a temporary source copy,
and built the codec object. `file` and `nm` confirmed an x86-64 object
referencing the real IRQ, regulator, clock, and OF APIs. The checked-out
codec source still matched `HEAD`. |
| 7 | Checked `MAINTAINERS`, Kconfig, the codec Makefile, device match
tables, and the 20 most recent local codec-directory commits. |
| 8 | Compiled and ran a temporary harness using the four patched
lifecycle function bodies with mocked providers and register I/O. Eight
repeated-bind configurations and four injected failures passed. An
initial mock discarded a register argument and triggered a compiler
warning. The corrected mock compiled with `-Wall -Werror`. No physical
DA7217/DA7218 bind test was performed. |
| 9 | Compared the verified impact, patch size, test coverage, and
clean-apply result against the local stable rules. No crash,
exploitability claim, or unverified mailing-list conclusion was used in
the decision. |

**YES**

 sound/soc/codecs/da7218.c | 129 +++++++++++++++++++-------------------
 1 file changed, 65 insertions(+), 64 deletions(-)

diff --git a/sound/soc/codecs/da7218.c b/sound/soc/codecs/da7218.c
index 93bd045ed8701..2ed34d8abc82e 100644
--- a/sound/soc/codecs/da7218.c
+++ b/sound/soc/codecs/da7218.c
@@ -2286,7 +2286,7 @@ static const struct of_device_id da7218_of_match[] = {
 MODULE_DEVICE_TABLE(of, da7218_of_match);
 
 static enum da7218_micbias_voltage
-	da7218_of_micbias_lvl(struct snd_soc_component *component, u32 val)
+	da7218_of_micbias_lvl(struct device *dev, u32 val)
 {
 	switch (val) {
 	case 1200:
@@ -2308,13 +2308,13 @@ static enum da7218_micbias_voltage
 	case 3000:
 		return DA7218_MICBIAS_3_0V;
 	default:
-		dev_warn(component->dev, "Invalid micbias level");
+		dev_warn(dev, "Invalid micbias level");
 		return DA7218_MICBIAS_1_6V;
 	}
 }
 
 static enum da7218_mic_amp_in_sel
-	da7218_of_mic_amp_in_sel(struct snd_soc_component *component, const char *str)
+	da7218_of_mic_amp_in_sel(struct device *dev, const char *str)
 {
 	if (!strcmp(str, "diff")) {
 		return DA7218_MIC_AMP_IN_SEL_DIFF;
@@ -2323,39 +2323,39 @@ static enum da7218_mic_amp_in_sel
 	} else if (!strcmp(str, "se_n")) {
 		return DA7218_MIC_AMP_IN_SEL_SE_N;
 	} else {
-		dev_warn(component->dev, "Invalid mic input type selection");
+		dev_warn(dev, "Invalid mic input type selection");
 		return DA7218_MIC_AMP_IN_SEL_DIFF;
 	}
 }
 
 static enum da7218_dmic_data_sel
-	da7218_of_dmic_data_sel(struct snd_soc_component *component, const char *str)
+	da7218_of_dmic_data_sel(struct device *dev, const char *str)
 {
 	if (!strcmp(str, "lrise_rfall")) {
 		return DA7218_DMIC_DATA_LRISE_RFALL;
 	} else if (!strcmp(str, "lfall_rrise")) {
 		return DA7218_DMIC_DATA_LFALL_RRISE;
 	} else {
-		dev_warn(component->dev, "Invalid DMIC data type selection");
+		dev_warn(dev, "Invalid DMIC data type selection");
 		return DA7218_DMIC_DATA_LRISE_RFALL;
 	}
 }
 
 static enum da7218_dmic_samplephase
-	da7218_of_dmic_samplephase(struct snd_soc_component *component, const char *str)
+	da7218_of_dmic_samplephase(struct device *dev, const char *str)
 {
 	if (!strcmp(str, "on_clkedge")) {
 		return DA7218_DMIC_SAMPLE_ON_CLKEDGE;
 	} else if (!strcmp(str, "between_clkedge")) {
 		return DA7218_DMIC_SAMPLE_BETWEEN_CLKEDGE;
 	} else {
-		dev_warn(component->dev, "Invalid DMIC sample phase");
+		dev_warn(dev, "Invalid DMIC sample phase");
 		return DA7218_DMIC_SAMPLE_ON_CLKEDGE;
 	}
 }
 
 static enum da7218_dmic_clk_rate
-	da7218_of_dmic_clkrate(struct snd_soc_component *component, u32 val)
+	da7218_of_dmic_clkrate(struct device *dev, u32 val)
 {
 	switch (val) {
 	case 1500000:
@@ -2363,13 +2363,13 @@ static enum da7218_dmic_clk_rate
 	case 3000000:
 		return DA7218_DMIC_CLK_3_0MHZ;
 	default:
-		dev_warn(component->dev, "Invalid DMIC clock rate");
+		dev_warn(dev, "Invalid DMIC clock rate");
 		return DA7218_DMIC_CLK_3_0MHZ;
 	}
 }
 
 static enum da7218_hpldet_jack_rate
-	da7218_of_jack_rate(struct snd_soc_component *component, u32 val)
+	da7218_of_jack_rate(struct device *dev, u32 val)
 {
 	switch (val) {
 	case 5:
@@ -2389,13 +2389,13 @@ static enum da7218_hpldet_jack_rate
 	case 640:
 		return DA7218_HPLDET_JACK_RATE_640US;
 	default:
-		dev_warn(component->dev, "Invalid jack detect rate");
+		dev_warn(dev, "Invalid jack detect rate");
 		return DA7218_HPLDET_JACK_RATE_40US;
 	}
 }
 
 static enum da7218_hpldet_jack_debounce
-	da7218_of_jack_debounce(struct snd_soc_component *component, u32 val)
+	da7218_of_jack_debounce(struct device *dev, u32 val)
 {
 	switch (val) {
 	case 0:
@@ -2407,13 +2407,13 @@ static enum da7218_hpldet_jack_debounce
 	case 4:
 		return DA7218_HPLDET_JACK_DEBOUNCE_4;
 	default:
-		dev_warn(component->dev, "Invalid jack debounce");
+		dev_warn(dev, "Invalid jack debounce");
 		return DA7218_HPLDET_JACK_DEBOUNCE_2;
 	}
 }
 
 static enum da7218_hpldet_jack_thr
-	da7218_of_jack_thr(struct snd_soc_component *component, u32 val)
+	da7218_of_jack_thr(struct device *dev, u32 val)
 {
 	switch (val) {
 	case 84:
@@ -2425,76 +2425,76 @@ static enum da7218_hpldet_jack_thr
 	case 96:
 		return DA7218_HPLDET_JACK_THR_96PCT;
 	default:
-		dev_warn(component->dev, "Invalid jack threshold level");
+		dev_warn(dev, "Invalid jack threshold level");
 		return DA7218_HPLDET_JACK_THR_84PCT;
 	}
 }
 
-static struct da7218_pdata *da7218_of_to_pdata(struct snd_soc_component *component)
+static struct da7218_pdata *da7218_of_to_pdata(struct device *dev,
+					       struct da7218_priv *da7218)
 {
-	struct da7218_priv *da7218 = snd_soc_component_get_drvdata(component);
-	struct device_node *np = component->dev->of_node;
+	struct device_node *np = dev->of_node;
 	struct device_node *hpldet_np;
 	struct da7218_pdata *pdata;
 	struct da7218_hpldet_pdata *hpldet_pdata;
 	const char *of_str;
 	u32 of_val32;
 
-	pdata = devm_kzalloc(component->dev, sizeof(*pdata), GFP_KERNEL);
+	pdata = devm_kzalloc(dev, sizeof(*pdata), GFP_KERNEL);
 	if (!pdata)
 		return NULL;
 
 	if (of_property_read_u32(np, "dlg,micbias1-lvl-millivolt", &of_val32) >= 0)
-		pdata->micbias1_lvl = da7218_of_micbias_lvl(component, of_val32);
+		pdata->micbias1_lvl = da7218_of_micbias_lvl(dev, of_val32);
 	else
 		pdata->micbias1_lvl = DA7218_MICBIAS_1_6V;
 
 	if (of_property_read_u32(np, "dlg,micbias2-lvl-millivolt", &of_val32) >= 0)
-		pdata->micbias2_lvl = da7218_of_micbias_lvl(component, of_val32);
+		pdata->micbias2_lvl = da7218_of_micbias_lvl(dev, of_val32);
 	else
 		pdata->micbias2_lvl = DA7218_MICBIAS_1_6V;
 
 	if (!of_property_read_string(np, "dlg,mic1-amp-in-sel", &of_str))
 		pdata->mic1_amp_in_sel =
-			da7218_of_mic_amp_in_sel(component, of_str);
+			da7218_of_mic_amp_in_sel(dev, of_str);
 	else
 		pdata->mic1_amp_in_sel = DA7218_MIC_AMP_IN_SEL_DIFF;
 
 	if (!of_property_read_string(np, "dlg,mic2-amp-in-sel", &of_str))
 		pdata->mic2_amp_in_sel =
-			da7218_of_mic_amp_in_sel(component, of_str);
+			da7218_of_mic_amp_in_sel(dev, of_str);
 	else
 		pdata->mic2_amp_in_sel = DA7218_MIC_AMP_IN_SEL_DIFF;
 
 	if (!of_property_read_string(np, "dlg,dmic1-data-sel", &of_str))
-		pdata->dmic1_data_sel =	da7218_of_dmic_data_sel(component, of_str);
+		pdata->dmic1_data_sel =	da7218_of_dmic_data_sel(dev, of_str);
 	else
 		pdata->dmic1_data_sel =	DA7218_DMIC_DATA_LRISE_RFALL;
 
 	if (!of_property_read_string(np, "dlg,dmic1-samplephase", &of_str))
 		pdata->dmic1_samplephase =
-			da7218_of_dmic_samplephase(component, of_str);
+			da7218_of_dmic_samplephase(dev, of_str);
 	else
 		pdata->dmic1_samplephase = DA7218_DMIC_SAMPLE_ON_CLKEDGE;
 
 	if (of_property_read_u32(np, "dlg,dmic1-clkrate-hz", &of_val32) >= 0)
-		pdata->dmic1_clk_rate = da7218_of_dmic_clkrate(component, of_val32);
+		pdata->dmic1_clk_rate = da7218_of_dmic_clkrate(dev, of_val32);
 	else
 		pdata->dmic1_clk_rate = DA7218_DMIC_CLK_3_0MHZ;
 
 	if (!of_property_read_string(np, "dlg,dmic2-data-sel", &of_str))
-		pdata->dmic2_data_sel = da7218_of_dmic_data_sel(component, of_str);
+		pdata->dmic2_data_sel = da7218_of_dmic_data_sel(dev, of_str);
 	else
 		pdata->dmic2_data_sel =	DA7218_DMIC_DATA_LRISE_RFALL;
 
 	if (!of_property_read_string(np, "dlg,dmic2-samplephase", &of_str))
 		pdata->dmic2_samplephase =
-			da7218_of_dmic_samplephase(component, of_str);
+			da7218_of_dmic_samplephase(dev, of_str);
 	else
 		pdata->dmic2_samplephase = DA7218_DMIC_SAMPLE_ON_CLKEDGE;
 
 	if (of_property_read_u32(np, "dlg,dmic2-clkrate-hz", &of_val32) >= 0)
-		pdata->dmic2_clk_rate = da7218_of_dmic_clkrate(component, of_val32);
+		pdata->dmic2_clk_rate = da7218_of_dmic_clkrate(dev, of_val32);
 	else
 		pdata->dmic2_clk_rate = DA7218_DMIC_CLK_3_0MHZ;
 
@@ -2508,7 +2508,7 @@ static struct da7218_pdata *da7218_of_to_pdata(struct snd_soc_component *compone
 		if (!hpldet_np)
 			return pdata;
 
-		hpldet_pdata = devm_kzalloc(component->dev, sizeof(*hpldet_pdata),
+		hpldet_pdata = devm_kzalloc(dev, sizeof(*hpldet_pdata),
 					    GFP_KERNEL);
 		if (!hpldet_pdata) {
 			of_node_put(hpldet_np);
@@ -2519,14 +2519,14 @@ static struct da7218_pdata *da7218_of_to_pdata(struct snd_soc_component *compone
 		if (of_property_read_u32(hpldet_np, "dlg,jack-rate-us",
 					 &of_val32) >= 0)
 			hpldet_pdata->jack_rate =
-				da7218_of_jack_rate(component, of_val32);
+				da7218_of_jack_rate(dev, of_val32);
 		else
 			hpldet_pdata->jack_rate = DA7218_HPLDET_JACK_RATE_40US;
 
 		if (of_property_read_u32(hpldet_np, "dlg,jack-debounce",
 					 &of_val32) >= 0)
 			hpldet_pdata->jack_debounce =
-				da7218_of_jack_debounce(component, of_val32);
+				da7218_of_jack_debounce(dev, of_val32);
 		else
 			hpldet_pdata->jack_debounce =
 				DA7218_HPLDET_JACK_DEBOUNCE_2;
@@ -2534,7 +2534,7 @@ static struct da7218_pdata *da7218_of_to_pdata(struct snd_soc_component *compone
 		if (of_property_read_u32(hpldet_np, "dlg,jack-threshold-pct",
 					 &of_val32) >= 0)
 			hpldet_pdata->jack_thr =
-				da7218_of_jack_thr(component, of_val32);
+				da7218_of_jack_thr(dev, of_val32);
 		else
 			hpldet_pdata->jack_thr = DA7218_HPLDET_JACK_THR_84PCT;
 
@@ -2626,18 +2626,7 @@ static int da7218_handle_supplies(struct snd_soc_component *component)
 	struct da7218_priv *da7218 = snd_soc_component_get_drvdata(component);
 	struct regulator *vddio;
 	u8 io_voltage_lvl = DA7218_IO_VOLTAGE_LEVEL_2_5V_3_6V;
-	int i, ret;
-
-	/* Get required supplies */
-	for (i = 0; i < DA7218_NUM_SUPPLIES; ++i)
-		da7218->supplies[i].supply = da7218_supply_names[i];
-
-	ret = devm_regulator_bulk_get(component->dev, DA7218_NUM_SUPPLIES,
-				      da7218->supplies);
-	if (ret) {
-		dev_err(component->dev, "Failed to get supplies\n");
-		return ret;
-	}
+	int ret;
 
 	/* Determine VDDIO voltage provided */
 	vddio = da7218->supplies[DA7218_SUPPLY_VDDIO].consumer;
@@ -2875,21 +2864,8 @@ static int da7218_probe(struct snd_soc_component *component)
 	if (ret)
 		return ret;
 
-	/* Handle DT/Platform data */
-	if (component->dev->of_node)
-		da7218->pdata = da7218_of_to_pdata(component);
-	else
-		da7218->pdata = dev_get_platdata(component->dev);
-
 	da7218_handle_pdata(component);
 
-	/* Check if MCLK provided, if not the clock is NULL */
-	da7218->mclk = devm_clk_get_optional(component->dev, "mclk");
-	if (IS_ERR(da7218->mclk)) {
-		ret = PTR_ERR(da7218->mclk);
-		goto err_disable_reg;
-	}
-
 	/* Default PC to free-running */
 	snd_soc_component_write(component, DA7218_PC_COUNT, DA7218_PC_FREERUN_MASK);
 
@@ -2953,10 +2929,10 @@ static int da7218_probe(struct snd_soc_component *component)
 	}
 
 	if (da7218->irq) {
-		ret = devm_request_threaded_irq(component->dev, da7218->irq, NULL,
-						da7218_irq_thread,
-						IRQF_TRIGGER_LOW | IRQF_ONESHOT,
-						"da7218", component);
+		ret = request_threaded_irq(da7218->irq, NULL,
+					   da7218_irq_thread,
+					   IRQF_TRIGGER_LOW | IRQF_ONESHOT,
+					   "da7218", component);
 		if (ret != 0) {
 			dev_err(component->dev, "Failed to request IRQ %d: %d\n",
 				da7218->irq, ret);
@@ -2977,6 +2953,9 @@ static void da7218_remove(struct snd_soc_component *component)
 {
 	struct da7218_priv *da7218 = snd_soc_component_get_drvdata(component);
 
+	if (da7218->irq)
+		free_irq(da7218->irq, component);
+
 	regulator_bulk_disable(DA7218_NUM_SUPPLIES, da7218->supplies);
 }
 
@@ -3247,7 +3226,7 @@ static const struct regmap_config da7218_regmap_config = {
 static int da7218_i2c_probe(struct i2c_client *i2c)
 {
 	struct da7218_priv *da7218;
-	int ret;
+	int i, ret;
 
 	da7218 = devm_kzalloc(&i2c->dev, sizeof(*da7218), GFP_KERNEL);
 	if (!da7218)
@@ -3272,6 +3251,28 @@ static int da7218_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	/* Get required supplies */
+	for (i = 0; i < DA7218_NUM_SUPPLIES; ++i)
+		da7218->supplies[i].supply = da7218_supply_names[i];
+
+	ret = devm_regulator_bulk_get(&i2c->dev, DA7218_NUM_SUPPLIES,
+				      da7218->supplies);
+	if (ret) {
+		dev_err(&i2c->dev, "Failed to get supplies\n");
+		return ret;
+	}
+
+	/* Check if MCLK provided, if not the clock is NULL */
+	da7218->mclk = devm_clk_get_optional(&i2c->dev, "mclk");
+	if (IS_ERR(da7218->mclk))
+		return PTR_ERR(da7218->mclk);
+
+	/* Handle DT/Platform data */
+	if (i2c->dev.of_node)
+		da7218->pdata = da7218_of_to_pdata(&i2c->dev, da7218);
+	else
+		da7218->pdata = dev_get_platdata(&i2c->dev);
+
 	ret = devm_snd_soc_register_component(&i2c->dev,
 			&soc_component_dev_da7218, &da7218_dai, 1);
 	if (ret < 0) {
-- 
2.53.0

