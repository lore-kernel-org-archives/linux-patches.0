Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875079;
	b=2tPNZEonchMCuS4n9E1+soVSjE0FR7l7awg6mTtBoiMnSkhNvJmT4vrqZ0DQQiDter6E
	 04Z9ZB5ggNGlSmcb6s1sCz6hQdQmBiUtiGVeGLoszfZ2yaWGIDs91shFH5TNCVV7YEkY1
	 27Iea99ZJqTK16ddsTv27nHiyrYR0MiXsNCU81AZM60XwoORJjADVJA5dDqZM17AAE7wU
	 BT5Ck915C9mu75/44+akR2cVd97HvgGPA75lkIdPCYlyLkjQJpYVlEE2gWFK36jq6MHqt
	 eKgI4OvsKG+QCqF9J3dVBON2fYRS0WFofPNxriJ4WX6MOlMlPtnGtLx514SdeLRu29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=T2Fco/+wIkLYpn777s1Tc8PPe8nE7i1bLljSb2XLnpU=;
	b=cS3/J5uF5BJNyrAGxDgQMXeaBSlgXUIPK5n8bBoqwSWSL8/o8UyrRNH0MWXqRrFwiYqi
	 qzXINtG9XgCJ0OIAMCV1OJKOA5WMAux0b4xtm6b+vtW82U84OkZ6R5aCILlwT/GPPRUyf
	 1hMig8tELtLZ6Jzh2+z6lL3YEhn5Fs6aF1/JHG18k5izRNByBKOEDaIZ1qdvDjlNuE6P1
	 UStUynEoYaq9w8wa4uXb/bsuxYmtEjirBbzavKYipodVHkjhwEnHwFACdgFN3SIUajoSM
	 yGgz4ZRD2OVFNB8k7qtPokenOFRnnePTsSH86uaG2cOa/GbR9Pyu5c12bedPWHeiyDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSfHyd9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF4B6073B69;
	Mon, 21 Dec 2026 17:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSfHyd9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EFE51F000D9;
	Mon, 21 Dec 2026 17:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875079;
	bh=T2Fco/+wIkLYpn777s1Tc8PPe8nE7i1bLljSb2XLnpU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nSfHyd9Pn9SS/tsucUUMxaziRKhxQAiTWpEPzJ6zEGeGu5LmvvcHffrAH/V1064ro
	 WwTIFojnt3O57BDW9f9VU1uKEuWUct5simK6BKty73X4XWrUN/TtVFlGJV+PwCM9Oi
	 clYvxk+k/2/BLzMryh5FtSqeXvfQl7aDjcrEWpOC7jhdy+0QZ1zqg/kzM4MwSt6GMV
	 F1dijE+qS98Ir7ZWvWzoMvu5lgMi4FuJiFMC/UNOKTtUmQxKgCFVsT/5SSmL804fw3
	 xkzGuDGkUkUNuoE9G/XeAeqdzPH6qF05kjACp5HuwMNwAc/5I5xYTivz/bGMJzW7lN
	 qEgQx/BVq/eHA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alex Sierra <alex.sierra@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: fix master_xcc_ids[] indexing for non-zero xcc_id
Date: Mon, 21 Dec 2026 12:05:44 -0500
Message-ID: <20261221171316.1184659-1029-sashal@kernel.org>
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

[ Upstream commit 2d9a33154adc52cecff780ec515559a9a53d1fe6 ]

add_hw_queue, remove_hw_queue, set_hw_resources_1 and inv_tlbs_pasid
read master_xcc_ids[MES_PIPE_INST(xcc_id, SCHED)]. That only worked
for xcc_id == 0; with a non-zero target (e.g. partition-1 master in
DPX) it read an uninitialised slot. Index by xcc_id consistently, and
fix the related shared_cmd_buf_gpu_addr[] index in
set_hw_resources_1() to use MES_PIPE_INST(master_xcc_id, pipe).
All indexing stays in logical XCC space, so this remains correct with
harvested XCCs; the existing ip_map / GET_INST() translation handles
the logical-to-physical conversion at the HW register boundary.

