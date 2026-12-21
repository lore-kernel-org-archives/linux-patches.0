Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873599;
	b=Cg8pUdTY7//wtWd6PlW5dJ8SCx0cmLiPChjabT48qmrErGOlFVBE3GYejL5oEzgrAU+T
	 0JsJFthj2FUIU9+e0NnmWLFVbGdnemTiDbtwCWAS6jeqyCpsGt0O3e2UbyipgkxclK5Gh
	 PDlkfnsk6qGXnofJxnY0lnI8DwB26xfCfJAcRPnfhlLW0NmFh4KpAOR//pfvajQ5zASAC
	 hiFbWLRblemWSJPGe4I1Tk1kUnNfRB9ktfmvh5P9tCyL+MmLx2+dt478wXkA5jg5zyz5H
	 q2TULmjLM0xXMu8pVtD7ECAFT7WQqcsmYo3UDn40ylUPWzZy61TGD0oQ1HkWV2VAf2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vBSFym0PViy7QDZCJDZllptYgpMf6u9lVGkTJKobJjc=;
	b=E9bwE1GVdl4aDNX32QN+WmVbXLEgUl9jMk3+xhVL150o5x6X7LpOlf0ZzrXOVfb5WbeQ
	 6yhskXcO5JhKooQllqCyalnh1gJ2tWJ1t6d9DkA7sk5XgYxMufX5FyDNPhFW0fONwU1H0
	 F11tG/mwqtlPFQddAL/tXpks+/0Fs4t1aN2X5YqfZrYkRhiig4KD6KvZazV8kuYWAw5e+
	 QJtprzmOvywM0+VLm3GowyMMh+lNwSfFj1BUTq0Vbp0DcmI+w4m3BKHaCWQIQau8FXUyD
	 6JDP6+e1j3h3R/OW/xiQTHXSedSiv9zpHdBQmnxRMLy4UjBiAUJGtZzN1cTSSrqhOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0Xds2S0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8927160A5BCD;
	Mon, 21 Dec 2026 17:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0Xds2S0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40DAF1F000E7;
	Mon, 21 Dec 2026 17:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873599;
	bh=vBSFym0PViy7QDZCJDZllptYgpMf6u9lVGkTJKobJjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T0Xds2S01SUyTmt4ZHm9vqFKJThLfNPvFpmUB0kBL1vfS6FiemeWX0FUShcp+JIto
	 yEZGrSsglQS4Jszg7306QPk1k6dwDsJoPdSxj9KW0xV22Nevq4oEOUiS2oK2Zhry9Z
	 BaK1nuubA1Qmje2TpCC1ZwN9iGUzskEllMwTu3rYbaCFooaJtynUWd7WNP2rpI+giW
	 lRlS9MpxzzIBaQz/aPm/SkcY/yVfdDNhocbIoExxXYV9YhwzSkvrzCRI0xjVMOyg7j
	 kYmZ/BWTNi5NGYWBvxwpReN3PMNsBM8MgvC1dfQZ5eOsrcI7ZzziTCkzKcyHy1nXcH
	 BPjpzUXzWmvPA==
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
Subject: [PATCH AUTOSEL 7.3] drm/hibmc: Set up vblank event to be send on the next vblank
Date: Mon, 21 Dec 2026 11:52:12 -0500
Message-ID: <20261221171316.1184659-217-sashal@kernel.org>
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

[ Upstream commit 225635a3f482aa45841eff9e6128a747e98933d7 ]

Do not send the vblank event when the page flip completes, but when
the vblank interrupt fires. Sending the vblank event at the wrong time
can break synchronization of the display update with the vblank period.

