Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874353;
	b=CmpqNfw+Wlq5NxRKiSlXspNmOf79axTQeHG1WUPUSyZGKsollVNI4ZansK5ktlzwGxOb
	 NekVlW6MaseFJnuKIyaygw6cJVY1c1Eky6rPgRnqFq2MLXM6FkTecgofM7Wdv82Jg2qBm
	 r2x2YMJO41KkXL44x77saoXRnGbEbPtGtWwfbgRSpH2kv3mhNbyLqEUgDZ6vYm+k79NIq
	 4++6p8QQ7DLDF7W454gV/HA3eOJ9j+qVOWZST+4h7onpkgCUGySo4wGBgKIsHwH2DwRRu
	 R88Z2k1Jv8FcH02oXfx2bCZOUhTdozrUCRHK9BOAuAESwyLRu5oxhGLJkBBAnUD0ydg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=i6TbqJR+txOwoIOn5tBaqzGiguSlz7EACh6CFtJiW58=;
	b=gpVL2D8o7cE2KBWph4HOMHi1l8LsYXkOHm5sy4dZ85POIO6xbXDYckTbkWaa9Oe2kpI4
	 RJdDjzI9/51IslIyBkAowj/WgGZyxLAZQqOOZq5yYtKztliLRYvzYVNMI1LTJg7XHhTea
	 tSixEIKfANpRR6s9j6vynrr8Y0kaCSy9eqo3XEfLV0qwqxUMHgnrzQx2MMYjH1KarESb8
	 U+niQdviZH65aEgNwUIXdjmjhAjpOV0m0JFyPxLzvQcQdvPCHTZLc9bWlJV43+dREVq3N
	 Sw/J2mmTSOgTyIspHu7VDV0AMXLl6K4TPW0moT8HzBvxo55bePEL1wwmMIw3eOS15Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOXyI1xD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89ACB607B8C8;
	Mon, 21 Dec 2026 17:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOXyI1xD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419101F000DD;
	Mon, 21 Dec 2026 17:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874353;
	bh=i6TbqJR+txOwoIOn5tBaqzGiguSlz7EACh6CFtJiW58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WOXyI1xDcfONyjldsMWASgYQDa+TaIOwUqOWImDuLSA+6pJS6Ou8vo9j81UfmGUHZ
	 s968XoifIUb7GS6aRj4tMQjG8brbletx1QI/q5qASeWTCjeAkwvjLPPvE/MzeO6ebA
	 bZSsfQr/F697J6gY4fCiGOUErSlYhuNRNHnv2lZPwB3sx1tcKF/+ULIQrpR3ZSD3/m
	 5oZGxIATcNV8c5J3JCnPh83zu0V2CWnjF2MTpajgx9ORQ/2DeYPwsZPosmTJ+80CYI
	 5t8yaVZdkVo4blSLm40MrRxn9gjml6wtvLtL5zRZN/aP16WTJhvGQm5/YlYtxFoqia
	 Kzcm8mQP3EH9Q==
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
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: tlv320aic3x: Register regulator notifier from the bus probe
Date: Mon, 21 Dec 2026 11:58:50 -0500
Message-ID: <20261221171316.1184659-615-sashal@kernel.org>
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

[ Upstream commit 3efb5b99f642736d132c10d368e6a9818dfd0bd8 ]

aic3x registers its regulator disable notifiers from the ASoC component
probe, but the associated devres cleanup is tied to the underlying bus
device.

The notifiers are only mishandled when the sound card is unregistered
and re-registered while the bus device stays bound. On that path the
component probe runs again and re-registers the same notifier_block on
the still-registered regulator notifier chain and corrupts the chain.

