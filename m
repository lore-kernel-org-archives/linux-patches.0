Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875420;
	b=zq+Dsfa9fAtmHUGPXddZA4bB9MlTrPtB/y2V0Shcs46S0gmSOqRMXSSLd8qlGv/2cN4P
	 CXnB7j5Zv0DvSUzN5sOUl2fG3Nb4iETxRGQwR3+f4/RU0K7PqdKLXo48D5SSgm6/axeY2
	 2t4biaxxCxa7CEudLEUcMFVPe69u+DRuHxOX1tC+J9kMWR44rhmJfbZJp7sWV+PHhQGk4
	 lX4CSLbj89p8OKFDy5yCOalAI56/wajyEfrf10dZLQmof1XHBLYuFuukaDsnFuvp65vGL
	 MnDVW8wHGnBp0PE404ZHb/3ta27cbj6/RbF/nxBZJ1a8bkrazCcLZPBLoYAnTha3W2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=TJGPfdZSQl3zxEWZVJOl6w7sm035TJFctzMa1H0ZpZA=;
	b=nvTKfHYA0t5ZHgDweYzKsKPKSCL+1eoQd857NhfvLcm4fcyj+FSyGDgDoiJPEpcFSUvm
	 vgJKdOaOny3m3jXXOOxjPGI+PzCvaQZImpR7bcc5mlX4V50B1WqA6QagJQxBe3leumk5E
	 OVTDcSxD4n4F/HjPulk/Nt2fWe9JOL3nN1rKZW/g1h2eiOXC9DQJJu5U4p6PwBcBz/75E
	 NltgfYW29oHzOeG93jJBI2K7Y84nj8qeiPAu1nnHcvBrfAteagfJJGwPVlUgbmBLJWWm4
	 QTWthOuFI2SD7BugLCk3wUwToi+/oP9LjOmRnhESh9ZwClarV9Unp8yJdxWmt8CMIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgS+D0BH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E85B61A813A;
	Mon, 21 Dec 2026 17:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgS+D0BH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC2A51F000D9;
	Mon, 21 Dec 2026 17:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875420;
	bh=TJGPfdZSQl3zxEWZVJOl6w7sm035TJFctzMa1H0ZpZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EgS+D0BHLpYm/CvSe8ZVqNehTOlnVuxqWpkSLC3joMJ/x4Z2ZgkADNAxhNr/zNzms
	 jBseY1DHrFRrlArOJDVRVKRRsev1577k2Oy2/jFovKcZFUmDiheaW2+0xOmH6O/TaR
	 pZKIxtmPRLegYC4R7CGgsATJFc0M+wwuQKxLKrww8gkdKaauNsB0P1DTutI/1JVI59
	 UCDTzqxS1valGKfENhmsJbUa3l8NivZGnsmuKeu1W2VWNVV60JlSHjddGYx6ODr5NP
	 /Wh4sK8NizfJC8nMFRmz7/uRXXRcU0rlpRYDUcSvZ0G/I4LoB8PAPmxrF50lcnYNyN
	 zdo4NWMHl93WQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Prike Liang <Prike.Liang@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] drm/amdgpu/uvd: don't allocate or lock BOs in the direct IB test
Date: Mon, 21 Dec 2026 12:08:45 -0500
Message-ID: <20261221171316.1184659-1210-sashal@kernel.org>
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

From: Prike Liang <Prike.Liang@amd.com>

[ Upstream commit f5a0b3130f43c82a12399110044ab3afbc36fcdd ]

The IB tests run inside GPU recovery, which must not allocate memory with
reclaim, take BO reservation locks or depend on eviction. The direct IB
pool and the job allocation use GFP_ATOMIC for this reason.

amdgpu_uvd_send_msg() still passes the UVD scheduler entity for direct
submissions, so drm_sched_job_init() allocates a scheduler fence with
GFP_KERNEL that the direct submission never uses. It also reserves the
message BO and adds the fence to it, which takes the reservation lock,
can allocate a fence slot with GFP_KERNEL and falls back to a blocking
dma_fence_wait().