Use the vblank helper drm_crtc_vblank_atomic_flush(), which sets up
the vblank event accordingly. In case of an error, it still sends out
the vblank event immediately; thus not starving consumers.

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Yongbang Shi <shiyongbang@huawei.com>
Link: https://patch.msgid.link/20260827082915.61176-3-tzimmermann@suse.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `225635a3f482` to the checked-out v7.3.6 tree.** HiBMC
currently sends a flip-completion event during atomic flush, so a
display client can receive the previous vblank’s sequence and timestamp
before the next refresh occurs. The patch arms the event for the next
vblank and preserves immediate delivery if DRM cannot acquire a vblank
reference. It applies cleanly, the patched driver builds, and the author
reports testing the series on an RH1288 v3. [Local flush
callback](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c:423) · [Series cover
letter and hardware test](https://www.mail-archive.com/dri-
devel%40lists.freedesktop.org/msg630840.html)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/hibmc`. The action is “Set up” a pending
event for delivery on the next vblank. |
| 1.2 Tags | `Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>`
and `Reviewed-by: Yongbang Shi <shiyongbang@huawei.com>`. The third and
final trailer is the `Link` to the [original submission](https://patch.m
sgid.link/20260827082915.61176-3-tzimmermann@suse.de). |
| 1.3 Body | The author identifies lost synchronization between display
updates and the vblank period. The cause is immediate event delivery on
the commit path. The proposed helper defers delivery when vblank is
available. The message gives no affected version, crash trace, or
reproducer. |
| 1.4 Hidden fix | This is an explicit timing fix. Although the diff
removes a private callback, it changes when userspace receives a
completion event. [Upstream commit](https://kernel.googlesource.com/pub/
scm/linux/kernel/git/next/linux-
next/+/225635a3f482aa45841eff9e6128a747e98933d7) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c`, with **2 additions and
14 deletions**. It removes `hibmc_crtc_atomic_flush()` and changes one
entry in `hibmc_crtc_helper_funcs`. |
| 2.2 Three hunks | The first includes the helper declaration. The
second removes the private callback that sent and cleared the pending
event under `event_lock`. The third registers
`drm_crtc_vblank_atomic_flush()` in the same callback slot. This changes
the normal display commit path. |
| 2.3 Mechanism | The old callback immediately reports the most recently
processed vblank. The replacement takes the event from the new CRTC
state under `event_lock`. If `drm_crtc_vblank_get()` succeeds, it queues
the event for the current count plus one. If it fails, it sends the
event immediately. [Local helper](/home/sasha/linux-
cve/drivers/gpu/drm/drm_vblank_helper.c:51) · [DRM arm and send
implementations](/home/sasha/linux-
cve/drivers/gpu/drm/drm_vblank.c:1085) |
| 2.4 Quality and risk | The change is limited to event delivery and
uses existing DRM locking and reference handling. There is one timing
qualification. A vblank between the plane update and event arming can
make the notification one refresh late. DRM documents this limitation. I
did not verify that it occurred on HiBMC. [CRTC event
contract](/home/sasha/linux-cve/include/drm/drm_crtc.h:387) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `da52605eea8f` introduced both the immediate send and its
callback registration. `1d98b9161172` added the hardware vblank
interrupt handler. Both were present by v4.10-rc1. The immediate-send
code is still in v7.3.6. |
| 3.2 Fixes target | The commit has no `Fixes` trailer. Blame and
inspection of the original display-engine commit independently establish
the origin. |
| 3.3 File history | Recent local changes include the shadow-plane
conversion `60b5fa6edfef` and atomic-state type rename `5164f7e7ff8e`.
Neither changed immediate delivery. The candidate was posted as patch 2
of 2. |
| 3.4 Author | Thomas Zimmermann is listed as a DRM-misc maintainer and
has prior HiBMC changes covering plane validation, framebuffer pitch,
and memory management. Reviewer Yongbang Shi is a named HiBMC
maintainer. [DRM-misc entry](/home/sasha/linux-cve/MAINTAINERS:8664) ·
[HiBMC entry](/home/sasha/linux-cve/MAINTAINERS:8810) |
| 3.5 Prerequisites | `d54dbb5963bd`, which introduced the shared
helper, is an ancestor of local `HEAD`. Patch 1, `6ddd3164f656`, changes
the return value for **unhandled** interrupts. The local handler already
acknowledges a real vblank and calls `drm_handle_vblank(dev, 0)`. Patch
2 therefore works independently. [Local IRQ handler](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c:40) |

