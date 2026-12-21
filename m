Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873929;
	b=KzzNb5soIxDgIJ1HmgN9jLzw753uJFdb+1drw4K8fho/fsLcvcn+v9wW8oBpTCSzb+3w
	 WSa759nrmfenvC8JDu9MjUCk1Gn9fJaHIzzoQwzupJN+04EFp7SiODgw5WP24Fy3WNGl7
	 WutUbPc1vzWyvYi+XrtE+VMR/ONcZEZ8yF2AcHTUhJJf0+AZ5sCJNlrzAc+EmVo9LI75l
	 xRUa20Qsj3PoCUcW4jHQBmCxJjohqNFR2Y49rwUCva+QGFxlGHjgv4paorRQU6QfhNgxv
	 MJNmIsGBsNqTHgvXUuo70wY6xi64gc6y3roS1hv/RZnHsTOh0q26fYPw2Mesuf7rntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=8zhRYxbKGGVMWGzXmmr+yGp0VLQS0LpQZbif+qi+87k=;
	b=UaZ/ZF5hmnYc4IY8pH2UqzmDYekSgAx0/1LA9PWAS/2jX6Mnch6U4QmRJISGNUiVnoll
	 A2AIlj7b6cwBUM7MXDX6Eqqq3Ub1u0VWwIkGLyBh/RRxwmtvd/oXwzKjVYxeZCpQDRuHK
	 UPqMYETUVR758P8HlVu66j1IVSlAGC7kwcVBJTvhq+lnrroa6am5cekC2gQjDZNvSKWw7
	 kFeGhjGVAT9l66/cK0rO6YDcOhY0kAEcJIM6obcOdP3p2/E3pWtsNLvr+IaGWSvcDAepk
	 HgTLuwIKv7O3FPu/9qQd94cyVKm6E5erz8Wds3zGSKxxgBiiSkYVTrl7D0utuoRwiGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaBMqvW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5F260CD570;
	Mon, 21 Dec 2026 17:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaBMqvW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C59C1F000E4;
	Mon, 21 Dec 2026 17:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873929;
	bh=8zhRYxbKGGVMWGzXmmr+yGp0VLQS0LpQZbif+qi+87k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TaBMqvW1adbArwpwoYZ9YYB0JoRY9L4+8IGEpbWzMR1mW/whJWRLf0aUoicyPn33u
	 Zz6ghbN8bGNHGRwpEBNQggd7kZO9tzx7zRiFcZ/vYClhLwME+Tp3gDbj4QS95pf/4u
	 Br/UEY2p397si8JHFQCw+1k8UUReBYdRBJ0fhGnoAeH0SqsDncCoK2yIFvfXmD36aY
	 eQjO7UhVlHYSoydMKvF4makOphQdIwWWtJjv0e746S8tysuSSk2cjMM0Ylc4D2INhU
	 iP67XFkUB0g6ry79d2B0JTIXqpNvPfeWYCWn0+lWpF5xu5GAgNj2kWfVebQBgjHKGe
	 a2hy0o8LZZVmw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu/ih7.0: Use IH_SW_RING_SIZE for soft IH ring instead of PAGE_SIZE
Date: Mon, 21 Dec 2026 11:55:09 -0500
Message-ID: <20261221171316.1184659-394-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Timur Kristóf <timur.kristof@gmail.com>

[ Upstream commit 58d70e8bac526bf6367cd92961174d08f97c7d4f ]

When there are a lot of retry faults happening, the soft IH ring
can fill up really quickly and possibly overflow. PAGE_SIZE was
too small, use IH_SW_RING_SIZE to match what other GPU generations
are doing.

Signed-off-by: Timur Kristóf <timur.kristof@gmail.com>
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The soft interrupt ring for IH 7.0 is still capped at `PAGE_SIZE` in
this 7.3.6 tree. That drops recoverable GPU page faults once the ring
fills, and the fix is a four-line size change that applies cleanly here.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [drm/amdgpu/ih7.0] [use] [size the IH 7.0 software
interrupt ring with `IH_SW_RING_SIZE` instead of `PAGE_SIZE`]. The verb
is not “fix”, but the body describes an overflow.

