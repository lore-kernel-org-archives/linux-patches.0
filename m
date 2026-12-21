Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875084;
	b=ZIXjySHpY6xvGk7FCPixoTknx4VmWUxOV4ymmbqt31onQKC0H1Nd3Q/j3rH3vvbQNz5+
	 NgzT6+GHwsNTJIHAv29Hl+K+O54sYXgkstDQwaBSRno6OZ5exAaGd2F4TIgEvJPeVOXTc
	 7OdO1bHMMjiHRrrCQ/PhvuO+NkVInJr9XKjtSfIAAc/XyOGGo9wd1yBa/D3ieQNDRSSYv
	 j3jCtXImi+AMWUNIL6obYcKMS8Yg8WfzPLHZzlEePUJL61nk4QVDMvhRZc+sVL18CaQ9R
	 2Op/U1kbhvV2yjaewh6tDbvichVK7w00Fwz5oItPFS4bwJStOb23b71walDzYtKCmAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tkKkwujFchx5WsmFURkccb5s1P9YBNblUZfnGzeDCak=;
	b=jExLtF/zt0JZ7o2PwdnET7wWDR4nCkr2SlTdQ+Smk1eLDhLsXDMUAtIq/unxunCCwtLL
	 mrbaIqd5uB2mSyFa6MUOG2VIS3Z8s9lhoedIUGunzxzrYwYRgUvyercvZpEmYo6/HEVpJ
	 4yIHlVeBTvpaBpLIM4okg0mwUrIsYY2llzY2s+k6bB4EDemQTGj1neKnw8NTM+n56VEib
	 AL+/qnKfecvCkGDe9lX6sehgbE4QcHkJfGHF1pu3wssoozV3uo0kXqM2ckYDCs0kMxxQ0
	 nUKCSw2hhHTOFBJfKO4nGiFMjKNNlRM4Tf+j23W83akAhJ1eJiQj1KT5WJRvZrZqQMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni+CB7iM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5146073D3D;
	Mon, 21 Dec 2026 17:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni+CB7iM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 113421F000D9;
	Mon, 21 Dec 2026 17:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875084;
	bh=tkKkwujFchx5WsmFURkccb5s1P9YBNblUZfnGzeDCak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ni+CB7iMdGv85VdHGsb/8lRrwBQmi/XFDFgo19X8SDKf2cmOft+yYMlsROGPJX0rN
	 vww8J3l2bugxeu0bj1WEy9XkKWWBIhWvEaSVxcc1Pz+v7n6XmB825PTZzfyFRW/mRV
	 kRYB1rinzrySnCePMJEBhwoHqBiDGMTc1OQR4FU7bxrR7hnpd0urE6m6rYiFp+cUqV
	 lI+Ybb3NP2PiG2uTw+Wg6kQrFB6akSJTJ7oinEydoli66QgnQbVR0WLdKRTD0vi8sN
	 F7dji0BKLvWeWhVRqt10bqj7L5WC7lNyUjIPMWL/FOSH0QDDrRD9TAXtJq5kpToE5u
	 UdFFWhOXNhgZQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xiang Liu <xiang.liu@amd.com>,
	Mukul Joshi <mukul.joshi@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: don't leak bo_va when gem_object_open fails
Date: Mon, 21 Dec 2026 12:05:47 -0500
Message-ID: <20261221171316.1184659-1032-sashal@kernel.org>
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

From: Xiang Liu <xiang.liu@amd.com>

[ Upstream commit a113d4d659f07206a0fd53dd044d9fb2e5bd14f9 ]

drm_gem_handle_create_tail() skips the close() callback when open()
returns an error, so a bo_va added before a failing step is never
removed. It stays linked on bo->vm_bo and a later eviction of that BO
dereferences the VM after it has been torn down.

