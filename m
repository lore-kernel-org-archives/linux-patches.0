Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875341;
	b=QKRjhk+EWHq7rlN3GxlfMWz6b7RkbQhXA1SH30SwuC9qTcmjbjfLtkHGLT5IPmrQSqE6
	 Oo7mP6OwTrt6/hn6wuSQPuNq6BI2ICGVkzAc1oaV5EWLcXRcNjZ3PE7N2K68ILIGhPRgf
	 xUjUyzC4lOamV2Cv3wIxM2N3pHRrn/3MulMpzA/WWumPWaruuGdJ8x+4nMXT/G4qyUkKC
	 vG2hdc/bpnVRx4Ki+x1LckF2kJ1bTFkOB7dGTWu06gxomgXeC3LyNuUWvdbvzpyDAZ6ct
	 PAv9mSyvmK8sgWyf/j8bu+1MMUH0excYWTEQ4P6k1m9sZD44r5MB8RO8WsI2x6Xbz9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=k2iZNyF+kfleJR1q5K5RAkfdA6hs6H3L9QUaMGbU5Yc=;
	b=5dM18uGnhsA4nK2Ad0GX4HpSQRYNZ/f2QVVcpbP9grdSGAMrbSQc7GEGd4qjK1hDi1Of
	 oAdYzllxww4UaBHMooM+/womnLMWXz8yYHwI9ir+ZlWM65AMRgp8E9W7j5GmxkEwMdSWl
	 1YXKf0I0iuZ/Sc/se+LBPzcirlS1zDJAAbUDaACZtaFKBtKPP3LOtHGj+239Y5dCs9jen
	 6sSHtVpFLyi7tMDREgtd4LIo9q2qtWIYTaBJ/3Jmavb75BqPR2HAvtwi6arkVna1sLNMO
	 8Kq42K6D2OnS4VGwKXWkkdCzmv2RxDQW6A2DU4jRYnkV39nCR4SC1/6PvY2RxAN2+IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LT+HF1jX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F3F60D70DA;
	Mon, 21 Dec 2026 17:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LT+HF1jX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25C851F000D9;
	Mon, 21 Dec 2026 17:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875341;
	bh=k2iZNyF+kfleJR1q5K5RAkfdA6hs6H3L9QUaMGbU5Yc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LT+HF1jX7V9QN3sEQJZvtYryGb6X5DXGp/ZSgnjaM0stMbQpHFOcPdjw8/w6DzNq/
	 BjUVcwwDI9Fm4/7ZtOgLHZUaY0R8Bjw2ngOb6r414/71m6p/fg23Rv3rY96DBsgW/b
	 DN9bqssbdpo6EQc9C6Yf3SYyiXbJRq81FNSWe+bFu5QP3mKtxRQ8Jd4FdO1+NDD0/v
	 6oSt4TSA3a3B4zStqmgo6i8Am5qgXZCwlOr21RyI/bzBfDlnSFOIMVWxzc97QVtR48
	 DpHmh+X4Nt0SpZEBDY5PTmtRoYR7SbO1jAvgnmck3ckuzivELF9EIVcG/YQ0aYE4Qi
	 8zQpGT0s1kT3w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: bui duc phuc <phucduc.bui@gmail.com>,
	Peter Chen <peter.chen@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	shawnguo@kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] usb: chipidea: ci_hdrc_imx: Propagate errors from optional IRQ lookup
Date: Mon, 21 Dec 2026 12:08:02 -0500
Message-ID: <20261221171316.1184659-1167-sashal@kernel.org>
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

From: bui duc phuc <phucduc.bui@gmail.com>

[ Upstream commit d32f8ff69d5fc33aa1979cfd85c3bede4305fecd ]

platform_get_irq_optional() returns a positive IRQ number on success or
a negative error code on failure. For an optional IRQ, -ENXIO indicates
that no IRQ is available, while other errors should be propagated.

Propagate errors such as -EPROBE_DEFER and -EINVAL instead of continuing
probe without the IRQ.

