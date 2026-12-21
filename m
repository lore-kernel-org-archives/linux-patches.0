Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874697;
	b=dJgnUrUvwbQe49JxG2gTke2YEVxZVhva3ZhOW43XAzVzsd98JzVLJkAPs9xh2M8Npj3n
	 WW8hDCLE258lE61c2wZuW8q7Iap2QG1X00Sd7vPUJIV6MolnbQOc1TWTp9Ze0xyV64Dam
	 89uV4pO4BKGkp0qziBBi/uTOR8jBef4MwzZkBtjelAk/nxdMrXn6RbeirYJgRAvH8dlVs
	 d+j9DELvPrnI0J5lPk4btDpe2M2/KfJ8v8W7FUvat67LnBdj58RIfqIi5obBE+IfR0190
	 s54ytkEq11gnPb5qLWuZN0Knvu0cdDdNvn7N7cH2VU/0h16rVerhxBlWNB7SVQXJThg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=qQZFKRy46HOamuuoNCku7TVF/gssjzg0NeYn1fIJBy0=;
	b=yZycwS5Kr5ikXtn+mKl+h3tns37+NI+k7jGWAg0WiBpFpkxtutOOj/pORR4sWLG8abC2
	 A/vMPCA4SqOoAaWTdYZLLvSEkiXtBDm1ucrLtlfPimSIE8bw7XT/vnDa7FMIWEqcaPyoA
	 H5fMBdno2wrqhoY2sWhPDFzohZnjbWzONAOktT4Qyqni7qWxpDBrlG3Z8Q1RyujfIyYUq
	 IvOmoclHOILGsEfG+pN29Ki/Ykvwawa0vm7VfpfSvIYM2tdgxfjmPsu6TzKzt2x0YfGVh
	 cS1juS/jFR2d5BHufIZyij0qYyF52cmfl0EDvYe5rXB7WTMLGEyMwpqvvgztlWIgkIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R7V++/+n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CDB613D2D5;
	Mon, 21 Dec 2026 17:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7V++/+n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50AC1F000DE;
	Mon, 21 Dec 2026 17:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874697;
	bh=qQZFKRy46HOamuuoNCku7TVF/gssjzg0NeYn1fIJBy0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R7V++/+n6x2BaaQk6VeK8noST6KhYbUx8/mtg8pKZ8YwPvptVQnHHPeS8sywj3R2M
	 Onj4+Fe5/3kweE6L3GuedzgaPWAyaQE0VWXLaeD80204NG/OhUdrXgc6U1DPXDH6N1
	 +8tcqQLe8A5FSR5VHVkLllAf6EqNuPjII/2bzQ9Fy+rYldrI02jfv7j8Y7FXt9i0//
	 Dj9eOJ/0t+rjmMXt6xMjg+laygYoGMpet9RN9IrQptcACrVm6hwEaAa4DCbrdIEyz1
	 M+wUcQbaqWgWRE/Qfkfnh827pMYEP4LXrBg733kn+JJRSrp8PIYXasi2KALaumhIzM
	 x7Cyxa0MCpomA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	peter.ujfalusi@gmail.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: codecs: twl4030: Acquire board params and hs_extmute GPIO in the platform probe
Date: Mon, 21 Dec 2026 12:02:06 -0500
Message-ID: <20261221171316.1184659-811-sashal@kernel.org>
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

[ Upstream commit 99fff20db8ded3003e4d525d8db34f731316ea92 ]

The component .probe/.remove callbacks fire on ASoC card bind/unbind, but
component->dev is the underlying platform device whose devres is only
released on physical device removal. Resources allocated with
devm_*(component->dev, ...) in the component probe are therefore never
freed on card unbind, leaking one copy per bind/unbind cycle and leaking
the hs_extmute GPIO descriptor (which can also fail to be re-acquired on
re-bind).

