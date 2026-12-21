Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874510;
	b=okY7ToGz6Lq4AxKySsHYeistF4wYv9B7x6yE7bVdIwim55uzYmTEEULO8q0fCqjztlpU
	 IOgAvLrxxLAszXZerwH9a7N8PJsrw1+K3YiBnMpRrHg/ig1RDZDivh4iVmTQNHoB9HSvE
	 Rjm9d9py21jOFAkfTbUTe1KwblcfkjgpY2PfgRerwFhJa0Y+VrAoub0IcRzrsByXsbkaM
	 tEzTX3HlFawDAgIuxpPAm4w4K+rJf2uQIu7ePTTsBIZqm8efzES8RVJGjU1oHh5lbO3Yw
	 XnH0cJ5iSDpyV8k68kO3ZAP8os/FkrMAI6s0X0gCOqen28yLtjQ1d6omOWGQUjhdi2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=H3UVK4lveNs9oasYCtxiadfriB8nh9Js3acC/2HuTkE=;
	b=TTA7T1OyxExMh4p+bYCRBXt8D2NfOtDgTu737eVndHEhUnX+JVpNB0nXpXLTMUvS0dWc
	 oIinq2+La/NqH/HrqTJqUroXx4GyCsa7lzuSBi8H6ecQ1O+LEEh2r4KyuyQJzCP3igmWJ
	 MON8NrH7UiVI68ts316jwL8MX70neMkN1PDmEUZsGl78HNoCZmH7cMSx0nS/HQfztlqD7
	 8c8TjN4FsXqRDNy4MVGU3+3URkLRbfxGzF82vFcSP2Pcj/vb0hx98gyKOOZ1RQtzFNV9T
	 HPbcxUJsQemtyZfNRQTEh4aLhlOmwlOTrCzaElx+C7RAX8Wa18FxX4yTxERCDXYbpQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipNpgPr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9006560A92FD;
	Mon, 21 Dec 2026 17:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipNpgPr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C20A1F000DC;
	Mon, 21 Dec 2026 17:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874510;
	bh=H3UVK4lveNs9oasYCtxiadfriB8nh9Js3acC/2HuTkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ipNpgPr7YdfEv8f0naofeQc8bLXdAb1bFVeGNsDQMExD61orwB8gfUcfDM8v1MPgq
	 R7sg3ECaUEQ/6jPWDwQOglGlUZL7z+Hsztmn7DbZZvIahyKp5uoY1tnwyMTAKnC+Bh
	 lST2sCNxwRZUdRIjV5qP7Kkt6FN5bBEyUHYQrJswkvlA1Y0bpIuhj0yRBnVBW26hrx
	 0LX1N6ns5qlkKKVJ6uiC10vlZbt6nhy1IL/qHyJhrBW0LwT7CxvHrbSeGTiCuyTDi8
	 m6WLo3Q5Mt9aDIM8Cn/THs4SEmNXH3oqrIqH0aoKPv+UV9aa0BavduhUZXFa1tqCPA
	 YCNzsgup4SIDA==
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
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: codecs: cpcap: Fix devm resource leaks across card bind/unbind
Date: Mon, 21 Dec 2026 12:00:24 -0500
Message-ID: <20261221171316.1184659-709-sashal@kernel.org>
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

[ Upstream commit 3713c74a1b0ad71b416345399d8a706c921cb47f ]

The ASoC component .probe/.remove are called on card bind/unbind, but
component->dev is the underlying platform device. Resources requested
with devm_*(component->dev, ...) or request_irq() in the component
.probe are only released when the platform device is removed, not on
card unbind, leaking on every bind/unbind cycle.

The VAUDIO regulator is a pure hardware resource that only depends on
the platform device, so acquire it with devm_regulator_get() in the
platform probe where its devres lifetime matches the device.

