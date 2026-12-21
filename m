Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875030;
	b=N4UHpLycYB/WKJWUcIL5MaeyNqnzbkWHvkpgViy0f2SY4SskJmm5kH32JVeE8dEe8O5e
	 j9rxo6YFCKLUHxG6sgGu2NI+49zaQkLKh84UKs+NRohVjlmuRDr798iRywKM6Pk7p/IPM
	 dPUF4w1kC3NYDyTKmmU59pJpnzZ6dpr5MdtmJUSOkgLYSD2eff6HkqW6kzzsuB0CcuZid
	 a6Ip3HfQvGStmMRlbwFDg0qrHVYbqe/7WzwqBo/EOZgqbAl5Cxo6W6g34pI+61HStdhqt
	 qiPYf3inkoFRfuRkXspcUO+6uu8hb3khpqDEkTgDP08fkHRQsNkkfg9guF2tUiMhSNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/zAsblUQkXABj+Vywjnfuk7g4jioefabHbJ9Bh1Oo5k=;
	b=cIlqrDxXg/RIg+ULh7u2k6RKATWRwuav+jz5tl2L+Z4KitdnACNBlb86ZMcK0jkbvJ6z
	 oe1nE5TRggWcO2I0A4jiAjCHxlAXORWNVH1xvu0s5XgkmmFVao4Ewp7bew1fmyj4ftXOy
	 9voOUX5JH3FffGz+49cRiWdrby4Moh6NJFKIn4qIMcXm4yxmg7N96aJeE/lQb2PLocJEO
	 Z9Y6pNiQVyEDKEtVPAkFT+aPgCrDerQPDW91rTp9q8Ra5RjKdkg7dl1VnXfE4Uzpbf67u
	 7jgtyGrOT4hsmHXRGF+b6+DLrpwAv4R/SLJhXgzKFnD4ZTXZ415r3D0GUd0FKWTIm/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTKSHlY4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9337460C854D;
	Mon, 21 Dec 2026 17:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTKSHlY4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 434761F000E7;
	Mon, 21 Dec 2026 17:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875030;
	bh=/zAsblUQkXABj+Vywjnfuk7g4jioefabHbJ9Bh1Oo5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GTKSHlY4xNFHaHgl8LWbRpcuktDdG3tYy+XQteMaNU98GBjVwPMX0uzgrts8/be5G
	 Y5LrF68ayTwvCLQyi6c1fvOXIRa3c/BnX/B01pK/VK2NwuiVX4EX2agnIoeP7OLPXK
	 XIQ5ds1U5F4YJJ5NLEYAnc+U8BH5jOLSNUfZIos/MxM826mBET6AZCLWYF2x3Z9tdk
	 YUCCUiJGNFVQDl43iNvnwmV+zj34jfvnftqHTB8ar12ONMzdHB7+Ohp3OMcXZaEA/y
	 xShRFiMc04XdING6Cm8Cp1A5i/cgmdcnrMev4gj5h2Y8EhyGABSs3kizr8DNmWUURA
	 2ybXpnyIF7rzw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vincent Jardin <vjardin@free.fr>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	gaurav.jain@nxp.com,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] crypto: caam/qi2 - reset the DPSECI at probe only when enabled
Date: Mon, 21 Dec 2026 12:05:16 -0500
Message-ID: <20261221171316.1184659-1001-sashal@kernel.org>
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

From: Vincent Jardin <vjardin@free.fr>

[ Upstream commit 87bb7ce07a212ce4f81bf7bb56b87cfafcd34071 ]

Since the commit
  060ce5037d5f ("crypto: caam/qi2 - add support for dpseci_reset()")
probe resets every DPSECI.

On a DPSECI the MC has just created from the DPL, never enabled,
MC 10.40.x then logs for each of its queues:

  [E, qbman_rec_isr:396, QBMAN]  QBMAN recoverable event 0x1000000
  [E, dpmng_dump_rerr_fqid:1335, QBMAN]  REL_FQ (FQ[0]) has 1 messages, dumping up to 16:
  [W, DPSECI]  DPSECI ID[0]: Flush on queue 43 not confirmed

That is 16 error lines for an 8-queue DPSECI, at every boot, although
there is nothing to flush: a disabled DPSECI has no request in flight.

The reset at remove is unchanged.

