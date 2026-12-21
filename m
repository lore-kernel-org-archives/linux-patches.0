Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875164;
	b=pX9FtRwizlYADNeq1yIowPArFJy3A7Ws9MfjJFpPT5JIVTvTjzP/iAWhpHRFIcMQ7tnV
	 aYOXbCxSVTBZYWqH1FHiFRSa4FOJzOLarVo1ekGrHAl95GeQQo8CmPO85kZdee3qP/bPA
	 Hf6PUz2I+6d9tjMGd6gRpljqMyZORfkhH5VTIAD5AodCmc78j6gpZRXAaeQFG+dfs45y5
	 2kf6BZ4TVs6VBUOXUwjp/Cv7UjyNEM/RaqBoDmCKPCmXT21QJmu4i0XkgRTET5pDJLboQ
	 TnShVwsDEJT73s1Ssbj/bJPmI/9u6dhI7+SpbN+uXfFVXuE14JY6KCx41dJfhMQ01Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=54aNHaWhf0xjaSTErD8Fp0xO462oH937QfKeJ/RcrBM=;
	b=3fcYfykfx0eyq/oHJHV6hQ2ISQWq0IE+01UuaTKt1TQ0s3Sv5Q9GoXnvVHCkymjhkHjk
	 BzLgngTPGrz6Xjm3+yH3+iwGVVxEnzYVL8LJYywmQoD6OE5CryHXsFEZpG7lLkpy/zsNu
	 GTlmhsabR5Nz9vzvmyqu0IEH10dGC+fBkWBJNef2kYL/l/3nldrLuZroGwkAS41ZKPMcd
	 8KO05SiXYm326ojmtRX7SbjcZflFylUsCXHILx3T1cpg7XlTwniqPehGLUYwVzNY5yn7n
	 Nuw1UmFsM4H3sM6ua6vAGA8Daj3iwjBAeBAgBRFNlBpAJfGbDT6MZ5DG9pKAmkLuXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMgCNOx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9035561860B4;
	Mon, 21 Dec 2026 17:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMgCNOx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE06F1F000DC;
	Mon, 21 Dec 2026 17:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875164;
	bh=54aNHaWhf0xjaSTErD8Fp0xO462oH937QfKeJ/RcrBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZMgCNOx+1jZ0Qnxxm186h8JrbWsZHPvKtnt84YiWELBOD//OaIz3uORrY11wruD0w
	 c21MKFq3OFeS28zKaeKq76UH22NnECmkp2Dh7+3YFZs9cTEpQsgc5ML9caW2K2D6kO
	 27iWNSabal8z7fB29fptoIvIHb5WWvF7iPDvDMhJLYX80xC1R3n1Aere00u2REbq/l
	 TgAV6u9kd7hATwtfMcCxutKxLZCawzblt0ht2r24pQYsGsQ4jYSA+4oBrV4QiCN+DA
	 SuakUerwJnOfafYNF5Lln7Wl2QB6EO1yfPYNvOfkB4uHgSN2T9HCPQ69D4b2KBYDya
	 hRlXvhEboECvg==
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
Subject: [PATCH AUTOSEL 7.3] drm/amdkfd: disable debug before retiring MES process context on teardown
Date: Mon, 21 Dec 2026 12:06:31 -0500
Message-ID: <20261221171316.1184659-1076-sashal@kernel.org>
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

[ Upstream commit 95263281fd7567b7c511c69a4c9d0ea7b21bb268 ]

On process teardown, kfd_process_notifier_release_internal() called
kfd_process_dequeue_from_all_devices() (which issues the MES
SET_SHADER_DEBUGGER process_ctx_flush=1 that retires the process context)
before kfd_dbg_trap_disable(). For a process under a debugger, the debug
teardown path (kfd_dbg_trap_disable -> kfd_dbg_trap_deactivate) then issues
several SET_SHADER_DEBUGGER process_ctx_flush=0 packets (reset wave launch
mode, clear debug flags, reset MES debug mode). Because those packets carry
the process_context_addr, MES re-adds the process to its scheduler list
after the flush had retired it.

Teardown then frees proc_ctx_bo, and a later MES scheduling pass dereferences
the freed process context, producing a GPUVM page fault (vmid 0, GC_UTCL2)
on the freed page. This is intermittent because it depends on an MES pass
landing on the process before its GART page is reused. It is specific to the
debugger path, where queues are added with skip_process_ctx_clear=1 so the
last REMOVE_QUEUE does not clear the context and delisting relies on the
flush.

