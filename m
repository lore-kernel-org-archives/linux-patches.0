Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875435;
	b=MqScJ/WsH9dODL0h6oyFeckmdSxz3gGgXQbZEbQIFJ42APuPA6BuGcbt6Uyt8U7UXg6J
	 P7w+RabV5WWOWrRlSvPUrljQeaRwTGXai3DBGQrDVnG+uJqVEYrq+QH+K9HfswYNgI0Vi
	 IEOUZ7NhTvbgXWcG9Qz/s72ha9s5HZezN4i+w55ZnBLn+DrNWu0EqPrb/0n+8Z0U/qgzu
	 mO4CVfM6axiTmT2YKtoHbTIKnvc/VBAvkYpAZ8PIUelzqryo9OL239dGwn9MOkFa+Fl1B
	 Z2bo2sD1NSRmRleO12Xt2822JcEfIAsXplbLzi+e9CuAuOc5bmJH9aSR3GptMIrn+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UNrhqTgD3zTl3mDtQawROMEZNJdj3+p0Q3tAxcARVy4=;
	b=Y8TGSVfob0Ur7kncutcBkFBIgkcLp1WOhnTBrQ8wVXy62OQW1vLal7vN7A8H9TyjDOd3
	 eg52iMMAze3MUgXK6VGBIzIWs7p6el4HdhgtxTusNafXRg1keWYnb4kolzA2PAzarb5lc
	 qwPbFB9uLtGFJ4+Qs7+ajDw0KnHr9waDjvsjfv4CFlUAZDUt4JzUnCsnfcNWALqLdItEl
	 feGFXhnNAfYAT2PzsMYwK9gm7UgvcOyTDkN4eMQvS3yXP+zivHfJ3KBOLA+wVaHy+Xyn2
	 bgXAjX2Rnv8IqZ9CO7fWseWK2EkMygjlg3bnFU5EkCeq38Uco3d6PaZ8y3H7st8pusQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tlh2PYgS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB4760DAA3F;
	Mon, 21 Dec 2026 17:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tlh2PYgS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F66D1F000D9;
	Mon, 21 Dec 2026 17:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875435;
	bh=UNrhqTgD3zTl3mDtQawROMEZNJdj3+p0Q3tAxcARVy4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tlh2PYgSbE2DU2p2ffOA7Auov4zEA+NqCRMgqnJvEl/HleSd0HWn2LOen7pDS4HVB
	 TNFuvi8ArZW2yapBd/J9mh3Gf7jVSRskYm2anhlnQzoJVOCZsmJNQXjbqq2fP+LZDp
	 0DXoy9KkDTgJdQOmRQeb5TpvaV/VrFZ+n70lf4zA6L+cvkufUwEvLjF7llVlm0F34D
	 OCH/soyW/nGkG1srxeddPJIeP4kx9r8ce8P3fpgr2TGUUgAJx2PR8TuLcn2EfZzqit
	 /op5V9nRPJneg4/zRhUYlJKLa1tbjFgMTp3Y+kt0D/7W7ozgE5iqzqPCVnOwdn58Ee
	 93GntWnTmTc+g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Thomas Zimmermann <tzimmermann@suse.de>,
	Yongbang Shi <shiyongbang@huawei.com>,
	Sasha Levin <sashal@kernel.org>,
	xinliang.liu@linaro.org,
	tiantao6@hisilicon.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/hibmc: Return IRQ_NONE for unhandled interrupts
Date: Mon, 21 Dec 2026 12:08:54 -0500
Message-ID: <20261221171316.1184659-1219-sashal@kernel.org>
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

From: Thomas Zimmermann <tzimmermann@suse.de>

[ Upstream commit 6ddd3164f656a9af531b7180c64a158b55d12acc ]

