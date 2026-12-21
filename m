Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875241;
	b=HAB3WzqLP50yh4Ryflk8t8BRF65pbs0Ou1nYqkJIhnKbp2hHOu8g+qDLNLUJOqMvnubo
	 enjqUb0crTkpJEUWy54SpvGZOsO47RZ1gepurGBrrLHQxp0YHmiVrs4umDnU3gy1I9sJZ
	 e5SWqYu1gKb7yFXXxbHsRkmyMerdcMkfgm6t/55WePF1X5vobsbLXsCwgVNy/F6qI7Sfp
	 HAw6AHvq+EWnntco5vD4RrTNfy7G4B3m53wcoeB7bR2uS1WY25r70sNZmnrXwt30ehRhq
	 0+TagXHPCxqKZ7PLXxrh1qcfs3BVjJlfDdsp4djI8hC4PN2tj1KdhSSgCXKmAc7/7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875241;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gfmS3oDbJvgE5hxyaU1OF4dVEECNqSA+8L3DSnNXo1w=;
	b=OW8wv/c+EVfWGrle/Is5HJmN/wHE5VtfV/z2QOu20a8UDvDJGNFX0bQFXQ1F5XNI5++F
	 w7+N8rt7m4WMJJ38FFpZ+c/6WYZ7krztvW8XxZfmRzZsEFaSqU4rvKmBIQQT65L0Tg7UC
	 ZT1fyZRD5159MrdKy1MudXZlXRP0nYaQ+M8+zuldwowo1OFDLlAC42L/r1f8eCcsjs3vy
	 yiutwHb3g1vQ4n4nPnRN27aAJMSJsdu9+CwSoC/h9454zLoUHet7u2kwvH7Ihw5GSlAoS
	 IesMyztMjCebxm9+Qh7lVVc2HDVDBqdLtIsBD/nOw/FpkxchE9Uk9+pHShRO+thjkfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2Sqs78j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0036192CC5;
	Mon, 21 Dec 2026 17:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2Sqs78j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90851F00AC4;
	Mon, 21 Dec 2026 17:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875241;
	bh=gfmS3oDbJvgE5hxyaU1OF4dVEECNqSA+8L3DSnNXo1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M2Sqs78j1U6yYYdjBzN+ottjMR0U+yVigwHYxWPmBf6NmcBMiJM5uwF5re5maT5jj
	 O6aMO2rY4PT45UF0Mt1AlvH3fOQesPBqgwuefshst/Ymr26fbgv15e5tgjcxWeJxu1
	 bi8L6rBDXexC0C8zt+W+2uHkR7sLqp5oqAaq31k63MSyetzBLs8QWknslR+UoKKzlo
	 UOeRrKg9iU8cnt/ABBSb2s21gG2AWkxX9fbJw4KbeUj1wSPpKOQZfEuyUM2pm5jMcE
	 p+8Fe0tPRN5YzZz4c3FNPjPSbOT9E5/Df2ypoGEMg193Os6aj/PN4Jm9DMebHqN3LJ
	 hOLipdEmjs1eQ==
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
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: codecs: max98095: Move mclk acquisition to the i2c probe
Date: Mon, 21 Dec 2026 12:07:10 -0500
Message-ID: <20261221171316.1184659-1115-sashal@kernel.org>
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

