Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873427;
	b=KRDOLfdiVEvJSOSTanfePYmYkpi5abfrjwNlY0lg34MkaK0+4Hnyw4pV3001Bpxh1U2F
	 UhG4zoD6FCo86nrDBO4hfEavIelgKYlJWflKaTCxzOTTCtXkMPMSC8+xAX5YwN8i2CV3E
	 l8XC0VuUQudbNq82OdeZvUM06/IyXu/oPbKVBCMG8eQboVdUan9qsDcQ4jao71SL7awZI
	 U3+95u4n+RXWApArIg+/AXiUZYvouH9Y14qiqZIqQEHF4taB4xT7/E0lXNpzoH8YL7U8L
	 5SBCxgShvd38pQXf6ZW5/2smakQ1nXnZyZ3WxyC1Oi8XVkFkpDgnqb3vTYysCzd3v/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=uAE+KGgpmwFk1mvrrUkuE1V9e0m8Kz88RR0EiJYsfYY=;
	b=XDNM3tO4/PTLp9F2aMDK8HKAFbWSPkOus7LGTlhNXB9U8IgaGq77WNa7vxkdHtvfavv3
	 4/p5IzQ/GvsqiJpuKIUDyRiMdffkJ/IfHXqqAynulMIcU3mZ5wRbB25gd6Z+tOS11hrTt
	 jFRWklzHOBO5c30jEN7RWxIKKOrupeKHKROTqPlOrip/5Sd4I5NhPiFBOlNVVXkqQXX/o
	 FeKqdi2q6M8b6ThrafllxHKDyxJgAa0sQ6Qz8K/5mHzWn+cWxHi2AQymSY4dTPnJ9tBkR
	 c9wgyiSxSZDYCiTdDmWAbl7gERK+O+HyG2yBbbdgihIfjieHk6sbvfNknww+ZagnUbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAKn55ep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3938F606F399;
	Mon, 21 Dec 2026 17:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAKn55ep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3B31F00AC4;
	Mon, 21 Dec 2026 17:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873427;
	bh=uAE+KGgpmwFk1mvrrUkuE1V9e0m8Kz88RR0EiJYsfYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lAKn55epoe7S0YqjNsA6L/9ByeKXcpaollXjF/b9hNi4/g9N8kFwWao7+0/m+bToL
	 lY/uqLpHxP4XG703FWXvAu7ZkbWPhSs/poIUycvu/MXioyrzHQOQ9r5AraF5/o3L9x
	 yLLNZaRoSyQWMPxLnj84+c41D5c/oA3bjuzFW/wtRtXeLgQuP/+EiW9kzQCyz6bdro
	 x3/1rYPwY9Gj2I9KGKOZ6NGhGjP4k2dSoD/MwnhkPJw/KdIaFL/ZZDVMpZ3lWX4Ol3
	 0g0f7t3V+tgsgoj4j2BMTF6VHIC4AbQqsLXxdplpcfDoDp8a1eR0QCro3jzjFmugX9
	 qCO1wjQdaC+xA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Prike Liang <Prike.Liang@amd.com>,
	Leo Liu <leo.liu@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] drm/amdgpu/vce: don't allocate a scheduler fence in the direct IB test
Date: Mon, 21 Dec 2026 11:50:37 -0500
Message-ID: <20261221171316.1184659-122-sashal@kernel.org>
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

From: Prike Liang <Prike.Liang@amd.com>

[ Upstream commit e23621a91bb59d22c2e7a0a1b680f3d4acbbdce1 ]

The IB tests run inside GPU recovery, which must not allocate memory with
reclaim. The direct IB pool and the job allocation use GFP_ATOMIC for
this reason.

amdgpu_vce_get_create_msg() and amdgpu_vce_get_destroy_msg() still pass
the VCE scheduler entity for direct submissions, so drm_sched_job_init()
allocates a scheduler fence with GFP_KERNEL that the direct submission
never uses.

