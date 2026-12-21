Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873311;
	b=10TPyNSpipMbqku1fDPm2rbQ6rwUjMLxIaMrotZre0YzP/6Cqkps1a30hAepnxAG9xpm
	 VGRLi9mA/UKs/t8vh8iGfZjrbsE42rftu1aVkB0YjIRASX1nersP0odhXk3Egi0HH9J5D
	 XgyhxUTPIQYbDKnAXIwP0/UFbVsNVYOTmQ2Q5rpUjGcLQk0lCWCaYGdMzgVSQecEQz8bq
	 ZdbtLoCLN9ZbAA/GwE5goN8AZOuPPfrNLVo5L7twG3MUlsrtmKRziZPCz3xVpxixxbHey
	 CoKeDO87WBFa8Nc2uvjbR+cGsqRnTuzGeEu1sJT0Lrb87RfKZ6jOvuPZeklSu5OJDLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873311;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=hMA+/Hza4WyJCrk9Pikc5jr0y+258ZeARoDdnNsMCmw=;
	b=OGmikJrHYRaA0XyGqpgdCy4oC+3KU7FtMGzJ3Ly04/VtG3yNVqnX12aBtsbuyLhsmCc5
	 Dtm06lqgamXutLdRfcl7SUcpIJd7D2xQcYP3qgadFLim3rgLAI3Yk1IM7xVK1mEip8aJY
	 sbAvIDqKsqfmT/UG3NXrd2Y1bEaxTiLjkIedKWAyQvpLf/c58JSgSpURoHL6n+eZZe+4R
	 Ur5mzOfAWhq0n3Am1wTgybUmCde+1tyZ5I3qzDIlsp0zgmU40yj1qbevKzbhpLBeAhYtM
	 pIGwbsSv5jlxe4jHFJj1DCFKdy1pwYJ+KDDhWvXBcHADmH9SDEZNWz/y31N/baJejvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV7sZdZa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77B4606A659;
	Mon, 21 Dec 2026 17:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV7sZdZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7B91F000D9;
	Mon, 21 Dec 2026 17:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873311;
	bh=hMA+/Hza4WyJCrk9Pikc5jr0y+258ZeARoDdnNsMCmw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EV7sZdZa148MxLYgFiJ30tKuj8cbFLwVd98rdZt0FXOUipAffwg/toye2Soj+TGUL
	 NwkWmBcJVYvzclyVryQimQolbVRDvNabH1E3+jfv2aUZ3qGEMPV1SFCcmp9UFaqYnI
	 PDWrmVfuZ1R6Tsj3g/Va8KfPGInR4GiSYhlEx6iwcCaWm4Thxx4VtXiT5yDTupzB7X
	 rji3NysL5+3uPPhljNPjFRBu06De/Ka4MRBpJlYB5prOCyQdyK8bZbHhqUJTsB8U28
	 aEJGD0Dsg9PsL6YGaCX0STd20rUSpBRUfaHXLFtiBtIWr5nD2j8mnY608TNYrtycxZ
	 wpJ2jEjy5AwkA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>,
	Prike Liang <prike.liang@amd.com>,
	Sunil Khatri <sunil.khatri@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: reserve root PD fence slots for userq eviction-fence rearm
Date: Mon, 21 Dec 2026 11:49:37 -0500
Message-ID: <20261221171316.1184659-62-sashal@kernel.org>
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

From: Vitaly Prosyak <vitaly.prosyak@amd.com>

[ Upstream commit a2a27745350c7f2d142b3248e12fd3ba182f8766 ]

Root cause:
- In userq restore/rearm, root PD was locked with amdgpu_vm_lock_pd(vm, &exec, 1).
- Later in the same drm_exec context, amdgpu_evf_mgr_rearm() attaches
  BOOKKEEP eviction fences to all locked BOs.
- In this flow, root PD validation/update can also consume move-fence slots,
  so reserving only +1 at PD lock time is not sufficient under stress.

