Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873504;
	b=eUCqY6b5RdbUETHtrcjyNMBmJncr6DZF/D6tUOiQq1C+ti/S3lCQHvf07/AVnOezmFCr
	 0SZXDdlFXhUBVA+tR2+R3++hxcuNsLQu09SVpudSwrNB5PzoEf1fRdOhMhxYlyS4GhpVJ
	 dOzSZBmH3D6sciCVqCA9s2oULo3aV+y3vU5OAxjVvruaHJScbpveX/k9E0p21a1WbKtkm
	 khVcC9eQwmZo6rsDAmollyzEMGFFTKKJuI3D0Mf2+bSMNVKGV7QQXdKU3XafNcH9sqr0Y
	 RSFVpXSf19/RflsjAXIN6TCgNyWUaFbgxvZzMAFlYXXk+FPrd8H2wguMa7hnMkBMw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DRSnaNokDr8lVHKupZzrnQtG/BZycR8K8Q0iV0KJq20=;
	b=EDL8lB2aRB5rRcNfKGHBBhM4gjUjXG7v8sLY2X91BwzBAZQak2AYhONEAzt5i6IQINVp
	 7LWgv3GIteUFLPsN37EBMA8p6nqiFcs10d5MQXAmhuoB6FhjgA13Tuaz9ovW3B5XYNJ8g
	 NvLwysxnZt6GwzGX/GBOvoHo4FiK1EaVCAnJJs4dx7Lbv0d/umLJ+xGQQ0pXK8IZJ3Ykm
	 fUW9foBESZGylHkHa3Uk5jfofyw/KEhKnFHcJluGGKOj2XVKyhS+QsC8ntDQSD1Ont5Ih
	 qYM/kxc7zm2ic0Zkj1827TBOifmMGN2jYYDGh/0TuTFa6rCrZmNjw87YEeruxOGJPng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNBl5arY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF03660894CB;
	Mon, 21 Dec 2026 17:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNBl5arY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5312B1F000D9;
	Mon, 21 Dec 2026 17:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873503;
	bh=DRSnaNokDr8lVHKupZzrnQtG/BZycR8K8Q0iV0KJq20=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNBl5arYz6j+wUdQ4tXKxoQLZojXcsqLash7SUrxeGVNWcWXVKc83NqUncEkpAjpT
	 VqmGLIt3jbetmH+49pWM8OP1+WLMJcjBxK3IC09d9IKB/yjGKKDxZP/IiV80HMKPkh
	 /sP5tVbJwIeMUgWfRWGVHpgHRqvQdY7XEzPPrstOl2/OEWCOKe3RC4PuaW0Eqa1WUL
	 BjztAgG71q1nfQru9Szap58iMS9RWMr6N+N2WtI18fJdj3dX97lyh7fyDFWVuPPCwt
	 J8gjuC969gE45P+W5coy56j3x3/60Cv3ugXVPAhF+QoqfolcN4i1RXa3P5yQOlXwtV
	 UgYDWPm4/NqzQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	james.schulman@cirrus.com,
	david.rhodes@cirrus.com,
	tanureal@opensource.cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: cs42l52: Fix beep input device leak on card re-bind
Date: Mon, 21 Dec 2026 11:51:20 -0500
Message-ID: <20261221171316.1184659-165-sashal@kernel.org>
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

[ Upstream commit 115a5655bcbbcc79536c00fe07a5ffeffb3ac296 ]

cs42l52 allocates its beep input device with devm_input_allocate_device()
from the ASoC component probe, but the associated devres cleanup is tied
to the underlying I2C device, while cs42l52_free_beep() on the component
remove path only clears the cs42l52->beep pointer.

The input device is only leaked when the sound card is unregistered and
re-registered while the I2C device stays bound. On that path the
component probe runs again and allocates and registers a new input
device every time, leaking the previous one and its sysfs/input node.

