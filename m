Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874326;
	b=yXchdkWHlR1qQ5NUl9xdewJAZGhv40eybKAVn0idD8sa2x3E1vxaxOpQaaJr3AHtGj5t
	 hyZ29/YcWTMdlFmibYfG8bgAeQtcJjTKOFL28pksq6VbzfYTowEGyA/3JyU/6Ij83Vuyj
	 o3pygkJkBiWAiD2GYwiQHZg8Lm9RIL5cfij9r2XTefiG+3lRHptSPHPifqCcaiFYU1Qd0
	 flrxyT6WOaYxjYLBLupfXfrGtR8pInUHQjqS98g3Cu9DoGRz1ILj0S5kj4hV8g7/Fsqoh
	 W0y2RHR2mKF84jL0+mZWdawzNkZPmIDvhJUMiz5peFb1MBgGpqkSg2eVonGIiu6C61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Onm1XrHLqMXIljUe37soGqdXOOQJY5HcfP6jv1ofuKQ=;
	b=DkuOKU/HbiTgtTPmPQkTj9Fe+0p2UIANz9qzu1kA/R8HGxaaNsJzj0d7knSc8+ZlZqBX
	 PXY55jlaflgScrYpnssBK3/b+J5kB+FzxkJR3VDmtQRP/XoqIHVCkKtiMf/YdXZzh4ngu
	 lbeM8RL2prUrN2c+XJRG9M04SeCokLkLSGj6p31iZ/Hu2EQbBxGg7O/FjXTHezDRm54uY
	 WYH3FsgzPjX1mO7ul02XoHZ/0YNIpuBDYarKy7gXw1gTpJnAmk50F2o3hTn+BVNnFeAvG
	 ybHzqA6cQNlETrcJwwA/aIDHDsOMhvVuCmUSQs3f38ZZmKGkG39veY0m557yffo5Pig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2Y6Pc4Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9574606E12F;
	Mon, 21 Dec 2026 17:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2Y6Pc4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6836D1F000D9;
	Mon, 21 Dec 2026 17:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874325;
	bh=Onm1XrHLqMXIljUe37soGqdXOOQJY5HcfP6jv1ofuKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n2Y6Pc4ZHWQBFA5ExoozQOangpnW1txZGXYuw+viUm7vG3xA6m/1MbkRGn0hY58Sj
	 aHaxfC8yJ6VzgIUMdNSPRLSI8Q7B69YVJy+RQiOkgqJoMxxYVRx/vTk8r+WsiePtAY
	 w2hs12PnOpmLt1PVYpHGhwd/qDgr8BNk8ZBml/ztWx2Jb6nKDzDoQsEZLnzDqtctUF
	 1/noLZGA/LZiPRwTgahq0V45dfGGiXJonit06b8DeFwV3pEIwc8RxRZWytogLZzkfF
	 hKiaCCYVPTqV6zU62/Sd9j7LTnBnnNmZs8xDUP+EjG/7cgn2S7RrzIwm6grTVRJK7N
	 HhzUtw3tBBMsA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/amdgpu/ih: Don't perturb HW registers when accessing soft IH ring
Date: Mon, 21 Dec 2026 11:58:36 -0500
Message-ID: <20261221171316.1184659-601-sashal@kernel.org>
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

[ Upstream commit 6006ff095465ee1f89531e29faa49b1d0cb5ea27 ]

The soft IH ring is implemented entirely in software.
We shouldn't read (or write) any HW registers when accessing it.

Signed-off-by: Timur Kristóf <timur.kristof@gmail.com>
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The soft interrupt ring on this 7.3.6 tree still programs real GPU
registers. The patch stops that, and it should be backported.

This tree is Linux 7.3.6 (`git describe HEAD` is `v7.3.6`). The soft IH
ring is a software queue: recoverable GPU page faults are copied into it
and handled later on a workqueue. On IH 6.0, 6.1, and 7.0, draining that
queue still writes GPU MMIO. Older interrupt handlers in this same tree
already skip the software ring. This commit adds the same guard.

## Phase 1: Commit message

**Record:** [drm/amdgpu/ih] [Don't perturb] [skip hardware registers
when the ring being accessed is the software IH ring]

Tags in the commit:
- Signed-off-by: Timur Kristóf
- Reviewed-by: Tvrtko Ursulin
- Signed-off-by: Alex Deucher (amdgpu maintainer)
- No Fixes:, Reported-by:, Cc: stable, or Link: tag. That absence is
  expected for a candidate and is not a reason to reject it.