Fix:
- Reserve caller-side slots at the actual source by switching to:
  amdgpu_vm_lock_pd(vm, &exec, TTM_NUM_MOVE_FENCES + 1)

This keeps reservation policy in callers, consistent with Christian Konig
feedback and with amdgpu_gem_object_open() where callers reserve
TTM_NUM_MOVE_FENCES + 1 before attaching eviction fences.

Credit:
- Christian Konig: confirmed fence-slot reservation belongs to callers and
  asked to investigate why +1 was still not enough.
- Prike Liang: clarified the initial variant was workaround-only and
  developed that initial version independently.

Cc: Prike Liang <prike.liang@amd.com>
Cc: Sunil Khatri <sunil.khatri@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a2a27745350c` to the checked-out `v7.3.6` tree.** During
AMDGPU user-queue restore, the root page-directory buffer requests **3
fence slots**. The patch raises that request to **11**: the two slots
the local VM helper already reserves, eight for possible TTM move
fences, and one for the replacement eviction fence. The patch applies
cleanly, the patched object compiles, and a focused test verified the
change from 3 to 11. [Local restore call](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c:1044) · [VM lock
helper](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:460) · [TTM fence
limit](/home/sasha/linux-cve/include/drm/ttm/ttm_resource.h:56)

The hardware-test evidence has an important limit. A restore-worker
crash persisted during subsequent investigation, and the author verified
that a separate DRM execution-context fix stopped that reproducer.
`v7.3.6` contains that fix. It prevents rearm from visiting an object
that was prelocked during a retry but never explicitly prepared. The
root PD is explicitly prepared on every retry, and its move-fence
allowance is still missing. That independently verified deficit is the
reason to backport this commit. [Hardware test
report](https://lore.kernel.org/amd-
gfx/0b8f0025-0a76-47fd-b4e4-bcab26f70366@amd.com/) · [Local DRM retry
handling](/home/sasha/linux-cve/drivers/gpu/drm/drm_exec.c:127)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `drm/amdgpu`, verb `reserve`. The stated intent is to
budget root-PD fence slots before validating buffers and rearming a user
queue. |
| 1.2 | `Cc:` Prike Liang `<prike.liang@amd.com>`, Sunil Khatri
`<sunil.khatri@amd.com>`, Christian König `<christian.koenig@amd.com>`,
Alex Deucher `<alexander.deucher@amd.com>`. `Signed-off-by:` Vitaly
Prosyak `<vitaly.prosyak@amd.com>`. `Reviewed-by:` Christian König
`<christian.koenig@amd.com>`. `Signed-off-by:` Alex Deucher
`<alexander.deucher@amd.com>`. The commit has no `Fixes:`, `Reported-
by:`, `Tested-by:`, `Acked-by:`, `Link:`, or stable nomination. |
| 1.3 | The author describes validation consuming move-fence slots
before rearm attaches a `BOOKKEEP` fence. The message identifies stress
as the condition and gives no affected release, crash trace, or test
result for this patch alone. |
| 1.4 | This is an explicit resource-accounting fix. The subject names
the missing reservation and the body identifies both consumers.
[Original submission](https://lore.kernel.org/amd-
gfx/20260910004701.94511-2-vitaly.prosyak@amd.com/) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c`,
**+5/−1**. One hunk in `amdgpu_userq_vm_validate_and_restore_queue()`.
Four added lines are a comment. |
| 2.2 | On the normal restore path, the caller changes the extra-slot
argument from `1` to `TTM_NUM_MOVE_FENCES + 1`. The local helper adds
two in both cases. Lock ordering, contention retry, validation, rearm,
and error handling follow the same paths. |
| 2.3 | **Fence-capacity accounting.** `dma_resv_reserve_fences()`
guarantees room relative to the current fence count. Successive requests
do not accumulate as separate credits. TTM can add move fences to the
reservation, and rearm subsequently needs room to append its eviction
fence if it cannot replace an existing entry. [TTM move-fence
loop](/home/sasha/linux-cve/drivers/gpu/drm/ttm/ttm_bo.c:916) ·
[Reservation implementation](/home/sasha/linux-cve/drivers/dma-buf/dma-
resv.c:183) |
| 2.4 | The change requests the missing capacity while the root PD is
being prepared. The added cost is a potentially larger fence-list
allocation. Allocation failure already propagates through the existing
error path. [DRM object preparation](/home/sasha/linux-
cve/drivers/gpu/drm/drm_exec.c:299) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame identifies `39203f5e6dcf`, first present in `v6.18`, as
changing the root-PD argument from `2` to `1`. The current rearm
arrangement arrived with `2cd7284ba54b` in `v7.1`, when the attach
helper lost its own reservation. Multiple AMDGPU clear/move entities
arrived with `897ee11ec020` in `v7.2`. All three are ancestors of local
`HEAD`. This dates the relevant changes without attributing the full
failure to the oldest line. |
| 3.2 | The candidate has no `Fixes:` target. Inspection of
`2cd7284ba54b` and its parent confirmed that the earlier attach helper
explicitly reserved a slot before adding the eviction fence. |
| 3.3 | `113fa3ca614a` corrected the allowance for individually locked
BOs. `50b24a20be8c` corrected another BO-validation path. Later local
changes `32d0771ef4ca` and `2664f497d5e3` changed which individual BOs
restore validates. The root-PD request remains `1` in this checkout. |
| 3.4 | Vitaly Prosyak is a recurring AMDGPU contributor. His nearby
change `5e6b21bce9d9` addressed the write-pointer BO. Local
`MAINTAINERS` lists Christian König and Alex Deucher for AMDGPU.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:22684) |
| 3.5 | The candidate was patch 2/2. Patch 1 changes
`mes_userq_create_wptr_mapping()` in another file and is present locally
as `6caf097214b8`. Patch 2 uses interfaces and a constant already
available here. It applies independently. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID. `b4 dig -a` found one
revision of the original two-patch series. Liang asked whether `drm-
next` already covered the root PD. König permitted his review tag if the
allowance was still missing. The local helper and caller resolve that
question for this checkout. [Original
discussion](https://lore.kernel.org/amd-
gfx/902566f0-3c06-4b5d-925d-4957955f9cf6@amd.com/) |
| 4.2 | `b4 dig -w` confirmed the `amd-gfx` list, Prosyak, Liang,
Khatri, König, and Deucher were included. König reviewed this change.
Liang’s explicit review tag in that thread was for patch 1. |
| 4.3 | Follow-up testing documented a kernel `BUG` in
`dma_resv_add_fence()` from `amdgpu_userq_restore_worker`. Prosyak later
reported that the same crash stopped reproducing with the DRM prelock
fix `26401a4999f1`. The evidence establishes a real worker crash. It
does not identify the root PD as the failing object in that trace or
establish an affected-user count. [Test report and
trace](https://lore.kernel.org/amd-
gfx/0b8f0025-0a76-47fd-b4e4-bcab26f70366@amd.com/) |
| 4.4 | Prosyak proposed reverting the caller reservations and reserving
during rearm. König objected that allocation there could invalidate the
newly created eviction fence and endorsed reserving when locking the
BOs. A later VM accounting review independently identified
`TTM_NUM_MOVE_FENCES` as necessary for PD/PT validation after eviction.
[Revert discussion](https://lore.kernel.org/amd-gfx/aac33cbc-e01e-43cf-
ae9e-15550155c754@amd.com/) · [Subsequent restore
investigation](https://lore.kernel.org/amd-
gfx/20260923234646.101279-1-vitaly.prosyak@amd.com/) · [VM accounting
review](https://lore.kernel.org/amd-
gfx/f62a5a28-44e8-4f21-9045-6f3d1406a8e8@amd.com/) |
| 4.5 | The stable-archive search found the WPTR companion. The exact
root-PD subject returned no match. I found no stable-specific nomination
or objection for the candidate. Archive search coverage is unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The only modified function is
`amdgpu_userq_vm_validate_and_restore_queue()`. |
| 5.2 | Its sole direct caller is `amdgpu_userq_restore_worker()`, which
checks that the current eviction fence is signaled. The manager
registers it as delayed work. [Worker](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c:1228) |
| 5.3 | The restore function prepares the root PD, validates VM buffers
through `ttm_bo_validate()`, updates page tables, calls
`amdgpu_evf_mgr_rearm()`, and restores queues. Rearm iterates explicitly
locked objects. Its attach helper validates the BO and adds the
unsignaled eviction fence with `DMA_RESV_USAGE_BOOKKEEP`. Child page-
table BOs can share the root reservation. [Rearm and
attachment](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c:99) · [Page-table
reservation sharing](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c:477) |
| 5.4 | The ordinary user-queue creation path can schedule the restore
worker through `amdgpu_userq_ensure_ev_fence()`. The eviction suspend
worker can also schedule it. The user-queue ioctl permits render-node
clients on supported hardware. [Queue creation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c:752) · [Work
scheduling](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c:94) · [Ioctl
registration](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:3097) |
| 5.5 | The same local restore function already requests
`TTM_NUM_MOVE_FENCES + 1` for individual BOs and write-pointer BOs.
`amdgpu_gem_object_open()` uses that allowance for the GEM BO that
receives an eviction fence. [Local restore callers](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c:1049) · [GEM
precedent](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c:252) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `HEAD` is `1a0388846138`, tagged exactly `v7.3.6`. The version
fields agree. The checkout contains the affected call, the two-slot
helper, the eight-entry TTM move-fence loop, and the later eviction-
fence attachment. |
| 6.2 | `git apply --check --index` succeeded with a two-line offset.
The supplied wider context also passed. A temporary copy of the patched
local source compiled into an x86-64 object. No backport adjustment is
needed. |
| 6.3 | The individual-BO, WPTR, and DRM prelock fixes are present. None
increases the reservation on the explicitly locked root PD. The later
proposal to account for TTM moves in the common VM helper is also absent
from the local helper. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT.** This is AMDGPU user-queue and GPU virtual-memory
management. Its scope is systems using the driver’s user-queue support.
|
| 7.2 | The subsystem is active. The local 20-commit AMDGPU history
includes queue, reset, memory-management, and hardware fixes. Recent
changes to this file include restore-time validation of moved BOs. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are applications using AMDGPU user queues on
devices that expose the relevant queue operations. The driver checks
support before accepting the ioctl. [Support check](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c:883) |
| 8.2 | The shortage matters when validation or migration consumes fence
capacity during restore and another fence needs a new entry. Ordinary-
priority render clients can reach the path. The frequency and an
unprivileged user’s ability to trigger this particular shortage on
demand are unverified. |
| 8.3 | **CRITICAL if exhausted.** If no existing fence is replaceable,
the local append path executes `BUG_ON(num_fences >= max_fences)`. A
worker oops is documented. A root-PD-specific panic on this exact
checkout is unverified. [Capacity assertion](/home/sasha/linux-
cve/drivers/dma-buf/dma-resv.c:319) |
| 8.4 | **High benefit for the affected path, low regression risk.** The
change covers a known consumer of the root reservation before a fatal
capacity check. Its cost is bounded to a larger reservation request on
queue restore, with the same allocation-error handling. |