**Step 1.2.** Tags on `58d70e8bac526`:
- Signed-off-by: Timur Kristóf <timur.kristof@gmail.com>
- Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
- Reviewed-by: Christian König <christian.koenig@amd.com> (amdgpu
  maintainer)
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com> (amdgpu
  maintainer)
- No `Fixes:`, no `Reported-by:`, no `Cc: stable`, no `Link:`. Absence
  of `Fixes:` / `Cc: stable` is expected for this review and is not a
  negative signal.

**Step 1.3.** Record: Under a burst of retry faults the software IH ring
fills and can overflow because `PAGE_SIZE` is too small. Other IH
generations already use `IH_SW_RING_SIZE` (16 KiB, “enough for 512 CAM
entries”). No stack trace, no version range, no reproduction steps in
the message. Symptom is a full ring, which the writer code turns into a
dropped interrupt vector.

**Step 1.4.** Record: This is a bug fix written as a size correction. It
is patch 05/11 of “drm/amdgpu: Improve retry fault handling (v4)”. The
cover letter says that with `amdgpu.noretry=0`, page faults on Navi 3
and 4 hang the GPU and force a reset, and v2 reordered the series so bug
fixes come first. The CAM enable is a later patch (11/11), not this one.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/gpu/drm/amd/amdgpu/ih_v7_0.c`, +1/−4.
Function: `ih_v7_0_sw_init`. Single-file surgical change.

**Step 2.2.** Record: Before, OSS 7.1.0 allocated `IH_SW_RING_SIZE` and
every other IH 7.0 part (OSS 7.0.0) allocated `PAGE_SIZE`. After, every
IH 7.0 soft ring uses `IH_SW_RING_SIZE`. This is the init path, not an
error path. `IH_SW_RING_SIZE` is `(16 * 1024)` in `amdgpu_ih.h`. On 4
KiB pages that is 127 in-flight 32-byte vectors versus 511.
`amdgpu_ih_ring_init()` rounds to a power of two; both sizes already
are.

**Step 2.3.** Record: [logic / capacity bug]. `amdgpu_ih_ring_write()`
writes the vector, then refuses to publish `wptr` when the new pointer
would equal `rptr`. The vector is dropped. The warning is only printed
when `retry_cam_enabled` is set, and this tree sets that only for OSS
7.1.0, which already has the large ring. On the GPUs this commit
changes, overflow is silent.

Retry faults reach that ring from `gmc_v12_0_process_interrupt()`
through `amdgpu_gmc_handle_retry_fault()` and `amdgpu_irq_delegate()`.
Each delegated vector is 8 dwords.

**Step 2.4.** Record: Obviously correct and minimal. It matches
`ih_v6_0.c`, `vega10_ih.c`, `vega20_ih.c`, `navi10_ih.c`, and the
others. No new API, no lock, no userspace-visible change. Extra cost is
12 KiB of coherent DMA at init. On a 64 KiB `PAGE_SIZE` build the ring
shrinks from 64 KiB to the same 16 KiB every other generation already
uses; that is the size the header documents as enough for 512 CAM
entries. Christian König reviewed it.

## Phase 3: Git history

**Step 3.1.** Record: The `PAGE_SIZE` versus `IH_SW_RING_SIZE` choice is
from `e06d194201189` (“drm/amdgpu: Enable IH CAM on IH 7.1.0”, author
date 2024-11-04, committer date 2025-12-08). Before that,
`12443fc53e7d7` (Likun Gao, 2023-03-08) initialized every IH 7.0 soft
ring with `PAGE_SIZE`. Both commits are in this tree. `git blame -L
624,626` matches those lines.

**Step 3.2.** Record: No `Fixes:` tag. The undersized ring for non-7.1.0
parts is the original IH 7.0 behavior, narrowed by `e06d194201189` so
that only OSS 7.1.0 grew.

**Step 3.3.** Record: Recent history of this file in this tree stops at
`ba82f2b9c12a4` (node-id decoding). Upstream, after this commit, comes
`f568cf5c2d45a` (“Enable retry CAM on Navi 4 dGPUs”), which is a
separate feature and is not in this tree. This commit does not depend on
it. Also not in this tree: `6006ff095465e` (“Don't perturb HW registers
when accessing soft IH ring”). That one stops `ih_v7_0_set_rptr()` from
writing a hardware register for the software ring (`use_doorbell` is
never set on `ih_soft`, and `ih_soft.ih_regs` is never filled). That bug
exists for both ring sizes; this patch does not rely on it and does not
make it worse.

**Step 3.4.** Record: Timur Kristóf is an amdgpu contributor. The same
series also grows the IH 6.1 soft ring (`ih_v6_1.c` in this tree still
uses `PAGE_SIZE`). That sibling is not a prerequisite. Maintainers
Christian König and Alex Deucher reviewed and applied the series.

**Step 3.5.** Record: Standalone. `IH_SW_RING_SIZE` and
`amdgpu_ih_ring_init()` already exist here. `git apply --check` of
`58d70e8bac526` succeeds (hunks at offset −10). Upstream context
mentions `ih_psp` / `IH_PSP_RING_SIZE`, which this tree does not have;
the default 3-line hunk does not include those lines, so they are not a
dependency.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -c 58d70e8bac526` matched patch-id
`f0002cc49386ff2cf2b06f61235ce717f13b6283` and saved the thread. Lore
URL:
https://patch.msgid.link/20260828114113.13523-6-timur.kristof@gmail.com.
Series: “[PATCH 00/11] drm/amdgpu: Improve retry fault handling (v4)”
(2026-08-28), this change is 05/11. v2 reordered bug fixes first; v3
folded in the Navi 4 fixes and addressed Tvrtko Ursulin; v4 followed
Alex Deucher and Christian König on the retry-fault interrupt bit and
Mukul Joshi on the CAM doorbell. The applied commit is this v4 text. The
only reply in the saved mbox is Alex Deucher: “Applied the series.” No
NAK.