Validate and fence the BO before adding the bo_va, drop the bo_va when
attaching the eviction fence fails, and propagate the allocation failure
from amdgpu_vm_bo_add().

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should a113d4d659f07 ("drm/amdgpu: don't leak bo_va when
gem_object_open fails") go into this tree?

Yes. This tree is v7.3.6. Both bugs the commit fixes are in it, the
patch applies cleanly, and a failed open can lead to a use-after-free of
a freed VM.

## Phase 1: Commit message

**1.1 Subject.**
- Record: subsystem `drm/amdgpu`. The verb is "don't leak", which states
  a fix. The claimed intent is to stop leaving a `bo_va` behind when
  `amdgpu_gem_object_open()` fails.

**1.2 Tags.**
- Signed-off-by: Xiang Liu (author), Mukul Joshi, Alex Deucher.
- Reviewed-by: Felix Kuehling (KFD maintainer).
- Acked-by: Alex Deucher (amdgpu maintainer).
- There is no Fixes:, Reported-by:, Link: or Cc: stable tag.
- Record: the maintainer ack and the KFD maintainer review are the
  notable signals.

**1.3 Body.**
- When `open()` returns an error, `drm_gem_handle_create_tail()` never
  calls `close()`.
- So a `bo_va` added before the failing step is never removed. It stays
  linked on `bo->vm_bo`.
- A later eviction of that BO then dereferences the VM after the VM has
  been torn down.
- Record: the failure mode is a use-after-free of the freed `amdgpu_vm`,
  reached through the BO's `vm_bo` list.

**1.4 Hidden fix?**
- Record: not hidden. The message describes a use-after-free directly.

## Phase 2: Diff

**2.1 Inventory.**
- Record: one file (`amdgpu_gem.c`, +45/−35), one function
  (`amdgpu_gem_object_open`). Most of the change moves an existing
  block, so it is a surgical fix.

**2.2 Hunks.** Three changes:
- **KFD block moved first.** The "validate and fence dynamic DMABuf
  imports in compute VMs" block now runs before the drm_exec section.
  Previously it ran after the `bo_va` was added or ref'd, and an error
  returned with the `bo_va` still in place.
- **NULL from `amdgpu_vm_bo_add()` handled.** It now returns `-ENOMEM`.
  Before, a NULL result went on into `amdgpu_evf_mgr_attach_fence()` and
  the open returned success with no `bo_va`.
- **Fence-attach failure unwound.** If `amdgpu_evf_mgr_attach_fence()`
  fails, `amdgpu_vm_bo_del()` now runs while both reservations are still
  held. Before, the code jumped to `out_unlock` with the new `bo_va`
  still linked.
- Record: each change turns a failure that left state behind into one
  that leaves nothing behind.

**2.3 Mechanism.**
- Record: error-path unwind, of type resource leak leading to use-after-
  free.
- The old code also had a refcount leak: if the `bo_va` already existed,
  the KFD failure left `++bo_va->ref_count` in place.

**2.4 Quality.**
- `amdgpu_vm_bo_del()` asserts that the VM root resv and the BO resv are
  held. Both are held at the new call site, inside the exec section
  before `drm_exec_fini()`.
- `amdgpu_amdkfd_bo_validate_and_fence()` reserves the BO itself
  (`amdgpu_gem_object_open` is the caller; the helper is at
  `amdgpu_amdkfd_gpuvm.c:454`). It was already called with no BO lock
  held, after `drm_exec_fini()`, and that is still true.
- Moving validation before the `bo_va` exists is safe.
  `amdgpu_vm_bo_base_init()` places a new non-always-valid base on the
  idle list, and a fresh `bo_va` has no mappings that could go stale.
- Record: high quality and low risk.

## Phase 3: Git history

**3.1 Blame.**
- KFD validate-after-add: 50661eb1a2c88, "drm/amdgpu: Auto-validate
  DMABuf imports in compute VMs" (v6.9-rc1).
- Eviction-fence attach-after-add: 2c192b06f1e6b, "drm/amdgpu: fix
  adding eviction fence" (v7.1-rc1).
- Exec-section structure: fd1fa48b935f2 (v7.0-rc1). Fence lifetime:
  3c44cbcec5eb3 (v7.3).
- Record: all four are in v7.3.6.

**3.2 Fixes: tag.**
- Record: none. The commits that introduced the two buggy paths are
  identified in 3.1.

**3.3 File history.**
- Later mainline commits to this file (1893e8261de74, 70ea88787150c,
  11f1080ba1bd3, 566ed98e48be7) are unrelated.
- e0a1404b34e00 fixes a different path in `amdgpu_amdkfd_gpuvm.c`.
- Record: standalone single patch with no prerequisites.

**3.4 Author.**
- Record: Xiang Liu, an AMD engineer with 91 commits under
  `drivers/gpu/drm/amd`, mostly RAS. Not the maintainer, but reviewed by
  the KFD maintainer and acked by the amdgpu maintainer.

**3.5 Dependencies.**
- Record: none. Every symbol the patch uses already exists here:
  `drm_gem_is_imported`, `dma_buf_is_dynamic`, `amdgpu_vm_bo_del`,
  `amdgpu_evf_mgr_attach_fence`.

## Phase 4: Mailing list

**4.1 Discussion.**
- `b4 dig` found a single v1, 2026-09-24:
  https://patch.msgid.link/20260924142129.745010-1-xiang.liu@amd.com
- The thread has 3 messages: the patch, Alex Deucher's Acked-by, and
  Felix Kuehling's Reviewed-by.
- Record: no objections, and no stable discussion.

**4.2 Reviewers.**
- Record: sent to amd-gfx. The amdgpu maintainer and the KFD maintainer
  both signed off.

**4.3 Bug report.**
- Record: none linked. The commit message's own analysis is the only
  report.

**4.4 Series.**
- Record: standalone, not part of a series.

**4.5 Stable list.**
- `lei` search finds only the drm 7.4-rc1 pull mentioning it.
- Record: no stable request and no rejection.

## Phase 5: Code semantics

**5.1 Functions.**
- Record: `amdgpu_gem_object_open` (the `.open` callback).

**5.2 Callers.**
- `drm_gem_handle_create()` from the GEM_CREATE and USERPTR ioctls and
  the GEM_OP path.
- PRIME import (fd to handle) and flink open.
- KFD dmabuf export (`amdgpu_amdkfd_gpuvm.c:1860`).
- Record: reachable from userspace ioctls with render-node access.

**5.3 Callees.**
- Record: `amdgpu_vm_bo_add()` returns NULL on allocation failure.
  `amdgpu_evf_mgr_attach_fence()` can fail through `ttm_bo_validate()`.
  `amdgpu_amdkfd_bo_validate_and_fence()` uses an interruptible
  `amdgpu_bo_reserve(bo, false)`, so a pending signal alone can make it
  fail with `-ERESTARTSYS`.

**5.4 Reachability.**
- The leaked base keeps `base->vm` pointing into `fpriv`.
- `amdgpu_vm_fini()` (`amdgpu_vm.c:2776`) never unlinks entries from
  `bo->vm_bo`.
- After the file closes, a still-live shared BO (an imported dmabuf
  whose exporter is alive) can be moved. `amdgpu_vm_bo_move()`
  (`amdgpu_vm.c:2341`) then does `spin_lock(&vm->stats_lock)` on the
  freed VM, and `amdgpu_vm_bo_invalidate()` writes into it.
- Record: reachable from userspace, through a failed handle creation
  followed by close.

**5.5 Similar patterns.**
- Record: not checked separately. This function was the only place the
  bug pattern was traced.

## Phase 6: Local tree

**6.1 Code present?**
- Record: yes. Lines 262–308 of `amdgpu_gem.c` hold exactly the pre-fix
  code.

**6.2 Apply.**
- Record: `git apply --check` succeeds, all three hunks at offset −1.

**6.3 Already fixed here?**
- Record: no. Nothing in this tree addresses it.

## Phase 7: Subsystem

**7.1 Subsystem.**
- Record: amdgpu DRM driver, IMPORTANT criticality (widely deployed
  GPUs).
- The KFD part affects ROCm compute users; the eviction-fence part
  affects user-queue users.

**7.2 Activity.**
- Record: very active. The buggy eviction-fence code is recent (v7.1 to
  v7.3).

## Phase 8: Impact and risk

**8.1 Who is affected.**
- Record: amdgpu users. Specifically, KFD compute VMs importing dynamic
  dma-bufs, and processes whose eviction fence is unsignaled (user
  queues).

**8.2 Trigger.**
- Record: any failure in open after the `bo_va` is added, such as a
  signal during the KFD reserve, validation `-ENOMEM`/`-ENOSPC`, or
  allocation failure.
- An unprivileged process with render-node access can trigger it.
- The exact trigger is timing- or pressure-dependent, but it is not
  theoretical.

**8.3 Severity.**
- Record: use-after-free of a freed `amdgpu_vm`, plus a memory leak.
  Severity HIGH.

**8.4 Risk/benefit.**
- Record: high benefit, low risk. The change is about 80 lines, mostly
  moved code, in one function, and only error paths change behavior.

## Phase 9: Synthesis

**9.1 Evidence.**
- For:
  - A real use-after-free, confirmed by reading the local code.
  - Both buggy orderings are present in v7.3.6.
  - Reviewed and acked by the KFD and amdgpu maintainers.
  - Self-contained and applies cleanly.
- Against:
  - No reporter or reproducer.
  - The diff looks large, but most of it is code motion.
- Unresolved: I did not compile-test it on this tree.

**9.2 Stable rules checklist.**
1. Obviously correct and tested: PASS. The logic is easy to verify, it
   was reviewed, and it has been in mainline since v7.4-rc1.
2. Fixes a real bug: PASS. The leaked `bo_va` leads to a use-after-free
   of a freed VM.
3. Important issue: PASS. A use-after-free reachable from userspace.
4. Small and contained: PASS. One function, mostly code motion.
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS. Clean apply with offset −1.

**9.3 Exception category.**
- Record: none applies. It is a plain bug fix.

**9.4 Decision.** YES. It fixes a use-after-free on error paths that
ordinary amdgpu ioctls can reach, and it applies cleanly with no
prerequisites.

## Verification
- [Phase 1] Read the full upstream commit message for a113d4d659f07.
  Tags: Reviewed-by Kuehling, Acked-by Deucher. No Fixes:, Reported-by:,
  Link: or Cc: stable.
- [Phase 2] Read the local `amdgpu_gem_object_open()`. It matches the
  pre-image: the NULL `bo_va` is unchecked, the attach-fence failure
  leaves the `bo_va` linked, and the KFD validate runs after the add.
- [Phase 2] Read `amdgpu_vm_bo_add()`, `amdgpu_vm_bo_del()`,
  `amdgpu_vm_bo_base_init()`, `amdgpu_evf_mgr_attach_fence()` and
  `amdgpu_amdkfd_bo_validate_and_fence()`. The new `bo_del` call has
  both resvs held, and the moved validate takes its own reservation.
- [Phase 3] git blame and describe:
  - 50661eb1a2c88 (v6.9-rc1), 2c192b06f1e6b (v7.1-rc1), fd1fa48b935f2
    (v7.0-rc1), 3c44cbcec5eb3 (v7.3); all in HEAD.
  - The fix is in v7.4-rc1.
- [Phase 3] Later mainline commits to the file are unrelated.
  e0a1404b34e00 is a separate file and fix.
- [Phase 3] `git log --author`: 91 amdgpu commits by the author, mostly
  RAS.
- [Phase 4] `b4 dig -a`: only v1, at the msgid above. The mbox has 3
  messages (patch, ack, R-b) and no concerns.
- [Phase 4] `lei` subject search: only the drm 7.4-rc1 pull, no stable
  thread.
- [Phase 5] `drm_gem_handle_create_tail()` (`drm_gem.c:513`) calls
  `->open` and on error unwinds through err_revoke without calling
  `->close`. Confirmed.
- [Phase 5] `amdgpu_vm_fini()` does not unlink `bo->vm_bo` entries.
  `amdgpu_vm_bo_move()` and `amdgpu_vm_bo_invalidate()` dereference
  `bo_base->vm`. Confirmed.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` is clean,
  all hunks at offset −1.
- UNVERIFIED: no compile test on this tree (the symbols it uses are all
  present). No runtime reproduction.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 80 ++++++++++++++-----------
 1 file changed, 45 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index 569ca4ed8e37e..cffc2bf81f2fc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -237,7 +237,7 @@ static int amdgpu_gem_object_open(struct drm_gem_object *obj,
 	struct amdgpu_bo_va *bo_va;
 	struct mm_struct *mm;
 	struct drm_exec exec;
-	int r;
+	int r = 0;
 
 	mm = amdgpu_ttm_tt_get_usermm(abo->tbo.ttm);
 	if (mm && mm != current->mm)
@@ -247,6 +247,42 @@ static int amdgpu_gem_object_open(struct drm_gem_object *obj,
 	    !amdgpu_vm_is_bo_always_valid(vm, abo))
 		return -EPERM;
 
+	/* Validate and add eviction fence to DMABuf imports with dynamic
+	 * attachment in compute VMs. Re-validation will be done by
+	 * amdgpu_vm_validate. Fences are on the reservation shared with the
+	 * export, which is currently required to be validated and fenced
+	 * already by amdgpu_amdkfd_gpuvm_restore_process_bos.
+	 *
+	 * This runs before the BO is added to the VM: drm_gem_handle_create_tail()
+	 * does not call the close() callback when open() fails, so nothing that
+	 * would need unwinding may exist yet.
+	 *
+	 * Nested locking below for the case that a GEM object is opened in
+	 * kfd_mem_export_dmabuf. Since the lock below is only taken for imports,
+	 * but not for export, this is a different lock class that cannot lead to
+	 * circular lock dependencies.
+	 */
+	if (vm->is_compute_context && vm->process_info &&
+	    drm_gem_is_imported(obj) &&
+	    dma_buf_is_dynamic(obj->import_attach->dmabuf)) {
+		mutex_lock_nested(&vm->process_info->lock, 1);
+		if (!WARN_ON(!vm->process_info->eviction_fence))
+			r = amdgpu_amdkfd_bo_validate_and_fence(abo,
+					AMDGPU_GEM_DOMAIN_GTT,
+					&vm->process_info->eviction_fence->base);
+		mutex_unlock(&vm->process_info->lock);
+		if (r) {
+			struct amdgpu_task_info *ti = amdgpu_vm_get_task_info_vm(vm);
+
+			dev_warn(adev->dev, "validate_and_fence failed: %d\n", r);
+			if (ti) {
+				dev_warn(adev->dev, "pid %d\n", ti->task.pid);
+				amdgpu_vm_put_task_info(ti);
+			}
+			return r;
+		}
+	}
+
 	drm_exec_init(&exec, DRM_EXEC_IGNORE_DUPLICATES, 0);
 	drm_exec_until_all_locked(&exec) {
 		r = drm_exec_prepare_obj(&exec, &abo->tbo.base, TTM_NUM_MOVE_FENCES + 1);
@@ -264,47 +300,21 @@ static int amdgpu_gem_object_open(struct drm_gem_object *obj,
 	bo_va = amdgpu_vm_bo_find(vm, abo);
 	if (!bo_va) {
 		bo_va = amdgpu_vm_bo_add(adev, vm, abo);
+		if (!bo_va) {
+			r = -ENOMEM;
+			goto out_unlock;
+		}
 		r = amdgpu_evf_mgr_attach_fence(&fpriv->evf_mgr, abo);
-		if (r)
+		if (r) {
+			amdgpu_vm_bo_del(adev, bo_va);
 			goto out_unlock;
+		}
 	} else {
 		++bo_va->ref_count;
 	}
 
 	drm_exec_fini(&exec);
-
-	/* Validate and add eviction fence to DMABuf imports with dynamic
-	 * attachment in compute VMs. Re-validation will be done by
-	 * amdgpu_vm_validate. Fences are on the reservation shared with the
-	 * export, which is currently required to be validated and fenced
-	 * already by amdgpu_amdkfd_gpuvm_restore_process_bos.
-	 *
-	 * Nested locking below for the case that a GEM object is opened in
-	 * kfd_mem_export_dmabuf. Since the lock below is only taken for imports,
-	 * but not for export, this is a different lock class that cannot lead to
-	 * circular lock dependencies.
-	 */
-	if (!vm->is_compute_context || !vm->process_info)
-		return 0;
-	if (!drm_gem_is_imported(obj) ||
-	    !dma_buf_is_dynamic(obj->import_attach->dmabuf))
-		return 0;
-	mutex_lock_nested(&vm->process_info->lock, 1);
-	if (!WARN_ON(!vm->process_info->eviction_fence)) {
-		r = amdgpu_amdkfd_bo_validate_and_fence(abo, AMDGPU_GEM_DOMAIN_GTT,
-							&vm->process_info->eviction_fence->base);
-		if (r) {
-			struct amdgpu_task_info *ti = amdgpu_vm_get_task_info_vm(vm);
-
-			dev_warn(adev->dev, "validate_and_fence failed: %d\n", r);
-			if (ti) {
-				dev_warn(adev->dev, "pid %d\n", ti->task.pid);
-				amdgpu_vm_put_task_info(ti);
-			}
-		}
-	}
-	mutex_unlock(&vm->process_info->lock);
-	return r;
+	return 0;
 
 out_unlock:
 	drm_exec_fini(&exec);
-- 
2.53.0