The body states the failure mode directly: the soft ring has no
hardware, so reading or writing interrupt-handler registers while
servicing it is wrong. There is no stack trace and no version range.

Mailing-list history (not in the commit text): this was patch 2/3 of
“Improve soft IH ring” (May 2026), then patch 03/14 of a later retry-
fault series (1 July 2026). Christian König added Reviewed-by on 2 July
2026. The cover letter calls the register access a bug in the existing
soft ring, separate from later retry-fault work.

This is a straightforward bug fix, not a disguised cleanup. The verb is
“don’t perturb,” and the mechanism is “stop touching hardware that does
not exist.”

## Phase 2: Diff

**Record:** Four files, about +25 lines, no deletions. Functions:
`ih_v6_0_get_wptr`, `ih_v6_0_set_rptr`, `ih_v6_1_get_wptr`,
`ih_v6_1_set_rptr`, `ih_v7_0_get_wptr`, `ih_v7_0_set_rptr`,
`navi10_ih_get_wptr`. Single-subsystem, surgical.

Before, every generation reads the software write pointer, then may
treat bit 0 as `RB_OVERFLOW` and read/write `ih->ih_regs`. `set_rptr`
either rings a doorbell or writes `IH_RB_RPTR`. After, if `ih ==
&adev->irq.ih_soft`, `get_wptr` returns the software pointer and
`set_rptr` returns immediately. Hardware rings are unchanged.

`navi10_ih_set_rptr` already returns for the soft ring. Only its
`get_wptr` overflow fall-through is new. `ih_v6_1_set_rptr` inserts the
check before the local declaration. The kernel build does not use
`-Wdeclaration-after-statement` (that flag is only under `tools/`), and
this is the form Christian König reviewed.

Category: logic/correctness. The soft ring’s register block is never
programmed, and `use_doorbell` is never set, so the non-doorbell path
does `WREG32(0, ih->rptr)`, which is `writel` to byte 0 of the MMIO BAR
(`amdgpu_device_wreg`). The fix is the same early return already used by
Vega, Tonga, SI, and the other older handlers. Hardware-ring behavior
does not change, so regression risk is low.

## Phase 3: Git history

**Record:** `ih_v6_0_set_rptr` comes from `6e02c0ed4bb5c3` (Stanley
Yang, 2022-02-22). `ih_v6_1_set_rptr` from `0ba96fd3c017f8` (Ben Li,
2023-05-10). `ih_v7_0_set_rptr` from `12443fc53e7d7f` (Likun Gao,
2023-03-08). Those copies never grew the soft-ring guard. The Navi
overflow fall-through is the leftover of `de8341ee3ce731` (Mukul Joshi,
2022-08-12, “Fix interrupt handling on ih_soft ring”), which is an
ancestor of HEAD. Its comment says “update wptr and return,” but the
code still falls through when bit 0 is set.

No Fixes: tag. Sibling commits from the May series are already in this
tree: `29b5def20a2cc` (“amdgpu/ih6.1: Fix minor version”) and
`ba2977dcce721` (“Use system unbound workqueue for soft IH ring”, later
renamed to `system_dfl_wq` by `c52d32e6e7932`). This patch does not
depend on them. Later “use `IH_SW_RING_SIZE`” patches are not in this
tree and are not required. `ih_v6_1` still allocates `PAGE_SIZE`.

The July 2026 `amd-drm-next-7.3` pull contained the minor-version and
workqueue patches and did not contain this one. That is why 7.3.6 still
has the bug. Timur Kristóf is a regular amdgpu contributor; Alex Deucher
applied it and Christian König reviewed it.

## Phase 4: Mailing list

**Record:** Original submission:
https://lists.freedesktop.org/archives/amd-gfx/2026-May/144511.html
(series https://lists.freedesktop.org/archives/amd-
gfx/2026-May/144509.html). Tvrtko Ursulin asked about moving function
pointers onto the ring; the author declined a cross-generation refactor
and kept the early returns. No NAK. Resubmitted 2026-07-01 as patch
03/14 with Tvrtko’s Reviewed-by already applied. Christian König replied
Reviewed-by the next day. No stable nomination and no objection turned
up. `b4 dig` was not run: the commit is not in this checkout, so there
is no local SHA. Lore was fetched directly.

The workqueue patch was AUTOSEL’d separately. This register fix was not.
The two are independent.

## Phase 5: Call chain

**Record:** Modified functions are the `get_wptr` / `set_rptr` ops
installed for that GPU’s IH block (`ih_v6_0.c` line 811, and the
matching tables in the other files). They are used for every ring,
including `ih_soft`.