**Step 4.2.** Record: Reviewed-by Tvrtko Ursulin and Christian König are
on the patch itself. Alex Deucher applied the series. Direct `b4 dig -w`
output was a long lookup log and did not print a clean recipient list;
the mbox and commit tags are the evidence used.

**Step 4.3.** Record: No `Reported-by:` and no bugzilla/syzbot link. The
failure mode is described by the author and is visible in
`amdgpu_ih_ring_write()`.

**Step 4.4.** Record: Self-contained member of the retry-fault series.
The CAM-enable patch is the feature half and is not required for this
size change. The IH 6.1 twin is a separate commit.

**Step 4.5.** Record: No stable nomination in the saved thread. A web
fetch of lore.kernel.org hit the Anubis challenge page, so a separate
stable-list search was not readable. That does not change the technical
result.

## Phase 5: Call chain

**Step 5.1.** Record: `ih_v7_0_sw_init` only.

**Step 5.2.** Record: `ih_v7_0_sw_init` runs from the amdgpu IP block
software init for OSS 7.0.0 and 7.1.0
(`amdgpu_discovery_set_ih_ip_blocks`). The ring is consumed by
`amdgpu_irq_delegate()`, called from `amdgpu_gmc_handle_retry_fault()`
(`amdgpu_gmc.c`) and from `gmc_v12_1.c`. GFX12 page faults enter through
`gmc_v12_0_process_interrupt()`.

**Step 5.3.** Record: `amdgpu_ih_ring_init()` allocates the ring with
`dma_alloc_coherent()` because the soft ring is created with
`use_bus_addr = true`.

**Step 5.4.** Record: Reachable from the GPU page-fault interrupt when
the fault’s retry bit is set. `amdgpu_gmc_noretry_set()` defaults
`noretry` on for `gc_ver >= 10.1.0`, so Navi 4 (GC 12.0) does not
generate retry faults unless `amdgpu.noretry=0`. GFX12.1 B0 defaults
retry on, but OSS 7.1.0 already uses `IH_SW_RING_SIZE`; this commit only
changes OSS 7.0.0. The affected path is the supported `amdgpu.noretry=0`
configuration, which is what the series says hangs and resets Navi 4.

