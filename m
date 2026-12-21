Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875318;
	b=Z10mt9IwvFiyJI/fy8b4FV+fE2fw2uJs2eujHktcd7P+Hbzp3q9OzmaS8ZdqLm49/7U0
	 s7BtG12STc3fES6GOb4VqKEbPrq+0Xl/0nTJrVtmdPcTHdVwRQEnitztl6GCvYnehUKTY
	 myaSmyK7Os2dOIJLC3338xcrtprnwa718Nz4xqHb8Os87H5sU2GB5kD0k52u4HVa4JJ9c
	 OtsQ1H8+N0VoQ+1JkQpqzo6hJThlQt7gKJ1tDCPYzgL9gKJMHefMzCPPkUm37X3BEsxZ5
	 CNdpWzd7RBo2LqVN2fXEa01BzG+Mx7s9rBNGNTmkMQxyeG4U6L4fr/eci02z2GJRf+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=O6Uw6nLgADUv/d8+t9UnAoj+AKFRzKpp8FYyzmsFbfg=;
	b=TDisjYJaH4+Dl671EWM2DGpm+qE/aNO2PGbwjcio83/IFnb0jGKWs3iRVpcxLqVBf4yE
	 ej8bl9OZcpbp0NQEf4Qo2KX6FYCFaq3c9zYZzGwNFtkgmE48PwJ85pb0ofBnon/dNJ3im
	 SN23rq0MS+7qH+nioZSL7gZOOqI9RO7ymPcY3Qtxa7lOiby5GMzey2eB5NF9uKrNFKXOE
	 nZM44JPntzUHsbuNzfGMVMefAuApnRjRGO8bsj4e5Um15edJtzo8klD1C3l+lIUx8pHVn
	 87/f0CxDcUmUs0gJbCQE/mh/7bNFuSWzPiHR1NlYUko0oXF3tiAsmTZpN2fRwWK6Onw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsnOIHgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5BB608D3D0;
	Mon, 21 Dec 2026 17:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsnOIHgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313F51F000DE;
	Mon, 21 Dec 2026 17:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875318;
	bh=O6Uw6nLgADUv/d8+t9UnAoj+AKFRzKpp8FYyzmsFbfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GsnOIHggjgPUcaZ/s/P66QqGrwkLZCSVoJP6t9LZznYXLHdnEspA9xGwhHcvD9+xY
	 Uml3QoahEV3oaVZ9HHoNAIBMDD6q+lgqCjubo+YBuAhvpIxfpB7yW+9EKpAwpKh5uJ
	 v3J93zTue9z804dUoL6z7pXyI7fxVKcaM/ls0e42y3VHfGPjHxjYALLpEDBLgeN/lu
	 HfmqE8oWADATim8i2krRbZ7ZYnW9DQO+p3bHedol9LOkhXAP5mEb9+PUx4DZzlztO8
	 GUdVTMXKt6h1AUyrZDNGnMW3qz1GKLo7PQdF3CWIuRNrNmwNbgEHa5G1/x3blL9Buc
	 kBM9mEKJf4YBg==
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
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: codecs: rt5677-spi: Free the DSP context on component remove
Date: Mon, 21 Dec 2026 12:07:49 -0500
Message-ID: <20261221171316.1184659-1154-sashal@kernel.org>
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

[ Upstream commit 57d1e55c7b5a66a8642e3c944d46e3d3bafb28c8 ]

component->dev is the underlying SPI bus device, whose devres lifetime
follows the physical devices probe/remove rather than the ASoC cards
bind/unbind. The rt5677_dsp context allocated in the component probe with
devm_kzalloc(component->dev, ...) therefore leaks on every card
bind/unbind cycle, and the delayed work initialised there is never
cancelled on unbind.

Allocate the context with kzalloc() and add a component .remove callback
that cancels the copy work, destroys the mutex and frees the context.