### Phase 9 — Synthesis

**9.1 Record:** The local accounting deficit, maintainer review,
matching BO reservations elsewhere, and clean application favor
backporting. The principal limitation is the absence of an isolated GPU
test attributing a crash and its disappearance to this root-PD change.
The reported worker crash also had a separately tested cause. Neither
crash frequency nor the number of affected users is established.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS for the accounting change** |
Source inspection, a patched-object build, and a focused before/after
test verified the requested capacity and error forwarding. Hardware
effectiveness in isolation remains unverified. |
| Fixes a real bug affecting users | **PASS** | A userspace-reachable
restore path omits the move-fence allowance on a reservation used by
both validation and rearm. |
| Important issue | **PASS** | Exhausting the fence list on append
triggers a kernel `BUG`. |
| Small and contained | **PASS** | One argument change and four comment
lines in one function. |
| No new feature or API | **PASS** | Only the count passed to an
existing internal helper changes. |
| Applies to this tree | **PASS** | Both applicability checks and the
patched-object compile succeeded. |

**9.3 Record:** No exception category applies. This qualifies as a
driver correctness fix under the ordinary stable rules.

**9.4 Record:** The local tree has a demonstrably undersized root-PD
reservation. Adding the missing move-fence allowance is justified
independently of the separately fixed crash reported during testing.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, exact tag, and Makefile.
Located the upstream commit by path-limited subject search and verified
its complete message and trailers with `git show`. The checkout-specific
project-memory directory had no memory index. |
| 2 | Compared the supplied blob IDs, upstream diff, function context,
and `--numstat`. Read `amdgpu_vm_lock_pd()`, `drm_exec_prepare_obj()`,
TTM allocation and move handling, and DMA reservation and append
semantics. |
| 3 | Ran line-limited blame, path-limited file and author histories,
inspected the introducing diffs and parents, and checked ancestry
against release boundaries and `HEAD`. A secondary SHA quoted in the
later VM discussion, `ddc3c87584e2`, could not be resolved locally and
was excluded from the decision. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. The default-context patch
ID matched `c5dea04c6562`. Read the original thread, September follow-
ups, October DRM fix and test reply, and November VM review. Direct lore
web fetches failed or returned HTTP 403. `b4` retrieved the messages.
The stable-list query found the companion and returned the archive’s no-
match response for the candidate. |
| 5 | Semcode was unavailable. Source searches and direct reads verified
callers, worker registration, ioctl permissions, validation and rearm
callees, reservation sharing, and sibling patterns. Retried an initially
malformed caller search successfully. |
| 6 | Checked the local file and related fixes, ran the indexed and
wider-context apply checks, and built the patched translation unit in
`/tmp`. Disassembly confirmed the call passes `9` as its extra-slot
argument. A focused userspace test using the actual call expression and
VM helper with a stubbed DRM preparation function observed totals of `3`
and `11` and verified success and allocation-error forwarding. The
reviewed source files remained unmodified. |
| 7 | Read the AMDGPU `MAINTAINERS`, Kconfig and Makefile entries, and
the 20 most recent path-limited AMDGPU commits in the checkout. |
| 8 | Checked render-client permission handling, priority checks, the
signaled-fence condition, TTM’s eight-entry loop, fence replacement, the
final `BUG_ON`, and the published worker trace. The checkout’s `.config`
disables AMDGPU and the environment has no `/dev/dri`. No local GPU
runtime test was performed. |
| 9 | Compared the results with the checkout’s [stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10). The recommendation rests on the local capacity
calculation, verified callers and consumers, and applicability. |

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index d4f5eaf78f418..05148a3756ac1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1038,7 +1038,11 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 retry_lock:
 	drm_exec_init(&exec, DRM_EXEC_IGNORE_DUPLICATES, 0);
 	drm_exec_until_all_locked(&exec) {
-		ret = amdgpu_vm_lock_pd(vm, &exec, 1);
+		/*
+		 * Rearm adds one BOOKKEEP fence and validation may queue move fences
+		 * on the root PD BO, so reserve caller-side slots accordingly.
+		 */
+		ret = amdgpu_vm_lock_pd(vm, &exec, TTM_NUM_MOVE_FENCES + 1);
 		drm_exec_retry_on_contention(&exec);
 		if (unlikely(ret))
 			goto unlock_all;
-- 
2.53.0

