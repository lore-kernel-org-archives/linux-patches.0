Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874164;
	b=nxiIogB3iuv5rvWmqkaMZoTF7Dbz1Mpp467uG+utkUIHAcwpUaoVHQx/DWBfUN5iIEFN
	 uu7NtbdoNz9wl+haBulzETdRNSpZLUkl2WAhUB2CAEaocxOu5Ewe2fZ8cG5RSEGIToVg9
	 P4bFu/+nBDYHNTqHuEETGbKuxnAS0iCwRYpv2UWyVsGlSXcWp6tlB0Lne8JxHFFZH1l0n
	 PS0Z7CO+Pj+vJFacglNvB/5DMk+hBTsLQVrtdrBSSiMwre7Z40WNlZM93y8v8rfKOJMAa
	 7Pr+hDInzzj9ML1Hy8WdLZHTA5TWY+X25H//6/f9k3S5JfscOPWFqp5rPDy97L2XJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cdYLhofMm76c9ZNdWJ2+RYIuuK7sNAa3d0/CYdvetLs=;
	b=ziYeEe8Ywv3DroGxdvHTIUX8kuXNBMBxF2xDawRC28WEnvPojQVvgmGP5V/narq3Bvvq
	 zZCycw1Vrfn52OZGL+e66HdtkhtjjREt6qQY6H0mDPWWjGv+1cdayg+eYnO2DXtX0uZ5W
	 0ahoQ6w710IRJqYIEQxCaksKkcUzhAdmDFe9EhcxMM2kn7jBVMVhyg4ONUtlSlz6wQrlu
	 kATlVJT8MczI91mu/uytR1VMzNyvEzeWM3wuTBnAXe1QxAmakUHRpf64THHE+0r7nOJU/
	 tlNPikVm6l9J7qUthcul6Hd0nTs+KjqTrxWc8BJCBdHPQz2MmZ9opypwisw78NlXj8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiiZKoSJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C6960EE554;
	Mon, 21 Dec 2026 17:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiiZKoSJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BAE61F000E7;
	Mon, 21 Dec 2026 17:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874163;
	bh=cdYLhofMm76c9ZNdWJ2+RYIuuK7sNAa3d0/CYdvetLs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aiiZKoSJ0tmawtQ+214UjkVMjCaGu7hRZQQzbCWLGke3Gjzpj6Ixret2swmH9h+7+
	 fY9RSS4eaGI7Y41LRN1ZSPNdRPj+xOIOcM5PJq816Mw3+rRBBduoNZk4ei0zrLS5u/
	 UsvpNNdraCmqbkbtOxm1Fv38yu7lOCrGqjj8+Qz6uRNjVi8yoeogt40/75kOII0lyi
	 Uoh+gQ1fa0TZGzXU+S/TVW7rWuEib0fkYgb0M19glGjSwoPbWYHPcuVcUo6GxvR3Fa
	 5CWKCkUB07HB/SQmfwTZuHphLLkpEZbl1Ywa6Bmxlzf2zCG1AjYeDnAD2g9bKJHifd
	 Eq0f6k919LNwA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xiang Liu <xiang.liu@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/ras: record the fatal state on every device of the hive
Date: Mon, 21 Dec 2026 11:57:08 -0500
Message-ID: <20261221171316.1184659-513-sashal@kernel.org>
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

[ Upstream commit 0ce46e5478313690f310493c8b6d4f33ea033381 ]

The fatal error interrupt is broadcast to every device of the hive and
they all race for amdgpu_ras_global_ras_isr(), which hands -EBUSY to
everyone but the winner. Treating that as a failure returns before the
device is marked, so seven devices out of eight are left without their
fatal and SRAM ECC state, the one that actually logged the error among
them. KFD then tells the processes on those devices that the reset was
a plain hang.

-EBUSY only means the reset has already been asked for. Record the
state anyway and leave the request to the winner.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checkout is Linux 7.3.6. The hive fatal-error path is present and
still returns on `-EBUSY` before the device is marked, so this fix
belongs in this tree.