Signed-off-by: Alex Sierra <alex.sierra@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is v7.3.6, and it still has the broken `master_xcc_ids[]`
lookup. This patch should be backported here: on GFX 12.1 with more than
one XCC, DPX/QPX cooperative MES reads the wrong master and programs the
wrong shared command buffer.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [drm/amdgpu] [fix] [index `master_xcc_ids[]` by
logical `xcc_id` instead of `MES_PIPE_INST()` when cooperative MES
targets a non-zero XCC].

**Step 1.2.** Tags present:
- `Signed-off-by: Alex Sierra <alex.sierra@amd.com>` (author)
- `Signed-off-by: Alex Deucher <alexander.deucher@amd.com>` (amdgpu
  maintainer)

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`,
`Link:`, or `Cc: stable`. Absence of `Fixes:` and `Cc: stable` is
expected for this review and is not a negative signal.

**Step 1.3.** Record: `add_hw_queue`, `remove_hw_queue`,
`set_hw_resources_1`, and `inv_tlbs_pasid` read
`master_xcc_ids[MES_PIPE_INST(xcc_id, SCHED)]`. That index matches the
writer only for `xcc_id == 0`. A non-zero target (the example given is
the partition-1 master in DPX) reads a slot
`mes_v12_1_setup_coop_mode()` never wrote. `set_hw_resources_1()` also
uses `shared_cmd_buf_gpu_addr[master_xcc_id + pipe]` instead of
`MES_PIPE_INST(master_xcc_id, pipe)`. Symptom is wrong MES instance and
wrong shared command-buffer GPU address. No stack trace, crash log, or
version range in the message. Root cause as stated: pipe-instance index
versus logical XCC index. Harvested XCCs stay in logical space;
`GET_INST()` converts at the register boundary.

**Step 1.4.** Record: This is an explicit bug fix, not a disguised
cleanup. The subject verb is "fix" and the body describes a wrong array
index with a concrete wrong result.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file,
`drivers/gpu/drm/amd/amdgpu/mes_v12_1.c`. About 8 lines added and 10
removed in the submitted patch (`18 ++++++++----------`). Functions
changed: `mes_v12_1_add_hw_queue`, `mes_v12_1_remove_hw_queue`,
`mes_v12_1_set_hw_resources_1`, `mes_v12_1_inv_tlbs_pasid`. Scope:
single-file surgical fix.

**Step 2.2.** Before and after, all four sites gated by
`mes->enable_coop_mode` (and, for `set_hw_resources_1`, also sched pipe
or KIQ firmware `>= 0x74`):

- `add_hw_queue` / `remove_hw_queue` / `inv_tlbs_pasid`: `inst =
  MES_PIPE_INST(xcc_id, AMDGPU_MES_SCHED_PIPE)` then
  `master_xcc_ids[inst]` becomes `master_xcc_ids[xcc_id]`. The resulting
  id is passed to `mes_v12_1_submit_pkt_and_poll_completion()`.
- `set_hw_resources_1`: `master_xcc_ids[MES_PIPE_INST(xcc_id, pipe)]`
  becomes `master_xcc_ids[xcc_id]`, and
  `shared_cmd_buf_gpu_addr[master_xcc_id + pipe]` becomes
  `shared_cmd_buf_gpu_addr[MES_PIPE_INST(master_xcc_id, pipe)]`.

`MES_PIPE_INST(xcc_id, pipe_id)` is `xcc_id * AMDGPU_MAX_MES_PIPES +
pipe_id` with `AMDGPU_MAX_MES_PIPES == 2` and sched pipe `== 0`, so the
old lookup is `master_xcc_ids[xcc_id * 2]`. The writer in
`mes_v12_1_setup_coop_mode()` stores by `xcc_id`:

```1860:1872:drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
        case AMDGPU_SPX_PARTITION_MODE:
                adev->mes.enable_coop_mode = 1;
                adev->mes.master_xcc_ids[xcc_id] = 0;
                break;
        case AMDGPU_DPX_PARTITION_MODE:
                adev->mes.enable_coop_mode = 1;
                adev->mes.master_xcc_ids[xcc_id] =
                        (xcc_id/num_xcc_per_xcp) * (num_xcc / 2);
                break;
        case AMDGPU_QPX_PARTITION_MODE:
                adev->mes.enable_coop_mode = 1;
                adev->mes.master_xcc_ids[xcc_id] =
                        (xcc_id/num_xcc_per_xcp) * (num_xcc / 4);
