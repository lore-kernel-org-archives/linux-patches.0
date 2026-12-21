Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873429;
	b=EojSlVVTB7j0TV5vQI4zx2Bg+oW1wIHpESkPjf9RYsB71P7bBDYdJjPxeiFR+mPQ1LmN
	 tAkkniU8lhu7DoWJMZOSBB/sVpud90sEov7wG/mDUQkwrI001RPGgzm3J60zRNkH8N7Sj
	 m42S9/a34/Kbjgt2reb/Ec8+CCADOLWrAQ0meiRg9ce2t+SGO1ySuIISBTP7r6NPSK3BM
	 eEQcMRoTtjXZB4Dc8pOE4+1vPTEY4oKsInjzSmEaWOEQ/48LjfqzjcIvXzacGgkBWqcxF
	 uAQPZwvVY5a51dmMXbjeFv991Siw6yA6U+6nwquL68XgmvBLBcYfsxia3Tdd3mWtlVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ISZF5//2VZD0O58W18C/emASDg29kRbv9GpToy8yQd4=;
	b=31yQ/LT1lICWMpq1f3h2PxRZcYQPKjogarLtKqDxMSHSmYP0KV5LTHa3D3nCEMo1ilxq
	 SfEdaTfUX+zODuBGAKfY8u46KZ7vYm1+U46o9NFdptqE8RYwwNjAQ8GDVySgIDC00bO/M
	 Rw6zhBXtWyQUK4PyKB1e2jaIWdzqvXnybHnghy2hWNFkr64dbX3GLxi/Me5uQu49zGb+x
	 7LYcIDxuMeE+PHCl7kGOVWCmXsTdSC3cq2Ayokp2rdptOucNDT1Lgvv1boPtJXGEelXct
	 6LRTFtYVKHbuw35SIDr9C1rCJOGozUJRhA4Lir1erfv7pocj6icreXQLZdJlc4m9MPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8PZPVmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D24606EB0A;
	Mon, 21 Dec 2026 17:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8PZPVmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D468D1F000D9;
	Mon, 21 Dec 2026 17:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873429;
	bh=ISZF5//2VZD0O58W18C/emASDg29kRbv9GpToy8yQd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T8PZPVmPMGZMG99MRouvPHuoJvvxux4yKm+52EE24woNdjzA8hlSVPiecFxsBx6qh
	 lLYcAyFPrnjn0K0QL090AuAgxBpiHh9/7rt/WAoxNAU03rgg6Yy8mDuDmF0bYMjhHH
	 Mb0QRMgbCV1e+L8Scv12zlfFZOF46FescIxS35aRAi7m6zbntiLTit4ShQabjf0w4C
	 npm20ZQyrdwdlgdSQvyCDReXDeDNke6pUAEXHJwuWBD6dh9l8iMFkzbigZP4pfjILV
	 zkmp13jtzsBPdNvabiL4odnxR3IkxIzFtkkx+sK860IsJ2ov7m8xCzNTVSSSH6WcXl
	 Rn+nzXRQ1X7aQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lyude Paul <lyude@redhat.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	bskeggs@redhat.com,
	kherbst@redhat.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/nouveau: Fix cleanup bug in nouveau_drm_device_new()
Date: Mon, 21 Dec 2026 11:50:38 -0500
Message-ID: <20261221171316.1184659-123-sashal@kernel.org>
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

From: Lyude Paul <lyude@redhat.com>

[ Upstream commit db684a65df75ebd5c592b331e5b1beac10950523 ]

Sashiko caught this while reviewing the patches for enabling atomic by
default - if we fail to allocate the DRM device pointer, we'll attempt to
free the error pointer that it returns rather than the actual struct.
Let's fix this while we're at it.

Signed-off-by: Lyude Paul <lyude@redhat.com>
Reviewed-by: Dave Airlie <airlied@redhat.com>
Link: https://patch.msgid.link/20260813204803.2097176-2-lyude@redhat.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The buggy `goto done` path is in this tree (v7.3.6) and turns a failed
`drm_dev_alloc()` during nouveau probe into an invalid-pointer
dereference. The fix is a two-line error-path correction and applies on
its own.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/nouveau] [Fix] cleanup bug in `nouveau_drm_device_new()`
when DRM device allocation fails.