## Phase 1: Commit message forensics

**Record:** [drm/amd/ras] [record] fatal and SRAM ECC state on every
XGMI hive device that sees the broadcast fatal interrupt, not only the
device that wins `amdgpu_ras_global_ras_isr()`.

**Tags:**
- Signed-off-by: Xiang Liu \<xiang.liu@amd.com\> (author)
- Reviewed-by: Hawking Zhang \<Hawking.Zhang@amd.com\> (AMD RAS
  reviewer)
- Signed-off-by: Alex Deucher \<alexander.deucher@amd.com\> (amdgpu
  maintainer)
- No Fixes:, Reported-by:, Tested-by:, Cc: stable, or Link: tags. That
  absence is expected for this review.

**Bug as described:** A fatal error interrupt is broadcast to every GPU
in an XGMI hive. The devices race in `amdgpu_ras_global_ras_isr()`. Only
the winner continues. Everyone else gets `-EBUSY`. Treating `-EBUSY` as
failure returns before that device records fatal and SRAM ECC state, so
on an 8-GPU hive seven devices are unmarked. KFD then reports the reset
to processes on those devices as a plain GPU hang.

**Root cause given by the author:** `-EBUSY` only means the reset was
already requested. The loser still has to record that it saw the error,
and must not issue another reset.

**Hidden bug fix?** No. The subject and body describe a real mishandled
error path, not a cleanup.

## Phase 2: Diff analysis

**Record:** One file,
`drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c`. About +6 lines in
`amdgpu_ras_sys_detect_fatal_event()`. Single-function change.

**Before:** any non-zero return from `amdgpu_ras_global_ras_isr()` is
returned immediately.

**After:** on that failure the device still calls
`kgd2kfd_set_sram_ecc_flag()` and `amdgpu_ras_set_fed(adev, true)`.
`-EBUSY` is converted to success so the caller does not treat it as a
hard failure. Any other error is still returned after the flags are set.
The success path (log the uncorrectable error, then
`amdgpu_ras_process_handle_unexpected_interrupt()`) is unchanged, so
only the winner requests the reset.

**Bug category:** logic / error-path correctness on a fatal hardware
interrupt. The loser skips both the KFD SRAM ECC flag and the FED (fatal
error detected) bit.

**Fix quality:** The change matches the ISR contract in this tree.
`amdgpu_ras_global_ras_isr()` returns `0` only for the device that wins
the `atomic_cmpxchg` on `amdgpu_ras_in_intr` while unified RAS is
enabled, and `-EBUSY` otherwise. Marking the device and not requesting a
second reset is the right split. `kgd2kfd_set_sram_ecc_flag()` already
ignores a NULL `kfd`. `amdgpu_ras_set_fed()` is idempotent (`set_bit`).
Regression risk is low: no new lock, no second reset, no API change. The
patch also sets the flags for any non-`-EBUSY` error; this ISR does not
return any other code.

## Phase 3: Git history

**Record:** The early return was added by `408bd841ad24f` ("drm/amdgpu:
Improve ras fatal error handling function", YiPeng Chai, committed
2025-10-20). That commit is an ancestor of HEAD. The handler itself came
from `ffdab7f4e5707` (2025-10-13). Both are in this tree.

There is no Fixes: tag. The upstream commit is `0ce46e547831` (Xiang
Liu, 2026-08-24; committed by Alex Deucher 2026-08-25). `git merge-base
--is-ancestor` says it is not in this tree.

It is the second of two same-day commits. The parent, `61ed5cff46f4`
("drm/amd/ras: tell KFD the reset came from an ECC error"), adds
`kgd2kfd_set_sram_ecc_flag()` on the winner path inside
`amdgpu_ras_process_handle_unexpected_interrupt()` and on the poison-
consumption path. That parent is also not in this tree. This patch does
not call any symbol introduced by it. Both helpers already exist here.
Later history of `amdgpu_ras_sys.c` on mainline has no follow-up that
reverts or repairs this change.

