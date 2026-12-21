Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873242;
	b=HnEJ9nKvIbi91dP43YnIHvaUHcryZnGsf6+6tMnH9FTddpUj0ImrJA67qk1eeH3Wsvcq
	 wh50NVNwQb9hvzeq8mTiELqg1WhJatTHx7sznJh4npQNqLspzQSzvAksjsu/Wr8GiZJ62
	 KVsaCh3s0GBwyr/PyHI2HIrOepk97E4vBwJqOtK3OW4a87ejhnQKjOYw5y87YVH7rydqD
	 egDw3xpKDyNjhPGyTKzkWZqxvnWbl4yANPyO8Xv+Ai9jAs8SpLV7b2uBZNCjyr6rEUO/W
	 j8wsnKnYFwlmPg1t+0i+lyYkXEslugHzX1gtVYdiReq+f67xVgl/+OtoNw+6p0P4GxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=em/s7n8YPOScsH/Cj5vRuo/h1xQ5Qxtt4sYrvyzLmdQ=;
	b=2lq/HQNAZAu0fy0XUdexrl48eI0+ljiZmw2n4FtTMEgaM7UgGeV8EQr2AipdG8qqkOTg
	 gTJ5YnBeBgvuPy+bWiKI2/rFo0tiTA7w2DE95q3ZhQ4/xepFL2mOMJi4jYbvw5QNxcttx
	 MG2u8Z7lg6ytzYGnXGinMmE27f2APybr0w1iW+WnX0UsreLFOl+yy+uuKBhzkogxQFmOq
	 IFnZbezVeRoDESx2h/k0G5iWk6LeWDO/mKejcyB1Ti87/uiiCTcAFQwjE9FtJqc+tz6P3
	 icPtLqtvpWA1mYG6iKWbi4mnpZUqAJaF/51nLqs1ZGPcJAqE/3CPOAeRx+BHmS2SzAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I59Qccco;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41439606A680;
	Mon, 21 Dec 2026 17:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I59Qccco
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B06D91F000D9;
	Mon, 21 Dec 2026 17:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873242;
	bh=em/s7n8YPOScsH/Cj5vRuo/h1xQ5Qxtt4sYrvyzLmdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I59Qccco23T5jlqgpUxIHSWnQFGA9SoOMAB9IlBQIeyI4GtXlAesbJftZOntFfBK/
	 pXOAHwNa6xcBqXnkD85Go6VTUdT0pquImxoraF6zBt3vSUgsPpNyLcC7C2wqcCoZPt
	 OEIBGVK6pVY4GFIMB9ZlWsffmzoieMCfaEIzgEYZ3wVZrjd6KjN6FaR0MTZA4ghW3i
	 H2xxSczFAhS6hVxxBXo+BZU8f5hNarJvBHqdPFNDPtnFvOo4ZcZHLGR5b3IZrJOenv
	 NIzI0zDdSXm0TL0Nqt5+RLpPKe5wQX02u8qN8W360L2IysTsgaoFqYyamSBF65JSrZ
	 Lmu0LIG9iINew==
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
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: codecs: wm8955: Move regulator acquisition to the i2c probe
Date: Mon, 21 Dec 2026 11:49:00 -0500
Message-ID: <20261221171316.1184659-25-sashal@kernel.org>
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

