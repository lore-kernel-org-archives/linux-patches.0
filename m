Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873981;
	b=4sJSYzotCzNHBG9ue13idzdIcXSqq71EIekUFY4e/e06chZ+9mymetzTOS98r8sIDJC7
	 Ek+uUbtvS3JZo/1kAR3bZrimpCamb4sCu3H0DZ6h/XoLqcTBCOv2fqqofOq73cdz7Cs5C
	 opd64S+EJ7+yXWLCyi5VLrhp0lb3imrLIqb4UjP5KRmMLq8BweI2qTyVp7mgln9IBAW/r
	 TD9EWrJbRHzX+/SHaWyVzuZ56gkPQ5IdNU1CCHq/Dh2jeQfEjjkCpBFdrFtx7o14UDNxK
	 vfJq/LR7vR2uT49EQJiBeJM2xkg5EJtCsFJc9eGA9iXr4099+h8etpVyHrBXVdj8azg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Iy2BtRMlcnoTi7f/MqkXW+DyvIcaZcEzzGYKjHaE/9A=;
	b=Flh8Y8Q+e1OLnEOBI16k/J3RnUru7h21AAcGurS9wDO58b7vhOVAEyJdQXaVLyLF+a4t
	 Ce1aysPzdyZQG5o/njjpt5YN/KSmYs8xN6Xrh111fcoWaRlVWq19FXFChUmGruJHdP7Pj
	 WQjFkQ3I5GohWI/o1oZiyTtMyrFwLLBfIBz9i/EYG9XlbL6sEASoHVK5Zif8gw3pUnxR6
	 A1aDna6MS2nB9fAadWqpWMCkPI/Uifm5DXsPn60rZ7ySbmEATrqHI2UAzdd5C8JyqdSoM
	 MfZyeXYIObX+gRG9M1BYwGFp/EzmJ/QdUUfrkzJf8kziQO3jENWqINjKlCqGw+HSuIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJdfCYv9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3431E60D31DE;
	Mon, 21 Dec 2026 17:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJdfCYv9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B33E1F000E7;
	Mon, 21 Dec 2026 17:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873981;
	bh=Iy2BtRMlcnoTi7f/MqkXW+DyvIcaZcEzzGYKjHaE/9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UJdfCYv9azvRhqyRs07CHTn1zKw6tuCFzCD9Gx50R74W2JUjPTVb2iBlyVlKZP/s0
	 ZIGdjuZISWgkIkMTvBSlC9TO/w6VlANDCkjvB5AflgEuNl/8Xs5MbiAwCBasfR4d6b
	 nTkkAnLGElraAHb6CQt6ZQ7stGnQQ6F5A4VKN3vggr536CGyQkycLko1ZmA37zi5j0
	 C5nt0ItcmZBChQSPuwuYVamcGYLARvfJT+Fz/1+4aEl+WYC724QdGmqAjLyA4DhcI5
	 dBMjXU4pBPOoGFGBjXnf2dKKuacSG2aOJHsCh02uJWlXFpvo8MyyTtX8tG4r0YY9nD
	 ppThzUcL+nA6A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alex Sierra <alex.sierra@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Felix.Kuehling@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdkfd: Use dedicated kernel memory for compute MQDs on GFX12.1
Date: Mon, 21 Dec 2026 11:55:32 -0500
Message-ID: <20261221171316.1184659-417-sashal@kernel.org>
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

From: Alex Sierra <alex.sierra@amd.com>

[ Upstream commit b4e7f41c4b9f6b3f59933d58a8bfd1d74384786c ]

To avoid allocation failures in high-density queue scenarios, move user
mode compute MQD allocations for GFX12.1 from GTT sub-allocator to
dedicated kernel memory via amdgpu_amdkfd_alloc_kernel_mem.
This ensures that compute queue creation is not bottlenecked by the
fixed size of the sub-allocator pool.

Signed-off-by: Alex Sierra <alex.sierra@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The GFX12.1 compute MQD path in v7.3.6 fails queue creation once the
fixed GTT sub-allocator is exhausted. This commit switches those
allocations to dedicated kernel BOs, and the existing free path already
handles that.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amdkfd] [Use] Move GFX12.1 user-mode compute
MQDs off the GTT sub-allocator onto dedicated kernel memory.