Signed-off-by: Vincent Jardin <vjardin@free.fr>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `87bb7ce07a21` to the checked-out Linux v7.3.6 tree.** Its
CAAM driver resets a newly created, disabled DPSECI during probe. On MC
firmware 10.40.x, the author observed 16 spurious firmware errors at
every boot for an eight-queue device. The patch avoids the operation
that causes those errors, preserves the reset for enabled devices, and
applies cleanly. Six control-flow tests passed with mocked firmware
commands. Hardware verification remains outstanding.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `crypto: caam/qi2`. Action `reset`, qualified
by `only when enabled`. The stated intent is to make the probe-time
reset conditional on device state. |
| 1.2 Tags | `Signed-off-by: Vincent Jardin <vjardin@free.fr>` and
`Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>` are the
complete trailers. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers. |
| 1.3 Body | Jardin reports that resetting a never-enabled DPSECI
created from the DPL causes QBMan recoverable-event and unconfirmed-
flush diagnostics on MC 10.40.x. He identifies `060ce5037d5f` as the
origin of the reset and reports 16 error lines per boot for eight
queues. The report documents firmware diagnostics. It gives no instance
of failed probe, lost requests, or incorrect cryptographic output.
[Original submission](https://lore.kernel.org/linux-crypto/20260928-for-
upstream-caam-qi2-dpseci-reset-v1-1-042be6c05472@free.fr/) |
| 1.4 Hidden fix | The subject omits the word “fix,” but the body
identifies a specific driver operation, firmware version, and observed
symptom. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `drivers/crypto/caam/caamalg_qi2.c`, **13
insertions and 2 deletions**, entirely in `dpaa2_dpseci_setup()`. |
| 2.2 Before and after | For DPSECI API versions above 5.3, probe
formerly issued `dpseci_reset()` immediately after reading the API
version. The patch first calls `dpseci_is_enabled()`. A disabled object
proceeds to attribute discovery. An enabled object is reset first.
Either command error takes the existing `err_get_vers` exit. API
versions through 5.3 bypass the block. |
| 2.3 Mechanism | This is a device-initialization logic fix. It avoids
sending a reset that causes firmware to attempt a queue flush on a
freshly created object. It changes no logging filter. |
| 2.4 Quality and risk | The state helper writes its result on success,
and the patch checks its return before reading that result. The existing
exit closes the MC handle and frees the CPU mask. The concrete new
failure mode is that a failed state query aborts probe. The guard also
applies to *every* disabled object, a broader set than the fresh objects
in the report. [State query implementation](/home/sasha/linux-
cve/drivers/crypto/caam/dpseci.c:133) · [Setup
cleanup](/home/sasha/linux-cve/drivers/crypto/caam/caamalg_qi2.c:5141) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame attributes the version gate and unconditional reset
to Andrei Botila’s `060ce5037d5f`. Ancestry checks place its first
mainline release in **v5.9**. It is an ancestor of this checkout. |
| 3.2 Introducing commit | There is no formal `Fixes` trailer. I
followed the body reference. `060ce5037d5f` added resets during both
setup and teardown and documented broken firmware reset support below
DPSECI API 5.4. This explains the version gate the candidate preserves.
|
| 3.3 File history | Later changes include `7d43252b3060` for a probe-
time netdev leak and `e8752a2eb736` for a cipher descriptor key length.
The blamed reset block survives intact. Neither change is a
prerequisite. |
| 3.4 Author | Jardin also authored the descriptor key-length fix
present locally. The local `MAINTAINERS` file lists Horia Geantă, Pankaj
Gupta, and Gaurav Jain for CAAM, and Herbert Xu as a Crypto API
maintainer. [CAAM maintainers](/home/sasha/linux-cve/MAINTAINERS:10351)
· [Crypto API maintainers](/home/sasha/linux-cve/MAINTAINERS:6961) |
| 3.5 Dependencies | The local tree declares and implements both MC
commands. This driver already calls `dpseci_is_enabled()` after disable.
The candidate needs no companion patch or new firmware-command
definition. [Existing caller](/home/sasha/linux-
cve/drivers/crypto/caam/caamalg_qi2.c:5177) |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. It
found one revision, v1, posted September 28, 2026. Herbert Xu’s October
8 reply confirmed upstream application. The retrieved two-message thread
contains no objection, requested revision, or stable nomination.
[Submission](https://lore.kernel.org/linux-crypto/20260928-for-upstream-
caam-qi2-dpseci-reset-v1-1-042be6c05472@free.fr/) · [Maintainer
reply](https://lore.kernel.org/linux-
crypto/asdQgEO3fZ0H3zfm@gondor.apana.org.au/) |
| 4.2 Recipients | The recipients included CAAM maintainers Geantă and
Gupta, Crypto API maintainers Xu and David S. Miller, Sahil Malhotra,
`linux-crypto`, and `linux-kernel`. Xu supplied the sole reply. Receipt
alone provides no review or test endorsement. |
| 4.3 Bug report | The submission itself supplies the firmware log.
Searching for the distinctive flush diagnostic and `DPSECI` retrieved
the submission and reply. The number of affected users is unverified. |
| 4.4 Series | The matching v1 was a single patch. The revision and
author/subject searches found no companion change or later revision. |
| 4.5 Stable history | Stable-archive searches for the subject and flush
diagnostic found no matching discussion. A control query retrieved the
v7.3.6 release thread from that archive. The decision rests on the
driver behavior. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed function | `dpaa2_dpseci_setup()` is the sole function
modified. |
| 5.2 Caller | Its single direct caller is `dpaa2_caam_probe()`,
registered as the FSL-MC driver’s probe callback for Freescale `dpseci`
objects. [Call site](/home/sasha/linux-
cve/drivers/crypto/caam/caamalg_qi2.c:5255) · [Device match and driver
registration](/home/sasha/linux-
cve/drivers/crypto/caam/caamalg_qi2.c:5544) |
| 5.3 Callees | Setup opens the object and reads its API version before
reaching the changed block. `dpseci_is_enabled()` and `dpseci_reset()`
each send an MC command. Setup subsequently reads the device and queue
attributes. [Setup](/home/sasha/linux-
cve/drivers/crypto/caam/caamalg_qi2.c:5012) · [MC command
implementations](/home/sasha/linux-cve/drivers/crypto/caam/dpseci.c:114)
|
| 5.4 Reachability | FSL-MC bus probe → `dpaa2_caam_probe()` →
`dpaa2_dpseci_setup()`. The driver enables the DPSECI and registers
crypto algorithms later. Normal device discovery reaches the changed
block before any application crypto request. The generic manual driver-
bind attribute has mode `0200`. I found no direct unprivileged crypto-
request path to setup. [Bus dispatch](/home/sasha/linux-
cve/drivers/bus/fsl-mc/fsl-mc-bus.c:157) · [Manual
bind](/home/sasha/linux-cve/drivers/base/bus.c:258) |
| 5.5 Similar paths | The other CAAM call to `dpseci_reset()` is in
`dpaa2_dpseci_free()`, used by remove and later probe-error cleanup. The
candidate leaves that reset in place. [Teardown
reset](/home/sasha/linux-cve/drivers/crypto/caam/caamalg_qi2.c:4813) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. Line 5046 issues the reset without querying device
state. [Local probe block](/home/sasha/linux-
cve/drivers/crypto/caam/caamalg_qi2.c:5045) |
| 6.2 Apply check | `git apply --check --verbose` succeeded with a two-
line offset. Applying the upstream diff to a temporary copy of the
`HEAD` file also succeeded without edits. |
| 6.3 Equivalent fix | The local source still issues the unconditional
reset, and the path-limited history search found no alternative fix for
the reported condition. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. The affected
component is the QorIQ DPAA2 CAAM hardware driver selected by
`CONFIG_CRYPTO_DEV_FSL_DPAA2_CAAM`. Its probe is specific to matching MC
devices. [Driver configuration](/home/sasha/linux-
cve/drivers/crypto/caam/Kconfig:169) |
| 7.2 Activity | The latest 20 local CAAM commits show active
maintenance, including November 2026 fixes for RSA key cleanup and
cipher descriptor setup. Blame independently dates this particular reset
behavior to 2020. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the DPAA2 CAAM driver on affected hardware.
The firmware version specifically evidenced is **MC 10.40.x**. |
| 8.2 Trigger | Probe of a freshly created, never-enabled DPSECI with
object API above 5.3. The author observed the diagnostic on every boot
of the reported configuration. No timing race or application workload is
required. |
| 8.3 Severity | **LOW** for the demonstrated failure. The firmware
emits recoverable-event, queue-dump, and unconfirmed-flush diagnostics.
The report establishes repeated false errors. It does not establish an
outage, data loss, or security impact. |
| 8.4 Trade-off | **Modest, recurring benefit and low risk.** Avoiding
the unnecessary reset removes a concrete source of firmware errors. The
additional query introduces one probe failure point. Its implementation
and error handling already exist locally, and the changed code is
outside request processing. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a reported firmware quirk on every affected
boot, exact local source match, existing command support, clean
application, and passing branch tests. **Against:** the demonstrated
impact is diagnostic, and the new query can abort probe. **Unverified:**
patched behavior on physical MC 10.40.x hardware, behavior of previously
used disabled objects on rebind, and affected-user count. |
| 9.2 Stable rules | The six checks are recorded below against the
[local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:7). |
| 9.3 Exception | **Hardware/firmware workaround.** The local rules
explicitly recognize hardware quirks. The patch avoids the command
responsible for an observed firmware event. |
| 9.4 Decision basis | The firmware workaround merits inclusion in
v7.3.6. Its value is the correction of a repeatable initialization error
with a small, independently applicable change. |

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** for the changed control
flow. Six compiled cases with mocked MC commands passed. The scope of
testing excludes physical firmware. |
| 2. Fixes a real user-visible bug | **PASS** — the submission supplies
the observed diagnostics and boot frequency. |
| 3. Important issue or accepted equivalent | **PASS** under the
documented hardware-quirk category. The demonstrated diagnostic severity
is low. |
| 4. Small and contained | **PASS** — one function, one hunk, +13/−2. |
| 5. No new feature or API | **PASS** — both driver commands already
exist. |
| 6. Applies to this tree | **PASS** — the upstream patch applies
without adjustment. |