**Step 1.2**
Record: Tags present in the commit:
- Signed-off-by: Lyude Paul \<lyude@redhat.com\>
- Reviewed-by: Dave Airlie \<airlied@redhat.com\>
- Link:
  https://patch.msgid.link/20260813204803.2097176-2-lyude@redhat.com

No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable tag.
Absence of Fixes: and Cc: stable is expected for this review. The
message-id suffix `-2-` matches patch 1/5 of the series (cover letter is
`-1-`).

**Step 1.3**
Record: If `drm_dev_alloc()` fails, the error path frees the `ERR_PTR`
it returned instead of the `struct nouveau_drm` that was allocated.
Found by Sashiko during review of the “enable atomic by default” series,
not from a crash report. No kernel version range is named. Root cause as
stated by the author: the shared cleanup runs on the error pointer.

**Step 1.4**
Record: This is an explicit bug fix, not a hidden one. The subject says
“Fix”. The series it rode in with is a behavior change; this patch is
the drive-by correctness fix.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/gpu/drm/nouveau/nouveau_drm.c`. The
functional change is +2/−1 in `nouveau_drm_device_new()`. Single-
function, single-file surgical fix.

**Step 2.2**
Record: On `IS_ERR(drm->dev)` after `drm_dev_alloc()`:
- Before: `ret = PTR_ERR(drm->dev); goto done;`, and `done` calls
  `nouveau_drm_device_del(drm)` whenever `ret` is nonzero.
- After: `kfree(drm); return ERR_PTR(ret);` and the shared cleanup is
  skipped.

`nouveau_drm_device_del()` does this first:

```715:728:drivers/gpu/drm/nouveau/nouveau_drm.c
static void
nouveau_drm_device_del(struct nouveau_drm *drm)
{
        if (drm->dev)
                drm_dev_put(drm->dev);
        // ... nvif dtors, mutex_destroy, kfree(drm)
}
```

`drm_dev_put()` only skips a NULL device:

```955:959:drivers/gpu/drm/drm_drv.c
void drm_dev_put(struct drm_device *dev)
{
        if (dev)
                kref_put(&dev->ref, drm_dev_release);
}
```

An `ERR_PTR` is non-NULL, so `kref_put()` dereferences it (`struct
drm_device`’s `ref` sits after `if_version`). That is an invalid kernel
access. `__drm_dev_alloc()` has already freed its own allocation and
returned the error pointer, so there is no `drm_device` to put.

At the point of failure, `kzalloc_obj()` has zeroed `drm` and only
`drm->nvkm` has been stored. `dev_set_drvdata`, `nvif_parent_ctor`,
`mutex_init`, and the nvif constructors all run after this check.
`kfree(drm)` is the whole cleanup this path needs. Both callers free the
`nvkm` device themselves when `nouveau_drm_device_new()` returns an
error pointer (`nouveau_drm_probe` → `fail_nvkm`,
`nouveau_platform_device_create` → `err_free`).

**Step 2.3**
Record: Memory-safety / error-path bug. `IS_ERR` pointer passed to
`drm_dev_put()` → `kref_put()`. The fix returns before that cleanup. The
nvif destructors are safe on a zeroed object
(`nvif_object_constructed()` is false when `client` is NULL;
`nvif_user_dtor()` checks `user.func`), and they are not required here
because those objects were never constructed. `mutex_destroy()` of the
not-yet-initialized mutex is also skipped; with `CONFIG_DEBUG_MUTEXES`
that call is real, and without it, it is a no-op. The oops is in
`drm_dev_put()`, which runs first.

**Step 2.4**
Record: Obviously correct and minimal. The success path and the later
`goto done` paths (real `drm_device`, mutex initialized, nvif objects
constructed) are unchanged. Regression risk is limited to this
allocation-failure path. No API or structure change.

## Phase 3: Git history

**Step 3.1**
Record: The `goto done` on `IS_ERR(drm->dev)` comes from
`961ae5f9807bb1` (“drm/nouveau: handle pci/tegra drm_dev_{alloc,
register} from common code”, Ben Skeggs, 2024-07-26). `git merge-base
--is-ancestor 961ae5f9807bb1 HEAD` is true. That commit is an ancestor
of v6.12 as well. The bug has been in this driver since that refactor.

**Step 3.2**
Record: No Fixes: tag. The introducing commit was identified by blame,
not by a tag. It is in this tree.

**Step 3.3**
Record: Recent history of `nouveau_drm.c` in this tree includes other
real fixes (autosuspend teardown, nvif double-free, nvkm leak on
aperture removal). `git log --grep="cleanup bug in
nouveau_drm_device_new" -- drivers/gpu/drm/nouveau/nouveau_drm.c` is
empty, so this fix is not already applied. The patch is 1/5 of “Enable
atomic modesetting by default”. Patches 2–5 change the default modeset
behavior and the driver-selection shape of this function. This patch
does not need them: its pre-image matches the function still in this
tree, which still takes a `const struct drm_driver *`.

