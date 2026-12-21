Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874314;
	b=w0b9kJ4pVi4s1vkh7RSqMgQ+16Yvg3wrByte9NRxRZVaJVeY5IEuhq1ZU/Lt2g1r9A4l
	 ErWGqZwnkYPE0hE5Frj6B1UCujgV/xQWbcwrbj/gAo/gZyWiw82F4t302i/aCfnLgiB9i
	 dZM5WvbS8mjre3RgUGpYDrvD5V24yNQ6DTB+Q4Mu0TZvxEdiUh7g06XYmO/8yohxvJaM2
	 rD47sZJ9NA9OsomI2t7WGM+OnI/SB9L0O5dfiwODiFxQUAtNm4NyfOlFlW9sW+3ImLi8M
	 jRHb4yHpw+GyScj8Apcb6dn/xBMn/mXV6rM9q+SLXxSGUBHB9Ak8matMFvqIeAq8MmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=J9dL/hNrHvetX+jva27P9Nnj6a7X4BPd0yID4JaNf0s=;
	b=mkyEsTyQ/aSHhcAv0Nyl6g/DnMkJM/SrJpn1FRIupgDb5eVZdmcSphd0JOil+W0xxiKo
	 758PRu8LCFXGMRbhYOfUoMCu863kQLPSre6BSenU+7KesOdmap7jAU6lCt9Cd1YctzzFf
	 B7GhEcrc+zivXL2j+EDmfWdLqLHGRh+/g9RyQrWsKp5fV+HrJ7ephABzhvvKzuG3pTqmc
	 8zn9l+jEq9fg9zVG3uf/13CtbkgyxHIo+LgXl+pmasFINcIq+J1MhGFOXaFxT6BaK3TtH
	 LcY6X+gpAkmbXVbSJ9Iy0uCazuHS2HAGU1wn9SsJNCwFR2TZMWkMtKGZn83j871YdAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEKBc2MS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26B86106EE7;
	Mon, 21 Dec 2026 17:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEKBc2MS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808AA1F000D9;
	Mon, 21 Dec 2026 17:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874314;
	bh=J9dL/hNrHvetX+jva27P9Nnj6a7X4BPd0yID4JaNf0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cEKBc2MS5mzUYHslVtmcsY/ULCgcJdZa4i8LgbfEC7vhO92wbM5ho0sji74pVY5yx
	 lTJncv5xczk2E9UpDLcoTN4qqv36sI/+vhfTzJG2ZTcg6m0S4tQaj8hvFTyLrbkD1Z
	 qylFtV95gh+XVckeY7BrEtm1RzMlJ1MyuYr51h3SSBeGmX2gYw1K2NEPZaDXKDgmvp
	 /yiLKrs0UU6bFZnAMtH9Bi8PbwvzTFD01yiyZNdGw12mbq81GXcBlCoUzqLBJslUgb
	 /PgqbA63dE45l7O86VZIQHysm39IIpYkgwfWrjz8GLUUoiuPTVKCBDwnYgPshrRm2Y
	 U/lPD1A9C/QwA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	linux-parisc@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: parisc: harmony: Use devres card management
Date: Mon, 21 Dec 2026 11:58:31 -0500
Message-ID: <20261221171316.1184659-596-sashal@kernel.org>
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

[ Upstream commit 519dd2e50cd7c8626b911fad2dfca65df3058e67 ]

The harmony driver's remove callback is nothing but a simple
snd_card_free() call, so let's use the devres for managing the card,
for simplifying the handling.

Now the card is created via snd_devm_card_new() that is auto-cleaned
up at probe for errors.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261003105719.1070427-5-tiwai@suse.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `519dd2e50cd7` to the checked-out v7.3.6 tree.** Harmony
already frees the card on every probe failure. The bug is on successful
probe followed by detach. I cross-built the PA-RISC bus and verified
that its remove callback compiles to `.remove = ((void *)0)`. The driver
core therefore never reaches `snd_harmony_remove()`. The ALSA card and
its IRQ handler stay registered, and module unload can leave the handler
pointing into unloaded code. The candidate makes card cleanup run
through the driver core’s devres release path. [PA-RISC
bus](/home/sasha/linux-cve/arch/parisc/kernel/drivers.c:619) · [Driver-
core detach](/home/sasha/linux-cve/drivers/base/dd.c:1357) · [Harmony
resource release](/home/sasha/linux-cve/sound/parisc/harmony.c:820)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` identified the subsystem as `ALSA: parisc:
  harmony`, the verb as “Use,” and the stated intent as simplifying card
  lifetime management with devres.
- **1.2 Record:** The complete trailers are `Signed-off-by: Takashi Iwai
  <tiwai@suse.de>` and `Link:
  https://patch.msgid.link/20261003105719.1070427-5-tiwai@suse.de`.
  There are no reporter, tester, reviewer, acknowledgement, `Fixes`, or
  stable trailers. [Original submission](https://patch.msgid.link/202610
  03105719.1070427-5-tiwai@suse.de)
