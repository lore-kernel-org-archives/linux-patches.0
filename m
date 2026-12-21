Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874391;
	b=M9u3a4ihZ95El6Tfx9Y+6nyHux2dQ4fuG2mHYsdoNqxrG/2l+vjf1ucyNmV+uKQ/uEhu
	 z6dHUlQh7jH6uMHIp7esJyMb0RUrCECeYLk6IchE2wK/EWn03tZ6TrLs7aIgS9u7XNPdf
	 BtmYMoPS+dM3yKfaU3kmcnSlL1BopUUXuz3QCgUtEiC3/qwuw84gzSk5PEsE8aX9Jxmu/
	 lwEpipp9jda1nhYuRHqiRwueIu8IjNhV33ltwtr4/ddsvd9F5eh2hOkrX46nsw4Y2Tx+4
	 LBV2WEuseDFwhESFtrLYswr25f35q7r16IeWrJtbmK01CLjXBlEJxNmDe+OUHNyKzwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/QM9CgWZ4+mdDPdaZU3vL5KZiHd/E2ejK1xDrFGgk30=;
	b=BUGlTH80CKLi0YyWBxQ19Z693TIKkEAraK7rHUoxgjXAGIHmJDexAAImEbx5nEOXS116
	 zi+dougF8cHV2X3XQvILAnCTuUo6SMv4Vs8mCFLQHnKQh/9OaGc6Sarq2kClZVTpNjxmp
	 DqtLXZzEslCdY9zuAA5C20vjhFMW/Twz7tii4D7+jdwVVCgLVJ/4dBlMK01zrVE/WDJVO
	 pcVL7b9yX2sxnzW7Y74u0slXmw91e8PeS0NoZcYtv2g3Y3OZnROaHthgNmVwpQcf/RQhK
	 0EQPAOI71YL9CZZMF0Bz13jsRv+q4l0wCtLF7R7Mbu6BNLShiTjf5VL1J2BqqyehBsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsvtdZ+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A0A609DFB2;
	Mon, 21 Dec 2026 17:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsvtdZ+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734A31F000DA;
	Mon, 21 Dec 2026 17:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874390;
	bh=/QM9CgWZ4+mdDPdaZU3vL5KZiHd/E2ejK1xDrFGgk30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PsvtdZ+UwS7raaeZ3aaX8P1KnCwKmvgbOH+2PejV71GDsNeJbZWs2C2ZoLIGMRaxv
	 vrR9HBgnvXilXKZDafsia+2dgMznR9day1csAKTJZ8utClpV/xPDbBX6h84iliZX9r
	 h/IuvHsW7i0DDIsKzZ9i3dAu9am12lF2ZCsQiaZhrC6mQqCDa5M87yYBf+MEXst/Ss
	 PKIMqGPtl9sFoxFKQXs1roC6p6gZ/yyCSfTa1TMhRHkPr2fjON+NEGyuMvMtx68vTe
	 3L+IOFsVQfse3g3CSKMf2+cs62oCyJFMnazKfMi8R1xRvI7AbliaqmwnVWtTi1Ajv8
	 JZcD6LN2TUzEw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shaoyun Liu <shaoyun.liu@amd.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: move tlb invalidation to mes sched pipe
Date: Mon, 21 Dec 2026 11:59:11 -0500
Message-ID: <20261221171316.1184659-636-sashal@kernel.org>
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

From: Shaoyun Liu <shaoyun.liu@amd.com>

[ Upstream commit 485a873e7a971b516c78fcdea17a6b0990fdcd7e ]

The heavy weight shootdown need special handling in MES sched pipe

Signed-off-by: Shaoyun Liu <shaoyun.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The buggy pipe selection is still in this 7.3.6 tree, and the change is
a small routing fix for GFX 12.1 TLB shootdown. It should be backported
here.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [drm/amdgpu] [move] TLB invalidation from the MES
KIQ pipe to the MES scheduler pipe on GFX 12.1.

**Step 1.2.** Tags present:
- Signed-off-by: Shaoyun Liu (author)
- Reviewed-by: Hawking Zhang
- Signed-off-by: Alex Deucher (amdgpu maintainer)

No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. That absence
is expected for this review and is not a negative signal. Sasha Levin’s
sign-off is ignored.

**Step 1.3.** Record: Heavyweight GPU TLB shootdown on GFX 12.1 must be
handled by the MES scheduler pipe. The message does not include a stack
trace, oops, or version range. The inline comment says
`MES_MISC_OP_WRM_REG_WR_WAIT` is the TLB-invalidation op and must use
the scheduler pipe on gfx_12_1.