### Verification

- **Phase 1.** Identified the checkout with `git describe HEAD`, `git
  rev-parse`, and the Makefile version fields. A path-limited subject
  lookup found `87bb7ce07a21`. `git show --format=fuller` verified the
  author, committer, body, and two trailers. The exact project-memory
  directory had no memory index.
- **Phase 2.** `git show --numstat --patch` verified the one-file scope,
  counts, gate, both error exits, and absence of teardown edits. Reading
  `dpseci.c` and the setup cleanup labels verified the output-value and
  resource-handling claims.
- **Phase 3.** Line-limited `git blame`, `git show 060ce5037d5f`, and
  `git merge-base --is-ancestor` verified introduction and presence. The
  introducing commit is absent from v5.8 and present in v5.9-rc1, v5.9,
  and `HEAD`. File-, function-, and author-limited histories, plus
  `MAINTAINERS`, supplied the related commits and roles.
- **Phase 4.** Ran `b4 dig -c 87bb7ce07a21` and its `-a`, `-w`, and `-m`
  modes. Read both messages from the saved mbox. Direct web opens failed
  and direct archive queries returned HTTP 403. The b4 archive client
  retrieved the thread and search results after configuration
  initialization. Stable-specific searches returned the archive’s no-
  match 404, and the control query succeeded. Transient sandbox mount
  failures were retried.
