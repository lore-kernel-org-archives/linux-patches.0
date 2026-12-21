Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873221;
	b=hhkqKkxDOnXT9BEqVcGBYP5MnFfLj96q7MTjSj7MnWIR83abnNioBLg8AsGOp/wjuY44
	 3H6qxKW3VfNt38qsuxFuclG1yXtzxOyiMciA+1SLqKGcBIi5BDqykRLatbUfS4NKshpEd
	 NAJhP7045AcNT40hTX5tse6Ruf4kg7cca+2G3GzJHTnsX40/B4xl7ecWI13fXgbYGeDJx
	 RCSkC3NdhQ0Xda+G+McdmP6oxhzyD3rZRcHCMEIgRFhy1B4LeyLG69+yvRFU2jKtCvrEb
	 FtC6vg2g2o5gU8LI0YUrVA7d1QRwA9Wo2YfFRcEAFicdCaOOetOrXDbSa9UiT9O7H6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cR9NjTYAuWmJ2kqbtG1mI6B8MBUx83dB4BKICR6p/1E=;
	b=CD76yKBvUe9KSO7GxpPM3FdL0Nav8mLlpR7097vRyQZzsPTUaQlKnRz50WKLAuDqzS3M
	 ofxnRyMkr2AmnFzO9GtGfrwBQ7PK1XjYljVPQsgiQ9mvBR5Uar06EvndFdXChCM0wLRtR
	 eXj0IhMFINFprUmuvTx2wfVp0uJTVoMtQmL/TiJC91dCnTs9dCe1BD88zlukGvx1dnLLo
	 CYyGHJnLwSc0NGMmqK859eZDbDGqQqMJOzekLiS29aNilyD0lVOt8VItyA+vIJgfwOzaL
	 Pi43OvoaAEwxCaJJPWJOSnD8UmToItGGxHeoqPDq7prG1BrK9yC+VDaH9ZQsHEp0U/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayU7Cj5Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2192606A697;
	Mon, 21 Dec 2026 17:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayU7Cj5Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38F691F000DD;
	Mon, 21 Dec 2026 17:13:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873220;
	bh=cR9NjTYAuWmJ2kqbtG1mI6B8MBUx83dB4BKICR6p/1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ayU7Cj5YLG5xaZMM9EwoEP/KTFw5NR1lpOV4ElyM4egWDJk8Mpgudez3VMAGDYHUM
	 7Qs/LrnKgxoBG8D3jM5jHu/rREJxSp6qymtVd7Uu3JX3SvsKcT4zaLFMrp9+rx/dQl
	 B5wOF1ocBF+H8+Dz2TTFfqpHKZgGNaai2p5+pJj9/uaNEUUCiUYMSrNwROUAVBKHQr
	 YfSI9DfKK+DOfVtKml3vt8lLNB6a0Ty2OPlocDMtZa1+kSrnYX8zh91QTMrLnl3YHI
	 pkxxsNKu2K++mvNYas1cWfo6fwCnWJogI18Dxfm98lsMy0rAAvruW0H62YkDcGzDuc
	 q2iy+KrVSj2hA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	oder_chiou@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: codecs: rt5645: Free the hardware EQ parameters on component remove
Date: Mon, 21 Dec 2026 11:48:49 -0500
Message-ID: <20261221171316.1184659-14-sashal@kernel.org>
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

[ Upstream commit 6e7f4c5b30a3b0d47c44be2303d8370e0adfa361 ]

component->dev is the underlying I2C bus device, whose devres lifetime
follows the physical device's probe/remove rather than the ASoC card's
bind/unbind. The eq_param array was allocated in rt5645_probe() via
devm_kcalloc(component->dev, ...) but never released on component remove,
so it leaked one allocation on every card bind/unbind cycle.

