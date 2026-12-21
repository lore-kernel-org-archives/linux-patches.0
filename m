Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874261;
	b=N527qIUDVyaipZ0YzJ2nE6EEwOFi1riqYmzzKtuzDsz1RJcaO6YPx5h6deI4ntmIPAaE
	 eP3yebMNXatSHJNo2XafqA0aifW3YWseqdhGtIc/9f9/JF24czZAJ2pBdMF2C9mVqebXa
	 GGCGBRGqljdsGq8Tsak8efGwq8TXjOa219I+OngdCuZ6aQ1PDdM1Up9VQ0GxtwykZFQKi
	 3FEIzlVeOFPEAi0JotfwYzdz2LgxTnLzKzUY7IC6p40ihvR9v5WQH1MzcrtG6Y+Z3q83l
	 b20ABgF+yUFD+2SuMShOwiUVkkzoR0txP5YUyhLKZilo9tVLJ7B/ClNpzp9K1evdoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=oUsSPAyZfaelTRNBtr6Uz29vg61OMhdAEaKukCV70aM=;
	b=dN5rgQb9t0KtZzoPzbPAPpjhNG64x5vDwyXINcS7gL2j3KCzON3UYD84utl6xWfogRnY
	 0jCfExBjIQJwTiweI0vn0Gvo5xTVBIPLnqAf6MJuRdzflM+tYHjFJHQxCDarccM0VYreI
	 zUV0mkHKVkW7VwV9tm1ActwxMQHdidJ921+Qf5XFs81qNdrV3Z7/Udt0p/qj5VfpTi4mP
	 pnmZBhMyreeE0qlLgv2v65lb8j/4Q+22eEJaNva91uiUt0O3RXDGDRxhKSGwPIDZtslEo
	 yNE26dJXpSrWePUUzhwg8mxCRkeI1vUG4mXKZ2m8ZcrIKhRT791cmPnNt+HaMuS+/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=excRpf2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435C060FF256;
	Mon, 21 Dec 2026 17:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=excRpf2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97E7D1F000DA;
	Mon, 21 Dec 2026 17:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874261;
	bh=oUsSPAyZfaelTRNBtr6Uz29vg61OMhdAEaKukCV70aM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=excRpf2eR7hi4IcPzrV6LfmDPDkVQs8hTtbGUnHpayyLdkKn3QH5TthW/2oNdz6Rz
	 WFWCfXhlaS5dRI3ezZ7YhXG36KZ7LdzFkO3PV5819aPQ3+F2oP0pk+BCcfosFw2erz
	 cJ+F5iFNTyKOazysXkBBcz/SYshl7ApcDwM86CcPkwtjwdOfVniX5iNA5elT5Yir2E
	 DacfhzdFK7LBUsaThvzyQrTOcUOOXoMPGwiGQ//RKlj7HdDWBcTYd1Q1JTbEYwdhzR
	 OIgvjoliND2qEjREIK5RlHjJr681KJxFhBx8BeC+GLJJnBjEeChsLAFn21HagnSqm2
	 xqnfa6o1k2TDw==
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
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: cs42l56: Fix beep input device leak on card re-bind
Date: Mon, 21 Dec 2026 11:58:03 -0500
Message-ID: <20261221171316.1184659-568-sashal@kernel.org>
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

[ Upstream commit c5907dcc13ad09c577534ad4ecacce4ba482156e ]

cs42l56 allocates its beep input device with devm_input_allocate_device()
from the ASoC component probe, but the associated devres cleanup is tied
to the underlying I2C device, while cs42l56_free_beep() on the component
remove path only clears the cs42l56->beep pointer.

The input device is only leaked when the sound card is unregistered and
re-registered while the I2C device stays bound. On that path the
component probe runs again and allocates and registers a new input
device every time, leaking the previous one and its sysfs/input node.

