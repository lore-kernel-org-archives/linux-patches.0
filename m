Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873913;
	b=qNB3ce2c3UXXCi6ZlIwwDGBzoH2cUWXg79MLZ+pN72ws3RJHzh2VvnLwCeYKSQV5DllP
	 /8rFx2IquNHCLOnWOKPEE34qvM9ioWjDEpaqO0tcA/0/DjMX3aPaZ+5aHuH97Z6cx48QN
	 AweXkP9qC+bVnO6ddU+J9nJ8hz+L8a6bc4CJLnRJ//MAnawTFxJfp4caXAcPYeGhGfcwv
	 RDa3AvTZO9b/7cYpXBydhBTww2VdWSxo24t95k2/IapQP6DJQAgGcztrufs4eQcIHfUM3
	 +bLSru3SJVxeoBl3rNSnftBod7reWBWRc/OFiBJ3hZyCjVYAdhIi3LnQI29lxPSVQfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=E4FB2HSxIhvWHyp4hwqrYBVd5nf5rKz2/LVKDCz2mKc=;
	b=F1BuIYHRt7GA4oDZzYsrG37P7MxsugJDo1tIkCcYO/Tck0OMEypBgoHqk6snPyiYhRja
	 l3qNCO8cxj8Us0k0yq4saNqDqEUeY0Ba6suJbbfFdgeEGZ/R7QvXcgCLisnbd5uwpxej6
	 V3BW/5x1zOXkMR2I2sVayPNIQR6yqtBcJdo523ACByGbvuvlxdPbh2oHBLGf8uFpkBdB6
	 KJ+fzGGM+YwN3k7Aaj95qzx2NoB6vf/27gVdpqVc+wcoP5Jlku4DnFyVWDHWBFg91KV5B
	 twu57IXaQFxwWx52Ahs1EzI+nJR+kcBCuorHIFMO1+ubMRedOTp2ymfiAbGOBQdDRiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNN9IAek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598A0608900D;
	Mon, 21 Dec 2026 17:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNN9IAek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3251F000D9;
	Mon, 21 Dec 2026 17:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873912;
	bh=E4FB2HSxIhvWHyp4hwqrYBVd5nf5rKz2/LVKDCz2mKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VNN9IAekkMvpbmHlsBgT7r+O1/Tf2fNPTxMIgOizWtreQwC1G8vS/3hY+eamjHn/J
	 GSYKbv+2ntAO6aWwMhR8HwuBO9Uq0mALi3BE4s8w51/cJpqxdKz01rZBdwdbkn91yK
	 6G0UYzmHYbT8rfILkPGf12o538RcWlmlyVvmaZQcUttUmOFMsocC2FKNouc4sZZEB7
	 7yVqsb2fnCFnfLRNIWU/RG23gJv5BkraDujtaFv1WgFNZ07I4zClsIJCYM1o2Q7mla
	 tp/zfKlffTRGbVnE1WR/OAOAn9/HnupXzwHQgbGVXbmPF1M47duXZEiyQ+gaECM/dP
	 HT19/nFfc+gbA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Amber Lin <amber.lin@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Fix reset_hw_queue on MES 12.1
Date: Mon, 21 Dec 2026 11:55:01 -0500
Message-ID: <20261221171316.1184659-386-sashal@kernel.org>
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

From: Amber Lin <amber.lin@amd.com>

[ Upstream commit 7744b653e3f4ec941763c8a0e9dc57bb377e1719 ]

Different from detect_and_reset, reset_hw_queue performs per queue
reset. Per queue reset setting requires reset_queue_only=1 and hung
queue's doorbell_offset in RESET packet. This packet must be sent to MES
pipe 0(SCHED_PIPE).

We also need to set enable_compute_pipe_reset=1 in SET_HW_RESOURCES so
when queue reset fails, MES will proceed pipe reset.

This patch also fixes a bug in mes_v12_1_reset_hw_queue function. Instead
of using MESAPI__RESET offset for api_status, the existing code uses
MESAPI__REMOVE_QUEUE.