The headset/mic-button IRQs genuinely depend on the component, so
keep them in cpcap_soc_probe() but request them with the non-devm
request_irq() API and free them explicitly in cpcap_soc_remove().

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-2-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3713c74a1b0a` to the checked-out v7.3.6 tree.** Card removal
disables IRQ wake but leaves both CPCAP interrupt handlers registered.
If the codec platform device stays bound, the next card probe can fail
with `-EBUSY` when it requests the headset IRQ again. The old handlers
can also outlive the ALSA jack they report to. The patch closes both
lifetime gaps and releases partially acquired IRQs on probe failure. It
applies cleanly. [CPCAP probe and removal](/home/sasha/linux-
cve/sound/soc/codecs/cpcap.c:1606) · [IRQ sharing
check](/home/sasha/linux-cve/kernel/irq/manage.c:1635) · [ASoC card
teardown](/home/sasha/linux-cve/sound/soc/soc-core.c:1944)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: codecs: cpcap`. Verb `Fix`. The intent
is to release card-owned resources when the card unbinds. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>` ·
`Signed-off-by: Mark Brown <broonie@kernel.org>` · `Link:` to the
[original submission](https://patch.msgid.link/20260923061305.4041197-2-
chancel.liu@oss.nxp.com). These are all the trailers. |
| 1.3 Body | The author identifies two different lifetimes. The codec
platform device owns VAUDIO, while card binding establishes the jack and
its interrupt handlers. The body describes retained resources. It gives
no affected release, crash trace, or CPCAP hardware report. The actual
old IRQ API is `devm_request_threaded_irq()`. |
| 1.4 Hidden fix | The leak is explicit. The diff also fixes partial-
probe cleanup and a functional failure on rebind. An exclusive IRQ left
registered by the previous bind prevents a fresh request from
succeeding. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/cpcap.c`, **45 insertions
and 29 deletions**. Six hunks touch `cpcap_soc_probe()`,
`cpcap_soc_remove()`, and `cpcap_codec_probe()`. |
| 2.2 Hunk behavior | **1.** Component probe retrieves the platform
driver data, eliminating the per-bind allocation and regulator lookup.
**2.** The headset IRQ becomes explicitly owned, with the same handler,
flags, and `component` cookie. **3.** The mic-button IRQ gets the same
treatment. Failure to find or request it unwinds the headset IRQ, and
reset failure unwinds both. **4.** The new error labels release acquired
IRQs in reverse order and return the original error. **5.** Normal
component removal disables wake and frees both IRQs. **6.** Platform
probe allocates private state, obtains VAUDIO, and publishes the state
before registering the component. |
| 2.3 Mechanism | This is a resource-ownership bug. Device-managed
allocation, regulator acquisition, and IRQ registration attach cleanup
to the codec device. ASoC can tear down the card independently. The
patch gives each resource a matching owner and release point. |
| 2.4 Quality | IRQ pairing is correct on successful bind and on each
probe error. `free_irq()` waits for an executing handler to complete.
Two narrower risks remain. The reused `cpcap_audio` now preserves
`jack.status`, and the initial headset report can leave an old button
bit set. Also, the new platform-probe error returns follow a reference-
taking DT child lookup without an explicit put, which matters on a
regulator probe retry with OF reference counting enabled. Neither effect
was observed on hardware. [Jack initialization](/home/sasha/linux-
cve/sound/soc/soc-card.c:30) · [CPCAP status mask](/home/sasha/linux-
cve/sound/soc/codecs/cpcap.c:1518) · [OF reference
contract](/home/sasha/linux-cve/drivers/of/base.c:888) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `f6cdf2d3445d` introduced the per-bind private allocation,
and `b305d8c21cf9` carried it into the component API. Both first
appeared in v4.17. `5b4288792ff2` added the managed VAUDIO lookup and
`7ed1b265021d` added jack detection, both managed IRQs, and wake-only
removal. Both first appeared in v6.15. All four commits are ancestors of
local `HEAD`. |
| 3.2 Fixes target | The message has no `Fixes:` trailer. Blame, the
introducing commits, and release-tag ancestry establish the history
directly. |
| 3.3 File history | The latest local CPCAP changes concern voice DAI
format and modem support. The upstream parent also has `feb853ce5190`, a
DAI-format declaration outside the affected functions. A later cleanup,
`8afbacbcaebc`, removes a redundant driver-data setter introduced by the
candidate. |
| 3.4 Author | Chancel Liu is a recurring ASoC contributor. The scoped
author log includes WM8962 resource-lifetime work and CS42L52/CS42L56
rebind fixes. Mark Brown, the committer and final signatory, is a listed
ASoC maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:25662) |
| 3.5 Dependencies | The candidate is independently applicable. It uses
APIs present in v7.3.6, and neither the DAI-format change nor the later
setter cleanup is required. The exact patch passed the local apply and
object-build checks. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the committed patch by
patch ID. It found v1 on September 21 and v2 on September 23, 2026. V2
was the latest revision found. The cover letter attributes the CPCAP
subject-prefix change to Cezary Rojewski. The retrieved v2 thread
contained no direct CPCAP objection or stable nomination. [V1
submission](https://lists.openwall.net/linux-kernel/2026/09/21/1427) ·
[V2 cover letter](https://lists.openwall.net/linux-
kernel/2026/09/23/611) |
| 4.2 Review | Original recipients included ASoC maintainers Mark Brown
and Liam Girdwood, ALSA maintainers Jaroslav Kysela and Takashi Iwai,
and the `linux-sound` and `linux-kernel` lists. Brown confirmed upstream
application. The commit carries no formal `Reviewed-by` or `Tested-by`
trailer. [Maintainer reply](https://lists.openwall.net/linux-
kernel/2026/09/23/2588) |
| 4.3 Bug report | The link identifies the patch submission. The author
explicitly reported testing the underlying lifetime pattern on
**WM8962** and deriving the individual codec fixes by inspection. CPCAP
hardware testing, an independent CPCAP incident, and the number of
affected users remain unverified. [Author’s testing
statement](https://lists.openwall.net/linux-kernel/2026/09/23/611) |
| 4.4 Series | CPCAP is patch **1 of 21**. The remaining patches target
other codecs. DA7218 has a similar IRQ-lifetime fix in patch 2. Its
changes are independent of CPCAP. [Series
overview](https://lists.openwall.net/linux-kernel/2026/09/23/611) ·
[DA7218 patch](https://lists.openwall.net/linux-kernel/2026/09/23/606) |
| 4.5 Stable history | I found no stable-specific technical discussion
in the retrieved replies or indexed searches. The direct stable-archive
query returned HTTP 403, so the archive-wide result is **unverified**.
It carries no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The three modified functions are the platform probe,
ASoC component probe, and ASoC component remove. Neither IRQ handler
changes. |
| 5.2 Callers | The platform bus invokes `cpcap_codec_probe()` through
`cpcap_codec_driver.probe`. ASoC invokes the other two through
`soc_codec_dev_cpcap`. In particular, when the component’s own probe
returns an error, `soc_probe_component()` has not yet marked it
successfully probed. Its driver `.remove` callback cannot be relied on
to unwind that error. [ASoC probe and error handling](/home/sasha/linux-
cve/sound/soc/soc-core.c:1442) |
| 5.3 Callees | Platform probe obtains VAUDIO and registers the
component. Component probe creates the card jack, initializes regmap,
reads the vendor, acquires both IRQs, resets the hardware, samples the
headset state, and enables wake. Both threaded handlers use component
data and can call `snd_soc_jack_report()`. ALSA frees the underlying
jack during card teardown. [CPCAP handlers](/home/sasha/linux-
cve/sound/soc/codecs/cpcap.c:1518) · [ALSA jack
release](/home/sasha/linux-cve/sound/core/jack.c:65) |
| 5.4 Reachability | The Motorola Mapphone device tree connects an
`audio-graph-card` to CPCAP. The graph driver registers the card, and
ASoC card binding probes its link components. Card unregister runs
component removal before freeing the ALSA card. This is a driver-
lifecycle path reachable through administrative bind/unbind. The sysfs
attributes are owner-write-only, mode `0200`. [Board
wiring](/home/sasha/linux-cve/arch/arm/boot/dts/ti/omap/motorola-
mapphone-common.dtsi:429) · [Graph registration](/home/sasha/linux-
cve/sound/soc/generic/audio-graph-card.c:606) · [Driver
attributes](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 5.5 Similar patterns | Local DA7218 also requests a managed IRQ on
`component->dev` during component probe. Local WM8994 shows a codec
precedent for explicitly requesting and freeing a threaded jack-
detection IRQ. [DA7218 request](/home/sasha/linux-
cve/sound/soc/codecs/da7218.c:2956) · [WM8994
release](/home/sasha/linux-cve/sound/soc/codecs/wm8994.c:4569) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. Its CPCAP probe contains all four affected acquisitions:
private storage, VAUDIO, headset IRQ, and mic-button IRQ. Its remove
callback only disables IRQ wake. [Local driver](/home/sasha/linux-
cve/sound/soc/codecs/cpcap.c:1606) |
| 6.2 Backport difficulty | **Clean apply.** All six hunks passed `git
apply --check --verbose` with a 15-line offset. I also applied the patch
to a temporary copy of the local file and compiled the driver object
with the relevant code enabled. |
| 6.3 Equivalent fix | The scoped history and the current function
bodies show no equivalent lifetime fix in this checkout. The necessary
error-path and removal releases are absent. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by reach. This changes the Motorola
CPCAP codec driver. It can determine whether the whole sound card binds
on affected hardware, but it changes no ASoC core behavior. |
| 7.2 Activity | The local codec directory is active. Its last 20
commits include IRQ-adjacent timer teardown, unbind, power-management,
and codec configuration fixes. CPCAP’s own history is comparatively
sparse. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_SND_SOC_CPCAP` with a CPCAP-
backed sound card. The local tree includes the platform device and board
descriptions for the named `hs` and `mb2` interrupts.
[Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:766) ·
[Hardware description](/home/sasha/linux-
cve/arch/arm/boot/dts/ti/omap/motorola-cpcap-mapphone.dtsi:70) |
| 8.2 Trigger | Card teardown while the codec device remains bound, or a
component-probe failure after at least one IRQ request succeeds. A
subsequent probe encounters the retained IRQ. Ordinary playback does not
perform these acquisitions. Trigger frequency in deployed systems and a
direct unprivileged lifecycle trigger are unverified. |
| 8.3 Severity | **HIGH for the handler/jack lifetime hazard.** The
retained handler can report to a freed jack. **MEDIUM for the
independently established functional failure:** the exclusive headset
IRQ conflicts on rebind, and the probe propagates `-EBUSY`, preventing
card registration. I found no observed CPCAP crash and do not use one to
justify the verdict. |
| 8.4 Trade-off | Substantial benefit for affected systems and low,
nonzero regression risk. The fix restores rebind and synchronously
releases handlers before jack destruction. The remaining concerns are
per-bind jack-status initialization, the platform-probe DT reference on
new failure exits, and the lack of hardware validation. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the exclusive
IRQ still registered after card removal, the ALSA jack’s shorter
lifetime, and the correctly paired error handling. The main evidence
against taking the patch verbatim is the retained button-status bit and
the additional platform-probe exits after the DT lookup. Hardware
behavior, field incidence, and complete stable-list history remain
unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS for the resource-lifetime fix.**
The patched driver object compiled. A test of the actual patched
component callbacks with mocked kernel services passed eight probe-
failure paths and two bind/remove cycles. CPCAP hardware operation
remains unverified. |
| Fixes a real user-affecting bug | **PASS.** A retained exclusive IRQ
blocks a subsequent sound-card bind. |
| Important issue | **PASS.** The sound card can become unavailable, and
interrupt handlers can outlive their ALSA jack. |
| Small and contained | **PASS on technical scope.** One driver, three
functions, 74 changed lines. The local rules also specify 100 lines with
context. The diff has 127 hunk-body lines with Git’s default three lines
of context and 96 with one line of context. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7) |
| No new features or APIs | **PASS.** The patch changes ownership and
cleanup using existing kernel interfaces. |
| Applies to the local tree | **PASS.** Clean application and targeted
object compilation against v7.3.6. |

**9.3 Record:** No exception category applies. This qualifies as a
driver resource-lifetime and availability fix.

**9.4 Record:** The verified rebind failure alone warrants backporting
to v7.3.6. For the backport, I would explicitly clear
`cpcap->jack.status` before creating the new card jack and balance the
child-node reference on the new platform-probe failure paths.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject with a path-limited `git log` on
`origin/master`. `git show` verified the SHA, full message, author,
committer, and three trailers. |
| 2 | `git show --numstat --patch` verified the file, counts, six hunks,
IRQ flags, callback cookie, and unwind order. Read the jack
initialization, masked status update, IRQ release contract, and OF
child-node lookup to check the stated risks. |
| 3 | Ran line-limited `git blame`, inspected the introducing commits
and later setter cleanup, and checked release boundaries and local
ancestry with `git merge-base --is-ancestor`. Read path-limited file and
author histories and the ASoC maintainer entry. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Parsed the
28-message v2 mbox, including the cover letter and maintainer reply. The
mail and commit have identical patch ID
`501416bd19ff816ec5f78f342228b8ae47cb07db`. Direct archive fetches
returned 403 or 503 on some requests. The saved thread and public
mailing-list mirrors verified the submission and testing statement. |
| 5 | Traced callback registration, bind, failed probe, unregister, IRQ
ownership, and ALSA jack destruction in local source. Checked the board
graph, sysfs permissions, and DA7218/WM8994 comparisons. Semcode was
unavailable, so I used scoped source searches and direct reads. |
| 6 | Verified the version with `git describe HEAD` and the Makefile.
Compared the candidate parent with local `HEAD`, checked all hunks, and
applied them only to a temporary copy. The checkout’s default
configuration compiles out the OF-dependent path, so I repeated the
x86-64 object build with OF, regulator, and ASoC enabled for
compilation. `nm` confirmed all three callbacks and references to
`request_threaded_irq`, `free_irq`, and `devm_regulator_get`. The
checked-out driver remained unmodified. |
| 7 | Read the last 20 codec-directory commits, the CPCAP file history,
its Kconfig entry, and the MFD and board declarations. |
| 8 | Checked the non-shared IRQ conflict through `-EBUSY` and its
propagation through CPCAP and ASoC probe. The callback test checked
return values, IRQ ownership, reverse release, and wake-call balance. It
used mocked services and did not exercise hardware, interrupt
concurrency, or physical jack reporting. |
| 9 | Compared the evidence with the local stable rules and counted the
diff with both context widths. **Unverified:** CPCAP hardware testing,
field frequency, an observed crash, user-visible stale-button behavior,
and exhaustive stable-list coverage. |

**YES**

 sound/soc/codecs/cpcap.c | 74 ++++++++++++++++++++++++----------------
 1 file changed, 45 insertions(+), 29 deletions(-)

diff --git a/sound/soc/codecs/cpcap.c b/sound/soc/codecs/cpcap.c
index fc41e1547bdae..c89d97a95d10d 100644
--- a/sound/soc/codecs/cpcap.c
+++ b/sound/soc/codecs/cpcap.c
@@ -1607,21 +1607,12 @@ static int cpcap_soc_probe(struct snd_soc_component *component)
 {
 	struct platform_device *pdev = to_platform_device(component->dev);
 	struct snd_soc_card *card = component->card;
-	struct cpcap_audio *cpcap;
+	struct cpcap_audio *cpcap = dev_get_drvdata(component->dev);
 	int err;
 
-	cpcap = devm_kzalloc(component->dev, sizeof(*cpcap), GFP_KERNEL);
-	if (!cpcap)
-		return -ENOMEM;
-
 	snd_soc_component_set_drvdata(component, cpcap);
 	cpcap->component = component;
 
-	cpcap->vaudio = devm_regulator_get(component->dev, "VAUDIO");
-	if (IS_ERR(cpcap->vaudio))
-		return dev_err_probe(component->dev, PTR_ERR(cpcap->vaudio),
-				     "Cannot get VAUDIO regulator\n");
-
 	err = snd_soc_card_jack_new(card, "Headphones",
 				    SND_JACK_HEADSET | SND_JACK_BTN_0,
 				    &cpcap->jack);
@@ -1645,13 +1636,13 @@ static int cpcap_soc_probe(struct snd_soc_component *component)
 	if (cpcap->hsirq < 0)
 		return cpcap->hsirq;
 
-	err = devm_request_threaded_irq(component->dev, cpcap->hsirq, NULL,
-					cpcap_hs_irq_thread,
-					IRQF_TRIGGER_RISING |
-					IRQF_TRIGGER_FALLING |
-					IRQF_ONESHOT,
-					"cpcap-codec-hs",
-					component);
+	err = request_threaded_irq(cpcap->hsirq, NULL,
+				   cpcap_hs_irq_thread,
+				   IRQF_TRIGGER_RISING |
+				   IRQF_TRIGGER_FALLING |
+				   IRQF_ONESHOT,
+				   "cpcap-codec-hs",
+				   component);
 	if (err) {
 		dev_warn(component->dev, "no HS irq%i: %i\n",
 			 cpcap->hsirq, err);
@@ -1659,25 +1650,27 @@ static int cpcap_soc_probe(struct snd_soc_component *component)
 	}
 
 	cpcap->mb2irq = platform_get_irq_byname(pdev, "mb2");
-	if (cpcap->mb2irq < 0)
-		return cpcap->mb2irq;
-
-	err = devm_request_threaded_irq(component->dev, cpcap->mb2irq, NULL,
-					cpcap_mb2_irq_thread,
-					IRQF_TRIGGER_RISING |
-					IRQF_TRIGGER_FALLING |
-					IRQF_ONESHOT,
-					"cpcap-codec-mb2",
-					component);
+	if (cpcap->mb2irq < 0) {
+		err = cpcap->mb2irq;
+		goto err_free_hsirq;
+	}
+
+	err = request_threaded_irq(cpcap->mb2irq, NULL,
+				   cpcap_mb2_irq_thread,
+				   IRQF_TRIGGER_RISING |
+				   IRQF_TRIGGER_FALLING |
+				   IRQF_ONESHOT,
+				   "cpcap-codec-mb2",
+				   component);
 	if (err) {
 		dev_warn(component->dev, "no MB2 irq%i: %i\n",
 			 cpcap->mb2irq, err);
-		return err;
+		goto err_free_hsirq;
 	}
 
 	err = cpcap_audio_reset(component, false);
 	if (err)
-		return err;
+		goto err_free_mb2irq;
 
 	cpcap_hs_irq_thread(cpcap->hsirq, component);
 
@@ -1685,6 +1678,13 @@ static int cpcap_soc_probe(struct snd_soc_component *component)
 	enable_irq_wake(cpcap->mb2irq);
 
 	return 0;
+
+err_free_mb2irq:
+	free_irq(cpcap->mb2irq, component);
+err_free_hsirq:
+	free_irq(cpcap->hsirq, component);
+
+	return err;
 }
 
 static void cpcap_soc_remove(struct snd_soc_component *component)
@@ -1693,6 +1693,9 @@ static void cpcap_soc_remove(struct snd_soc_component *component)
 
 	disable_irq_wake(cpcap->hsirq);
 	disable_irq_wake(cpcap->mb2irq);
+
+	free_irq(cpcap->mb2irq, component);
+	free_irq(cpcap->hsirq, component);
 }
 
 static int cpcap_set_bias_level(struct snd_soc_component *component,
@@ -1739,11 +1742,24 @@ static int cpcap_codec_probe(struct platform_device *pdev)
 {
 	struct device_node *codec_node =
 		of_get_child_by_name(pdev->dev.parent->of_node, "audio-codec");
+	struct cpcap_audio *cpcap;
+
 	if (!codec_node)
 		return -ENODEV;
 
 	pdev->dev.of_node = codec_node;
 
+	cpcap = devm_kzalloc(&pdev->dev, sizeof(*cpcap), GFP_KERNEL);
+	if (!cpcap)
+		return -ENOMEM;
+
+	cpcap->vaudio = devm_regulator_get(&pdev->dev, "VAUDIO");
+	if (IS_ERR(cpcap->vaudio))
+		return dev_err_probe(&pdev->dev, PTR_ERR(cpcap->vaudio),
+				     "Cannot get VAUDIO regulator\n");
+
+	platform_set_drvdata(pdev, cpcap);
+
 	return devm_snd_soc_register_component(&pdev->dev, &soc_codec_dev_cpcap,
 				      cpcap_dai, ARRAY_SIZE(cpcap_dai));
 }
-- 
2.53.0

