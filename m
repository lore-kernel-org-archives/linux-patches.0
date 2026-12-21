Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874052;
	b=kBAPmqjNeXkUJmMunwE1Aq/N6I8VLswhq81S5l64XJo9WHQTrw1RdrhWdUZsX7yFUOk4
	 6RwRGdPpSFyJLC9qicc6Jb0QeLybDb8FJtyGc2yPXTlctxtvbh3ODgh1fsHEjImACDKMk
	 yFc3edZsuE1pbo9xPtXYGkEi9ukn72bxjuUFBleKjHzVL+iTlR7qt1goVzlteFBjm9rVr
	 tGE6COBRxpjBMxMPYnZuVJHQObynHY4mVshf4cWF4J/CWpVkPVp3/gBu+cNT3KRgN/2xF
	 GCj2gLl0X9EdaqgaMZLX+Z/GG5jJRIvoWINK2pwUAxsbRjjrjJI4No5iMoRuLJL1Ovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=AvKxwyqwkSrH0uyQ2HiRJCF3cvbPYhietHk4EF9kLc0=;
	b=i1e2TNfrhbzXBOmCujOBfrdG1/7jcqZNv921aRDufSWoadumiDBGnoAGB45JXGMhZR7O
	 q77QhWqqPsbRG/3ivJ+nrng2ZzvHRnYvBwFrtOnII/AwnaXoye5MWKYAHD8VoOOEEqYkI
	 aY5Pp0aoRHDzXykPGRAPExorbYS4CMBCysCwkxs5dZwd8+ALQ7pPh1auIi2vKsnDpaGIT
	 w09RGB2bhXPG6ZsOkF30YzttrLVd0N7hQ1IrBdGUYXS2sgSsgyIfkl213DPxDtmumFjoY
	 aW73DHRmynj/MolFgQ6wTE5O2VuJPAOTVRGUM2B/no404VOPoSruyh4F48Ws1iqc5Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwUgPt0B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9F5608F776;
	Mon, 21 Dec 2026 17:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwUgPt0B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4730E1F000DD;
	Mon, 21 Dec 2026 17:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874052;
	bh=AvKxwyqwkSrH0uyQ2HiRJCF3cvbPYhietHk4EF9kLc0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kwUgPt0BlbCjAHmxqXI7DD+SJwnBa0sYxjwwqFIAWIV8/JYGDI3vyDIGn3MZ4/oGb
	 1jnXdb9MQcSenxD0RAdkXab+HECsyD3I+zVnCwclmq4P79uepvf6E6qpqv74TMfVfi
	 rndl5Y6SCrSNdpCdRB+P0DvKdgPQTKQ1B1CRvFWcjw43sA0WDXtZI1oHQIqMas1ZOO
	 cYbG4uNN+elGyxbR34caLC2iSyllI9eFLUGsaKXjpC+nYj8bqTIpfsT4pZXzc783EE
	 MAfTclYq9AgN3ZSkAmWYvWCSvbpJU+TyuADJ7/v9OYS2hdXP39S/TWAMpfuzYU5NYm
	 T/jZJV/f2zsmA==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: codecs: es8323: Move mclk acquisition to the i2c probe
Date: Mon, 21 Dec 2026 11:56:08 -0500
Message-ID: <20261221171316.1184659-453-sashal@kernel.org>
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