The create message is always submitted directly, so don't pass the entity
there. The destroy message also goes through the scheduler when the
handles of a closed file are freed, so only pass the entity for those
scheduled submissions.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
Cc: Leo Liu <leo.liu@amd.com>
Reviewed-by: Leo Liu <leo.liu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 995905389d93b19e9b77cf11cae16454458bf8dd)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `995905389d93` to the checked-out Linux v7.3.6 tree.** Its
VCE ring test makes two unnecessary `GFP_KERNEL` scheduler-fence
allocations during GPU recovery, before the driver restarts the
scheduler workqueues. Either allocation can enter direct reclaim or fail
the ring test. The patch removes both allocations and preserves
scheduled destruction of handles left open at file close. It applies
cleanly, the patched VCE object builds, and all three submission cases
passed a focused routing test.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/amdgpu/vce`. Action “don't allocate.” The
stated intent is to avoid allocating a scheduler fence for a directly
submitted indirect buffer (IB). |
| 1.2 Tags | `Signed-off-by: Prike Liang <Prike.Liang@amd.com>` · `Cc:
Leo Liu <leo.liu@amd.com>` · `Reviewed-by: Leo Liu <leo.liu@amd.com>` ·
`Signed-off-by: Alex Deucher <alexander.deucher@amd.com>`. There is no
`Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, `Link`, or stable Cc
trailer. The supplied provenance identifies `995905389d93`. |
| 1.3 Body | The author identifies a mismatch between allocation and
submission. Passing the VCE entity initializes a scheduler job even
though the test submits directly to hardware. The body explains the
reclaim hazard and the separate file-close case. It gives no affected
version, crash trace, reproducer, or observed hang. |
| 1.4 Hidden fix | This is an explicit recovery-correctness fix. The
significant change is removing a reclaim-capable allocation from work
that must complete for GPU recovery to progress. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c`,
with 3 insertions and 2 deletions across two static helpers. |
| 2.2 Both hunks | `amdgpu_vce_get_create_msg()` changes its allocation
argument from the VCE entity to `NULL`. It always submits directly.
`amdgpu_vce_get_destroy_msg()` changes the same argument to `direct ?
NULL : &ring->adev->vce.entity`, matching its existing submission
branch. |
| 2.3 Mechanism | `amdgpu_job_alloc()` returns before
`drm_sched_job_init()` when the entity is `NULL`. With an entity,
scheduler initialization calls `drm_sched_fence_alloc()`, whose slab
allocation explicitly uses `GFP_KERNEL`. This bypasses the `GFP_ATOMIC`
choice already used for the direct pool and job. |
| 2.4 Quality and risk | Direct submission emits and returns a hardware
fence. The IB code handles an absent scheduler fence, and job cleanup
checks whether one exists. Scheduled destruction still arms the
scheduler job and uses its finished fence. The patch changes two
allocator arguments without changing fence waits, command contents,
locking, or APIs. Regression risk is low. |

The distinction between the two fences matters here. The ring test waits
for the hardware fence returned by direct destruction. Removing the
scheduler-fence allocation preserves that completion check. [VCE ring
test](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c:1187) · [Direct and
scheduled submission](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c:358) · [Hardware fence
returned to the caller](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c:326)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both unconditional entity arguments trace to
`f7d66fb2ea43`, “drm/amdgpu: cleanup scheduler job initialization v2.”
Its diff moved scheduler initialization from scheduled submission into
job allocation and supplied the entity at both VCE call sites. Its first
mainline release was v6.2. It is an ancestor of local `HEAD`. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. Inspecting the
blame-identified commit independently established the origin. |
| 3.3 File history | `cb9038aa8a4e` had already moved the extra VCE test
message into the direct IB pool. Later changes include allocator
argument reordering in `ba4af3ca26b1` and failed-probe entity teardown
in `4a7b3618f6b9`. Neither removes the two fence allocations. |
| 3.4 Author | Prike Liang is a recurring AMDGPU contributor. Local
history includes `eb0953398da6` and `d89288af0fd3` on stopping and
restarting schedulers around GPU reset. `MAINTAINERS` lists Alex Deucher
and Christian König for AMDGPU. |
| 3.5 Prerequisites | The local allocator already supports a `NULL`
entity. The direct pool flags and their propagation into job allocation
are present through `fa99528ce50c` and `60bbdfb959ca`. The VCE change
stands alone. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | The October 19 submission combined UVD
and VCE. Christian König identified it as a longstanding issue and
requested separate patches. The standalone VCE submissions on October 22
(5/9), October 23 (4/8), and October 30 (2/3) all have the candidate’s
exact patch ID, `2a86aea0c2c68cf22d85afa10ef7f50eaf626e54`. The October
30 version is the latest VCE diff I found. [Split
request](https://lists.freedesktop.org/archives/amd-
gfx/2026-October/155258.html) · [Final
submission](https://lists.freedesktop.org/archives/amd-
gfx/2026-October/156214.html) |
| 4.2 Review | The final mail went to `amd-gfx`, with Alex Deucher,
Christian König, Lijo Lazar, Vitaly Prosyak, Prike Liang, and Leo Liu
copied. Leo replied with his `Reviewed-by` on November 2. I found no
outstanding objection to the VCE change. [Thread and
recipients](https://lore-kernel.gnuweeb.org/amd-
gfx/20261030024747.3083509-2-Prike.Liang@amd.com/T/) · [Leo Liu’s
review](https://lists.freedesktop.org/archives/amd-
gfx/2026-November/156356.html) |
| 4.3 Bug report | Neither the commit nor the VCE discussion provided a
separate incident report, affected-user count, or hardware reproduction.
Christian’s reply corroborates the underlying issue. |
| 4.4 Series | The final series also addressed VKMS state and JPEG/VCN
idle work. Neither supplies code used by these VCE hunks. The separate
UVD fix, `1473ee6ae24d`, changes `amdgpu_uvd.c`. [Series
thread](https://lore-kernel.gnuweeb.org/amd-
gfx/20261030024747.3083509-2-Prike.Liang@amd.com/T/) |
| 4.5 Stable discussion | Searches of two stable-list mirrors returned
no matching discussion. I found neither a reviewer nomination nor a
technical objection specific to stable. |

### Phase 5 — Call paths

| Step | Record: |
|---|---|
| 5.1 Modified functions | `amdgpu_vce_get_create_msg()` and
`amdgpu_vce_get_destroy_msg()`. |
| 5.2 Callers | `amdgpu_vce_ring_test_ib()` calls create and then
destroy with `direct=true`. It skips VCE rings other than ring 0. The
only other destroy caller is `amdgpu_vce_free_handles()`, which passes
`false` for handles owned by the closing DRM file. |
| 5.3 Callees | Both helpers allocate a job and IB. Create also obtains
a direct-pool message buffer. Direct submission calls
`amdgpu_ib_schedule()` and returns the emitted hardware fence. Scheduled
submission calls `drm_sched_job_arm()` and
`drm_sched_entity_push_job()`. |
| 5.4 Reachability | A scheduler timeout can enter
`amdgpu_job_timedout()` and `amdgpu_device_gpu_recover()`. The generic
ASIC reset path calls `amdgpu_device_reinit_after_reset()`, then
`amdgpu_ib_ring_tests()`, which dispatches to the VCE callback. Delayed
initialization and the owner-readable `amdgpu_test_ib` debugfs file also
reach the ring tests. DRM post-close reaches scheduled destruction. An
unprivileged procedure for forcing the recovery failure is unverified. |
| 5.5 Similar code | Local JPEG and VCN direct tests already allocate
jobs with `NULL` entities. Local UVD has the analogous unconditional
entity argument and was addressed separately upstream. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` reports `v7.3.6`, at
`1a0388846138`. Both unconditional entity arguments are present at local
lines 474 and 565. [Create allocation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c:474) · [Destroy
allocation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c:565) |
| 6.2 Backport difficulty | Clean application. The entire local VCE
source file has the same Git blob as the candidate’s parent,
`3952af9ae115`. `git apply --check` passed. Applying the patch to an
isolated copy produced the exact candidate postimage, `dec3c6d9b6ba`. |
| 6.3 Equivalent local fix | File history and direct inspection found no
equivalent fix. The local `drm_sched_fence_alloc()` still uses
`GFP_KERNEL`. [Scheduler-fence allocation](/home/sasha/linux-
cve/drivers/gpu/drm/scheduler/sched_fence.c:208) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by affected population. This is
AMDGPU’s Video Codec Engine path. The local VCE 1.0, 2.0, 3.0, and 4.0
ring tables register the affected test callback. |
| 7.2 Activity | AMDGPU is active. The last 20 local driver commits
include scheduler, fence, reset, and hardware-specific changes. Blame
establishes that these two call sites predate that recent activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems built with `CONFIG_DRM_AMDGPU` that have
a ready VCE ring 0. The vulnerable allocation occurs during the IB test.
Ordinary file-close cleanup needs its scheduler entity. |
| 8.2 Trigger | Each completed VCE ring-0 test reaches the allocation
twice. The reclaim risk arises if allocation enters direct reclaim
during recovery. The source establishes reachability, but the field
frequency is unknown. |
| 8.3 Severity | **HIGH** for the potential recovery stall. Fence-
signalling rules allow shrinkers to wait for fences, so recovery
entering reclaim can wait on work that needs recovery to finish. There
is also a concrete error path: a failed fence allocation returns
`-ENOMEM`, the failed IB test marks the ring unready, and generic post-
reset reinitialization requests a retry. An observed deadlock is
unverified. [DMA-fence reclaim rule](/home/sasha/linux-cve/drivers/dma-
buf/dma-fence.c:98) · [Ring-test failure handling](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c:515) · [Reset
retry](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:5247) |
| 8.4 Trade-off | High benefit on affected recovery paths and low
regression risk. The change eliminates an avoidable reclaim and
allocation-failure point while retaining both the hardware completion
fence and scheduled file-close behavior. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes the verified recovery
path, the documented fence/reclaim constraint, a clean application,
maintainer and reviewer feedback, a successful object build, and a
passing routing test. The limits are hardware-specific scope, unknown
incident frequency, and no VCE hardware recovery test. The verified
allocation and error paths support the decision independently of a
reported hang.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | The patched x86-64 VCE object
compiled with AMDGPU enabled. A host test using the two actual helper
bodies and stubbed allocation and submission checked all three routes.
Hardware recovery remains untested. |
| 2. Fixes a real bug affecting users | PASS | Local recovery reaches
the reclaim-capable allocation. Its failure propagates to ring-test
failure. |
| 3. Important issue | PASS | Forward progress during GPU recovery
depends on avoiding reclaim that can wait for fences. |
| 4. Small and contained | PASS | One file, two functions, 3 insertions
and 2 deletions. |
| 5. No new features or APIs | PASS | Only the existing entity argument
changes. |
| 6. Applies to this tree | PASS | Exact preimage and postimage
verified, with a clean dry run and successful patched-object build. |