Move the notifier registration to aic3x_probe(), the shared bus probe
helper called from the I2C and SPI probes, so it runs once per bus
device bind, right after the supplies are requested there.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260913101531.2787654-5-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3efb5b99f642` to the checked-out Linux v7.3.6 tree.** When a
sound card is re-registered while its TLV320AIC3x codec stays bound, the
driver tries to register the same regulator notifier twice. On this
tree, the notifier core warns and returns `-EEXIST` before modifying the
chain. ASoC propagates that error, so the sound card fails to come back.
That loss of audio is sufficient reason to backport the fix. The patch
applies unchanged. [Notifier duplicate check](/home/sasha/linux-
cve/kernel/notifier.c:17) · [ASoC card failure path](/home/sasha/linux-
cve/sound/soc/soc-core.c:2063)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: tlv320aic3x`. Action verb `Register`.
The intent is to register regulator notifiers once per codec bus bind. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>` · `Link:
https://patch.msgid.link/20260913101531.2787654-5-
chancel.liu@oss.nxp.com` · `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete trailers. |
| 1.3 Body | The author identifies a mismatch between component-probe
registration and bus-device cleanup. The message claims chain corruption
on card rebind. The local code establishes a more precise consequence:
duplicate rejection and failed card registration. The message gives no
affected version, codec-specific trace, or test result. |
| 1.4 Hidden fix | The neutral subject describes a real lifecycle fix.
Repeating component probe encounters a still-live registration owned by
the bus device. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/tlv320aic3x.c`, **13
insertions and 15 deletions**. Two existing functions change. |
| 2.2 Hunk behavior | `aic3x_component_probe()` loses the registration
loop and its two local variables. `aic3x_probe()` gains that loop
immediately after successful `devm_regulator_bulk_get()` and before
component registration. A notifier-registration error now fails bus
probe. |
| 2.3 Mechanism | The four notifier blocks are embedded in the bus
device’s private state. The fix gives registration the same lifetime as
the blocks, the regulator handles, and their managed cleanup. |
| 2.4 Quality and risk | The callback can now run before component
probe. I checked its actual inputs: it uses the initialized private
back-pointer, optional reset GPIO, and regmap. It never dereferences the
ASoC component. On partial bus-probe failure, devres unregisters
successful notifiers before releasing the supplies.
[Callback](/home/sasha/linux-cve/sound/soc/codecs/tlv320aic3x.c:1381) ·
[Notifier cleanup](/home/sasha/linux-cve/drivers/regulator/devres.c:629)
· [Reverse release order](/home/sasha/linux-
cve/drivers/base/devres.c:540) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `5a895f8a0921` introduced the notifier loop.
**`0bb423f2eaaf` introduced the lifetime mismatch** by converting
registration to devres and deleting explicit unregistration from
component removal. Ancestry checks place that change first in v5.1 and
confirm it is in local `HEAD`. |
| 3.2 Fixes tag | The candidate has no `Fixes:` trailer. I inspected the
blame-identified introducing commit directly, including the deleted
remove callback. |
| 3.3 File history | `b015df6ac03e` renamed the probes and
`a96d2ba2d824` separated the I²C interface. Later local changes include
class-D initialization, endpoint support, and a clock-divider fix. The
registration loop still lives in component probe. |
| 3.4 Author | Chancel Liu is a recurring ASoC contributor. Local
history includes `de27e0cadcce` on bound-component setup and
`d091132889c1` on FSL SAI resume. Mark Brown, the final signatory, is a
listed ASoC maintainer. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:25662) |
| 3.5 Dependencies | The common bus helper, supply handles, callback,
and managed notifier API all exist locally. The other series members
change separate codec drivers. No prerequisite or adaptation is needed.
|

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
**v1, patch 4/6**. Its revision search returned only v1. Mark Brown
acknowledged applying the series upstream. The retrieved thread
contained no objection, requested revision, or stable nomination for
patch 4. [Submission](https://lore.kernel.org/all/20260913101531.2787654
-5-chancel.liu@oss.nxp.com/) · [Maintainer reply](https://lore.kernel.or
g/all/178939428864.1239410.292115422550832572.b4-ty@b4/) |
| 4.2 Review | Original recipients included ASoC maintainers Liam
Girdwood and Mark Brown, TI and Cirrus developers, `linux-sound`, and
`linux-kernel`. Charles Keepax reviewed patches 1, 2, 5, and 6. I found
no individual `Reviewed-by` for patch 4. |
| 4.3 Report and testing | The cover letter explicitly identifies
**WM8962** as the codec the author verified. It describes TLV320AIC3x as
another driver with the same pattern. I found no separate TLV320AIC3x
runtime report or affected-user count. [Series cover letter](https://lor
e.kernel.org/all/20260913101531.2787654-1-chancel.liu@oss.nxp.com/) |
| 4.4 Series | The siblings cover WM8962, WM8995, TLV320AIC31xx,
CS42L52, and CS42L56. None supplies code used by patch 4. |
| 4.5 Stable discussion | Targeted stable-archive searches found no
discussion nominating or objecting to this specific fix. [Stable archive
search](https://lore.kernel.org/stable/?q=s%3Atlv320aic3x+AND+s%3Anotifi
er) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The changed functions are `aic3x_component_probe()`
and `aic3x_probe()`. The unchanged `aic3x_regulator_event()` determines
whether the earlier registration is safe. |
| 5.2 Callers | `aic3x_i2c_probe()` and `aic3x_spi_probe()` directly
call `aic3x_probe()`. ASoC calls the component probe through
`soc_component_dev_aic3x.probe` when binding card components.
[I²C](/home/sasha/linux-cve/sound/soc/codecs/tlv320aic3x-i2c.c:40) ·
[SPI](/home/sasha/linux-cve/sound/soc/codecs/tlv320aic3x-spi.c:35) ·
[Component dispatch](/home/sasha/linux-cve/sound/soc/soc-
component.c:328) |
| 5.3 Callees | `devm_regulator_register_notifier()` calls
`regulator_register_notifier()`, which uses the blocking notifier chain.
Successful registration attaches cleanup to `regulator->dev`, the
codec’s consumer device. Duplicate registration propagates `-EEXIST` to
the codec probe. [Managed registration](/home/sasha/linux-
cve/drivers/regulator/devres.c:646) · [Regulator
core](/home/sasha/linux-cve/drivers/regulator/core.c:5279) |
| 5.4 Reachability | Card cleanup removes its components and clears
`component->card`. A later `snd_soc_register_card()` reaches
`snd_soc_bind_card()`, `soc_probe_link_components()`, and the codec
probe again. The bus device can remain bound throughout. The DA850 EVM
device tree supplies a concrete configuration with a separate sound card
and I²C codec. [Component removal](/home/sasha/linux-cve/sound/soc/soc-
core.c:1425) · [Card registration](/home/sasha/linux-cve/sound/soc/soc-
core.c:2431) · [Board wiring](/home/sasha/linux-
cve/arch/arm/boot/dts/ti/davinci/da850-evm.dts:146) |
| 5.5 Similar patterns | Local WM8962, WM8995, and TLV320AIC31xx code
also registers managed regulator notifiers from component probe. Their
separate upstream patches address the same ownership pattern. |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The offending call is present at
[tlv320aic3x.c:1637](/home/sasha/linux-
cve/sound/soc/codecs/tlv320aic3x.c:1637). |
| 6.2 Backport difficulty | **Clean apply.** The local driver blob
`b38393a8130ff` exactly matches the upstream patch preimage. `git apply
--check --verbose` succeeded. |
| 6.3 Equivalent fix | The local component still registers the
notifiers, and its driver has no component-remove callback to unregister
them. File history and direct source inspection found no equivalent fix.
|

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | ASoC codec driver. **Peripheral** in kernel-wide
scope, with a direct availability impact on cards using this codec
family. |
| 7.2 Activity | The latest 20 local codec-directory commits include
power-down GPIO, unbind, clocking, and control fixes. The specific
ownership mismatch dates to v5.1. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using this codec through I²C or SPI with
regulator support enabled. With `CONFIG_REGULATOR` disabled, managed
notifier registration is a success-returning stub. The workspace
`.config` has both `SND_SOC` and `REGULATOR` disabled. [Codec
configuration](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:2356) ·
[Regulator stub](/home/sasha/linux-
cve/include/linux/regulator/consumer.h:608) |
| 8.2 Trigger | Card re-registration while the codec stays bound. This
is a sequential lifecycle issue and requires no timing race. The
verified manual userspace path uses owner-write-only driver bind
attributes. I found no ordinary unprivileged PCM trigger. Field
frequency is unknown. [Driver attributes](/home/sasha/linux-
cve/drivers/base/bus.c:235) |
| 8.3 Severity | **Medium overall**: the affected card cannot
instantiate after rebind, so its audio is unavailable. The local
duplicate check preserves the chain. The evidence establishes neither
memory corruption nor a system-wide crash. |
| 8.4 Trade-off | **High benefit on the affected path, low backport
risk.** Registration moves earlier, which changes callback availability
and when allocation errors surface. The required callback state is
already initialized, error handling remains device-managed, and both
transports use the corrected helper. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The case for backporting rests on a verified card-
registration failure, an exact source match, correct cleanup ordering,
and a focused test of the patched probes. The limits are the narrow
trigger, unknown field frequency, and absence of a TLV320AIC3x hardware
rebind test.

**9.2 Record:** I evaluated the six requested criteria against the
[local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Callback inputs and teardown
order verified. Patched object compiled with regulator support. A mocked
lifecycle test exercised the exact patched probe bodies. Hardware
testing reported upstream covered WM8962. |
| Fixes a real user-visible bug | **PASS** | `-EEXIST` propagates
through component probe and prevents card registration. |
| Important issue | **PASS** | The affected sound card loses
functionality after rebind. |
| Small and contained | **PASS** | One file, two functions, `+13/−15`. |
| No new features or APIs | **PASS** | Moves an existing loop using the
existing callback and API. |
| Applies to the local tree | **PASS** | Identical preimage and
successful apply check. |

**9.3 Record:** No exception category is needed. This is a driver
correctness fix.

**9.4 Record:** The verified loss of card functionality outweighs the
limited change in probe timing.

### Verification

- **Phase 1.** Located the exact subject in `origin/master`, confirmed
  upstream ancestry, and read the complete commit message and trailers
  with `git show`.
- **Phase 2.** Compared the before/after blobs, checked `--numstat`, and
  read both changed functions, the callback, managed notifier cleanup,
  and driver-core failure cleanup.
- **Phase 3.** Blamed both probe regions, inspected `5a895f8a0921` and
  `0bb423f2eaaf`, and checked ancestry against v5.0, v5.1, and local
  `HEAD`. Path-limited file, author, and follow-up history supported the
  provenance and dependency findings.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  the cover letter, six patches, four review replies, and maintainer
  reply. Direct web fetches failed and direct HTTP archive searches
  returned 403. `b4` retrieved the thread, and `lei` completed the
  report and stable-list searches.
- **Phase 5.** Semcode was unavailable. Source searches traced both bus
  probes, card removal and re-registration, error propagation, consumer
  ownership, and sibling drivers. Checked the DA850 EVM card-to-codec
  link.
- **Phase 6.** Verified the tag and Makefile version, compared the local
  and upstream preimage hashes, ran the apply check, and inspected
  current code for alternative cleanup.
- **Phase 7.** Read the ASoC `MAINTAINERS` entry and the latest 20 local
  commits under `sound/soc/codecs`.
- **Phase 8.** Checked codec Kconfig, regulator stubs, workspace
  configuration, bind-attribute modes, and the notifier core’s duplicate
  check. Traced `-EEXIST` through ASoC’s error and cleanup paths.
- **Phase 9.** Compiled the patched codec object against the checkout’s
  headers with ASoC and regulator support enabled for that compilation.
  Confirmed the object references the real regulator registration API. A
  host test using the patched probe and callback bodies with mocked
  services passed four registrations, an early disable callback, two
  successive component probes without re-registration, and registration
  failure at each of the four supplies. **Unverified:** physical
  TLV320AIC3x rebind behavior and deployment frequency.

**YES**

 sound/soc/codecs/tlv320aic3x.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/tlv320aic3x.c b/sound/soc/codecs/tlv320aic3x.c
index b38393a8130ff..405c60ec1448a 100644
--- a/sound/soc/codecs/tlv320aic3x.c
+++ b/sound/soc/codecs/tlv320aic3x.c
@@ -1627,24 +1627,9 @@ static int aic3x_init(struct snd_soc_component *component)
 static int aic3x_component_probe(struct snd_soc_component *component)
 {
 	struct aic3x_priv *aic3x = snd_soc_component_get_drvdata(component);
-	int ret, i;
 
 	aic3x->component = component;
 
-	for (i = 0; i < ARRAY_SIZE(aic3x->supplies); i++) {
-		aic3x->disable_nb[i].nb.notifier_call = aic3x_regulator_event;
-		aic3x->disable_nb[i].aic3x = aic3x;
-		ret = devm_regulator_register_notifier(
-						aic3x->supplies[i].consumer,
-						&aic3x->disable_nb[i].nb);
-		if (ret) {
-			dev_err(component->dev,
-				"Failed to request regulator notifier: %d\n",
-				 ret);
-			return ret;
-		}
-	}
-
 	regcache_mark_dirty(aic3x->regmap);
 	aic3x_init(component);
 
@@ -1845,6 +1830,19 @@ int aic3x_probe(struct device *dev, struct regmap *regmap, kernel_ulong_t driver
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to request supplies\n");
 
+	for (i = 0; i < ARRAY_SIZE(aic3x->supplies); i++) {
+		aic3x->disable_nb[i].nb.notifier_call = aic3x_regulator_event;
+		aic3x->disable_nb[i].aic3x = aic3x;
+		ret = devm_regulator_register_notifier(aic3x->supplies[i].consumer,
+						       &aic3x->disable_nb[i].nb);
+		if (ret) {
+			dev_err(dev,
+				"Failed to request regulator notifier: %d\n",
+				ret);
+			return ret;
+		}
+	}
+
 	aic3x_configure_ocmv(dev, aic3x);
 
 	ret = devm_snd_soc_register_component(dev, &soc_component_dev_aic3x, &aic3x_dai, 1);
-- 
2.53.0