Reorder teardown so debug is disabled first, and the process context is
flushed/retired last, so nothing re-adds the process after it is retired.
kfd_dbg_trap_disable() now runs while queues still exist, which matches the
normal live debug-disable ordering.

Signed-off-by: Alex Sierra <alex.sierra@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The v7.3.6 tree still retires the MES process context before debug
teardown, so a debugged process can be put back on the MES list and then
fault on a freed context buffer. The fix is a reorder of calls that
already exist here, and it should be backported.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/amdkfd] [disable] [turn debug off before the MES process
context is retired on teardown]

**Step 1.2**
Record: Signed-off-by: Alex Sierra <alex.sierra@amd.com>; Reviewed-by:
Felix Kuehling <felix.kuehling@amd.com> (KFD maintainer); Signed-off-by:
Alex Deucher <alexander.deucher@amd.com> (amdgpu maintainer). No Fixes:,
Reported-by:, Tested-by:, Link:, or Cc: stable. Absence of Fixes:/Cc:
stable is expected for this review and is not a negative signal.

**Step 1.3**
Record: On process teardown, `kfd_process_notifier_release_internal()`
dequeues queues (MES `SET_SHADER_DEBUGGER` with `process_ctx_flush=1`,
which retires the process context) before `kfd_dbg_trap_disable()`. For
a process under a debugger, debug deactivate then sends several
`SET_SHADER_DEBUGGER` packets with `process_ctx_flush=0`. Those packets
carry `process_context_addr`, so MES puts the process back on its
scheduler list. Teardown later frees `proc_ctx_bo`, and a later MES pass
dereferences that address. Symptom: intermittent GPUVM page fault (vmid
0, GC_UTCL2) on the freed page. Root cause stated by the author:
debugger queues are created with `skip_process_ctx_clear=1`, so the last
`REMOVE_QUEUE` does not clear the context and only the flush delists it.
No kernel version range is named.