[ Upstream commit 8635b9033d039bdad19e65faf0450d738d34527f ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the codec clock with devm_clk_get(component->dev, ...) in the component
probe therefore leaks a clk reference on every card bind/unbind cycle.

Move the devm_clk_get() to max98095_i2c_probe() so the clk reference is
tied to the physical device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-15-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8635b9033d039` to the checked-out v7.3.6 tree.** Each time
an ASoC card rebinds while its MAX98095 I²C driver stays bound, the
local driver acquires another `mclk` handle. Card teardown leaves that
handle and its managed allocation on the I²C device. The patch acquires
the clock once per I²C probe, applies cleanly, and passed an ARM build
and an emulated callback test. [Local clock
acquisition](/home/sasha/linux-cve/sound/soc/codecs/max98095.c:1994) ·
[I²C resource lifetime](/home/sasha/linux-cve/drivers/i2c/i2c-core-
base.c:582)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: codecs: max98095`. The verb is *Move*.
The stated intent is to acquire the master clock in the I²C probe. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>`, `Link:
https://patch.msgid.link/20260923061305.4041197-15-
chancel.liu@oss.nxp.com`, `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete trailers. |
| 1.3 Body | The author describes a clock reference accumulating on each
card bind/unbind cycle because `component->dev` is the I²C device. The
message gives no affected version, crash trace, or measured user impact.
|
| 1.4 Hidden fix | The subject describes a code move, but the body
explicitly identifies a repeatable resource leak. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/max98095.c`, with five
insertions and five deletions across two probe functions. |
| 2.2 Both hunks | The first removes `devm_clk_get()` and its deferred-
probe check from `max98095_probe()`. The second inserts them in
`max98095_i2c_probe()`, after regmap setup and before component
registration. Both hunks affect initialization. |
| 2.3 Mechanism | Each successful managed lookup adds a release record
to the I²C device. With the common clock framework, it also allocates a
consumer handle and takes a clock-core reference. Rebinding overwrites
`max98095->mclk` while the previous acquisition remains held. [Managed
lookup](/home/sasha/linux-cve/drivers/clk/clk-devres.c:22) · [Clock
consumer creation](/home/sasha/linux-cve/drivers/clk/clk.c:4261) |
| 2.4 Quality and risk | The new placement keeps the handle valid
through component teardown. Only `-EPROBE_DEFER` stops probe, as before.
One behavioral difference matters: a transient non-defer error such as
`-ENOMEM` is now retained until the next I²C probe, so a card rebind
alone cannot retry it. Clock-rate and bias callbacks already guard error
pointers. [Allocation error](/home/sasha/linux-cve/drivers/clk/clk-
devres.c:31) · [Rate guard](/home/sasha/linux-
cve/sound/soc/codecs/max98095.c:1132) · [Bias guard](/home/sasha/linux-
cve/sound/soc/codecs/max98095.c:1378) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame attributes the current lookup to
`2dd1637f5a7c6`, the codec-to-component conversion. Following it back
shows `e3048c3d2be5b` introduced the managed lookup in the codec probe.
That commit first appeared in v3.16 and is an ancestor of local `HEAD`.
|
| 3.2 `Fixes:` target | The candidate has no `Fixes:` trailer. The
introducing commit was identified independently from the diff and
history. |
| 3.3 File history | `317e21532e6ff` added the `IS_ERR()` guard already
present locally. The upstream parent also has `2e4e627eda15d`, a DAI
format change. Its 14 lines explain the patch offset and are independent
of clock ownership. |
| 3.4 Author | Chancel Liu has prior ASoC clock and card-lifecycle
changes, including `4c51a83a4fe85` and `de27e0cadcce0`. Mark Brown, the
second signatory, is a listed ASoC maintainer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 Dependencies | The device pointer, `mclk` field, clock API, error
handling, and registration callback all exist locally. The patch builds
and the callbacks run on v7.3.6 without another series patch. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched patch 14/21. The
September 21 v1, September 23 v2, and committed diff have the same patch
ID. V2 incorporated Cezary Rojewski’s subject-prefix feedback. Neither
retrieved thread contained a direct reply or objection to the MAX98095
patch. [Original v1](https://lists.openwall.net/linux-
kernel/2026/09/21/1321) · [Matched v2](https://patch.msgid.link/20260923
061305.4041197-15-chancel.liu@oss.nxp.com) |
| 4.2 Review | `b4 dig -w` identified ASoC maintainers Mark Brown and
Liam Girdwood, ALSA maintainers Jaroslav Kysela and Takashi Iwai, and
the `linux-sound` and `linux-kernel` lists among the recipients. Brown’s
series reply explicitly lists this commit. No individual `Reviewed-by`
or `Tested-by` was found for patch 14. [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/09/23/2588) |
| 4.3 Bug report | The commit link leads to the submission. The cover
letter says the author confirmed the broader lifetime problem on WM8962
and identified MAX98095 by code inspection. The author explicitly
reported no hardware test for these individual fixes. No MAX98095 field
report or affected-user count was found. [Series cover
letter](https://lists.openwall.net/linux-kernel/2026/09/23/611) |
| 4.4 Series | The series addresses analogous problems in 21 codec
files. Patch 13 moves the MAX98090 clock acquisition. Patch 14 changes
only MAX98095 and was verified independently. [Series
listing](https://lists.openwall.net/linux-kernel/2026/09/23/611) |
| 4.5 Stable discussion | The stable-list mirror returned no matches for
MAX98095 with either “mclk acquisition” or “unbind”. A broader search
returned discussion of the earlier error-pointer guard. I found no
stable nomination or objection specific to this lifetime fix in the
searched material. [Stable archive search](https://lore-
kernel.gnuweeb.org/stable/?q=s%3Amax98095+%22mclk+acquisition%22) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `max98095_probe()` and `max98095_i2c_probe()` are the
only modified functions. |
| 5.2 Callers | The I²C core calls the latter through
`i2c_driver.probe`. ASoC calls the former through
`snd_soc_component_probe()` when binding a card.
`snd_soc_component_alloc()` stores the device supplied at registration,
which this codec passes as `&i2c->dev`. [I²C
dispatch](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:593) ·
[Component device](/home/sasha/linux-cve/sound/soc/soc-component.c:32) ·
[Component dispatch](/home/sasha/linux-cve/sound/soc/soc-
component.c:328) |
| 5.3 Callees and teardown | The I²C probe allocates private state,
initializes regmap, and registers the component. The component probe
resets and programs the codec. On card unbind, ASoC invokes
`max98095_remove()` and clears `component->card`. The codec remove
callback handles jack detection and the IRQ. The I²C core releases its
devres group on driver detach or failed I²C probe. [Card
teardown](/home/sasha/linux-cve/sound/soc/soc-core.c:1425) · [Codec
remove](/home/sasha/linux-cve/sound/soc/codecs/max98095.c:2088) · [I²C
release](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:612) |
| 5.4 Reachability | The in-tree Snow machine driver registers its card
on a separate platform device. Card binding reaches
`snd_soc_bind_card()` → `soc_probe_link_components()` →
`soc_probe_component()` → the codec callback. The Snow device tree
supplies the MAX98095 with a named `mclk`. This establishes a concrete
configuration where a card rebind can reacquire the clock. [Snow
driver](/home/sasha/linux-cve/sound/soc/samsung/snow.c:213) · [ASoC
bind](/home/sasha/linux-cve/sound/soc/soc-core.c:2063) · [Snow device
tree](/home/sasha/linux-
cve/arch/arm/boot/dts/samsung/exynos5250-snow.dts:34) |
| 5.5 Siblings | Local MAX98090 has the same component-probe
acquisition. Local MAX98088 already acquires its clock after regmap
setup in its I²C probe and handles deferral there.
[MAX98090](/home/sasha/linux-cve/sound/soc/codecs/max98090.c:2426) ·
[MAX98088](/home/sasha/linux-cve/sound/soc/codecs/max98088.c:1744) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local bug | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile agrees. The affected clock acquisition is
present at line 1994. [Makefile](/home/sasha/linux-cve/Makefile:2) ·
[Local driver](/home/sasha/linux-cve/sound/soc/codecs/max98095.c:1994) |
| 6.2 Backport difficulty | Clean apply. Both hunks matched with a
14-line offset and required no edits. The patched driver compiled for
ARM with `exynos_defconfig`, including `CONFIG_SND_SOC_MAX98095=y` and
`CONFIG_COMMON_CLK=y`. |
| 6.3 Equivalent fixes | The earlier guard fix is present. Inspection of
the live lookup, removal callback, and file history found no existing
fix for the reference accumulation. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** The patch changes one ASoC codec
driver. The in-tree Snow board selects that driver. [Codec
configuration](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1432) ·
[Snow configuration](/home/sasha/linux-cve/sound/soc/samsung/Kconfig:92)
|
| 7.2 Activity | The last 20 local codec-directory commits include
clock, unbind, power-management, and GPIO fixes. The MAX98095 file
history separately establishes that this particular acquisition dates to
2014. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using MAX98095 with a successfully acquired
clock. The Exynos5250 Snow device tree is a verified example. |
| 8.2 Trigger | The card must bind again while the codec I²C driver
remains bound. The manual driver bind/unbind attributes have mode
`0200`. I found an administrative userspace path and no ordinary
unprivileged PCM trigger. Field frequency is unknown. [Driver bind
attributes](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 8.3 Severity | **MEDIUM.** Each additional successful acquisition
retains a consumer handle, clock-core reference, and devres record until
I²C teardown. The growth is repeatable and tied to card binds. No
MAX98095 crash, OOM, or data corruption was verified. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** A five-line
move stops the accumulation and preserves operation with an absent
clock. The material risk is the earlier lookup and longer retention of a
non-defer error. The deferred-provider and absent-clock branches both
passed the callback test. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** verified local leak, in-tree board
configuration, matching resource lifetime, clean application, successful
ARM build and callback tests. **Against:** rebind-specific impact,
earlier lookup, and no MAX98095 hardware test. **Unresolved:** on-device
behavior and field incidence. |
| 9.2 Stable criteria | **1. PASS** — ownership verified in source and
patched callbacks exercised with emulated dependencies. **2. PASS** —
repeated acquisition retains real resources. **3. PASS** — cumulative
kernel resource loss, medium severity. **4. PASS** — one file, +5/−5.
**5. PASS** — no new feature or API. **6. PASS** — exact upstream diff
applies and builds. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 Exception | None needed. This qualifies as a resource-leak fix. |
| 9.4 Decision basis | The local tree has a demonstrated ownership
mismatch. The candidate corrects it at the acquiring call site, with no
prerequisite or backport adjustment. |

### Verification

- **Phase 1.** A path-limited subject search located `8635b9033d039` on
  `origin/master`. `git show` confirmed the subject, author, full body,
  and all three trailers.
- **Phase 2.** `git show --numstat` and the two hunks confirmed the
  scope and placement. Reading both clock consumers, `__devm_clk_get()`,
  `clk_hw_create_clk()`, and `__clk_put()` verified allocation, error
  handling, reference acquisition, and release.
- **Phase 3.** Line-limited blame, `git show`, path-limited file and
  author histories, and `git merge-base --is-ancestor` established the
  introduction, component conversion, and guard change. The introduction
  is absent from v3.15 and present in v3.16-rc1 and local `HEAD`.
  Comparing the candidate parent’s file to `HEAD` isolated the unrelated
  DAI-format difference.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` identified the
  submission, revisions, recipients, and thread. Some direct archive
  requests returned HTTP 403 or 503, and one alternate endpoint timed
  out. A working mirror supplied 33 v1 messages and 28 v2 messages. Both
  patch emails and the committed diff produced patch ID
  `d8e1bb3cff4de7868231108dfb46ce7c5074ec42`. I checked the cover
  letter, maintainer reply, direct replies, and stable-list searches.
  [v1 thread](https://lore-kernel.gnuweeb.org/linux-
  sound/20260921104640.1941554-1-chancel.liu@oss.nxp.com/) · [v2
  thread](https://lore-kernel.gnuweeb.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/)
- **Phase 5.** With semcode unavailable, source searches and callback-
  table inspection traced I²C probe, ASoC registration, card
  bind/unbind, component removal, and devres release. I also checked the
  Snow machine driver, device tree, sysfs permissions, and both sibling
  codecs.
- **Phase 6.** `git describe`, the Makefile, and the `HEAD` hash
  established the target. Worktree and index `git apply --check` passed.
  I applied the patch only to a temporary source copy. After supplying
  files omitted from the initial temporary build input, the ARM build
  succeeded. Disassembly confirmed the sole `devm_clk_get` call precedes
  component registration in `max98095_i2c_probe()`. The checked-out
  driver still matches `HEAD`.
- **Phase 7.** `MAINTAINERS`, the codec and Snow Kconfig entries, and
  the last 20 path-limited codec commits verified maintainership,
  hardware scope, and subsystem activity.
- **Phase 8.** A QEMU ARM harness executed the compiled patched driver
  callbacks with simulated clock, registration, and register-I/O
  services. With a clock present and with `-ENOENT`, three component
  probe/remove cycles each retained exactly one lookup per I²C probe.
  With `-EPROBE_DEFER`, the I²C probe returned that error before
  registering the component. Physical MAX98095 operation and field
  frequency remain **unverified**.
- **Phase 9.** I checked the local stable rules against the verified
  lifetime, patch size, API scope, application, build, and callback-test
  results.

**YES**

 sound/soc/codecs/max98095.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/max98095.c b/sound/soc/codecs/max98095.c
index d93436046849b..aff7f0d985850 100644
--- a/sound/soc/codecs/max98095.c
+++ b/sound/soc/codecs/max98095.c
@@ -1991,11 +1991,6 @@ static int max98095_probe(struct snd_soc_component *component)
 	struct i2c_client *client;
 	int ret = 0;
 
-	max98095->mclk = devm_clk_get(component->dev, "mclk");
-	if (IS_ERR(max98095->mclk))
-		if (PTR_ERR(max98095->mclk) == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
-
 	/* reset the codec, the DSP core, and disable all interrupts */
 	max98095_reset(component);
 
@@ -2139,6 +2134,11 @@ static int max98095_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	max98095->mclk = devm_clk_get(&i2c->dev, "mclk");
+	if (IS_ERR(max98095->mclk))
+		if (PTR_ERR(max98095->mclk) == -EPROBE_DEFER)
+			return -EPROBE_DEFER;
+
 	max98095->devtype = (uintptr_t)i2c_get_match_data(i2c);
 	i2c_set_clientdata(i2c, max98095);
 	max98095->pdata = i2c->dev.platform_data;
-- 
2.53.0