- **Phase 5.** Semcode was unavailable. `git grep` and direct source
  reads verified the caller, FSL-MC callback and match table, query and
  reset commands, setup/enable ordering, manual-bind mode, and both
  teardown call sites.
- **Phase 6.** Inspected the `HEAD` source, recent file history, and
  targeted fix history. Checked the diff against the working file and
  applied it separately to a temporary `HEAD` copy. Both succeeded at
  offset +2. The reviewed source had no local edits.
- **Phase 7.** Read the CAAM Kconfig and Makefile, the matching
  `MAINTAINERS` entries, and the latest 20 commits under
  `drivers/crypto/caam/`.
- **Phase 8.** Cross-checked the reported trigger and severity against
  the original message and the probe call chain. Compiled the exact
  patched conditional with the tree’s version macro and mocked MC
  commands. All six cases passed: API 5.3 bypass, API 5.4 disabled, API
  5.4 enabled, query failure, reset failure, and API 6.0 disabled. The
  tests checked command counts, return values, and error-exit selection.
- **Phase 9.** Read the checkout’s stable rules and applied their
  hardware-quirk criterion. **Unverified:** a full target-kernel build,
  a hardware boot or rebind with the patch, and the number of affected
  systems. The review host exposed no FSL-MC device.

**YES**

 drivers/crypto/caam/caamalg_qi2.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/caam/caamalg_qi2.c b/drivers/crypto/caam/caamalg_qi2.c
index d527069312851..959e7963f1615 100644
--- a/drivers/crypto/caam/caamalg_qi2.c
+++ b/drivers/crypto/caam/caamalg_qi2.c
@@ -5043,11 +5043,22 @@ static int __cold dpaa2_dpseci_setup(struct fsl_mc_device *ls_dev)
 	dev_info(dev, "dpseci v%d.%d\n", priv->major_ver, priv->minor_ver);
 
 	if (DPSECI_VER(priv->major_ver, priv->minor_ver) > DPSECI_VER(5, 3)) {
-		err = dpseci_reset(priv->mc_io, 0, ls_dev->mc_handle);
+		int enabled;
+
+		err = dpseci_is_enabled(priv->mc_io, 0, ls_dev->mc_handle,
+					&enabled);
 		if (err) {
-			dev_err(dev, "dpseci_reset() failed\n");
+			dev_err(dev, "dpseci_is_enabled() failed\n");
 			goto err_get_vers;
 		}
+
+		if (enabled) {
+			err = dpseci_reset(priv->mc_io, 0, ls_dev->mc_handle);
+			if (err) {
+				dev_err(dev, "dpseci_reset() failed\n");
+				goto err_get_vers;
+			}
+		}
 	}
 
 	err = dpseci_get_attributes(priv->mc_io, 0, ls_dev->mc_handle,
-- 
2.53.0

