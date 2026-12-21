Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873272;
	b=KsmDRJEyRdoklk1xioIRJYV3aMVMD3DecdY0nSdizPOxfbMarl5LD8MTL2eI2xeMpwA8
	 G4wjTUKHU/GjrCnHvvqzTywnI2r4ROo0Y64NAVzMrAKZFkCMoPcC+XxUSqXCBfMA2SO95
	 Qeli9GVeJgEtOENaXORYV/7J3MClZP2HIFI5R0+1mp8/MJZsswmj+n29jeaLhfTrTfwIL
	 lTVzgrW8n0JWlOWQl+dUFQBZApqF/kmrEhKvM6CYN1e/A/I628bbhsB/tSuUwG3ZkzOKA
	 m8SoMyG0BBgi+vgWUiFd3dxNB+56bidGtvbO1uJmVriUCJeyku2vkkrkTzV9B8DcCUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=p+chEZ+LvgFuHGk+t9s80ubdINoLII1+BtrptqWGdGQ=;
	b=eGfKpRWLte/wE1A2uKZOOMwn7bnQOKv8UhAl4BLsEG3PuJvgQybgfjvp94G3g0jqTTn0
	 okkmQgZGSUnXfKAgelL0CcwRCANHITltFxu7ITYs1as4LpbUelzvIkJ/zwj3i/Bkeeghl
	 umeTyPqXyfSD+hqWt/7szLjXmg/Yn7WSrgsA+G3yzCVXhdbkihmNIlbIIuxjP0qaMA9UE
	 vVIb6D6PXSt/DJ2P2U+VgsJUqUMrqB9fdPV/MEWFDp0KoiXRr/4dDXnGZpGemv0QBMpIb
	 rTAxNvaMUSwmRbohXNWErHqeSrtuh3YtYQFUrp3cR9ABjszQFwcF1SXBxRc5SGC9gtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSTnq4sG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE30160A5BC4;
	Mon, 21 Dec 2026 17:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSTnq4sG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1561A1F008B5;
	Mon, 21 Dec 2026 17:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873272;
	bh=p+chEZ+LvgFuHGk+t9s80ubdINoLII1+BtrptqWGdGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PSTnq4sG4UKYJavdqjAew+zMd/Hqn+xCa4gC/eSjUJgLiM36vtGFb6TQnGGa+c2Zn
	 SUeUTMLSegHbWcERrrNyDnbmFIeLqze9LX/54GFWSinU3PZkfj5UlTfw86vX4WQo/R
	 Dzipb6FZUtIL4Fd09QdteuK7SXdTKNZ9eW2WX9mBITUKo9f0U20/CBlcxNcX4Jpj7s
	 vqTIo+z+wSUSGy1bUNC4w9/aI6yq+jA6KYwr0uLCEBM4cppUm9pdEsq2/h8XaBdCTT
	 DuswDu9EMEiM4aZgEqm7UdaKPf+ntcxz8drKiA7DAcBe8CwpvpCSfy9sxPinWGBOx6
	 t8xNQBO/1xGMg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jesse Zhang <Jesse.Zhang@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu/userq: reject mappings without a backing BO
Date: Mon, 21 Dec 2026 11:49:15 -0500
Message-ID: <20261221171316.1184659-40-sashal@kernel.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

[ Upstream commit 24c946017bbd4ed40853072ab4ca16aa1bc4f5ab ]

PRT mappings have a bo_va but no backing BO. Reject them when validating
queue buffers and when looking up the WPTR for MES or USERQ_SIGNAL, before
passing the BO to the reservation or CPU mapping helpers.

Repeat the check at the WPTR lookups because the VM reservation is dropped
between initial validation and use.