**Step 1.4**
Record: Not a hidden bug fix. The subject and body describe a real use-
after-free of the MES process-context buffer.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/gpu/drm/amd/amdkfd/kfd_process.c`, about
+28/−16. Only `kfd_process_notifier_release_internal()` changes. Scope:
single-function reorder.

**Step 2.2**
Record: Before, the function dequeues and destroys queues, re-enables
GFXOFF, clears `p->mm`, then calls `kfd_dbg_trap_disable()` and, if this
process is a debugger, disables debug on its targets. After, both debug-
disable steps run first, while queues and `p->mm` are still valid;
dequeue, `pqm_uninit()`, the GFXOFF loop, and `p->mm = NULL` run
afterward. `mmu_notifier_put()` stays last. No new calls.

**Step 2.3**
Record: [GPU-side use-after-free / ordering bug] Dequeue’s
`amdgpu_mes_flush_shader_debugger()` sets `process_ctx_flush=1`.
`kfd_dbg_trap_deactivate()` then calls
`kfd_dbg_trap_set_wave_launch_mode()`, `kfd_dbg_trap_set_flags()`, and
`kfd_dbg_set_mes_debug_mode()`, which call
`amdgpu_mes_set_shader_debugger()` with `process_ctx_flush` clear (that
helper rejects the flush bit and tells the caller to use the flush
helper). Those packets re-register `proc_ctx_gpu_addr` after the flush.
`kfd_process_destroy_pdds()` later frees `proc_ctx_bo` from the release
workqueue. Retiring the context last closes that window.
`kfd_dbg_trap_disable()` returns immediately when `debug_trap_enabled`
is false, so non-debug processes only move a no-op ahead of the same
dequeue.

**Step 2.4**
Record: The change is obviously the ordering the in-tree MES comment
already requires: the flush must be the last `SET_SHADER_DEBUGGER`
before the context buffer is freed. It matches the live debug-disable
ioctl, which already calls `kfd_dbg_trap_disable()` while queues exist.
GFXOFF enable/disable counts are unchanged; they are only swapped
relative to debug deactivate, and the net `amdgpu_gfx_off_ctrl()` calls
are the same. `kfd_debug.c` does not read `p->mm`. Regression risk is
low and limited to the debugger teardown path.

## Phase 3: Git history

**Step 3.1**
Record: In this tree the buggy order is still present.
`kfd_dbg_trap_disable(p)` was placed after dequeue by `0ab2d7532b05a3`
(Jonathan Kim, 2023-06-09, “drm/amdkfd: prepare per-process debug enable
and disable”). The flush inside `kfd_process_dequeue_from_device()`
comes from `bd33bb1409b494` (Jonathan Kim, 2023-12-13) plus the reset-
domain lock in `d225960c2330e1` (Yunxiang Li, 2024-06-14).
`skip_process_ctx_clear` comes from `d92e55565c53ef` (Jonathan Kim,
2023-09-20). All three are ancestors of HEAD.

**Step 3.2**
Record: No Fixes: tag. The bug is the interaction of those existing
commits, not one later commit. `bd33bb1409b494` already documents the
mechanism: `SET_SHADER_DEBUGGER` leaves `process_context_addr` on the
MES list unless the driver explicitly flushes it, and a leftover address
causes a fatal memory violation after the buffer is freed. This patch
closes the remaining hole where debug teardown issues that packet after
the flush.

**Step 3.3**
Record: Recent `kfd_process.c` history (sysfs teardown, secondary
context ids, CWSR, doorbell race) does not touch this order. `git log
--grep="disable debug before retiring"` on the amdkfd path is empty.
Standalone, not a functional series. On the list it was sent as `[PATCH
3/3]` next to two unrelated patches (MES TLB invalidation pipe, MES
writeback slot). Those do not change this function.

**Step 3.4**
Record: Alex Sierra is a long-time amdkfd contributor (SVM, MQD, GC
9.5.0). This patch was reviewed by Felix Kuehling and committed by Alex
Deucher. It is in the `amd-drm-next-7.4-2026-09-10` pull, not in v7.3.6.

**Step 3.5**
Record: No prerequisite commit is missing. `kfd_dbg_trap_disable`,
`kfd_process_dequeue_from_all_devices`, `pqm_uninit`,
`amdgpu_mes_flush_shader_debugger`, `proc_ctx_bo`, and
`skip_process_ctx_clear` are all in this tree. The patch can be applied
on its own.

## Phase 4: Mailing list

**Step 4.1**
Record: The commit is not in this git object store, so `b4 dig -c` had
no hash to resolve. The submission is
https://lists.freedesktop.org/archives/amd-gfx/2026-August/151131.html
(Message-ID `20260821160821.752678-3-alexander.deucher@amd.com`,
2026-08-21). Thread neighbors are the unrelated 1/3 and 2/3 patches. No
reply, NAK, or revision is on that message. lore.kernel.org returned
403, so the freedesktop archive is the source.

**Step 4.2**
Record: Sent by Alex Deucher to amd-gfx, already carrying Felix
Kuehling’s Reviewed-by. No separate public review thread beyond that.

**Step 4.3**
Record: No Reported-by, bugzilla, or syzbot link. The failure mode is
described by the author and matches the earlier in-tree MES page-fault
fix `5b231f5bc9ff0` (also already in this tree), which logged gfxhub
vmid-0 faults when the shader debugger was enabled.

**Step 4.4**
Record: The 3/3 numbering is a maintainer batch, not a dependency chain.
This hunk does not need the other two patches.

**Step 4.5**
Record: No stable-list discussion or explicit stable nomination was
found. That is not a reason to reject it.

## Phase 5: Call chain

**Step 5.1**
Record: Only `kfd_process_notifier_release_internal()` is modified.

**Step 5.2**
Record: Callers in this tree are `kfd_process_notifier_release()` (mmu
notifier `.release`, process exit), `kfd_release()` (secondary KFD
context file close), and `kfd_cleanup_processes()` (driver unload). All
are real teardown paths.

**Step 5.3**
Record: `kfd_dbg_trap_disable()` deactivates only when runtime state is
`DEBUG_RUNTIME_STATE_ENABLED`, then drops the event file and a process
ref. Deactivate calls `resume_queues()`, clears watchpoints, resets
wave-launch mode and debug flags, and calls
`kfd_dbg_set_mes_debug_mode()` on MES devices. Dequeue calls
`process_termination()` and, when MES is on and `proc_ctx_gpu_addr` is
set, `amdgpu_mes_flush_shader_debugger()`. `proc_ctx_bo` is freed later
in `kfd_process_destroy_pdds()` from `kfd_process_wq_release()`.

**Step 5.4**
Record: Reachable from process exit of a KFD process that has the ROCm
debugger attached (`KFD_IOC_DBG_TRAP` / runtime enable) on a MES GPU
with per-VMID debug. Unprivileged users who can open `/dev/kfd` and use
the debugger can hit it. It is not a common path for processes that were
never debugged.

**Step 5.5**
Record: The same MES “flush must be last” rule is already implemented
for normal termination by `bd33bb1409b494` and
`kfd_process_dequeue_from_device()`. This commit applies that rule to
the debugger path. No second copy of the bad order remains in
`kfd_process_notifier_release_internal()`.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). The buggy sequence is at `kfd_process.c` lines 1416–1429:
dequeue, `pqm_uninit()`, GFXOFF, `p->mm = NULL`, then
`kfd_dbg_trap_disable()`. The bug has been present since the 2023 debug-
teardown and MES-flush commits, both of which are in this tree.

**Step 6.2**
Record: The pre-change function body matches the patch context. Expected
apply: clean, with a small line-number offset (local function starts at
line 1398; the submitted hunk was around 1408). No conflicting local
edit.

**Step 6.3**
Record: No other fix for this ordering is in the tree.

## Phase 7: Subsystem

**Step 7.1**
Record: [amdgpu/amdkfd, DRM compute] [IMPORTANT] for users of AMD
compute GPUs, not core kernel for everyone.

**Step 7.2**
Record: Actively maintained. The specific teardown order has been stable
since 2023–2024; this is a leftover hole, not a bug in code that only
exists in 7.4.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific and config-specific. AMD GPUs with KFD MES
enabled and per-VMID debug (current GFX11+ / CDNA parts that use MES).
Only processes that exit while the shader debugger runtime is enabled.

**Step 8.2**
Record: Trigger is process teardown under the debugger. Intermittent: an
MES scheduling pass must still reference the context before the GART
page is reused. A user who can use the KFD debugger can trigger it.
Normal non-debug exits do not send the re-adding packets.

**Step 8.3**
Record: [GPUVM page fault on vmid 0 against a freed process-context
page] [HIGH]. That is a GPU-side use-after-free of a kernel buffer. vmid
0 is the kernel GPU VM; this class of fault is what the existing in-tree
MES debugger fixes treat as fatal. It is not a host oops by itself.

**Step 8.4**
Record: Benefit is high for ROCm debugger users on MES GPUs (stops a
freed-buffer GPU fault on every such teardown). Risk is low: one
function, existing calls, no API or behavior change when debug is off.
Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: real GPU use-after-free; mechanism already documented in this tree;
fix is a small reorder; KFD and amdgpu maintainers reviewed it; all
callees exist here; non-debug processes are unchanged; it landed in 7.4
and is absent from 7.3.6.

Against: debugger-only and intermittent; no public bug report or stable
tag; firmware “re-add” behavior is not visible in C, only in the
maintainer commit and the earlier MES comment.

Unresolved: lore.kernel.org search was blocked (403). No evidence of a
NAK. Whether every vmid-0 fault escalates to a full GPU reset was not
re-proven from the fault handler; the page fault itself is what the
patch fixes.

**Step 9.2**
1. Obviously correct and tested? PASS. Reorder only; reviewed by Felix
   Kuehling; matches live debug-disable and the in-tree flush invariant.
   No separate Tested-by on the mail.
2. Fixes a real bug that affects users? PASS. Debugged KFD process exit
   on MES hardware faults on a freed context page.
3. Important? PASS. GPU-side use-after-free and vmid-0 page fault,
   severity HIGH.
4. Small and contained? PASS. One function, about 44 lines moved, no
   logic rewrite.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The pre-patch code is what v7.3.6 runs.

**Step 9.3**
Record: Not a device-ID, quirk, DT, build, or documentation exception.
It qualifies as a normal bug fix.

**Step 9.4**
Backport it to this 7.3.6 tree. The bad order is here, the helpers it
relies on are here, and the patch does not depend on the 7.4-only series
around it.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message: Alex
  Sierra author, Felix Kuehling Reviewed-by, Alex Deucher Signed-off-by;
  no Fixes/Reported-by/Cc: stable.
- [Phase 2] Read `kfd_process_notifier_release_internal()` (lines
  1398–1451), `kfd_dbg_trap_disable()` / `kfd_dbg_trap_deactivate()`
  (`kfd_debug.c`), `kfd_dbg_set_mes_debug_mode()`,
  `amdgpu_mes_set_shader_debugger()` (rejects `process_ctx_flush`),
  `amdgpu_mes_flush_shader_debugger()` (sets it),
  `kfd_process_dequeue_from_device()` (lines 84–103),
  `skip_process_ctx_clear` (dqm lines 251–254), and `proc_ctx_bo` free
  in `kfd_process_destroy_pdds()` (lines 1217–1222) called from
  `kfd_process_wq_release()`.
- [Phase 2] Confirmed `kfd_dbg_trap_disable()` returns 0 when
  `debug_trap_enabled` is false, and wave-launch mode 0 is
  `KFD_DBG_TRAP_WAVE_LAUNCH_MODE_NORMAL`.
- [Phase 3] `git blame` on the teardown block and the dequeue flush;
  `git merge-base --is-ancestor` succeeded for `0ab2d7532b05a3`,
  `bd33bb1409b494`, `d92e55565c53ef`, and `5b231f5bc9ff0`.
- [Phase 3] `git show -s` of `bd33bb1409b494` confirms MES keeps
  `process_context_addr` until an explicit flush, and a stale address is
  a fatal memory violation.
- [Phase 3] `git log --grep="disable debug before retiring" --
  drivers/gpu/drm/amd/amdkfd/` returned nothing.
- [Phase 4] Fetched https://lists.freedesktop.org/archives/amd-
  gfx/2026-August/151131.html. Thread next/previous are unrelated
  patches 2/3 and 1/3. No reply on that message. Listed in the
  2026-09-10 drm-next-7.4 pull. lore.kernel.org query returned 403. `b4
  dig` not run: no local commit object.
- [Phase 5] `git grep` callers: mmu notifier release, `kfd_release()`
  secondary context, `kfd_cleanup_processes()`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Local function matches the
  patch’s “before” text. Blob of `kfd_process.c` is
  `586a6dd53883f407c6d033bf2bcdca5677b2376b`, not the post-patch index
  `dd938788bdd9a`.
- [Phase 8] Failure mode taken from the commit and from `bd33bb1409b494`
  / `5b231f5bc9ff0` (vmid 0 gfxhub page fault). UNVERIFIED: no public
  user report counted; firmware re-add is not visible in C beyond those
  AMD descriptions.

**YES**

 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 44 +++++++++++++++---------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index bf1cd9593e31b..9ab990b0a91d1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1411,23 +1411,16 @@ void kfd_process_notifier_release_internal(struct kfd_process *p)
 		kfd_unref_process(p);
 
 	/*
-	 * Dequeue and destroy user queues, it is not safe for GPU to access
-	 * system memory after mmu release notifier callback returns because
-	 * exit_mmap free process memory afterwards.
+	 * Disable debug BEFORE dequeuing/flushing the MES process context.
+	 *
+	 * kfd_dbg_trap_disable() -> kfd_dbg_trap_deactivate() issues
+	 * SET_SHADER_DEBUGGER (process_ctx_flush=0) packets that re-add the
+	 * process to the MES scheduler list. kfd_process_dequeue_from_all_devices()
+	 * sends the process_ctx_flush=1 that retires the context. If debug
+	 * teardown ran after the dequeue, those packets would put the process
+	 * back on the MES list and, once proc_ctx_bo is freed, MES would fault
+	 * on the freed process context. Retiring the context last avoids this.
 	 */
-	kfd_process_dequeue_from_all_devices(p);
-	pqm_uninit(&p->pqm);
-
-	for (i = 0; i < p->n_pdds; i++) {
-		struct kfd_process_device *pdd = p->pdds[i];
-
-		/* re-enable GFX OFF since runtime enable with ttmp setup disabled it. */
-		if (!kfd_dbg_is_rlc_restore_supported(pdd->dev) && p->runtime_info.ttmp_setup)
-			amdgpu_gfx_off_ctrl(pdd->dev->adev, true);
-	}
-
-	/* Indicate to other users that MM is no longer valid */
-	p->mm = NULL;
 	kfd_dbg_trap_disable(p);
 
 	if (atomic_read(&p->debugged_process_count) > 0) {
@@ -1448,6 +1441,25 @@ void kfd_process_notifier_release_internal(struct kfd_process *p)
 		srcu_read_unlock(&kfd_processes_srcu, idx);
 	}
 
+	/*
+	 * Dequeue and destroy user queues, it is not safe for GPU to access
+	 * system memory after mmu release notifier callback returns because
+	 * exit_mmap free process memory afterwards.
+	 */
+	kfd_process_dequeue_from_all_devices(p);
+	pqm_uninit(&p->pqm);
+
+	for (i = 0; i < p->n_pdds; i++) {
+		struct kfd_process_device *pdd = p->pdds[i];
+
+		/* re-enable GFX OFF since runtime enable with ttmp setup disabled it. */
+		if (!kfd_dbg_is_rlc_restore_supported(pdd->dev) && p->runtime_info.ttmp_setup)
+			amdgpu_gfx_off_ctrl(pdd->dev->adev, true);
+	}
+
+	/* Indicate to other users that MM is no longer valid */
+	p->mm = NULL;
+
 	if (p->context_id == KFD_CONTEXT_ID_PRIMARY)
 		mmu_notifier_put(&p->mmu_notifier);
 }
-- 
2.53.0