- **1.3 Record:** The author describes replacing a one-call remove
  callback and simplifying probe-error cleanup. The message gives no
  symptom, crash trace, affected release, or bug report.
- **1.4 Record:** This is a hidden removal fix. The author’s description
  assumes the old callback runs. The local bus build and driver-core
  dispatch show why that assumption fails for Harmony.

### Phase 2 — Diff and ownership

- **2.1 Record:** `git show --numstat` reports one file,
  `sound/parisc/harmony.c`, with **7 insertions and 17 deletions**. The
  patch changes `snd_harmony_probe()`, deletes `snd_harmony_remove()`,
  and drops its entry from `snd_harmony_driver`. `snd_harmony_create()`
  appears only as diff context.
- **2.2 Record:** Allocation changes from `snd_card_new()` to
  `snd_devm_card_new()`. The four later failures—chip creation, PCM
  setup, mixer setup, and card registration—formerly jumped to
  `snd_card_free(card)`. Each now returns through the scoped
  `__free(snd_card_free)` cleanup. Success stores the card in driver
  data and clears the local pointer, leaving the card owned by the
  parent device. [Original probe](/home/sasha/linux-
  cve/sound/parisc/harmony.c:897) · [Scoped cleanup
  definition](/home/sasha/linux-cve/include/sound/core.h:352)
- **2.3 Record:** The bug category is **missing teardown on detach**.
  The old card uses ordinary allocation. Its low-level ALSA destructor
  frees the DMA pages, releases the IRQ, unmaps the registers, and frees
  the chip. Skipping card destruction skips that destructor. The managed
  allocator attaches the card to the parent, and successful registration
  adds a card-free action. [Harmony destructor](/home/sasha/linux-
  cve/sound/parisc/harmony.c:820) · [Managed
  allocation](/home/sasha/linux-cve/sound/core/init.c:243) ·
  [Registration action](/home/sasha/linux-cve/sound/core/init.c:916)
- **2.4 Record:** The change is confined to card ownership. The existing
  ALSA `card->releasing` check handles repeated cleanup calls on a
  managed card. Registration can fail when adding the devres action, and
  the new scoped error path covers that return. [ALSA free
  guard](/home/sasha/linux-cve/sound/core/init.c:665)

### Phase 3 — Git history and prerequisites