Allocate eq_param with plain kcalloc() in rt5645_probe() and free it
explicitly in rt5645_remove() to keep its lifetime tied to the component.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-21-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `6e7f4c5b30a3` to the checked-out **v7.3.6**
tree. Each successful card bind allocates a 228-byte hardware EQ array.
Card unbind leaves that allocation attached to the still-bound I²C
codec, and the next bind overwrites the driver’s pointer. The patch
releases the array when its last users are gone. It applies without
edits, compiles, and passed an isolated test of the patched callbacks.
RT5645 hardware testing remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** `ASoC: codecs: rt5645` · `Free` · Release the hardware
  EQ parameters when the audio component is removed.
- **1.2 Record:** The complete trailers are `Signed-off-by: Chancel Liu
  <chancel.liu@nxp.com>`, `Link: https://patch.msgid.link/20260923061305
  .4041197-21-chancel.liu@oss.nxp.com`, and `Signed-off-by: Mark Brown
  <broonie@kernel.org>`. There are no reporter, tester, reviewer,
  acknowledgment, `Fixes`, or stable trailers.
- **1.3 Record:** The author identifies two different lifetimes. The
  sound card can unbind and rebind while the physical codec stays
  attached to its I²C driver. The symptom is accumulated kernel memory.
  The message gives no affected version, crash trace, or observed audio
  failure.