The exported rt5677_spi_hotword_detected(), called from the rt5677 codec
interrupt path, fetches the context via dev_get_drvdata(&g_spi->dev) and
dereferences it. Freeing the context on remove would let that callback
run concurrently and touch freed memory. Add a dsp_lock that serializes
the fetch/use in rt5677_spi_hotword_detected() against clearing the
drvdata in the remove callback, so once remove has cleared the pointer
the callback either observes NULL and bails out or has already finished.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-19-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `57d1e55c7b5a` to the checked-out **v7.3.6** tree. Each
successful RT5677 component probe allocates a DSP context that survives
card unbind until the SPI driver detaches. The patch frees that context
at the matching component removal and closes the hotword callback’s
opportunity to queue work during teardown. It applies unchanged and
builds. The main limitation is that neither the author nor this review
verified it on RT5677 hardware.

### Phase 1. Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: codecs: rt5677-spi`. Action `Free`. The
stated intent is to release the DSP context when ASoC removes the
component. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>`,
`Signed-off-by: Mark Brown <broonie@kernel.org>`, and one `Link:` to the
[v2 submission](https://patch.msgid.link/20260923061305.4041197-19-
chancel.liu@oss.nxp.com). These are the complete trailers. |
| 1.3 Body | The author identifies two different lifetimes. Card bind
allocates the context, but SPI device teardown releases its devres. Card
unbind also lacks a driver callback that drains the context’s delayed
work. The body gives no affected version, crash trace, or RT5677 field
report. |
| 1.4 Hidden fix | This is an explicit resource-leak fix. The
synchronization also addresses a hazard that freeing the context would
otherwise introduce. The message does not establish an existing crash on
ordinary card unbind. |

### Phase 2. Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/rt5677-spi.c`, with **19
additions and 2 deletions**. Two functions change, one remove function
is added, and the component driver gains its `.remove` entry. |
| 2.2 Hunk behavior | **1.** Adds a dedicated `dsp_lock`. **2.** Probe
switches from SPI-device-managed allocation to `kzalloc_obj()`,
preserving zero initialization and `-ENOMEM`. **3.** The new remove
callback clears drvdata under `dsp_lock`, releases that lock,
synchronously cancels work, destroys `dma_lock`, and frees the context.
**4.** The hotword callback holds `dsp_lock` from before its drvdata
lookup through its final work enqueue. |
| 2.3 Mechanism | The allocation now has a matching release. If a
hotword callback obtained the old context, its enqueue finishes before
remove can clear the pointer. If remove clears it first, the callback
takes the existing NULL return. This makes synchronous cancellation
effective against both previously queued work and the worker’s own
requeue. |
| 2.4 Quality | The lock covers the enqueue itself. Protecting only the
pointer lookup would leave a gap. Remove waits for work **after
releasing** `dsp_lock` and without holding the worker’s `dma_lock`. The
codec invokes the callback from sleepable contexts. I found no new
reverse lock acquisition in the changed paths. |

### Phase 3. Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `a0e0d135427c`, “ASoC: rt5677: Add a PCM device for
streaming hotword via SPI,” introduced the managed allocation, work
initialization, and hotword enqueue in 2019. It is an ancestor of local
`HEAD`, absent from `v5.4`, and present by `v5.5-rc1`. |
| 3.2 Fixes trailer | None to follow. Blame and the introducing diff
independently identify the origin. |
| 3.3 File history | `f8a60435703b` added the allocation-failure check.
`9558ad215509` made component registration managed. `be03bd5c4c34`
converted existing mutex operations to guards. The local file retains
the original allocation lifetime through all three changes. |
| 3.4 Author | Chancel Liu has prior codec work in this checkout,
including `3ca507bf9961` on WM8962. The submission history shows related
lifetime fixes for several codecs. Mark Brown, the committer and second
signatory, is a listed ASoC maintainer. |
| 3.5 Prerequisites | The allocation helper, mutex guards, workqueue
API, and component remove hook all exist locally. No companion patch is
needed to apply or compile this change. |