**Step 3.4**
Record: Lyude Paul is a regular nouveau author (GSP, display, KMS
commits in this tree). Dave Airlie (DRM maintainer) is the recorded
reviewer. Danilo Krummrich (nouveau maintainer) was on the Cc list of
the submission.

**Step 3.5**
Record: No prerequisite commit. `drm_dev_alloc`,
`nouveau_drm_device_del`, and both callers are already in this tree. The
series base `9b388fc3d0e63a4f5b022d326151e176e8d82e25` exists as a git
object and is not an ancestor of HEAD. The hunk context still matches
lines 748–756 of the local file, so the patch stands alone here.

## Phase 4: Mailing list

`b4 dig -c` could not be used: this commit is not in the local history,
so there is no hash to look up. The Link message-id was used instead.

**Step 4.1**
Record: Submission is https://lore.freedesktop.org/nouveau/2026081320480
3.2097176-2-lyude@redhat.com/ — `[PATCH RESEND v7 1/5]`. Cover letter: h
ttps://lore.freedesktop.org/nouveau/20260813204803.2097176-1-
lyude@redhat.com/ (“Enable atomic modesetting by default”). Revisions
visible in the changelog and on lore: the same two-line fix is in v5,
v6, v7, and RESEND v7. Earlier review notes in the patch:
- v3: do not use devm; it breaks unbind (Sashiko)
- v5: rebasing error fixed; error handling returned to the direct
  `kfree` because a second `drm_driver` allocation was dropped

The fetched v7/RESEND pages show the patch and no public NAK. The
applied commit adds Reviewed-by: Dave Airlie. No reviewer asked for Cc:
stable in the text that was retrieved.

**Step 4.2**
Record: To: dri-devel, linux-kernel, nouveau. Cc: Maarten Lankhorst,
Simona Vetter, Maxime Ripard, Danilo Krummrich. Openwall’s copy of the
resend also lists David Airlie and Thomas Zimmermann. The DRM and
nouveau maintainers were on the submission.

**Step 4.3**
Record: No bugzilla, syzbot, or user crash report. The bug was found by
code review. Severity is from the code path, not from a reporter.

**Step 4.4**
Record: Series of 5, all in `nouveau_drm.c` (cover letter: +71/−45
overall). Only patch 1 is this fix. Patches 2–5 print `nouveau.atomic`,
rework `drm_driver` selection, restrict atomic to NV50+, and turn atomic
on by default. Those are a behavior change and are not required for this
fix.

**Step 4.5**
Record: A stable-list search for this subject did not turn up a stable
discussion or a reason it was rejected. kernel.org lore itself returned
an anti-bot page to a direct fetch; the thread was read from
lore.freedesktop.org.

## Phase 5: Code semantics

No semcode tools are available in this session. Call sites were found
with search and direct reads.

**Step 5.1**
Record: Function modified: `nouveau_drm_device_new()`.

**Step 5.2**
Record: Two callers, both probe paths:
- `nouveau_drm_probe()` (PCI driver `.probe`) at line 886
- `nouveau_platform_device_create()` (Tegra platform device) at line
  1470

Not an interrupt or syscall hot path. Reachable when nouveau binds a
device.

**Step 5.3**
Record: On the fixed path the function calls `kzalloc_obj()`,
`drm_dev_alloc()`, then `kfree()`. `drm_dev_alloc()` →
`__drm_dev_alloc()` → `drm_dev_init()`, which can fail with `-ENOMEM`
(device, inode, minor, GEM, unique name, managed action), `-ENODEV` (DRM
core not initialized), or `-EINVAL` (missing parent or illegal driver-
feature mix). Both callers pass a real `struct device`, so the missing-
parent case is not hit from these call sites.