**Step 1.4.** Record: This is a hidden correctness fix. “Need special
handling” means the current pipe is the wrong firmware queue for that
operation.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/gpu/drm/amd/amdgpu/mes_v12_1.c` only.
About +3/−2. Functions: `mes_v12_1_misc_op`, `mes_v12_1_inv_tlbs_pasid`.
Single-file surgical change.

**Step 2.2.**
- `mes_v12_1_misc_op`: with unified MES, every misc op was sent to
  `AMDGPU_MES_KIQ_PIPE`. After the change, `MES_MISC_OP_WRM_REG_WR_WAIT`
  stays on `AMDGPU_MES_SCHED_PIPE`. Other ops still use KIQ.
  `MES_MISC_OP_SET_SHADER_DEBUGGER` already forces the scheduler pipe
  later in the switch.
- `mes_v12_1_inv_tlbs_pasid`: the `MES_SCH_API_INV_TLBS` packet was
  submitted on `AMDGPU_MES_KIQ_PIPE`. It is now submitted on
  `AMDGPU_MES_SCHED_PIPE`. The coop-mode master-XCC lookup already
  indexed `MES_PIPE_INST(xcc_id, AMDGPU_MES_SCHED_PIPE)`, so the submit
  pipe now matches that index.

**Step 2.3.** Record: Logic/hardware-routing fix. GFX 12.1 TLB
invalidation (register write-wait shootdown and the PASID `INV_TLBS`
API) was queued to the KIQ pipe. Firmware requires the scheduler pipe
for heavyweight shootdown (`flush_type` 2 in `struct INV_TLBS`).

**Step 2.4.** Record: The change is minimal and matches an existing
exception in the same function. It does not change the packet contents,
only the destination ring. Regression risk is low: the scheduler pipe
already executes these ops when unified MES is off, and this file is
only installed for GC 12.1.0. Side effect: `amdgpu_mes_hdp_flush()` also
uses `WRM_REG_WR_WAIT`, so HDP flush moves to the scheduler pipe as
well. That matches the readiness check in `amdgpu_kiq_hdp_flush()`,
which already tests `mes.ring[0]` (scheduler pipe).

## Phase 3: Git history

**Step 3.1.** Record: `git blame` shows the misc-op KIQ choice comes
from `e220edf2d6fd6d` (“drm/amdgpu/mes_v12_1: initial support”,
committed 2025-12-08). The `INV_TLBS` KIQ submit comes from
`d0c989a0aad3f` (“Use the MES INV_TLBS API for tlb invalidation on
gfx12_1”, committed 2026-01-05). Both are ancestors of HEAD.

**Step 3.2.** No Fixes: tag. The introducing commits are in this tree
(`git merge-base --is-ancestor` succeeded for both).

**Step 3.3.** Recent history on this file includes `6a42895ac1b71`,
which intentionally used KIQ (pipe 1) to distribute invalidations across
XCCs. This commit moves the heavyweight path back to the scheduler pipe.
It does not depend on that distribution change; it only replaces the
pipe argument. Standalone, not “patch X/Y” in the subject. A same-day
mail batch also contained an unrelated writeback-slot fix and a KFD
teardown fix; neither is a prerequisite.

**Step 3.4.** Shaoyun Liu wrote the GFX 12.1 `INV_TLBS` support and the
XCC distribution change. Hawking Zhang reviewed the original MES 12.1
bring-up and this patch. Alex Deucher committed it.

**Step 3.5.** No referenced prerequisite. `MES_MISC_OP_WRM_REG_WR_WAIT`,
`AMDGPU_MES_SCHED_PIPE`, and
`mes_v12_1_submit_pkt_and_poll_completion()` all exist here. The patch
is standalone.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig` against the related in-tree commit failed (lore
returned an error). Lore search via fetch returned 403. A web mirror of
the 2026-08-21 submission by Alex Deucher shows the same diff, the same
Reviewed-by, and no replies, NAKs, or later revisions. The committed
text is the submitted text.

**Step 4.2.** Recipients could not be retrieved (`b4 dig -w` needs the
commit object; this commit is not in the tree). The sign-off chain is
author, Hawking Zhang, Alex Deucher.

**Step 4.3.** No bug-report Link or Reported-by. No syzbot report.

**Step 4.4.** The mirror grouped this with two unrelated patches sent
the same day. This change does not depend on them.

**Step 4.5.** No stable-list discussion found. Lore stable search was
not possible (lore fetch failed).

## Phase 5: Call paths

**Step 5.1.** Functions changed: `mes_v12_1_misc_op`,
`mes_v12_1_inv_tlbs_pasid`.