Allocate the beep device with input_allocate_device() and pair it with
the component lifecycle: input_free_device() on registration failure and
input_unregister_device() in cs42l52_free_beep().

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260913101531.2787654-6-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `115a5655bcbb` to the checked-out v7.3.6 tree, with one
teardown-order adjustment.** Each successful card rebind leaves another
CS42L52 beep input device registered while the I2C codec stays bound.
The patch fixes that leak. For this tree, remove the `beep` attribute,
unregister the input device, then call `cancel_work_sync()` before
clearing the pointer. Unregistering can itself invoke the codec’s sound-
event callback and queue beep work. [Local driver](/home/sasha/linux-
cve/sound/soc/codecs/cs42l52.c:1035) · [Input close
path](/home/sasha/linux-cve/drivers/input/input.c:699)

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: cs42l52`. Action `Fix`. The stated
purpose is to release the beep input device when its sound card is
unbound. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>` · `Link:
https://patch.msgid.link/20260913101531.2787654-6-
chancel.liu@oss.nxp.com` · `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete commit trailers. A
separate review appears in the mail thread. |
| 1.3 Body | The author identifies two different lifetimes. Component
probe registers the input device on every card bind, while devres
releases it on I2C device teardown. The reported symptom is an
accumulating input device and sysfs node. The message gives no affected
version or crash trace. |
| 1.4 Additional fix | The leak is explicit. Reading the diff reveals a
second correction. Failed input registration previously cleared
`cs42l52->beep` and continued to create a writable attribute whose
callback uses that pointer. The new early return prevents publication of
that attribute. [Beep attribute and registration](/home/sasha/linux-
cve/sound/soc/codecs/cs42l52.c:980) |

### Phase 2 · Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/cs42l52.c`, with **7
insertions and 2 deletions** across `cs42l52_init_beep()` and
`cs42l52_free_beep()`. |
| 2.2 Three hunks | **Probe:** switch from managed to ordinary input
allocation. **Registration failure:** free the unregistered device,
clear the pointer, log the failure, and return before creating the
attribute. **Removal:** unregister a successfully registered device
before clearing the pointer. |
| 2.3 Mechanism | Clearing the driver’s pointer leaves the input core
registration intact. `input_unregister_device()` disconnects the
handlers and removes the registered device. `input_free_device()` is the
documented counterpart when registration fails. [Input ownership
contract](/home/sasha/linux-cve/drivers/input/input.c:2363) |
| 2.4 Quality | The ownership fix is small and follows the input API.
The submitted removal hunk still cancels work **before** unregistering.
During disconnect, evdev can close the device, and the input core can
call the codec to turn off active sound feedback. That callback
schedules `beep_work`. Moving cancellation immediately after unregister,
inside the non-NULL guard, drains that work and also avoids cancelling
an uninitialized work item after allocation failure. [evdev
cleanup](/home/sasha/linux-cve/drivers/input/evdev.c:1323) · [Sound
feedback teardown](/home/sasha/linux-cve/drivers/input/input.c:599) ·
[Codec callback](/home/sasha/linux-cve/sound/soc/codecs/cs42l52.c:974) |

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 Origin | Blame attributes the current allocation line to the 2018
component conversion, `9665a74944b3`. The actual lifetime change was
**`e958f8b806c3`**, which adopted devm allocation and deleted explicit
unregister. It first appeared in **v3.9**, verified by ancestry against
v3.8 and v3.9-rc1. The earlier driver unregistered the device before
cancelling work. |
| 3.2 Introducing commit | There is no `Fixes:` trailer. The introducing
diff was identified independently, and `git merge-base --is-ancestor`
confirmed it is in local `HEAD`. |
| 3.3 Related history | The latest local driver change, `8b08b98796d2`,
corrects the noise-gate switch bit. Earlier DAPM, GPIO, and component
conversions leave the beep ownership mismatch present. |
| 3.4 Author | Chancel Liu has multiple prior ASoC changes in local
history, including component setup in `fsl-asoc-card` and `cs42xx8`
codec work. The listed Cirrus codec maintainers are David Rhodes and
Richard Fitzgerald. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:6245) |
| 3.5 Prerequisites | The candidate was submitted in a six-patch series.
The other five patches change other codec drivers. The CS42L52 change
uses input APIs already available here and builds independently. |