### Phase 4. Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched **v2 18/21** by patch
ID. The archived v1 cleared drvdata and freed the context without
serializing the hotword callback. The v2 cover credits Sashiko with
identifying that risk. The committed patch matches v2, the latest
revision found. No outstanding objection to 18/21 appeared in the
retrieved thread. [v1 patch](https://lore.kernel.org/linux-
sound/20260921104640.1941554-19-chancel.liu@oss.nxp.com/) · [v2 cover
and changelog](https://lore.kernel.org/linux-
sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) |
| 4.2 Review | Original recipients included ASoC maintainers Mark Brown
and Liam Girdwood, Realtek’s Oder Chiou, and the `linux-sound` and
`linux-kernel` lists. Brown acknowledged applying the series upstream.
The RT5677 patch carries no individual `Reviewed-by` or `Tested-by`
endorsement. [Maintainer reply](https://lore.kernel.org/linux-
sound/179016644123.322763.10859857651424691180.b4-ty@b4/) |
| 4.3 Bug report | The author explicitly says the series came from code
inspection after confirming the lifetime pattern on **WM8962**. The
author lacked hardware to test the individual fixes. I found no
RT5677-specific reproduction, affected-user count, or measured memory
growth. [Author’s testing statement](https://lore.kernel.org/linux-
sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) |
| 4.4 Series | The 21 patches address separate codec resources. Patch 21
handles the similar RT5514 SPI context. Patch 18 changes only RT5677 and
builds independently. [Series index](https://lore.kernel.org/linux-
sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) |
| 4.5 Stable discussion | Stable-archive searches using the subject and
the probe/hotword terms returned no matches. I found no stable-specific
nomination or technical objection in the retrieved material. |

### Phase 5. Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | Modified `rt5677_spi_pcm_probe()` and
`rt5677_spi_hotword_detected()`. Added `rt5677_spi_pcm_remove()`. |
| 5.2 Callers | ASoC dispatches the component `.probe` and `.remove`
during card setup and cleanup. The direct caller of the exported hotword
function is `rt5677_check_hotword()`, reached from `rt5677_irq()`. That
handler runs as a threaded IRQ and is also called by resume work. |
| 5.3 Callees | Probe initializes the context, mutex, and delayed work
before storing drvdata. The hotword callback reads the same SPI drvdata,
sets `new_hotword` under `dma_lock`, then queues the work. Remove clears
that pointer and drains the work before freeing its containing object. |
| 5.4 Reachability | The Broadwell RT5677 machine driver registers a
card with a wake-on-voice link to the SPI component. Machine-driver
unbind can unregister that card while the SPI device stays bound. ASoC
calls `snd_card_disconnect_sync()` before component removal, waiting for
open ALSA files to close. Its generic delayed-work flush handles
`rtd->delayed_work`, a different object from the driver’s `copy_work`. |
| 5.5 Similar patterns | Local RT5514 SPI code also allocates a DSP
context with `devm_kzalloc(component->dev, ...)` and initializes private
delayed work. Its separate series patch corroborates the pattern. |

### Phase 6. Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `git describe HEAD` returned **`v7.3.6`**, at
`1a0388846138`. Its driver still allocates at component probe and has no
component `.remove`. [Local probe and callback table](/home/sasha/linux-
cve/sound/soc/codecs/rt5677-spi.c:379) |
| 6.2 Backport difficulty | **Clean apply.** The local driver blob
matches the upstream preimage `ebc527115ea5`. `git apply --check`
passed. Applying the patch to an isolated copy produced the expected
`0b2166082437` postimage, and Kbuild compiled `rt5677-spi.o` with
`CONFIG_SND_SOC_RT5677_SPI=y`. |
| 6.3 Equivalent fixes | No equivalent component cleanup was present.
PCM `.close` already cancels work for a closing stream, but it cannot
release a context allocated at card bind, including a bind where no
stream ever opens. [Local PCM close](/home/sasha/linux-
cve/sound/soc/codecs/rt5677-spi.c:112) |

### Phase 7. Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. Its runtime scope is
the Realtek RT5677 SPI audio component. |
| 7.2 Activity | The latest 20 local `sound/soc/codecs` commits include
power-down, unbind, clock, and control fixes. Blame establishes that
this particular allocation predates that recent activity. |