**Step 5.2.** `misc_op` is `mes_v12_1_funcs.misc_op`.
`MES_MISC_OP_WRM_REG_WR_WAIT` is issued by
`amdgpu_mes_reg_write_reg_wait()`, used by:
- `amdgpu_gmc_fw_reg_write_reg_wait()` → `gmc_v12_1_flush_gpu_tlb()`
  (VMID TLB flush, invalidate engine 17)
- `amdgpu_mes_hdp_flush()` → `amdgpu_kiq_hdp_flush()`

`invalidate_tlbs_pasid` is called from `gmc_v12_1_flush_gpu_tlb_pasid()`
when unified MES is on, `mes.ring[0]` is ready, and scheduler firmware
is at least 0x6f. That GMC hook is `amdgpu_gmc_flush_gpu_tlb_pasid()`,
used by `amdgpu_vm_flush_compute_tlb()` and `amdgpu_tlb_fence_work()`.

**Step 5.3.** Both paths end in
`mes_v12_1_submit_pkt_and_poll_completion()`, which waits up to 2100 ms
and logs `MES(%d, %d) failed to respond` on timeout.
`gmc_v12_1_flush_gpu_tlb_pasid()` ignores the return value.

**Step 5.4.** Reachable from GPU VM use. `amdgpu_tlb_fence_work()`
passes `flush_type` 2. `struct INV_TLBS` documents that as heavyweight.
`amdgpu_uni_mes` defaults to 1, and GC 12.1.0 sets `enable_uni_mes` from
that, so the KIQ route is the default. Any process that can submit GPU
work can hit a TLB flush. Not an unprivileged host-kernel privilege
escalation; it is the normal GPU map/unmap path.

**Step 5.5.** `mes_v12_0_inv_tlbs_pasid()` still submits to KIQ. The
comment limits the requirement to gfx_12_1, and this file is only bound
for `IP_VERSION(12, 1, 0)`. No sibling change is required for this tree.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (Makefile 7.3.6,
tagged 2026-11-23). `mes_v12_1.c` is present. Lines 577–580 still send
every unified-MES misc op to KIQ. Line 969 still submits `INV_TLBS` to
KIQ. The bug is in this tree. It arrived with MES 12.1 (December 2025)
and the `INV_TLBS` API (January 2026), both before 7.3.

**Step 6.2.** The pre-change lines match the patch. Expected to apply
cleanly, possibly with a small line-number offset. No conflicting local
edit.

**Step 6.3.** `git log --grep` on this file found no earlier “move tlb
invalidation to mes sched pipe”. The bug is still unfixed here.

## Phase 7: Subsystem

**Step 7.1.** Record: DRM amdgpu, GFX 12.1 MES / GPU VM. Important for
users of that GPU, peripheral relative to the whole kernel.

**Step 7.2.** The file is actively changing (MES 12.1 is new and still
being corrected). The bug is in code that already shipped in 7.3, not in
a subsystem this tree lacks.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific. GC 12.1.0 with unified MES, which
is the default (`amdgpu_uni_mes = 1`).

**Step 8.2.** Trigger: GPU VM TLB flush, including heavyweight
`flush_type` 2 from the TLB fence worker, and the register shootdown in
`gmc_v12_1_flush_gpu_tlb()`. Common for GFX 12.1 clients. A local user
with access to the render node can hit it.

**Step 8.3.** Record: If the KIQ pipe does not complete the shootdown,
the submit helper times out after 2.1 s and the PASID caller drops the
error, so the flush does not happen. A skipped heavyweight TLB
invalidation leaves stale GPU translations (GPU faults or wrong GPU
memory access). The commit text does not include a captured oops; the
severity follows from the path, not from a filed crash. Severity: HIGH.

**Step 8.4.** Benefit is high for GFX 12.1 users on this tree: default
configuration, VM flush path, wrong firmware queue. Risk is low: two
call sites, no new API, no lock or data-structure change, scheduler pipe
already implements these packets. Benefit outweighs risk.

## Phase 9: Synthesis

For backporting: the wrong pipe is on the default GFX 12.1 TLB flush
path; heavyweight flush type 2 is a real caller; failure is a timed-out
or skipped shootdown; the fix is three lines, maintainer-reviewed, and
matches code already in 7.3.6.

Against: no public crash report; the exact firmware failure string is
not in the message; HDP flush moves with the same opcode; scheduler-pipe
latency can increase versus the old KIQ shortcut. None of that makes the
current routing correct.

Stable checklist:
1. Obviously correct and tested: PASS. Pipe-only change, reviewed by
   Hawking Zhang, applied by Alex Deucher. The firmware constraint
   itself is the vendor statement, not something re-derived here.
2. Fixes a real bug that affects users: PASS. Default unified MES on GC
   12.1.0 queues heavyweight shootdown to KIQ.
