Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874259;
	b=CAo4x4jnW+dkxVFKj3Mel404C7vIYHNVAmRf0Pi5KDCTEdNMQ2kjLjVzpls0fkv55SBB
	 JHrRSHPfqdinlYHP0htdJ5wQQ8qUut/tT6Z1LOmUwnp7x2fqvYwRWBufKLo4iLaJDTEGG
	 Snlhra7QvA2ugxhVZ8yeC9/leIN91qFeW+MZQgQyBQgWz0RRewSYLDeu7I1JdY5etvhka
	 LCW+nOIyWcV5XwItBTJfYbwHJORe8QJxZe2okS9GLlWLAH3JXyYzrYcCjkszkJWuq8wtv
	 mkc/Oe2OFbEkwjC8XnTz4oS9SWxqBfQE49/PAWOsdQP8/ekfo08XdIo9lGEvfIYty2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Y2oVxeKr6ENzW9d1tgF4V0GVBL68CMRibH4bnkNH0XY=;
	b=JxRAqmuRBYj/OBs0cLCUP5A6pV1u3JWDao1upcSHwbYEcsgQBVO1JGiMNM+y7GEKCk6j
	 wzO7nOih/+DELPSvzDkgVvp6LQFsz4PHzkqCeNMOkXz9jq4IJfrnHaaFrWaBqAuSdvPtP
	 kdKa/BQWAlCVrPbIF2c6w8LhKY0rfBrZRJbvtkPwQvjTKAWNO2Pi3laCSbwlgOMJkmX7+
	 sAaNGVQ9z/RqhMUYc36Hl5HTkXPdWopUn8UfbHT/ZmGUt5EL2HbfNRqXO09laJV0VoHey
	 STm2YJu6/BaRJuWXlcZz4iZ83qc0KT/gRf9E+1p2ENB4vKHP3GgZEQAR+q9/VPpHDSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJpoQWmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620396098AFE;
	Mon, 21 Dec 2026 17:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJpoQWmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D1121F000DD;
	Mon, 21 Dec 2026 17:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874258;
	bh=Y2oVxeKr6ENzW9d1tgF4V0GVBL68CMRibH4bnkNH0XY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZJpoQWmt7K+DEL1aQ2G3JnCVKRS7zmqYefSFFwkBO1q1OmC6XUWeJ+6SddJcjxw78
	 48YCqVarRZt2/nGUbNJ4w8NMdK+206tnpmrIw9EYKdZ3DIyWRljkoqDxO+IA18CuzT
	 UZEWgTHqbARJcpMrSlS3BLNzW4/MA4oPsOnuCJdxzglk4Pw8qM+rmiJBeSSc423dYy
	 cr4YHCDh7uY+VC3XpJTqJK7TH3D2EQERWl1uTEuIoDjdlXgB7EHuv3kT4ftWWSs6y/
	 +1zaaX6VRu+Tw9diQ4ifp9/Qu9DFw6O483JgdP5nTB6SryS5AnHr9tHEYDWGRNlXzt
	 kYJwZrhZV34lA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mukul Joshi <mukul.joshi@amd.com>,
	Michael Chen <michael.chen@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Unmap KIQ during driver unload on GFX 12.1
Date: Mon, 21 Dec 2026 11:58:02 -0500
Message-ID: <20261221171316.1184659-567-sashal@kernel.org>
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

From: Mukul Joshi <mukul.joshi@amd.com>

[ Upstream commit 61c1787f2291666c1addc4e3991e25d29699eaea ]

Unmap the KIQ pipe during driver unload so stale pointers do
not carry over to the next driver load.

Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Reviewed-by: Michael Chen <michael.chen@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The GFX 12.1 MES teardown in this 7.3.6 tree leaves the KIQ hardware
queue mapped across unbind. The patch dequeues that queue on a real
unload so the next bind does not inherit stale ring pointers. It is a
small, self-contained fix and should be backported here.

## Phase 1: Commit message forensics

**Step 1.1.** Subject is `drm/amdgpu:` / action "Unmap" / one-line
intent: unmap the KIQ pipe on GFX 12.1 driver unload.
Record: [drm/amdgpu] [Unmap] [clear the GFX 12.1 KIQ hardware queue
during unload so the next load does not see stale pointers]