The board parameters and the hs_extmute GPIO are pure hardware/device
level resources: they only depend on the physical device and the DT, not
on the ASoC component. Acquire them (together with the driver context)
in twl4030_codec_probe() using devm on the platform device, and hand the
context to the component through drvdata. Their devres lifetime then
correctly follows the device rather than the card bind/unbind, so no
explicit component .remove is needed. The component probe keeps only the
codec register initialisation that genuinely needs the component.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-5-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `99fff20db8de` to the checked-out Linux v7.3.6 tree.** Each
TWL4030 component probe allocates fresh private state and, when a DT
`codec` node exists, fresh board parameters. Card unbind releases
neither allocation while the codec platform driver stays bound. That
establishes the leak even on boards without an external mute GPIO. Where
the first bind acquires an exclusive mute GPIO, a second request can
also prevent the sound card from registering again.

The upstream patch applies without edits. I built the patched driver for
ARM OMAP and ran seven focused tests with mocked hardware interfaces.
Physical TWL4030 rebind remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: codecs: twl4030`. Verb `Acquire`. The
stated intent is to acquire board parameters and the headset mute GPIO
during platform probe. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>`, `Link:
https://patch.msgid.link/20260923061305.4041197-5-
chancel.liu@oss.nxp.com`, `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete trailers. There is no
reporter, tester, reviewer, acknowledgment, `Fixes:`, or stable trailer.
|
| 1.3 Body | The author identifies two symptoms across card rebinds:
retained allocations and possible failure to reacquire the GPIO. The
root cause is the difference between card and platform-driver lifetimes.
The message gives no affected version, crash trace, or hardware
reproduction. |
| 1.4 Hidden fix | The subject describes moving resource acquisition.
The body and the local code establish a resource leak with standalone
value as a fix. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/twl4030.c`, with 42
insertions and 21 deletions. Four existing functions change and one
static helper is added. |
| 2.2 Hunk behavior | **1.** `twl4030_get_board_params()` takes a device
and distinguishes an absent DT node from allocation failure (`-ENOMEM`).
**2.** New `twl4030_get_hw_params()` parses the board data, checks the
error, and requests the optional GPIO. **3.** The GPIO6 fallback logs
against the platform device. **4.** The helper stores the board
parameters, and `twl4030_init_chip()` reads them from private state.
**5.** The old assignment during register initialization disappears.
**6.** `twl4030_soc_probe()` reuses platform drvdata and runs chip
initialization. **7.** `twl4030_codec_probe()` allocates the private
state, reads the clock, acquires hardware resources, and publishes
drvdata before registering the component. |
| 2.3 Mechanism | The old component probe adds devres entries to the
codec platform device every time it runs. The patch acquires them once
per platform probe. GPIO errors, including deferral, propagate before
component registration. |
| 2.4 Quality and risk | The MFD parent initializes the clock and
publishes its drvdata before creating the codec child, so the earlier
clock read is valid. Register-cache initialization and offset
cancellation still run at card bind. The material behavior changes are
earlier GPIO6 mux programming and private state persisting across card
binds. The component drvdata reassignment is redundant but harmless.
[MFD probe ordering](/home/sasha/linux-
cve/drivers/mfd/twl4030-audio.c:244) · [ASoC drvdata
accessors](/home/sasha/linux-cve/include/sound/soc-component.h:362) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `f2b1ce4949d6` converted private state to devm and removed
its explicit free. `2d6d649a2e0f` added the devm-allocated DT data. Both
first appeared in v3.7. `178c169a30b0`, first in v6.16, introduced the
managed GPIO descriptor and removed the component callback that freed
the previous GPIO. All three are ancestors of local `HEAD`. |
| 3.2 `Fixes:` target | No such trailer. I inspected the introducing
changes identified by blame and verified their ancestry directly. |
| 3.3 Related history | `c68e7f5ba4fa` converted the driver to the
component API. `7adadfb06b98` reworked board parameters when legacy boot
support was dropped. The later upstream `80ffb82a72d8` removes the
redundant drvdata assignment and folds the probe wrapper into chip
initialization. It is optional cleanup. |
| 3.4 Author | Chancel Liu has prior local ASoC contributions, including
`d091132889c1` for FSL SAI resume and `9f86aea99256` for i.MX card
shutdown. `MAINTAINERS` lists Liam Girdwood and Mark Brown for ASoC.
Brown signed off on this change. |
| 3.5 Dependencies | The candidate uses helpers already available in
v7.3.6. The upstream DT property-type correction and DAI format changes
account for differences in the surrounding file. Neither is needed to
apply or compile this fix. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by patch ID.
It found v1 on September 21 and v2 on September 23, 2026. The commit
matches v2, the latest revision found. The cover letter attributes the
series-wide subject-prefix change to Cezary Rojewski. I found no
TWL4030-specific objection or stable nomination in the retrieved thread.
[Original patch](https://lists.openwall.net/linux-
kernel/2026/09/21/1370) · [v2 patch](https://lore.kernel.org/linux-
sound/20260923061305.4041197-5-chancel.liu@oss.nxp.com/) |
| 4.2 Review | `b4 dig -w` confirmed that both ASoC maintainers,
Jaroslav Kysela, Takashi Iwai, Charles Keepax, Oder Chiou, Cezary
Rojewski, `linux-sound`, and `linux-kernel` were included. Brown’s
series reply identifies this exact commit. There is no individual
`Reviewed-by:` for TWL4030. [Maintainer reply](https://lkml.rescloud.iu.
edu/hypermail/linux/kernel/2609.2/21297.html) |
| 4.3 Bug report | Liu explicitly says the TWL4030 finding came from
code analysis. The hardware used to confirm the broader lifetime pattern
was WM8962. No TWL4030 field report, hardware test, or affected-user
count was verified. [Series cover
letter](https://lkml.iu.edu/2609.2/19237.html) · [Earlier hardware
report](https://lists.openwall.net/linux-kernel/2026/09/13/380) |
| 4.4 Series | This is patch 4 of 21. The preceding patches address
CPCAP, DA7218, and TLV320AIC32x4. The TWL4030 change calls no helper
introduced by them and passed the standalone build. |
| 4.5 Stable discussion | The direct stable archive search returned HTTP
403, including on retry. A separate indexed search found no stable-
specific discussion. The complete stable-list history is unverified and
carries no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `twl4030_get_board_params`, `twl4030_get_hw_params`
(new), `twl4030_init_chip`, `twl4030_soc_probe`, and
`twl4030_codec_probe`. |
| 5.2 Callers | The platform driver invokes `twl4030_codec_probe()`.
After the patch, that calls `twl4030_get_hw_params()`, which calls
`twl4030_get_board_params()`. ASoC separately invokes
`twl4030_soc_probe()` through the component driver’s `.probe`, which
calls `twl4030_init_chip()`. |
| 5.3 Callees | The platform side uses managed allocation, DT node
lookup and put, optional GPIO acquisition, and component registration.
The card side initializes the register cache and programs the codec. In
gpiolib, an already-requested exclusive line returns `-EBUSY`. The
optional getter converts only `-ENOENT` to `NULL`, so it propagates
`-EBUSY`. [GPIO request](/home/sasha/linux-
cve/drivers/gpio/gpiolib.c:2595) · [Optional getter](/home/sasha/linux-
cve/drivers/gpio/gpiolib-devres.c:181) |
| 5.4 Reachability | The OMAP machine driver registers the card.
`snd_soc_bind_card()` probes link components and propagates a codec
probe failure. On unbind, ASoC shuts down DAPM and removes the component
from the card. Codec-device devres is released when the **codec platform
driver** detaches. The machine driver can therefore rebind while the
codec allocations remain live. [Machine driver](/home/sasha/linux-
cve/sound/soc/ti/omap-twl4030.c:261) · [Card
teardown](/home/sasha/linux-cve/sound/soc/soc-core.c:1944) · [Driver
detach](/home/sasha/linux-cve/drivers/base/dd.c:594) |
| 5.5 Similar patterns | The local TWL6040 component probe also
allocates private state with `devm_kzalloc(component->dev, ...)`. Its
implementation is independent of this patch. [TWL6040
probe](/home/sasha/linux-cve/sound/soc/codecs/twl6040.c:1096) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` reports `v7.3.6`, commit
`1a0388846138`. The checkout contains the per-bind private allocation,
DT allocation, and managed GPIO request. [Private
allocation](/home/sasha/linux-cve/sound/soc/codecs/twl4030.c:2155) ·
[Board allocation](/home/sasha/linux-cve/sound/soc/codecs/twl4030.c:226)
· [GPIO request](/home/sasha/linux-cve/sound/soc/codecs/twl4030.c:251) |
| 6.2 Backport difficulty | Clean application. `git apply --check
--verbose` accepted all seven hunks with line offsets only. I applied
the original diff to a temporary copy of the local source and built
`sound/soc/codecs/twl4030.o` with Clang for ARM `omap2plus_defconfig`,
with `CONFIG_SND_SOC_TWL4030=m`. |
| 6.3 Equivalent fixes | The local file history and current probe and
teardown code show no equivalent lifetime fix. Reversing the patch on
the compiled test source reproduced the `HEAD` file byte for byte. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** The change affects one ASoC codec
driver. A probe failure can still cost users of that codec their sound
card. |
| 7.2 Activity | The local `sound/soc/codecs/` history contains recent
GPIO, power-management, and clock fixes. The latest change to
`twl4030.c` itself before local `HEAD` was `00246ae603ef`, a DAPM API
conversion. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of cards backed by `CONFIG_SND_SOC_TWL4030`.
The local OMAP3 Beagle DT provides a concrete example with a `codec`
node and no mute GPIO. Its board-data allocation alone is sufficient for
the leak. [Beagle DT](/home/sasha/linux-
cve/arch/arm/boot/dts/ti/omap/omap3-beagle.dts:271) |
| 8.2 Trigger | A card binds again while the codec platform driver
remains attached. The verified manual bind/unbind sysfs attributes have
mode `0200`. No ordinary playback or unprivileged trigger was
established. Field frequency is unknown. [Driver bind
attributes](/home/sasha/linux-cve/drivers/base/bus.c:251) |
| 8.3 Severity | **MEDIUM overall.** Repeated binds retain kernel memory
until codec-driver detach. On a configuration that successfully acquires
an exclusive GPIO, the next bind can fail and leave the card
unavailable. The LogicPD DT declares `ti,hs_extmute_gpio`, but that
declaration alone does not establish successful descriptor lookup on
that board. The memory finding stands independently. [LogicPD
DT](/home/sasha/linux-cve/arch/arm/boot/dts/ti/omap/logicpd-som-
lv.dtsi:91) |
| 8.4 Trade-off | **Favorable.** The benefit is repeatable resource
ownership and reliable rebind where the GPIO is acquired. Regression
risk is low but nonzero because GPIO setup moves earlier and private
state survives rebind. Normal stream shutdown clears stream bookkeeping,
and card teardown disconnects streams and shuts down DAPM. Full hardware
behavior remains untested. [Codec shutdown](/home/sasha/linux-
cve/sound/soc/codecs/twl4030.c:1670) · [ALSA
disconnect](/home/sasha/linux-cve/sound/core/init.c:590) |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the verified
per-bind allocation with no corresponding card-unbind release. The
conditional GPIO failure increases the user impact. The clean standalone
ARM build and focused probe tests support the implementation. The
limitations are the absence of a physical TWL4030 rebind test, the
earlier mux programming, and the longer-lived runtime state. Hardware-
specific GPIO behavior and field incidence remain unresolved.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Ownership matches
acquisition frequency. The patched OMAP object built, and seven mocked
probe cases passed. Test coverage is limited to the build and probe
logic. |
| Fixes a real user-affecting bug | **PASS** | A second component probe
allocates again while the earlier devres entries remain on the same
platform device. |
| Important issue | **PASS** | Retained kernel resources and a
conditional failure to bring the sound card back after rebind. |
| Small and contained | **PASS** | One driver, 63 changed lines. The
standard three-line-context diff has 126 hunk-body lines, above the
local rules document’s 100-line wording. With one context line it has
92. |
| No new features or APIs | **PASS** | One file-local helper and changes
to existing probe responsibilities. |
| Applies to this tree | **PASS** | All seven hunks applied without
edits, and the resulting source compiled for the relevant ARM
configuration. |

**9.3 Record:** No exception category is needed. This is a resource-
lifetime fix in an existing driver.

**9.4 Record:** Backport the candidate as written to v7.3.6. The
verified allocation leak, local applicability, and limited scope justify
it independently of any mailing-list nomination or board-specific GPIO
failure.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited history and read `git show
99fff20db8de`. Confirmed the message and all three trailers. |
| 2 | Inspected all seven upstream hunks, counted changes and context,
compared the preimage with local `HEAD`, and checked the MFD clock setup
and component drvdata accessors. |
| 3 | Ran targeted blame, inspected the introducing and follow-up
commits, checked release boundaries with `merge-base --is-ancestor`, and
searched path-limited file and author histories. Confirmed the release
origins and independence of the later cleanup. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved thread,
cover letter, maintainer reply, and archived submissions. Some lore
requests returned 503, but the matched thread was retrieved. The direct
stable search remained unavailable after retry. |
| 5 | Traced registration, component probe, card teardown, device
detach, GPIO exclusivity, and the sibling codec through local source.
Confirmed the separate lifetimes and conditional `-EBUSY` propagation. |
| 6 | Checked `git describe`, the Makefile, ancestry, file history, and
a dry application. Built the patched ARM object in a temporary
directory. Confirmed its source by reversing the diff and comparing
against `HEAD`. The tracked checkout remained clean. |
| 7 | Checked `MAINTAINERS`, codec Kconfig and Makefile, and the last 20
local codec-subsystem commits. |
| 8 | Checked machine-driver registration, board DTs, sysfs modes, and
stream teardown. In a userspace harness using the patched probe bodies
and mocked interfaces, two component probes reused one allocation set
with an external GPIO, GPIO6 fallback, mute disabled, and no codec node.
Private allocation failure, board allocation failure, and GPIO deferral
each stopped registration with the expected error. |
| 9 | Compared the findings with the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7). Physical TWL4030 testing, field frequency, and exhaustive
stable-list coverage remain unverified. |

**YES**

 sound/soc/codecs/twl4030.c | 63 +++++++++++++++++++++++++-------------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/sound/soc/codecs/twl4030.c b/sound/soc/codecs/twl4030.c
index 9476cdfd4dde9..8c8be7f5112f7 100644
--- a/sound/soc/codecs/twl4030.c
+++ b/sound/soc/codecs/twl4030.c
@@ -215,21 +215,21 @@ twl4030_get_board_param_values(struct twl4030_board_params *board_params,
 }
 
 static struct twl4030_board_params*
-twl4030_get_board_params(struct snd_soc_component *component)
+twl4030_get_board_params(struct device *dev)
 {
 	struct twl4030_board_params *board_params = NULL;
 	struct device_node *twl4030_codec_node = NULL;
 
-	twl4030_codec_node = of_get_child_by_name(component->dev->parent->of_node,
+	twl4030_codec_node = of_get_child_by_name(dev->parent->of_node,
 						  "codec");
 
 	if (twl4030_codec_node) {
-		board_params = devm_kzalloc(component->dev,
+		board_params = devm_kzalloc(dev,
 					    sizeof(struct twl4030_board_params),
 					    GFP_KERNEL);
 		if (!board_params) {
 			of_node_put(twl4030_codec_node);
-			return NULL;
+			return ERR_PTR(-ENOMEM);
 		}
 		twl4030_get_board_param_values(board_params, twl4030_codec_node);
 		of_node_put(twl4030_codec_node);
@@ -238,21 +238,22 @@ twl4030_get_board_params(struct snd_soc_component *component)
 	return board_params;
 }
 
-static int twl4030_init_chip(struct snd_soc_component *component)
+static int twl4030_get_hw_params(struct device *dev,
+				 struct twl4030_priv *twl4030)
 {
 	struct twl4030_board_params *board_params;
-	struct twl4030_priv *twl4030 = snd_soc_component_get_drvdata(component);
-	u8 reg, byte;
-	int i = 0;
 
-	board_params = twl4030_get_board_params(component);
+	board_params = twl4030_get_board_params(dev);
+	if (IS_ERR(board_params))
+		return PTR_ERR(board_params);
 
 	if (board_params && board_params->hs_extmute) {
-		board_params->hs_extmute_gpio = devm_gpiod_get_optional(component->dev,
+		board_params->hs_extmute_gpio = devm_gpiod_get_optional(dev,
 									"ti,hs_extmute",
 									GPIOD_OUT_LOW);
 		if (IS_ERR(board_params->hs_extmute_gpio))
-			return dev_err_probe(component->dev, PTR_ERR(board_params->hs_extmute_gpio),
+			return dev_err_probe(dev,
+					     PTR_ERR(board_params->hs_extmute_gpio),
 					     "Failed to get hs_extmute GPIO\n");
 
 		if (board_params->hs_extmute_gpio) {
@@ -260,7 +261,7 @@ static int twl4030_init_chip(struct snd_soc_component *component)
 		} else {
 			u8 pin_mux;
 
-			dev_info(component->dev, "use TWL4030 GPIO6\n");
+			dev_info(dev, "use TWL4030 GPIO6\n");
 
 			/* Set TWL4030 GPIO6 as EXTMUTE signal */
 			twl_i2c_read_u8(TWL4030_MODULE_INTBR, &pin_mux,
@@ -272,6 +273,18 @@ static int twl4030_init_chip(struct snd_soc_component *component)
 		}
 	}
 
+	twl4030->board_params = board_params;
+
+	return 0;
+}
+
+static int twl4030_init_chip(struct snd_soc_component *component)
+{
+	struct twl4030_priv *twl4030 = snd_soc_component_get_drvdata(component);
+	struct twl4030_board_params *board_params = twl4030->board_params;
+	u8 reg, byte;
+	int i = 0;
+
 	/* Initialize the local ctl register cache */
 	tw4030_init_ctl_cache(twl4030);
 
@@ -291,8 +304,6 @@ static int twl4030_init_chip(struct snd_soc_component *component)
 	if (!board_params)
 		return 0;
 
-	twl4030->board_params = board_params;
-
 	reg = twl4030_read(component, TWL4030_REG_HS_POPN_SET);
 	reg &= ~TWL4030_RAMP_DELAY;
 	reg |= (board_params->ramp_delay_value << 2);
@@ -2154,15 +2165,9 @@ static struct snd_soc_dai_driver twl4030_dai[] = {
 
 static int twl4030_soc_probe(struct snd_soc_component *component)
 {
-	struct twl4030_priv *twl4030;
+	struct twl4030_priv *twl4030 = dev_get_drvdata(component->dev);
 
-	twl4030 = devm_kzalloc(component->dev, sizeof(struct twl4030_priv),
-			       GFP_KERNEL);
-	if (!twl4030)
-		return -ENOMEM;
 	snd_soc_component_set_drvdata(component, twl4030);
-	/* Set the defaults, and power up the codec */
-	twl4030->sysclk = twl4030_audio_get_mclk() / 1000;
 
 	return twl4030_init_chip(component);
 }
@@ -2184,6 +2189,22 @@ static const struct snd_soc_component_driver soc_component_dev_twl4030 = {
 
 static int twl4030_codec_probe(struct platform_device *pdev)
 {
+	struct twl4030_priv *twl4030;
+	int ret;
+
+	twl4030 = devm_kzalloc(&pdev->dev, sizeof(*twl4030), GFP_KERNEL);
+	if (!twl4030)
+		return -ENOMEM;
+
+	/* Set the defaults, and power up the codec */
+	twl4030->sysclk = twl4030_audio_get_mclk() / 1000;
+
+	ret = twl4030_get_hw_params(&pdev->dev, twl4030);
+	if (ret)
+		return ret;
+
+	platform_set_drvdata(pdev, twl4030);
+
 	return devm_snd_soc_register_component(&pdev->dev,
 				      &soc_component_dev_twl4030,
 				      twl4030_dai, ARRAY_SIZE(twl4030_dai));
-- 
2.53.0