Signed-off-by: Amber Lin <amber.lin@amd.com>
Reviewed-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree, Linux 7.3.6.
Per-queue reset on MES 12.1 is wired into hang recovery and is broken in
this tree: the driver programs the completion fence at the wrong packet
offset, leaves `reset_queue_only` clear, and, with the default
`amdgpu_uni_mes=1`, submits the packet on the KIQ pipe.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/amdgpu] [Fix] Per-queue hardware reset on the MES 12.1
scheduler does not program the RESET packet the firmware requires.

**Step 1.2**
Record: Reviewed-by: Jesse Zhang. Signed-off-by: Amber Lin (author),
Alex Deucher (amdgpu maintainer). No Fixes:, Reported-by:, Tested-by:,
Link:, or Cc: stable. Absence of those tags is expected for this review.

**Step 1.3**
Record: `reset_hw_queue` is the per-queue reset path, distinct from
`detect_and_reset`. Firmware requires `reset_queue_only=1`, the hung
queue’s `doorbell_offset`, and delivery on MES pipe 0
(`AMDGPU_MES_SCHED_PIPE`). `SET_HW_RESOURCES` must set
`enable_compute_pipe_reset=1` so a failed queue reset falls through to a
pipe reset. A second bug uses `offsetof(MESAPI__REMOVE_QUEUE,
api_status)` while filling a `MESAPI__RESET` packet. Symptom is a failed
queue reset, not a new feature. No kernel version range is named.

**Step 1.4**
Record: This is an explicit bug fix. The status-offset mistake is the
same class already corrected for MES 11 and MES 12.0.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/gpu/drm/amd/amdgpu/mes_v12_1.c`. Two hunks.
Functions: `mes_v12_1_reset_hw_queue` and `mes_v12_1_set_hw_resources`.
Scope is a single-file surgical fix. `git apply --check` of the supplied
diff against this tree succeeded.

**Step 2.2**
Record:

- `mes_v12_1_reset_hw_queue`: before, `reset_queue_only` is commented
  out, the packet goes to `AMDGPU_MES_KIQ_PIPE` when `enable_uni_mes` is
  set and to `AMDGPU_MES_SCHED_PIPE` otherwise, and the completion fence
  is written at the REMOVE_QUEUE `api_status` offset. After,
  `reset_queue_only = 1`, the packet always goes to
  `AMDGPU_MES_SCHED_PIPE`, and the fence is written at the RESET
  `api_status` offset.
- `mes_v12_1_set_hw_resources`: before, the compute-pipe-reset bit is
  left 0. After, `enable_compute_pipe_reset = 1` is set at MES init so
  firmware may escalate a failed queue reset to a pipe reset.

**Step 2.3**
Record: Logic / correctness bug in the MES RESET packet, plus a firmware
recovery flag.

`mes_v12_1_submit_pkt_and_poll_completion()` writes
`api_completion_fence_addr` and `api_completion_fence_value` at the
caller-supplied offset, then waits until the lower 32 bits of that
writeback are non-zero (`drivers/gpu/drm/amd/amdgpu/mes_v12_1.c` around
lines 204–206 and 237–255). On failure it returns `-ETIMEDOUT` and logs
“MES failed to respond”.

Compiled against `drivers/gpu/drm/amd/include/mes_v12_api_def.h`
(`#pragma pack(push, 8)`):

| Field | Offset |
|---|---|
| `MESAPI__REMOVE_QUEUE.api_status` | 24 |
| `MESAPI__RESET.doorbell_offset_addr` | 24 |
| `MESAPI__RESET.api_status` | 112 |

The driver therefore stores the fence in `doorbell_offset_addr` and
leaves the real `api_status` zero. The header comment says
`doorbell_offset` is valid only when `reset_queue_only` is true, and
that flag is commented out, so firmware is not asked to reset that
queue. `AMDGPU_MES_SCHED_PIPE` is pipe 0 and `AMDGPU_MES_KIQ_PIPE` is
pipe 1 (`amdgpu_mes.h`). `amdgpu_uni_mes` defaults to 1
(`amdgpu_drv.c`), and GC 12.1 sets `enable_uni_mes` from that
(`amdgpu_discovery.c`), so the default path submits the RESET packet on
the KIQ pipe.

