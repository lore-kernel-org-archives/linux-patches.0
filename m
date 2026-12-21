Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875150;
	b=GTMLrkF5DNPWvvinzD1z9gx7pMxpgK+c4TD9SswtCFAdaLJloEGSJNEe2WnPhsTjyb5h
	 cF304O2EkihXn0Lpl4LE0EO7opWJSwSv5d8epDUdBv96LPQCNq3COufUu9ZPaBeFZQ/59
	 WAwHvbdDjWyCHt2mTwtuTC3XP6EIrllOyvtHyn8PUHVYS1Q/JTBvpPU9+pUhkQaM/ZN46
	 sF7jZA547+5hNFIjUIy5u4OB3L2obtnuXNfWDzJTK6MllqsSXRVmmVIpVlMhAKZPl1Fli
	 JGsszJeOcwYRX+RrRhgBTw1jWId9BSN7PR6NhURkzGpeAqlry5xPKjZvMSRv3NNni1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZWQpJd11cObMWnw8gzoMH0p7Wlrr3m7rj2WXSzSr3+M=;
	b=wr56hwTfOucQq/QeoKioInJ2jxRFKTTPNTiXP+8Cj0k1YOaWMnncduDRCpltYONZbucm
	 gjxk79Nqx7qtNu36tJwCUx82LZQT7l6+mUdeGiDygiKeTHsJMfMaXxMGZJffYJ4YIPhgk
	 JS58zo9iLEtaKmvK1iaGLByXgNuHXW1R0vhSLnz3Ym7ElxmohOSQ9rJ7My8FltNqTwKDl
	 MnRnEOb1Kh9nhMCDsDgZn5leTwYeDCJsuxHwPqS0OjodRRxOThxNRD4HRqCr2UZ/K+kEo
	 YIE9V0MpV/iTm36G5I4n7+kI6PiZfRSuczDf8rvmkJnlfF5W4mAIafeqxo5yGB3Notw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMK5XPp7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37E5608A21E;
	Mon, 21 Dec 2026 17:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMK5XPp7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8921F000E4;
	Mon, 21 Dec 2026 17:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875150;
	bh=ZWQpJd11cObMWnw8gzoMH0p7Wlrr3m7rj2WXSzSr3+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PMK5XPp7hGWUTzLLWhtc2ppgFTKkGq2ttl2qYGdHpn9jCegdDujF8WvSXSAhSOgRj
	 /0Wm+/3tG5BN9aerz9n8qRGz55czGl8qITxtst3OkMOg2/xy5bOAgofpiJnGJ4LCL1
	 r5kvMQpfZ26LPsC6Z1FssLo6Ki+1cWnbFIPZ9nV4YevzdIxZsw8bMAi5H0IN7G7nVc
	 c5pBYn2S8wor+Sj4yjGr2jsJUqEJSfQt/aMMrHzh56qe3/mcTHrY97y6ZVdxu9jLJC
	 r9P/oxbeUu8+HQ+jGxRJiGxWrvA71ktmk9U2mki7B2tC/2RcEsTDQzFp+L7JxQpSNO
	 b8LzakslRBHpg==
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/ras: tell KFD the reset came from an ECC error
Date: Mon, 21 Dec 2026 12:06:24 -0500
Message-ID: <20261221171316.1184659-1069-sashal@kernel.org>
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

[ Upstream commit 61ed5cff46f4d6a3aa396f682b8284265e054a3c ]

kfd_signal_reset_event() picks between KFD_HW_EXCEPTION_ECC and
KFD_HW_EXCEPTION_GPU_HANG from the SRAM ECC flag, and only delivers the
memory exception event for the former. Nothing raises that flag on the
RAS module paths, so a reset caused by an uncorrectable or a consumed
poison error is reported to every process on the device as a plain hang
and the runtime carries on instead of tearing the workload down.

Raise it the way the per IP callbacks used to.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The v7.3.6 tree still reports unified-RAS uncorrectable and poison
resets to KFD as ordinary GPU hangs. This three-line fix restores the
ECC classification the older per-IP callbacks already used, and it
applies cleanly here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amd/ras] [tell] [raise KFD’s SRAM ECC flag on
unified-RAS resets so the reset is reported as an ECC exception rather
than a GPU hang].

**Step 1.2:** Record: No Fixes: tag (expected for this review). No
Reported-by, Tested-by, Link, or Cc: stable. Reviewed-by: Hawking Zhang
<Hawking.Zhang@amd.com>. Signed-off-by: Xiang Liu <xiang.liu@amd.com>
and Alex Deucher <alexander.deucher@amd.com>. Sasha Levin’s sign-off is
ignored as pipeline metadata. The mailing-list copy is `[PATCH 1/2]`.