Callers:
- `amdgpu_ih_process()` calls both, from the IH workqueue
  `amdgpu_irq_handle_ih_soft()`.
- `amdgpu_ih_get_wptr()` is also used by
  `amdgpu_ih_wait_on_checkpoint_process_ts()` and
  `amdgpu_gmc_filter_faults_remove()`.

Reachable path today: a retryable VM fault whose IV is still on ring 0
hits `amdgpu_gmc_handle_retry_fault()` (`gmc_v10_0.c`, `gmc_v11_0.c`,
`gmc_v12_0.c`, `gmc_v12_1.c`), which calls `amdgpu_irq_delegate()`. That
writes the IV into `ih_soft` and queues `amdgpu_ih_process()`.

On IH 6.x/7.0, ring 1 is programmed to take only GFX client `0xa`,
source 0, and only when `ih1` exists (discrete GPUs).
`UTCL2_1_0__SRCID__FAULT` and `VMC_1_0__SRCID__VM_FAULT` are both source
0, but VMC’s client id is `0x12`, not `0xa`. MMHUB retry faults stay on
ring 0 and are delegated. APU GFX faults also stay on ring 0 because
`ih1` is not allocated. A userspace client that triggers a recoverable
GPU fault can enter this path.

`amdgpu_ih_ring_write()` stores a 4-byte-aligned pointer, and
`RB_OVERFLOW` is bit 0, so `get_wptr` does not touch hardware on the
normal software-pointer path. `set_rptr` does, on every drain:
`use_doorbell` is false and `ih_rb_rptr` is 0, so it writes MMIO dword
0.

The same early-return pattern is already in `si_ih.c`, `tonga_ih.c`,
`cik_ih.c`, `cz_ih.c`, `iceland_ih.c`, `vega10_ih.c`, and `vega20_ih.c`.
Vega10/Vega20 still have the `get_wptr` overflow fall-through; this
commit does not change them.

## Phase 6: This tree

**Record:** The buggy code is present. `ih_v6_0.c`, `ih_v6_1.c`, and
`ih_v7_0.c` have no `ih_soft` check in `get_wptr` or `set_rptr`.
`navi10_ih_set_rptr` already returns; `navi10_ih_get_wptr` still falls
through. Those IP blocks are selected for OSS 6.0.x, 6.1.x/6.4.0,
7.0.0/7.1.0, and OSS 5.x respectively (`amdgpu_discovery.c`).

The patch context matches the functions in this checkout, so it should
apply cleanly. Nothing else in this tree fixes the same hole. `git log
--grep` on these files does not show another “don’t perturb” commit.

## Phase 7: Subsystem

**Record:** `drivers/gpu/drm/amd/amdgpu/` interrupt handling. Important,
not core: it affects RDNA2/RDNA3/RDNA4 AMD GPUs, which are widely used.
The IH files are actively maintained (recent overflow, SR-IOV, and CAM
commits on the same files).

## Phase 8: Impact and risk

**Record:** Driver-specific, but common hardware. Trigger is a retryable
VM fault that is still on the primary IH ring: MMHUB faults on discrete
IH 6/7 GPUs, and GFX-hub faults on APUs that have no IH1. An
unprivileged process that can submit GPU work can raise those faults.

Failure mode: each soft-ring drain writes the software read pointer to
GPU MMIO offset 0. That is unintended hardware state change during fault
handling. It is not a demonstrated oops in the commit message. The 2022
fix for the same mistake describes it as broken interrupt handling, and
the register block for this ring was never initialized, so the write
cannot be the real rptr register. Severity is high for affected GPUs
(GPU misbehavior or a hang), not a universal panic.

Benefit is high for IH 6/7 users and low for Navi, where `set_rptr` is
already safe and the new `get_wptr` return only matters if bit 0 is set.
Risk is very low: about 25 lines, hardware rings untouched, same pattern
as handlers that have shipped since 2022.

## Phase 9: Decision

For backporting: real register write on an existing fault path; same bug
class as `de8341ee3ce731`, which is already in this tree; tiny and
obviously correct; Reviewed-by Christian König and Tvrtko Ursulin;
Signed-off-by Alex Deucher; code is in 7.3.6 and the patch stands alone.

Against: no crash report in the message; Navi `get_wptr` is latent
because the software writer never sets bit 0; Vega10/Vega20 keep that
same latent hole; the series cover letter also talks about future retry-
fault work. That future work is not what makes the write happen.
`amdgpu_irq_delegate()` already queues the soft ring.