**Step 2.4**
Record: The status-offset and `reset_queue_only` changes match
`mes_v11_0_reset_hw_queue` and `mes_v12_0_reset_hw_queue`, and match
`mes_v12_1_detect_and_reset_hung_queues`, which already uses
`offsetof(union MESAPI__RESET, api_status)` and `AMDGPU_MES_SCHED_PIPE`.
`enable_compute_pipe_reset` already exists in the v12 API bitfield. The
change does not add a userspace API. Regression risk is low: a failed
queue reset may escalate to a compute pipe reset, which is the recovery
behavior the commit describes.

## Phase 3: Git history

**Step 3.1**
Record: `git blame` of lines 377–401 and 741–745 attributes the whole
function to `e220edf2d6fd6` (“drm/amdgpu/mes_v12_1: initial support for
mes_v12_1”, Jack Xiao, committed 2025-12-08). `git merge-base --is-
ancestor e220edf2d6fd6 HEAD` succeeds. The bug has been in this file
since MES 12.1 was added.

**Step 3.2**
Record: No Fixes: tag. The same mistake was fixed for the older MES
backends by `ad7c088e31f02` (“drm/amdgpu: Fix API status offset for MES
queue reset”), which touches only `mes_v11_0.c` and `mes_v12_0.c`. MES
12.1 was copied afterward with the old offset still in place.

**Step 3.3**
Record: Recent history of `mes_v12_1.c` includes hang-detect support
(`65f8a3676d12a`) and does not change `reset_hw_queue`. `git log -S`
shows `reset_queue_only = 1` only as the commented line from the initial
commit, and `enable_compute_pipe_reset` is not set anywhere in this `.c`
file. This commit is standalone. The later series mate “drm/amdgpu: Set
queue reset method for GC 12.1” is not in this tree. “drm/amdgpu: Update
queue reset support version” (`b428f83c7c254`) is already here and
raises the GC 12.1 MES requirement from `0x73` to `0x7b` because the
implementation switched to per-queue reset. The version gate landed
without the packet fix.

**Step 3.4**
Record: Amber Lin has a run of MES queue-reset commits already in this
tree (`c847c557bba84`, `eed95012c71ad`, `65f8a3676d12a`,
`b428f83c7c254`). Alex Deucher signed off. Jesse Zhang reviewed; he
authored the earlier v11/v12.0 status-offset fix.

**Step 3.5**
Record: No prerequisite commit. `enable_compute_pipe_reset`,
`MESAPI__RESET`, and `AMDGPU_MES_SCHED_PIPE` all exist here. The patch
applies cleanly.

## Phase 4: Mailing list

**Step 4.1**
Record: The fix is not in this git history, so `b4 dig` has no local SHA
to match. Lore search returned 403. The v1 submission is at
https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg148746.html (“[PATCH 1/2] drm/amdgpu: Fix
per queue reset on MES 12.1”, Amber Lin, 2026-08-11). That v1 sets
`reset_queue_only`, fixes the `api_status` offset, and sets
`enable_compute_pipe_reset`, and still selects the KIQ pipe under
unified MES. The commit under review also forces
`AMDGPU_MES_SCHED_PIPE`. It was pulled for drm-next-7.4
(https://lists.freedesktop.org/archives/amd-
gfx/2026-September/152797.html) next to “Set queue reset method for GC
12.1” and “Update queue reset support version”. No NAK was visible in
the fetched v1 page.

**Step 4.2**
Record: `b4 dig -w` could not be run without the upstream SHA. The
committed tags show Jesse Zhang reviewed and Alex Deucher applied it. v1
went to amd-gfx.

**Step 4.3**
Record: No Reported-by, syzbot, or bugzilla link. The failure mode is
derived from the code, not from a public crash report.

**Step 4.4**
Record: v1 was 1/2. The functional fix in `mes_v12_1.c` does not depend
on patch 2. The version-gate commit from that work is already in this
tree.

**Step 4.5**
Record: No stable-list discussion was retrieved. Lore queries failed
with 403.