**Step 1.3:** Record: `kfd_signal_reset_event()` chooses
`KFD_HW_EXCEPTION_ECC` or `KFD_HW_EXCEPTION_GPU_HANG` from
`sram_ecc_flag` and delivers the memory-exception event only for ECC.
Unified RAS never sets that flag, so an uncorrectable or consumed-poison
reset is announced to every process on the device as a hang, and the
runtime keeps the workload running. The fix sets the flag the way the
per-IP callbacks already do. No stack trace and no version range in the
message.

**Step 1.4:** Record: This is an explicit correctness fix, not a
disguised cleanup. The subject and body both describe a wrong userspace
event and the missing flag that causes it.

## Phase 2: Diff analysis

**Step 2.1:** Record:
`drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c` (+1),
`drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c` (+2). Functions:
`amdgpu_ras_process_handle_unexpected_interrupt()`,
`amdgpu_ras_sys_poison_consumption_event()`. Scope: two-file, three-line
surgical fix.

**Step 2.2:** Record:
- Unexpected-interrupt path: before, it marked the device fatal and
  requested a mode-1 reset with the ECC flag still clear. After, it
  increments the SRAM ECC flag first, then marks fatal and resets.
- Poison-consumption notifier: before, it only invoked an optional PASID
  callback. After, it sets the same flag before that callback, so a
  following `RAS_EVENT_ID__RESET_GPU` is classified as ECC.

**Step 2.3:** Record: [logic / userspace-event correctness] The reset-
cause bit consumed by KFD was never raised on the unified RAS paths. The
fix calls the existing `kgd2kfd_set_sram_ecc_flag()` helper, which is a
NULL-checked `atomic_inc` of `nodes[0]->sram_ecc_flag`. No new API,
lock, or data structure.