- **3.1 Record:** `git blame` and the original file show the shared
  probe-error cleanup already existed at `1da177e4c3f4` (`v2.6.12-rc2`).
  The decisive change for **module unload** was `b86db40e1ecc`, which
  replaced the bus’s direct remove callback with
  `__exit_p(parisc_driver_remove)`. Ancestry checks place it after
  `v4.16`, in `v4.17-rc1`, and in local `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. I inspected
  `b86db40e1ecc` and its parent directly and verified the callback
  assignment on both sides.
- **3.3 Record:** The last 20 Harmony file changes include
  `33abb7491e89`, which initializes locks before requesting the IRQ, and
  `c8dbaa226119`, which changed Harmony’s own section annotations.
  Neither supplies a working bus remove callback. The candidate is patch
  4 of 9.
- **3.4 Record:** The path-limited author history shows Takashi Iwai
  previously changed Harmony’s allocation, buffer management, and
  locking. `MAINTAINERS` lists him as a SOUND maintainer and lists
  `linux-parisc` for Harmony. [SOUND entry](/home/sasha/linux-
  cve/MAINTAINERS:25610) · [Harmony entry](/home/sasha/linux-
  cve/MAINTAINERS:11522)
- **3.5 Record:** Both helper commits are ancestors of local `HEAD`:
  `e8ad415b7a55` added managed card allocation and `f1d565dc92955` added
  scoped card cleanup. Path-limited history, the local declarations, and
  the cross-build confirm the Harmony change stands alone.

### Phase 4 — Mailing list and reports

- **4.1 Record:** `b4 dig -c` matched the exact patch ID. `b4 dig -a`
  found v1, and `b4 mbox -c` retrieved the same ten-message thread as
  `b4 dig -m`. It contains the cover letter and nine patches. The cover
  letter describes the series as cleanup. The retrieved thread contains
  no reviewer objection, endorsement, or stable nomination. [Cover lette
  r](https://lore.kernel.org/all/20261003105719.1070427-1-
  tiwai@suse.de/) · [Harmony patch](https://patch.msgid.link/20261003105
  719.1070427-5-tiwai@suse.de)
- **4.2 Record:** `b4 dig -w` and the message headers identify Iwai and
  `linux-sound@vger.kernel.org`. The submission has no `Cc:` header or
  independent review reply.
- **4.3 Record:** The linked message is the patch submission. I found no
  Harmony unload bug report, hardware test report, or affected-user
  count. Direct archive fetches returned HTTP 403 and some `b4` requests
  returned 503. The original thread was recovered through `b4`.
- **4.4 Record:** The cover letter and upstream history show that the
  other eight patches change other drivers. None provides code required
  by Harmony.
- **4.5 Record:** The stable archive’s Harmony subject search found
  discussion of the separate IRQ lock-initialization fix. I found no
  stable-specific discussion of this card-lifetime change. The initial
  combined `b4` options were rejected as mutually exclusive and were
  rerun separately.

### Phase 5 — Call paths

- **5.1 Record:** The affected functions are `snd_harmony_probe()` and
  the removed `snd_harmony_remove()`. The driver callback table is the
  other changed object.
- **5.2 Record:** `git grep` and source inspection traced probe through
  `parisc_driver_probe()` to the Harmony callback. On detach, generic
  `device_remove()` checks `dev->bus->remove`, then
  `dev->driver->remove`. The built-in bus has a null callback, and
  `register_parisc_driver()` leaves the embedded generic driver’s
  callback unset. Harmony’s callback occupies a separate `struct
  parisc_driver` field. [Bus dispatch and
  registration](/home/sasha/linux-cve/arch/parisc/kernel/drivers.c:120)
  · [Distinct callback fields](/home/sasha/linux-
  cve/arch/parisc/include/asm/parisc-device.h:39) · [Generic
  dispatch](/home/sasha/linux-cve/drivers/base/dd.c:611)
- **5.3 Record:** Harmony registers `snd_harmony_interrupt` with
  ordinary `request_irq()` and registers `snd_harmony_dev_free()` with
  ALSA. On the patched path, `device_unbind_cleanup()` calls
  `devres_release_all()`, ALSA frees the card’s devices, and the Harmony
  destructor calls `free_irq()`. [IRQ and destructor
  registration](/home/sasha/linux-cve/sound/parisc/harmony.c:874) ·
  [Devres release on unbind](/home/sasha/linux-
  cve/drivers/base/dd.c:594) · [ALSA device
  destruction](/home/sasha/linux-cve/sound/core/device.c:222)
- **5.4 Record:** Module exit calls `unregister_parisc_driver()`. Driver
  unregister reaches `driver_detach()` and generic device release.
  Administrative sysfs unbind reaches the same release path. Ordinary
  audio I/O is not the trigger. [Harmony module exit](/home/sasha/linux-
  cve/sound/parisc/harmony.c:955) · [Driver detach](/home/sasha/linux-
  cve/drivers/base/dd.c:1423) · [Sysfs unbind](/home/sasha/linux-
  cve/drivers/base/bus.c:235)
- **5.5 Record:** Local `snd_ice1712_probe()` already uses the same
  managed allocator, scoped error cleanup, and success-path pointer
  clearing. [Existing ALSA use](/home/sasha/linux-
  cve/sound/pci/ice1712/ice1712.c:2526)

### Phase 6 — Local applicability and testing

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`** at
  `1a0388846138`. The Makefile confirms `7.3.6`. The local Harmony blob
  exactly matches the candidate’s preimage, `a9625aedf2a47`. I also
  preprocessed the actual PA-RISC bus with `generic-32bit_defconfig` and
  verified the null remove callback in the compiler input.
- **6.2 Record:** `git apply --check --index` passed without
  adjustments. In a temporary build tree, the patched `harmony.o`, PA-
  RISC bus `drivers.o`, and ALSA `init.o` cross-compiled successfully. A
  host test using the patched probe body and actual cleanup macro, with
  hardware and ALSA calls stubbed, passed the success case and all five
  failure returns. It checked the returned error, cleanup count, and
  ownership transfer. Hardware detach was not runtime-tested.
- **6.3 Record:** Path-limited history searches and direct inspection
  found no equivalent local fix. Local probe still uses
  `snd_card_new()`, and the old detach path has neither a callable
  remove hook nor a devres action for that card.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, the ALSA Harmony/Vivace driver for
  GSC-based PA-RISC systems. `SND_HARMONY` is tristate. The generated
  32-bit PA-RISC configuration contains both `CONFIG_SND_HARMONY=m` and
  `CONFIG_MODULE_UNLOAD=y`. [Kconfig](/home/sasha/linux-
  cve/sound/parisc/Kconfig:13) · [PA-RISC defconfig](/home/sasha/linux-
  cve/arch/parisc/configs/generic-32bit_defconfig:186)