Let the kernel know if hibmc did not handle an interrupt. Allows
the kernel to detect spurious interrupts and maintain diagnostics.

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Yongbang Shi <shiyongbang@huawei.com>
Link: https://patch.msgid.link/20260827082915.61176-2-tzimmermann@suse.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `6ddd3164f656a` to the checked-out **Linux
v7.3.6** tree. Both hibmc interrupt handlers can report success after
finding no interrupt to service. That gives users incorrect IRQ
diagnostics and prevents the kernel’s spurious-interrupt detector from
counting those events toward its threshold for disabling a stuck IRQ.
The patch applies cleanly and preserves the handling of genuine vblank
and DisplayPort events. [Local handlers](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c:40) · [IRQ
detector](/home/sasha/linux-cve/kernel/irq/spurious.c:334)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/hibmc`. Action verb `Return`. The intent
is to report `IRQ_NONE` when hibmc did no work. |
| 1.2 Tags | `Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>` ·
`Reviewed-by: Yongbang Shi <shiyongbang@huawei.com>` · `Link:` [original
submission](https://patch.msgid.link/20260827082915.61176-2-
tzimmermann@suse.de). These are all the trailers. |
| 1.3 Body | The author identifies inaccurate reporting to the IRQ core
and impaired spurious-interrupt detection. The message gives no affected
version, crash trace, reproducer, or field incident. |
| 1.4 Hidden fix | The subject describes a return-value change. Its
functional significance is that the IRQ core uses that value to decide
whether an interrupt went unhandled. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c`, with 3 additions and
2 deletions across two handlers. |
| 2.2 Vblank hunk | Previously `hibmc_interrupt()` returned
`IRQ_HANDLED` on every invocation. It now returns that value after
acknowledging the vblank bit and calling `drm_handle_vblank(dev, 0)`. A
clear vblank bit returns `IRQ_NONE`, including when unrelated bits are
set. |
| 2.2 DisplayPort hunk | Previously `hibmc_dp_interrupt()` returned
`IRQ_HANDLED` for zero status. It now returns `IRQ_NONE`. Nonzero status
still gets saved and acknowledged, and the handler still returns
`IRQ_WAKE_THREAD`. |
| 2.3 Mechanism | Both defects are interrupt-ownership reporting errors
on the ordinary IRQ dispatch path. The existing status-register tests
already distinguish the cases correctly. |
| 2.4 Quality and risk | The patch changes only what the handlers
report. It adds no MMIO access, locking, allocation, or interface. The
material behavior change is that repeated unhandled interrupts can now
invoke the core’s existing protection. [IRQ return
contract](/home/sasha/linux-cve/include/linux/irqreturn.h:6) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `1d98b91611725` introduced the unconditional vblank
return, first released in v4.10. `b11bc1ae46587` introduced the
DisplayPort fallback, first released in v6.16. Both are ancestors of
this checkout. |
| 3.2 `Fixes:` | The candidate has no `Fixes:` trailer. Blame and the
introducing diffs independently establish both origins. |
| 3.3 File history | `8bed4ec42a4e0` corrected IRQ-name storage.
`3906e7a3b26d6` addressed DisplayPort detection after a hotplug IRQ. The
local handlers retain both incorrect returns. |
| 3.4 Author | Thomas Zimmermann is listed as a DRM-misc maintainer. His
hibmc history includes framebuffer-pitch validation and memory-
management changes. Yongbang Shi, who reviewed this candidate, is a
listed hibmc maintainer. [DRM-misc maintainers](/home/sasha/linux-
cve/MAINTAINERS:8664) · [hibmc maintainers](/home/sasha/linux-
cve/MAINTAINERS:8810) |
| 3.5 Dependencies | The fix uses existing IRQ return values and driver
status checks. The next commit, `225635a3f482a`, changes vblank event
delivery in `hibmc_drm_de.c`. This candidate works independently. |