**Step 2.4:** Record: The change matches the existing GFX, SDMA, and UMC
callbacks (`amdgpu_gfx_process_ras_data_cb`,
`amdgpu_sdma_process_ras_data_cb`, `amdgpu_umc_do_page_retirement`).
`kgd2kfd_set_sram_ecc_flag()` is already declared in `amdgpu_amdkfd.h`,
which `amdgpu.h` includes, and both files include `amdgpu.h`. A stub
exists when `CONFIG_HSA_AMD` is off. Regression risk is low: the flag is
the same sticky counter the old paths already set, and
`kgd2kfd_post_reset()` clears it after reset.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` attributes both functions to their
introduction, with the ECC flag never added afterward.
`amdgpu_ras_process_handle_unexpected_interrupt()` comes from
`e221ac6f42716` (“drm/amd/ras: Amdgpu preprocesses ras interrupts”,
committed 2025-10-13). `amdgpu_ras_sys_poison_consumption_event()` comes
from `ffdab7f4e5707` (“drm/amd/ras: Add amdgpu ras system functions”,
same day). Both are ancestors of HEAD. The ECC-vs-hang split in
`kfd_signal_reset_event()` is the long-standing KFD contract
(`KFD_HW_EXCEPTION_ECC` / `KFD_HW_EXCEPTION_GPU_HANG` in
`include/uapi/linux/kfd_ioctl.h`).

**Step 3.2:** Record: No Fixes: tag. The missing flag is original to
those two October 2025 commits, not a later regression.

**Step 3.3:** Record: Recent history on these files is other RAS work
(SR-IOV poison forwarding, suspend-before-reset, fatal-error handling).
None of it sets `sram_ecc_flag`. Standalone relative to those commits.
It was submitted as patch 1/2; patch 2 is a separate hive `-EBUSY`
follow-up and is not required for this change to be correct.

**Step 3.4:** Record: Xiang Liu already has a series of RAS fixes in
this tree (CPER, EEPROM, UMC address-allocation leaks). Hawking Zhang
reviewed the series. Alex Deucher’s sign-off is in the supplied commit
message; that commit object is not in this checkout, so the maintainer
apply is not re-verified from local git.

**Step 3.5:** Record: No prerequisite commit.
`kgd2kfd_set_sram_ecc_flag()`, `adev->kfd.dev`, and both call sites
exist. The change can be applied by itself.

## Phase 4: Mailing list and external research

**Step 4.1:** Record: The commit is not in this tree, so `b4 dig -c
<sha>` could not be run. `https://lore.kernel.org/amd-
gfx/?q=tell+KFD+the+reset+came+from+an+ECC+error` returned 403. A web
copy of the amd-gfx thread (24 Aug 2026) shows `[PATCH 1/2]` with this
exact diff, then `[PATCH 2/2]` for the XGMI hive race, then Hawking
Zhang: “Series is Reviewed-by: Hawking Zhang”. No NAK and no stable
nomination in that thread. No newer revision of patch 1/2 is shown.

**Step 4.2:** Record: Recipients on the submission were Hawking Zhang,
Tao Zhou, Stanley Yang, and Thomas Chai (AMD RAS). Hawking reviewed the
series.

**Step 4.3:** Record: No bugzilla or syzbot report. The failure mode is
described by the author and matches the code: KFD reset events stay
`KFD_HW_EXCEPTION_GPU_HANG`, and the memory-exception event is skipped.

**Step 4.4:** Record: Patch 2/2 changes
`amdgpu_ras_sys_detect_fatal_event()`. Today that function returns
immediately when `amdgpu_ras_global_ras_isr()` returns non-zero.
`amdgpu_ras_in_intr` is a single global atomic, so on an XGMI hive only
the winner reaches `amdgpu_ras_process_handle_unexpected_interrupt()`.
Patch 2 records the ECC flag on the losers. Patch 1 does not depend on
it. Single-GPU fatal resets and poison-consumption resets are fixed by
patch 1 alone; hive siblings stay mislabeled until patch 2.

**Step 4.5:** Record: No stable-list discussion found. Lore stable
search was not useful; the amd-gfx thread does not say the patch was
rejected for stable.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: `amdgpu_ras_process_handle_unexpected_interrupt`,
`amdgpu_ras_sys_poison_consumption_event`. Semcode tools are not
available; callers were traced with search.

**Step 5.2:** Record:
- `amdgpu_ras_process_handle_unexpected_interrupt()` is called from
  `amdgpu_ras_sys_detect_fatal_event()` (fatal ATHUB / uncorrectable)
  and from `amdgpu_ras_mgr_handle_controller_interrupt()` for a non-UMC
  block when poison is supported.
- Fatal entry is `amdgpu_ras_interrupt_fatal_error_handler()` when
  `amdgpu_uniras_enabled()` is true, then
  `amdgpu_ras_mgr_handle_fatal_interrupt()` →
  `ras_core_handle_fatal_error()` →
  `RAS_EVENT_ID__FATAL_ERROR_DETECTED`.
- Controller entry is `amdgpu_ras_interrupt_dispatch()` when uniras is
  enabled.
- Poison consumption is `RAS_EVENT_ID__POISON_CONSUMPTION` from
  `ras_process_non_umc_event()`, which then notifies
  `RAS_EVENT_ID__RESET_GPU` if `req.reset` is set. UMC IP ≥ 12 routes
  `amdgpu_umc_pasid_poison_handler()` into
  `amdgpu_ras_mgr_handle_consumer_interrupt()` and therefore this path.

**Step 5.3:** Record: The unexpected path calls `amdgpu_ras_set_fed()`
and `amdgpu_ras_mgr_reset_gpu()` → `amdgpu_ras_reset_gpu()`. The poison
path optionally calls the PASID notifier. Reset later reaches
`amdgpu_amdkfd_pre_reset()` → `kgd2kfd_pre_reset()` →
`kfd_signal_reset_event()`, which reads `sram_ecc_flag`. The flag is
cleared in `kgd2kfd_post_reset()`.

**Step 5.4:** Record: Reachable from GPU RAS interrupts on uniras
hardware, not from a generic syscall. KFD compute processes registered
for `KFD_EVENT_TYPE_HW_EXCEPTION` and `KFD_EVENT_TYPE_MEMORY` are the
consumers. The per-PASID poison path
(`kfd_signal_poison_consumed_event()`) already notifies the consuming
process; this bug is the device-wide reset event that every process on
that GPU receives.

**Step 5.5:** Record: The same
`kgd2kfd_set_sram_ecc_flag(adev->kfd.dev)` call already exists in
`amdgpu_gfx.c`, `amdgpu_sdma.c`, and `amdgpu_umc.c`. Those callbacks are
what the old non-uniras path uses. A search of `drivers/gpu/drm/amd/ras`
shows the unified path never calls it.

## Phase 6: Local tree

**Step 6.1:** Record: This checkout is v7.3.6 (`git describe HEAD`,
Makefile `VERSION=7 PATCHLEVEL=3 SUBLEVEL=6`). Both functions exist and
do not set the flag. The bug is present.

**Step 6.2:** Record: A normal-context form of the two hunks applies
cleanly (`git apply --check` succeeded). The wide context pasted in the
request also shows a `gfx_ip_version` / `ras_core_get_ip_version()`
prologue in `amdgpu_ras_process_handle_consumption_interrupt()` that
this tree does not have; this tree’s version of that function (from
`a0b2afa4c3644`) has an SR-IOV early return instead. That function is
context only. The lines that actually change match this tree.

**Step 6.3:** Record: `git log --grep=sram_ecc` under
`drivers/gpu/drm/amd` and a tree-wide search for
`kgd2kfd_set_sram_ecc_flag` show no equivalent fix on the RAS-manager
paths.

## Phase 7: Subsystem context

**Step 7.1:** Record: [DRM amdgpu RAS / amdkfd] [IMPORTANT]. It is the
GPU reliability path for AMD compute devices, not core mm/vfs, and not a
staging driver.

**Step 7.2:** Record: The RAS manager is actively developed in this tree
(several commits after the October 2025 introduction, including fatal-
error handling and SR-IOV poison forwarding). The missing flag has been
there since the unified path was added.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and config-specific. Affected
users are processes using KFD on an AMD GPU with unified RAS enabled
(`amdgpu_uniras_enabled()`), which is the path taken for newer RAS
hardware, including UMC 12+ poison handling. `CONFIG_HSA_AMD` off
compiles to an empty stub.

**Step 8.2:** Record: Trigger is an uncorrectable RAS error or consumed
poison that leads to a GPU reset. It is not a boot or hot-path bug. It
is not a generic unprivileged syscall trigger. It is the hardware-error
path those GPUs exist to handle. On an XGMI hive, patch 1 covers the
device that wins `amdgpu_ras_global_ras_isr()`; the other devices still
return `-EBUSY` before the new call. That remainder is patch 2/2.

**Step 8.3:** Record: [wrong reset cause delivered to every KFD process
on the device; memory-exception event omitted; userspace keeps running
after ECC or poison] [HIGH]. This is not a kernel oops. It is a broken
reliability contract: the runtime is told the device merely hung, so it
does not tear the workload down after uncorrectable or consumed-poison
memory failure.

**Step 8.4:** Record: Benefit is high for the machines that enable RAS
specifically so compute jobs stop on ECC. Risk is very low: three lines,
an existing helper, no lock or API change, same pattern as the per-IP
callbacks. The flag can stay set if poison is reported without a reset;
UMC page retirement already does that, and the next `post_reset` clears
it.

## Phase 9: Synthesis

**Step 9.1:** Record:
- For: real misreport of ECC/poison resets; workload continues; code is
  in this tree; three lines; applies cleanly; same helper the old
  callbacks use; reviewed by the AMD RAS reviewer; single-GPU and
  poison-reset cases are fixed without patch 2.
- Against: limited to uniras AMD GPUs with KFD; no crash; hive siblings
  still need patch 2/2; no stable tag and no external bug report.
- Unresolved: the upstream commit SHA is not in this repository, so `b4
  dig` was not run against it. Alex Deucher’s sign-off was not re-
  checked against a git object here.

**Step 9.2:** Record:
1. Obviously correct and tested? PASS. The flag is read only by
   `kfd_signal_reset_event()`, set by the same helper elsewhere, and
   reviewed by Hawking Zhang. No separate Tested-by tag.
2. Fixes a real bug that affects users? PASS. Unified RAS resets are
   reported as hangs, so KFD does not deliver the memory exception.
3. Important? PASS. Continuing a compute workload after uncorrectable
   ECC or consumed poison is a data-integrity failure for those jobs.
   Severity HIGH, not a kernel panic.
4. Small and contained? PASS. Three insertions, two functions.
5. No new features or APIs? PASS. Reuses `kgd2kfd_set_sram_ecc_flag()`.
6. Applies to this tree? PASS. `git apply --check` of the functional
   hunks succeeded on v7.3.6.

**Step 9.3:** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a small correctness fix for an
existing driver path.

**Step 9.4:** The bug is in this tree, the fix is the same signal the
pre-uniras callbacks already raise, and leaving it out means KFD tells
every process on the GPU that an ECC or poison reset was an ordinary
hang. Patch 2/2 is additional hive coverage, not a dependency. This
commit should be backported to v7.3.6.

Verification:
- [Phase 1] Parsed the supplied message: no Fixes/Reported-by/Link/Cc
  stable; Reviewed-by Hawking Zhang; SOB Xiang Liu and Alex Deucher.
- [Phase 2] Diff is two calls to
  `kgd2kfd_set_sram_ecc_flag(adev->kfd.dev)` in the unexpected-interrupt
  and poison-consumption functions.
- [Phase 2] Local copies of both functions lack those calls
  (`amdgpu_ras_process.c:90-94`, `amdgpu_ras_sys.c:47-62`).
- [Phase 2] `kfd_signal_reset_event()` (`kfd_events.c:1169-1234`)
  selects ECC vs hang from `sram_ecc_flag` and sends the memory event
  only for ECC.
- [Phase 2] Helper at `kfd_device.c:1463-1471` NULL-checks `kfd` and
  increments `nodes[0]->sram_ecc_flag`; cleared in
  `kgd2kfd_post_reset()` at line 1048.
- [Phase 2] Same call already present in `amdgpu_gfx.c:1177`,
  `amdgpu_sdma.c:122`, `amdgpu_umc.c:216` and `:240`.
- [Phase 2] Declaration and `CONFIG_HSA_AMD` stub are in
  `amdgpu_amdkfd.h`; `amdgpu.h` includes that header; both edited files
  include `amdgpu.h` directly or through `ras_sys.h`.
- [Phase 3] `git blame` names `e221ac6f42716` and `ffdab7f4e5707`, both
  dated 2025-10-13; `git merge-base --is-ancestor` confirms both are in
  HEAD.
- [Phase 3] `git log` on the two files shows no later ECC-flag fix. `git
  log --author="Xiang Liu"` shows prior RAS fixes in this tree.
- [Phase 3] No Fixes: tag to follow.
- [Phase 4] `b4` is installed; `b4 dig` was not usable because this
  commit object is not in the checkout. Lore amd-gfx search returned
  HTTP 403.
- [Phase 4] Web copy of the 2026-08-24 amd-gfx thread shows this change
  as `[PATCH 1/2]`, a hive `-EBUSY` follow-up as `[PATCH 2/2]`, and
  Hawking Zhang’s Reviewed-by on the series. No NAK.
- [Phase 5] Call chain verified: uniras fatal handler →
  `amdgpu_ras_sys_detect_fatal_event` → unexpected interrupt →
  `amdgpu_ras_mgr_reset_gpu` → `amdgpu_amdkfd_pre_reset` →
  `kfd_signal_reset_event`. Poison path: `ras_process_non_umc_event`
  notifies consumption, then reset when `req.reset` is set. UMC ≥ 12
  uses `amdgpu_ras_mgr_handle_consumer_interrupt`.
- [Phase 5] `amdgpu_ras_global_ras_isr()` (`amdgpu_ras.c:4153-4174`)
  returns 0 for the uniras winner and `-EBUSY` otherwise;
  `amdgpu_ras_in_intr` is one global atomic. That matches the patch 2/2
  description and is still unfixed here.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile is 7.3.6.
  Functional hunks: `git apply --check` printed APPLY_OK.
- [Phase 6] `handle_consumption_interrupt` in this tree does not contain
  the `gfx_ip_version` prologue shown in the wide context; that function
  is not modified by the fix.
- [Phase 8] Failure mode verified from `kfd_signal_reset_event`: hang
  cause, no memory-exception event, so userspace is not told to tear the
  workload down.
- UNVERIFIED: upstream commit SHA and whether Alex Deucher’s sign-off
  appears on a lore message. Neither was required to confirm the bug or
  the patch text in this tree.

**YES**

 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c | 1 +
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c     | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
index 285d81a85a99d..dc38921abdbb4 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
@@ -89,6 +89,7 @@ int amdgpu_ras_process_handle_umc_interrupt(struct amdgpu_device *adev, void *da
 
 int amdgpu_ras_process_handle_unexpected_interrupt(struct amdgpu_device *adev, void *data)
 {
+	kgd2kfd_set_sram_ecc_flag(adev->kfd.dev);
 	amdgpu_ras_set_fed(adev, true);
 	return amdgpu_ras_mgr_reset_gpu(adev, AMDGPU_RAS_GPU_RESET_MODE1_RESET);
 }
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index 0b36b689fcfc1..45d0cc8cda85e 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -54,6 +54,8 @@ static int amdgpu_ras_sys_poison_consumption_event(struct ras_core_context *ras_
 	if (!req)
 		return -EINVAL;
 
+	kgd2kfd_set_sram_ecc_flag(adev->kfd.dev);
+
 	if (req->pasid_fn) {
 		pasid_fn = (pasid_notify)req->pasid_fn;
 		pasid_fn(adev, req->pasid, req->data);
-- 
2.53.0