**Step 5.4**
Record: PCI/Tegra probe → `nouveau_drm_device_new()` → `drm_dev_alloc()`
failure → `nouveau_drm_device_del()` → `drm_dev_put(ERR_PTR)` →
`kref_put()`. Userspace does not call this directly. It runs when the
driver probes, including module load and device bind. An unprivileged
user does not have a normal way to force this except by causing the
allocation failure during a probe that is already happening.

**Step 5.5**
Record: The later failure labels in the same function still use `goto
done` after `drm->dev` is a real pointer. Those paths are the ones
`nouveau_drm_device_del()` was written for. No sibling copy of this
`IS_ERR` + `goto done` pattern showed up in the two callers.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). The buggy `goto done` is at
`drivers/gpu/drm/nouveau/nouveau_drm.c:751-753`. Introduced by
`961ae5f9807bb1` in 2024, which is an ancestor of this checkout.

**Step 6.2**
Record: Clean apply. Local lines 748–756 match the patch context
(`drm->nvkm = device`, `drm_dev_alloc`, `IS_ERR`, `goto done`, then
`drm->dev->dev_private = drm`). No rework needed.

**Step 6.3**
Record: No earlier fix for this cleanup bug in this file’s history.

## Phase 7: Subsystem

**Step 7.1**
Record: DRM nouveau (NVIDIA GPU driver). Criticality: IMPORTANT for
machines using nouveau, not core kernel.

**Step 7.2**
Record: The file is still actively changed in this tree (GSP, PM, leak
fixes). The buggy cleanup itself has been stable since the 2024
refactor.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. PCI NVIDIA GPUs probed by nouveau, and Tegra
platform devices behind `CONFIG_NOUVEAU_PLATFORM_DRIVER`.

**Step 8.2**
Record: Trigger is `drm_dev_alloc()` failing during probe. The realistic
cause is allocation failure inside DRM device setup. It is not the
success path and not a typical boot. When it happens, it is
deterministic, not a race. An unprivileged user is not the usual
trigger.

**Step 8.3**
Record: Failure mode is an oops: `drm_dev_put()` dereferences the error
pointer in `kref_put()`. Probe is process context, so the oops hits the
probe task; with `panic_on_oops` it panics the machine. That replaces a
clean `-ENOMEM`/`-ENODEV` probe failure. Severity: HIGH (oops on a real
error path; trigger is uncommon).

**Step 8.4**
Record: Benefit is stopping a probe oops on every nouveau bind that
fails DRM device allocation. Risk is very low (two lines, failure path
only, callers already expect `ERR_PTR`). Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1**

For backporting:
- Deterministic invalid-pointer dereference in `drm_dev_put()` when
  nouveau probe cannot allocate a DRM device.
- Bug is in this tree and has been since `961ae5f9807bb1`.
- Fix is two lines, matches the local function, and leaves the success
  path alone.
- `kfree(drm)` matches ownership: the wrapper is the only object this
  function owns at that point; callers free `nvkm`.
- Reviewed by Dave Airlie; nouveau maintainer was Cc’d; earlier review
  dropped a devm approach that would have broken unbind.
- Does not depend on the atomic-by-default patches.

Against backporting:
- No user or syzbot report; found in review.
- Trigger is allocation failure during probe, so it is uncommon.
- It shipped inside a five-patch feature series. Only this patch belongs
  in stable. The other four change the atomic default.

Unresolved: no public reply text on the RESEND v7 page beyond the patch
itself; the Reviewed-by is in the commit that was submitted for review,
and that commit object is not in this checkout. kernel.org lore blocked
a direct fetch. Neither gap changes the code-level result.

**Step 9.2**
1. Obviously correct and tested? PASS. The error-pointer path is visible
   in the local function and in `drm_dev_put()`. The patch went through
   v3–v7 with review comments incorporated. Dave Airlie reviewed the
   committed form. No separate Tested-by.
2. Fixes a real bug that affects users? PASS. Nouveau probe oopses
   instead of failing when `drm_dev_alloc()` fails.