- **7.2 Record:** The last 20 `sound/parisc` commits show intermittent
  maintenance, including allocation updates, locking changes, and the
  separate IRQ fix. The bus history dates the missing module-removal
  dispatch to 2018.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is limited to systems with a successfully
  bound Harmony device. The shipped 32-bit PA-RISC defconfig covers the
  loadable-driver case directly.
- **8.2 Record:** The trigger is administrative detach or unload of an
  eligible module. The module syscall checks `CAP_SYS_MODULE`, and the
  sysfs unbind attribute has mode `0200`. There is no timing race
  required to skip the destructor. Field frequency is unverified.
  [Module unload checks](/home/sasha/linux-cve/kernel/module/main.c:804)
  · [Unbind permissions](/home/sasha/linux-cve/drivers/base/bus.c:235)
- **8.3 Record:** **HIGH.** Detach leaves a registered card and IRQ. On
  module unload, the kernel runs the exit callback and then frees module
  memory. An IRQ action retains its registered handler address, so a
  later dispatch can call unloaded code. The retained registration
  follows from the code. An actual interrupt or crash after unload was
  not observed. [Module teardown](/home/sasha/linux-
  cve/kernel/module/main.c:862) · [IRQ dispatch](/home/sasha/linux-
  cve/kernel/irq/handle.c:206)
- **8.4 Record:** **High benefit for affected systems, low backport
  risk.** The patch restores teardown through a path the local driver
  core executes, preserves probe-error handling, applies without
  adaptation, and changes no PCM, mixer, or interrupt-processing logic.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the compiled null
  bus callback, the unmanaged IRQ lifetime, the verified devres release
  path, clean application, cross-build, and probe tests. Evidence
  weighing against is the narrow hardware population and the author’s
  cleanup-only characterization. **Unverified:** physical-hardware
  detach, an observed crash, field incidence, and discussion outside the
  retrieved archives.
- **9.2 Record:** Applying the requested criteria against the [local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:6):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Verified dispatch and release
  paths, PA-RISC cross-build, six probe cases. Hardware coverage remains
  open. |
  | Fixes a real bug | PASS | Detach skips the only driver callback that
  frees the unmanaged card. |
  | Important issue | PASS | The registered IRQ handler can outlive its
  module. |
  | Small and contained | PASS | One driver file, +7/−17. |
  | No new feature or API | PASS | Uses existing ALSA lifetime helpers.
  |
  | Applies to this tree | PASS | Exact preimage, clean apply check,
  successful compilation. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  resource-lifetime fix.
- **9.4 Record:** The decisive evidence is that normal driver detach in
  v7.3.6 releases parent devres but cannot invoke Harmony’s old remove
  callback. This commit puts the card on the release path that actually
  runs.

**YES**

 sound/parisc/harmony.c | 24 +++++++-----------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/sound/parisc/harmony.c b/sound/parisc/harmony.c
index a9625aedf2a47..6cdd09f5855b3 100644
--- a/sound/parisc/harmony.c
+++ b/sound/parisc/harmony.c
@@ -897,24 +897,24 @@ static int __init
 snd_harmony_probe(struct parisc_device *padev)
 {
 	int err;
-	struct snd_card *card;
+	struct snd_card *card __free(snd_card_free) = NULL;
 	struct snd_harmony *h;
 
-	err = snd_card_new(&padev->dev, index, id, THIS_MODULE, 0, &card);
+	err = snd_devm_card_new(&padev->dev, index, id, THIS_MODULE, 0, &card);
 	if (err < 0)
 		return err;
 
 	err = snd_harmony_create(card, padev, &h);
 	if (err < 0)
-		goto free_and_ret;
+		return err;
 
 	err = snd_harmony_pcm_init(h);
 	if (err < 0)
-		goto free_and_ret;
+		return err;
 
 	err = snd_harmony_mixer_init(h);
 	if (err < 0)
-		goto free_and_ret;
+		return err;
 
 	strscpy(card->driver, "harmony");
 	strscpy(card->shortname, "Harmony");
@@ -923,27 +923,17 @@ snd_harmony_probe(struct parisc_device *padev)
 
 	err = snd_card_register(card);
 	if (err < 0)
-		goto free_and_ret;
+		return err;
 
 	parisc_set_drvdata(padev, card);
+	card = NULL; /* probe succeeded, don't release as error */
 	return 0;
-
-free_and_ret:
-	snd_card_free(card);
-	return err;
-}
-
-static void __exit
-snd_harmony_remove(struct parisc_device *padev)
-{
-	snd_card_free(parisc_get_drvdata(padev));
 }
 
 static struct parisc_driver snd_harmony_driver __refdata = {
 	.name = "harmony",
 	.id_table = snd_harmony_devtable,
 	.probe = snd_harmony_probe,
-	.remove = __exit_p(snd_harmony_remove),
 };
 
 static int __init 
-- 
2.53.0