## Phase 5: Call chain

**Step 5.1**
Record: `mes_v12_1_reset_hw_queue`, `mes_v12_1_set_hw_resources`. The
ops table sets `.reset_hw_queue = mes_v12_1_reset_hw_queue` (line 983).

**Step 5.2**
Record: `reset_hw_queue` is reached from:

- `amdgpu_mes_reset_legacy_queue`, `amdgpu_mes_reset_queue_mmio`, and
  `amdgpu_mes_reset_user_queue` in `amdgpu_mes.c`
- `mes_userq_reset` in `mes_userqueue.c`
- `sdma_v7_1_reset_queue` (`sdma_v7_1.c` line 792), and SDMA 7.1 enables
  `AMDGPU_RESET_TYPE_PER_QUEUE` and sets `.reset =
  sdma_v7_1_reset_queue`. The SDMA 7.1 trap source id is
  `GFX_12_1_0__SRCID__SDMA_TRAP`.
- KFD: `remove_queue_mes_on_reset_option` calls `reset_queues_mes` when
  remove fails (`kfd_device_queue_manager.c` line 320).
  `reset_queues_mes` calls `amdgpu_gfx_reset_mes_compute` when
  `amdgpu_mes_queue_reset_by_mes_supported()` is true. That helper
  returns true for GC 12.1 when `mes.sched_version >= 0x7b`.
  `amdgpu_gfx_reset_mes_compute` then calls
  `amdgpu_gfx_mes_reset_queue_start` (legacy queue), `mes_userq_reset`,
  and `amdgpu_amdkfd_reset_mes_queue`. GFX 12.1 does not set
  `use_mmio_for_reset`, so the KFD path uses the packet reset.
- GFX 12.1 interrupt processing calls `kfd_dqm_suspend_bad_queue_mes` on
  `SOC15_INTSRC_CP_BAD_OPCODE` (`kfd_int_process_v12_1.c` line 351), and
  that calls `reset_queues_mes`.

`set_hw_resources` runs during MES init for every pipe.

**Step 5.3**
Record: `reset_hw_queue` only fills a `MESAPI__RESET` packet and calls
`mes_v12_1_submit_pkt_and_poll_completion`. That allocates a writeback
slot, writes the fence into the packet, rings the MES pipe, and polls up
to 2100 ms (longer under SR-IOV).

**Step 5.4**
Record: Reachable from userspace. A hung KFD/compute queue or a bad-
opcode interrupt on GC 12.1, and an SDMA 7.1 queue timeout, enter this
function. It is not an init-only or debug-only path.
`detect_and_reset_hung_queues` is called with `detect_only=true` from
`amdgpu_gfx_reset_mes_compute`, so the actual reset is `reset_hw_queue`.

**Step 5.5**
Record: MES 11 and MES 12.0 already set `reset_queue_only` and use
`offsetof(union MESAPI__RESET, api_status)`. MES 12.1’s detect-and-reset
helper already uses the RESET offset and scheduler pipe. Only
`mes_v12_1_reset_hw_queue` still has the REMOVE_QUEUE offset.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). `mes_v12_1_reset_hw_queue` at lines 377–401 still has the
commented `reset_queue_only`, the unified-MES KIQ pipe choice, and
`offsetof(union MESAPI__REMOVE_QUEUE, api_status)`.
`mes_v12_1_set_hw_resources` does not set `enable_compute_pipe_reset`.
GC 12.1 installs `mes_v12_1_ip_block` (`amdgpu_discovery.c`
`IP_VERSION(12, 1, 0)`). The bug is in this tree.

**Step 6.2**
Record: `git apply --check` returned 0. Clean apply.

**Step 6.3**
Record: No other fix of this function is in the file history.
`ad7c088e31f02` fixed only v11 and v12.0.

## Phase 7: Subsystem

**Step 7.1**
Record: DRM amdgpu, MES firmware scheduler for GC 12.1. Criticality is
IMPORTANT for owners of that GPU (compute and SDMA recovery), peripheral
for everyone else.

