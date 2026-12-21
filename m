Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873510;
	b=mT92RjdSmoxrjf8Ynlkn5hNHCsbEvQtfBeJBiwx+mMZ2GX5bYxTydsp+okN95ukefR8s
	 3VOxgzTUjv9dW6k5LNEU6feZ0rwIea4mPNjH6UyNhM9JHP8pX6kTgIOzv1PC5SkE6cMhM
	 SDnEhH0aV2hmeEbwJNn7D9b/tSJiBfuUyouxYDxRw+ndC485eENCQoQWpkM5FgxU4roEj
	 y6wCO77HIqyQO+UDDsWSF/m+jsvcSvAWGm3lRDYvIknLk/K6E0PCLAabNY1L4O4HVAOdC
	 tv496iZKUQVtsBBzithO+e7PptmRSptJVFZCVYnlUHaOmMAwjOI5WFzBAJ3RkHNXfpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cCWWoTW5k1FoH956KyPwFQtSxkVFk5NOPy6L99cRlYk=;
	b=h1ncHD1gVHmwFSJl3D0qd3GXmCl060g4/fmBP/q7s+jPbiROqZOzIL+7J8m3/rRKZ+RU
	 FXaQ95Ga5oZoQUKLkgmomZVUqSt6MGAH6jNShfoypqsOC2W+RCbbUvmVK6lvi4cgmdcIR
	 yBYXLFMTRVaUG01uvf66Np7WzlK97Q4gf2PCP7RHJSowgdoIFb7x1kJwOklboY57sFhyV
	 DIsVIRsIkaT/Sr0/X4JpjJvWwluM9WN524x3SPO9MNJVqB10Uza4kaw1sxgOHhd5/YXrC
	 zUrYStB7hoCI50o2VrZUYbMSS96955PJCExMwNwQKCOGtJk0BWVr4yUWDZz8EoorcCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSzi3fxJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA76606AB19;
	Mon, 21 Dec 2026 17:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSzi3fxJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4718C1F008B4;
	Mon, 21 Dec 2026 17:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873510;
	bh=cCWWoTW5k1FoH956KyPwFQtSxkVFk5NOPy6L99cRlYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hSzi3fxJHaajc3NDiS/+XuAPC/Q0CzfHz2EWioQbI3Kfv95qyjgK84QaI5jf0MEX8
	 bJdxaRNF0E7XgdMMZx0PiAYQgHgLOOOMHJRzG7h2KGUcsGHH99IFRUxwj4FrXyS4u9
	 Hp8VWqpliENWXRS4+B/wf9h8rQSEhf5me25jhKI9pFugykckR2xNBgh9HfZzSxa7u3
	 Kib57St4iFS56Zd/+UbBIR3k5PhjlOD557szyV+gcIg1R2eJdiMl6QEmTfadRzLKQr
	 Boe4V6VEMa0tyPzKMZ2c9r1heRnVo+90HokzI1GD2RJCdG22ERQztWlc4MEsi7e/07
	 KHMmlooxwph+A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yonghao Zhang <hyz3367@gmail.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Sasha Levin <sashal@kernel.org>,
	andersson@kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] remoteproc: core: Fetch the auto-boot firmware only once
Date: Mon, 21 Dec 2026 11:51:24 -0500
Message-ID: <20261221171316.1184659-169-sashal@kernel.org>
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

From: Yonghao Zhang <hyz3367@gmail.com>

[ Upstream commit 5490279e827490d4cc8e1bcd048ba129051d59d4 ]

Auto-boot for an always-on remote processor registers an asynchronous
request_firmware_nowait() whose callback, rproc_auto_boot_callback(),
calls rproc_boot() first and only releases the fetched image at the
very end of the callback.  rproc_boot() does not take this image as an
argument: it fetches the very same image again with a synchronous
request_firmware(), so every auto-boot reads the firmware image twice
and allocates the buffer twice; on kernels with the sysfs fallback
enabled, the uevent round-trip is repeated as well.

The asynchronous request exists only so that rproc_add() does not
block on the filesystem read; the image it fetches is never used.
The core already defers rproc_boot() to a worker for detached
processors (attach_work).  Reuse that worker for offline processors
too and drop the asynchronous firmware request: rproc_boot() fetches
the image exactly once and dispatches between a firmware boot and
an attach based on the processor state.  The work is renamed to
boot_work to match its widened role.