**9.3 Record:** No exception is needed. This is a driver correctness
fix.

**9.4 Record:** The checked-out tree contains the bug and supports the
fix without adaptation or companion patches.

### Verification

- **Phase 1.** Read the commit object with `git show` and compared its
  subject, body, author, trailers, and provenance with the supplied
  candidate.
- **Phase 2.** Checked `git show --numstat`, both complete hunks, and
  `git diff --check`. Read the local job allocator, scheduler
  initializer, fence allocator, direct and scheduled submission, and
  cleanup paths.
- **Phase 3.** Used line-limited `git blame`, inspected `f7d66fb2ea43`,
  and checked ancestry against local `HEAD` and release tags. The origin
  is absent from v6.1 and present by v6.2-rc1. File-limited history,
  function-name searches, author history, and `MAINTAINERS` established
  the related changes and contributor roles.
- **Phase 4.** `b4 dig -c`, `-a`, and `-w` could not retrieve results
  from Lore. Direct Lore access returned HTTP 403. I recovered the
  messages through the freedesktop archive and a Lore mirror, read the
  thread and recipient headers, and compared the three standalone diffs
  with `git patch-id --stable`. A broader mirror query timed out once. A
  narrower query returned the postings and reviews. Both stable-list
  mirror searches returned no results.
