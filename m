Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873731;
	b=nz7bmROzUqteo8G2rBCTYW/2S8FkTWruPiQ7gkzVClC23YCVvagAVEm7p8wDGQidzpHx
	 UraRaRZQc6j/zHufET9FsFah3UpJx7TkPFP0oTj2gegZcXVHfzzvHNgnEVvw2h/nJFskX
	 Sw2ShhU6Ifz169ORqZ2K3iLY0I2KMl3UAyfYKCvqfkMN9BcaXHdOw+Ss50w94fB1Kw6jf
	 avpIhUuaLgRqP1SQRwAA/Yn3fhMACdP+GfA5T6xlEAAMN8Q39W/6wAM8i8ZsRpiFdbzM0
	 YzpHZalyvfzZu4Wb8MCDWLWDDuUsZsQqCz/poAmxty2VPKPqjEtJu7CqkM+DeHjJb2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GpIr426w27/HZ2KtsLx7ilzPFNlaaUEmXvYlCoUC+4Y=;
	b=3vwqD+ad2EgtwTSKuT8BDWlQ1q4K0c8yZeB8JvZlBvoaNGfdCRSiZvkU7h55SUdPKxSS
	 c9bf5vP2k70ZHz8L9Sr/o/Ka2lHuQhMOZ1UG/85oovybSfKysrnbiEzFNo0QutVtlqKLy
	 MP1zXTJ4boAoem/So6y6qqRIM5zKmuxjfBzy8iT+mQGzy2GPgR9s5ryCa7/OJQOPpE2oL
	 Reks4dJDhnleCZ6p8SATR2Csu+KC4ghcwREJfrYdwSyNVBQzrqw+4cXz3ZjkLK9jFUB8e
	 C366UGl8WJSE2JgfZXSoBuOc9PSP3NiiWiKTMyRYkSqI0wP7sV3iDFQKAAyJQiIVV4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WckUVmuC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279C660AE6DD;
	Mon, 21 Dec 2026 17:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WckUVmuC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE161F000E7;
	Mon, 21 Dec 2026 17:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873731;
	bh=GpIr426w27/HZ2KtsLx7ilzPFNlaaUEmXvYlCoUC+4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WckUVmuCaSHXUcf+6kdbunAKGWW7JzgY5O9B5HUpC/b8d2lFcZLs6I/zW1saYQaSF
	 TIU9RYO6P4UikIJaqH62cfFRsB+hpHKWiZOrFR/ZwJXst0Qjo3vPxqVCKa60WO+fWx
	 CeEaQG5EIOImaQ98LIVgXHYkNyCt05bRCF6BSe8K3q4LRJ9SK6XDlQzAAxHQKy3XzK
	 5aD1ZkIwMJKW/XMMnfh/d0WjoeZsEXwDZKuACnLJB/W8SHgPCsqa9b/AY3ztVUX/M8
	 me9/gru0TraqZZPQPrKaxd359aTT8srMxE2Hf/3mbTjY2sYmn3sx9cDZvvwvqogp5E
	 5YRfWDficAs9w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sunil Khatri <sunil.khatri@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	Felix.Kuehling@amd.com,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: make amdgpu_vm_bo_lookup_mapping() take a raw address
Date: Mon, 21 Dec 2026 11:53:26 -0500
Message-ID: <20261221171316.1184659-291-sashal@kernel.org>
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

From: Sunil Khatri <sunil.khatri@amd.com>

[ Upstream commit 770fe0ab82f67d1ce9ae050f94082b3f43c6bdd8 ]

amdgpu_vm_bo_lookup_mapping() expected callers to pre-shift the
address to a page frame number before calling in, unlike its sibling
functions amdgpu_vm_bo_map() and amdgpu_vm_bo_replace_map(), which
accept a raw address and shift internally. This inconsistency meant
every caller had to duplicate the same shift to make it pfn and many
place the shift is not AMDGPU_GPU_PAGE_SHIFT but normal PAGE_SHIFT too.

Move the shift inside amdgpu_vm_bo_lookup_mapping() and update all
callers to stop pre-shifting, so the function's calling convention
matches its siblings.