Stable rules:
1. Obviously correct and tested: PASS. Early return, maintainer review,
   identical to in-tree handlers.
2. Fixes a real bug: PASS. Soft-ring drain writes MMIO on IH 6/7.
3. Important: PASS. Unintended GPU register write on a userspace-
   triggerable fault path.
4. Small and contained: PASS. Four files, about 25 lines.
5. No new features or APIs: PASS.
6. Applies here: PASS. The unfixed functions are in this tree and match
   the diff.

Not a device-id, quirk, devicetree, build, or documentation exception.
It is a straight correctness fix.

## Verification

- [Phase 1] Commit text parsed. Tags are Timur Kristóf SOB, Tvrtko
  Ursulin Reviewed-by, Alex Deucher SOB. No Fixes, Reported-by, or Cc
  stable.
- [Phase 1] Cover letter fetched:
  https://lists.freedesktop.org/archives/amd-gfx/2026-May/144509.html.
  It calls the register access a bug in the existing soft ring.
- [Phase 2] Local functions read. IH 6.0/6.1/7.0 `set_rptr` has no soft-
  ring return. Navi `set_rptr` already returns at `navi10_ih.c:532`.
  Navi `get_wptr` still falls through at line 459.
- [Phase 2] `init_register_offset()` programs `ih` and `ih1` only. Soft-
  ring `ih_regs` stays zero. `use_doorbell` is set only on `ih` and
  `ih1`.
- [Phase 2] `amdgpu_device_wreg()` writes `(reg * 4)` into `rmmio` when
  that offset is inside the BAR. Register 0 is a real `writel`.
- [Phase 2] `IH_RB_WPTR__RB_OVERFLOW` is bit 0
  (`osssys_6_1_0_sh_mask.h`). `amdgpu_ih_ring_write()` stores `(wptr <<
  2) & ptr_mask`, so bit 0 is clear on the normal path.
- [Phase 3] `git blame` on the three `set_rptr` functions: introduced
  2022-02-22, 2023-05-10, and 2023-03-08, with no later soft-ring guard.
- [Phase 3] `git merge-base --is-ancestor de8341ee3ce731 HEAD`
  succeeded. That 2022 fix is in this tree and does not cover IH v6/v7.
- [Phase 3] `29b5def20a2cc` and `ba2977dcce721` are in this tree. The
  July 2026 drm-next-7.3 pull lists those two and not this patch.
- [Phase 3] `ih_v6_1_sw_init` still calls `amdgpu_ih_ring_init(...,
  PAGE_SIZE, true)`. The later ring-size patches are absent.
- [Phase 4] Patch and review fetched. Tvrtko suggested a larger
  refactor; the author kept the early returns. Christian König:
  Reviewed-by, 2026-07-02. No NAK.
- [Phase 4] `b4 dig` not run. UNVERIFIED as a b4 result: the commit
  object is not in this checkout. Lore was used instead.
- [Phase 5] `amdgpu_ih_process()` calls `set_rptr`.
  `amdgpu_irq_delegate()` writes `ih_soft` and queues that worker
  (`amdgpu_irq.c:547-548`).
- [Phase 5] GFX redirect in `ih_v6_0_irq_init` is client `0xa`, source
  0, and only if `ih1.ring_size` is set. VMC client is `0x12`
  (`soc15_ih_clientid.h`). VMC source 0 stays on ring 0.