```

The shared buffer is allocated and freed at `MES_PIPE_INST(xcc_id,
pipe)` (`mes_v12_1_allocate_shared_cmd_buf`, `mes_v12_1_sw_fini`). The
new lookup matches that. The old `master + pipe` matches only when the
master id is 0 (`MES_PIPE_INST(0, pipe) == pipe`).

**Step 2.3.** Record: [logic / correctness] [readers used a pipe-slot
index into an array filled by logical XCC id, so non-zero XCCs saw a
zero slot (`adev` comes from `kzalloc` in `__devm_drm_dev_alloc`) or
another XCC's master. Queue add/remove and PASID TLB invalidation were
submitted on the wrong MES ring. `set_hw_resources_1` programmed another
partition's shared command-buffer address into hardware.]

`submit_pkt` indexes `mes->ring[MES_PIPE_INST(xcc_id, pipe)]` with no
bounds check. With zero-fill, a missed slot yields 0, which is in range
(`AMDGPU_MAX_MES_INST_PIPES` is `2 * AMDGPU_MAX_GC_INSTANCES` = 16).
This is wrong-target behavior, not a kernel out-of-bounds read of
`master_xcc_ids` itself. The fixed indexes stay in range: logical
`xcc_id < num_xcc <= 8`, and `MES_PIPE_INST(master, pipe)` is at most
15.

**Step 2.4.** Record: The fix matches the writer and the allocator.
`xcc_id == 0` is unchanged (`MES_PIPE_INST(0, 0) == 0`). SPX writes 0
into every `master_xcc_ids[xcc_id]`, so SPX results stay 0 and
`MES_PIPE_INST(0, pipe) == pipe`. Only DPX/QPX non-zero masters change,
which is the broken path. No new API, no lock, no data-structure change.
Regression risk is low. The new comment in `inv_tlbs_pasid` points at
`add_hw_queue` for a rationale that is only in the commit message; that
does not affect behavior.

## Phase 3: Git history

**Step 3.1.** Record: The bad reads were introduced in `75053887d6d8f5`
("drm/amdgpu/mes12_1: add cooperative dispatch support", Jack Xiao,
2025-03-10), which both wrote `master_xcc_ids[xcc_id] = 0` and read
`master_xcc_ids[MES_PIPE_INST(...)]`. That mismatch was harmless in SPX
because every master is 0. It became user-visible when `aa0f09f93dfb3b`
(Mukul Joshi, 2025-08-07, "Rework MES initialization on GFX 12.1")
stored non-zero DPX/QPX masters at `[xcc_id]` and left the readers
unchanged. `shared_cmd_buf_gpu_addr[master_xcc_id + pipe]` comes from
`6a42895ac1b71` (Shaoyun Liu, 2026-03-04). All three commits are
ancestors of HEAD.

**Step 3.2.** No `Fixes:` tag. The introducing commits above are in this
tree. Not applicable beyond that.

**Step 3.3.** Record: Recent history of `mes_v12_1.c` is GFX 12.1 MES
work (coop mode, per-XCC TLB invalidate, unified MES init). `git log
--grep=master_xcc -- mes_v12_1.c amdgpu_mes.h` found no earlier indexing
fix. The patch is standalone. The "7/7" numbering is Alex Deucher's
2026-08-21 amd-gfx batch, not a dependency chain. The other six patches
touch `imu_v12_1.c`, `kfd_migrate.c`, and `soc_v1_0.c`.

**Step 3.4.** Record: Alex Sierra is an AMD MES/KFD developer (Reviewed-
by on `aa0f09f93dfb3b`). Alex Deucher is the amdgpu maintainer and
applied the patch in the drm-next-7.4 pull.

**Step 3.5.** Record: No prerequisite commit. `master_xcc_ids`,
`MES_PIPE_INST`, `enable_coop_mode`, `shared_cmd_buf_gpu_addr`, and the
`kiq_version >= 0x74` condition are already in this file. The patch can
apply on its own.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig` cannot be used: the commit is not in this
checkout, and lore.kernel.org returned an Anubis challenge. The original
mail is in the amd-gfx archive for August 2026:

