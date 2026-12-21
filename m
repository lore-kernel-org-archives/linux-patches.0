Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874594;
	b=Rfrtaa2QFHKH9uoeGrFGPvoZC0EOanquo/nTJyBP2GfQ/0qJBZgVLmPu7nmoQhWGUL02
	 VAezs1+tRy1P8rDdljhFtvCEwDSlCzGTwJlggW8wXFgbmju9wfDiWn/P4VJA1GYCOo8Xg
	 Kl63S9delqS6rPWNR8yM6KQi+/vdGRXxLG6uYyYX2h3ruA1TfCTqPQWfBVWI5AvuDkU0n
	 /pIJjyZasKYtN+5mXSC/8//u5e06nKQywufdUQMNVWu8zRhOkWv4k/gIuFx+d+FQE8olU
	 hycboYMfNf2l/tN4lCT2D4dHIL8UHcj5v+F3Mf5jypIuYPOb6H0DZiCA1WhHkuS+zrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tGk72AQFP6rj01zn131ttN6oXqPKewNqYTK0/QGKh2E=;
	b=VX9dcPb8zPc4xUyfzZZOvAS61mDVLu/8Bi7jTpfjkzJ+8LYocJrCyw889qUmXF/BK15L
	 u3ChNUD1hsr51W15676mKn94oiPpLpsP5MG3zpIUtJqr0gLLlqb/LEe2dSJmTfyI8V4ga
	 PBKBwcks1DBrFph3eaEREhPt3ExxSHus0+8dpjH0BjCQ2U9HVQ1wB4JdkEIqEb03/nxgq
	 TRzlLw8T65DBLJueoHO1Ws8rvspbuRrPgaPhMteTvgf/uHvlTZN/ZJXxa2wOZtzX2XJrT
	 WVNlX1gx9Uwpi7WHqIim+pUnTusxWUdOC2xa8qUImd7VHLWtZ8Zyj0dyu//ffTp96ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ELxmb1Z/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5A060AFAEB;
	Mon, 21 Dec 2026 17:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELxmb1Z/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233E11F000D9;
	Mon, 21 Dec 2026 17:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874594;
	bh=tGk72AQFP6rj01zn131ttN6oXqPKewNqYTK0/QGKh2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ELxmb1Z/OVX4sYh3wyBx9tQ3rGiwrcwOnzYM5/BRZ3ffw8XwCqaNdt6BHNnOxlwKv
	 fjCYYxNhagbnlmJ7pyZwjUIe2rrv2sWXDSRBqOLra+1si6i4nvx7FdYFLi2vWt47CY
	 o/0Y8Vs8kn8Ou7SzBCjjlo1sPERzkd/xCeyjeS8qdcAI01Gr53DJv9Yr4l22kd4pD0
	 O2JD5rCN/Ki6O3IGTbQgj5PPrl/LJyi1Q7OgBgjBrTmzpX5/U8lacr+Z7Bqb+gBBUS
	 XNc0N3tdFBM+3b2KNT7zcdF++wA+O9Ca8BHXicNRCyeglQoAoynxzyxM4eA7vv7O9Y
	 Uy3EcnQxWv+Lg==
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
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: codecs: es8311: Move mclk acquisition to the i2c probe
Date: Mon, 21 Dec 2026 12:01:09 -0500
Message-ID: <20261221171316.1184659-754-sashal@kernel.org>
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