Only pass the entity for scheduled submissions. The direct message BO is
only used by the IB test, which waits for each fence itself, so only fence
the BO for scheduled submissions.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1473ee6ae24d5b61c3165c444167a9d2069e1ab9)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `1473ee6ae24d` to the checked-out `v7.3.6` tree.** Its UVD
recovery test can enter memory reclaim, take a buffer-object reservation
lock, and fall back to an uninterruptible fence wait before it reaches
its own timeout. The patch removes those operations from direct
submission. The test already has the hardware fence it needs to order
its two messages. The patch applies cleanly, the patched object builds,
and seven focused call-flow tests passed. Hardware recovery testing
remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/amdgpu/uvd`. Action “don't allocate or
lock.” The intent is to keep the direct indirect-buffer (IB) test safe
during GPU recovery. |
| 1.2 Tags | `Signed-off-by: Prike Liang <Prike.Liang@amd.com>` ·
`Reviewed-by: Christian König <christian.koenig@amd.com>` · `Signed-off-
by: Alex Deucher <alexander.deucher@amd.com>`. These are the complete
trailers. There is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`,
`Link`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies two causes. Passing the scheduler
entity allocates an unused scheduler fence with `GFP_KERNEL`. Attaching
the hardware fence to the message BO requires a reservation lock and can
lead to another `GFP_KERNEL` allocation or a blocking wait. The message
supplies no affected version, field report, or crash trace. |
| 1.4 Hidden fix | This is an explicit recovery correctness fix. The
failure mode follows from the allocation flags, locking, and wait
behavior in the local code. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c`,
with 6 insertions and 5 deletions in `amdgpu_uvd_send_msg()`. |
| 2.2 Both hunks | The first hunk passes `NULL` as the entity for direct
jobs and `&adev->uvd.entity` for scheduled jobs. The second moves
reserve, fence attachment, and unreserve into the scheduled branch. Both
branches still return a fence reference to callers that request one. |
| 2.3 Mechanism | The direct job can bypass scheduler initialization and
still emit a hardware fence. Removing direct BO fence attachment also
removes its reservation lock, conditional fence-list allocation, and
allocation-failure wait. |
| 2.4 Quality | The change is confined to the submission mode that
already manages completion explicitly. Scheduled handle destruction
still collects dependencies and fences its separately allocated BO. The
IB commands, error cleanup, and fence-return interface are preserved. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `4ab91cfbb0f4` introduced the common
`amdgpu_bo_fence()` call in the v4.17 development cycle. `68331d7cf3a9`
introduced the preallocated test BO and explicit post-submit reserve in
the v5.16 cycle. `f7d66fb2ea43` began passing the entity at allocation
time for both modes in the v6.2 cycle. All three are ancestors of local
`HEAD`. |
| 3.2 Fixes target | There is no `Fixes:` target. The introducing diffs
and release-tag ancestry establish the history independently. |
| 3.3 Related changes | `0a2267809fc9` made the UVD test wait explicitly
for the create fence before submitting destroy. `c1aafd6399a3` later
removed an older pre-submit reservation wait. Both are in this tree. The
latter left the post-submit fencing path intact. |
| 3.4 Author | Prike Liang is a recurring AMDGPU recovery contributor.
Local examples include `eb0953398da6` on stopping schedulers before
reset preparation and `d89288af0fd3` on finishing recovery callbacks
before restarting schedulers. `MAINTAINERS` lists reviewer Christian
König and signatory Alex Deucher as AMDGPU maintainers. |
| 3.5 Prerequisites | This tree has the persistent BO, both explicit
waits, the allocator’s null-entity path, and direct hardware-fence
submission. The UVD change can stand alone. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | The October 19 combined UVD/VCE patch
was 5/10. König asked Liang to split it by engine. UVD appeared
separately as 4/9 on October 22 and 3/8 on October 23. The October 23
UVD hunks match the committed edits. König gave his `Reviewed-by` on
October 26. The UVD reply contains no NAK or stable nomination. These
are the revisions I could verify. [Original discussion](https://lore-
kernel.gnuweeb.org/amd-
gfx/20261019064838.2577746-1-Prike.Liang%40amd.com/T/) · [October 22
series](https://lore-kernel.gnuweeb.org/amd-
gfx/20261022083331.3019779-8-Prike.Liang%40amd.com/T/) · [October 23
series and review](https://lore-kernel.gnuweeb.org/amd-
gfx/20261023083422.3049246-6-Prike.Liang%40amd.com/T/) |
| 4.2 Recipients | The submission went to `amd-gfx`. It copied Alex
Deucher, Christian König, Lijo Lazar, Vitaly Prosyak, and Prike Liang.
König reviewed the split UVD patch. [Archived submission and
reply](https://lore-kernel.gnuweeb.org/amd-
gfx/20261023083422.3049246-6-Prike.Liang%40amd.com/T/) |
| 4.3 Bug report | Neither the commit nor the identified UVD discussion
provides a separate incident report, reproducer, or affected-user count.
|
| 4.4 Series dependencies | The adjacent 4/8 addresses VCE’s scheduler-
fence allocation. It changes a different file. The UVD patch builds and
its direct and scheduled paths work in the isolated call-flow tests
without that sibling. [Series discussion](https://lore-
kernel.gnuweeb.org/amd-
gfx/20261023083422.3049246-6-Prike.Liang%40amd.com/T/) |
| 4.5 Stable discussion | I could not verify a separate technical
nomination or objection on the stable list. The direct archive queries
failed, and fallback searches yielded no independent stable discussion
that could inform the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `amdgpu_uvd_send_msg()` is the sole modified
function. |
| 5.2 Callers | `amdgpu_uvd_get_create_msg()` always requests direct
submission. `amdgpu_uvd_get_destroy_msg()` requests direct submission
for the IB test and scheduled submission for DRM file-close cleanup
through `amdgpu_uvd_free_handles()`. |
| 5.3 Callees and lifetime | `amdgpu_job_alloc()` skips
`drm_sched_job_init()` for a null entity. `amdgpu_job_submit_direct()`
reaches `amdgpu_ib_schedule()`, which emits and returns the hardware
fence. UVD software initialization allocates and pins the test BO, and
teardown frees it after ring finalization. The decode test waits after
create and after destroy. If create times out, it returns before writing
destroy into the same BO. |
| 5.4 Reachability | A scheduler job timeout can enter
`amdgpu_device_gpu_recover()`. The ASIC reset path reaches
`amdgpu_device_reinit_after_reset()` → `amdgpu_ib_ring_tests()` → the
UVD `test_ib` callback. This runs while recovery holds the reset-domain
lock. Delayed initialization and the owner-readable `amdgpu_test_ib`
debugfs entry also invoke the ring tests. |
| 5.5 Comparable code | Local JPEG and VCN direct tests already submit
with a null entity. Local VCE has the analogous scheduler-fence issue.
UVD 6.0 and 7.0 encode tests also reference `uvd.ib_bo` through separate
helpers. The common ring-test loop invokes its callbacks sequentially. |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned `v7.3.6` at `1a0388846138`.
The Makefile independently reports `7.3.6`. Both affected operations are
present in the [local submission helper](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c:1107). |
| 6.2 Application | `git apply --check --verbose` succeeded. The local
file and the candidate’s parent have the identical blob `cd35ff7ca864`.
No context adjustment or prerequisite patch is needed. |
| 6.3 Equivalent fix | Local history contains the earlier timeout and
wait changes. Inspection of `HEAD` confirms that it still passes the
entity and still reserves and fences the BO after a direct submission. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, driver-specific. The affected
callback is registered by the AMDGPU UVD 3.1, 4.2, 5.0, 6.0, and 7.0
implementations. |
| 7.2 Activity | The last 20 local AMDGPU commits include fixes for
eviction fencing, reset handling, and multimedia initialization. UVD-
specific history also shows recent teardown and ring-initialization
fixes. Blame dates the two operations under review much earlier. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems running `CONFIG_DRM_AMDGPU` with a ready
UVD ring that uses this callback. A reset can run the test independently
of whether the workload that timed out was decoding video. |
| 8.2 Trigger | Each direct test message enters the scheduler-fence
allocator and BO reservation path on success. Memory reclaim depends on
allocation pressure. The uninterruptible wait requires fence-slot
reservation to fail. A direct unprivileged way to force those conditions
and their field frequency are unverified. |
| 8.3 Severity | **HIGH** for GPU availability. On fence-slot allocation
failure, `amdgpu_bo_fence()` calls `dma_fence_wait(f, false)` with
`MAX_SCHEDULE_TIMEOUT`. If the test command fails to complete, recovery
can stall there before the caller reaches `dma_fence_wait_timeout()`.
The DMA-fence locking rules also expressly prohibit reservation locking
and `GFP_KERNEL` allocation in paths needed for fence completion. [BO
fencing](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c:1443) · [Fence
wait](/home/sasha/linux-cve/include/linux/dma-fence.h:742) · [DMA-fence
locking rules](/home/sasha/linux-cve/drivers/dma-buf/dma-fence.c:93) |
| 8.4 Trade-off | **High benefit on affected systems, low regression
risk.** The fix removes a wait that can defeat recovery’s timeout. The
hardware fence, pinned test buffer, and scheduled BO fencing account for
the synchronization and lifetime requirements on both paths. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the reachable recovery
path, the explicit DMA-fence locking rules, the unbounded fallback ahead
of a bounded test, the existing per-message waits, maintainer review,
and a clean local build. The main limitation is validation on physical
UVD hardware. Field incidence and exhaustive mailing-list history remain
unknown.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Maintainer review,
successful patched-object build, and seven focused tests of direct and
scheduled control flow. Hardware reset behavior was not exercised. |
| Fixes a real bug affecting users | **PASS** | The local recovery
callback executes the reclaim-capable allocator and reservation path. |
| Fixes an important issue | **PASS** | The allocation-failure fallback
can stall GPU recovery before its timeout. |
| Small and contained | **PASS** | One function, one file, 6 additions
and 5 deletions. |
| No new feature or API | **PASS** | The changes are internal to an
existing submission helper. |
| Applies to the local tree | **PASS** | Exact preimage, successful
apply check, and successful compilation. |

**9.3 Record:** No exception is needed. This qualifies as a runtime
recovery fix.

**9.4 Record:** The verified recovery hazard and the existing
synchronization justify taking the UVD patch on its own for `v7.3.6`.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Read the supplied message and `git show -s --format=fuller
1473ee6ae24d`. Confirmed authorship, intent, and all three trailers. |
| 2 | Inspected `git show --numstat` and both diff hunks against the
local function. Confirmed the 6/5 count, branch placement, and common
fence-return code. |
| 3 | Ran line-range `git blame`, inspected the introducing and follow-
up diffs, and checked ancestry with `git merge-base --is-ancestor`
against release tags and `HEAD`. Checked path-limited file and author
histories and the AMDGPU entry in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, retried the lookup, and ran its `-a` and `-w`
modes. Lore returned server errors. Manual archive and mirror searches
recovered the three postings, split request, recipients, and final
review. Direct stable-list searches remained inconclusive. |
| 5 | Used local symbol searches and read the UVD callers, BO allocation
and teardown, job allocation and submission, fence implementations,
reset dispatch, debugfs entry, ring tables, and sibling tests. Confirmed
the [test’s two waits](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c:1311) and [reset-time
invocation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:5247). |
| 6 | Checked `HEAD`, Makefile version, file history, blob IDs, and
patch applicability. Built the exact patched `amdgpu_uvd.o` with Kbuild
in a temporary x86-64 build with `CONFIG_DRM_AMDGPU=y`. Confirmed the
expected symbols with `nm` and verified the checkout’s UVD source was
untouched. |
| 7 | Checked the AMDGPU Kconfig and Makefile, UVD callback
registrations, maintainer list, and the last 20 subsystem commits. |
| 8 | Traced both `GFP_KERNEL` allocations, the TTM reservation lock,
fence-slot failure, `MAX_SCHEDULE_TIMEOUT`, and the caller’s error
handling. Ran the original and patched functions with mocked kernel
dependencies for seven cases each: direct success, create timeout,
destroy timeout, job allocation failure, direct submission failure,
scheduled success, and scheduled dependency failure. All checks passed.
|
| 9 | Compared the evidence with the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8). The environment exposed no `/dev/dri` device, so physical
GPU recovery, hardware timing, and field incidence remain
**unverified**. |

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c
index cd35ff7ca8642..d88dde859615d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c
@@ -1115,7 +1115,8 @@ static int amdgpu_uvd_send_msg(struct amdgpu_ring *ring, struct amdgpu_bo *bo,
 	uint64_t addr;
 	int i, r;
 
-	r = amdgpu_job_alloc_with_ib(ring->adev, &adev->uvd.entity,
+	r = amdgpu_job_alloc_with_ib(ring->adev,
+				     direct ? NULL : &adev->uvd.entity,
 				     AMDGPU_FENCE_OWNER_UNDEFINED,
 				     64, direct ? AMDGPU_IB_POOL_DIRECT :
 				     AMDGPU_IB_POOL_DELAYED,
@@ -1160,11 +1161,11 @@ static int amdgpu_uvd_send_msg(struct amdgpu_ring *ring, struct amdgpu_bo *bo,
 			goto err_free;
 
 		f = amdgpu_job_submit(job);
-	}
 
-	amdgpu_bo_reserve(bo, true);
-	amdgpu_bo_fence(bo, f, false);
-	amdgpu_bo_unreserve(bo);
+		amdgpu_bo_reserve(bo, true);
+		amdgpu_bo_fence(bo, f, false);
+		amdgpu_bo_unreserve(bo);
+	}
 
 	if (fence)
 		*fence = dma_fence_get(f);
-- 
2.53.0