The author is an AMD RAS developer. Hawking Zhang reviewed it and Alex
Deucher applied it. Recent Xiang Liu commits in this tree are other RAS
correctness fixes (CPER severity, bad-page records, SMU EEPROM
decoding).

**Standalone?** The added calls compile and run without `61ed5cff46f4`.
What that parent changes is the winner: in mainline the winner sets the
SRAM ECC flag inside `amdgpu_ras_process_handle_unexpected_interrupt()`;
in 7.3.6 that function only sets FED and requests the reset. After this
patch alone, hive losers report ECC and the winner still reports a hang.
That is incomplete relative to mainline, and it is not a regression on
the winner. The loser path this commit adds is the same one mainline
runs.

## Phase 4: Mailing list and external research

**Record:** `b4 dig` cannot be used because `0ce46e547831` is not in
this repository. lore.kernel.org and git.kernel.org returned an Anubis
challenge (403). Patchwork's search API did not return this series.

GitHub has the commit in torvalds/linux: https://github.com/torvalds/lin
ux/commit/0ce46e5478313690f310493c8b6d4f33ea033381. The GitHub commit
has no review comments. The Reviewed-by and maintainer Sign-off are only
in the message. No NAK was found. No stable nomination was found. The
thread itself is unverified.

Upstream `amdgpu_ras_process_handle_unexpected_interrupt()` at that
commit is:

```c
kgd2kfd_set_sram_ecc_flag(adev->kfd.dev);
amdgpu_ras_set_fed(adev, true);
return amdgpu_ras_mgr_reset_gpu(adev, AMDGPU_RAS_GPU_RESET_MODE1_RESET);
```

This tree's copy does not have the `kgd2kfd_set_sram_ecc_flag()` line.
That is why the commit message can say the device that logged the error
already has SRAM ECC state, and this tree cannot.

## Phase 5: Code semantic analysis

**Record:** Modified function: `amdgpu_ras_sys_detect_fatal_event()`.

**Callers:** only `amdgpu_ras_sys_event_notifier()` for
`RAS_EVENT_ID__FATAL_ERROR_DETECTED`. That notifier is
`ras_core_event_notify()` → `ras_core_handle_fatal_error()` → NBIO 7.9
`nbio_v7_9_handle_ras_err_event_athub_intr_no_bifring()` when the ATHUB
fatal status bit is set. `ras_nbio_handle_irq_error()` ignores that
function's return value, so changing `-EBUSY` to `0` does not skip the
interrupt ack or start extra work.

**Callees on the new path:** `kgd2kfd_set_sram_ecc_flag()` (`atomic_inc`
of `kfd->nodes[0]->sram_ecc_flag`, NULL-`kfd` safe) and
`amdgpu_ras_set_fed()` (sets `AMDGPU_RAS_BLOCK__LAST` in
`ras_err_state`).

**Reachability:** Hardware interrupt, not a syscall. Unified RAS is
turned on by default for MP0 13.0.6, 13.0.12, and 13.0.14
(`amdgpu_ras_mgr_sw_init()`), which are the MI300-class parts that use
this NBIO 7.9 handler. An unprivileged user cannot inject the interrupt.
Processes on those GPUs consume the result.

**Who reads the flags:** `kfd_signal_reset_event()` chooses
`KFD_HW_EXCEPTION_ECC` versus `KFD_HW_EXCEPTION_GPU_HANG` from
`sram_ecc_flag`, and delivers the memory-exception event only for ECC.
It runs from `kgd2kfd_pre_reset()` during GPU reset, which is after the
interrupt handlers. `amdgpu_amdkfd_is_fed()` backs
`amdkfd_fence_wait_timeout()` and `kq_submit_packet()`, which return
`-EIO` immediately once FED is set instead of waiting out a fence
timeout. Recovery later calls `amdgpu_ras_set_fed_all()` if any hive
member is already FED, so losers do eventually get FED, but only when
the recovery work runs. They never get `sram_ecc_flag` on this path
today.

