Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875189;
	b=RyI663/Z7C77UYxXXlcgtlCQ6mZBBbFnUu0iycaS/qYmA/DP00TQlR2hH1QCGjZQr7UH
	 SfIsWfVTY6i6ufngy5rfKztJsl4d+FFyzB092lzc2PiGWpKPkb2FAdG7qTveRQJrA928z
	 /cCmrsydokBCVcgF8PSq0XZhQUHRIM0ogddSwPzasAV0hHdPLY6xEpz1Ybmro3p2MerBr
	 uHEHrP7x3lBEn6G/2o37tnswPMwVtH3/h83oCUMLCRzS06LVv8PAA5esyO7BuHdQW4kef
	 boMwsAPK8pWSJTJAoMzpM7nX2jCgLljmp09ytj5CMSZ6M9u86fc9adAlRBAfS6nSMDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UmukmQP14bnwR7bgibAL3rHmM3jK3Rhxxi9KE7ypJxM=;
	b=dXSESvz2rqM7y9xCvu8TekuZkV4EtItJ5/tZjLFRu9NY51chof7NkrzUfNqCYKxusTaM
	 RBdByMCfvp2mXgmA/Eq5K8pOB0Ka4TUmsFPQC5QGsaD+fYh+ByKriHNVOY9RqZ6TdCE6n
	 6lueSf2tl/QhDskbDpc2EzRclo/KWUWMqj+dZhf1ckObfneoCWpOHU2fo5ARCZMck50YH
	 okc4wWXV5rqu9epNhZujMN9nUbkR07kX9JmMi8SXThQXGjhy5TdBuyrsqS9Zwm9FlaIZs
	 AuEYBJpGZzjWennuydLJJU02iGpepS9k/7J3zwz2msmB4APjQ/I8+5mbDNicHL0yDzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tcozs6p1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7C260D0440;
	Mon, 21 Dec 2026 17:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tcozs6p1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77461F000DC;
	Mon, 21 Dec 2026 17:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875188;
	bh=UmukmQP14bnwR7bgibAL3rHmM3jK3Rhxxi9KE7ypJxM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tcozs6p1POSaS20n98KnEg5vozgdxVihr3EI8F6IzdgWtcIVZUaQPqdDu81Ke86Uv
	 RKUKUGkSyeP8gT1zVNFyaWJbtS+PtGI1s0xKX9Ygcn9xnSOKhGNaUE5fn/JWEMVRrI
	 xlaNWqvitO1WZw5BuLVTiBfVHQtvVyljBHzPJ3eKyflGrO4Z6XvwW15GiOc/kmavyW
	 Sf9i1miaQR52Gc/l+VJy0C3/MH4ynj1RDmlt5BebBtXNb+6RXXSoMr0ExZVl4xoDRD
	 YDYQWHTdPPeiPm5wVbjUYgTSoZsh8lm1ODPyMSSpih+JtPDLs6nsnPVXARclI4h6mE
	 4xqItb5TPRTGw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: mips: n64: Handle card removal properly
Date: Mon, 21 Dec 2026 12:06:45 -0500
Message-ID: <20261221171316.1184659-1090-sashal@kernel.org>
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

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit e81f85fd3ca663eb005fba7ce34080180e94ae53 ]