Without this, pointing a user queue's WPTR at a PRT (sparse) VA mapping
makes mes_userq_create_wptr_mapping() dereference a NULL bo (base.bo) and
oops in the reservation helper:

  BUG: kernel NULL pointer dereference, address: 0000000000000158
  Oops: 0000 [#1] SMP NOPTI
  CPU: 0 UID: 0 PID: 4558 Comm: amd_fuzzing Tainted: G            E       7.1.0+
  RIP: 0010:drm_exec_lock_obj+0x2b/0x140 [drm_exec]
  CR2: 0000000000000158
  Call Trace:
   drm_exec_prepare_obj+0x25/0x60 [drm_exec]
   mes_userq_create_wptr_mapping+0xc4/0x1c0 [amdgpu]
   mes_userq_mqd_create+0x351/0x870 [amdgpu]
   amdgpu_userq_ioctl+0x7ef/0xf80 [amdgpu]
   drm_ioctl_kernel+0xac/0x110 [drm]
   drm_ioctl+0x2c6/0x5b0 [drm]
   amdgpu_drm_ioctl+0x4f/0x90 [amdgpu]
   __x64_sys_ioctl+0xa0/0xf0
   do_syscall_64+0xa3/0x4d0

Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6. In this tree, any render-node
client on a GPU with user queues turned on can trigger the NULL-pointer
oops, and the fix is three extra NULL checks. The upstream patch does
not apply here as-is: all three hunks fail because of a later refactor.
Changing only the context lines is enough to make it apply.

## Phase 1: Commit message

- **1.1** Subsystem `drm/amdgpu/userq`. Verb "reject", which means
  adding a validation check. It turns down VA mappings that have no
  backing BO (PRT/sparse mappings) when they are used as user-queue
  buffers.
- **1.2** Tags: one Reviewed-by from Christian König (amdgpu/TTM
  maintainer); SoBs from Jesse Zhang (author) and Alex Deucher (amdgpu
  maintainer). There is no Fixes:, Cc: stable, Reported-by: or Link:.
- **1.3** The message includes a full oops: `BUG: kernel NULL pointer
  dereference, address: 0000000000000158` at `drm_exec_lock_obj`,
  reached from `amdgpu_userq_ioctl → mes_userq_mqd_create →
  mes_userq_create_wptr_mapping`. The process name is `amd_fuzzing`, so
  a fuzzer found it from userspace. It also explains that the check is
  repeated at the WPTR lookups because the VM reservation is dropped
  between validation and use.
- **1.4** This is a plainly stated crash fix, not one hidden behind
  cleanup wording.

## Phase 2: Diff

- **2.1** Three files, 3 lines changed (+3/−3), each a one-condition
  change. Functions: `amdgpu_userq_input_va_validate()`,
  `amdgpu_userq_fence_read_wptr()`, `mes_userq_create_wptr_mapping()`.
- **2.2** Each `if (!mapping)` becomes `if (!mapping ||
  !mapping->bo_va->base.bo)` and returns -EINVAL. Before the change, a
  PRT mapping passed the check and `bo_va->base.bo` (NULL) was passed to
  `drm_exec_prepare_obj`/`drm_exec_lock_obj`, and later to
  `amdgpu_bo_kmap`.
- **2.3** Category: NULL pointer dereference (adds a missing check).
- **2.4** The fix is obviously correct. It only adds an early -EINVAL on
  a path that would otherwise crash. A user queue backed by a PRT
  mapping cannot work anyway (there is no BO to kmap or put in GART), so
  nothing valid is rejected. Regression risk is negligible.

## Phase 3: Git history

- **3.1** Blame in 7.3.6:
  - `mes_userqueue.c:56-62` comes from 1fc6c8ab45dbe "drm/amdgpu/userq:
    fix access to stale wptr mapping" (amd-drm-next-7.2).
  - `amdgpu_userq_fence.c:386-392` comes from 3aab50410653f (7.2 cycle).
  - The validate check at `amdgpu_userq.c:259` comes from ef7dc711a664b
    (7.2 cycle).
  - All of it is in v7.3.
- **3.2** No Fixes: tag.
- **3.3** Mainline v7.3..fix touched these files often. The relevant one
  is 770fe0ab82f67 "make amdgpu_vm_bo_lookup_mapping() take a raw
  address", an API refactor across 8 files. It is the only reason the
  patch conflicts. It is not a semantic prerequisite.
- **3.4** Jesse Zhang is a regular AMD amdgpu contributor. The patch
  went through Alex Deucher's tree.
- **3.5** No real dependencies. The fix uses only `bo_va->base.bo`,
  which exists in 7.3.

## Phase 4: Mailing list

- **4.1** `b4 dig` found it at
  https://patch.msgid.link/20260929085357.3900280-1-Jesse.Zhang@amd.com.
  It is a single version (v1) and a standalone patch.
- **4.2** The only reply is Christian König's Reviewed-by, with no other
  comments. There were no NAKs and no stable discussion.
- **4.3–4.5** No external bug report (the reporter is AMD's internal
  fuzzer). I did not search the stable list for related discussion.

## Phase 5: Code semantics

- **Callers.** `amdgpu_userq_input_va_validate` is called from
  `amdgpu_userq_create` (queue_va, rptr_va, wptr_va) and from
  mes_userqueue.c (eop, shadow, csa VAs).
  `mes_userq_create_wptr_mapping` is called from `mes_userq_mqd_create`.
  `amdgpu_userq_fence_read_wptr` is called from
  `amdgpu_userq_signal_ioctl`.
- **Reachable from userspace.** Both ioctls are
  `DRM_AUTH|DRM_RENDER_ALLOW` (`amdgpu_drv.c:3097-3098`). PRT mappings
  need no BO handle: in `amdgpu_gem_va_ioctl` the `AMDGPU_VM_PAGE_PRT`
  path uses `fpriv->prt_va` (amdgpu_gem.c:952). That `bo_va` was created
  with `amdgpu_vm_bo_add(adev, &fpriv->vm, NULL)` (amdgpu_kms.c:1517),
  so its `base.bo` is NULL.
- **Crash path in 7.3.** Validation (amdgpu_userq.c:259) only checks
  that a mapping exists, so a WPTR in a PRT range passes. Then `obj =
  wptr_mapping->bo_va->base.bo; drm_exec_prepare_obj(&exec,
  &obj->tbo.base, ...)` dereferences NULL. This matches the trace.

## Phase 6: This tree (v7.3.6)

- **6.1** All three buggy checks are present and identical in effect to
  mainline before the fix.
- **6.2** The patch does not apply as-is (`git apply` and `patch` fail
  on all 3 hunks). The cause is that 770fe0ab82f67 is not in 7.3: here
  the lookups still pass `start_page`, `addr >> PAGE_SHIFT` and `wptr >>
  PAGE_SHIFT`. If only those context lines are rewritten, with the
  `-`/`+` lines untouched, the patch passes `git apply --check -C1`. The
  backport is trivial, but it is context-only manual work. Pulling in
  the 8-file refactor as a prerequisite would be the wrong approach.
- **6.3** No equivalent fix exists in 7.3.y. Related userq fixes are
  already backported there (bbe9725329662 "fix reading the WPTR at a
  non-zero BO offset", 6caf097214b89), so 7.3.y keeps up with fixes to
  this code.

## Phase 7: Subsystem

- amdgpu user-mode queues (drivers/gpu/drm/amd). The amdgpu driver as a
  whole is IMPORTANT. User queues are newer and under heavy development
  (many mainline changes since v7.3).

## Phase 8: Impact and risk

- **8.1 Who is affected.** AMD GPUs whose user queues are enabled. In
  7.3, the gfx11/gfx12 and sdma6/sdma7 defaults (`user_queue=-1`) leave
  user queues disabled. Users get them by booting with
  `amdgpu.user_queue=1` or `2`.
- **8.2 Trigger.** Once user queues are enabled, any unprivileged
  render-node client can trigger it with a PRT VA map followed by a
  USERQ create (or a USERQ_SIGNAL whose WPTR is in a PRT range). It is
  deterministic, not a race.
- **8.3 Severity.** Kernel NULL-deref oops reachable from an
  unprivileged ioctl: HIGH or CRITICAL.
- **8.4 Risk-benefit.** Real benefit (removes a user-triggerable oops)
  against very low risk (3 conditions on an error path). The only
  drawback is that the backport needs its context lines adjusted.

## Phase 9: Synthesis

**For:**
- The crash is fuzzer-found, deterministic and reachable by unprivileged
  users, with a full oops in the message.
- The fix is 3 trivial lines and was reviewed by the TTM/amdgpu
  maintainer.
- The buggy code is fully present in 7.3.6.
- 7.3.y already takes userq stability fixes.

**Against:**
- The upstream patch does not apply cleanly; it needs a context-only
  adaptation.
- User queues are opt-in on 7.3, which narrows the affected population.

**Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct | PASS |
| 2. Fixes a real bug | PASS (oops reproduced) |
| 3. Important issue | PASS (NULL-deref oops from an ioctl) |
| 4. Small and contained | PASS (3 lines) |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS only with trivial context adjustment;
the upstream patch does not apply as-is |

**9.3** No exception category applies.

## Verification

- [Phase 1] `git show 24c946017bbd4`: confirmed the message and tags. It
  is in next-20261006, after v7.3.
- [Phase 2] Diff confirmed: 3 one-line condition changes in 3 files.
- [Phase 3] `git blame` in 7.3.6: the buggy lookups come from
  1fc6c8ab45dbe, 3aab50410653f and ef7dc711a664b, all in the 7.2 cycle.
- [Phase 3] `git log v7.3..24c946017bbd4 -G`: the context conflict comes
  from 770fe0ab82f67 (8-file API refactor, not a needed dependency).
- [Phase 4] `b4 dig -c`: single v1 posting, msgid
  `20260929085357.3900280-1-Jesse.Zhang@amd.com`. Saved mbox shows only
  Christian König's Reviewed-by and no objections.
- [Phase 5] `amdgpu_gem.c:905-975`: the PRT path uses `fpriv->prt_va`
  without a BO handle. `amdgpu_kms.c:1517`: `prt_va` is added with a
  NULL BO.
- [Phase 5] `amdgpu_drv.c:3097-3098`: USERQ and USERQ_SIGNAL have
  DRM_RENDER_ALLOW.
- [Phase 5] `mes_userqueue.c:498`: `create_wptr_mapping` is called with
  the user-supplied wptr address. `amdgpu_userq.c:709-718`: validation
  only checks that a mapping exists.
- [Phase 6] `git describe HEAD` = v7.3.6.
- [Phase 6] `git apply --check` and `patch --dry-run` of the upstream
  patch fail on all 3 hunks. A context-only rewritten copy (/tmp/userq-
  prt-73.patch) passes `git apply --check -C1`. I did not build it.
- [Phase 6] `git log v7.3..HEAD` shows userq fixes bbe9725329662 and
  6caf097214b89 already in 7.3.y.
- [Phase 8] gfx_v11_0, gfx_v12_0 and sdma_v6/v7 `early_init`:
  `user_queue=-1` sets `disable_uq = true`, so the bug is reachable only
  with user queues enabled.
- UNVERIFIED: I did not compile the adapted patch, and did not check the
  stable mailing list for an existing request.

The fix is small and obviously correct, and it closes an unprivileged
NULL-deref oops whose code is fully present in 7.3.6. It needs only a
context-line backport, not the refactor.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c       | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c | 2 +-
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 05148a3756ac1..1caaa71d3f352 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -253,7 +253,7 @@ int amdgpu_userq_input_va_validate(struct amdgpu_device *adev,
 		return -EINVAL;
 
 	va_map = amdgpu_vm_bo_lookup_mapping(vm, start_addr);
-	if (!va_map)
+	if (!va_map || !va_map->bo_va->base.bo)
 		return -EINVAL;
 
 	/* Lookup guarantees start_addr is mapped; ensure full span is covered. */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
index d080b695fed6f..e11836bd62871 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
@@ -384,7 +384,7 @@ static int amdgpu_userq_fence_read_wptr(struct amdgpu_device *adev,
 			goto lock_error;
 
 		mapping = amdgpu_vm_bo_lookup_mapping(queue->vm, addr);
-		if (!mapping) {
+		if (!mapping || !mapping->bo_va->base.bo) {
 			ret = -EINVAL;
 			goto lock_error;
 		}
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
index 2be6db7242877..912efa378a1f7 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -54,7 +54,7 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *adev,
 			goto fail_lock;
 
 		wptr_mapping = amdgpu_vm_bo_lookup_mapping(vm, wptr);
-		if (!wptr_mapping) {
+		if (!wptr_mapping || !wptr_mapping->bo_va->base.bo) {
 			ret = -EINVAL;
 			goto fail_lock;
 		}
-- 
2.53.0