- **1.4 Record:** This is an explicit resource-leak fix. The message
  identifies the allocation, the missing release, and the event that
  causes accumulation.

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/soc/codecs/rt5645.c`, changes by
  **+7/−4** across two functions.
- **2.2 Record:** In `rt5645_probe()`, `devm_kcalloc(component->dev, …)`
  becomes `kcalloc(…)`. The dimensions, zero initialization,
  `GFP_KERNEL`, and `-ENOMEM` handling are preserved. In
  `rt5645_remove()`, the driver still resets the codec, then frees
  `eq_param` and clears the pointer.
- **2.3 Record:** The bug is an ownership mismatch. Devres retains each
  allocation until I²C driver detach. Component removal previously
  performed only a register reset, so each subsequent successful probe
  stored a new pointer while the prior allocation remained on the
  device’s resource list.
- **2.4 Record:** The fix is surgical. After allocation succeeds, the
  codec probe has no later error return. If subsequent ASoC setup fails,
  the core invokes component removal for the successfully probed
  component. The main regression risk is freeing the array while an EQ
  consumer can still use it. The teardown ordering checked in Phase 5
  supports the earlier free. [Codec probe and remove](/home/sasha/linux-
  cve/sound/soc/codecs/rt5645.c:3448) · [ASoC probe
  unwind](/home/sasha/linux-cve/sound/soc/soc-core.c:1493)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the current `devm_kcalloc()` spelling
  to `a86854d0c599`. The ownership bug goes back to `be77b38a3668`,
  which introduced speaker HWEQ and allocated the array with
  `devm_kzalloc(codec->dev, …)` in codec probe. Ancestry places that
  commit in **v4.4-rc1** and outside v4.3. It is an ancestor of this
  checkout.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  the original diff establishes the introducing change independently.
  `79223bf19091` converted the driver to component callbacks and
  preserved the device-managed allocation.
- **3.3 Record:** Recent local changes include initial jack detection at
  probe (`54b279699279`) and button-timer shutdown on I²C removal
  (`73c282c249ed`). Neither releases the EQ array. The candidate was
  submitted in a series, but its change to this driver stands alone.
- **3.4 Record:** Chancel Liu has prior ASoC contributions, including
  `de27e0cadcce` in `fsl-asoc-card`, and authored related lifetime fixes
  for RT1011 and RT5677-SPI. `MAINTAINERS` lists Oder Chiou for Realtek
  codecs and Mark Brown and Liam Girdwood for ASoC. [Realtek
  entry](/home/sasha/linux-cve/MAINTAINERS:22991) · [ASoC
  entry](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** The candidate introduces no helper, shared structure,
  or dependency on another series member. Applying and compiling it
  alone confirmed that the local tree supplies everything it needs.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched patch 20/21 by patch ID. It found v1
  on September 21 and v2 on September 23, 2026. Both RT5645 diffs have
  the same patch ID, and v2 matches the commit. The retrieved threads
  contained no reply directly referencing either RT5645 submission. Mark
  Brown acknowledged applying the series upstream. No RT5645-specific
  objection or stable nomination was visible in those threads. [v1 patch
  ](https://patch.msgid.link/20260921104640.1941554-21-
  chancel.liu@oss.nxp.com) · [v2 patch](https://patch.msgid.link/2026092
  3061305.4041197-21-chancel.liu@oss.nxp.com) · [Maintainer
  reply](https://lore.kernel.org/linux-
  sound/179016644123.322763.10859857651424691180.b4-ty@b4/)
- **4.2 Record:** `b4 dig -w` confirmed that Oder Chiou, Mark Brown,
  Liam Girdwood, `linux-sound`, and `linux-kernel` were original
  recipients. Brown signed off. No individual RT5645 `Reviewed-by` was
  found.
- **4.3 Record:** The commit link leads to the patch submission. The
  author explicitly says the RT5645 finding came from code analysis and
  that repeated hardware bind/unbind testing was performed on
  **WM8962**. The retrieved material gives no RT5645 user count or
  hardware test result. [Author’s v2 cover
  letter](https://lists.openwall.net/linux-kernel/2026/09/23/611)
- **4.4 Record:** The 21-patch series addresses resource lifetimes
  across several codecs. The neighboring RT1011 and RT5514-SPI changes
  touch their own drivers. The v2 changelog identifies no
  RT5645-specific code revision. [Series and
  changelog](https://lists.openwall.net/linux-kernel/2026/09/23/611)
- **4.5 Record:** Stable-list searches produced no verifiable
  discussion. Direct archive requests returned errors, and indexed
  searches found no matching result. Stable-list history is therefore
  **unverified** and carries no weight in the decision.

### Phase 5 — Call paths and resource lifetime

- **5.1 Record:** The only modified functions are `rt5645_probe()` and
  `rt5645_remove()`.
- **5.2 Record:** `rt5645_i2c_probe()` registers
  `soc_component_dev_rt5645` against `&i2c->dev`. The ASoC component
  stores that device pointer. Its `.probe` and `.remove` callbacks run
  through `snd_soc_component_probe()` and `snd_soc_component_remove()`
  during card setup and teardown. [Codec
  registration](/home/sasha/linux-cve/sound/soc/codecs/rt5645.c:4273) ·
  [Component device assignment](/home/sasha/linux-cve/sound/soc/soc-
  component.c:32) · [Callback dispatch](/home/sasha/linux-
  cve/sound/soc/soc-component.c:328)
- **5.3 Record:** The array consumers are the `Speaker HWEQ` mixer
  get/put callbacks and `rt5645_enable_hweq()` on speaker power-up. Card
  cleanup disconnects ALSA and waits for open files to close, shuts down
  DAPM, and flushes card delayed work before removing link components.
  The speaker power-down branch does not read `eq_param`. [EQ
  controls](/home/sasha/linux-cve/sound/soc/codecs/rt5645.c:709) ·
  [Speaker event](/home/sasha/linux-cve/sound/soc/codecs/rt5645.c:1849)
  · [Teardown order](/home/sasha/linux-cve/sound/soc/soc-core.c:1944) ·
  [Disconnect semantics](/home/sasha/linux-cve/sound/core/init.c:582)
- **5.4 Record:** The `cht-bsw-rt5645` machine driver provides a
  concrete path. Its platform probe registers the card, card bind probes
  the link components, and managed card unregister invokes card unbind
  and component removal. The platform card and I²C codec are separate
  devices. The machine driver exposes the standard owner-write-only
  bind/unbind interface. [Machine driver](/home/sasha/linux-
  cve/sound/soc/intel/boards/cht_bsw_rt5645.c:704) · [Card
  unregister](/home/sasha/linux-cve/sound/soc/soc-core.c:2468) ·
  [Bind/unbind permissions](/home/sasha/linux-
  cve/drivers/base/bus.c:235)
- **5.5 Record:** The local RT1011 driver has an analogous device-
  managed coefficient allocation in component probe. Its separate series
  patch is `48f1dfbfe4e5`. A search of RT5645 found one allocation site
  for `eq_param`. [RT1011 allocation](/home/sasha/linux-
  cve/sound/soc/codecs/rt1011.c:2056)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. The local allocation is at line
  3491 and the reset-only remove callback at line 3505.
  [Allocation](/home/sasha/linux-cve/sound/soc/codecs/rt5645.c:3491) ·
  [Removal](/home/sasha/linux-cve/sound/soc/codecs/rt5645.c:3505)
- **6.2 Record:** Both hunks passed `git apply --check` against the
  worktree and index. Each applied with a one-line offset and required
  no edit. An isolated x86-64 Kbuild with `CONFIG_SND_SOC_RT5645=y`
  compiled the patched `rt5645.o`.
- **6.3 Record:** Local history includes EQ allocation-failure handling
  and EQ byte-order changes. The checked-out code still retains the
  array at component removal. No equivalent lifetime fix was found.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, specific to the Realtek RT5645/RT5650
  I²C audio codec driver. [Kconfig](/home/sasha/linux-
  cve/sound/soc/codecs/Kconfig:1866)
- **7.2 Record:** The codec subsystem is active. The latest 20 local
  codec commits include GPIO, runtime-PM, channel-count, and clocking
  fixes. The RT5645 file history also shows ongoing maintenance, while
  the EQ ownership predates that recent work.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected systems use `CONFIG_SND_SOC_RT5645` and
  instantiate a card with this codec driver. Probe allocates the table
  regardless of whether anyone uses the EQ control.
- **8.2 Record:** Accumulation requires repeated component probe/removal
  while the codec remains bound to I²C. Ordinary playback and mixer
  writes do not allocate another table. The verified manual trigger
  requires write access to owner-only driver attributes. No ordinary
  unprivileged trigger or field frequency was established.
- **8.3 Record:** **LOW severity per cycle.** Each completed cycle
  retains 57 four-byte entries, **228 bytes of payload**, plus devres
  overhead, until codec-driver detach. The retained amount grows with
  the number of cycles. No crash, OOM, or audio corruption was
  demonstrated. [Entry count](/home/sasha/linux-
  cve/sound/soc/codecs/rt5645.c:57) · [Entry layout](/home/sasha/linux-
  cve/sound/soc/codecs/rt5645.c:405) · [Devres
  lifetime](/home/sasha/linux-cve/drivers/base/devres.c:931)
- **8.4 Record:** **Modest benefit, low regression risk.** The benefit
  is recovery of a known allocation on every affected teardown. The
  change preserves allocation size, initialization, failure handling,
  and hardware reset order. The compiled driver and isolated callback
  checks support the fix. Hardware validation is the remaining
  limitation.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the confirmed local
  leak, a reachable card lifecycle, paired allocation and release, clean
  application, and successful compile and callback checks. The evidence
  weighing against urgency is the small allocation and lifecycle-
  specific trigger. RT5645 hardware behavior, frequency in deployed
  systems, and complete stable-list history remain unverified.
- **9.2 Record:** Applying the requested criteria to this checkout
  yields the following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Ownership and teardown
order checked. Patched object compiled. Isolated callback tests covered
successful cycles and allocation failure. |
| 2. Fixes a real user-affecting bug | **PASS** | Kernel memory
accumulates across supported card lifecycle operations. |
| 3. Important enough for stable | **PASS** | The per-cycle cost is
small, but the cumulative leak is deterministic and the correction is
low risk. |
| 4. Small and contained | **PASS** | One driver, two callbacks, +7/−4.
|
| 5. No new feature or API | **PASS** | Only private allocation
ownership changes. |
| 6. Applies to this tree | **PASS** | Both hunks apply unchanged, and
the patched codec object builds. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary resource-leak fix.
- **9.4 Record:** Backport the commit unchanged to the checked-out
  v7.3.6 tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, matching project-memory location,
HEAD, `git describe`, and Makefile. The matching project had no memory
directory. A path-limited subject search located the commit. `git show`
confirmed its author, body, and three trailers. |
| 2 | Inspected `git show --numstat -p`, both complete callbacks, the EQ
count and entry layout, and both allocator definitions. Confirmed +7/−4,
zero initialization, the unchanged failure return, and the reset-before-
free order. |
| 3 | Ran line-limited `git blame`, inspected the introducing and
conversion diffs, and used `git merge-base --is-ancestor` against
release tags and HEAD. Path-limited file, subject, and author histories
distinguished the original ownership bug from later allocator, error-
handling, jack, and timer changes. Checked author and maintainer roles
against `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately because this
b4 version rejects combining them. Compared the two submitted patch IDs
and searched the retrieved v1 and v2 threads, containing 33 and 28
messages respectively, for direct replies. Read the cover letter and
maintainer reply. Direct web/archive requests returned access or server
errors, including HTTP 403/503. A stable-list query through b4 and
indexed web searches did not verify additional discussion. |
| 5 | With no semcode tool available, searched and read the codec,
machine driver, ASoC core, ALSA disconnect, DAPM, sysfs, and devres
code. Traced registration, bind, failed-probe unwind, unbind, all direct
EQ consumers, and the analogous RT1011 allocation. |
| 6 | Checked the local file against HEAD, inspected recent path
history, and ran worktree and index apply checks. Applied the patch to a
temporary copy and built the codec with Kbuild. `file` and `nm`
confirmed an x86-64 object containing both callbacks. The reviewed
checkout’s driver file remained unchanged. |
| 7 | Read codec Kconfig, Makefile, `MAINTAINERS`, and the last 20
codec-subsystem commits to verify configuration, scope, ownership, and
activity. |
| 8 | Checked bind/unbind mode `0200` and physical-device devres
release. An isolated harness executed the exact patched probe/remove
bodies with hardware and kernel services stubbed. Four successful cycles
matched four allocations with four frees, confirmed 228 zeroed bytes per
allocation, and verified pointer clearing. An injected allocation
failure returned `-ENOMEM`. No RT5645 hardware run was performed. |
| 9 | Compared the verified scope, impact, test coverage, and
applicability against the checkout’s `stable-kernel-rules.rst`. The
recommendation relies on the local ownership defect and its tested
correction. |