[ Upstream commit 5cc3c8f7264ea83b2c597d3d71d1a4a4a515d65f ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the mclk with devm_clk_get_optional(component->dev, ...) in the
component probe therefore leaks a clk reference on every card
bind/unbind cycle.

Move the devm_clk_get_optional() to es8311_i2c_probe() so the clk
reference is tied to the i2c device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-8-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5cc3c8f7264e` to the checked-out v7.3.6 tree.** Each time an
ES8311 sound card rebinds while its I²C codec stays attached, the
current driver acquires another managed master-clock handle. Card
teardown leaves those handles on the I²C device until its driver
detaches. The patch acquires the handle once in I²C probe and still
reads the clock rate on each card bind. It applies cleanly, compiles,
and passed focused callback tests. ES8311 hardware testing remains
unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ASoC: codecs: es8311`, action `Move`. The stated intent
is to acquire the master clock at I²C probe. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>`,
`Signed-off-by: Mark Brown <broonie@kernel.org>`, and one `Link` to the
submission. These are the complete trailers. [Patch submission](https://
patch.msgid.link/20260923061305.4041197-8-chancel.liu@oss.nxp.com) |
| 1.3 Body | The author identifies a lifetime mismatch. The component
probe runs at card bind, but `component->dev` owns resources for the
longer I²C driver binding. The reported consequence is cumulative clock-
reference retention. The message gives no affected version, crash trace,
or hardware report. |
| 1.4 Hidden fix | The subject describes a move. The body and diff
establish a resource-leak fix because the move changes how often the
driver acquires the clock. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/es8311.c`, with **4
insertions and 6 deletions** across `es8311_component_probe()` and
`es8311_i2c_probe()`. |
| 2.2 Both hunks | The first removes the lookup and its error branch
from component probe. Rate reading, constraints, reset, and register
writes still run there. The second adds the lookup after private-data
allocation and before regmap setup and component registration.
`dev_err_probe()` returns the lookup error, including `-EPROBE_DEFER`. |
| 2.3 Mechanism | The managed clock helper adds a devres record on each
successful lookup. With a supplied common clock, the lookup also
allocates a consumer handle and takes a clock-core reference. Card
unbind clears `component->card`, allowing another probe, while the I²C
device retains the earlier record. [Managed clock
helper](/home/sasha/linux-cve/drivers/clk/clk-devres.c:22) · [Clock
consumer acquisition](/home/sasha/linux-cve/drivers/clk/clk.c:4261) |
| 2.4 Quality and risk | Both sites use the same device and clock name.
A missing optional clock still yields `NULL`, and `clk_get_rate(NULL)`
returns zero. The material behavior change is that a clock error now
fails or defers I²C probe earlier. Reverse devres release order keeps
the clock available through component unregistration. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `baf9899122b0` introduced the lookup in the original
ES8311 driver. Ancestry checks place it after v6.10, in v6.11-rc1 and
v6.11, and in this checkout. |
| 3.2 Introducing commit | There is no `Fixes` trailer to follow.
Inspecting the blamed commit independently confirmed that the original
component probe used `devm_clk_get_optional(component->dev, "mclk")`. |
| 3.3 File history | Local commit `c15bc1681045` balances a clock enable
after a register-update failure in `es8311_set_bias_level()`. It leaves
the component-probe acquisition intact. The intervening upstream DAI-
format change touches a different part of the file. |
| 3.4 Author | Chancel Liu authored related ASoC codec fixes, including
the analogous ES8316 and ES8323 changes. The local `MAINTAINERS` entry
names Liam Girdwood and Mark Brown for ASoC. Brown signed this commit.
[ASoC maintainer entry](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 Prerequisites | Both callbacks, the private `mclk` field, the
clock helper, and `dev_err_probe()` exist locally. The candidate applies
and builds independently of the other series patches. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched patch 7/21 by patch ID.
It found v1 on September 21 and v2 on September 23, 2026. I compared the
archived ES8311 diffs and found them identical. The subject prefix
changed following review. I found no ES8311-specific objection or later
revision in the retrieved threads. [v1](https://lore.kernel.org/all/2026
0921104640.1941554-8-chancel.liu@oss.nxp.com/) · [v2](https://lore.kerne
l.org/all/20260923061305.4041197-8-chancel.liu@oss.nxp.com/) |
| 4.2 Recipients | `b4 dig -w` and the mail headers confirm that
Girdwood, Brown, Jaroslav Kysela, Takashi Iwai, and the `linux-sound`
and `linux-kernel` lists received the patch. Brown acknowledged applying
the series upstream. The ES8311 patch carries no individual `Reviewed-
by` or `Tested-by`. [Maintainer reply](https://lore.kernel.org/all/17901
6644123.322763.10859857651424691180.b4-ty@b4/) |
| 4.3 Bug report | The commit links to the patch. The cover letter says
the author reproduced the underlying pattern on **WM8962** and
identified ES8311 by code analysis. I could verify neither an ES8311
hardware reproduction nor an affected-user count. [Series cover letter](
https://lore.kernel.org/all/20260923061305.4041197-1-
chancel.liu@oss.nxp.com/) |
| 4.4 Series | The series addresses resource lifetimes across 21 codec
patches. The ES8316 and ES8323 patches make analogous changes in their
own files. ES8311 uses no code from them. |
| 4.5 Stable discussion | I found no stable nomination or objection in
the retrieved threads. Direct stable-list searches returned HTTP 403,
and a secondary archive returned no matches. A separate stable-list
discussion remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The two modified callbacks are `es8311_i2c_probe()`
and `es8311_component_probe()`. |
| 5.2 Callers | `i2c_device_probe()` dispatches the codec’s I²C
`.probe`. During card binding, `snd_soc_bind_card()` calls
`soc_probe_link_components()`, then `soc_probe_component()` and
`snd_soc_component_probe()`, which dispatches the codec’s component
`.probe`. [I²C dispatch](/home/sasha/linux-cve/drivers/i2c/i2c-core-
base.c:593) · [ASoC card bind](/home/sasha/linux-cve/sound/soc/soc-
core.c:2063) · [Callback dispatch](/home/sasha/linux-cve/sound/soc/soc-
component.c:328) |
| 5.3 Callees | I²C probe allocates private data, initializes regmap,
sets client data, and registers the component with `&i2c_client->dev`.
Component allocation saves that device in `component->dev`. Component
probe reads the clock rate and initializes codec state. [ES8311 I²C
probe](/home/sasha/linux-cve/sound/soc/codecs/es8311.c:936) · [Component
allocation](/home/sasha/linux-cve/sound/soc/soc-component.c:32) |
| 5.4 Reachability | A machine driver such as `simple-card` registers
the card on its own device. Unregistering it reaches
`snd_soc_unbind_card()` and removes the component from the card. The
ES8311 has no component `.remove` that releases the clock. The codec I²C
driver can remain bound throughout. Driver sysfs bind/unbind attributes
provide an owner-write-only administrative path. [Machine-driver
registration](/home/sasha/linux-cve/sound/soc/generic/simple-card.c:732)
· [Component teardown](/home/sasha/linux-cve/sound/soc/soc-core.c:1425)
· [Sysfs permissions](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 5.5 Similar patterns | The local ES8316 and ES8323 component probes
contain the same managed lookup. Their corresponding upstream fixes are
`d009170e12ad` and `be9bc47e2569`. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` reports **v7.3.6**, at
`1a0388846138`. The component probe still performs the lookup at line
892. [Local acquisition](/home/sasha/linux-
cve/sound/soc/codecs/es8311.c:892) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted both
hunks with a 17-line offset. The upstream parent differs here only by
DAI-format declarations and fields. I applied the unmodified patch to a
temporary copy of the local source and compiled `es8311.o` with ES8311,
I²C regmap, and common clocks enabled. |
| 6.3 Equivalent fixes | The path-limited history and current callback
bodies show no equivalent lifetime fix. The earlier bias-level fix
addresses an enable count on a different path. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral, hardware-specific.** The change is
confined to the Everest ES8311 ASoC codec driver.
`CONFIG_SND_SOC_ES8311` depends on I²C. [Codec
Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1281) |
| 7.2 Activity | The latest 20 local codec-directory commits include
clock, power-management, and unbind fixes. The ES8311 file itself has
six commits in local history, with the original lookup still present. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Affected systems use the ES8311 driver and the
managed clock implementation. With MCLK present, each repeated bind
retains a clock handle and devres record. With the real clock helper
active but the optional clock absent, it still retains a devres record.
The no-clock-framework stub returns `NULL` directly. |
| 8.2 Trigger | The card binds again while the same codec I²C driver
binding persists. The retention follows directly from the callbacks and
requires no race. Ordinary playback does not call either probe. I
verified the administrative bind path and found no evidence of an
unprivileged trigger or field frequency. |
| 8.3 Severity | **Medium.** Kernel resource use grows with repeated
card binds and is reclaimed on codec driver detach. The reviewed
evidence establishes retention, with no documented ES8311 crash, OOM, or
data loss. |
| 8.4 Trade-off | **Moderate benefit for affected systems, low
regression risk.** The fix bounds acquisition to one per codec binding.
Rate discovery still occurs on every card bind. Earlier handling of
lookup errors is the principal change in probe behavior. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the verified lifetime
mismatch, a clean standalone application, a successful object build, and
callback tests. The limitations are the narrow trigger, unknown field
incidence, and lack of ES8311 hardware validation.

**9.2 Record:** I applied the requested criteria against the local
stable rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — ownership and teardown order
verified. The object compiled and four mocked callback cases passed.
Hardware validation remains open. |
| Fixes a real bug | **PASS** — card teardown leaves the old managed
acquisition on the still-bound codec device. |
| Important issue | **PASS** — repeated binds accumulate kernel
resources for the lifetime of the codec binding. |
| Small and contained | **PASS** — 4 added lines and 6 removed lines in
one driver. |
| No new feature or API | **PASS** — the patch relocates an existing
optional-clock lookup. |
| Applies to this checkout | **PASS** — both hunks applied as written
and the patched driver compiled. |

**9.3 Record:** No exception category is needed. This is a resource-
lifetime fix.

**9.4 Record:** Backport the standalone commit as written to v7.3.6.

### Verification

- **Phase 1** — Located `5cc3c8f7264e` by a path-limited subject search
  and checked the full commit message, authorship, and trailers against
  the supplied candidate.
- **Phase 2** — Compared `git show --numstat` and both diff hunks with
  the local callbacks. Read the optional-clock, clock-rate,
  `dev_err_probe()`, and reverse devres-release implementations to
  verify ownership and error handling.
- **Phase 3** — Blamed both probe regions, inspected `baf9899122b0`, and
  checked release ancestry with `git merge-base --is-ancestor`. Reviewed
  path-limited file, author, and function-name histories, the bias-level
  fix, and `MAINTAINERS`.
- **Phase 4** — Ran `b4 dig -c`, `-a`, and `-w`. Some individual lookups
  returned 503, and direct web views failed. Downloaded both complete
  revision-thread mboxes, compared their patch bodies, and read the
  cover letters, recipients, and replies. Stable-list queries returned
  403 on retry, and secondary searches yielded no matching discussion.
- **Phase 5** — Semcode was unavailable. Used source searches and manual
  tracing through I²C dispatch, ASoC registration, card bind/unbind,
  clock acquisition/release, sysfs permissions, and the sibling codec
  drivers.
- **Phase 6** — Verified the tag and Makefile version, compared the
  local file with the candidate parent, checked for equivalent fixes,
  and ran the clean-apply check. Built the patched object in an isolated
  configuration and used `nm` to confirm it references the real
  `devm_clk_get_optional()` symbol. The checkout’s driver file was
  untouched.
- **Phase 7** — Checked the codec Kconfig and Makefile entries, the ASoC
  maintainer entry, and the latest 20 local codec-directory commits.
- **Phase 8** — Ran the two patched probe bodies in a host harness with
  mocked kernel services. Present and absent clocks each produced one
  lookup across three component-probe calls, with a fresh rate read each
  time. Injected `-EPROBE_DEFER` and `-EIO` both returned before
  component registration. These tests validate callback behavior.
  Physical hardware behavior and field incidence remain unverified.
- **Phase 9** — Read the local stable rules and weighed the verified
  resource retention, application and test results, narrow trigger, and
  hardware-testing gap.

**YES**

 sound/soc/codecs/es8311.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/es8311.c b/sound/soc/codecs/es8311.c
index 6fe3ae41afbd5..6c89cddacc13c 100644
--- a/sound/soc/codecs/es8311.c
+++ b/sound/soc/codecs/es8311.c
@@ -889,12 +889,6 @@ static int es8311_component_probe(struct snd_soc_component *component)
 
 	es8311 = snd_soc_component_get_drvdata(component);
 
-	es8311->mclk = devm_clk_get_optional(component->dev, "mclk");
-	if (IS_ERR(es8311->mclk)) {
-		dev_err(component->dev, "invalid mclk\n");
-		return PTR_ERR(es8311->mclk);
-	}
-
 	es8311->mclk_freq = clk_get_rate(es8311->mclk);
 	if (es8311->mclk_freq > 0 && es8311->mclk_freq < ES8311_MCLK_MAX_FREQ)
 		es8311_set_sysclk_constraints(es8311->mclk_freq, es8311);
@@ -943,6 +937,10 @@ static int es8311_i2c_probe(struct i2c_client *i2c_client)
 	if (es8311 == NULL)
 		return -ENOMEM;
 
+	es8311->mclk = devm_clk_get_optional(dev, "mclk");
+	if (IS_ERR(es8311->mclk))
+		return dev_err_probe(dev, PTR_ERR(es8311->mclk), "invalid mclk\n");
+
 	es8311->regmap =
 		devm_regmap_init_i2c(i2c_client, &es8311_regmap_config);
 	if (IS_ERR(es8311->regmap))
-- 
2.53.0