[ Upstream commit 07bcfafa4719046cca821917aa01e74ed7afef4b ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind.  Getting
the regulator supplies with devm_regulator_bulk_get(component->dev, ...)
in the component probe therefore leaks the regulator references on every
card bind/unbind cycle.

Move the devm_regulator_bulk_get() to the i2c probe so the supplies are
tied to the physical device lifetime.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-17-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `07bcfafa4719` to the checked-out v7.3.6 tree.** Each
successful WM8955 card rebind overwrites four regulator consumer handles
while the I²C driver still owns their cleanup records. The old handles
can no longer be released through those records. Acquiring the supplies
once in I²C probe fixes that mismatch. The patch applies cleanly,
compiles against this checkout, and passed a mocked probe test. WM8955
hardware testing remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: codecs: wm8955`. Action `Move`. The
  stated intent is to acquire regulators once per I²C driver bind.
- **1.2 Record:** The complete trailers are `Reviewed-by: Charles Keepax
  <ckeepax@opensource.cirrus.com>`, `Signed-off-by: Chancel Liu
  <chancel.liu@nxp.com>`, the submission `Link`, and `Signed-off-by:
  Mark Brown <broonie@kernel.org>`. There is no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailer. [Submission](https://
  patch.msgid.link/20260923061305.4041197-17-chancel.liu@oss.nxp.com)
- **1.3 Record:** The author describes regulator references accumulating
  when the card unbinds and rebinds while its I²C codec stays bound. The
  message identifies the lifetime mismatch and gives no affected
  version, crash trace, or count of affected users.
- **1.4 Record:** The subject describes code movement. The body
  explicitly identifies a resource leak, and the local regulator
  implementation confirms it.

### Phase 2 — Diff and fix quality

- **2.1 Record:** One file, `sound/soc/codecs/wm8955.c`, with 12
  insertions and 12 deletions. Two existing functions change. [WM8955
  driver](/home/sasha/linux-cve/sound/soc/codecs/wm8955.c:868)
- **2.2 Record:** The first upstream hunk removes supply-name
  initialization, bulk acquisition, and acquisition-error handling from
  `wm8955_probe()`. The second adds the loop variable to
  `wm8955_i2c_probe()`. The third initializes and acquires the supplies
  before component registration and propagates any acquisition error.
  The component probe still enables the supplies before resetting the
  codec.
- **2.3 Record:** The managed bulk-get records a pointer to
  `wm8955->supplies`. On the next get, `_regulator_bulk_get()` clears
  and repopulates the same array. Old and new cleanup records therefore
  point at the same four slots. At I²C detach, `regulator_bulk_free()`
  puts the current handles and clears the slots. Subsequent cleanup
  records cannot recover earlier handles. [Managed regulator
  acquisition](/home/sasha/linux-cve/drivers/regulator/devres.c:241) ·
  [Bulk get](/home/sasha/linux-cve/drivers/regulator/core.c:5330) ·
  [Bulk free](/home/sasha/linux-cve/drivers/regulator/core.c:5530)
- **2.4 Record:** The ordering is sound in both directions. The supplies
  exist before ASoC can probe the component. On I²C detach, reverse
  devres order unregisters the component before releasing the supplies.
  The material behavior change is that a supplier error, including probe
  deferral, now surfaces at I²C probe. [Component
  registration](/home/sasha/linux-cve/sound/soc/soc-devres.c:29) ·
  [Devres release order](/home/sasha/linux-
  cve/drivers/base/devres.c:540)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the current call spelling to
  `69b626e68207c`, the 2018 codec-to-component conversion. The lifetime
  bug originated in `e90c7b456b58a`, which adopted managed acquisition
  and removed explicit bulk frees from error and removal paths. The
  first mainline release containing that change was v3.16.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  `e90c7b456b58a` and its ancestry independently establishes that the
  introducing change is in local `HEAD`.
- **3.3 Record:** Recent local file history includes the Treble Cutoff
  control fix, I²C ID initializer changes, and DAPM changes. None
  supplies a prerequisite for this move.
- **3.4 Record:** Chancel Liu is a recurring ASoC contributor. Local
  history includes `de27e0cadcce0`, which moved FSL card setup to
  `late_probe`, and `d091132889c13`, a resume fix. `MAINTAINERS` lists
  Mark Brown and Liam Girdwood for ASoC. [ASoC
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** The candidate introduces no helper, field, or external
  symbol. Its neighboring series commits change WM8985 and ES8389
  independently. The WM8955 patch builds on its own.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched patch 16/21 by patch ID. It found v1
  on September 21 and v2 on September 23, 2026. Both WM8955 diffs have
  patch ID `d7e2522eb5bdcf4178ef7a2ce244bb8ebfb58692`. Charles Keepax
  reviewed v1 and v2 carries his review. I found no WM8955 objection,
  later revision, or reviewer request for stable in the retrieved
  discussion. [Keepax review](https://lore.kernel.org/linux-
  sound/arEN3gmxqxc3G0oA@opensource.cirrus.com/) · [v2
  submission](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-17-chancel.liu@oss.nxp.com/)
- **4.2 Record:** `b4 dig -w` identified Mark Brown, Liam Girdwood,
  Charles Keepax, Jaroslav Kysela, Takashi Iwai, the Linux sound list,
  and the Cirrus patches list among the recipients. Keepax provided the
  explicit review. Brown signed the commit.
- **4.3 Record:** The author says the WM8955 finding came from code
  inspection and that these individual fixes lacked hardware testing.
  The earlier WM8962 hardware exercise demonstrated the broader card-
  rebind lifetime problem with different resources. No WM8955 field
  report or affected-user count was found. [Series cover
  letter](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) · [Earlier
  hardware report](https://lore.kernel.org/linux-
  sound/20260913101531.2787654-1-chancel.liu@oss.nxp.com/)
- **4.4 Record:** The 21-patch series fixes resource lifetimes in
  individual codecs. The v2 cover letter attributes the common subject-
  prefix change to review. The identical WM8955 patch IDs and standalone
  build confirm that the other patches are unnecessary here.
- **4.5 Record:** A stable-list search for `s:wm8955 AND regulator`
  returned no matches. A broader search found release and review
  traffic. I found no separate stable-specific technical objection or
  nomination for this change.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The modified functions are `wm8955_probe()` and
  `wm8955_i2c_probe()`.
- **5.2 Record:** Each has one callback registration in this driver.
  ASoC invokes `wm8955_probe()` through
  `soc_component_dev_wm8955.probe`. The I²C core invokes
  `wm8955_i2c_probe()` through `wm8955_i2c_driver.probe`. These are card
  and device initialization paths. [Callback
  registrations](/home/sasha/linux-cve/sound/soc/codecs/wm8955.c:944) ·
  [I²C dispatch](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:593)
- **5.3 Record:** I²C probe allocates driver state, sets up regmap, and
  registers the component. The patch places bulk-get immediately before
  registration. Component probe enables supplies, resets and configures
  the codec, sets standby bias, and disables the extra enable. Its
  reset-error path also disables the supplies. [Component
  probe](/home/sasha/linux-cve/sound/soc/codecs/wm8955.c:868)
- **5.4 Record:** `snd_soc_bind_card()` → `soc_probe_link_components()`
  → `soc_probe_component()` → `snd_soc_component_probe()` →
  `wm8955_probe()`. Card cleanup removes the component from the card and
  clears `component->card`, allowing the next bind to probe it again.
  The I²C device remains the devres owner throughout. [Card
  bind](/home/sasha/linux-cve/sound/soc/soc-core.c:2006) · [Component
  removal](/home/sasha/linux-cve/sound/soc/soc-core.c:1425) · [Component
  device assignment](/home/sasha/linux-cve/sound/soc/soc-component.c:32)
- **5.5 Record:** Local WM8904, WM8962, and WM8993 drivers already
  acquire supplies in I²C probe. Local WM8985 has the analogous
  component-probe pattern and received its own series patch.
  [WM8904](/home/sasha/linux-cve/sound/soc/codecs/wm8904.c:2510) ·
  [WM8985](/home/sasha/linux-cve/sound/soc/codecs/wm8985.c:1038)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The affected managed get is present in the component
  probe at line 878. [Local acquisition](/home/sasha/linux-
  cve/sound/soc/codecs/wm8955.c:878)
- **6.2 Record:** `git apply --check --index --verbose` accepted all
  three upstream hunks at an offset of −18 lines. No edits or
  prerequisite cherry-picks were needed. The differences from the
  upstream parent concern DAI formats and the Treble Cutoff control,
  outside the changed probes.
- **6.3 Record:** The local component still reacquires the supplies, its
  driver has no component removal callback to free them, and the card
  core does not release the I²C device’s devres on card unbind. The
  local code and path-limited history establish that no equivalent fix
  covers this case.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, an individual Wolfson ASoC codec
  driver. The patch changes one driver and leaves the shared ASoC and
  regulator implementations untouched.
- **7.2 Record:** The last 20 local codec commits show active
  maintenance, including power-down, runtime-PM, clocking, and control
  fixes. The WM8955 acquisition lifetime itself dates to 2014.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is limited to systems using this I²C codec
  with `CONFIG_SND_SOC_WM8955` and regulator support. When
  `CONFIG_REGULATOR` is disabled, the bulk-get stub returns success
  without allocating consumer handles. [Codec
  configuration](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:2667) ·
  [Regulator stub](/home/sasha/linux-
  cve/include/linux/regulator/consumer.h:446)
- **8.2 Record:** The trigger is a card rebind while the codec’s I²C
  driver stays bound. Each successful reacquisition replaces the
  previous handles. The administrative driver bind/unbind attributes
  have mode `0200`. No direct unprivileged playback trigger was
  verified, and real-world rebind frequency is unknown. [Driver
  attributes](/home/sasha/linux-cve/drivers/base/bus.c:235)
- **8.3 Record:** **MEDIUM severity.** Each successful rebind strands
  four consumer objects and their provider references. This is a
  cumulative resource leak on a device-lifecycle path. A WM8955 crash,
  system hang, or security impact was not established. [Consumer
  allocation](/home/sasha/linux-cve/drivers/regulator/core.c:2024) ·
  [Provider reference accounting](/home/sasha/linux-
  cve/drivers/regulator/core.c:2509)
- **8.4 Record:** **Moderate benefit, low regression risk.** Affected
  systems avoid a deterministic leak. The principal trade-off is earlier
  supply lookup, which can defer I²C registration even before a card
  requests the codec. The patched probe returned the supplier error
  before registration in the mocked test.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the demonstrated
  local ownership bug, cumulative loss of four handles per successful
  rebind, independent review, clean application, successful object
  build, and passing callback tests. The limits are narrow hardware
  exposure, earlier supplier lookup, and the absence of WM8955 hardware
  validation or field-frequency data.
- **9.2 Record:** The six requested criteria are assessed against the
  local stable rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Ownership and teardown order
  verified in source. Patched object compiled, and mocked success and
  error paths passed. |
  | Fixes a real user-affecting bug | PASS | Card rebind overwrites live
  regulator handles on affected configurations. |
  | Important issue | PASS | Repeated, permanent consumer-reference
  loss, assessed as medium severity. |
  | Small and contained | PASS | One driver, two probes, 12 lines added
  and 12 removed. |
  | No new feature or API | PASS | Reuses the existing regulator call,
  supply names, and private array. |
  | Applies to this tree | PASS | Exact upstream diff applies and the
  patched local source compiles. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary resource-leak fix.
- **9.4 Record:** The demonstrated leak and low-risk correction justify
  backporting to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show --format=fuller` confirmed the commit identity, author, committer,
message, trailers, and blob IDs. |
| 2 | Compared the supplied blobs and inspected the complete upstream
patch, both local probes, regulator get/free, component registration,
and reverse devres teardown. Confirmed the line counts, shared-array
overwrite, and cleanup ordering. |
| 3 | Ran bounded `git blame`, file-limited `git log -S`, subject
searches, recent file history, and author history. Inspected
`e90c7b456b58a` and `69b626e68207c`. Ancestry checks and tagged source
confirmed explicit frees in v3.15, managed acquisition in v3.16, and the
introducing commit in local `HEAD`. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes.
Direct web fetches failed, and `b4 -m` encountered HTTP 503. Recovered
the 61-message archive discussion with `lei`, read the cover letters and
Keepax reply, and calculated identical patch IDs from both submissions.
Searched the stable archive separately. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace both callback registrations, card bind/unbind, I²C dispatch,
and sibling drivers. |
| 6 | Checked the HEAD tag, Makefile version, ancestry, file history,
and upstream-parent diff. Checked the patch against the local index and
applied it only to a temporary source copy. The tracked checkout
remained clean. |
| 7 | Read `MAINTAINERS`, codec Kconfig and Makefile entries, and the
last 20 path-limited codec commits. |
| 8 | Checked regulator stubs, consumer allocation, provider reference
accounting, and sysfs permissions. Built the patched `wm8955.o` against
this checkout with regulator support enabled for the compile. `nm`
confirmed references to the real regulator APIs. A host harness using
both patched probe bodies and mocked kernel calls passed supplier
deferral, registration ordering, three component probes sharing one
acquisition, enable failure, and reset-error unwind. |
| 9 | Compared the results with the checked-out stable rules.
**Unverified:** physical WM8955 operation after the change, deployment
frequency of card rebinds, and affected-user count. The decision rests
on the verified local leak. |

**YES**

 sound/soc/codecs/wm8955.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/sound/soc/codecs/wm8955.c b/sound/soc/codecs/wm8955.c
index d872d4e00529e..e973c79ae1475 100644
--- a/sound/soc/codecs/wm8955.c
+++ b/sound/soc/codecs/wm8955.c
@@ -870,17 +870,7 @@ static int wm8955_probe(struct snd_soc_component *component)
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	struct wm8955_priv *wm8955 = snd_soc_component_get_drvdata(component);
 	struct wm8955_pdata *pdata = dev_get_platdata(component->dev);
-	int ret, i;
-
-	for (i = 0; i < ARRAY_SIZE(wm8955->supplies); i++)
-		wm8955->supplies[i].supply = wm8955_supply_names[i];
-
-	ret = devm_regulator_bulk_get(component->dev, ARRAY_SIZE(wm8955->supplies),
-				 wm8955->supplies);
-	if (ret != 0) {
-		dev_err(component->dev, "Failed to request supplies: %d\n", ret);
-		return ret;
-	}
+	int ret;
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(wm8955->supplies),
 				    wm8955->supplies);
@@ -972,7 +962,7 @@ static const struct regmap_config wm8955_regmap = {
 static int wm8955_i2c_probe(struct i2c_client *i2c)
 {
 	struct wm8955_priv *wm8955;
-	int ret;
+	int i, ret;
 
 	wm8955 = devm_kzalloc(&i2c->dev, sizeof(struct wm8955_priv),
 			      GFP_KERNEL);
@@ -989,6 +979,16 @@ static int wm8955_i2c_probe(struct i2c_client *i2c)
 
 	i2c_set_clientdata(i2c, wm8955);
 
+	for (i = 0; i < ARRAY_SIZE(wm8955->supplies); i++)
+		wm8955->supplies[i].supply = wm8955_supply_names[i];
+
+	ret = devm_regulator_bulk_get(&i2c->dev, ARRAY_SIZE(wm8955->supplies),
+				      wm8955->supplies);
+	if (ret != 0) {
+		dev_err(&i2c->dev, "Failed to request supplies: %d\n", ret);
+		return ret;
+	}
+
 	ret = devm_snd_soc_register_component(&i2c->dev,
 			&soc_component_dev_wm8955, &wm8955_dai, 1);
 
-- 
2.53.0