### Phase 8. Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Hardware- and configuration-specific. The local
Broadwell RT5677 machine configuration selects `SND_SOC_RT5677_SPI` and
uses the affected component. |
| 8.2 Trigger | A successful component probe followed by card unbind
while the SPI driver remains attached leaves one context retained.
Rebinding repeats the allocation. Ordinary PCM open/close does not drive
that cycle. The verified manual driver bind/unbind interfaces have mode
`0200`. No unprivileged rebind path or field frequency was established.
|
| 8.3 Severity | **MEDIUM.** Retained kernel memory grows with
successful bind/unbind cycles, and component teardown lacks a guarantee
that private work has drained. The evidence does not establish an RT5677
panic, OOM, or security incident. |
| 8.4 Balance | **Moderate benefit, low regression risk.** The fix
reclaims a repeatable leak and establishes a teardown guarantee for the
affected hardware. The added lock is private to the driver and covers
the hotword path and pointer withdrawal. Hardware timing remains the
principal validation gap. |

### Phase 9. Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For backport:** confirmed local lifetime mismatch, a
self-requeueing worker, correct ordering against its external producer,
exact source match, successful build, and a passing callback smoke test.
**Against:** narrow hardware population and a trigger tied to card
lifecycle. **Unresolved:** physical RT5677 behavior, field frequency,
and a concurrent in-kernel stress test. |
| 9.2 Stable criteria | **1. Correct and tested — PASS** at source,
build, and mocked callback level. Hardware validation remains open. **2.
Real bug — PASS** because each completed cycle retains a context. **3.
Important issue — PASS** for the repeatable kernel-resource leak and
missing work teardown. **4. Small and contained — PASS**, one driver,
+19/−2. **5. No new feature or API — PASS. 6. Applies locally — PASS**,
exact preimage and successful compilation. |
| 9.3 Exceptions | None needed. This is an ordinary driver resource-
lifetime fix. |
| 9.4 Decision | The verified leak and teardown ordering justify taking
the upstream patch unchanged for this checkout. |

### Verification

- **Phase 1.** Read the full upstream commit with `git log` and `git
  show`, checking its subject, body, author, committer, and all
  trailers.
- **Phase 2.** Inspected `git show --numstat --patch` and the complete
  local probe, PCM close, worker, and hotword functions. Checked the
  self-requeue contract against [workqueue
  cancellation](/home/sasha/linux-cve/kernel/workqueue.c:4586).
- **Phase 3.** Ran range-limited `git blame`, read the introducing diff,
  and checked ancestry with `git merge-base --is-ancestor`. Examined
  path-limited file, author, and function history and the [ASoC
  maintainer entry](/home/sasha/linux-cve/MAINTAINERS:25662).
- **Phase 4.** Ran `b4 dig -c`, `-a`, and `-w`. Read the v1 and v2
  archive mailboxes, including the 28-message v2 thread. Some web
  requests returned access errors and some `b4` searches returned HTTP
  503. Direct mailbox downloads recovered both revisions. The successful
  public-inbox subject search returned v1 and v2, and both targeted
  stable searches returned “No results found.” The older WM8962 report
  could not be fetched separately, so its testing evidence is attributed
  to the v2 author.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source reads to trace [IRQ and resume
  handling](/home/sasha/linux-cve/sound/soc/codecs/rt5677.c:5297), [card
  cleanup](/home/sasha/linux-cve/sound/soc/soc-core.c:1944), [ALSA file
  draining](/home/sasha/linux-cve/sound/core/init.c:590), [drvdata
  accessors](/home/sasha/linux-cve/include/sound/soc-component.h:362),
  and the [RT5514 sibling](/home/sasha/linux-
  cve/sound/soc/codecs/rt5514-spi.c:255).