Allocate the beep device with input_allocate_device() and pair it with
the component lifecycle: input_free_device() on registration failure and
input_unregister_device() in cs42l56_free_beep().

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260913101531.2787654-7-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `c5907dcc13ad` to the checked-out **v7.3.6** tree, with one
teardown adjustment. Each successful card re-bind leaves another
registered CS42L56 beep input device behind while the I²C driver stays
bound. The commit fixes that ownership error. On this tree,
`input_unregister_device()` can itself invoke the codec’s event
callback, so the final `cancel_work_sync()` belongs **after**
unregister. The adjusted patch applies cleanly and the driver object
compiles. [Adjusted v7.3.6
backport](/tmp/cs42l56-review.re9Jw0Dv/cs42l56-v7.3.6.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: cs42l56`. Action `Fix`. The stated
intent is to release the beep input device when the sound card unbinds.
|
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>`, `Link:
https://patch.msgid.link/20260913101531.2787654-7-
chancel.liu@oss.nxp.com`, `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete commit trailers. Charles
Keepax’s review appears separately in the thread. |
| 1.3 Body | Component probe registers an input device whose managed
cleanup belongs to the underlying I²C device. Component removal drops
the driver’s pointer. The next probe registers another device, leaving
the old input device and its sysfs entry visible. The message specifies
the lifecycle condition and gives no affected release, crash trace, or
user count. |
| 1.4 Hidden fix | The leak is explicit. The early return also fixes a
separate error path. Previously, failed input registration cleared
`beep` and then proceeded to create a writable attribute whose store
callback uses that pointer. [Local driver](/home/sasha/linux-
cve/sound/soc/codecs/cs42l56.c:1056) |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/cs42l56.c`, **7 insertions
and 2 deletions**. Three hunks affect `cs42l56_init_beep()` and
`cs42l56_free_beep()`. |
| 2.2 Hunk behavior | **Allocation:** component probe takes explicit
ownership with `input_allocate_device()`. **Registration failure:** it
calls `input_free_device()`, clears the pointer, and returns before
publishing `beep`. **Removal:** it unregisters a successfully registered
device and clears the pointer. |
| 2.3 Mechanism | This is a resource-lifetime mismatch. The local input
core documents both sides of the fix. Failed registration requires
`input_free_device()`. Successful registration pairs with
`input_unregister_device()`, which disconnects handlers and drops the
device reference. [Input core](/home/sasha/linux-
cve/drivers/input/input.c:2363) |
| 2.4 Quality and risk | The ownership change is surgical. The submitted
removal hunk retains an ordering problem. Disconnecting an open evdev
handler can close the input device. On last close, the input core can
turn off active sound feedback through the codec callback, which queues
`beep_work`. The submitted patch has already cancelled that work. The
adjusted backport unregisters first and then drains work inside the
`beep` guard. That guard also avoids cancelling uninitialized work if
allocation failed before `INIT_WORK()`. [evdev
cleanup](/home/sasha/linux-cve/drivers/input/evdev.c:1323) · [Input
last-close path](/home/sasha/linux-cve/drivers/input/input.c:707) ·
[Codec event callback](/home/sasha/linux-
cve/sound/soc/codecs/cs42l56.c:1031) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origin | `272b5edd3b8f` introduced the driver with managed
allocation and pointer-only cleanup. It is absent from `v3.15`, present
in `v3.16-rc1` and `v3.16`, and an ancestor of local `HEAD`.
`e48f7466f9d9` later converted the codec callbacks to component
callbacks and preserved the mismatch. |
| 3.2 Fixes target | The commit has no `Fixes:` trailer. Blame, the
original driver source, and ancestry establish the origin independently.
|
| 3.3 Related history | Recent local changes `0271b41b4426` and
`203436d2aeb7` change mixer controls. Neither changes beep ownership.
The candidate is patch 6/6 of a codec cleanup series. |
| 3.4 Author | Chancel Liu has multiple earlier ASoC contributions,
including `de27e0cadcce` and `d091132889c1`. Mark Brown, the second
signatory, is listed as an ASoC maintainer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 Prerequisites | The other five series patches touch other codec
drivers. The input APIs and component callbacks needed by this patch
exist locally. The source comparison, clean application, and object
build establish that it can be backported independently. |

### Phase 4 — Mailing list and reports

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID.
Its revision search found v1, patch 6/6. Charles Keepax replied with
`Reviewed-by`, and Mark Brown acknowledged applying the series to his
ASoC tree. The retrieved thread contained no objection, revision
request, or stable nomination for this patch. [Original submission and
thread](https://lore.kernel.org/linux-
sound/20260913101531.2787654-7-chancel.liu@oss.nxp.com/T/) |
| 4.2 Review coverage | `b4 dig -w` confirmed recipients included ASoC
maintainers Liam Girdwood and Mark Brown, Cirrus maintainers David
Rhodes and Richard Fitzgerald, Charles Keepax, and the Cirrus, `linux-
sound`, and `linux-kernel` lists. Keepax supplied the explicit review of
patch 6/6. |
| 4.3 Report and testing | The cover letter reports verification on
**WM8962** and identifies CS42L56 as having the same beep-device
pattern. I found no CS42L56 hardware test, independent user report, or
affected-user count in the thread. The notifier warning in the cover
letter concerns other patches. [Series cover
letter](https://lore.kernel.org/linux-
sound/20260913101531.2787654-1-chancel.liu@oss.nxp.com/) |
| 4.4 Series context | Patch 1 covers WM8962 notifier and beep
lifetimes, patches 2–4 cover other codecs’ regulator notifiers, and
patch 5 applies the parallel beep fix to CS42L52. Patch 6 shares no code
dependency with them. |
| 4.5 Stable history | Scoped stable-list searches returned no matching
discussion. The retrieved sound-list thread gives no stable-specific
endorsement or objection. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | Only `cs42l56_init_beep()` and `cs42l56_free_beep()`
change. |
| 5.2 Callers | Their only direct callers are `cs42l56_probe()` and
`cs42l56_remove()`, respectively. The codec registers these as ASoC
component callbacks. [Callback table](/home/sasha/linux-
cve/sound/soc/codecs/cs42l56.c:1123) |
| 5.3 Callees | Initialization allocates the input device, initializes
work, registers the device, and creates the codec’s `beep` attribute.
Removal deletes the attribute, drains work, and disables the hardware
beep. The patch adds explicit input-device release on both the failed-
registration and successful-registration paths. |
| 5.4 Reachability | Card registration reaches `snd_soc_bind_card()`,
link-component probe, and the codec probe callback. Card unregistration
reaches `snd_soc_unbind_card()`, `soc_cleanup_card_resources()`, link-
component removal, and the codec remove callback. The I²C probe
separately registers the component against `&i2c_client->dev`. Card
removal therefore runs the codec callback without requiring I²C detach.
[ASoC card cleanup](/home/sasha/linux-cve/sound/soc/soc-core.c:1944) ·
[I²C registration](/home/sasha/linux-
cve/sound/soc/codecs/cs42l56.c:1326) |
| 5.5 Siblings | Local `cs42l52.c` and `wm8962.c` also pair managed beep
allocation with pointer-only component cleanup. Their separate upstream
fixes are `115a5655bcbb` and `b9e5343ba72a`. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and affected code | `git describe HEAD` returned
**`v7.3.6`**, at `1a0388846138`. The checked-out source contains both
the managed allocation and pointer-only cleanup.
[Allocation](/home/sasha/linux-cve/sound/soc/codecs/cs42l56.c:1079) ·
[Removal](/home/sasha/linux-cve/sound/soc/codecs/cs42l56.c:1111) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted all
three upstream hunks with a one-line offset. The teardown adjustment is
for correctness on this input core. The adjusted patch also passed `git
apply --check`. Both forms compiled as driver objects against this
checkout’s prepared v7.3.6 headers. |
| 6.3 Equivalent fix | The local file history and the live function
bodies show no equivalent cleanup. The driver differences from the
candidate’s parent are confined to two unrelated mixer controls. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, hardware-specific ASoC codec driver.
The change affects the CS42L56 beep input interface. |
| 7.2 Activity | The local 20-commit codec history includes recent
power-management, GPIO, channel-count, and mixer fixes. The beep
ownership pattern itself dates to the original driver. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems using a CS42L56 codec with
`CONFIG_SND_SOC_CS42L56`, which depends on I²C and input support. A
successful evdev attachment also exposes an `eventN` node for each
registered device. [Kconfig](/home/sasha/linux-
cve/sound/soc/codecs/Kconfig:1027) · [evdev
registration](/home/sasha/linux-cve/drivers/input/evdev.c:1341) |
| 8.2 Trigger | A sound-card unbind and re-bind while the codec’s I²C
driver remains bound. Each successful cycle adds one stale registration.
The driver-core manual bind/unbind attributes are owner-write-only
(`0200`). I found no evidence of an ordinary unprivileged re-bind path
or a measured field frequency. [Driver core](/home/sasha/linux-
cve/drivers/base/bus.c:235) |
| 8.3 Severity | **MEDIUM** for the verified failure. Kernel input
devices and user-visible entries accumulate across re-binds until the
I²C owner releases its resources. The registration-failure path can also
publish an unusable attribute. No CS42L56 crash or system-wide
exhaustion was verified. |
| 8.4 Benefit and risk | The benefit is concrete for affected systems:
component removal releases each device it created. Regression risk is
low with the adjusted ordering. The fix stays within two codec helpers,
follows the input API’s ownership contract, and drains callbacks before
teardown completes. Hardware validation on this codec remains
outstanding. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the repeatable ownership
imbalance visible in local code, the stale user-visible devices, the
independent review, and the small standalone fix. The limiting evidence
is the hardware-specific trigger and the lack of a CS42L56 hardware run.
The material concern with the submitted diff is the teardown ordering.
The linked backport addresses it.

**9.2 Record:** Stable criteria for the recommended local backport,
checked against the [local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6).

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS for the adjusted backport |
Allocation and release follow the input contract. Unregister precedes
the final work drain. The object build and mocked lifecycle tests
passed. The only reported hardware test was on WM8962. |
| 2. Real bug affecting users | PASS | Card teardown leaves a registered
input device and its visible entry behind. |
| 3. Important issue | PASS | Repeated re-bind causes cumulative kernel
resource leakage and stale input interfaces. |
| 4. Small and contained | PASS | Upstream is +7/−2. The adjusted
backport is +8/−3 in the same two helpers. |
| 5. No new feature or API | PASS | The patch corrects ownership of the
existing beep interface. |
| 6. Applies to this tree | PASS | Both forms passed application checks
and compiled as v7.3.6 driver objects. |

**9.3 Record:** No exception category applies. This qualifies as a
resource-leak fix.

**9.4 Record:** Include the ownership fix in this tree with input
unregistration before the final work cancellation.

### Verification

- **Phase 1:** Checked the repository root, release, HEAD, and matching
  project-memory location. No matching memory index existed. A path-
  limited subject search located the exact upstream commit on
  `origin/master`. `git show` confirmed its message, author, and three
  trailers.
- **Phase 2:** Read the three diff hunks, both complete codec helpers,
  `beep_store()`, and the input core’s allocation, registration, and
  release contracts. `git show --numstat` returned +7/−2.
  `checkpatch.pl` returned success.
- **Phase 3:** Ran bounded file blame, path-limited file and author
  logs, a path-limited allocation-history search, and ancestry checks.
  Read the original driver, the component conversion, the series merge
  message, and both relevant `MAINTAINERS` entries.
- **Phase 4:** Ran `b4 dig` by commit and then separately with `-a`,
  `-w`, and `-m` after the tool rejected combining those options. Read
  all 12 saved messages. Direct web fetches were unavailable, and direct
  Atom requests returned HTTP 403. The b4 mailbox supplied the original
  discussion. After an initial archive-client configuration error,
  scoped archive queries returned the sound thread and no stable-list
  match.
- **Phase 5:** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source reads to trace the ASoC callers, I²C ownership, sibling
  codecs, evdev disconnect, input last-close feedback, and codec work
  scheduling. Checked the documented guarantee of `cancel_work_sync()`.
  [Workqueue contract](/home/sasha/linux-cve/kernel/workqueue.c:4586)
- **Phase 6:** Compared the local driver with the candidate’s parent,
  searched local history for equivalent fixes, and checked both patches
  with `git apply --check`. Built both driver objects in temporary
  directories. `nm` confirmed the submitted object references all four
  expected input allocation, registration, and release symbols. The
  tracked driver remained unchanged.
- **Phases 7–8:** Checked codec history, Kconfig dependencies, input-
  device publication, evdev attachment, and driver bind/unbind
  permissions. These establish the affected population, the
  administrative trigger, and the visible resource leak.
- **Phase 9:** Ran the actual initialization and removal helper bodies
  against mocked kernel APIs for both patch forms. Each passed 64
  bind/remove cycles, registration failure, and sysfs-attribute creation
  failure with balanced allocations and registrations. These tests cover
  bookkeeping. Runtime behavior on CS42L56 hardware, including teardown
  under concurrent input, remains **unverified**.

**YES**

 sound/soc/codecs/cs42l56.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/cs42l56.c b/sound/soc/codecs/cs42l56.c
index a259440db0f57..94c12c7599751 100644
--- a/sound/soc/codecs/cs42l56.c
+++ b/sound/soc/codecs/cs42l56.c
@@ -1076,7 +1076,7 @@ static void cs42l56_init_beep(struct snd_soc_component *component)
 	struct cs42l56_private *cs42l56 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	cs42l56->beep = devm_input_allocate_device(component->dev);
+	cs42l56->beep = input_allocate_device();
 	if (!cs42l56->beep) {
 		dev_err(component->dev, "Failed to allocate beep device\n");
 		return;
@@ -1097,8 +1097,10 @@ static void cs42l56_init_beep(struct snd_soc_component *component)
 
 	ret = input_register_device(cs42l56->beep);
 	if (ret != 0) {
+		input_free_device(cs42l56->beep);
 		cs42l56->beep = NULL;
 		dev_err(component->dev, "Failed to register beep device\n");
+		return;
 	}
 
 	ret = device_create_file(component->dev, &dev_attr_beep);
@@ -1114,7 +1116,10 @@ static void cs42l56_free_beep(struct snd_soc_component *component)
 
 	device_remove_file(component->dev, &dev_attr_beep);
 	cancel_work_sync(&cs42l56->beep_work);
-	cs42l56->beep = NULL;
+	if (cs42l56->beep) {
+		input_unregister_device(cs42l56->beep);
+		cs42l56->beep = NULL;
+	}
 
 	snd_soc_component_update_bits(component, CS42L56_BEEP_TONE_CFG,
 			    CS42L56_BEEP_EN_MASK, 0);
-- 
2.53.0