[ Upstream commit be9bc47e2569ac387289ee1cbf3dd93330a663b7 ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the mclk with devm_clk_get_optional(component->dev, ...) in the
component probe therefore leaks a clk reference on every card
bind/unbind cycle.

Move the devm_clk_get_optional() to es8323_i2c_probe() so the clk
reference is tied to the i2c device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-7-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `be9bc47e2569` to the checked-out Linux v7.3.6 tree.** Each
ASoC card rebind can acquire another ES8323 master-clock reference while
the I²C codec stays bound. The local driver retains those references
until I²C driver detach. The patch acquires the clock once per I²C
probe, applies cleanly, and compiled for arm64. The patched probe
callbacks also passed focused tests with mocked clock and device APIs.
ES8323 hardware testing remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: codecs: es8323`. The verb is **Move**.
The stated intent is to acquire `mclk` in the I²C probe. |
| 1.2 Tags | In order, `Signed-off-by: Chancel Liu
<chancel.liu@nxp.com>`, `Link: https://patch.msgid.link/20260923061305.4
041197-7-chancel.liu@oss.nxp.com`, and `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete trailers. |
| 1.3 Body | The author describes a clock reference retained across each
card unbind because `component->dev` is the I²C device. The message
gives the lifecycle trigger and root cause. It supplies no affected
version, crash trace, or end-user report. |
| 1.4 Hidden fix | The subject describes moving code. The body
explicitly identifies a repeatable resource leak, and the local
ownership and release paths confirm it. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/es8323.c`, with **6
additions and 9 deletions** across two existing probe functions. |
| 2.2 Both hunks | `es8323_probe()` loses the clock lookup, its error
check, and the static-clock warning. It still enables the clock and
writes the two codec registers. `es8323_i2c_probe()` gains the lookup
after setting client data and before creating the regmap or registering
the component. |
| 2.3 Mechanism | Each successful managed lookup adds a resource record
to the I²C device. With a real common-clock provider it also creates a
clock consumer and takes a reference. Card removal disables the clock
but leaves that managed record in place. The next component probe
acquires another record and overwrites the driver’s saved handle. |
| 2.4 Quality and risk | The lookup uses the same device and clock name.
An absent optional clock still permits probe. A lookup error now stops
I²C probe before component registration, and `dev_err_probe()` preserves
the error, including `-EPROBE_DEFER`. Clock enabling, bias handling, and
register programming stay on their existing paths. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The lookup dates to `b97391a604b9` (“ASoC: codecs: Add
support for ES8323”), by Binbin Zhou. Ancestry checks place it in
v6.13-rc1 and v6.13, after v6.12. It is an ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspecting the blame result independently confirmed that the original
driver introduced the lookup in component probe. |
| 3.3 Related history | `c17892097011` fixed an allocation check in I²C
probe. `d338a78f5d45` propagated resume cache-sync errors. Neither
addresses clock ownership. The candidate belongs to a multi-codec
series. |
| 3.4 Author | Chancel Liu has prior ASoC clock work in this tree,
including `4c51a83a4fe8` on NAU8822 MCLK management. Local `MAINTAINERS`
lists Liam Girdwood and Mark Brown for ASoC. Brown signed this commit. |
| 3.5 Prerequisites | No sibling patch is required. The intervening
upstream ES8323 change `1427806905e4` concerns selectable DAI formats.
The candidate uses interfaces present locally and builds independently.
|

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by exact
patch ID. It found v1 on September 21 and v2 on September 23, 2026. The
published ES8323 diffs have the same before-and-after blob IDs. V2 added
`codecs:` to the subject. Brown’s v1 comment about device-tree
allocations was explicitly redirected to DA7218. I found no outstanding
ES8323 objection or reviewer stable nomination. [V1
patch](https://lkml.iu.edu/2609.2/13376.html) · [V2 patch](https://patch
.msgid.link/20260923061305.4041197-7-chancel.liu@oss.nxp.com) · [Review
clarification](https://lists.openwall.net/linux-kernel/2026/09/22/232) |
| 4.2 Review | `b4 dig -w` confirmed both ASoC maintainers, the `linux-
sound` and `linux-kernel` lists, and other sound developers received the
submission. Brown’s sign-off is recorded. There is no ES8323 `Reviewed-
by` or `Tested-by` trailer. [Submission
headers](https://lists.openwall.net/linux-kernel/2026/09/23/626) |
| 4.3 Bug report and testing | The commit link leads to the patch. The
cover letter says Liu observed the leak pattern during WM8962 card
cycling and identified ES8323 by code analysis. Liu explicitly reported
lacking hardware to test the individual fixes. No ES8323 incident or
affected-user count was established. [Author’s cover
letter](https://lists.openwall.net/linux-kernel/2026/09/23/611) |
| 4.4 Series | This is patch 6 of 21. Neighboring patches make analogous
changes to ES8316 and ES8311 in their own files. The ES8323 patch calls
no code added by either. [Series cover
letter](https://lists.openwall.net/linux-kernel/2026/09/23/611) |
| 4.5 Stable discussion | Archive and indexed searches produced no
verified stable-specific nomination, objection, or exclusion reason for
this fix. Direct stable-archive queries were inaccessible, so coverage
is incomplete. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The modified functions are `es8323_probe()` and
`es8323_i2c_probe()`. |
| 5.2 Callers | `i2c_device_probe()` dispatches the codec’s I²C
`.probe`. Independently, `snd_soc_bind_card()` →
`soc_probe_link_components()` → `soc_probe_component()` →
`snd_soc_component_probe()` dispatches the codec’s component `.probe`.
Both are driver lifecycle paths. |
| 5.3 Callees and ownership | ES8323 registers its component with
`&i2c_client->dev`. `snd_soc_component_alloc()` stores that device in
`component->dev`. The clock helper attaches its release action there.
`snd_soc_unbind_card()` runs component teardown. `i2c_device_remove()`
releases the I²C resource group, which invokes the clock release action
and `clk_put()`. |
| 5.4 Reachability | The local Firefly ITX-3588J device tree connects a
`simple-audio-card` to an ES8323 and supplies a named `mclk`. The
simple-card platform driver registers that card separately from the
codec. The driver core exposes owner-write-only bind/unbind attributes,
giving a privileged userspace path to card reprobe. [Board card
link](/home/sasha/linux-cve/arch/arm64/boot/dts/rockchip/rk3588-firefly-
itx-3588j.dts:79) · [Codec clock](/home/sasha/linux-
cve/arch/arm64/boot/dts/rockchip/rk3588-firefly-itx-3588j.dts:356) |
| 5.5 Similar patterns | The local ES8316 and ES8311 drivers also call
`devm_clk_get_optional(component->dev, "mclk")`. Their separate upstream
fixes are `d009170e12ad` and `5cc3c8f7264e`. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile independently reports 7.3.6. The old lookup
is present at [es8323.c line 661](/home/sasha/linux-
cve/sound/soc/codecs/es8323.c:661). |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted both
hunks with line offsets only. Applying the unchanged patch to a
temporary source copy with zero fuzz also succeeded. The patched arm64
driver object compiled with the common clock framework and ES8323
enabled. |
| 6.3 Equivalent fix | The local file history and current teardown code
show no equivalent fix. Component removal has no managed clock put, and
component probe still repeats the lookup. [Codec
removal](/home/sasha/linux-cve/sound/soc/codecs/es8323.c:713) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** The change is confined to one ASoC
I²C codec driver. The shared ASoC, I²C, and clock implementations do not
change. |
| 7.2 Activity | The latest 20 local `sound/soc/codecs/` commits include
clock-gating, runtime-PM, and codec register fixes. The subsystem is
active, while blame dates this particular lookup to the driver’s
introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_SND_SOC_ES8323` with an
affected clock implementation. The Firefly board supplies a concrete in-
tree configuration. |
| 8.2 Trigger | The card is rebound while the codec’s I²C driver remains
attached. Every successful repeat lookup on the verified common-clock
path retains another managed record. Ordinary PCM playback does not call
either probe. The verified manual trigger requires privileged access.
Field frequency and an unprivileged trigger are unverified. |
| 8.3 Severity | **MEDIUM.** A real clock consumer and its reference
accumulate per rebind when `mclk` exists. Even an absent optional clock
leaves a managed record in the inspected clock implementation. I found
no ES8323 evidence of a crash, audio failure, or OOM. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The fix
prevents cumulative resource retention on a supported device. The
material behavior change is earlier clock discovery and error reporting.
The optional-clock and deferred-probe cases both passed the focused
callback checks. |

### Phase 9 — Synthesis

**9.1 Record:** The local leak follows directly from the two
independently verified lifetimes. The patch uses the same clock consumer
device, requires no prerequisite, applies unchanged, and builds. The
main limitations are the administrative trigger, unknown field
frequency, and lack of an ES8323 hardware test. None alters the
reference accounting.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS.** The ownership trace, arm64
object build, and mocked probe tests support the fix. Hardware behavior
remains unverified. |
| 2. Fixes a real bug | **PASS.** A card rebind acquires another device-
managed clock resource before the previous one is released. |
| 3. Important issue | **PASS.** Repeatable kernel resource retention on
supported hardware, with medium severity. |
| 4. Small and contained | **PASS.** One driver, two probe functions, 6
additions and 9 deletions. |
| 5. No new feature or API | **PASS.** It moves an existing clock
request and uses an existing probe-error helper. |
| 6. Applies to the local tree | **PASS.** Both hunks applied with zero
fuzz and the patched object compiled. |

**9.3 Record:** No exception category is needed. This qualifies as a
resource-leak fix.

**9.4 Record:** The benefit of acquiring one clock handle per I²C
binding outweighs the limited risk of performing the lookup earlier.

### Verification

- **Phase 1.** Read the commit object and complete trailers. The local
  `master` subject search had no match. The same file-scoped search on
  `origin/master` identified `be9bc47e2569ac387289ee1cbf3dd93330a663b7`.
- **Phase 2.** Inspected the full diff, `--numstat`, both local probe
  bodies, bias handling, and removal. `git diff --check` passed. [ES8323
  component probe](/home/sasha/linux-cve/sound/soc/codecs/es8323.c:656)
- **Phase 3.** Blamed both edited regions, inspected the introducing
  commit, checked release-tag and `HEAD` ancestry, and read file-,
  function-, and author-scoped history. Verified the allocation-check,
  resume, and DAI-format changes separately.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the recovered
  28-message v2 mailbox, v1 review clarification, and archived
  submissions. Some Lore requests returned HTTP 403 or 503. Mirrors
  supplied the patch, cover letter, and review correction. A
  comprehensive stable-list result remains **unverified**. [V2 cover
  letter](https://lists.openwall.net/linux-kernel/2026/09/23/611) · [V1
  clarification](https://lists.openwall.net/linux-kernel/2026/09/22/232)
- **Phase 5.** Semcode was unavailable. Scoped `git grep`, `rg`, and
  direct reads established the callbacks, component device assignment,
  clock allocation, card teardown, I²C group release, sysfs permissions,
  and sibling patterns. An initial search included an unmatched path
  glob and was rerun against explicit files. [Component device
  assignment](/home/sasha/linux-cve/sound/soc/soc-component.c:32) ·
  [Managed clock acquisition](/home/sasha/linux-cve/drivers/clk/clk-
  devres.c:22) · [Card unbind](/home/sasha/linux-cve/sound/soc/soc-
  core.c:1995) · [I²C cleanup](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-base.c:637)
- **Phase 6.** Verified `HEAD`, Makefile version, local file history,
  and clean patch applicability. The workspace `.config` disables ASoC,
  so I used a temporary arm64 configuration with
  `CONFIG_SND_SOC_ES8323=m` and `CONFIG_COMMON_CLK=y`. Kbuild produced
  `es8323.o`, and symbol inspection confirmed it references the real
  clock APIs. The checkout’s driver file remained unmodified.
- **Phase 7.** Checked the codec Kconfig and Makefile, the ASoC
  maintainer entry, and the latest 20 local codec-subsystem commits.
  [Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1289) ·
  [Maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **Phase 8.** Traced the Firefly board configuration through simple-
  card registration and ASoC binding. Ran the patched probe bodies with
  mocked dependencies. Assertions passed for a present clock, an absent
  clock, repeated component probe with one lookup, `-EPROBE_DEFER`,
  `-ENOMEM`, and clock-enable failure. ES8323 hardware operation, field
  incidence, and downstream failure severity remain **unverified**.
- **Phase 9.** Checked the findings against the local stable rules. The
  decision rests on the demonstrated resource lifetime mismatch, the
  independent patch, and its verification on v7.3.6. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

**YES**

 sound/soc/codecs/es8323.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/es8323.c b/sound/soc/codecs/es8323.c
index 03d516d70c435..9bf861c88297b 100644
--- a/sound/soc/codecs/es8323.c
+++ b/sound/soc/codecs/es8323.c
@@ -658,15 +658,6 @@ static int es8323_probe(struct snd_soc_component *component)
 	struct es8323_priv *es8323 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	es8323->mclk = devm_clk_get_optional(component->dev, "mclk");
-	if (IS_ERR(es8323->mclk)) {
-		dev_err(component->dev, "unable to get mclk\n");
-		return PTR_ERR(es8323->mclk);
-	}
-
-	if (!es8323->mclk)
-		dev_warn(component->dev, "assuming static mclk\n");
-
 	ret = clk_prepare_enable(es8323->mclk);
 	if (ret) {
 		dev_err(component->dev, "unable to enable mclk\n");
@@ -774,6 +765,12 @@ static int es8323_i2c_probe(struct i2c_client *i2c_client)
 
 	i2c_set_clientdata(i2c_client, es8323);
 
+	es8323->mclk = devm_clk_get_optional(dev, "mclk");
+	if (IS_ERR(es8323->mclk))
+		return dev_err_probe(dev, PTR_ERR(es8323->mclk), "unable to get mclk\n");
+	if (!es8323->mclk)
+		dev_warn(dev, "assuming static mclk\n");
+
 	es8323->regmap = devm_regmap_init_i2c(i2c_client, &es8323_regmap);
 	if (IS_ERR(es8323->regmap))
 		return PTR_ERR(es8323->regmap);
-- 
2.53.0