### Phase 4 — Mailing list and external research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by exact
patch ID. Its revision search found v1 only. The six-message thread
contains Shi’s review and Zimmermann’s reply, with no objection,
requested revision, or stable nomination. [Submission](https://patch.msg
id.link/20260827082915.61176-3-tzimmermann@suse.de) · [Review
exchange](https://mail-archive.com/dri-
devel%40lists.freedesktop.org/msg634631.html) |
| 4.2 Recipients | `b4 dig -w` identified HiBMC maintainers Yongbang Shi
and Tian Tao, reviewer Xinwei Kong, DRM maintainers, and `dri-devel`.
Shi supplied the recorded review. |
| 4.3 Report and testing | The commit link identifies the patch
submission. I found no separate user report or affected-user count. The
author explicitly reports testing the series on an **RH1288 v3**. Test
procedure and timing measurements were not supplied. [Cover
letter](https://www.mail-archive.com/dri-
devel%40lists.freedesktop.org/msg630840.html) |
| 4.4 Series | The cover letter assigns distinct purposes to the two
patches. Patch 1 corrects IRQ return values. Patch 2 connects event
delivery to the hardware vblank path. The diffs confirm that separation.
[Series description](https://www.mail-archive.com/dri-
devel%40lists.freedesktop.org/msg630840.html) |
| 4.5 Stable discussion | Direct lore archive queries returned HTTP 403.
The stable-list mirror returned “No results found” for HiBMC with vblank
or page-flip subject terms. A broader HiBMC query on the same mirror
returned results. No stable-specific rationale surfaced in those
searches. [Stable archive query](https://lore-kernel.gnuweeb.org/stable/
?q=s%3Ahibmc+AND+%28s%3Avblank+OR+s%3A%22page+flip%22%29) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The only removed function is
`hibmc_crtc_atomic_flush()`. Its replacement is the existing
`drm_crtc_vblank_atomic_flush()`. |
| 5.2 Callers | `hibmc_de_init()` registers the CRTC callbacks. On the
HiBMC commit path, `drm_atomic_helper_commit_planes()` updates the plane
and then invokes `funcs->atomic_flush(crtc, state)`. Flush runs in
commit context, including worker context for a nonblocking commit.
[Callback registration](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c:545) · [Flush
invocation](/home/sasha/linux-
cve/drivers/gpu/drm/drm_atomic_helper.c:3064) |
| 5.3 Callees | The shared callback gets a vblank reference and arms or
immediately sends the event. On a real vblank, `hibmc_interrupt()` calls
`drm_handle_vblank()`. DRM dispatches due events for the matching CRTC
and drops their references. [Event dispatch](/home/sasha/linux-
cve/drivers/gpu/drm/drm_vblank.c:1882) |
| 5.4 Reachability | A page-flip ioctl with `DRM_MODE_PAGE_FLIP_EVENT`
creates a `DRM_EVENT_FLIP_COMPLETE`. HiBMC’s
`drm_atomic_helper_page_flip()` puts that event into the CRTC state and
submits a nonblocking commit. The atomic modesetting ioctl can also
attach an event and reach the same flush. Both ioctls require DRM
modesetting authority. [Page-flip ioctl](/home/sasha/linux-
cve/drivers/gpu/drm/drm_plane.c:1516) · [Atomic event
setup](/home/sasha/linux-cve/drivers/gpu/drm/drm_atomic_uapi.c:1439) ·
[Ioctl permissions](/home/sasha/linux-
cve/drivers/gpu/drm/drm_ioctl.c:706) |
| 5.5 Similar code | Bochs, Cirrus-QEMU, Hyper-V and VeriSilicon use the
same flush helper in this tree. The neighboring HiSilicon Kirin driver
implements the same get/arm/send decision explicitly. [Kirin event
handling](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/kirin/kirin_drm_ade.c:518) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned **v7.3.6** at
`1a0388846138`. The Makefile agrees. The local callback still sends the
event immediately at line 431. [Affected line](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c:431) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check` passed
against both the working tree and index. The only difference between the
local file and the upstream parent is an unrelated CRTC state-creation
callback. With the patch applied to a temporary copy, Kbuild compiled
the changed object and linked the full `hibmc-drm.o` driver object
against the prepared v7.3.6 tree. |
| 6.3 Equivalent fixes | Inspection of the registered callback and path-
limited vblank/page-flip history found no equivalent fix. The helper is
declared, exported, and built through `DRM_KMS_HELPER`, which HiBMC
selects. [Helper export](/home/sasha/linux-
cve/drivers/gpu/drm/drm_vblank_helper.c:72) · [HiBMC
Kconfig](/home/sasha/linux-
cve/drivers/gpu/drm/hisilicon/hibmc/Kconfig:2) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, in the requested classification. The
change is confined to the HiSilicon HiBMC PCI display driver. It affects
a userspace-visible KMS event on that hardware. |
| 7.2 Activity | The last 20 local HiBMC commits include work on plane
handling, display detection, DisplayPort, and IRQ setup. The specific
immediate-send statement nevertheless dates to the original display-
engine implementation. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the HiBMC display controller with
`CONFIG_DRM_HISI_HIBMC` enabled and an active KMS client consuming flip
events. |
| 8.2 Trigger | An ordinary event-bearing display commit suffices. If
flush runs between refreshes, the old callback can notify the client
before the next vblank. Such requests are available to the DRM master or
an appropriately authorized lessee. The ioctls have no separate root-
only flag. Actual incidence was not measured. |
| 8.3 Severity | **MEDIUM.** A client using the completion event to
synchronize display updates can receive the wrong refresh sequence and
timestamp. That is a functional error in what the event communicates.
The evidence establishes no crash, corruption, or security impact.
[Page-flip contract](/home/sasha/linux-
cve/include/uapi/drm/drm_mode.h:1131) |
| 8.4 Trade-off | **Meaningful benefit for affected clients, low
backport risk.** The patch removes premature notification on the working
vblank path, retains error-path delivery, and builds without adaptation.
The remaining timing limitation is the possible one-refresh delay
documented in phase 2. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For:** a verified userspace-visible timing
error, an existing local helper and IRQ path, hardware testing of the
series, HiBMC maintainer review, clean application, and a successful
driver-object build. **Against or unresolved:** impact is hardware-
specific, exact frame-latch timing was not measured, and I did not run
the patched local kernel on HiBMC hardware. |
| 9.2 Stable criteria | **1. Correct and tested — PASS.** Code
inspection, upstream hardware test, and local build. **2. Real user-
facing bug — PASS.** The old path can report a previous refresh as flip
completion. **3. Important issue — PASS.** Reliable flip notification is
part of the KMS interface, with medium functional severity. **4. Small
and contained — PASS.** One file, +2/−14. **5. No new feature or API —
PASS.** Existing callback and helper. **6. Applies locally — PASS.**
Clean application and compilation on v7.3.6. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 Exceptions | None needed. This qualifies as a driver correctness
fix. |
| 9.4 Decision | Backport this commit on its own to v7.3.6. The
companion IRQ diagnostic change and the upstream CRTC state-creation
conversion are unnecessary for this fix. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Used a file-limited subject lookup and `git show` to verify the
commit identity, subject, body, author and all three trailers. The local
`master` lookup had no match. The `origin/master` lookup found the exact
commit, and an ancestry check confirmed it there. |
| 2 | Read all three hunks, checked `--numstat`, and inspected the local
flush, arm, send and event-dispatch implementations. Checked the
documented ordering limitation against the local plane-update-before-
flush call order. |
| 3 | Blamed the callback, registration, IRQ handler and helper.
Inspected the original display-engine change and the sibling IRQ diff.
Used `merge-base --is-ancestor` for the release boundary and helper
dependency. Examined the last 20 file commits, the author’s path-limited
history, and the relevant maintainer entries. |
| 4 | Ran `b4 dig -c 225635a3f482`, then `-a`, `-w` and `-m`. Read the
six-message mbox and cross-checked the cover letter and review through a
second archive. Direct web fetches failed, including an HTTP 403 on
retry. Mirror searches recovered the series and provided a working
control for the stable-list search. |
| 5 | Semcode was unavailable. Used source searches and function-body
inspection to follow both ioctls through commit, plane update, flush,
interrupt and event release. Checked access controls and sibling-driver
implementations. |
| 6 | Verified `HEAD`, the release Makefile, prepared build version,
local driver contents, helper export, Kconfig and Makefile wiring.
Compared the local file with the upstream parent, checked application
against worktree and index, built the patched driver in a temporary
directory, and verified the changed object references
`drm_crtc_vblank_atomic_flush`. |
| 7 | Read the driver’s PCI match table and Kconfig, checked
`MAINTAINERS`, and inspected 20 path-limited subsystem commits. |
| 8 | Compared the documented KMS event semantics with the actual
sequence and timestamp selected by each delivery path. Verified hardware
IRQ registration and the modesetting access checks. User count, observed
failure frequency, and exact hardware latch timing remain unverified. |
| 9 | Checked the six criteria against the local stable rules and the
preceding results. Local testing covered compilation and relocatable
driver linkage. Runtime hardware evidence comes from the author’s series
test. |

**YES**

 drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c b/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
index b4ab53db1c087..72ce696e6d112 100644
--- a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
+++ b/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
@@ -20,6 +20,7 @@
 #include <drm/drm_gem_atomic_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_vblank.h>
+#include <drm/drm_vblank_helper.h>
 
 #include "hibmc_drm_drv.h"
 #include "hibmc_drm_regs.h"
@@ -420,19 +421,6 @@ static void hibmc_crtc_atomic_begin(struct drm_crtc *crtc,
 	/* We can add more initialization as needed. */
 }
 
-static void hibmc_crtc_atomic_flush(struct drm_crtc *crtc,
-				    struct drm_atomic_commit *state)
-
-{
-	unsigned long flags;
-
-	spin_lock_irqsave(&crtc->dev->event_lock, flags);
-	if (crtc->state->event)
-		drm_crtc_send_vblank_event(crtc, crtc->state->event);
-	crtc->state->event = NULL;
-	spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
-}
-
 static int hibmc_crtc_enable_vblank(struct drm_crtc *crtc)
 {
 	struct hibmc_drm_private *priv = to_hibmc_drm_private(crtc->dev);
@@ -502,7 +490,7 @@ static const struct drm_crtc_funcs hibmc_crtc_funcs = {
 static const struct drm_crtc_helper_funcs hibmc_crtc_helper_funcs = {
 	.mode_set_nofb	= hibmc_crtc_mode_set_nofb,
 	.atomic_begin	= hibmc_crtc_atomic_begin,
-	.atomic_flush	= hibmc_crtc_atomic_flush,
+	.atomic_flush	= drm_crtc_vblank_atomic_flush,
 	.atomic_enable	= hibmc_crtc_atomic_enable,
 	.atomic_disable	= hibmc_crtc_atomic_disable,
 	.mode_valid = hibmc_crtc_mode_valid,
-- 
2.53.0