### Phase 4 — Mailing lists and reports

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID and
found one revision, v1, posted August 27, 2026 as patch 1/2. The author
reported testing the series on an **RH1288 v3**. The six-message thread
contains a maintainer review and no objection or stable nomination.
[Cover letter and thread](https://lore.kernel.org/dri-
devel/20260827082915.61176-1-tzimmermann@suse.de/) |
| 4.2 Recipients | `b4 dig -w` confirmed that both listed hibmc
maintainers, Yongbang Shi and Tian Tao, the listed reviewer Xinwei Kong,
DRM maintainers, and `dri-devel` received the patch. Shi supplied the
`Reviewed-by`. [Review reply](https://lore.kernel.org/dri-
devel/d6f278ab-c56d-4a88-b89a-b751013edd55@huawei.com/) |
| 4.3 Bug report | The candidate links to the submission. I found no
field report quantifying these false acknowledgments. A separate hibmc
discussion describes premature DisplayPort interrupts **before driver
readiness**. That report does not establish a storm in either registered
handler examined here. [Separate DisplayPort discussion](https://lore-
kernel.gnuweeb.org/dri-
devel/5418426d-2dfc-4dbe-a74c-47275c1fbbc0@suse.de/T/) |
| 4.4 Series | Patch 2/2 changes when a page-flip vblank event is
delivered. The cover letter distinguishes that display-timing change
from patch 1/2’s IRQ reporting correction. [Series cover
letter](https://lore.kernel.org/dri-
devel/20260827082915.61176-1-tzimmermann@suse.de/) |
| 4.5 Stable history | Targeted stable-list searches for hibmc with
“unhandled interrupts,” “spurious,” and “nobody cared” found no matching
stable-specific discussion. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The two modified functions are `hibmc_interrupt()` and
`hibmc_dp_interrupt()`. Both are primary IRQ handlers. |
| 5.2 Callers | `hibmc_pci_probe()` calls `hibmc_load()`, which calls
`hibmc_msi_init()`. That function registers the vblank handler on MSI
vector 0 and the DisplayPort handler on vector 1 when allocated. Both
requests carry `IRQF_SHARED`, but the driver requests MSI exclusively,
and PCI MSI vectors are device-specific.
[Registration](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c:339) · [PCI MSI
documentation](/home/sasha/linux-cve/Documentation/PCI/msi-howto.rst:40)
|
| 5.3 Callees | The vblank handler reads status, conditionally
acknowledges vblank, and calls DRM. The DisplayPort handler reads status
and conditionally saves and clears it. Its `IRQ_WAKE_THREAD` result
requests execution of `hibmc_dp_hpd_isr()`, the hotplug handler.
[Hotplug thread](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_dp.c:188) |
| 5.4 Reachability | Hardware IRQ dispatch invokes the registered
handler. The core combines handler results and passes the result to
`note_interrupt()` when IRQ debugging is enabled. This establishes
device-operation reachability. I found no direct unprivileged syscall
trigger for an empty-status interrupt. [IRQ dispatch](/home/sasha/linux-
cve/kernel/irq/handle.c:185) |
| 5.5 Similar patterns | `vmw_irq_handler()` already returns `IRQ_NONE`
on zero status. The neighboring Kirin `ade_irq_handler()` has a
conditional vblank operation followed by an unconditional `IRQ_HANDLED`.
[VMware handler](/home/sasha/linux-
cve/drivers/gpu/drm/vmwgfx/vmwgfx_irq.c:97) · [Kirin
handler](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/kirin/kirin_drm_ade.c:307) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Both incorrect returns are present in the checkout.
[Vblank return](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c:54) · [DisplayPort
return](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c:70) |
| 6.2 Application | The complete local driver file and the candidate’s
parent have the same Git blob, `4d85c89f3f882`. `git apply --check
--verbose` succeeded. No adjustment is needed. |
| 6.3 Alternative fix | Inspection of the current handlers and their
path-limited history found no equivalent correction in this tree. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** under the requested classification.
The changed code belongs to the HiSilicon hibmc DRM PCI driver. The
generic IRQ core consumes its results. |
| 7.2 Activity | The last 20 local hibmc commits include 2026 work on
display detection, mode configuration, framebuffer validation, and
memory management. The two return statements predate that work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_DRM_HISI_HIBMC` with the
matching Huawei PCI device `19e5:1711`. The DisplayPort hunk applies
when the second MSI vector is registered. [Kconfig](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/Kconfig:2) · [PCI
match](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c:491) |
| 8.2 Trigger | The vblank handler runs with its vblank bit clear, or
the DisplayPort handler runs with zero interrupt status. Frequency on
deployed hardware and unprivileged triggerability are unverified. |
| 8.3 Failure and severity | **MEDIUM.** The false success suppresses
unhandled-event accounting visible in `/proc/irq/<irq>/spurious`. There
is also a functional consequence. With detection active, the core can
report and disable a stuck IRQ when its 100,000-event check finds more
than 99,900 unhandled events. The old returns prevent these empty events
from contributing to that decision. [Proc
diagnostics](/home/sasha/linux-cve/kernel/irq/proc.c:288) · [Detection
threshold](/home/sasha/linux-cve/kernel/irq/spurious.c:355) |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The fix
restores diagnostics and protection for the affected device. Genuine
vblank acknowledgment and DisplayPort thread wakeup follow the same
paths as before. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence favoring backport is the incorrect IRQ
result in both local handlers, its verified effect on the IRQ detector,
the exact preimage match, hardware testing of the series, and hibmc
maintainer review. The limiting evidence is the absence of a verified
field failure attributable to these returns. The hardware test report
does not say whether it exercised empty-status interrupts. The
recommendation rests on the reproducible reporting defect and its
verified consumer in this kernel.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — The returns match the IRQ
contract. The author tested the series on hardware. Local tests with
mocked registers verified both changed branches and the genuine-event
paths. |
| Fixes a real bug affecting users | **PASS** — Empty-status invocations
produce false success and inaccurate user-visible IRQ accounting. |
| Important issue | **PASS** — The same error suppresses the kernel’s
existing protection against persistently unhandled IRQs on this device.
|
| Small and contained | **PASS** — Three additions and two deletions in
one driver file. |
| No new feature or API | **PASS** — The driver uses existing IRQ
results and existing status checks. |
| Applies to the local tree | **PASS** — Identical preimage and
successful clean-application check. |

**9.3 Record:** No exception category is required. This is a driver
correctness fix.

**9.4 Record:** Backport the candidate unchanged to the checked-out
`v7.3.6` tree.

### Verification

- **Phase 1.** Checked the repository root, `Makefile`, `git describe
  HEAD`, and commit identity. A path-limited subject search located the
  candidate. `git show -s --format=fuller` verified the subject, body,
  author, and all three trailers.
- **Phase 2.** `git show --numstat -p` and the parent file verified both
  hunks and their scope. I compiled the actual handler bodies from
  `HEAD` and from the candidate against mocked MMIO and DRM callbacks.
  Eight cases passed for each version, checking return values, register
  reads and writes, saved DisplayPort status, and vblank callback
  counts.
- **Phase 3.** Line-limited `git blame`, the two introducing diffs, and
  `git merge-base --is-ancestor` checks established the origins, release
  boundaries, and presence in `HEAD`. Path-limited file, author, and
  subject histories, the companion commit, and `MAINTAINERS` established
  the related changes and maintainer roles.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the original
  six-message thread from the lore mbox. Initial HTML and feed requests
  failed, but the mbox and targeted public-inbox searches succeeded. A
  mailing-list mirror supplied the separate DP initialization
  discussion. The externally cited draft hash was unavailable as a local
  Git object.
- **Phase 5.** Semcode was unavailable. `git grep`, `rg`, and direct
  source reads verified probe and registration, vector limits, both
  handlers, the hotplug thread, IRQ dispatch, return semantics, MSI
  behavior, and sibling-driver comparisons.
- **Phase 6.** Compared the `HEAD`, working-file, and candidate-parent
  blob identities. Checked candidate ancestry, recent file history, and
  clean application. All three file identities matched, and the forward
  application check passed.
- **Phase 7.** Read the driver’s Kconfig and PCI table and inspected the
  last 20 path-limited subsystem commits.
- **Phase 8.** Traced handler results through `kernel/irq/handle.c`,
  unhandled accounting and disablement in `kernel/irq/spurious.c`, and
  reporting in `kernel/irq/proc.c`. **Unverified:** field frequency, a
  hardware storm caused by these returns, and an unprivileged trigger.
- **Phase 9.** Checked the findings against the local [stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7). Local execution covered the isolated handlers. Hardware
  testing is attributed to the series author.

**YES**

 drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c b/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c
index 4d85c89f3f882..602930964e930 100644
--- a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c
+++ b/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c
@@ -49,9 +49,10 @@ static irqreturn_t hibmc_interrupt(int irq, void *arg)
 		writel(HIBMC_RAW_INTERRUPT_VBLANK(1),
 		       priv->mmio + HIBMC_RAW_INTERRUPT);
 		drm_handle_vblank(dev, 0);
+		return IRQ_HANDLED;
 	}
 
-	return IRQ_HANDLED;
+	return IRQ_NONE;
 }
 
 static irqreturn_t hibmc_dp_interrupt(int irq, void *arg)
@@ -67,7 +68,7 @@ static irqreturn_t hibmc_dp_interrupt(int irq, void *arg)
 		return IRQ_WAKE_THREAD;
 	}
 
-	return IRQ_HANDLED;
+	return IRQ_NONE;
 }
 
 static int hibmc_dumb_create(struct drm_file *file, struct drm_device *dev,
-- 
2.53.0