**Step 1.2.** Tags present:
- Signed-off-by: Mukul Joshi <mukul.joshi@amd.com> (author)
- Reviewed-by: Michael Chen <michael.chen@amd.com>
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com> (amdgpu
  maintainer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. That
  absence is expected for this review and is not a negative signal. No
  Sasha Levin sign-off on the patch itself.
Record: Author plus AMD reviewer plus maintainer sign-off. No syzbot, no
user bug report, no stable tag.

**Step 1.3.** Body: on unload the KIQ pipe stays mapped, so its ring
read/write pointers survive into the next driver load.
Record: [KIQ HQD left live across unbind] [next load inherits stale
rptr/wptr] [no version range named] [root cause is missing KIQ dequeue
in `mes_v12_1_kiq_hw_fini`]

**Step 1.4.** This is an explicit bug fix, not a disguised cleanup. The
new comment says "dequeue KIQ HQD on unbind to clear stale rptr/wptr on
rebind".
Record: Not a hidden fix. The bug and the path are stated directly.

## Phase 2: Diff analysis

**Step 2.1.** One file, `drivers/gpu/drm/amd/amdgpu/mes_v12_1.c`. About
+32 lines. New static helper `mes_v12_1_kiq_dequeue()`, called from
`mes_v12_1_kiq_hw_fini()`. Single-file surgical change.
Record: [mes_v12_1.c, ~+32/−0] [`mes_v12_1_kiq_dequeue` added,
`mes_v12_1_kiq_hw_fini` modified] [single-file surgical fix]

**Step 2.2.** Before, `mes_v12_1_kiq_hw_fini()` dequeues only the
scheduler pipe (`AMDGPU_MES_SCHED_PIPE`, pipe 0) when that ring is
ready, then disables MES. The KIQ pipe (pipe 1) is never touched. After,
on a path that is neither GPU reset nor suspend, the fini function
selects the KIQ pipe through GRBM, requests dequeue if `CP_HQD_ACTIVE`
is set, waits up to `adev->usec_timeout`, then zeroes doorbell, wptr,
and rptr and restores GRBM. Suspend and reset skip that step. The
scheduler-pipe teardown above it is unchanged.
Record: [fini cleared only the scheduler HQD → fini also clears the KIQ
HQD on unbind]

**Step 2.3.** Hardware-queue teardown bug. `mes_v12_1_queue_init()` maps
the KIQ by `mes_v12_1_queue_init_register()`, which programs the packet-
queue base and then sets `CP_HQD_ACTIVE`. That register writer does not
write `CP_HQD_PQ_RPTR`, `CP_HQD_PQ_WPTR_LO`, or `CP_HQD_PQ_WPTR_HI`.
`mes_v12_1_mqd_init()` stores zeroes in the MQD struct, but those fields
are not copied into the live HQD registers. Without a dequeue, the queue
can stay active and the live pointers stay at the old ring. `sw_fini`
later frees that ring.
Record: [missing teardown / stale hardware pointers] [KIQ HQD stays
active with old rptr/wptr across unbind; next bind reprograms the base
and sets ACTIVE without clearing those pointers]

**Step 2.4.** The helper is the same sequence already used by
`mes_v12_1_kiq_dequeue_sched()` in this file, aimed at
`AMDGPU_MES_KIQ_PIPE` instead of the scheduler pipe. It takes
`adev->srbm_mutex`, which that function already uses. It does not run
when `amdgpu_in_reset()` or `adev->in_suspend` is set, so suspend and
reset keep today's behavior. If dequeue does not finish, the wait is
bounded by `AMDGPU_MAX_USEC_TIMEOUT` (100 ms, or 1 s in SR-IOV) and the
function still clears the pointers. No new API, no change to the normal
submit path.
Record: [obvious and contained] [regression risk is low: extra MMIO on
unbind only, same lock and timeout as the existing scheduler dequeue]

## Phase 3: Git history

**Step 3.1.** `git blame` on `mes_v12_1_kiq_hw_fini()` is entirely
`e220edf2d6fd6d` ("drm/amdgpu/mes_v12_1: initial support for mes_v12_1",
Jack Xiao, committed 2025-12-08). `git merge-base --is-ancestor
e220edf2d6fd6d HEAD` succeeds, so that introduction is in this tree. The
KIQ-fini gap has been there since GFX 12.1 MES support landed.
Record: [buggy fini introduced by e220edf2d6fd6d, Dec 2025] [present in
this tree from the first mes_v12_1 support]

**Step 3.2.** No Fixes: tag. Not applicable. The introducing commit is
the initial driver, not a later regression.

**Step 3.3.** Recent history of `mes_v12_1.c` is other GFX 12.1 MES work
(self-test removal, doorbell offset, legacy-queue pipe selection). None
of it adds a KIQ dequeue. `git log --grep='stale rptr' --
drivers/gpu/drm/amd/amdgpu/mes_v12_1.c` is empty. An older tree commit,
`9eb28ac1a25a2` ("drm/amdgpu: Add MES KIQ dequeue in MES hw fini",
2023), did the same class of fix for MES 11 under SR-IOV. The "14/15"
numbering on the mailing list is a batch of unrelated GFX 12.1 patches
(hub cleanup, firmware, clockgating, harvest), not a dependent series.
Record: [standalone] [no prerequisite in this file] [same idea already
used for MES 11]

**Step 3.4.** Mukul Joshi already has GFX 12.1 MES commits in this tree
(`aa0f09f93dfb3`, `3235a5b72317b`) and Reviewed-by on the original
mes_v12_1 import. Alex Deucher is the maintainer who sent the patch.
Record: [AMD MES/KFD developer, maintainer-submitted] [related GFX 12.1
work already in tree; this fix is not]

**Step 3.5.** The new function uses only symbols that already exist
here: `soc_v1_0_grbm_select`, `RREG32_SOC15`/`WREG32_SOC15`,
`regCP_HQD_ACTIVE`, `regCP_HQD_DEQUEUE_REQUEST`,
`regCP_HQD_PQ_DOORBELL_CONTROL`, `regCP_HQD_PQ_WPTR_LO`/`HI`,
`regCP_HQD_PQ_RPTR` (`gc_12_1_0_offset.h`), `AMDGPU_MES_KIQ_PIPE`,
`amdgpu_in_reset()`, `adev->in_suspend`, `adev->usec_timeout`,
`adev->srbm_mutex`. A later mainline patch ("retire the legacy MES
design for GFX 12.1", Sept 2026) keeps `mes_v12_1_kiq_dequeue` and is
not in this tree. This fix does not need it.
Record: [no dependencies] [applies on top of the code in this checkout]

## Phase 4: Mailing list

**Step 4.1.** The commit is not in this checkout, so `b4 dig -c <sha>`
cannot be run, and the upstream SHA was not retrieved (GitLab API
returned 401). The original posting is on amd-gfx, 21 Aug 2026, as
`[PATCH 14/15]`, sent by Alex Deucher from Mukul Joshi:
https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg149461.html. The diff matches the
candidate. It was included in the amd-drm-next-7.4-2026-09-10 pull. No
replies, no NAK, no v2 of this patch. Sibling subjects in the 15-patch
batch do not touch this function.
Record: [amd-gfx msg149461, 2026-08-21] [single revision, part of an
unrelated batch] [no review discussion beyond the pre-applied Reviewed-
by] [no stable nomination] [no NAKs]

**Step 4.2.** Recipients were the amd-gfx list via Alex Deucher's
submission. Reviewed-by is Michael Chen; maintainer Signed-off-by is
Alex Deucher. `b4 dig -w` was not run because there is no local SHA.
Record: [maintainer sent it; AMD reviewer already on the patch]

**Step 4.3.** No Reported-by and no bug-tracker link. Severity comes
from the code and the author's description, not from a public report.
Record: [no external bug report] [impact is driver unload/rebind on GFX
12.1]

**Step 4.4.** The 14/15 index is a batch, not a functional series. A
later refactor assumes `mes_v12_1_kiq_dequeue` already exists and is not
required to apply this patch.
Record: [standalone relative to the other 14 patches]

**Step 4.5.** `https://lore.kernel.org/stable/?q=mes_v12_1_kiq_dequeue`
returned HTTP 404. No stable-list discussion was found.
Record: [no stable-list thread retrieved]

## Phase 5: Code semantic analysis

**Step 5.1.** Functions: new `mes_v12_1_kiq_dequeue()`, modified
`mes_v12_1_kiq_hw_fini()`.
Record: [those two]

**Step 5.2.** `adev->mes.kiq_hw_fini` is set to `mes_v12_1_kiq_hw_fini`
during MES init. The only caller of the function pointer for this
hardware is `gfx_v12_1_xcc_fini()` via `amdgpu_mes_kiq_hw_fini()`, and
only when `!adev->no_hw_access`. That runs from `gfx_v12_1_hw_fini()`.
Unload reaches it through `amdgpu_device_ip_fini_early()` →
`amdgpu_ip_block_hw_fini()`. Suspend reaches it through
`amdgpu_device_suspend()` → `amdgpu_device_ip_suspend_phase2()` →
`gfx_v12_1_suspend()` → `gfx_v12_1_hw_fini()`, but `adev->in_suspend` is
set first, so the new call is skipped. Reset reaches suspend only after
`amdgpu_device_lock_reset_domain()` sets `in_gpu_reset`, so
`amdgpu_in_reset()` is true and the new call is skipped.
Record: [unload runs the new dequeue; suspend and reset do not]

**Step 5.3.** Callees are GRBM select, HQD register read/write,
`udelay`, and `srbm_mutex`. No allocation, no userspace ABI.
Record: [MMIO teardown under the existing SRBM lock]

**Step 5.4.** Reachable from module remove, PCI unbind, and the driver
fini path. Not from a normal ioctl or a page fault. An unprivileged user
cannot trigger it unless they can unbind the device.
Record: [driver-unbind path, not a syscall hot path]

**Step 5.5.** `mes_v11_0_kiq_hw_fini()` already dequeues the KIQ on SR-
IOV unload. `mes_v12_0_kiq_hw_fini()` still does not. This patch only
covers GFX 12.1. The same omission remains on GFX 12.0 and is out of
scope for this commit.
Record: [established MES 11 pattern; GFX 12.0 still lacks it; not part
of this patch]

## Phase 6: This tree

**Step 6.1.** `git describe HEAD` is `v7.3.6`. Makefile is `VERSION =
7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. `mes_v12_1.c` is present.
`mes_v12_1_kiq_hw_fini()` matches the pre-patch body exactly: scheduler
dequeue, then `mes_v12_1_enable(adev, false, xcc_id)`, with no KIQ
dequeue. `IP_VERSION(12, 1, 0)` selects `mes_v12_1_ip_block` and sets
`enable_mes_kiq`. The bug is in this tree. The fix is not
(`mes_v12_1_kiq_dequeue` does not exist).
Record: [bug present in v7.3.6 since mes_v12_1 was added] [fix absent]

**Step 6.2.** The hunk context (`mes_v12_1_kiq_dequeue_sched` ending,
`mes_v12_1_kiq_setting` following, and the fini body) matches this file.
No conflicting local edit.
Record: [expected to apply cleanly]

**Step 6.3.** No other commit in this file clears KIQ rptr/wptr on fini.
Record: [no existing fix for this bug]

## Phase 7: Subsystem

**Step 7.1.** DRM amdgpu, GFX 12.1 MES. Important for users of that GPU,
peripheral relative to the whole kernel.
Record: [amdgpu driver] [IMPORTANT for GFX 12.1 systems, not core
kernel]

**Step 7.2.** `mes_v12_1.c` is actively changing in this tree (many
commits after the initial import). The missing dequeue is original code,
not a brand-new regression from last week.
Record: [active driver, bug present since the IP block was added]

## Phase 8: Impact and risk

**Step 8.1.** Only GPUs whose GC IP is 12.1.0. Other AMD GPUs use
`mes_v11_0` or `mes_v12_0` and are unchanged.
Record: [driver-specific, GFX 12.1 only]

**Step 8.2.** Trigger is driver unload or PCI unbind while not in
suspend and not in GPU reset: `rmmod`, rebind, driver reload. Ordinary
drawing, suspend, and reset do not take the new path. Not triggerable by
an unprivileged process that cannot unbind the device.
Record: [unbind/reload] [uncommon compared with normal use, but a real
operational path] [not an unprivileged syscall trigger]

**Step 8.3.** The KIQ stays `CP_HQD_ACTIVE` with pointers into a ring
that `sw_fini` then frees. The next load programs a new queue base and
sets ACTIVE again without writing rptr/wptr. That is a GPU-side stale
pointer across rebind: failed reload, GPU hang, or the command processor
touching freed ring memory. Not a host oops on the steady-state desktop
path.
Record: [stale GPU queue / possible hang or bad DMA on reload] [HIGH for
the reload path, none for steady state]

**Step 8.4.** Benefit is real for anyone who reloads amdgpu on GFX 12.1,
which 7.3.y already supports. Risk is a bounded MMIO sequence copied
from the function next to it, skipped for suspend and reset. Benefit
outweighs risk.
Record: [benefit: high on the broken path, none otherwise] [risk: low]
[favorable]

## Phase 9: Synthesis

**Step 9.1.** For: the bug is visible in this tree; init never clears
the live KIQ pointers; fini never deactivates that queue; the ring is
freed afterward; the fix matches existing MES dequeue code; maintainer
submitted it; it applies as-is; suspend and reset are explicitly
excluded. Against: no public reproducer or Tested-by; only one GPU
generation; only the unbind path; GFX 12.0 has the same hole and this
patch does not fix it. Unresolved: upstream SHA not retrieved; no
stable-list thread; no independent test report.

**Step 9.2.** Stable-rules checklist:
1. Obviously correct and tested? PASS. Same register sequence as the in-
   file scheduler dequeue, maintainer sign-off. No separate Tested-by.
2. Fixes a real bug that affects users? PASS. Reload on GFX 12.1 leaves
   the KIQ mapped. That hardware is supported in 7.3.6.
3. Important issue? PASS. Stale active queue and ring pointers across
   unbind, with the ring freed afterward. Hang or bad GPU DMA on reload,
   not a cosmetic warning.
4. Small and contained? PASS. One function, one call site, one file.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. Context matches; required symbols
   exist.

**Step 9.3.** Not a device-ID, quirk, DT, build, or documentation
exception. It qualifies as a normal bug fix.

**Step 9.4.** Backport it to this tree. The 7.3.6 MES 12.1 fini path
never unmaps the KIQ, and this patch adds only that missing teardown.

Verification:
- [Phase 1] Parsed subject and body. Tags are Mukul Joshi SOB, Michael
  Chen Reviewed-by, Alex Deucher SOB. No Fixes, Reported-by, Tested-by,
  Link, or Cc: stable.
- [Phase 2] Read `mes_v12_1_kiq_hw_fini()` at lines 1825–1843 and
  `mes_v12_1_kiq_dequeue_sched()` at 1702–1738. Confirmed no KIQ
  dequeue. Read `mes_v12_1_queue_init_register()` at 1371–1431: writes
  PQ base and `CP_HQD_ACTIVE`, does not write `CP_HQD_PQ_RPTR` or WPTR.
  MQD zeroes those fields at lines 1289–1291 but they are not programmed
  into the live registers.
- [Phase 3] `git blame -L 1825,1843` is `e220edf2d6fd6d`. `git merge-
  base --is-ancestor` of that commit against HEAD succeeded. `git show
  -s e220edf2d6fd6d` is the initial mes_v12_1 import (2025-12-08). `git
  log --grep='stale rptr' -- mes_v12_1.c` empty. `9eb28ac1a25a2` is the
  MES 11 SR-IOV KIQ dequeue precedent and is in this tree.
- [Phase 3] Registers `regCP_HQD_DEQUEUE_REQUEST` and friends exist in
  `gc_12_1_0_offset.h`. `AMDGPU_MES_KIQ_PIPE` is pipe 1 in
  `amdgpu_mes.h`. `amdgpu_in_reset()` and `adev->in_suspend` exist.
  `soc_v1_0_grbm_select()` exists.
- [Phase 4] Commit is not in this tree, so `b4 dig` was not run.
  Upstream SHA not retrieved (GitLab search returned 401). Original
  email fetched from mail-archive msg149461 (2026-08-21); diff matches
  the candidate. Listed in the drm-next-7.4 pull of 2026-09-10.
  lore.kernel.org/stable query returned 404.
- [Phase 5] Call chain: `gfx_v12_1_xcc_fini()` line 3170 calls
  `amdgpu_mes_kiq_hw_fini` only if `!adev->no_hw_access`.
  `amdgpu_device_suspend()` sets `in_suspend` at line 4547 before
  `ip_suspend_phase2`. `amdgpu_device_lock_reset_domain()` sets
  `in_gpu_reset` before `amdgpu_device_pre_asic_reset()` calls
  `amdgpu_device_ip_suspend()`. Unload calls `amdgpu_ip_block_hw_fini()`
  from `amdgpu_device_ip_fini_early()` with neither flag set.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile
  VERSION/PATCHLEVEL/SUBLEVEL are 7/3/6. Grep shows
  `mes_v12_1_kiq_dequeue` does not exist; only
  `mes_v12_1_kiq_dequeue_sched`. Discovery selects this IP block for
  `IP_VERSION(12, 1, 0)`.
- [Phase 8] `AMDGPU_MAX_USEC_TIMEOUT` is 100 ms (`amdgpu.h`). Failure
  mode is stale active KIQ across unbind, inferred from the fini/init
  code and the commit text. No public crash report was found.
- UNVERIFIED: exact upstream commit SHA; whether anyone on the stable
  list discussed it; a named product string for GC 12.1.0; an
  independent runtime test of the patch. None of those change the code-
  level conclusion.

**YES**

 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index 86faa64a7c6a1..fc1ca084e4f93 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -1732,6 +1732,34 @@ static void mes_v12_1_kiq_dequeue_sched(struct amdgpu_device *adev,
 	adev->mes.ring[MES_PIPE_INST(xcc_id, 0)].sched.ready = false;
 }
 
+static void mes_v12_1_kiq_dequeue(struct amdgpu_device *adev, int xcc_id)
+{
+	int i;
+
+	mutex_lock(&adev->srbm_mutex);
+	soc_v1_0_grbm_select(adev, 3, AMDGPU_MES_KIQ_PIPE, 0, 0,
+			     GET_INST(GC, xcc_id));
+
+	/* disable the queue if it's active */
+	if (RREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_HQD_ACTIVE) & 1) {
+		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_HQD_DEQUEUE_REQUEST, 1);
+		for (i = 0; i < adev->usec_timeout; i++) {
+			if (!(RREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_HQD_ACTIVE) & 1))
+				break;
+			udelay(1);
+		}
+		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_HQD_DEQUEUE_REQUEST, 0);
+	}
+
+	WREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_HQD_PQ_DOORBELL_CONTROL, 0);
+	WREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_HQD_PQ_WPTR_LO, 0);
+	WREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_HQD_PQ_WPTR_HI, 0);
+	WREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_HQD_PQ_RPTR, 0);
+
+	soc_v1_0_grbm_select(adev, 0, 0, 0, 0, GET_INST(GC, xcc_id));
+	mutex_unlock(&adev->srbm_mutex);
+}
+
 static void mes_v12_1_kiq_setting(struct amdgpu_ring *ring, int xcc_id)
 {
 	uint32_t tmp;
@@ -1832,6 +1860,10 @@ static int mes_v12_1_kiq_hw_fini(struct amdgpu_device *adev, uint32_t xcc_id)
 		adev->mes.ring[inst].sched.ready = false;
 	}
 
+	/* dequeue KIQ HQD on unbind to clear stale rptr/wptr on rebind */
+	if (!amdgpu_in_reset(adev) && !adev->in_suspend)
+		mes_v12_1_kiq_dequeue(adev, xcc_id);
+
 	mes_v12_1_enable(adev, false, xcc_id);
 
 	return 0;
-- 
2.53.0