- [Phase 5] `gmc_v11_0.c` registers VMC source 0 and GFX/UTCL2 source 0,
  both defined as 0 in `irqsrcs_vmc_1_0.h`.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` is 7.3.6. The unfixed `set_rptr` bodies
  are in this checkout.
- [Phase 6] `si_ih_get_wptr` and `tonga_ih_get_wptr` already `goto out`
  for `ih_soft`. IH v6/v7 do not.
- [Phase 8] Exact architectural name of MMIO dword 0 was not looked up.
  UNVERIFIED which named register that is. The write itself is verified:
  offset 0 because `ih_rb_rptr` was never initialized.

The fix is small, matches handlers that have been in this tree since
2022, and stops a real MMIO write on the retry-fault path that 7.3.6
already uses.

**YES**

 drivers/gpu/drm/amd/amdgpu/ih_v6_0.c   | 7 +++++++
 drivers/gpu/drm/amd/amdgpu/ih_v6_1.c   | 7 +++++++
 drivers/gpu/drm/amd/amdgpu/ih_v7_0.c   | 7 +++++++
 drivers/gpu/drm/amd/amdgpu/navi10_ih.c | 4 ++++
 4 files changed, 25 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/ih_v6_0.c b/drivers/gpu/drm/amd/amdgpu/ih_v6_0.c
index 535c84e55558f..275af1ebca7c5 100644
--- a/drivers/gpu/drm/amd/amdgpu/ih_v6_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/ih_v6_0.c
@@ -450,6 +450,10 @@ static u32 ih_v6_0_get_wptr(struct amdgpu_device *adev,
 	struct amdgpu_ih_regs *ih_regs;
 
 	wptr = le32_to_cpu(*ih->wptr_cpu);
+
+	if (ih == &adev->irq.ih_soft)
+		goto out;
+
 	ih_regs = &ih->ih_regs;
 
 	if (!REG_GET_FIELD(wptr, IH_RB_WPTR, RB_OVERFLOW))
@@ -525,6 +529,9 @@ static void ih_v6_0_set_rptr(struct amdgpu_device *adev,
 {
 	struct amdgpu_ih_regs *ih_regs;
 
+	if (ih == &adev->irq.ih_soft)
+		return;
+
 	if (ih->use_doorbell) {
 		/* XXX check if swapping is necessary on BE */
 		*ih->rptr_cpu = ih->rptr;
diff --git a/drivers/gpu/drm/amd/amdgpu/ih_v6_1.c b/drivers/gpu/drm/amd/amdgpu/ih_v6_1.c
index 699c274d357ec..9dbc201314108 100644
--- a/drivers/gpu/drm/amd/amdgpu/ih_v6_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/ih_v6_1.c
@@ -410,6 +410,10 @@ static u32 ih_v6_1_get_wptr(struct amdgpu_device *adev,
 	struct amdgpu_ih_regs *ih_regs;
 
 	wptr = le32_to_cpu(*ih->wptr_cpu);
+
+	if (ih == &adev->irq.ih_soft)
+		goto out;
+
 	ih_regs = &ih->ih_regs;
 
 	if (!REG_GET_FIELD(wptr, IH_RB_WPTR, RB_OVERFLOW))
@@ -481,6 +485,9 @@ static void ih_v6_1_irq_rearm(struct amdgpu_device *adev,
 static void ih_v6_1_set_rptr(struct amdgpu_device *adev,
 			       struct amdgpu_ih_ring *ih)
 {
+	if (ih == &adev->irq.ih_soft)
+		return;
+
 	struct amdgpu_ih_regs *ih_regs;
 
 	if (ih->use_doorbell) {
diff --git a/drivers/gpu/drm/amd/amdgpu/ih_v7_0.c b/drivers/gpu/drm/amd/amdgpu/ih_v7_0.c
index 6de9e87e04e1a..bd332e8cc5bf4 100644
--- a/drivers/gpu/drm/amd/amdgpu/ih_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/ih_v7_0.c
@@ -457,6 +457,10 @@ static u32 ih_v7_0_get_wptr(struct amdgpu_device *adev,
 	struct amdgpu_ih_regs *ih_regs;
 
 	wptr = le32_to_cpu(*ih->wptr_cpu);
+
+	if (ih == &adev->irq.ih_soft)
+		goto out;
+
 	ih_regs = &ih->ih_regs;
 
 	if (!REG_GET_FIELD(wptr, IH_RB_WPTR, RB_OVERFLOW))
@@ -527,6 +531,9 @@ static void ih_v7_0_set_rptr(struct amdgpu_device *adev,
 {
 	struct amdgpu_ih_regs *ih_regs;
 
+	if (ih == &adev->irq.ih_soft)
+		return;
+
 	if (ih->use_doorbell) {
 		/* XXX check if swapping is necessary on BE */
 		*ih->rptr_cpu = ih->rptr;
diff --git a/drivers/gpu/drm/amd/amdgpu/navi10_ih.c b/drivers/gpu/drm/amd/amdgpu/navi10_ih.c
index bed0eb4b6ec3b..6a6df8d76de4b 100644
--- a/drivers/gpu/drm/amd/amdgpu/navi10_ih.c
+++ b/drivers/gpu/drm/amd/amdgpu/navi10_ih.c
@@ -456,6 +456,10 @@ static u32 navi10_ih_get_wptr(struct amdgpu_device *adev,
 		 */
 		wptr = le32_to_cpu(*ih->wptr_cpu);
 
+		if (ih == &adev->irq.ih_soft)
+			goto out;
+
+
 		if (!REG_GET_FIELD(wptr, IH_RB_WPTR, RB_OVERFLOW))
 			goto out;
 	}
-- 
2.53.0

