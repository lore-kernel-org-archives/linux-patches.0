Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873993;
	b=IVJ8+cbptcxDgWUj/zsH1SVWABlHu1N/qpyTL3ZsQ8IPP8Zn3xp3BjqvSWpRHlNEO49G
	 hYAi3OS/aVb+Vl05WoZ/uFIzRyecKnzLqn3nwy4iyv372GVM2zP/dAROKr4IfRg9631KR
	 WwASZVEKpAzxh2EpqLyCYOThMOMxZS0txWtDTs49GWPxtqlVC8yjQhpO3Kh/3V0HTeDNK
	 xsdazoemCPun/w+ZBut1oDhIypB6O81P3oPu8475yt3kSbpDnti3QmN3seKS7+JpFG1Kg
	 8tP6nbJaSvPA+Y4Idfhn3bCggQRRiZ2QtmN29s6ROQHwqkg0wJXUY2C7ULQRQVuPXyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DJzIs8bTBgDVdABiVTH50FXaxs6zo6vMgycCIOJQ7g8=;
	b=4eAB3pwPtn6urIDRUI87gD9QOvZjWWC98+uoJrzM/oBZPW8hoOMVBQ+Gxdzg2tJ6rAij
	 8PFyJifaU1HD7TKjACylyu7L+OEBJ7hJKRzYQ8DjCzg3AbZ7ewdKLE29/qLSTWWffINQX
	 PlYixfZIqJNkf64Tr8/ynP4AGZc/S//Btdi2gUwt78qFl9cmus+BOnjKH/r82zUU34/Mo
	 NugcQDOYM2SdLktX8DHwbyrVJTDZjxhsYWEzWpwymGN4YyMGd4KpDX8D9v04GCk6xq/EM
	 wbfEyZSfU56naYLc9a8Xjyz7krB4jNryDIlYjldP7Xke8pcqibCFliY3GloJDAP7cmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bswsny7L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260466074FA4;
	Mon, 21 Dec 2026 17:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bswsny7L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6BB91F000DC;
	Mon, 21 Dec 2026 17:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873993;
	bh=DJzIs8bTBgDVdABiVTH50FXaxs6zo6vMgycCIOJQ7g8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bswsny7LPnamd3VcT1ARXnSSyflTz1Wrlt/U2L860YEyQZYxHlu5mEUbZP+5hYlhr
	 LZraUwth7GXlBDMHUgo9lEJNvz/5saiROecT4g3/3i2QqjR7Tz1UsSAloL1h+z4Dqs
	 0bwGc/8ogjv0REsS+bUtU+UsiKeQ2UVOA32bPldvnvRfLOUaJZJ6vNe96205D0Eb5K
	 x4ORF4Q0vDiX1oCIbaiINANrcP1/Gl6zGOm+6rfjFSi7zKkEJMs5tGARnQN0vzHSQm
	 kQOgYn0riJ0oWchGnhN4WrDItMNOMyoTm90cywDyykLtcGhzsI0sQbMrZpzZeUhxuh
	 9p3H1JzHYAP+A==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: wm8962: Fix regulator notifier and beep leaks on card re-bind
Date: Mon, 21 Dec 2026 11:55:38 -0500
Message-ID: <20261221171316.1184659-423-sashal@kernel.org>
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

[ Upstream commit b9e5343ba72a07a12d364e8ba6874e2a8fb617c6 ]

wm8962 registers its regulator disable notifiers and allocates its beep
input device from the ASoC component probe, but the associated devres
cleanup is tied to the underlying I2C device.

These resources are only leaked when the sound card is unregistered and
re-registered while the I2C device stays bound. On that path the
component probe runs again and:

- re-registers the same notifier_block on the still-registered
  regulator notifier chain, which triggers

    notifier callback wm8962_regulator_event_N already registered
    WARNING: ... at kernel/notifier.c:23 notifier_chain_register

  and corrupts the chain.