**Step 1.2:** Record: Tags present: `Signed-off-by: Alex Sierra
<alex.sierra@amd.com>`, `Reviewed-by: Felix Kuehling
<felix.kuehling@amd.com>` (KFD maintainer), `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>` (amdgpu maintainer). No `Fixes:`,
`Reported-by:`, `Tested-by:`, `Link:`, or `Cc: stable`. Absence of those
tags is expected for this review and is not a negative signal.

**Step 1.3:** Record: Bug: compute queue creation fails when the fixed-
size GTT sub-allocator runs out. Symptom: allocation failure in high-
density queue scenarios, so queue creation is capped by the pool instead
of the driver’s queue limit. No version range, stack trace, or
reproducer in the message. Root cause given by the author: user-mode
compute MQDs for GFX12.1 are taken from that fixed pool.

**Step 1.4:** Record: This is a functional fix written as a capacity
change. “Use” is not the word “fix”, but the body describes allocation
failures, which is a real error return, not a speedup.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file,
`drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c`. About +21/−2 in
`allocate_mqd()` only. Single-function, single-file change.

**Step 2.2:** Record: Before, every MQD (compute, DIQ, SDMA) came from
`kfd_gtt_sa_allocate()`. After, when `cwsr_enabled` is set and the queue
is `KFD_QUEUE_TYPE_COMPUTE`, the driver allocates a zeroed `kfd_mem_obj`
and a GTT kernel BO via `amdgpu_amdkfd_alloc_kernel_mem(..., false)`.
Any other queue, and compute queues with CWSR off, still use the sub-
allocator. Failure of either allocator returns NULL and frees the
wrapper object if one was allocated. `init_mqd()` is not changed.

**Step 2.3:** Record: Resource-limit / allocation-path bug. GFX12.1
compute MQDs are far larger than the 768-byte slot the pool was sized
for, so the pool runs out while the driver still claims it can create
more queues. The fix uses the same GTT domain and the existing “`mem`
set means kernel BO” convention. It is not a lock, refcount, UAF, or
bounds change.

**Step 2.4:** Record: The change matches the GFX9 CWSR pattern already
in `kfd_mqd_manager_v9.c`, except it passes `false` so
`AMDGPU_GEM_CREATE_CP_MQD_GFX9` is not set. `kfd_free_mqd_cp()` already
frees `mqd_mem_obj->mem` with `amdgpu_amdkfd_free_kernel_mem()` and
otherwise calls `kfd_gtt_sa_free()`. Error paths free the wrapper.
Regression risk is low: each compute queue becomes its own pinned GTT BO
instead of a slice of the preallocated pool, so memory use grows with
queue count, and queue creation still returns NULL on allocation
failure. No new userspace ABI.

## Phase 3: Git history

**Step 3.1:** Record: `allocate_mqd()` has used the GTT sub-allocator
since the file was added in `01bbc4a4b9478` (“drm/amdkfd: Add MQD
manager for GFX 12.1.0”, author date 2025-02-26, committed 2025-12-08).
That original code already requested `2 * PAGE_SIZE` per compute MQD,
times `NUM_XCC`. `2bddc36c12191` (2026-01-29) replaced that with
`AMDGPU_MQD_SIZE_ALIGN()`, which is still two GPU pages for this struct.
Both commits are ancestors of HEAD.

**Step 3.2:** Record: No `Fixes:` tag. Not applicable.

**Step 3.3:** Record: Recent history of this file is GFX12.1 MQD
correctness work (restore callbacks, EOP size, CU mask, MQD size
alignment). None of those commits switch the allocator. The mailed patch
was numbered 08/15 in an August 2026 GFX12.1 series, but the diff does
not depend on the neighboring firmware, clockgating, or GC-info patches.
Standalone.

**Step 3.4:** Record: Author Alex Sierra; review by Felix Kuehling;
maintained through Alex Deucher. `git log --author` over the whole tree
was not run (it would walk history without a useful path bound beyond
what the file log already shows). The maintainer sign-offs are in the
commit message and were confirmed on the mailing list.

**Step 3.5:** Record: `amdgpu_amdkfd_alloc_kernel_mem()` /
`amdgpu_amdkfd_free_kernel_mem()` and `kfd_free_mqd_cp()` are already in
this tree, with the same signature the patch calls (`bool` last
argument). `kzalloc()` is still valid; this tree also has
`kzalloc_obj()`, which the patch does not need. No prerequisite commit
is missing.

## Phase 4: Mailing list