- Subject: `[PATCH 7/7] drm/amdgpu: fix master_xcc_ids[] indexing for
  non-zero xcc_id`
- Message-ID: `20260821160541.752029-7-alexander.deucher@amd.com`
- Date: Fri, 21 Aug 2026
- https://lists.freedesktop.org/archives/amd-gfx/2026-August.txt.gz

The diff in that mail matches the candidate. No v2/v3 of this patch
showed up in the July–September archives. No replies, NAKs, or `Cc:
stable` suggestions were attached to that message-id. It was later
listed in Alex Deucher's drm-next-7.4 pull (10 Sep 2026,
https://lists.freedesktop.org/archives/amd-
gfx/2026-September/152797.html).

**Step 4.2.** Record: Sent by the maintainer on amd-gfx as part of an
already-signed-off batch. No separate public Reviewed-by on this patch.
No NAK.

**Step 4.3.** No `Link:` or `Reported-by`. No separate bug report found.
The failure mode is described by the author and matches the code.

**Step 4.4.** Record: Patch 7/7 does not depend on patches 1–6. Those
change IMU partition registers, KFD migration memory type, and which
partition modes `soc_v1_0` accepts.

**Step 4.5.** Record: No stable-list discussion found in the amd-gfx
thread. A dedicated search of stable@ was not completed (lore blocked).
UNVERIFIED whether anyone later asked stable@ to take it. That absence
is not a reason to reject.

## Phase 5: Call paths

**Step 5.1.** Record: `mes_v12_1_add_hw_queue`,
`mes_v12_1_remove_hw_queue`, `mes_v12_1_set_hw_resources_1`,
`mes_v12_1_inv_tlbs_pasid`.

**Step 5.2.** Callers in this tree:
- `add_hw_queue` / `remove_hw_queue` are `amdgpu_mes_funcs` methods. KFD
  `add_queue_mes` / remove paths call them with `xcc_id =
  ffs(dqm->dev->xcc_mask) - 1`, which is non-zero when a partition's
  lowest XCC is not 0. User-queue map (`mes_userqueue.c`) leaves
  `xcc_id` at 0 after `memset`, so that path does not hit the bug.
- `set_hw_resources_1` is called from `mes_v12_1_kiq_hw_init` and
  `mes_v12_1_xcc_hw_init` for every `xcc_id` when `adev->enable_uni_mes`
  is set.
- `inv_tlbs_pasid` is `gmc_v12_1_flush_gpu_tlb_pasid`, hooked as
  `gmc_v12_1_gmc_funcs.flush_gpu_tlb_pasid`. It sets `input.xcc_id =
  inst` and returns early unless `amdgpu_gfx_is_master_xcc()` (`xcc_id %
  num_xcc_per_xcp == 0`). Compute VM flushes
  (`amdgpu_vm_flush_compute_tlb`, used by `kfd_flush_tlb`) walk
  `pdd->dev->xcc_mask` and pass each XCC, including non-zero partition
  masters.

**Step 5.3.** The changed functions build an MES packet and call
`mes_v12_1_submit_pkt_and_poll_completion`, which writes the packet to
`mes->ring[MES_PIPE_INST(xcc_id, pipe)]`. `set_hw_resources_1` also
stores `coop_sch_shared_mc_addr` in that packet.

**Step 5.4.** Record: Reachable from driver init on every multi-XCC GFX
12.1 device with unified MES, and from KFD compute VM TLB flushes and
queue map/unmap on a non-zero partition. `amdgpu_uni_mes` defaults to 1
(`amdgpu_drv.c`). Coop mode is enabled only when `num_xcc > 1` and the
mode is SPX, DPX, or QPX. CPX forces `enable_coop_mode = 0`. GFX 12.1 is
`IP_VERSION(12, 1, 0)` in `amdgpu_discovery_set_mes_ip_blocks`;
`soc_v1_0_init_soc_config` groups XCCs 4 per AID. Single-XCC and gfx12.0
(`mes_v12_0`) do not use this file's coop path.