**Step 5.5.** Record: The same `PAGE_SIZE` soft ring remains in
`ih_v6_1.c` in this tree. That is a different commit (series patch
04/11), not a hole in this one.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6`, `Makefile` is
`VERSION=7 PATCHLEVEL=3 SUBLEVEL=6`, branch `stable/linux-7.3.y`. The
buggy lines are present at `ih_v7_0.c:624-626`. `git merge-base --is-
ancestor 58d70e8bac526 HEAD` is false.

**Step 6.2.** Record: Clean apply. `git apply --check` reported both
hunks succeeded at offset −10.

**Step 6.3.** Record: No later change in this tree replaces the size
choice. `git log --grep` on `ih_v7_0.c` does not contain this subject.

## Phase 7: Subsystem

**Step 7.1.** Record: [DRM amdgpu, IH 7.0] [IMPORTANT]. Navi 4 / GC 12.0
uses this block (`IP_VERSION(7, 0, 0)` in
`amdgpu_discovery_set_ih_ip_blocks`). OSS 7.1.0 is unchanged by the
patch.

**Step 7.2.** Record: The file is still being updated (register-offset
and CAM work through 2026), but the soft-ring size for OSS 7.0.0 has
been `PAGE_SIZE` since the block was added in 2023.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific. Users of IH 7.0.0 GPUs (Navi 4
class) with retry faults enabled.

**Step 8.2.** Record: Trigger is a burst of distinct retry faults faster
than `amdgpu_irq_handle_ih_soft()` drains the ring. Not every boot, and
not the default `noretry=1` setting. An unprivileged process that can
issue GPU work on such a device can cause the faults; it is not a
privilege-escalation bug. The author states the ring fills quickly; the
code agrees that anything past the last free slot is discarded.

**Step 8.3.** Record: Dropped retry-fault vectors. The GPU keeps waiting
on the fault. The series cover letter states the result on Navi 4 with
`noretry=0` is a hang and a GPU reset. Severity HIGH for that
configuration. It is not a kernel oops by itself.

**Step 8.4.** Record: Benefit is high for that configuration (lost fault
handling is what leads to the reset) and zero for everyone else beyond
12 KiB of memory. Risk is very low: four lines, same constant the rest
of the driver already uses, maintainer-reviewed, no locking or API
change.

## Phase 9: Synthesis

Evidence for backporting:
- Real drop of retry-fault interrupts when the 4 KiB software ring
  fills; the writer refuses to advance `wptr`.
- That path is live in this tree for OSS 7.0.0, and the series exists
  because those faults hang Navi 4 and reset the GPU when
  `amdgpu.noretry=0`.
- Same 16 KiB size is already used by every other IH generation and by
  IH 7.1.0 in this file.
- Four lines, applies cleanly, reviewed by Christian König, applied by
  Alex Deucher.
- No dependency on the later CAM-enable commit or on the PSP IH ring,
  neither of which is in 7.3.6.

Evidence against:
- `noretry=0` is not the default on GC 12.0, so most desktop users never
  enter the path.
- This patch alone does not implement the rest of the series (CAM,
  `cam_index`, PTE flags, skipping MMIO on the software ring). Those
  remaining bugs can still mishandle retry faults.
- No external bug report in the commit.

The counterpoints do not outweigh the fix. The change is safe on the
default path, and it stops a silent loss of fault vectors on a supported
configuration whose failure mode is a GPU hang and reset. Stable rules
ask for that class of fix when the patch is small and obviously correct.

Stable checklist:
1. Obviously correct and tested? PASS. Matches existing IH blocks; two
   reviewers plus the maintainer who applied it.
2. Fixes a real bug that affects users? PASS. Overflow drops retry-fault
   IVs on IH 7.0.0.
3. Important? PASS. Unhandled retry faults hang the GPU and lead to
   reset when `amdgpu.noretry=0`.
4. Small and contained? PASS. +1/−4 in one function.
5. No new features or APIs? PASS. Larger existing ring, same init call.
6. Applies to this tree? PASS. `git apply --check` succeeded. Not an
   exception category; it qualifies as a normal bug fix.

## Verification

- [Phase 1] Commit `58d70e8bac526`: subject, body, Reviewed-by König and
  Ursulin, SOB Deucher. No Fixes/Reported-by/Cc stable.
- [Phase 1] `b4` mbox cover letter: series prevents Navi 3/4 hangs and
  GPU resets with `amdgpu.noretry=0`; this patch is 05/11, placed with
  the bug fixes.
- [Phase 2] Local `ih_v7_0.c:624-626` still selects `PAGE_SIZE` unless
  OSS is 7.1.0. `IH_SW_RING_SIZE` is 16 KiB in `amdgpu_ih.h`.
- [Phase 2] `amdgpu_ih_ring_write()` drops the vector when the ring
  would become full; the warning is gated on `retry_cam_enabled`.
- [Phase 2] `amdgpu_gmc_handle_retry_fault()` delegates 8-dword vectors
  onto `ih_soft`. `gmc_v12_0_process_interrupt()` calls it for retry
  faults.
- [Phase 3] `git blame` attributes the conditional to `e06d194201189`,
  which is in this tree. `git show` of that commit confirms it only grew
  the ring for OSS 7.1.0.
- [Phase 3] `git merge-base --is-ancestor` is false for `58d70e8bac526`,
  `6006ff095465e`, and `f568cf5c2d45a`.
- [Phase 3] `git apply --check` of `58d70e8bac526` succeeded at offset
  −10.
- [Phase 4] `b4 dig -c 58d70e8bac526 -m` saved the v4 thread; Alex
  Deucher’s reply is “Applied the series.” No NAK in that mbox.
- [Phase 4] lore.kernel.org web fetch returned an Anubis challenge, so a
  separate stable-list page was not read.
- [Phase 5] Callers of `amdgpu_irq_delegate` are the GMC retry-fault
  paths listed above. IH block selection for OSS 7.0.0/7.1.0 is in
  `amdgpu_discovery.c`.
- [Phase 5] `amdgpu_gmc_noretry_set()` defaults noretry on for GC ≥
  10.1.0, with an exception for GFX12.1 B0.
- [Phase 6] `git describe HEAD` is `v7.3.6` on `stable/linux-7.3.y`. The
  buggy lines are in this checkout.
- [Phase 6] `ih_v7_0_init_register_offset()` programs registers only for
  `ih` and `ih1`, not `ih_soft`. That is the separate “don’t perturb HW
  registers” bug, not a dependency of this size change.
- [Phase 8] Failure mode verified in code: full soft ring drops the IV.
  The hang/reset outcome is the author’s description in the series cover
  letter, not a trace reproduced here.

**YES**

 drivers/gpu/drm/amd/amdgpu/ih_v7_0.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/ih_v7_0.c b/drivers/gpu/drm/amd/amdgpu/ih_v7_0.c
index bd332e8cc5bf4..b15dc4d3d5d27 100644
--- a/drivers/gpu/drm/amd/amdgpu/ih_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/ih_v7_0.c
@@ -596,7 +596,6 @@ static int ih_v7_0_sw_init(struct amdgpu_ip_block *ip_block)
 	int r;
 	struct amdgpu_device *adev = ip_block->adev;
 	bool use_bus_addr;
-	unsigned int sw_ring_size;
 
 	r = amdgpu_irq_add_id(adev, SOC21_IH_CLIENTID_IH, 0,
 			      &adev->irq.self_irq);
@@ -628,9 +627,7 @@ static int ih_v7_0_sw_init(struct amdgpu_ip_block *ip_block)
 	/* initialize ih control register offset */
 	ih_v7_0_init_register_offset(adev);
 
-	sw_ring_size = (amdgpu_ip_version(adev, OSSSYS_HWIP, 0) == IP_VERSION(7, 1, 0)) ?
-			IH_SW_RING_SIZE : PAGE_SIZE;
-	r = amdgpu_ih_ring_init(adev, &adev->irq.ih_soft, sw_ring_size, true);
+	r = amdgpu_ih_ring_init(adev, &adev->irq.ih_soft, IH_SW_RING_SIZE, true);
 	if (r)
 		return r;
 
-- 
2.53.0