- **Phase 5.** Used scoped `git grep` and source reads to trace both
  helpers, all their direct callers, the VCE callback registrations,
  timeout recovery, debugfs, and DRM post-close. Checked the JPEG, VCN,
  and UVD allocation sites.
- **Phase 6.** Verified the release with `git describe HEAD` and the
  Makefile. Compared source blobs, checked the patch without modifying
  the checkout, and applied it in a temporary build tree. After
  supplying the build inputs omitted from the initial temporary export,
  Kbuild produced `amdgpu_vce.o` with `CONFIG_DRM_AMDGPU=y`.
- **Phase 7.** Checked the AMDGPU Kconfig and Makefile, VCE ring-
  operation tables, maintainer entries, and the last 20 path-limited
  AMDGPU commits.
- **Phase 8.** Checked the `GFP_KERNEL` and `GFP_ATOMIC` definitions,
  direct-pool flags, DMA-fence reclaim documentation, scheduler
  stop/restart ordering, allocation-error propagation, ring disablement,
  and reset retry.
- **Phase 9.** Read the checkout’s stable rules and verified that the
  equivalent mainline commit `e23621a91bb5` has the same patch ID. The
  routing test detected both incorrect direct entity arguments before
  the patch. After the patch, direct create and direct destroy used
  `NULL` and returned the stubbed hardware fence. Scheduled destroy
  retained the VCE entity and returned the stubbed scheduler fence.
- **Unverified.** No hardware recovery run, observed reclaim deadlock,
  affected-user count, or unprivileged failure trigger was established.
  The verdict rests on the local code paths, patch applicability, and
  targeted tests.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
index b3161ad574c5c..11f8fe98aac46 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
@@ -471,7 +471,7 @@ static int amdgpu_vce_get_create_msg(struct amdgpu_ring *ring, uint32_t handle,
 	uint64_t addr;
 	int i, r;
 
-	r = amdgpu_job_alloc_with_ib(ring->adev, &ring->adev->vce.entity,
+	r = amdgpu_job_alloc_with_ib(ring->adev, NULL,
 				     AMDGPU_FENCE_OWNER_UNDEFINED,
 				     ib_size_dw * 4, AMDGPU_IB_POOL_DIRECT,
 				     AMDGPU_KERNEL_JOB_ID_VCN_RING_TEST,
@@ -562,7 +562,8 @@ static int amdgpu_vce_get_destroy_msg(struct amdgpu_ring *ring, uint32_t handle,
 	struct dma_fence *f = NULL;
 	int i, r;
 
-	r = amdgpu_job_alloc_with_ib(ring->adev, &ring->adev->vce.entity,
+	r = amdgpu_job_alloc_with_ib(ring->adev,
+				     direct ? NULL : &ring->adev->vce.entity,
 				     AMDGPU_FENCE_OWNER_UNDEFINED,
 				     ib_size_dw * 4,
 				     direct ? AMDGPU_IB_POOL_DIRECT :
-- 
2.53.0