Acked-by: Peter Chen <peter.chen@kernel.org>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260810093112.47807-1-phucduc.bui@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `d32f8ff69d5f` to the checked-out **v7.3.6**
tree. Its i.MX USB driver can bind successfully after the wake IRQ
lookup returns `-EPROBE_DEFER`. That leaves the dedicated wake interrupt
unregistered for the lifetime of that binding. The four-line fix returns
the error through the existing cleanup path so the driver core can
retry. It applies cleanly, cross-compiles for arm64, and passed focused
error-path tests. Physical suspend and wake on i.MX95 hardware remain
unverified.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `usb: chipidea: ci_hdrc_imx`. The
  action is “Propagate.” The stated intent is to return meaningful
  optional IRQ lookup errors to the driver core.
- **1.2 Record:** The complete trailers are `Acked-by: Peter Chen
  <peter.chen@kernel.org>`, `Signed-off-by: bui duc phuc
  <phucduc.bui@gmail.com>`, `Reviewed-by: Frank Li <Frank.Li@nxp.com>`,
  the `Link:` below, and `Signed-off-by: Greg Kroah-Hartman
  <gregkh@linuxfoundation.org>`. The commit has no `Fixes:`, `Reported-
  by:`, `Tested-by:`, or `Cc: stable` trailer. [Commit’s mailing-list li
  nk](https://patch.msgid.link/20260810093112.47807-1-
  phucduc.bui@gmail.com)
- **1.3 Record:** The author identifies the root cause as continuing
  probe on every negative lookup result. The message distinguishes a
  missing optional IRQ (`-ENXIO`) from errors such as `-EPROBE_DEFER`
  and `-EINVAL`. It supplies no crash trace, reproduction, affected
  release, or board report.
- **1.4 Record:** This is an explicit error-handling fix. Its user-
  visible significance follows from what the suspend and interrupt
  handlers do with the saved IRQ.

### Phase 2 — Diff and correctness

- **2.1 Record:** One file, `drivers/usb/chipidea/ci_hdrc_imx.c`,
  changes by **+4/−0**. The single hunk modifies `ci_hdrc_imx_probe()`.
- **2.2 Record:** Previously, a positive result requested the threaded
  wake IRQ, and every negative result skipped registration and continued
  initialization. The new branch assigns a negative result other than
  `-ENXIO` to `ret` and jumps to `phy_shutdown`. A positive IRQ still
  goes to registration. A missing optional IRQ still permits probe to
  continue. [Local probe]( /home/sasha/linux-
  cve/drivers/usb/chipidea/ci_hdrc_imx.c:527)
- **2.3 Record:** This fixes a lost error and a lost opportunity to
  retry probe. The local OF helper returns `-EPROBE_DEFER` when the
  interrupt domain is unavailable, and the platform helper explicitly
  passes that result through. The platform helper can also return
  `-EINVAL` for an invalid zero IRQ. Some other OF lookup failures go
  through resource fallback and can ultimately return `-ENXIO`. The
  patch acts on the error the platform helper actually returns. [OF IRQ
  lookup](/home/sasha/linux-cve/drivers/of/irq.c:528) · [Platform IRQ
  lookup](/home/sasha/linux-cve/drivers/base/platform.c:196)
- **2.4 Record:** The cleanup target is correct at this point in probe.
  It shuts down an explicitly initialized PHY when applicable, disables
  clocks, removes the optional PM QoS request, releases the USB-misc
  device reference, and returns the saved error. The child device has
  yet to be created. The compatibility risk is limited to a board whose
  lookup returns a persistent error other than `-ENXIO`. Its controller
  will now fail probe where it could previously bind with degraded wake
  support. [Probe cleanup](/home/sasha/linux-
  cve/drivers/usb/chipidea/ci_hdrc_imx.c:589)

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes both the lookup and its
  positive-only check to Xu Yang’s `ee0dc2f7d522`, “usb: chipidea: imx:
  add wakeup interrupt handling.” It introduced the dedicated wake IRQ
  for i.MX95. The commit is an ancestor of local `HEAD`. Release
  ancestry places its first mainline release at **v6.16**.
- **3.2 Record:** There is no `Fixes:` target. I inspected the
  introducing commit identified by blame and the intervening history of
  this file.