3. Important: PASS. Failed TLB invalidation on a GPU VM path (HIGH).
4. Small and contained: PASS. One file, two sites.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. Pre-image matches.

Exception category: hardware/firmware routing workaround in an existing
driver, not a new device ID or DT change. It still qualifies as a bugfix
under the normal rules.

## Verification

- [Phase 1] Subject and body parsed from the candidate. Tags: Liu,
  Hawking Zhang, Alex Deucher. No Fixes, Reported-by, or stable Cc.
- [Phase 2] Diff is the `enable_uni_mes` condition in
  `mes_v12_1_misc_op` plus `AMDGPU_MES_KIQ_PIPE` →
  `AMDGPU_MES_SCHED_PIPE` in `mes_v12_1_inv_tlbs_pasid`. Current file
  still has the old lines at 577–580 and 969.
- [Phase 2] `MES_MISC_OP_SET_SHADER_DEBUGGER` already overrides `pipe`
  to the scheduler pipe at line 631.
- [Phase 3] Blame: misc-op pipe from `e220edf2d6fd6d`; `INV_TLBS` KIQ
  submit from `d0c989a0aad3f`. Both are ancestors of HEAD.
- [Phase 3] `git log --oneline` on `mes_v12_1.c` shows no prior copy of
  this fix. `6a42895ac1b71` is the earlier “use KIQ to distribute
  inv_tlbs” change and is already in the tree.
- [Phase 4] `b4 dig -c d0c989a0aad3f` failed: lore server error. Lore
  URL fetch returned 403. Web mirror of the 2026-08-21 posting shows
  this diff, Reviewed-by Hawking Zhang, and no discussion. UNVERIFIED:
  full lore recipient list and any stable-list thread.
- [Phase 5] `amdgpu_uni_mes` defaults to 1 (`amdgpu_drv.c`). GC 12.1.0
  sets `enable_uni_mes` in `amdgpu_discovery_set_mes_ip_blocks()`.
- [Phase 5] `amdgpu_tlb_fence_work()` calls
  `amdgpu_gmc_flush_gpu_tlb_pasid(..., flush_type=2, ...)`.
  `mes_v12_api_def.h` defines flush type 2 as heavyweight.
- [Phase 5] `gmc_v12_1_flush_gpu_tlb_pasid()` calls
  `invalidate_tlbs_pasid` only when unified MES is on and `mes.ring[0]`
  is ready, but the implementation submits to KIQ (`AMDGPU_MES_PIPE_1`).
  `AMDGPU_MES_SCHED_PIPE` is pipe 0.
- [Phase 5] Timeout path in `mes_v12_1_submit_pkt_and_poll_completion()`
  is 2100 ms, then `-ETIMEDOUT`. The PASID caller ignores the return.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Blob of `mes_v12_1.c` is
  `f1098118d5c05d…`, not the patch’s pre-image, but the changed
  statements match. Bug present; fix absent.
- [Phase 8] Affected population is GC 12.1.0 with unified MES. Exact
  oops text from a user report: UNVERIFIED. That did not decide the
  verdict; the mis-routed heavyweight shootdown on the default path did.

The patch corrects GFX 12.1 TLB shootdown routing on the default
unified-MES path, is limited to code this tree already has, and is small
enough to take.

**YES**

 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index 6e8a1c8587921..86faa64a7c6a1 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -566,7 +566,8 @@ static int mes_v12_1_misc_op(struct amdgpu_mes *mes,
 	union MESAPI__MISC misc_pkt;
 	int pipe;
 
-	if (mes->adev->enable_uni_mes)
+	/*OP_WRM_REG_WR_WAIT is used to do tlb invalidation which need to be handled in sched pipe for gfx_12_1.*/
+	if (mes->adev->enable_uni_mes && input->op != MES_MISC_OP_WRM_REG_WR_WAIT)
 		pipe = AMDGPU_MES_KIQ_PIPE;
 	else
 		pipe = AMDGPU_MES_SCHED_PIPE;
@@ -960,7 +961,7 @@ static int mes_v12_1_inv_tlbs_pasid(struct amdgpu_mes *mes,
 	if (ret < 0)
 		return -EINVAL;
 	mes_inv_tlbs.invalidate_tlbs.hub_id = ret;
-	return mes_v12_1_submit_pkt_and_poll_completion(mes, xcc_id, AMDGPU_MES_KIQ_PIPE,
+	return mes_v12_1_submit_pkt_and_poll_completion(mes, xcc_id, AMDGPU_MES_SCHED_PIPE,
 			&mes_inv_tlbs, sizeof(mes_inv_tlbs),
 			offsetof(union MESAPI__INV_TLBS, api_status));
 
-- 
2.53.0