**YES**

 sound/soc/codecs/rt5645.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/rt5645.c b/sound/soc/codecs/rt5645.c
index 3c4354d885093..0042dcb629a59 100644
--- a/sound/soc/codecs/rt5645.c
+++ b/sound/soc/codecs/rt5645.c
@@ -3488,10 +3488,8 @@ static int rt5645_probe(struct snd_soc_component *component)
 	if (rt5645->pdata.long_name)
 		component->card->long_name = rt5645->pdata.long_name;
 
-	rt5645->eq_param = devm_kcalloc(component->dev,
-		RT5645_HWEQ_NUM, sizeof(struct rt5645_eq_param_s),
-		GFP_KERNEL);
-
+	rt5645->eq_param = kcalloc(RT5645_HWEQ_NUM,
+				   sizeof(struct rt5645_eq_param_s), GFP_KERNEL);
 	if (!rt5645->eq_param)
 		return -ENOMEM;
 
@@ -3504,7 +3502,12 @@ static int rt5645_probe(struct snd_soc_component *component)
 
 static void rt5645_remove(struct snd_soc_component *component)
 {
+	struct rt5645_priv *rt5645 = snd_soc_component_get_drvdata(component);
+
 	rt5645_reset(component);
+
+	kfree(rt5645->eq_param);
+	rt5645->eq_param = NULL;
 }
 
 #ifdef CONFIG_PM
-- 
2.53.0