- **3.3 Record:** `854825367a1d` added i.MX95 out-of-band wake handling,
  `2e9762f45efb` changed the IRQ name, and `1db5c6b0b983` fixed the
  return value when allocating that name fails. All three concern nearby
  code. The lookup on local `HEAD` still ignores deferral.
- **3.4 Record:** The ChipIdea history through the candidate returned
  only this commit for the author’s email. The local `MAINTAINERS` file
  identifies Peter Chen as the ChipIdea maintainer and Frank Li as an
  i.MX architecture maintainer. [ChipIdea entry](/home/sasha/linux-
  cve/MAINTAINERS:6123) · [i.MX entry](/home/sasha/linux-
  cve/MAINTAINERS:2935)
- **3.5 Record:** The candidate uses the existing signed IRQ field,
  `ret`, and `phy_shutdown` label. The second patch in the submission
  addresses later failures after a positive lookup. This first patch
  works independently.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the committed diff to **v3 1/2** by
  patch ID. `b4 dig -a` listed v2 and v3. The v2 changelog led to v1. V1
  returned `-EPROBE_DEFER` directly, bypassing cleanup. V2 propagated
  all errors except `-ENXIO` but jumped past PHY shutdown. Sashiko
  flagged that omission, Frank Li asked the author to check it, and v3
  corrected the jump. Frank then reviewed v3. I found no outstanding
  objection to patch 1 in the retrieved discussion. [V1 thread](https://
  lore.kernel.org/all/20260806065254.28204-1-phucduc.bui@gmail.com/) ·
  [V2 review](https://lore.kernel.org/all/anYv8994aXbO4KU7@SMW015318/) ·
  [V3 review](https://lore.kernel.org/all/anogrivri-VtE3Q_@SMW015318/)
- **4.2 Record:** `b4 dig -w` confirmed that Peter Chen, Greg Kroah-
  Hartman, Frank Li, the Linux USB list, the i.MX list, and the ARM
  kernel list were included. Peter acknowledged the patch and Frank
  reviewed it. [Original submission and
  recipients](https://lists.openwall.net/linux-kernel/2026/08/10/671)
- **4.3 Record:** In response to Greg’s testing question, the author
  said they found the issue by code inspection, had compile-tested the
  change, and lacked hardware for runtime testing. I found no
  independent field report or affected-user count. [Author’s testing acc
  ount](https://lore.kernel.org/all/CAABR9nEfPqXAt8wDo597qDS3b3KMaHeF6-
  swAFg9RLanapDnBQ@mail.gmail.com/)
- **4.4 Record:** Greg’s rebase request applied to **patch 2**. Its v4
  addressed PHY cleanup after IRQ-name allocation or IRQ-request
  failure. The local tree already contains the separate IRQ-name return-
  value fix, `1db5c6b0b983`. Neither change is needed to propagate a
  negative lookup result. [Companion patch and rebase explanation](https
  ://lore.kernel.org/all/20260911051043.15962-1-phucduc.bui@gmail.com/)
- **4.5 Record:** The stable archive’s exact-subject search returned no
  matches. A broader search for the driver, wakeup, and `EPROBE_DEFER`
  returned unrelated messages. I found no stable-specific nomination,
  objection, or exclusion rationale for this fix in those results.

### Phase 5 — Call paths and reachability

- **5.1 Record:** `ci_hdrc_imx_probe()` is the only modified function.
- **5.2 Record:** The `imx_usb` platform driver registers it as its
  `.probe` callback. On device binding, `really_probe()` calls through
  the platform bus to `platform_probe()`, which invokes the callback.
  The changed code runs during device initialization. [Driver
  registration](/home/sasha/linux-
  cve/drivers/usb/chipidea/ci_hdrc_imx.c:769) · [Platform
  callback](/home/sasha/linux-cve/drivers/base/platform.c:1506)
- **5.3 Record:** The relevant callees are
  `platform_get_irq_optional()`, `devm_request_threaded_irq()`, and,
  later, `ci_hdrc_add_device()`. The registered wake handler calls
  `pm_runtime_resume()` on the child. Suspend enables the dedicated line
  only when the saved IRQ is positive. System suspend also uses that
  condition before arming the line for wake. [Wake
  handler](/home/sasha/linux-cve/drivers/usb/chipidea/ci_hdrc_imx.c:358)
  · [Suspend path](/home/sasha/linux-
  cve/drivers/usb/chipidea/ci_hdrc_imx.c:719)
- **5.4 Record:** An unavailable IRQ domain can return deferral during
  binding. If the glue probe subsequently returns success, the driver
  core receives no deferral to retry. With the patch, the core can queue
  the device and retry binding. I found no ordinary unprivileged USB
  operation that invokes this lookup. The manual sysfs driver-bind
  attribute has mode `0200`. [Deferred-probe
  decision](/home/sasha/linux-cve/drivers/base/dd.c:893) · [Retry
  worker](/home/sasha/linux-cve/drivers/base/dd.c:82) · [Manual
  bind](/home/sasha/linux-cve/drivers/base/bus.c:258)
- **5.5 Record:** The MediaTek xHCI driver provides a nearby precedent.
  It explicitly propagates `-EPROBE_DEFER` from its optional wake IRQ
  lookup. The i.MX lookup was the only `platform_get_irq_optional()`
  call found in the local ChipIdea directory. [MediaTek wake IRQ
  handling](/home/sasha/linux-cve/drivers/usb/host/xhci-mtk.c:552)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138`. The Makefile independently reports 7.3.6. The affected
  check is present at line 528. [Local driver](/home/sasha/linux-
  cve/drivers/usb/chipidea/ci_hdrc_imx.c:528)
- **6.2 Record:** The local driver blob and the candidate’s parent blob
  both resolve to `282314eea7fc1`. `git apply --check --index` passed.
  Applying the patch to an isolated copy produced the candidate’s exact
  postimage, `6a17b22047b39`. No adjustment is required.
- **6.3 Record:** File history and direct inspection found no equivalent
  lookup fix in the checkout. The nearby `-ENOMEM` correction runs only
  after lookup has returned a positive IRQ.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by impact scope. This is the platform-
  specific ChipIdea i.MX USB glue driver. Its build option is
  `CONFIG_USB_CHIPIDEA_IMX`, under ChipIdea and dependent on OF.
  [Kconfig](/home/sasha/linux-cve/drivers/usb/chipidea/Kconfig:50)
- **7.2 Record:** The local 20-entry ChipIdea history shows ongoing
  maintenance, including runtime-PM and error-handling fixes. The i.MX
  file’s recent history includes both the IRQ-name change and its
  allocation-error correction.

### Phase 8 — Impact and risk

- **8.1 Record:** Users relying on a separate USB wake interrupt are the
  affected population. The DT binding requires two IRQs for
  `fsl,imx95-usb` and identifies the second as wakeup. The local i.MX95
  description supplies both, and the 19×19 EVK enables that USB
  controller. [Binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/usb/chipidea,usb2-imx.yaml:253)
  · [SoC IRQs](/home/sasha/linux-
  cve/arch/arm64/boot/dts/freescale/imx95.dtsi:1920) · [EVK
  configuration](/home/sasha/linux-
  cve/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts:671)
- **8.2 Record:** The trigger is a lookup error other than `-ENXIO` at
  probe time. The EVK’s DT establishes that the dedicated line exists.
  Both IRQs use the GIC, and I did not verify that an ordinary EVK boot
  encounters deferral. Field frequency is unknown.
- **8.3 Record:** **MEDIUM** severity. If binding completes after the
  error, this driver cannot receive or arm the dedicated USB wake line
  for that binding. That can cost the user a USB wake source. The
  evidence establishes this specific functional loss. I found no crash,
  corruption, or security report for it.
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  restores retry for a transient failure and exposes a persistent lookup
  error at probe. The two common supported outcomes, a valid IRQ and a
  genuinely absent optional IRQ, follow their existing paths. The trade-
  off is that a persistent lookup error can now leave USB unbound.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a demonstrated
  error-handling defect in this checkout, a dedicated wake source used
  by supported hardware, maintainer review, clean application, a
  successful arm64 build, and focused tests. The limits are the absence
  of a physical wake test and the unknown field frequency. A board with
  a persistent lookup error may lose the degraded binding it previously
  obtained.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Error and unwind paths verified.
The patched arm64 driver compiled and 16 mocked branch-and-cleanup cases
passed. |
| Fixes a real bug | PASS | The current probe demonstrably consumes
`-EPROBE_DEFER` and can proceed without registering the wake IRQ. |
| Important issue | PASS | Loss of a hardware wake source is a
functional power-management failure of medium severity. |
| Small and contained | PASS | Four added lines in one probe function. |
| No new feature or API | PASS | Uses the existing IRQ contract and
cleanup labels. |
| Applies to the local tree | PASS | Exact preimage, successful indexed
apply check, and exact postimage. |

- **9.3 Record:** No exception category is needed. This is a driver
  correctness fix.
- **9.4 Record:** Backport the candidate as written to v7.3.6. The
  verified loss of deferred probing and dedicated wake handling
  outweighs the narrow compatibility risk.

### Verification

| Phase | Checks performed and results |
|---|---|
| 1 | Located the candidate by path-limited subject search on
`origin/master` after local `master` returned no match. Read the commit
body, author, and every trailer with `git show`. |
| 2 | Compared both blobs, checked `--stat` and `--numstat`, and
inspected the probe, resource acquisition, cleanup labels, and IRQ
helper implementations. Confirmed one four-line insertion and
preservation of the returned error. |
| 3 | Ran range-limited blame, inspected `ee0dc2f7d522`, and checked
ancestry against `HEAD` and release boundaries. It is absent from v6.15
and present in v6.16-rc1 and v6.16. Reviewed path-limited file, subject,
and author histories and the relevant maintainer entries. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the v1, v2, v3, and
companion-v4 discussions. Some direct web and raw archive requests
failed, including HTTP 403 responses. The thread mailboxes and archive
search endpoint supplied the evidence. The broader searches returned 32
general-list and 21 stable-list messages, with no independent report or
stable rationale identified for this defect. |
| 5 | Used `git grep`, `rg`, and source inspection to trace the platform
callback, IRQ lookup and registration, child creation, wake handler,
suspend gates, deferred-probe queue and worker, and sysfs bind
permissions. Compared the MediaTek wake IRQ handling. |
| 6 | Checked `git describe HEAD`, the Makefile, driver blob IDs, local
file status, and `git apply --check --index`. Built the exact patched
driver object with arm64 defconfig and `CONFIG_USB_CHIPIDEA_IMX=y`.
Initial isolated build attempts lacked build-support files. After
supplying them from the same `HEAD`, the build produced an AArch64 ELF
object. The checkout’s driver file was unchanged. |
| 7 | Inspected the driver Kconfig and Makefile, `MAINTAINERS`, and 20
path-limited subsystem history entries. |
| 8 | Checked the DT binding, SoC and EVK descriptions, and runtime and
system suspend paths. Ran a compiled harness using the actual preimage
and patched lookup and cleanup blocks with mocked kernel calls. All 16
cases passed across positive IRQ, `-ENXIO`, `-EPROBE_DEFER`, and
`-EINVAL`, with PHY cleanup enabled and disabled. |
| 9 | Compared the findings against the checkout’s stable rules.
**Unverified:** physical i.MX95 suspend/wake behavior, occurrence of
deferral on a shipping board, and affected-user count. The verdict
relies on the verified code path and tests. |

**YES**

 drivers/usb/chipidea/ci_hdrc_imx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/chipidea/ci_hdrc_imx.c b/drivers/usb/chipidea/ci_hdrc_imx.c
index 282314eea7fc1..6a17b22047b39 100644
--- a/drivers/usb/chipidea/ci_hdrc_imx.c
+++ b/drivers/usb/chipidea/ci_hdrc_imx.c
@@ -525,6 +525,10 @@ static int ci_hdrc_imx_probe(struct platform_device *pdev)
 		data->supports_runtime_pm = true;
 
 	data->wakeup_irq = platform_get_irq_optional(pdev, 1);
+	if (data->wakeup_irq < 0 && data->wakeup_irq != -ENXIO) {
+		ret = data->wakeup_irq;
+		goto phy_shutdown;
+	}
 	if (data->wakeup_irq > 0) {
 		irq_name = devm_kasprintf(dev, GFP_KERNEL, "%s:wakeup", pdata.name);
 		if (!irq_name) {
-- 
2.53.0