**Step 4.1:** Record: lore.kernel.org and git.kernel.org are behind
Anubis and could not be fetched. `b4 dig` was not usable because this
commit is not in the checkout, so there is no local SHA. The original
posting was found on mail-archive: [PATCH 08/15] on amd-gfx, 21 Aug
2026, sent by Alex Deucher, From Alex Sierra, https://www.mail-
archive.com/amd-gfx@lists.freedesktop.org/msg149454.html. The diff
matches the candidate. No replies on that message. No NAK, no stable
nomination, no revision trail beyond this posting. The same subject
appears in the “drm-next-7.4” pull (10–15 Sep 2026), which is after this
tree (v7.3.6).

**Step 4.2:** Record: `b4 dig -w` could not be run without a local
commit. The posted headers show the KFD maintainer had already reviewed
it before it was sent to amd-gfx.

**Step 4.3:** Record: No bugzilla, syzbot, or `Reported-by` link. The
failure mode is described only in the commit text.

**Step 4.4:** Record: The other patches in 01/15–15/15 are separate
GFX12.1 bring-up (firmware, clockgating, GC info, KIQ unmap). This hunk
does not touch those areas.

**Step 4.5:** Record: No stable-list discussion was found. lore/stable
could not be fetched (Anubis). Mail-archive search did not show a stable
nomination.

## Phase 5: Code semantics

**Step 5.1:** Record: Only `allocate_mqd()` in `kfd_mqd_manager_v12_1.c`
is modified. It is installed as `mqd->allocate_mqd` for CP, DIQ, and
SDMA. The new branch runs only for compute queues with CWSR on, so DIQ
and SDMA stay on the sub-allocator.

**Step 5.2:** Record: Callers of `allocate_mqd`:
- `create_queue_nocpsch()` drops `dqm` lock, then calls it
  (`kfd_device_queue_manager.c`).
- `create_queue_cpsch()` calls it before taking `dqm` lock. That is the
  HWS path (`dqm->ops.create_queue = create_queue_cpsch`).
- `kfd_kernel_queue_init()` calls the manager’s `allocate_mqd`. HIQ uses
  `allocate_hiq_mqd`, not this function. A kernel queue only hits the
  new branch if its type is compute and CWSR is on.

Both user-queue callers already expect a sleeping allocator
(`kfd_gtt_sa_allocate()` takes a mutex).
`amdgpu_amdkfd_alloc_kernel_mem()` sleeps (BO create, pin, kmap) and is
called outside the dqm lock.

**Step 5.3:** Record: New callees are `kzalloc()`,
`amdgpu_amdkfd_alloc_kernel_mem()` (GTT, `mqd_gfx9 == false`), and
`kfree()` on failure. The old callee `kfd_gtt_sa_allocate()` remains for
the other branch.

**Step 5.4:** Record: Userspace path is `kfd_ioctl_create_queue()` →
`pqm_create_queue()` → `dev->dqm->ops.create_queue()` →
`allocate_mqd()`. A process that can open the KFD device and create
compute queues can hit this. CWSR is on by default (`cwsr_enable = 1`,
and `kfd_cwsr_init()` sets `kfd->cwsr_enabled` for this GPU).