Signed-off-by: Sunil Khatri <sunil.khatri@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is v7.3.6. This commit should be backported here: two
user-queue lookups shift a GPU virtual address by `PAGE_SHIFT` instead
of the 4K GPU page size, so user queues fail on 16K/64K page kernels,
and the patch applies cleanly.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [drm/amdgpu] [make]
`amdgpu_vm_bo_lookup_mapping()` take a raw byte address, matching
`amdgpu_vm_bo_map()` and `amdgpu_vm_bo_replace_map()`.

**Step 1.2.** Record: No `Fixes:`, `Reported-by:`, `Tested-by:`, `Cc:
stable`, or `Link:`. `Signed-off-by: Sunil Khatri
<sunil.khatri@amd.com>`. `Reviewed-by:` and `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. Upstream commit
`770fe0ab82f67d1ce9ae050f94082b3f43c6bdd8` (linux-next and mainline).
Sasha Levin's sign-off is absent from that commit.

**Step 1.3.** Record: Callers had to convert a byte address to a GPU
page number before lookup, while the map helpers do that internally.
Some callers shift by `PAGE_SHIFT` rather than `AMDGPU_GPU_PAGE_SHIFT`
(12). The message does not include a crash, version range, or
reproducer. Root cause as stated: inconsistent calling convention,
including the wrong shift at some sites.

**Step 1.4.** Record: Hidden bug fix, yes. The wording is an API
cleanup, but `PAGE_SHIFT` versus a fixed 4K GPU page is a real wrong-
index bug wherever `PAGE_SIZE != 4096`.

## Phase 2: Diff analysis

**Step 2.1.** Record: 8 files, +15/−21. Functions:
`amdgpu_cs_find_mapping`, `amdgpu_devcoredump_print_ibs`,
`amdgpu_userq_input_va_validate`, `amdgpu_userq_fence_read_wptr`,
`amdgpu_vm_bo_lookup_mapping`, `mes_userq_create_wptr_mapping`,
`vcn_v1_0_validate_bo`, `kfd_queue_buffer_get`.
`amdgpu_userq_buffer_va_mapped` is unchanged at the call. Scope: one
internal helper and every caller in this tree.

**Step 2.2.** Record:
- `amdgpu_vm.c`: lookup divides `addr` by `AMDGPU_GPU_PAGE_SIZE` (4096)
  before the interval-tree search.
- `amdgpu_cs.c`, coredump, VCN: drop a pre-divide by
  `AMDGPU_GPU_PAGE_SIZE`. Same key as before.
- `amdgpu_userq.c`: pass the masked byte address into lookup. `*va_out`
  changes from the GPU page number to that byte address. The only
  reader, `amdgpu_userq_buffer_va_mapped`, passes that value straight
  back into lookup, which now shifts, so the round trip stays the same.
- `kfd_queue.c`: lookup gets the byte address; the size check still uses
  `AMDGPU_GPU_PAGE_SHIFT`. Same comparison as before.
- `amdgpu_userq_fence.c` and `mes_userqueue.c`: stop shifting by
  `PAGE_SHIFT` and pass the byte address. This is the behavior change.

**Step 2.3.** Record: Logic bug. `mapping->start` is stored in 4K GPU
pages (`amdgpu_vm_bo_map()` does `saddr /= AMDGPU_GPU_PAGE_SIZE`).
`AMDGPU_GPU_PAGE_SHIFT` is 12 in `amdgpu_gart.h`. `addr >> PAGE_SHIFT`
equals that only when `PAGE_SHIFT == 12`. On `ARM64_64K_PAGES` /
`PPC_64K_PAGES` (`PAGE_SHIFT` 16) and 16K pages (`PAGE_SHIFT` 14), a
real GPU VA produces a different key. The interval tree then misses the
mapping or returns a different one.

**Step 2.4.** Record: The 4K-page paths are the same division moved
inside the helper. The two `PAGE_SHIFT` sites become correct. `*va_out`
stays consistent with its only consumer. Regression risk is low: every
caller in this tree is updated, and `git apply --check` of
`770fe0ab82f6` succeeds. No new API, ioctl, or module parameter.

## Phase 3: Git history

**Step 3.1.** Record: `amdgpu_vm_bo_lookup_mapping()` dates to
`aebc5e6f50f77` (Christian König, 2017) and still searches the tree with
the caller-supplied value. The bad fence shift is blamed to
`3aab50410653fe` (Sunil Khatri, 2026-05-08); the wptr address itself
comes from `a292fdecd72834` (2024-10-30). The MES wptr shift is blamed
to `1fc6c8ab45dbee` (2026-05-04), continuing `5fb2f7fc21a366` (Shashank
Sharma, 2024-04-22). Both bad sites are in this tree.

**Step 3.2.** Record: No `Fixes:` tag. Not applicable.

**Step 3.3.** Record: Submitted as `[PATCH v1 1/4]`. 2/4 only adjusts a
kernel-doc sentence. 3/4 is already here as `d6e16df7df4d2`
(`PAGE_SHIFT` to `AMDGPU_GPU_PAGE_SHIFT` in
`amdgpu_vm_bo_clear_mappings()`, cherry-picked with `Cc: stable`). 4/4
is already here as `90ce19bd11b28` (debugfs idle-BO list). This commit
does not depend on those. It is not in this tree (`git log --grep` on
the subject is empty).

**Step 3.4.** Record: Sunil Khatri is an active amdgpu/userq author.
Alex Deucher, the amdgpu maintainer, reviewed and committed it.
Christian König (VM maintainer) replied on the series: the `va_out` unit
change needed an explanation, and otherwise it looked good. No NAK.

**Step 3.5.** Record: No prerequisite commit. linux-next still has `addr
/= AMDGPU_GPU_PAGE_SIZE` inside the helper. `amdgpu_trap.c` is not in
v7.3.6, so the later out-of-tree L2-trap lookup patch does not apply
here.

## Phase 4: Mailing list

**Step 4.1.** Record: https://lore.kernel.org/amd-
gfx/20260827154849.1021013-1-sunil.khatri@amd.com/ (v1 1/4, 2026-08-27).
Several same-day standalone v1 posts, then this 4-patch series.
Christian König, 2026-08-28: https://lore.kernel.org/amd-
gfx/40134b08-2e8d-4020-9984-b6a9950135fc@amd.com/ — "What is va_out used
for? Cause that is now an address instead of a pfn. Apart from that it
looks good to me." No stable nomination, no NAK. The merged text matches
that v1 diff.

**Step 4.2.** Record: To Alex Deucher; Cc amd-gfx. Christian König
replied on the thread.

**Step 4.3.** Record: No bugzilla, syzbot, or `Reported-by`. The wrong
shift is visible in the code, not from a filed report.

**Step 4.4.** Record: Series context above. 3/4 and 4/4 are already in
v7.3.6. 1/4 stands alone. A November 2026 trap-handler patch discusses
lookup units, but `amdgpu_trap.c` is absent here and absent from current
linux-next.

**Step 4.5.** Record: No stable-list thread for this commit. The sibling
`PAGE_SHIFT` fix was given `Cc: stable` when it was cherry-picked into
this tree. That is a separate commit.

## Phase 5: Call chain

**Step 5.1.** Record: Functions listed in step 2.1.

**Step 5.2.** Record:
- `amdgpu_userq_fence_read_wptr` is called from
  `amdgpu_userq_signal_ioctl` (userspace user-queue signal ioctl).
- `mes_userq_create_wptr_mapping` runs from MES user-queue creation
  (`mes_userqueue.c` around the `wptr_gpu_addr` setup).
- `kfd_queue_buffer_get` is used for KFD ring, rptr, wptr, EOP, and
  context-save buffers. Its shift was already `AMDGPU_GPU_PAGE_SHIFT`,
  so behavior there does not change.
- `amdgpu_cs_find_mapping` and `vcn_v1_0_validate_bo` are command-
  submission paths. They already divided by `AMDGPU_GPU_PAGE_SIZE`.

**Step 5.3.** Record: Lookup calls `amdgpu_vm_it_iter_first(&vm->va,
addr, addr)`. Map insertion stores `mapping->start` after dividing by
`AMDGPU_GPU_PAGE_SIZE`. The fence path then does `offset = addr -
(mapping->start << AMDGPU_GPU_PAGE_SHIFT)` and indexes the kmap with no
size check.

**Step 5.4.** Record: Reachable from the user-queue signal ioctl and
from user-queue creation, for a process that can open the render node.
On 4K pages the key does not change. On 16K/64K pages every non-trivial
GPU VA gets the wrong key, so the lookup misses (`-EINVAL`) or hits
another mapping.

**Step 5.5.** Record: The same class of bug in
`amdgpu_vm_bo_clear_mappings()` is already fixed in this tree by
`d6e16df7df4d2`. These two lookup sites are the remaining `PAGE_SHIFT`
conversions into `amdgpu_vm_bo_lookup_mapping()`.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). The helper and both `PAGE_SHIFT` callers
are present. The bug was introduced with user-queue wptr lookup (2024,
refreshed May 2026), which is in this tree.

**Step 6.2.** Record: `git apply --check` of the upstream patch
succeeds. Clean apply.

**Step 6.3.** Record: No earlier version of this calling-convention
change. The separate clear-mappings `PAGE_SHIFT` fix is present and does
not touch these callers.

## Phase 7: Subsystem

**Step 7.1.** Record: `drivers/gpu/drm/amd/amdgpu` and `amdkfd`.
Criticality: IMPORTANT (AMD GPU driver; user queues are the GFX11+
submit path). Not core mm/vfs, and not a one-off staging driver.

**Step 7.2.** Record: The userq and VM files are under active fixes
through 2026 (hang detection, wptr offset, eviction fences, the
`PAGE_SHIFT` fix already backported).

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and config-specific. amdgpu has no
`PAGE_SIZE` restriction (`depends on DRM && PCI`). `ARM64_64K_PAGES` and
`PPC_64K_PAGES` exist in this tree. x86 4K users see no behavior change.

**Step 8.2.** Record: Trigger is user-queue create or the user-queue
signal ioctl while `PAGE_SHIFT != 12`. Deterministic for any real GPU
VA, because `addr >> 16` (or `>> 14`) is not `addr >> 12` once the
address is at least one GPU page. A local user who can use the DRM node
can hit it. On 4K kernels it cannot trigger.

**Step 8.3.** Record: Missed lookup returns `-EINVAL`, so user queues do
not signal or do not get a wptr mapping. If another mapping covers the
wrong page number, `amdgpu_userq_fence_read_wptr` kmaps that BO and
indexes it with an offset computed from the real byte VA. There is no
bounds check on that index. Severity HIGH on 16K/64K kernels (broken
user queues, and a possible out-of-bounds kernel read on the signal
ioctl). Severity none on 4K.

**Step 8.4.** Record: Benefit is high for non-4K amdgpu kernels and zero
for the common 4K case, which stays equivalent. Risk is low: 15 lines,
maintainer review, clean apply, every local caller updated.

## Phase 9: Synthesis

**Step 9.1.** For: wrong page index on a userspace ioctl and on queue
create; sibling `PAGE_SHIFT` fix already accepted into this tree; Alex
Deucher reviewed it; Christian König had no objection beyond the
`va_out` question, which the only consumer answers; patch applies with
`git apply --check`. Against: no user report; 4K users are unaffected;
most of the diff is a calling-convention move. Unresolved: no filed
reproducer for the 64K failure. The wrong key follows from the code that
is in this tree.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. Mechanical, maintainer-reviewed,
   applies cleanly. No separate `Tested-by`.
2. Fixes a real bug that affects users? PASS. User-queue lookup uses CPU
   page size where the VM tree is indexed by 4K GPU pages.
3. Important? PASS. Deterministic ioctl failure on supported 16K/64K
   configs, with a possible out-of-bounds read if the wrong mapping is
   found.
4. Small and contained? PASS. +15/−21, under the 100-line limit.
5. No new features or APIs? PASS. Internal helper only.
6. Applies to this tree? PASS. `git apply --check` succeeded.

**Step 9.3.** Record: Not a device ID, quirk, DT, build, or
documentation exception. It qualifies as a bug fix.

**Step 9.4.** Backport it to v7.3.6. The 4K paths keep the same GPU page
index. The 16K/64K user-queue paths stop searching the VM with the wrong
index.

Verification:
- [Phase 1] Upstream patch header matches the message under review,
  including Alex Deucher's Reviewed-by. No `Fixes:` or `Reported-by`.
- [Phase 2] Diffstat +15/−21 across the eight files. Local
  `AMDGPU_GPU_PAGE_SHIFT` is 12. `amdgpu_vm_bo_map()` stores `saddr /=
  AMDGPU_GPU_PAGE_SIZE`. Fence and MES callers use `>> PAGE_SHIFT`.
  Other callers already use `AMDGPU_GPU_PAGE_SIZE` or
  `AMDGPU_GPU_PAGE_SHIFT`.
- [Phase 2] `*va_out` is consumed only by
  `amdgpu_userq_buffer_va_mapped()`, which passes it back to lookup.
- [Phase 2] Fence path computes `offset = addr - (mapping->start <<
  AMDGPU_GPU_PAGE_SHIFT)` and indexes the kmap with no size check.
- [Phase 3] `git describe HEAD` = `v7.3.6`. Blame: lookup from 2017; bad
  shifts from the 2024–2026 userq commits named above. Subject is not in
  this tree's history.
- [Phase 3] `d6e16df7df4d2` and `90ce19bd11b28` are the other series
  patches and are already in this tree.
- [Phase 4] Lore thread `20260827154849.1021013-1-sunil.khatri@amd.com`;
  Christian König's reply asks about `va_out` and says the rest looks
  good. No NAK and no stable nomination.
- [Phase 5] `amdgpu_userq_signal_ioctl` calls
  `amdgpu_userq_fence_read_wptr`. KFD queue setup calls
  `kfd_queue_buffer_get` with an already-correct GPU page shift.
- [Phase 6] `git apply --check` of
  `770fe0ab82f67d1ce9ae050f94082b3f43c6bdd8` printed `APPLY_CHECK_OK`.
  `amdgpu_trap.c` is not in this tree.
- [Phase 6] linux-next `amdgpu_vm.c` still contains `addr /=
  AMDGPU_GPU_PAGE_SIZE` in the helper.
- [Phase 8] `ARM64_64K_PAGES` and `PPC_64K_PAGES` are present. amdgpu
  Kconfig does not force 4K pages.
- UNVERIFIED: No user report or syzbot crash was found for the 64K
  failure. The wrong lookup key and the `-EINVAL` / wrong-mapping
  outcomes are from reading this tree, not from a reproduced run.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c           |  2 --
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c |  8 +++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c        |  9 +++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c  |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           |  1 +
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c       |  2 +-
 drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c            |  2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c           | 10 +++++-----
 8 files changed, 15 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index a03a15cfca961..3670a9ba5b1d4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -1824,8 +1824,6 @@ int amdgpu_cs_find_mapping(struct amdgpu_cs_parser *parser,
 	struct amdgpu_bo_va_mapping *mapping;
 	int i, r;
 
-	addr /= AMDGPU_GPU_PAGE_SIZE;
-
 	mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
 	if (!mapping || !mapping->bo_va || !mapping->bo_va->base.bo)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 7fd2a8bc7d087..30a8b4c5591dd 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -256,10 +256,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			goto unlock;
 
 		for (int i = 0; i < coredump->num_ibs; i++) {
-			u64 pfn = (coredump->ibs[i].gpu_addr &
-				   AMDGPU_GMC_HOLE_MASK) / AMDGPU_GPU_PAGE_SIZE;
+			u64 addr = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 
-			mapping = amdgpu_vm_bo_lookup_mapping(vm, pfn);
+			mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
 			if (!mapping)
 				continue;
 
@@ -280,8 +279,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			continue;
 
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
-		mapping = amdgpu_vm_bo_lookup_mapping(vm,
-						      va_start / AMDGPU_GPU_PAGE_SIZE);
+		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
 		if (!mapping)
 			goto output_ib_content;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 6f461608c1e29..d4f5eaf78f418 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -241,7 +241,6 @@ int amdgpu_userq_input_va_validate(struct amdgpu_device *adev,
 	struct amdgpu_vm *vm = queue->vm;
 	u64 start_addr;
 	u64 end_addr;
-	u64 start_page;
 
 	/* Caller must hold vm->root.bo reservation */
 	dma_resv_assert_held(queue->vm->root.bo->tbo.base.resv);
@@ -253,16 +252,14 @@ int amdgpu_userq_input_va_validate(struct amdgpu_device *adev,
 	if (check_add_overflow(start_addr, expected_size - 1, &end_addr))
 		return -EINVAL;
 
-	start_page = start_addr >> AMDGPU_GPU_PAGE_SHIFT;
-
-	va_map = amdgpu_vm_bo_lookup_mapping(vm, start_page);
+	va_map = amdgpu_vm_bo_lookup_mapping(vm, start_addr);
 	if (!va_map)
 		return -EINVAL;
 
-	/* Lookup guarantees start_page is mapped; ensure full span is covered. */
+	/* Lookup guarantees start_addr is mapped; ensure full span is covered. */
 	if ((end_addr >> AMDGPU_GPU_PAGE_SHIFT) <= va_map->last) {
 		va_map->bo_va->userq_va_mapped = true;
-		*va_out = start_page;
+		*va_out = start_addr;
 		return 0;
 	}
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
index d29581f84535e..d080b695fed6f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
@@ -383,7 +383,7 @@ static int amdgpu_userq_fence_read_wptr(struct amdgpu_device *adev,
 		if (unlikely(ret))
 			goto lock_error;
 
-		mapping = amdgpu_vm_bo_lookup_mapping(queue->vm, addr >> PAGE_SHIFT);
+		mapping = amdgpu_vm_bo_lookup_mapping(queue->vm, addr);
 		if (!mapping) {
 			ret = -EINVAL;
 			goto lock_error;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index ce3fe16d4224d..622038e8b593c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2189,6 +2189,7 @@ int amdgpu_vm_bo_clear_mappings(struct amdgpu_device *adev,
 struct amdgpu_bo_va_mapping *amdgpu_vm_bo_lookup_mapping(struct amdgpu_vm *vm,
 							 uint64_t addr)
 {
+	addr /= AMDGPU_GPU_PAGE_SIZE;
 	return amdgpu_vm_it_iter_first(&vm->va, addr, addr);
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
index 374819aaad584..2be6db7242877 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -53,7 +53,7 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *adev,
 		if (unlikely(ret))
 			goto fail_lock;
 
-		wptr_mapping = amdgpu_vm_bo_lookup_mapping(vm, wptr >> PAGE_SHIFT);
+		wptr_mapping = amdgpu_vm_bo_lookup_mapping(vm, wptr);
 		if (!wptr_mapping) {
 			ret = -EINVAL;
 			goto fail_lock;
diff --git a/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c b/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
index 70ad27daeb511..1fd8624f1f62a 100644
--- a/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
@@ -2072,7 +2072,7 @@ static int vcn_v1_0_validate_bo(struct amdgpu_cs_parser *parser,
 		return -EINVAL;
 	}
 
-	mapping = amdgpu_vm_bo_lookup_mapping(vm, addr/AMDGPU_GPU_PAGE_SIZE);
+	mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
 	if (!mapping || !mapping->bo_va || !mapping->bo_va->base.bo)
 		return -EINVAL;
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_queue.c b/drivers/gpu/drm/amd/amdkfd/kfd_queue.c
index b6fad8e1129a0..cd41b10e08731 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_queue.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_queue.c
@@ -197,18 +197,18 @@ int kfd_queue_buffer_get(struct amdgpu_vm *vm, void __user *addr, struct amdgpu_
 			 u64 expected_size)
 {
 	struct amdgpu_bo_va_mapping *mapping;
-	u64 user_addr;
+	u64 user_pfn;
 	u64 size;
 
-	user_addr = (u64)addr >> AMDGPU_GPU_PAGE_SHIFT;
 	size = expected_size >> AMDGPU_GPU_PAGE_SHIFT;
 
-	mapping = amdgpu_vm_bo_lookup_mapping(vm, user_addr);
+	mapping = amdgpu_vm_bo_lookup_mapping(vm, (u64)(uintptr_t)addr);
 	if (!mapping)
 		goto out_err;
 
-	if (user_addr != mapping->start ||
-	    (size != 0 && user_addr + size - 1 != mapping->last)) {
+	user_pfn = (u64)(uintptr_t)addr >> AMDGPU_GPU_PAGE_SHIFT;
+	if (user_pfn != mapping->start ||
+	    (size != 0 && user_pfn + size - 1 != mapping->last)) {
 		pr_debug("expected size 0x%llx not equal to mapping addr 0x%llx size 0x%llx\n",
 			expected_size, mapping->start << AMDGPU_GPU_PAGE_SHIFT,
 			(mapping->last - mapping->start + 1) << AMDGPU_GPU_PAGE_SHIFT);
-- 
2.53.0