`kgd2kfd_set_sram_ecc_flag()` still updates only `nodes[0]`. That
limitation is pre-existing and shared with the GFX, UMC, and SDMA
callbacks.

## Phase 6: This tree

**Record:** `git describe HEAD` is `v7.3.6` (Makefile `7.3.6`, released
2026-11-23; v7.3 tagged 2026-10-18).

The buggy function is in
`drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c` lines 35–37 and still
returns immediately on any ISR error. The bug has been in the tree since
`408bd841ad24f` (2025-10-20), which is before this series branched.

`git merge-base --is-ancestor 0ce46e547831 HEAD` fails. No other commit
in this file records fatal state on the `-EBUSY` path.

**Backport:** The function being changed matches the pre-patch body. The
upstream hunk's context includes `kgd2kfd_set_sram_ecc_flag()` in
`amdgpu_ras_sys_poison_consumption_event()`, which `61ed5cff46f4` added
and this tree does not have. A blind `git am` of the whole hunk will not
apply. The real edit is six lines in a function that otherwise matches,
so it needs a trivial context adjustment, not a rewrite.

## Phase 7: Subsystem

**Record:** AMDGPU RAS / KFD, driver-specific but on the datacenter GPU
fatal-error path. Criticality: IMPORTANT for MI300-class XGMI hives,
peripheral for everyone else. The RAS manager is actively developed;
this bug was introduced with the "handle only the first interrupt"
change and left the other devices unmarked.

## Phase 8: Impact and risk

**Who:** Users of unified-RAS AMD GPUs in an XGMI hive (the 8-GPU case
the commit describes). Single-GPU and non-uniras boards do not take this
notifier.

**Trigger:** A real uncorrectable fatal ATHUB interrupt broadcast to the
hive. Not every boot. When it happens, every device but one hits this
path.

**Failure mode:** Not an oops. KFD tells userspace the reset was
`KFD_HW_EXCEPTION_GPU_HANG` and skips the SRAM ECC memory-exception
event, so the runtime can keep running a workload that just took an
uncorrectable error. Until recovery starts, the other GPUs also do not
have FED set, so KFD fence waits and kernel-queue submits do not fail
fast. Severity: HIGH.

**Benefit:** High for those hive resets. The flags are set in the
interrupt handler, before `kgd2kfd_pre_reset()` signals userspace, and
the winner remains the only device that requests the reset.

**Risk:** Low. Six lines, existing helpers, no new lock or API. The
winner path is untouched. The unfixed gap is that the winning device
still will not raise the SRAM ECC flag until `61ed5cff46f4` is also
applied. That does not make this change unsafe.

## Phase 9: Synthesis

**For:** The bug is real in this tree and was introduced here. Losers
skip the state KFD and the FED checks consume. The fix is small, uses
helpers that already exist, does not request a second reset, and was
reviewed by Hawking Zhang and applied by the amdgpu maintainer. Mainline
has had it since August 2026 with no follow-up fix.

**Against:** It is half of a two-commit series. Without `61ed5cff46f4`,
the device that actually logged the error still reports a hang. The
patch context does not apply cleanly because of that parent's poison-
path line. Mailing-list discussion could not be read. No syzbot report
and no crash.

**Stable checklist:**
1. Obviously correct and tested? PASS. The `-EBUSY` split matches this
   tree's ISR. Maintainer-applied in mainline.
2. Fixes a real bug that affects users? PASS. Hive GPUs report a fatal
   ECC reset as a hang.
3. Important? PASS. Wrong fatal-error notification and a delayed FED bit
   on the other GPUs. HIGH, not a panic.
4. Small and contained? PASS. One function, about six lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS with a trivial context edit. The target
   function matches.

**Exception category:** None. This is a bug fix, not a device ID, quirk,
DT, or build fix.