commit 400e64df6b23 ("remoteproc: add framework for controlling remote
processors") noted back in 2011 that "we must wait until it completes
before we try to unregister the device".  rproc_del() now does exactly
that: it waits for the boot work with cancel_work_sync(), which also
closes the theoretical window in which a pending attach work could
outlive the rproc instance.

The changed fallback behaviour only matters for legacy
configurations.  udev dropped its userspace firmware loader back in
2014, as recorded in
Documentation/driver-api/firmware/fallback-mechanisms.rst, and the
kernel has documented since commit 02c399306826 ("firmware_loader:
enhance Kconfig documentation over FW_LOADER") that "Linux no longer
relies on or uses a fallback mechanism in userspace".  Auto-boot now
uses the same synchronous fallback semantics as every other explicit
boot source (sysfs, cdev).

Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
Link: https://lore.kernel.org/r/20261001081056.38293-1-hyz3367@gmail.com
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `5490279e8274` to the checked-out **Linux v7.3.6** tree. The
decisive issue is a use-after-free window during remoteproc removal.
This tree queues detached-processor attach work without taking a device
reference, and `rproc_del()` can return while that work is still
pending. The candidate makes removal cancel or wait for the worker
before the containing `struct rproc` can be freed. The patch applies
cleanly.

### Phase 1 — Commit message

**1.1 Record:** `remoteproc: core` · action verb `Fetch` · use one
firmware request for automatic boot.

**1.2 Record:** The complete trailers are `Signed-off-by: Yonghao Zhang
<hyz3367@gmail.com>`, `Link:
https://lore.kernel.org/r/20261001081056.38293-1-hyz3367@gmail.com`, and
`Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>`. There is
no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
`Cc` trailer. [Original submission](https://lore.kernel.org/r/2026100108
1056.38293-1-hyz3367@gmail.com)

**1.3 Record:** The author describes two firmware requests, a pending
worker that can outlive its remoteproc, and a change to legacy firmware
fallback. The message gives no crash trace, affected release, or
measured performance result. It cites `400e64df6b23` for the original
lifetime requirement and `02c399306826` for fallback history.

**1.4 Record:** The subject understates the lifetime fix and the body
overstates the I/O savings. On a successful same-name file load, the
callback still holds the first firmware reference. The loader gives the
second request the same `fw_priv` and data pointer, bypassing another
filesystem read or fallback uevent. There are two API requests and
separate firmware wrappers, but the ordinary successful path already
shares the image buffer. [Firmware lookup](/home/sasha/linux-
cve/drivers/base/firmware_loader/main.c:168) · [Shared-data
assignment](/home/sasha/linux-
cve/drivers/base/firmware_loader/main.c:742)

### Phase 2 — Diff

**2.1 Record:** `drivers/remoteproc/remoteproc_core.c` changes by
+17/−49 and `include/linux/remoteproc.h` by +2/−2. Total scope is
**+19/−51**, confined to remoteproc core and its kernel header.

**2.2 Record:** The callback, worker, and trigger-helper hunk replaces
two registration paths with one worker calling `rproc_boot()`. The
`rproc_add()` hunk schedules that worker when `auto_boot` is set and
removes the unwind path used for failure to submit the asynchronous
request. `rproc_alloc()` initializes the renamed work item.
`rproc_del()` cancels it after crash-work cancellation and before
shutdown. The two header hunks rename the member and its documentation.

**2.3 Record:** The bug is missing synchronization between queued work
and object destruction. `rproc_attach_work()` gets the enclosing `rproc`
through `container_of()`. The existing `deleting` check is inside
`rproc_boot()`, after it accesses the object's mutex. That check cannot
protect the lifetime of the mutex or the work item.
[Worker](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_core.c:1681) · [Boot
entry](/home/sasha/linux-cve/drivers/remoteproc/remoteproc_core.c:1935)

**2.4 Record:** Registration is the only queueing site, and the worker
does not requeue itself. `cancel_work_sync()` therefore supplies the
required guarantee before shutdown, without holding `rproc->lock`. The
broader change has two compatibility costs. A failed initial
asynchronous fetch formerly allowed the callback to make another
attempt. Also, when sysfs fallback is active, the synchronous loader
uses `usermodehelper_read_trylock()` where the asynchronous path used a
timed wait. [Workqueue guarantee](/home/sasha/linux-
cve/kernel/workqueue.c:4586) · [Firmware fallback](/home/sasha/linux-
cve/drivers/base/firmware_loader/fallback.c:140)

### Phase 3 — Git history

**3.1 Record:** Blame identifies `026a3fada4326` as introducing the
detached worker, its queueing site, and its initialization. Release
ancestry places it first in **v7.3**. The two-request auto-boot pattern
is older. It is visible in `ddf711872c9d2` in v4.9, when the callback
also processed firmware resources. `7a20c64ddb3d` later moved the auto-
boot gate to registration.

**3.2 Record:** There is no `Fixes` target. Both historical commits
cited in the body exist in local ancestry. Their contents support the
historical comments. The commit that introduced the relevant queued-work
lifetime issue is `026a3fada4326`.

**3.3 Record:** Recent local changes include `74ee3b2f57674`, which
synchronizes **crash** work with deletion, and `4059c64d78b5d`, which
forces shutdown during removal. Both are present. Neither drains
`attach_work`.

**3.4 Record:** Yonghao Zhang also authored remoteproc trace-buffer
diagnostics and a coredump documentation correction. `MAINTAINERS` lists
Bjorn Andersson and Mathieu Poirier for remoteproc. Poirier reviewed the
submission in discussion and signed the commit. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:23081)

**3.5 Record:** The existing worker, deletion flag, forced shutdown, and
workqueue interfaces are present. The candidate is standalone. Both
touched files at local `HEAD` are byte-identical to the candidate’s
parent versions.

### Phase 4 — Mailing-list evidence

**4.1 Record:** `b4 dig` matched v3 by patch ID. Its revision search
returned v2 and v3, and a separate archive search found v1. Poirier
requested an accurate description of when the callback releases the
firmware, then requested direct scheduling from `rproc_add()`. V3
includes both changes. It is the latest revision found. The retrieved
discussion contains no technical NAK or stable nomination. [V1 discussio
n](https://lore.kernel.org/r/20260923025855.2523147-1-hyz3367@gmail.com)
· [V2 review](https://lore.kernel.org/r/ar0lvsu80miGJdGS@p14s) ·
[V3](https://lore.kernel.org/r/20261001081056.38293-1-hyz3367@gmail.com)

**4.2 Record:** `b4 dig -w` confirmed that both maintainers, `linux-
remoteproc`, and `linux-kernel` were included. Poirier supplied the
substantive review identified above.

**4.3 Record:** The `Link` leads to the patch submission. The retrieved
thread provides no independent crash report, sanitizer finding, hardware
test result, or affected-user count.

**4.4 Record:** V1 through v3 are revisions of one patch. No companion
patch is required.

**4.5 Record:** I found no stable-specific technical discussion that
changes the assessment. Direct archive access returned HTTP 403, a
broader mirror query timed out, and a web-index search returned no
results. Stable-list coverage is incomplete.

### Phase 5 — Code semantics and reachability

**5.1 Record:** The affected functions are `rproc_auto_boot_callback()`
and `rproc_trigger_auto_boot()` (removed), `rproc_attach_work()`
(renamed `rproc_boot_work()`), `rproc_add()`, `rproc_alloc()`, and
`rproc_del()`. `rproc_boot()` supplies the existing state dispatch.

**5.2 Record:** `rproc_add()` alone calls the old trigger. The firmware
loader invokes the old callback, and the system workqueue invokes the
attach or boot worker. The exported lifecycle functions have these
direct callers in the checkout:

| Function | Direct callers |
|---|---|
| `rproc_alloc()` | `devm_rproc_alloc`, `st_slim_rproc_alloc`,
`zynqmp_r5_alloc_rproc_core` |
| `rproc_add()` | `devm_rproc_add`, `adsp_probe`,
`meson_mx_ao_arc_rproc_probe`, `q6v5_probe`, `q6v5_wcss_probe`,
`qcom_pas_probe`, `scp_add_multi_core`, `scp_add_single_core`,
`st_rproc_probe`, `st_slim_rproc_alloc`, `stm32_rproc_probe`,
`wcnss_probe`, `zynqmp_r5_cluster_init` |
| `rproc_del()` | `devm_rproc_remove`, `adsp_remove`,
`meson_mx_ao_arc_rproc_remove`, `q6v5_remove`, `q6v5_wcss_remove`,
`qcom_pas_remove`, `scp_add_multi_core`, `scp_remove`,
`st_rproc_remove`, `st_slim_rproc_put`, `stm32_rproc_remove`,
`wcnss_remove`, `zynqmp_r5_cluster_exit`, `zynqmp_r5_cluster_init` |

**5.3 Record:** For a first power reference, `rproc_boot()` locks the
object and selects `rproc_attach()` for `RPROC_DETACHED`. An offline
boot calls `request_firmware()`, `rproc_fw_boot()`, and
`release_firmware()`. The old offline firmware-loader work takes a
device reference through callback completion. The detached worker takes
none. This distinction confines the demonstrated object-lifetime bug to
the detached path. [Boot dispatch](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_core.c:1958) · [Firmware-loader
reference](/home/sasha/linux-
cve/drivers/base/firmware_loader/main.c:1208)

**5.4 Record:** The TI K3 DSP supplies a concrete path. Its probe leaves
auto-boot enabled, marks an already-powered DSP `RPROC_DETACHED`, and
calls `devm_rproc_add()`. On removal, managed cleanup runs `rproc_del()`
and subsequently `rproc_free()`. The last device reference can then
invoke `rproc_type_release()`, which calls `kfree(rproc)`. There is also
a probe-unwind path: if registering the managed removal action fails,
`devm_add_action_or_reset()` invokes removal immediately. Both paths can
reach teardown after work was queued. [TI K3 probe](/home/sasha/linux-
cve/drivers/remoteproc/ti_k3_dsp_remoteproc.c:145) · [Managed
registration](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_core.c:2389) · [Final
release](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_core.c:2410)

**5.5 Record:** The adjacent crash handler already uses synchronous
cancellation during removal. The local `attach_work` references cover
initialization, queueing, and execution only. Sysfs and character-device
start operations already call `rproc_boot()` directly. [Local removal
path](/home/sasha/linux-cve/drivers/remoteproc/remoteproc_core.c:2619)

### Phase 6 — Local applicability

**6.1 Record:** `git describe HEAD` returned `v7.3.6`, the Makefile
reports `7.3.6`, and `HEAD` is `1a0388846138`. The affected code exists
in this tree. The workspace’s current `.config` disables
`CONFIG_REMOTEPROC`, so that particular configuration does not execute
it.

**6.2 Record:** `git apply --check --verbose` passed for both files. The
patched core compiled against the checkout’s prepared x86-64 headers
with the remoteproc character-device path enabled and disabled. No
source adjustment was needed.

**6.3 Record:** Path-limited history and inspection of `rproc_del()`
found no equivalent attach-work fix. The local crash-handler fix leaves
this worker pending.

### Phase 7 — Subsystem

**7.1 Record:** **IMPORTANT** within its user population. This is shared
remoteproc infrastructure for platforms with auxiliary processors,
including DSPs. [Remoteproc Kconfig](/home/sasha/linux-
cve/drivers/remoteproc/Kconfig:4)

**7.2 Record:** The last 20 local remoteproc commits include core
removal, ELF loading, runtime PM, mailbox initialization, and several
platform-driver fixes. The subsystem is actively maintained.

### Phase 8 — Impact and risk

**8.1 Record:** The lifetime issue affects remoteproc-enabled platforms
that automatically attach to a processor started elsewhere. TI K3 DSP
IPC-only mode is a verified example. The firmware-request change also
affects offline auto-boot users.

**8.2 Record:** Removal or probe unwind must overlap pending attach
work, and object references must drain before the worker finishes. The
driver-core sysfs unbind attribute is owner-write-only, mode `0200`. I
found no ordinary unprivileged trigger. Field frequency is unknown.
[Driver unbind](/home/sasha/linux-cve/drivers/base/bus.c:235)

**8.3 Record:** **HIGH** for a possible kernel use-after-free. The
source establishes the missing lifetime guarantee. An observed crash,
privilege escalation, and data loss remain unverified. The redundant
firmware request alone has low demonstrated impact.

**8.4 Record:** **High benefit for affected platforms, low-to-moderate
regression risk.** Removal gains an explicit lifetime guarantee. The
principal costs are waiting for in-flight boot work, losing the
incidental retry after a failed first request, and changing legacy
fallback wait behavior. I found no hardware regression report in the
reviewed thread.

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the concrete
registration-to-release path, the absence of a worker-held reference,
and the clean placement of synchronous cancellation. Evidence against
includes the fallback and retry changes and the overstated performance
rationale. Hardware behavior, field incidence, and legacy fallback
compatibility remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Workqueue semantics establish
the lifetime guarantee. Both object builds passed. A mocked-services
smoke test of the candidate’s actual function bodies passed for offline
boot, detached attach, disabled auto-boot, and cancellation order.
Hardware timing was not tested. |
| Fixes a real bug | PASS | Managed teardown can free the object
containing pending work. |
| Important issue | PASS | Possible kernel use-after-free on a supported
platform path. |
| Small and contained | PASS | Two related files and 70 changed lines.
The default three-line-context diff has 118 hunk lines, above the
documented 100-line limit. The identical edit has 88 with one line of
context and also passes `git apply --check`. |
| No new features or APIs | PASS | Reuses the existing worker and boot
entry point. No userspace interface or exported function signature
changes. |
| Applies to this tree | PASS | Exact parent blobs match, application
checks passed, and the patched object compiled. |

**9.3 Record:** No device-ID, quirk, device-tree, build, or
documentation exception is needed. This qualifies on lifetime
correctness.

**9.4 Record:** Backport the candidate to v7.3.6. The detached-worker
lifetime fix independently justifies it.

### Verification

- **Phase 1:** Matched the supplied subject and diff to `5490279e8274`,
  read the full Git message and trailers, and checked both cited
  historical commits and the local fallback documentation.
- **Phase 2:** Inspected every diff hunk and counted additions and
  deletions. Traced firmware lookup, shared-data assignment, callback
  release, failed-request cleanup, and fallback locking.
- **Phase 3:** Blamed the worker, callback, queueing site,
  initialization, header member, and removal code. Checked introducing-
  commit ancestry against release tags and `HEAD`. Reviewed path-limited
  file and author histories and `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig` by commit, revision, recipient list, and
  saved thread. Read the review replies and located v1 through a
  separate archive search. Direct browser and Atom access failed.
  Stable-specific searches were inconclusive, and the timed-out queries
  terminated.
- **Phase 5:** Used Git and source searches for callers because semcode
  was unavailable. Traced TI K3 probe and removal, reverse-order managed
  cleanup, final device release, workqueue cancellation, and sysfs/cdev
  boot entry points.
- **Phase 6:** Verified release, SHA, configuration, parent blob
  identity, application with default and reduced context, and clean
  tracked source status. Built the patched core in temporary workspace
  directories and confirmed the object used the patched header. The
  initial sandbox startup failed because `/tmp` had exhausted its
  inodes. The subsequent checks completed outside that sandbox.
- **Phase 7:** Read remoteproc Kconfig, its maintainer entry, and the 20
  most recent subsystem commits in local history.
- **Phase 8:** Checked unbind permissions, the managed-action failure
  path, worker ownership, and `kfree(rproc)`. Severity is a source-based
  assessment. No field crash or unprivileged trigger was verified.
- **Phase 9:** Checked the local stable rules, counted patch size with
  context, and ran the isolated control-flow smoke test. It used mocked
  kernel services. Real hardware, concurrent teardown timing, and
  userspace firmware fallback remain untested. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

**YES**

 drivers/remoteproc/remoteproc_core.c | 66 +++++++---------------------
 include/linux/remoteproc.h           |  4 +-
 2 files changed, 19 insertions(+), 51 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 4bf69003b7da2..23f8539a99bd7 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1662,51 +1662,23 @@ static int rproc_attach(struct rproc *rproc)
 }
 
 /*
- * take a firmware and boot it up.
- *
- * Note: this function is called asynchronously upon registration of the
- * remote processor (so we must wait until it completes before we try
- * to unregister the device. one other option is just to use kref here,
- * that might be cleaner).
+ * Boot or attach the remote processor in the background: rproc_add()
+ * runs in probe context and must not block while the firmware image is
+ * read from storage.  rproc_boot() dispatches on the processor state,
+ * so this covers both a firmware boot and an attach to a processor
+ * started by another entity.
+ *
+ * Note: rproc_del() waits for this work to complete with
+ * cancel_work_sync(), so the rproc instance remains valid for the
+ * entire lifetime of this function.
  */
-static void rproc_auto_boot_callback(const struct firmware *fw, void *context)
-{
-	struct rproc *rproc = context;
-
-	rproc_boot(rproc);
-
-	release_firmware(fw);
-}
-
-static void rproc_attach_work(struct work_struct *work)
+static void rproc_boot_work(struct work_struct *work)
 {
-	struct rproc *rproc = container_of(work, struct rproc, attach_work);
+	struct rproc *rproc = container_of(work, struct rproc, boot_work);
 
 	rproc_boot(rproc);
 }
 
-static int rproc_trigger_auto_boot(struct rproc *rproc)
-{
-	int ret;
-
-	if (rproc->state == RPROC_DETACHED) {
-		schedule_work(&rproc->attach_work);
-		return 0;
-	}
-
-	/*
-	 * We're initiating an asynchronous firmware loading, so we can
-	 * be built-in kernel code, without hanging the boot process.
-	 */
-	ret = request_firmware_nowait(THIS_MODULE, FW_ACTION_UEVENT,
-				      rproc->firmware, &rproc->dev, GFP_KERNEL,
-				      rproc, rproc_auto_boot_callback);
-	if (ret < 0)
-		dev_err(&rproc->dev, "request_firmware_nowait err: %d\n", ret);
-
-	return ret;
-}
-
 static int rproc_stop(struct rproc *rproc, bool crashed)
 {
 	struct device *dev = &rproc->dev;
@@ -2348,11 +2320,8 @@ int rproc_add(struct rproc *rproc)
 	rproc_create_debug_dir(rproc);
 
 	/* if rproc is marked always-on, request it to boot */
-	if (rproc->auto_boot) {
-		ret = rproc_trigger_auto_boot(rproc);
-		if (ret < 0)
-			goto rproc_remove_dev;
-	}
+	if (rproc->auto_boot)
+		schedule_work(&rproc->boot_work);
 
 	/* expose to rproc_get_by_phandle users */
 	mutex_lock(&rproc_list_mutex);
@@ -2361,10 +2330,6 @@ int rproc_add(struct rproc *rproc)
 
 	return 0;
 
-rproc_remove_dev:
-	cancel_work_sync(&rproc->crash_handler);
-	rproc_delete_debug_dir(rproc);
-	device_del(dev);
 rproc_remove_cdev:
 	rproc_char_device_remove(rproc);
 	return ret;
@@ -2558,7 +2523,7 @@ struct rproc *rproc_alloc(struct device *dev, const char *name,
 	INIT_LIST_HEAD(&rproc->subdevs);
 	INIT_LIST_HEAD(&rproc->dump_segments);
 
-	INIT_WORK(&rproc->attach_work, rproc_attach_work);
+	INIT_WORK(&rproc->boot_work, rproc_boot_work);
 	INIT_WORK(&rproc->crash_handler, rproc_crash_handler_work);
 	spin_lock_init(&rproc->crash_handler_lock);
 
@@ -2642,6 +2607,9 @@ int rproc_del(struct rproc *rproc)
 	if (cancel_work_sync(&rproc->crash_handler))
 		pm_relax(rproc->dev.parent);
 
+	/* auto-boot may still be fetching firmware: wait for it here */
+	cancel_work_sync(&rproc->boot_work);
+
 	__rproc_shutdown(rproc, true);
 
 	rproc_delete_debug_dir(rproc);
diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index ff0ad1e12c015..00019b1895e6e 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -233,7 +233,7 @@ enum rproc_features {
  * @subdevs: list of subdevices, to following the running state
  * @notifyids: idr for dynamically assigning rproc-wide unique notify ids
  * @index: index of this rproc device
- * @attach_work: workqueue for attaching rproc
+ * @boot_work: workqueue for booting rproc
  * @crash_handler: workqueue for handling a crash
  * @crash_handler_lock: serializes crash handler queueing and deletion
  * @deleting: remoteproc deletion has begun
@@ -280,7 +280,7 @@ struct rproc {
 	struct list_head subdevs;
 	struct idr notifyids;
 	int index;
-	struct work_struct attach_work;
+	struct work_struct boot_work;
 	struct work_struct crash_handler;
 	spinlock_t crash_handler_lock;
 	bool deleting;
-- 
2.53.0