**Step 5.5:** Record: GFX9 already allocates CWSR compute MQDs with
`amdgpu_amdkfd_alloc_kernel_mem()` for a hardware-layout reason.
GFX10/11/12 still use the sub-allocator. GFX12.1 is the one that
multiplies a 2-page MQD by `NUM_XCC` while the pool is still sized at
768 bytes per queue. `get_xcc_mqd()` only builds a temporary per-XCC
view; the queue keeps the original object, whose `mem` pointer is what
`kfd_free_mqd_cp()` uses.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`. The file and the buggy
`allocate_mqd()` are present. The candidate commit is not in this tree
(`git log --grep` on `drivers/gpu/drm/amd/amdkfd/` found no match). The
bug has been here since GFX12.1 MQD support was added.

**Step 6.2:** Record: The pre-change function body matches the patch
context (`AMDGPU_MQD_SIZE_ALIGN`, `NUM_XCC` multiply, then
`kfd_gtt_sa_allocate()`). Expected to apply with at most a line-offset
adjustment. `kzalloc()` does not need to be rewritten for correctness.

**Step 6.3:** Record: No other commit in this file replaces the sub-
allocator for compute MQDs. No earlier version of this fix is present.

Verified size mismatch in this tree:
- Pool MQD budget is `max_num_of_queues_per_device * mqd_size_aligned`.
  Default queue cap is 4096
  (`KFD_MAX_NUM_OF_QUEUES_PER_DEVICE_DEFAULT`). `MQD_SIZE_ALIGNED` is
  768. That is 3,145,728 bytes for MQDs. Extra bytes are added for
  runlist packets, HIQ/DIQ, and 512KB, and those consumers share the
  same bitmap.
- `struct v12_1_compute_mqd` ends at dword offset 1023, so it is 4096
  bytes. `AMDGPU_MQD_SIZE_ALIGN(x)` is `AMDGPU_GPU_PAGE_ALIGN((x) + 32)`
  with a 4096-byte GPU page, so one compute MQD is 8192 bytes when
  `NUM_XCC` is 1, and larger when discovery reports more XCCs.
- 8192 bytes times the per-process cap of 1024 queues is 8,388,608
  bytes, which is already larger than the 3,145,728-byte MQD budget.
  About 384 one-XCC compute MQDs consume that budget. Past that, further
  MQDs steal the runlist reserve and then `kfd_gtt_sa_allocate()`
  returns `-ENOMEM`, which queue creation turns into a failed ioctl.

## Phase 7: Subsystem

**Step 7.1:** Record: AMD KFD (compute queue driver under DRM).
Important for users of GFX12.1 compute, not core kernel.

**Step 7.2:** Record: The file is actively maintained inside this
release (MQD size, EOP, restore, CU mask). The allocator bug is original
to the GFX12.1 manager, not a regression from last week.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and hardware-specific. Only
GFX12.1 KFD compute queues with CWSR enabled, which is the default.

**Step 8.2:** Record: Trigger is creating on the order of a few hundred
compute queues (fewer if `NUM_XCC` > 1). That is a normal ROCm/KFD
workload, not an error-injection path. Reachable from the create-queue
ioctl by anyone who can use `/dev/kfd`. Not a timing race.

**Step 8.3:** Record: Failure mode is `-ENOMEM` from queue creation. The
machine does not oops, deadlock, or corrupt data. Severity HIGH for
affected compute jobs (they cannot use the queue count the driver
advertises), not CRITICAL in the crash/corruption sense.

**Step 8.4:** Record: Benefit is high for GFX12.1 compute users on this
stable tree: queue creation is no longer capped by a pool that was sized
for 768-byte MQDs. Risk is low: one function, same GTT domain, free path
already present, same failure return if the BO allocation itself fails.
Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: real ioctl failure below the documented queue limit;
code is in v7.3.6; fix is small; free path and allocator API already
match; reviewed by the KFD maintainer; same pattern already used for
GFX9. Against: not a crash, leak, or security bug; no external bug
report; per-queue BOs use more memory than pool slices; it was posted
inside a 15-patch GFX12.1 series. That series context does not create a
dependency. Unresolved: exact XCC count of shipping GFX12.1 SKUs (the
bug exists at 1 XCC; more XCCs make it worse). lore review comments
beyond the mail-archive copy could not be read.

**Step 9.2:**
1. Obviously correct and tested? PASS. Straight if/else, maintainer
   review, free path already distinguishes kernel BOs. No separate
   `Tested-by`.
2. Fixes a real bug that affects users? PASS. Compute queue creation
   returns failure once the undersized pool is full.
3. Important issue? PASS as a serious functional failure of the compute
   driver. It is not a panic, corruption, or deadlock.
4. Small and contained? PASS. One function, about 23 lines.
5. No new features or APIs? PASS. Allocation strategy only. The ioctl is
   unchanged.
6. Can apply to this tree? PASS. The buggy function and the helpers it
   calls are in v7.3.6.

**Step 9.3:** Record: Not a device ID, quirk, DT, build, or
documentation exception.

**Step 9.4:** Backport it to this tree. GFX12.1 support and the
undersized sub-allocator are both in v7.3.6. Dedicated kernel BOs are
what let compute queue creation reach the limit the driver already
exposes, and the cleanup path for those BOs is already in the tree.

Verification:
- [Phase 1] Parsed subject and body from the candidate message. Tags:
  Alex Sierra SOB, Felix Kuehling Reviewed-by, Alex Deucher SOB. No
  Fixes, Reported-by, Link, or Cc stable.
- [Phase 2] Diff is only `allocate_mqd()` in `kfd_mqd_manager_v12_1.c`:
  CWSR compute queues call `amdgpu_amdkfd_alloc_kernel_mem()`; other
  queues stay on `kfd_gtt_sa_allocate()`.
- [Phase 2] `kfd_free_mqd_cp()` (`kfd_mqd_manager.c`) frees
  `mqd_mem_obj->mem` via `amdgpu_amdkfd_free_kernel_mem()` and otherwise
  uses `kfd_gtt_sa_free()`.
- [Phase 2] `amdgpu_amdkfd_alloc_kernel_mem()` signature matches the
  call, including the trailing `bool`; `false` skips
  `AMDGPU_GEM_CREATE_CP_MQD_GFX9`.
- [Phase 3] `git blame` on `allocate_mqd()`: sub-allocator path from
  `01bbc4a4b9478`; size math from `2bddc36c12191`. Both are ancestors of
  HEAD.
- [Phase 3] `git show 2bddc36c12191`: previous size was `MQD_SIZE` (`2 *
  PAGE_SIZE`) times `NUM_XCC`, so the oversized request predates the
  align change.
- [Phase 3] `git log --grep='dedicated kernel memory'` on
  `drivers/gpu/drm/amd/amdkfd/` returned nothing. The fix is not in this
  tree.
- [Phase 4] lore and git.kernel.org returned Anubis challenge pages. `b4
  dig` not run: no local SHA.
- [Phase 4] mail-archive msg149454: patch 08/15, 21 Aug 2026, same diff,
  Reviewed-by Felix Kuehling, no thread replies. Also listed in the drm-
  next-7.4 pull.
- [Phase 5] Callers: `create_queue_nocpsch`, `create_queue_cpsch`,
  `kfd_kernel_queue_init`. Ioctl path: `kfd_ioctl_create_queue` →
  `pqm_create_queue` → `dqm->ops.create_queue`.
- [Phase 5] CWSR default: `cwsr_enable = 1` in `amdgpu_drv.c`;
  `kfd_cwsr_init()` sets `cwsr_enabled` for GC 12.1.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. Current
  `allocate_mqd()` still calls `kfd_gtt_sa_allocate()` only.
- [Phase 6] Pool budget: 4096 * 768 = 3,145,728 (`kfd_device.c`,
  `MQD_SIZE_ALIGNED`, `KFD_MAX_NUM_OF_QUEUES_PER_DEVICE_DEFAULT`). MQD
  object is 8192 bytes after `AMDGPU_MQD_SIZE_ALIGN` (`v12_structs.h`
  offset 1023, `amdgpu_mes.h`, `amdgpu_gart.h`).
- [Phase 8] Failure is `-ENOMEM` from `kfd_gtt_sa_allocate()` when the
  bitmap is exhausted, propagated as a failed create-queue ioctl. No
  oops path in this change.
- UNVERIFIED: Shipping GFX12.1 XCC count. UNVERIFIED: any lore replies
  that mail-archive did not index. UNVERIFIED: a named user report
  beyond the commit text.

**YES**

 .../drm/amd/amdkfd/kfd_mqd_manager_v12_1.c    | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
index 864d9963d31c1..b1fd988cbcfc9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
@@ -143,12 +143,31 @@ static struct kfd_mem_obj *allocate_mqd(struct mqd_manager *mm,
 	u32 mqd_size = AMDGPU_MQD_SIZE_ALIGN(mm->mqd_size);
 	struct kfd_node *node = mm->dev;
 	struct kfd_mem_obj *mqd_mem_obj;
+	int retval;
 
 	if (q->type == KFD_QUEUE_TYPE_COMPUTE)
 		mqd_size *= NUM_XCC(node->xcc_mask);
 
-	if (kfd_gtt_sa_allocate(node, mqd_size, &mqd_mem_obj))
-		return NULL;
+	if (node->kfd->cwsr_enabled && (q->type == KFD_QUEUE_TYPE_COMPUTE)) {
+		mqd_mem_obj = kzalloc(sizeof(struct kfd_mem_obj), GFP_KERNEL);
+		if (!mqd_mem_obj)
+			return NULL;
+		retval = amdgpu_amdkfd_alloc_kernel_mem(node->adev,
+			mqd_size,
+			AMDGPU_GEM_DOMAIN_GTT,
+			&(mqd_mem_obj->mem),
+			&(mqd_mem_obj->gpu_addr),
+			(void *)&(mqd_mem_obj->cpu_ptr), false);
+
+		if (retval) {
+			kfree(mqd_mem_obj);
+			return NULL;
+		}
+	} else {
+		retval = kfd_gtt_sa_allocate(node, mqd_size, &mqd_mem_obj);
+		if (retval)
+			return NULL;
+	}
 
 	return mqd_mem_obj;
 }
-- 
2.53.0