This should be backported to 7.3.6. The same-day parent that marks the
winning device is a separate fix and is also absent here; this commit
does not depend on it to compile or to correct the devices that
currently return `-EBUSY`.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message: author
  Xiang Liu, Reviewed-by Hawking Zhang, Sign-off Alex Deucher; no Fixes,
  Reported-by, Cc: stable, or Link
- [Phase 2] Local `amdgpu_ras_sys_detect_fatal_event()` returns
  immediately when `amdgpu_ras_global_ras_isr()` is non-zero (lines
  35–37)
- [Phase 2] `amdgpu_ras_global_ras_isr()` returns 0 only for the uniras
  winner of `atomic_cmpxchg(&amdgpu_ras_in_intr, 0, 1)`, otherwise
  `-EBUSY` (`amdgpu_ras.c` 4153–4174)
- [Phase 2] Local `amdgpu_ras_process_handle_unexpected_interrupt()`
  sets FED and requests one mode-1 reset; it does not set the SRAM ECC
  flag
- [Phase 3] `git blame` on the early return: `408bd841ad24f`, committed
  2025-10-20; `git merge-base --is-ancestor` confirms it is in HEAD
- [Phase 3] `git merge-base --is-ancestor 0ce46e547831 HEAD` exits 1;
  same for parent `61ed5cff46f4`
- [Phase 3] GitHub commit `0ce46e547831` matches this diff; its parent
  adds the winner-path `kgd2kfd_set_sram_ecc_flag()` and is not in this
  tree
- [Phase 4] lore.kernel.org and git.kernel.org blocked by Anubis; `b4
  dig` not usable without the commit object; GitHub commit comment_count
  is 0
- [Phase 4] UNVERIFIED: full mailing-list thread, any NAK, and any
  stable nomination beyond the commit tags
- [Phase 5] Caller chain: NBIO 7.9 ATHUB fatal IRQ →
  `ras_core_handle_fatal_error()` → notifier →
  `amdgpu_ras_sys_detect_fatal_event()`; `ras_nbio_handle_irq_error()`
  ignores the return value
- [Phase 5] `kfd_signal_reset_event()` selects ECC vs hang from
  `sram_ecc_flag` and is called from `kgd2kfd_pre_reset()`
- [Phase 5] `amdgpu_ras_do_recovery()` propagates FED to the hive only
  after recovery work starts, which is why the IRQ-time flag still
  matters
- [Phase 6] `git describe HEAD` is `v7.3.6`; Makefile
  VERSION/PATCHLEVEL/SUBLEVEL are 7/3/6
- [Phase 6] Unified RAS is enabled for MP0 13.0.6, 13.0.12, and 13.0.14
  in `amdgpu_ras_mgr_sw_init()`
- [Phase 6] `amdgpu.h` includes `amdgpu_amdkfd.h`, so
  `kgd2kfd_set_sram_ecc_flag()` and `amdgpu_ras_set_fed()` are both
  visible to this file
- [Phase 8] Failure mode is a misreported fatal ECC reset and a late FED
  bit, severity HIGH, not a kernel oops

**YES**

 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index 45d0cc8cda85e..0026fde03b6c9 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -33,8 +33,14 @@ static int amdgpu_ras_sys_detect_fatal_event(struct ras_core_context *ras_core,
 	uint64_t seq_no;
 
 	ret = amdgpu_ras_global_ras_isr(adev);
-	if (ret)
-		return ret;
+	if (ret) {
+		/* Another device of the hive already asked for the reset, this
+		 * one still has to record that it saw the error.
+		 */
+		kgd2kfd_set_sram_ecc_flag(adev->kfd.dev);
+		amdgpu_ras_set_fed(adev, true);
+		return ret == -EBUSY ? 0 : ret;
+	}
 
 	seq_no = amdgpu_ras_mgr_gen_ras_event_seqno(adev, RAS_SEQNO_TYPE_UE);
 	RAS_DEV_INFO(adev,
-- 
2.53.0