- **Phase 6.** Confirmed the tag and Makefile version, compared blob
  IDs, checked patch applicability, and searched local history for an
  equivalent fix. Initial isolated-build attempts lacked host-tool and
  scheduler inputs. After restoring those inputs from `HEAD`, Kbuild
  succeeded and `nm` confirmed the new remove function in the object.
  The working driver file stayed unchanged.
- **Phase 7.** Read the latest 20 path-limited codec commits, the [codec
  configuration](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1898),
  and the [Broadwell machine-driver selection](/home/sasha/linux-
  cve/sound/soc/intel/boards/Kconfig:81).
- **Phase 8.** Cross-checked [SPI component
  registration](/home/sasha/linux-
  cve/sound/soc/codecs/rt5677-spi.c:597), the [machine driver’s DSP
  link](/home/sasha/linux-cve/sound/soc/intel/boards/bdw-rt5677.c:315),
  [driver unbind permissions](/home/sasha/linux-
  cve/drivers/base/bus.c:235), and [device-resource
  release](/home/sasha/linux-cve/drivers/base/dd.c:594). No RT5677
  device was available locally.
- **Phase 9.** Read the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7). A host test
  executed the three patched callback bodies with mocked allocation,
  locking, drvdata, and workqueue services. It passed allocation failure
  and 64 bind/remove cycles, including 32 bound hotword notifications,
  64 post-remove notifications, and zero live contexts at completion.
  This was a sequential lifecycle test. Hardware IRQ timing and
  concurrent kernel execution remain unverified.

**YES**

 sound/soc/codecs/rt5677-spi.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/rt5677-spi.c b/sound/soc/codecs/rt5677-spi.c
index ebc527115ea50..0b2166082437d 100644
--- a/sound/soc/codecs/rt5677-spi.c
+++ b/sound/soc/codecs/rt5677-spi.c
@@ -58,6 +58,8 @@
 
 static struct spi_device *g_spi;
 static DEFINE_MUTEX(spi_mutex);
+/* Serializes access to the DSP context against the exported hotword callback */
+static DEFINE_MUTEX(dsp_lock);
 
 struct rt5677_dsp {
 	struct device *dev;
@@ -380,8 +382,7 @@ static int rt5677_spi_pcm_probe(struct snd_soc_component *component)
 {
 	struct rt5677_dsp *rt5677_dsp;
 
-	rt5677_dsp = devm_kzalloc(component->dev, sizeof(*rt5677_dsp),
-			GFP_KERNEL);
+	rt5677_dsp = kzalloc_obj(*rt5677_dsp);
 	if (!rt5677_dsp)
 		return -ENOMEM;
 	rt5677_dsp->dev = &g_spi->dev;
@@ -392,9 +393,23 @@ static int rt5677_spi_pcm_probe(struct snd_soc_component *component)
 	return 0;
 }
 
+static void rt5677_spi_pcm_remove(struct snd_soc_component *component)
+{
+	struct rt5677_dsp *rt5677_dsp =
+			snd_soc_component_get_drvdata(component);
+
+	scoped_guard(mutex, &dsp_lock)
+		snd_soc_component_set_drvdata(component, NULL);
+
+	cancel_delayed_work_sync(&rt5677_dsp->copy_work);
+	mutex_destroy(&rt5677_dsp->dma_lock);
+	kfree(rt5677_dsp);
+}
+
 static const struct snd_soc_component_driver rt5677_spi_dai_component = {
 	.name			= DRV_NAME,
 	.probe			= rt5677_spi_pcm_probe,
+	.remove			= rt5677_spi_pcm_remove,
 	.open			= rt5677_spi_pcm_open,
 	.close			= rt5677_spi_pcm_close,
 	.hw_params		= rt5677_spi_hw_params,
@@ -579,6 +594,8 @@ void rt5677_spi_hotword_detected(void)
 	if (!g_spi)
 		return;
 
+	guard(mutex)(&dsp_lock);
+
 	rt5677_dsp = dev_get_drvdata(&g_spi->dev);
 	if (!rt5677_dsp) {
 		dev_err(&g_spi->dev, "Can't get rt5677_dsp\n");
-- 
2.53.0