The remove callback for snd-n64 is completely missing by some reason,
so let's add it for consistency.  Along with it, clean up the error
handling at probe by replacing as well by the devres-managed card
object and auto-cleanup.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261003105719.1070427-4-tiwai@suse.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e81f85fd3ca6` to the checked-out **Linux v7.3.6** tree. The
strongest reason is a use-after-free on failed probe. Once the N64
driver has requested its shared IRQ, a card-registration error frees the
memory containing the IRQ handler’s private data. The driver core
releases the IRQ afterward. With `CONFIG_DEBUG_SHIRQ=y`, IRQ teardown
itself calls the handler, which immediately reads that freed data. The
patch keeps the allocation alive through IRQ release. I verified the
ordering in source and cross-compiled the patched driver. [N64
probe](/home/sasha/linux-cve/sound/mips/snd-n64.c:333) · [IRQ
teardown](/home/sasha/linux-cve/kernel/irq/manage.c:1951) · [ALSA card
destruction](/home/sasha/linux-cve/sound/core/init.c:601)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **ALSA: mips: n64**. The verb is **Handle**. The stated intent
is to give the N64 sound card a removal path. |
| 1.2 | The complete trailers are `Signed-off-by: Takashi Iwai
<tiwai@suse.de>` and `Link:
https://patch.msgid.link/20261003105719.1070427-4-tiwai@suse.de`. There
are no reporter, tester, reviewer, acknowledgement, `Fixes:`, or stable
trailers. |
| 1.3 | Iwai identifies missing removal handling and proposes managed
card allocation plus automatic probe-error cleanup. The message gives no
affected version, user symptom, crash trace, or test result. [Original s
ubmission](https://patch.msgid.link/20261003105719.1070427-4-
tiwai@suse.de) |
| 1.4 | There is a hidden fix. Changing how the card is allocated
changes when its embedded IRQ data can be freed. The commit message does
not discuss that lifetime. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file, `sound/mips/snd-n64.c`, **28 insertions and 33
deletions**. The patch adds `n64audio_free()` and changes
`n64audio_probe()`. |
| 2.2 | **Hunk 1** adds a destructor that frees the 32 KiB coherent DMA
ring if allocated. **Hunk 2** switches to `snd_devm_card_new()` and
gives the local card pointer an `snd_card_free` scope cleanup. **Hunk
3** installs the destructor and converts DMA, mapping, and PCM creation
errors to direct returns. **Hunk 4** converts IRQ and card-registration
errors to direct returns, clears the local pointer on success, and
removes the old cleanup labels. The error codes are preserved. |
| 2.3 | **Memory lifetime.** In v7.3.6, `priv` resides inside the
unmanaged card allocation. On registration failure, `snd_card_free()`
ultimately frees that allocation while the managed IRQ still retains
`priv`. With a managed card, ALSA still disconnects and destroys card
resources on the error return, but leaves the backing allocation to
devres. The IRQ was acquired later, so devres releases it first. [Card
allocation](/home/sasha/linux-cve/sound/core/init.c:243) · [Private
data](/home/sasha/linux-cve/sound/core/init.c:300) · [Reverse devres
release](/home/sasha/linux-cve/drivers/base/devres.c:540) |
| 2.4 | The destructor uses the same device, size, CPU address, and DMA
address as the allocation. The null guard covers allocation failure.
Clearing the local pointer preserves successful probe, and ALSA’s
`releasing` guard handles subsequent cleanup calls. The change is
confined to initialization and teardown. [ALSA release
guard](/home/sasha/linux-cve/sound/core/init.c:665) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and the original source identify `1448f8acf4cc6` (`sound:
Add n64 driver`). It already requested a managed shared IRQ before card
registration and freed the unmanaged card on error. The commit is an
ancestor of local `HEAD` and v5.12-rc1, and is absent from v5.11. The
first mainline release was v5.12. |
| 3.2 | No `Fixes:` target was supplied. I inspected the introducing
commit directly and checked the intervening file history. |
| 3.3 | `c88fb897c1fb5` corrected MMIO error checks, `be471fe332f7f`
checked IRQ resource lookup, and `a544684b790f3` switched to
`platform_get_irq()`. Later changes addressed strings and locking. All
retain the card/IRQ release order under review. |
| 3.4 | `MAINTAINERS` lists Takashi Iwai as a sound maintainer. His
local MIPS audio history includes `b10b93d1930b1`, an N64 locking
conversion. He also reviewed the original N64 driver. [SOUND
maintainers](/home/sasha/linux-cve/MAINTAINERS:25610) |
| 3.5 | The relevant cleanup-helper commit, `f1d565dc92955`, is an
ancestor of `HEAD`. Both `snd_devm_card_new()` and
`DEFINE_FREE(snd_card_free, ...)` are present. The N64 patch builds
independently of the other driver conversions. [Local ALSA
declarations](/home/sasha/linux-cve/include/sound/core.h:311) |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID to **v1, patch 3/9**, posted
October 3, 2026. The retrieved thread contained the cover letter and
nine patches. It contained no review reply, objection, test report, or
stable nomination. `b4 dig -a` found only v1.
[Patch](https://patch.msgid.link/20261003105719.1070427-4-tiwai@suse.de)
· [Cover
letter](https://patch.msgid.link/20261003105719.1070427-1-tiwai@suse.de)
|
| 4.2 | `b4 dig -w` identified Takashi Iwai and `linux-
sound@vger.kernel.org`. The mail headers confirm submission to the sound
list. Independent review was unverified. |
| 4.3 | The `Link:` points to the patch submission. The archive search
for N64 card removal or use-after-free returned the patch itself. I
found no separate incident report or affected-user count. |
| 4.4 | The cover letter describes a cleanup series. Its other eight
patches convert other sound drivers, including HAL2 and SGI O2. None
changes the shared helper or the N64 file. |
| 4.5 | Searches of the stable archive and a stable-list-filtered
archive query returned “No results found” for the N64 removal/UAF terms.
I found no stable-specific technical objection. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The affected functions are `n64audio_probe()` and the new
`n64audio_free()`. The existing `n64audio_isr()` establishes why the
lifetime matters. |
| 5.2 | `n64audio_init()` passes the probe to `platform_driver_probe()`
for synchronous binding. ALSA calls the new destructor through
`card->private_free` during `snd_card_do_free()`. The IRQ subsystem
calls `n64audio_isr()` with the `priv` pointer supplied by probe. |
| 5.3 | Probe creates the card, DMA ring, MMIO mappings, and PCM, then
requests the shared IRQ and calls `snd_card_register()`. Registration
can fail in `device_add()`, including on allocation failure. The ISR
accesses `priv->mi_reg_base` before it can decide whether the interrupt
belongs to the audio device. [Registration](/home/sasha/linux-
cve/sound/core/init.c:899) · [Device allocation](/home/sasha/linux-
cve/drivers/base/core.c:3606) · [ISR](/home/sasha/linux-
cve/sound/mips/snd-n64.c:108) |
| 5.4 | A failed probe reaches `device_unbind_cleanup()`, then
`devres_release_all()`, then the IRQ resource’s `free_irq()`. With
shared-IRQ debugging enabled and ordinary unthreaded handling,
`__free_irq()` invokes the registered handler. For an early card-
registration failure this establishes a read through the stale pointer
without requiring active playback, a hardware interrupt at a particular
instant, or a userspace removal operation. [Driver-core
cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594) · [Managed IRQ
release](/home/sasha/linux-cve/kernel/irq/devres.c:19) · [Handler
invocation](/home/sasha/linux-cve/kernel/irq/manage.c:1951) |
| 5.5 | The local HAL2 and SGI O2 drivers explicitly free their cards at
removal. Within `sound/mips`, N64 is the driver that combines the
managed IRQ request with this unmanaged card-error path. |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
Its N64 source blob is `f17e63f2ff5a6`, the exact patch preimage. The
affected cleanup is present. |
| 6.2 | `git apply --check --verbose` passed without adjustment. In an
isolated build, the exact patched source compiled into a big-endian
MIPS-III object with `CONFIG_MACH_NINTENDO64=y`, `CONFIG_SND_N64=y`, and
`CONFIG_DEBUG_SHIRQ=y`. |
| 6.3 | The local source and path-limited history show no equivalent
lifetime fix. The probe still frees the card before returning the
registration error. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** — the ALSA driver for the Nintendo 64. `SND_N64`
is a boolean requiring `MACH_NINTENDO64` and built-in ALSA.
[Kconfig](/home/sasha/linux-cve/sound/mips/Kconfig:27) |
| 7.2 | The N64 file has six commits in local history, including its
introduction. The wider MIPS audio directory continued to receive
maintenance, including `3d481c056453f`, an SGI O2 IRQ cleanup fix. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure is limited to kernels built with N64 audio support. The
board registers the audio device during initialization. [Board
registration](/home/sasha/linux-cve/arch/mips/n64/init.c:105) |
| 8.2 | The verified trigger is a card-registration failure after IRQ
acquisition. Its field frequency is unknown. Ordinary removal has little
weight here: the driver is built in, the platform helper suppresses
sysfs bind/unbind, and the driver core excludes such drivers from its
debug remove/reprobe test. No unprivileged trigger was verified.
[Platform probe policy](/home/sasha/linux-
cve/drivers/base/platform.c:1062) · [Remove-test
condition](/home/sasha/linux-cve/drivers/base/dd.c:653) |
| 8.3 | **HIGH** for the affected error path. The verified failure is a
kernel read through freed memory. No observed panic, corruption, or
exploit is claimed. |
| 8.4 | The benefit is narrow but concrete. Regression risk is low: the
patch uses existing ALSA lifetime machinery, preserves error returns,
and leaves PCM operations unchanged. The cross-build reduces integration
uncertainty. Runtime behavior on an N64 remains untested here. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting is the verified stale IRQ
pointer, a kernel configuration that invokes the handler during
teardown, correct release ordering after the change, an exact source
match, and a successful target build. Evidence against is the limited
platform and error-path exposure, the cover letter’s cleanup-only
rationale, and the lack of an independently reported runtime test. Field
incidence and actual crash outcomes remain unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS at source-review and cross-build
level.** The managed allocation outlives the IRQ. Hardware runtime
testing is unverified. |
| Fixes a real bug affecting users | **PASS.** Failed initialization can
leave IRQ teardown accessing a freed card allocation. |
| Important issue | **PASS.** Kernel use-after-free, with a concrete
call path in this tree. |
| Small and contained | **PASS.** One driver, 61 changed lines. The
default three-context diff has 105 hunk-body lines. The identical edits
with one line of context produce a 96-line complete diff that also
passes `git apply --check`. |
| No new feature or API | **PASS.** The patch uses existing ALSA and
devres interfaces and adds one driver-private destructor. |
| Applies to the local tree | **PASS.** Exact preimage, clean
applicability check, and successful N64 object build. |

**9.3 Record:** No device-ID, quirk, DT, build-fix, or documentation
exception applies.

**9.4 Record:** The failed-probe use-after-free warrants the backport to
v7.3.6 independently of the stated removal rationale.

### Verification

- **Phase 1:** Located the exact subject in path-limited upstream
  history and read the complete commit body and trailers.
- **Phase 2:** Inspected all four diff hunks and `--numstat`. Traced
  private storage, managed allocation, the destructor, and the repeat-
  release guard in local ALSA core.
- **Phase 3:** Ran line-limited blame, inspected the original driver and
  intervening fixes, checked release and prerequisite ancestry with
  `merge-base --is-ancestor`, and searched file, author, and function
  history with path limits.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read the ten-
  message mbox. The installed `b4` required separate revision and
  recipient queries. Direct archive-page requests failed, and two
  intermediate `b4` requests returned HTTP 503. The mbox retrieval
  succeeded. Public-inbox searches returned the original patch for the
  general query and no matches for the stable queries.
- **Phase 5:** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source reads to trace platform probe, ALSA registration and
  destruction, failed-bind cleanup, reverse devres release, IRQ callback
  invocation, and sibling drivers.
- **Phase 6:** Checked `HEAD`, Makefile version, source blob IDs, local
  history, and patch applicability. Verified the compiled source hash
  equals the candidate’s postimage, `8cc001c58d5e6`. `file` identified
  the MIPS-III object, and `llvm-nm` confirmed `n64audio_free` and the
  reference to `snd_devm_card_new`.
- **Phase 7:** Checked `MAINTAINERS`, N64 Kconfig and Makefile
  selection, and the last 20 MIPS audio history entries.
- **Phase 8:** Checked board registration, bind-attribute suppression,
  the driver-core remove-test condition, and shared-IRQ teardown. The
  isolated build configuration confirmed that N64 audio and shared-IRQ
  debugging can be enabled together.
- **Phase 9:** Compared the candidate with the local stable rules,
  counted the context-inclusive diff, and checked the shorter-context
  form. **Unverified:** runtime behavior on hardware, field frequency,
  independent testing, and any unprivileged trigger. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

**YES**

 sound/mips/snd-n64.c | 61 ++++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 33 deletions(-)

diff --git a/sound/mips/snd-n64.c b/sound/mips/snd-n64.c
index f17e63f2ff5a6..8cc001c58d5e6 100644
--- a/sound/mips/snd-n64.c
+++ b/sound/mips/snd-n64.c
@@ -273,6 +273,15 @@ static const struct snd_pcm_ops n64audio_pcm_ops = {
 	.close =	n64audio_pcm_close,
 };
 
+static void n64audio_free(struct snd_card *card)
+{
+	struct n64audio *priv = card->private_data;
+
+	if (priv->ring_base)
+		dma_free_coherent(card->dev, 32 * 1024, priv->ring_base,
+				  priv->ring_base_dma);
+}
+
 /*
  * The target device is embedded and RAM-constrained. We save RAM
  * by initializing in __init code that gets dropped late in boot.
@@ -280,14 +289,14 @@ static const struct snd_pcm_ops n64audio_pcm_ops = {
  */
 static int __init n64audio_probe(struct platform_device *pdev)
 {
-	struct snd_card *card;
+	struct snd_card *card __free(snd_card_free) = NULL;
 	struct snd_pcm *pcm;
 	struct n64audio *priv;
 	int err, irq;
 
-	err = snd_card_new(&pdev->dev, SNDRV_DEFAULT_IDX1,
-			   SNDRV_DEFAULT_STR1,
-			   THIS_MODULE, sizeof(*priv), &card);
+	err = snd_devm_card_new(&pdev->dev, SNDRV_DEFAULT_IDX1,
+				SNDRV_DEFAULT_STR1,
+				THIS_MODULE, sizeof(*priv), &card);
 	if (err < 0)
 		return err;
 
@@ -296,29 +305,24 @@ static int __init n64audio_probe(struct platform_device *pdev)
 	spin_lock_init(&priv->chan.lock);
 
 	priv->card = card;
+	card->private_free = n64audio_free;
 
 	priv->ring_base = dma_alloc_coherent(card->dev, 32 * 1024, &priv->ring_base_dma,
 					     GFP_DMA|GFP_KERNEL);
-	if (!priv->ring_base) {
-		err = -ENOMEM;
-		goto fail_card;
-	}
+	if (!priv->ring_base)
+		return -ENOMEM;
 
 	priv->mi_reg_base = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(priv->mi_reg_base)) {
-		err = PTR_ERR(priv->mi_reg_base);
-		goto fail_dma_alloc;
-	}
+	if (IS_ERR(priv->mi_reg_base))
+		return PTR_ERR(priv->mi_reg_base);
 
 	priv->ai_reg_base = devm_platform_ioremap_resource(pdev, 1);
-	if (IS_ERR(priv->ai_reg_base)) {
-		err = PTR_ERR(priv->ai_reg_base);
-		goto fail_dma_alloc;
-	}
+	if (IS_ERR(priv->ai_reg_base))
+		return PTR_ERR(priv->ai_reg_base);
 
 	err = snd_pcm_new(card, "N64 Audio", 0, 1, 0, &pcm);
 	if (err < 0)
-		goto fail_dma_alloc;
+		return err;
 
 	pcm->private_data = priv;
 	strscpy(pcm->name, "N64 Audio");
@@ -331,28 +335,19 @@ static int __init n64audio_probe(struct platform_device *pdev)
 	strscpy(card->longname, "N64 Audio");
 
 	irq = platform_get_irq(pdev, 0);
-	if (irq < 0) {
-		err = -EINVAL;
-		goto fail_dma_alloc;
-	}
+	if (irq < 0)
+		return -EINVAL;
+
 	if (devm_request_irq(&pdev->dev, irq, n64audio_isr,
-				IRQF_SHARED, "N64 Audio", priv)) {
-		err = -EBUSY;
-		goto fail_dma_alloc;
-	}
+				IRQF_SHARED, "N64 Audio", priv))
+		return -EBUSY;
 
 	err = snd_card_register(card);
 	if (err < 0)
-		goto fail_dma_alloc;
+		return err;
 
+	card = NULL; /* probe succeeded, don't release as error */
 	return 0;
-
-fail_dma_alloc:
-	dma_free_coherent(card->dev, 32 * 1024, priv->ring_base, priv->ring_base_dma);
-
-fail_card:
-	snd_card_free(card);
-	return err;
 }
 
 static struct platform_driver n64audio_driver = {
-- 
2.53.0