- allocates and registers a new beep input device every time while
  wm8962_free_beep() only clears the pointer, leaking the previous
  input device and its sysfs/input node.

Fix both:
- Move the regulator notifier registration to wm8962_i2c_probe() so it
  runs once per I2C device bind.

- Allocate the beep device with input_allocate_device() and pair it
  with the component lifecycle: input_free_device() on registration
  failure and input_unregister_device() in wm8962_free_beep().

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260913101531.2787654-2-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `b9e5343ba72a` to the checked-out **v7.3.6** tree
(`1a0388846138`). Each successful WM8962 card re-bind can leave another
beep input device registered until the I²C codec detaches. The next
component probe also attempts to register the same regulator notifiers
again. The local driver matches the patch preimage byte for byte, the
patch applies cleanly, and the patched driver object compiles.

One claim in the commit message overstates the impact on this tree. The
notifier core detects the duplicate, warns, and returns `-EEXIST` before
modifying the chain. The input-device leak and repeated kernel warning
justify the backport on their own. [Local notifier duplicate
check](/home/sasha/linux-cve/kernel/notifier.c:22)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ASoC: wm8962` · `Fix` · Align regulator-notifier and
beep-device ownership with their respective lifetimes across card re-
bind. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>`, `Link:
https://patch.msgid.link/20260913101531.2787654-2-
chancel.liu@oss.nxp.com`, `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete commit trailers. The
mailing-list review is recorded separately in phase 4. |
| 1.3 Body | The author describes a sound card being unregistered and
registered again while the codec stays bound to I²C. The symptoms are a
duplicate-notifier warning and an additional registered input device.
The message supplies the warning site and identifies the device-lifetime
mismatch. It gives no affected version. |
| 1.4 Hidden fix | The two lifetime fixes are explicit. The diff also
fixes an error path omitted from the message: failed input registration
previously cleared `wm8962->beep` and continued to create the writable
`beep` attribute. Its store method passes that pointer to
`input_event()`. [Beep registration and sysfs
handler](/home/sasha/linux-cve/sound/soc/codecs/wm8962.c:3336) |

### Phase 2 — Diff and fix quality

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/wm8962.c`, with **28
additions and 24 deletions** across four existing functions. Most of the
notifier change moves the existing eight callback assignments and
registration loop. |
| 2.2 Hunk behavior | **1.** `wm8962_init_beep()` switches from I²C-
device-managed allocation to explicit input allocation. **2.** On
registration failure it frees the device, clears the pointer, and
returns before creating the attribute. **3.** `wm8962_free_beep()`
unregisters a successfully registered input device on component removal.
**4.** `wm8962_probe()` drops notifier registration. **5.**
`wm8962_i2c_probe()` performs it after regmap setup and device
identification. A registration error now takes the supply-disable unwind
path. |
| 2.3 Mechanism | The regulator callbacks use the codec-private regmap,
which already exists at the new registration site. Their lifetime can
therefore follow the I²C bind. The beep input device carries component
state and is created on each component probe, so its registration needs
to end at component removal. [Notifier callback](/home/sasha/linux-
cve/sound/soc/codecs/wm8962.c:98) · [Input ownership
rules](/home/sasha/linux-cve/drivers/input/input.c:2363) |
| 2.4 Quality and risk | The allocation, registration-failure, and
removal paths follow the input API. Two details matter for review.
First, a notifier registration failure, including `-ENOMEM`, now fails
codec probe where the old code logged and continued. Second, beep
teardown still cancels work before disconnecting the input device. The
event callback can queue work, so cancellation alone does not guarantee
a final drain while the input device remains registered. That ordering
concern predates the patch. [Regulator registration](/home/sasha/linux-
cve/drivers/regulator/devres.c:646) · [Beep event
callback](/home/sasha/linux-cve/sound/soc/codecs/wm8962.c:3312) · [Work
cancellation contract](/home/sasha/linux-cve/kernel/workqueue.c:4586) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `a2ce64750e07` converted beep allocation to
devres and removed explicit unregister, first released in **v3.9**.
`0bb423f2eaaf` converted notifier registration to devres and removed the
component-remove unregister loop, first released in **v5.1**. Both
commits are ancestors of local `HEAD`. Blame also identifies
`f4ee271709f0`, the later component-API conversion on the beep
allocation line. |
| 3.2 `Fixes` target | The candidate has no `Fixes:` trailer. The two
origins above were identified by blame and path-limited history, then
verified by inspecting their diffs. |
| 3.3 File history | The recent local WM8962 history includes mutex-
guard conversion, regcache error propagation, and DAI changes. The local
file still contains both lifetime mismatches. The candidate is patch 1
of 6. The five subsequent patches modify other codec files. |
| 3.4 Author | Chancel Liu has prior WM8962 work, including
`3ca507bf9961` on clock-register updates, and other ASoC card-lifecycle
work including `de27e0cadcce`. The local `MAINTAINERS` entry lists Liam
Girdwood and signatory Mark Brown for ASoC. [ASoC
maintainers](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 Prerequisites | No prerequisite was identified. All called APIs
exist locally, the complete driver preimage matches, and the individual
patch compiles against this tree. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID.
Its revision search found v1, posted September 13, 2026, as patch 1/6.
The retrieved thread contains Charles Keepax’s `Reviewed-by` and Mark
Brown’s maintainer response. It contains no objection, requested
revision, or stable nomination for this patch. [Original submission](htt
ps://patch.msgid.link/20260913101531.2787654-2-chancel.liu@oss.nxp.com)
· [Keepax
review](https://lkml.iu.edu/hypermail/linux/kernel/2609.1/15384.html) |
| 4.2 Recipients | `b4 dig -w` confirmed Girdwood, Brown, Jaroslav
Kysela, Takashi Iwai, Cirrus recipients, `linux-sound`, and `linux-
kernel`. Keepax explicitly reviewed the WM8962 patch. [Original
recipients](https://lists.openwall.net/linux-kernel/2026/09/13/381) |
| 4.3 Bug report and testing | The author’s cover letter explicitly
reports verification on **WM8962**. The commit link leads to the patch
submission. The archive search found the series and its replies, with no
separate incident report or affected-user count. [Author’s cover
letter](https://lkml.iu.edu/2609.1/13343.html) |
| 4.4 Series dependencies | The siblings address notifier ownership in
WM8995, TLV320AIC31xx, and TLV320AIC3x, and beep ownership in CS42L52
and CS42L56. Their diffs are independent of WM8962. [Series
contents](https://lkml.iu.edu/2609.1/13343.html) |
| 4.5 Stable discussion | Searches scoped to the stable list ID and to
stable recipients found no matching discussion. Direct lore web access
failed, but `b4` retrieved the original thread and the mailing-list
mirrors corroborated it. Separate stable-list commentary remains
unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `wm8962_init_beep()`, `wm8962_free_beep()`,
`wm8962_probe()`, and `wm8962_i2c_probe()`. |
| 5.2 Callers | `wm8962_probe()` calls beep initialization.
`wm8962_remove()` calls beep cleanup. Both are ASoC component callbacks.
The I²C core separately invokes `wm8962_i2c_probe()` through the
registered I²C driver. These are probe/remove paths. [Component
callbacks](/home/sasha/linux-cve/sound/soc/codecs/wm8962.c:3587) · [I²C
driver](/home/sasha/linux-cve/sound/soc/codecs/wm8962.c:4013) |
| 5.3 Callees | The regulator helper registers on a blocking notifier
chain and attaches successful cleanup to the consumer device. The input
core publishes each successfully registered device and unregisters a
managed device when its owner detaches. Clearing the driver’s pointer
releases neither registration. [Regulator devres](/home/sasha/linux-
cve/drivers/regulator/devres.c:646) · [Input
registration](/home/sasha/linux-cve/drivers/input/input.c:2436) |
| 5.4 Reachability | The local Freescale machine driver supports
`fsl,imx-audio-wm8962` and registers its card against the platform
device. ASoC card unbind removes the component from the card. A
subsequent card bind probes it again. The codec’s I²C device can stay
bound throughout. The driver-core manual bind/unbind attributes have
mode `0200`. [Machine driver](/home/sasha/linux-cve/sound/soc/fsl/fsl-
asoc-card.c:1374) · [ASoC card teardown](/home/sasha/linux-
cve/sound/soc/soc-core.c:1944) · [Driver-core
permissions](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 5.5 Similar patterns | Local source searches confirmed the same
managed beep-allocation pattern in CS42L52 and CS42L56 and managed
notifier calls in the three sibling regulator drivers. |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` reports `v7.3.6`, confirmed by
the Makefile. Local WM8962 still allocates the managed beep device at
line 3358, clears its pointer at line 3396, and registers managed
notifiers from component probe at line 3546. [Beep
allocation](/home/sasha/linux-cve/sound/soc/codecs/wm8962.c:3358) ·
[Beep removal](/home/sasha/linux-cve/sound/soc/codecs/wm8962.c:3396) ·
[Notifier registration](/home/sasha/linux-
cve/sound/soc/codecs/wm8962.c:3546) |
| 6.2 Backport difficulty | **Clean apply.** The local blob and
candidate preimage are both `8a9598161b357`. `git apply --check
--verbose` succeeded. An isolated build of the patched `wm8962.o`
succeeded with ASoC, WM8962, input, I²C, and regulator support enabled.
|
| 6.3 Equivalent fix | Path-limited history and direct source inspection
found no equivalent local fix. The checkout’s default `.config` disables
ASoC, so the compile check explicitly enabled the affected configuration
in a temporary build directory. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, specific to the WM8962 ASoC codec
driver. The patch changes no ASoC, regulator, or input core code. [Codec
configuration](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:2679) |
| 7.2 Activity | The last 20 local `sound/soc/codecs` commits include
October 2026 fixes for powerdown GPIOs, runtime-PM unbind, clocking, and
timer removal. This driver’s two ownership conversions date back
substantially further, as established in phase 3. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems using a WM8962 codec. Its driver depends
on I²C and input. The duplicate-notifier warning additionally requires
regulator support. With regulator support disabled, the notifier helper
is a successful stub. [Codec Kconfig](/home/sasha/linux-
cve/sound/soc/codecs/Kconfig:2679) · [Regulator stub](/home/sasha/linux-
cve/include/linux/regulator/consumer.h:608) |
| 8.2 Trigger | Card unbind/re-bind while the I²C device stays attached.
Each additional successful beep registration leaves another device
behind in the old code. This requires a lifecycle transition beyond
ordinary playback. I verified an administrator-accessible route.
Unprivileged reachability and field frequency are unverified. |
| 8.3 Severity | **MEDIUM for the demonstrated re-bind failure:**
persistent extra input devices and a repeatable kernel warning. The
separate registration-error path can expose a sysfs handler with a null
input pointer, a higher-consequence defect established by inspection. I
found no corresponding crash report. The duplicate-notifier branch
returns before changing chain links. [Input pointer
use](/home/sasha/linux-cve/drivers/input/input.c:391) · [Notifier
guard](/home/sasha/linux-cve/kernel/notifier.c:22) |
| 8.4 Risk–benefit | **Moderate benefit, low regression risk.** The fix
removes a recurring device leak and warning on affected hardware. The
main behavior change to weigh is failure of I²C probe if notifier setup
fails. The driver already has the supply-disable unwind, and devres
releases previously registered notifiers. [Probe
unwind](/home/sasha/linux-cve/sound/soc/codecs/wm8962.c:3885) · [Driver-
core cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594) |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** verified local lifetime mismatch, accumulating
registered devices, duplicate warning, additional error-path correction,
author-reported WM8962 verification, independent review, exact preimage,
clean application, and successful object build. **Against:** hardware-
specific scope, a card-lifecycle trigger, and stricter notifier-error
handling. **Unresolved:** field frequency, separate stable discussion,
and runtime behavior under concurrent beep activity during teardown. I
did not perform a local hardware test. |
| 9.2 Stable criteria | **1. Correct and tested — PASS** for the
targeted lifetime fixes, supported by the API contracts, author’s WM8962
verification, and local build. **2. Real user-visible bug — PASS**,
stale input registrations and kernel warnings. **3. Important issue —
PASS**, a repeatable resource leak and a separate unsafe error path.
**4. Small and contained — PASS**, one file and 52 changed lines, much
of it moved code. **5. No new features or APIs — PASS. 6. Applies to the
local tree — PASS**, exact preimage and clean apply. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:6) |
| 9.3 Exceptions | None needed. This qualifies as a driver bug fix under
the ordinary stable rules. |
| 9.4 Decision | Backport the standalone WM8962 change to v7.3.6. The
local evidence supports that decision without relying on notifier-chain
corruption or a security claim. |

### Verification

- **Phase 1.** Located the exact candidate by a path-limited subject
  search, read its full message and trailers, and compared its claims
  with the driver and notifier core.
- **Phase 2.** Read the complete diff and `--numstat`, the affected
  driver functions, the regulator callback and unwind, input
  registration/free contracts, and the workqueue cancellation contract.
  These establish the five hunk effects and both teardown and probe-
  error considerations.
- **Phase 3.** Ran targeted `git blame`, path-limited pickaxe, file
  history, function-name and author searches. Inspected both conversion
  diffs. `git merge-base --is-ancestor` confirmed both origins in `HEAD`
  and established the first-release boundaries using the adjacent
  release tags.
- **Phase 4.** Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read the
  12-message thread, including the cover letter, Keepax review, and
  Brown response. Direct web fetches failed. The original submission and
  review were independently readable in the mailing-list mirror.
  Separate stable-list queries returned no match.
- **Phase 5.** Semcode was unavailable. Searched the local sources and
  read the machine-driver, ASoC, I²C, regulator, input, sysfs, and
  workqueue call paths. Checked the five sibling drivers and compared
  their series diffs.
- **Phase 6.** Checked the tag, Makefile, `HEAD`, file history, preimage
  hash, and `git apply --check`. Built the candidate source in
  isolation, verified its postimage hash `ea984b81297ac`, confirmed the
  x86-64 object and its input/regulator symbol references, and checked
  that the tracked driver remained clean.
- **Phase 7.** Read codec Kconfig, Kbuild, and `MAINTAINERS`, and
  inspected the 20 most recent path-limited codec commits.
- **Phase 8.** Checked bind/unbind permissions, actual notifier and stub
  behavior, input publication and removal, the sysfs pointer use, and
  probe-failure cleanup. **Unverified:** local hardware reproduction, an
  unprivileged re-bind route, affected-user count, and a runtime crash.
- **Phase 9.** Compared the verified scope, behavior, test evidence, and
  applicability with the checked-out `Documentation/process/stable-
  kernel-rules.rst`.

**YES**

 sound/soc/codecs/wm8962.c | 52 +++++++++++++++++++++------------------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
index 4cfafb5e43a58..5e718eb7ccb75 100644
--- a/sound/soc/codecs/wm8962.c
+++ b/sound/soc/codecs/wm8962.c
@@ -3355,7 +3355,7 @@ static void wm8962_init_beep(struct snd_soc_component *component)
 	struct wm8962_priv *wm8962 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	wm8962->beep = devm_input_allocate_device(component->dev);
+	wm8962->beep = input_allocate_device();
 	if (!wm8962->beep) {
 		dev_err(component->dev, "Failed to allocate beep device\n");
 		return;
@@ -3376,8 +3376,10 @@ static void wm8962_init_beep(struct snd_soc_component *component)
 
 	ret = input_register_device(wm8962->beep);
 	if (ret != 0) {
+		input_free_device(wm8962->beep);
 		wm8962->beep = NULL;
 		dev_err(component->dev, "Failed to register beep device\n");
+		return;
 	}
 
 	ret = device_create_file(component->dev, &dev_attr_beep);
@@ -3393,7 +3395,10 @@ static void wm8962_free_beep(struct snd_soc_component *component)
 
 	device_remove_file(component->dev, &dev_attr_beep);
 	cancel_work_sync(&wm8962->beep_work);
-	wm8962->beep = NULL;
+	if (wm8962->beep) {
+		input_unregister_device(wm8962->beep);
+		wm8962->beep = NULL;
+	}
 
 	snd_soc_component_update_bits(component, WM8962_BEEP_GENERATOR_1, WM8962_BEEP_ENA,0);
 }
@@ -3525,34 +3530,12 @@ static void wm8962_free_gpio(struct snd_soc_component *component)
 static int wm8962_probe(struct snd_soc_component *component)
 {
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
-	int ret;
 	struct wm8962_priv *wm8962 = snd_soc_component_get_drvdata(component);
 	int i;
 	bool dmicclk, dmicdat;
 
 	wm8962->component = component;
 
-	wm8962->disable_nb[0].notifier_call = wm8962_regulator_event_0;
-	wm8962->disable_nb[1].notifier_call = wm8962_regulator_event_1;
-	wm8962->disable_nb[2].notifier_call = wm8962_regulator_event_2;
-	wm8962->disable_nb[3].notifier_call = wm8962_regulator_event_3;
-	wm8962->disable_nb[4].notifier_call = wm8962_regulator_event_4;
-	wm8962->disable_nb[5].notifier_call = wm8962_regulator_event_5;
-	wm8962->disable_nb[6].notifier_call = wm8962_regulator_event_6;
-	wm8962->disable_nb[7].notifier_call = wm8962_regulator_event_7;
-
-	/* This should really be moved into the regulator core */
-	for (i = 0; i < ARRAY_SIZE(wm8962->supplies); i++) {
-		ret = devm_regulator_register_notifier(
-						wm8962->supplies[i].consumer,
-						&wm8962->disable_nb[i]);
-		if (ret != 0) {
-			dev_err(component->dev,
-				"Failed to register regulator notifier: %d\n",
-				ret);
-		}
-	}
-
 	wm8962_add_widgets(component);
 
 	/* Save boards having to disable DMIC when not in use */
@@ -3742,6 +3725,27 @@ static int wm8962_i2c_probe(struct i2c_client *i2c)
 
 	regcache_cache_bypass(wm8962->regmap, false);
 
+	wm8962->disable_nb[0].notifier_call = wm8962_regulator_event_0;
+	wm8962->disable_nb[1].notifier_call = wm8962_regulator_event_1;
+	wm8962->disable_nb[2].notifier_call = wm8962_regulator_event_2;
+	wm8962->disable_nb[3].notifier_call = wm8962_regulator_event_3;
+	wm8962->disable_nb[4].notifier_call = wm8962_regulator_event_4;
+	wm8962->disable_nb[5].notifier_call = wm8962_regulator_event_5;
+	wm8962->disable_nb[6].notifier_call = wm8962_regulator_event_6;
+	wm8962->disable_nb[7].notifier_call = wm8962_regulator_event_7;
+
+	/* This should really be moved into the regulator core */
+	for (i = 0; i < ARRAY_SIZE(wm8962->supplies); i++) {
+		ret = devm_regulator_register_notifier(wm8962->supplies[i].consumer,
+						       &wm8962->disable_nb[i]);
+		if (ret != 0) {
+			dev_err(&i2c->dev,
+				"Failed to register regulator notifier: %d\n",
+				ret);
+			goto err_enable;
+		}
+	}
+
 	ret = wm8962_reset(wm8962);
 	if (ret < 0) {
 		dev_err(&i2c->dev, "Failed to issue reset\n");
-- 
2.53.0