**Step 7.2**
Record: `mes_v12_1.c` is actively changed (queue reset, suspend/resume,
multi-XCC). The bug dates from the initial import, not from a later
refactor.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific and platform-specific. GC 12.1 with MES,
including SDMA 7.1 per-queue reset and KFD queue reset when MES firmware
is at least `0x7b`. That version gate is already in this tree.

**Step 8.2**
Record: Triggered when the driver tries to reset one hung queue: KFD
remove failure, CP bad-opcode interrupt, or SDMA ring timeout. Not every
boot. An unprivileged process that can submit GPU work can hit a hang
and then this path. With the default `amdgpu_uni_mes=1`, the packet goes
to the KIQ pipe.

**Step 8.3**
Record: The completion fence is never written where MES looks, so the
poll fails with `-ETIMEDOUT` after about 2.1 seconds and logs “MES
failed to respond”. `reset_queue_only` is clear, so the doorbell is not
a per-queue reset target. KFD then reports that MES may be unrecoverable
and calls `kfd_hws_hang`, which escalates to a GPU reset. Severity is
HIGH: queue-level recovery does not work, and the machine pays a full
GPU reset or a stuck compute process.

**Step 8.4**
Record: Benefit is high for GC 12.1 hang recovery. Risk is low: a few
lines, the same pattern as the MES 11/12.0 fix, and a clean apply. The
pipe-reset bit only changes firmware fallback after a queue reset fails.

## Phase 9: Synthesis

**Step 9.1**
For: wrong `api_status` offset (24 vs 112) makes the fence wait fail;
`reset_queue_only` is disabled so the doorbell is ignored; default
unified MES sends the packet to pipe 1; the same bug was already fixed
for older MES; KFD and SDMA 7.1 call this on real hangs; the version
gate for the new method is already in 7.3.6; the patch is small,
reviewed, and applies cleanly.

Against: no public crash report; `enable_compute_pipe_reset` widens a
failed queue reset into a pipe reset; the first mailing-list version did
not force the scheduler pipe. Neither outweighs a broken recovery path.

Unresolved: full review thread after v1 (lore returned 403). Whether
every MES 12.1 firmware build treats `enable_compute_pipe_reset` as
reserved was not verified; the bit is already in this tree’s v12 API
header, and the author states current firmware needs it.

**Step 9.2**

1. Obviously correct and tested? PASS. Offset mismatch was measured. The
   pattern matches the in-tree v11/v12.0 fix. Maintainer signed off.
2. Fixes a real bug that affects users? PASS. GC 12.1 queue reset is
   live and fails.
3. Important issue? PASS. Hang recovery times out and escalates to an
   HWS hang / GPU reset. Severity HIGH.
4. Small and contained? PASS. One function’s packet setup plus one
   firmware bit.
5. No new features or APIs? PASS. It makes the existing `reset_hw_queue`
   op match the firmware ABI.
6. Can apply to the local tree? PASS. `git apply --check` succeeded on
   v7.3.6.

**Step 9.3**
Record: Not a device-id, quirk, DT, build, or documentation exception.
It qualifies as a normal bug fix.

**Step 9.4**
On this 7.3.6 tree the MES 12.1 per-queue reset path is present, called
from KFD and SDMA hang handling, and cannot complete successfully. The
patch is the same class of fix already taken for MES 11 and MES 12.0,
and it applies as-is.

Verification:
- [Phase 1] Parsed the supplied message: Reviewed-by Jesse Zhang; SOB
  Amber Lin and Alex Deucher; no Fixes/Reported-by/Link
- [Phase 2] Read `mes_v12_1_reset_hw_queue` (lines 377–401) and
  `mes_v12_1_set_hw_resources` (lines 741–745); fence write and
  `-ETIMEDOUT` path at lines 204–255
- [Phase 2] Compiled `offsetof` against `mes_v12_api_def.h`: REMOVE
  `api_status` 24, RESET `api_status` 112, RESET `doorbell_offset_addr`
  24
- [Phase 2] `AMDGPU_MES_SCHED_PIPE` is pipe 0, `AMDGPU_MES_KIQ_PIPE` is
  pipe 1; `amdgpu_uni_mes` default is 1; GC 12.1 copies it into
  `enable_uni_mes`