3. Important issue? PASS. Kernel oops on device probe. Severity HIGH,
   not a routine warning.
4. Small and contained? PASS. +2/−1 in one function.
5. No new features or APIs? PASS. The atomic-default work is other
   patches in the series.
6. Can apply to this tree? PASS. Context matches v7.3.6.

**Step 9.3**
Record: Not a device-ID, quirk, DT, build, or documentation exception.
It qualifies as a normal bug fix.

**Step 9.4**

Backport this patch to v7.3.6. It stops `nouveau_drm_device_new()` from
handing `drm_dev_alloc()`’s error pointer to `drm_dev_put()` during PCI
and Tegra probe. The change is small, matches this tree, and does not
need the rest of the atomic-modesetting series.

Verification:
- [Phase 1] Parsed subject and tags from the given commit: Reviewed-by
  Dave Airlie, Link message-id
  `20260813204803.2097176-2-lyude@redhat.com`. No Fixes:, Reported-by:,
  or Cc: stable.
- [Phase 2] Read `nouveau_drm_device_new()` and
  `nouveau_drm_device_del()` in `drivers/gpu/drm/nouveau/nouveau_drm.c`
  (lines 715–799). Failure path is `goto done` →
  `drm_dev_put(drm->dev)`.
- [Phase 2] Read `drm_dev_put()` / `__drm_dev_alloc()` in
  `drivers/gpu/drm/drm_drv.c`. `drm_dev_put()` dereferences any non-NULL
  pointer; alloc failure frees the container and returns `ERR_PTR`.
- [Phase 2] Read `kref_put()` in `include/linux/kref.h` and `struct
  drm_device.ref` in `include/drm/drm_device.h`.
- [Phase 2] Read both callers (`nouveau_drm_probe`,
  `nouveau_platform_device_create`): on `IS_ERR` they only
  `nvkm_device_del()`.
- [Phase 2] Read `nvif_mmu_dtor`, `nvif_device_dtor`,
  `nvif_client_dtor`, `nvif_object_dtor`, `nvif_user_dtor`,
  `nvif_parent_dtor`, and `mutex_destroy`. Zeroed nvif objects are not
  constructed; the oops is the `drm_dev_put()` call, which happens
  first.
- [Phase 3] `git blame -L 748,756` → `961ae5f9807bb1`. `git merge-base
  --is-ancestor 961ae5f9807bb1 HEAD` succeeded. Same check against v6.12
  succeeded.
- [Phase 3] `git log --oneline -20 --
  drivers/gpu/drm/nouveau/nouveau_drm.c` and `--grep` for the subject:
  fix not present. Lyude Paul has other nouveau commits in this tree.
- [Phase 3] `git cat-file -t 9b388fc3d0e63a4f5b022d326151e176e8d82e25`
  is a commit; `git merge-base --is-ancestor` of that base vs HEAD
  failed. Local hunk text still matches the patch.
- [Phase 4] `b4 dig` not run: commit is not in this git history. Fetched
  the RESEND v7 patch and the 0/5 cover letter from
  lore.freedesktop.org. v5–v7 carry the same diff. v3/v5 changelog
  records Sashiko’s devm objection. Stable-list web search found no
  discussion of this patch. Direct kernel.org lore fetch hit an anti-bot
  page.
- [Phase 5] `nouveau_drm_device_new` references: definition plus the two
  probe callers only.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Buggy lines are present; grep
  shows the fix is not.
- [Phase 8] Failure mode is from the code path above (invalid
  `kref_put`), not from an executed oops.
- UNVERIFIED: No runtime repro of the oops. No separate mail reply from
  Dave Airlie was fetched; Reviewed-by is taken from the commit message
  under review.

**YES**

 drivers/gpu/drm/nouveau/nouveau_drm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 6424d0fa1f39b..8a1269ea336b3 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -755,7 +755,8 @@ nouveau_drm_device_new(const struct drm_driver *drm_driver, struct device *paren
 	drm->dev = drm_dev_alloc(drm_driver, parent);
 	if (IS_ERR(drm->dev)) {
 		ret = PTR_ERR(drm->dev);
-		goto done;
+		kfree(drm);
+		return ERR_PTR(ret);
 	}
 
 	drm->dev->dev_private = drm;
-- 
2.53.0