### Phase 4 · Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch ID to **v1,
patch 5/6**, submitted September 13, 2026. Charles Keepax gave this
specific patch `Reviewed-by`. `b4` found one revision. The retrieved
thread contains no objection or reviewer stable nomination.
[Submission](https://lore.kernel.org/linux-
sound/20260913101531.2787654-6-chancel.liu@oss.nxp.com/) · [Keepax’s
review](https://lore.kernel.org/linux-
sound/aqftzJeCiARDtRiS@opensource.cirrus.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that ASoC maintainers Mark
Brown and Liam Girdwood, Cirrus maintainers David Rhodes and Richard
Fitzgerald, Charles Keepax, `linux-sound`, and the Cirrus patches list
received it. Brown signed off on the commit. |
| 4.3 Bug report and testing | The commit links to the submission. The
cover letter explicitly reports hardware verification on **WM8962**. I
found no CS42L52 hardware test, separate user report, sanitizer report,
or affected-user count in the retrieved thread. [Series cover
letter](https://lore.kernel.org/linux-
sound/20260913101531.2787654-1-chancel.liu@oss.nxp.com/) |
| 4.4 Series | WM8962 and CS42L56 have analogous beep changes. The other
patches address regulator notifier lifetimes. The notifier warning in
the cover letter belongs to that separate issue. |
| 4.5 Stable discussion | The targeted stable-list search returned no
messages. Direct archive requests also encountered access errors, so a
separate stable discussion remains unverified. |

### Phase 5 · Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The two modified functions are the codec-local beep
initialization and removal helpers. |
| 5.2 Callers | `cs42l52_probe()` calls the initializer.
`cs42l52_remove()` calls the removal helper. Both are registered ASoC
component callbacks. [Callback registration](/home/sasha/linux-
cve/sound/soc/codecs/cs42l52.c:1047) |
| 5.3 Callees | Initialization allocates and registers the input device,
then creates the codec’s `beep` attribute. Removal deletes the
attribute, handles pending work, and disables the hardware beep. The
patch adds input-device cleanup to the failure and removal paths. |
| 5.4 Reachability | Card registration reaches `snd_soc_bind_card()`,
link-component probing, and the codec probe. Card unregistration reaches
`snd_soc_unbind_card()`, link-component removal, and the codec remove
callback. The codec’s component is registered separately against the I2C
client device. These paths establish how a card rebind can repeat probe
while the I2C parent remains bound. [ASoC card
lifecycle](/home/sasha/linux-cve/sound/soc/soc-core.c:1995) · [I2C
component registration](/home/sasha/linux-
cve/sound/soc/codecs/cs42l52.c:1217) |
| 5.5 Siblings | Local `cs42l56.c` and `wm8962.c` both contain the
managed beep allocation and pointer-only removal pattern described in
the series. |

### Phase 6 · Local applicability

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned **`v7.3.6`** at
`1a0388846138`. The Makefile agrees. The managed allocation and missing
unregister are present in the checkout. [Allocation](/home/sasha/linux-
cve/sound/soc/codecs/cs42l52.c:1003) · [Removal](/home/sasha/linux-
cve/sound/soc/codecs/cs42l52.c:1039) |
| 6.2 Application | `git apply --check` passed. The only difference
between the upstream parent’s driver and the local file is the unrelated
noise-gate bit. Both the submitted patch and the adjusted teardown
compiled as driver objects against the local tree. |
| 6.3 Equivalent fixes | The candidate is outside local `HEAD` ancestry.
Inspection of the live removal path and path-limited history confirmed
that this tree has no equivalent unregister fix. |

### Phase 7 · Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL, driver-specific.** The change affects
the Cirrus CS42L52 ASoC codec. `CONFIG_SND_SOC_CS42L52` depends on I2C
and input support. [Codec Kconfig](/home/sasha/linux-
cve/sound/soc/codecs/Kconfig:1023) |
| 7.2 Activity | The latest 20 local ASoC codec commits include recent
control, power-management, clock, and unbind fixes. This particular
ownership bug predates that activity by many releases. |

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems with a bound CS42L52 codec and an ASoC card
using it. An attached evdev handler exposes an `eventN` device for each
registration. [evdev registration](/home/sasha/linux-
cve/drivers/input/evdev.c:1341) |
| 8.2 Trigger | Each successful card rebind while the I2C device stays
bound adds another registration. The leak requires no timing race.
Driver bind and unbind controls are owner-write-only (`0200`). I found
no ordinary unprivileged PCM operation that initiates this lifecycle.
Frequency in deployed systems is unverified. [Driver-core
controls](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 8.3 Severity | **MEDIUM for the demonstrated leak.** Old registrations
and their nodes accumulate until I2C teardown. The broken sysfs
registration-error path gives a second concrete reason to fix the
driver. No CS42L52 crash or system-wide exhaustion was verified. |
| 8.4 Trade-off | The benefit is concrete on every affected rebind.
Regression risk is low with unregister-before-cancel ordering. The
change is confined to this driver’s setup and teardown and introduces no
ABI or dependency. |

### Phase 9 · Synthesis

**9.1 Record:** The case for inclusion is the long-standing, repeatable
resource leak, the registration-error correction, independent review,
clean application, and successful object builds. The concerns are the
submitted teardown order and the lack of direct CS42L52 hardware
testing. The order can be corrected locally without expanding the
patch’s scope.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **FAIL as submitted** on teardown
ordering. The adjusted version compiled and passed focused ownership
tests. CS42L52 hardware behavior remains unverified. |
| 2. Fixes a real user-affecting bug | **PASS.** The old registered
input device survives card removal. |
| 3. Important issue | **PASS.** Repeated rebinds accumulate kernel
resources and user-visible input nodes. |
| 4. Small and contained | **PASS.** One driver, two helpers, `+7/−2`
upstream. |
| 5. No new features or APIs | **PASS.** It pairs existing allocation,
registration, and release APIs. |
| 6. Applies to the local tree | **PASS.** Exact diff applies cleanly.
The ordering adjustment also builds. |

**9.3 Record:** No exception category is needed. This qualifies as a
resource-lifetime bug fix.

**9.4 Record:** Include the ownership fix in v7.3.6 with the final work
cancellation after input unregister.

### Verification

- **Phase 1:** Matched the supplied subject, body, and complete trailers
  against `git show 115a5655bcbb`. Read `beep_store()` and the
  registration failure branch to verify the additional error-path
  finding.
- **Phase 2:** Checked the full diff, its `--numstat`, the input API
  contract, and `checkpatch.pl`. Traced unregister through evdev
  disconnect, input close, sound feedback, and the codec’s
  `schedule_work()` call. The workqueue documentation confirms that
  `cancel_work_sync()` permits a later enqueue. [Workqueue
  contract](/home/sasha/linux-cve/kernel/workqueue.c:4585)
- **Phase 3:** Ran targeted blame, path-limited pickaxe, file and author
  histories, and ancestry checks. Read the original driver, the managed-
  allocation conversion, and the later component conversion. An initial
  two-ref shorthand lookup failed; named-ref and path-limited lookups
  resolved the upstream commit and release ancestry.
- **Phase 4:** Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Read the 12-message thread, including the cover letter,
  Keepax’s review, and Brown’s reply. Direct web access failed, but `b4`
  retrieved the thread. The stable-only `lei` query returned no
  messages; direct stable archive queries returned HTTP 403/404.
- **Phase 5:** Used `git grep` and source inspection because semcode was
  unavailable. Checked the codec callbacks, card bind/unbind paths, I2C
  parent assignment, input registration and disconnect, and the two
  sibling drivers.
- **Phase 6:** Verified the tag, Makefile, local source, ancestry,
  parent-to-local diff, and clean patch application. Built both variants
  in temporary directories and confirmed the compiled upstream variant
  references the expected input release functions. The driver in the
  checkout was left untouched.
- **Phases 7–8:** Read `MAINTAINERS`, Kconfig, the latest 20 codec
  commits, driver-core bind permissions, and evdev node creation. The
  running environment exposed no CS42L52 I2C driver for a hardware
  rebind test.
- **Phase 9:** Checked the local stable rules. A temporary userspace
  harness ran the actual patched helpers with mocked input and sysfs
  operations. Both variants passed repeated bind/remove, input
  registration failure, and attribute creation failure. These tests
  verified ownership accounting. The teardown-order finding comes from
  the kernel call path. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:11)

**YES**

 sound/soc/codecs/cs42l52.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/cs42l52.c b/sound/soc/codecs/cs42l52.c
index c55ae3532682f..f99609b5f3b8a 100644
--- a/sound/soc/codecs/cs42l52.c
+++ b/sound/soc/codecs/cs42l52.c
@@ -1000,7 +1000,7 @@ static void cs42l52_init_beep(struct snd_soc_component *component)
 	struct cs42l52_private *cs42l52 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	cs42l52->beep = devm_input_allocate_device(component->dev);
+	cs42l52->beep = input_allocate_device();
 	if (!cs42l52->beep) {
 		dev_err(component->dev, "Failed to allocate beep device\n");
 		return;
@@ -1021,8 +1021,10 @@ static void cs42l52_init_beep(struct snd_soc_component *component)
 
 	ret = input_register_device(cs42l52->beep);
 	if (ret != 0) {
+		input_free_device(cs42l52->beep);
 		cs42l52->beep = NULL;
 		dev_err(component->dev, "Failed to register beep device\n");
+		return;
 	}
 
 	ret = device_create_file(component->dev, &dev_attr_beep);
@@ -1038,7 +1040,10 @@ static void cs42l52_free_beep(struct snd_soc_component *component)
 
 	device_remove_file(component->dev, &dev_attr_beep);
 	cancel_work_sync(&cs42l52->beep_work);
-	cs42l52->beep = NULL;
+	if (cs42l52->beep) {
+		input_unregister_device(cs42l52->beep);
+		cs42l52->beep = NULL;
+	}
 
 	snd_soc_component_update_bits(component, CS42L52_BEEP_TONE_CTL,
 			    CS42L52_BEEP_EN_MASK, 0);
-- 
2.53.0