- [Phase 2] `git apply --check` of the supplied diff: exit 0
- [Phase 3] `git blame` and `git merge-base --is-ancestor e220edf2d6fd6
  HEAD`: bug introduced with initial MES 12.1 support, present in HEAD
- [Phase 3] `ad7c088e31f02` fixed the same offset in `mes_v11_0.c` and
  `mes_v12_0.c` only
- [Phase 3] `b428f83c7c254` is in this tree and requires MES 12.1 sched
  `>= 0x7b` for per-queue reset; subject search found no “Set queue
  reset method for GC 12.1” and no “Fix reset_hw_queue on MES 12.1”
- [Phase 4] Fetched v1 at https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg148746.html and the drm-next-7.4 pull
  listing this commit
- [Phase 4] `b4 dig` was not usable: the fix SHA is not in this repo;
  lore search returned 403
- [Phase 5] Callers: `amdgpu_mes.c` reset helpers, `mes_userq_reset`,
  `sdma_v7_1_reset_queue`, `reset_queues_mes` →
  `amdgpu_gfx_reset_mes_compute`, and `kfd_int_process_v12_1.c` bad-
  opcode path → `kfd_dqm_suspend_bad_queue_mes`
- [Phase 6] `git describe HEAD` = `v7.3.6`; buggy lines still present;
  no prior fix in `mes_v12_1.c`
- [Phase 8] Failure mode: status poll fails with `-ETIMEDOUT`; KFD logs
  an unrecoverable MES state and calls `kfd_hws_hang`
- UNVERIFIED: later-than-v1 review comments on forcing
  `AMDGPU_MES_SCHED_PIPE`, and runtime behavior of
  `enable_compute_pipe_reset` on firmware older than 0x7b

**YES**

 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index f1098118d5c05..8ecd9cc85cd9e 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -378,7 +378,6 @@ static int mes_v12_1_reset_hw_queue(struct amdgpu_mes *mes,
 				    struct mes_reset_queue_input *input)
 {
 	union MESAPI__RESET mes_reset_queue_pkt;
-	int pipe;
 
 	memset(&mes_reset_queue_pkt, 0, sizeof(mes_reset_queue_pkt));
 
@@ -388,17 +387,12 @@ static int mes_v12_1_reset_hw_queue(struct amdgpu_mes *mes,
 
 	mes_reset_queue_pkt.doorbell_offset = input->doorbell_offset;
 	/* mes_reset_queue_pkt.gang_context_addr = input->gang_context_addr; */
-	/*mes_reset_queue_pkt.reset_queue_only = 1;*/
-
-	if (mes->adev->enable_uni_mes)
-		pipe = AMDGPU_MES_KIQ_PIPE;
-	else
-		pipe = AMDGPU_MES_SCHED_PIPE;
+	mes_reset_queue_pkt.reset_queue_only = 1;
 
 	return mes_v12_1_submit_pkt_and_poll_completion(mes,
-			input->xcc_id, pipe,
+			input->xcc_id, AMDGPU_MES_SCHED_PIPE,
 			&mes_reset_queue_pkt, sizeof(mes_reset_queue_pkt),
-			offsetof(union MESAPI__REMOVE_QUEUE, api_status));
+			offsetof(union MESAPI__RESET, api_status));
 }
 
 static int mes_v12_1_map_legacy_queue(struct amdgpu_mes *mes,
@@ -743,6 +737,8 @@ static int mes_v12_1_set_hw_resources(struct amdgpu_mes *mes,
 	mes_set_hw_res_pkt.use_different_vmid_compute = 1;
 	mes_set_hw_res_pkt.enable_reg_active_poll = 1;
 	mes_set_hw_res_pkt.enable_level_process_quantum_check = 1;
+	/* proceeds pipe reset if queue reset fails */
+	mes_set_hw_res_pkt.enable_compute_pipe_reset = 1;
 
 	/*
 	 * Keep oversubscribe timer for sdma . When we have unmapped doorbell
-- 
2.53.0