**Step 5.5.** The same wrong index is repeated in the four functions
this patch changes. `mes_v12_0.c` does not use `master_xcc_ids`. No
sibling copy of this bug was found outside `mes_v12_1.c`.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`). The buggy reads are still at
`mes_v12_1.c` lines 294–297, 355–358, 666–683, and 948–952. The bug has
been in this tree since the GFX 12.1 coop-mode commits above, which are
ancestors of HEAD.

**Step 6.2.** Record: Clean apply expected. The pre-change lines in this
checkout match the patch context (same expressions, same surrounding
calls). No conflicting local edit.

**Step 6.3.** Record: No other fix for this index is in the file
history.

## Phase 7: Subsystem

**Step 7.1.** Record: [DRM amdgpu MES, GFX 12.1] [IMPORTANT for users of
that GPU, PERIPHERAL relative to the whole kernel]. It is not core
mm/sched/VFS. It is on the init and GPU VM/TLB path of a multi-XCC
compute GPU.

**Step 7.2.** Record: `mes_v12_1.c` is actively changing (dozens of
commits through 2026). The bug is in that new multi-XCC support, not in
a long-stable single-XCC path.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and config-specific. Affected: GFX
12.1, `num_xcc > 1`, `amdgpu_uni_mes` (default 1), partition mode DPX or
QPX. SPX keeps working because every stored master is 0. CPX disables
coop mode. Other GPUs do not link this IP block.

**Step 8.2.** Trigger: every MES hardware init of a non-zero XCC
(`set_hw_resources_1`), plus KFD queue add/remove and compute PASID TLB
flush when the XCC id is a non-zero partition master. Not an
unprivileged CPU-memory attack. A process that can use the GPU's compute
partition can cause the wrong TLB invalidate. The init mis-programming
happens with no userspace action.

**Step 8.3.** Record: [wrong MES ring and wrong shared command-buffer
GPU address programmed into the scheduler; TLB invalidation for a non-
zero partition master goes to XCC 0, so that partition keeps stale GPU
translations] [HIGH for the affected GPU]. With `kzalloc`, the unread
slot is 0, so this is not a host out-of-bounds crash. It is a GPU
correctness failure: cooperative dispatch uses another partition's
buffer, and PASID invalidation does not run on the partition that owns
the mappings. That is GPU faults, hangs, or stale translations on that
partition. `amdgpu_gfx_is_master_xcc` is true for every `xcc_id`
divisible by `num_xcc_per_xcp`, so partition masters other than 0 do
take the TLB path.

**Step 8.4.** Record: [Benefit: high for GFX 12.1 DPX/QPX; those modes
were added specifically so non-SPX init would work, and this path is
still wrong] [Risk: very low, index-only, SPX and xcc 0 unchanged, in-
bounds] [Favor backport].

## Phase 9: Synthesis

Evidence for backporting:
- Real index bug, confirmed against the writer in
  `mes_v12_1_setup_coop_mode` and the allocator index `MES_PIPE_INST`.
- Present and unfixed in v7.3.6. Introducing commits are in this tree.
- Breaks supported DPX/QPX cooperative MES on the default unified-MES
  path, including boot-time resource programming and compute TLB
  flushes.
- Small, obvious, no new ABI, no dependency on the rest of the 7-patch
  mail batch.
- Maintainer signed-off and took it into drm-next-7.4. No NAK.

Evidence against:
- Narrow hardware and mode (not SPX, not CPX, not single-XCC, not
  gfx12.0).
- Zero-filled missed slots, so this is not a host KASAN bug.
- No public `Tested-by` or stable nomination on the thread.

Unresolved:
- Could not run `b4 dig` or open lore (Anubis). The amd-gfx mbox copy is
  the original submission.
- Did not confirm a later stable@ request.

Stable checklist:
1. Obviously correct and tested? PASS on inspection (index matches
   writer and allocator). Public `Tested-by` was not found; maintainer
   applied it to drm-next.
2. Fixes a real bug that affects users? PASS. DPX/QPX multi-XCC GFX 12.1
   with unified MES.
3. Important? PASS. Wrong scheduler target and missed PASID TLB
   invalidation on a partition (HIGH, GPU faults/hangs/stale
   translations), not a host oops.
4. Small and contained? PASS. One file, index changes only.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The pre-change code is here and matches
   the patch.

Exception category: none. It qualifies as a normal bug fix.

**YES**

 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index 8ecd9cc85cd9e..6e8a1c8587921 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -291,10 +291,9 @@ static int mes_v12_1_add_hw_queue(struct amdgpu_mes *mes,
 {
 	union MESAPI__ADD_QUEUE mes_add_queue_pkt;
 	int xcc_id = input->xcc_id;
-	int inst = MES_PIPE_INST(xcc_id, AMDGPU_MES_SCHED_PIPE);
 
 	if (mes->enable_coop_mode)
-		xcc_id = mes->master_xcc_ids[inst];
+		xcc_id = mes->master_xcc_ids[xcc_id];
 
 	memset(&mes_add_queue_pkt, 0, sizeof(mes_add_queue_pkt));
 
@@ -352,10 +351,9 @@ static int mes_v12_1_remove_hw_queue(struct amdgpu_mes *mes,
 {
 	union MESAPI__REMOVE_QUEUE mes_remove_queue_pkt;
 	int xcc_id = input->xcc_id;
-	int inst = MES_PIPE_INST(xcc_id, AMDGPU_MES_SCHED_PIPE);
 
 	if (mes->enable_coop_mode)
-		xcc_id = mes->master_xcc_ids[inst];
+		xcc_id = mes->master_xcc_ids[xcc_id];
 
 	memset(&mes_remove_queue_pkt, 0, sizeof(mes_remove_queue_pkt));
 
@@ -657,7 +655,7 @@ static int mes_v12_1_set_hw_resources_1(struct amdgpu_mes *mes,
 					  int pipe, int xcc_id)
 {
 	union MESAPI_SET_HW_RESOURCES_1 mes_set_hw_res_1_pkt;
-	int master_xcc_id, inst = MES_PIPE_INST(xcc_id, pipe);
+	int master_xcc_id;
 
 	memset(&mes_set_hw_res_1_pkt, 0, sizeof(mes_set_hw_res_1_pkt));
 
@@ -667,14 +665,14 @@ static int mes_v12_1_set_hw_resources_1(struct amdgpu_mes *mes,
 	mes_set_hw_res_1_pkt.mes_kiq_unmap_timeout = 100;
 
 	/* From version 0x74 above, pipe1 support use shared command buffer
-	   to distribute some tasks on individual XCCs*/
+ 	   to distribute some tasks on individual XCCs*/
 	if (mes->enable_coop_mode &&
 	    ((pipe == AMDGPU_MES_SCHED_PIPE) ||
 	    ((mes->kiq_version & AMDGPU_MES_VERSION_MASK) >= 0x74))) {
-		master_xcc_id = mes->master_xcc_ids[inst];
+		master_xcc_id = mes->master_xcc_ids[xcc_id];
 		mes_set_hw_res_1_pkt.mes_coop_mode = 1;
 		mes_set_hw_res_1_pkt.coop_sch_shared_mc_addr =
-			mes->shared_cmd_buf_gpu_addr[master_xcc_id + pipe];
+			mes->shared_cmd_buf_gpu_addr[MES_PIPE_INST(master_xcc_id, pipe)];
 	}
 
 	return mes_v12_1_submit_pkt_and_poll_completion(mes, xcc_id, pipe,
@@ -941,11 +939,11 @@ static int mes_v12_1_inv_tlbs_pasid(struct amdgpu_mes *mes,
 {
 	union MESAPI__INV_TLBS mes_inv_tlbs;
 	int xcc_id = input->xcc_id;
-	int inst = MES_PIPE_INST(xcc_id, AMDGPU_MES_SCHED_PIPE);
 	int ret;
 
+	/* See mes_v12_1_add_hw_queue() for the indexing rationale. */
 	if (mes->enable_coop_mode)
-		xcc_id = mes->master_xcc_ids[inst];
+		xcc_id = mes->master_xcc_ids[xcc_id];
 
 	memset(&mes_inv_tlbs, 0, sizeof(mes_inv_tlbs));
 
-- 
2.53.0

