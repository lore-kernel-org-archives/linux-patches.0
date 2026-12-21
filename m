Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873211;
	b=VEUqBE1PD4Pv+1sG7XFT0w6qcu6HdCt5GVLqLEmyBDBEaJAOcRBFWvmKI5cuRP8ME87Y
	 4LspJxkOWpqShLbj9EtYHM/+PqRtFJx/V45RgUrHFTQUlFtlksgpxzBdf4vWM5t90UFDW
	 UNt7WbK0aQbzV+LBXkwuG7EaxSYCVUeWNskrO3Z7aOl7V1mTbuGAM598cAQqXrM956iYt
	 diKgDvE39iYy9nmr9/SmM4m65NWXwABuWAKL2mpwImcLOVGcTrV/7oPW5Lcqn2UtoMvj5
	 aELoD46lorSYey3XorEjxZJpxbrnDYT4uCByjtDZOvKDMaNnDOhBCKVWu7qMVqqZZVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=AEAO7zoCHcmxGlZmrHdTJJJwgGu/SQ08pJa9E/ndTa0=;
	b=vADW4nWg4BJHqj8wmnNIYgOGse6t6sx7SWfiNs2B/nTULuPJ1L/suwogha0mcPXcfTB2
	 fmOozEieK4ucNIafLXahCvM4qkhweCuJErrpMi7CZYfURAvx2AlnoYzMJHT0ItHY1W3rd
	 NJ9v+tNYWUQRLf4/tiwLOTQMUM7CSmq1tZ46vSOonS5O2RB6FVfRInVwQbm/3GF7l92RZ
	 7EORoD9TSoD228NkEIOWY3flQc2VMk4tRu4JErj4RRYOWt+MiAJBj0DneLNXA0B5lxFT7
	 OuIwfICTh2X7JsJziGohmPHcGR98//p1TaPMVv1hTfuEHeiXzffPHik5na3DCAxe70w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PwD6URYP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99E4606A69F;
	Mon, 21 Dec 2026 17:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PwD6URYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A97A1F00AE9;
	Mon, 21 Dec 2026 17:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873211;
	bh=AEAO7zoCHcmxGlZmrHdTJJJwgGu/SQ08pJa9E/ndTa0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PwD6URYP/l5UE/X2HscouMlO+UN7Mln2QVhUnrjwIoweuhHa1d1c808I9NLdj7HsN
	 843isbfec3jVcsbEYCMvHEzXlPF/OY793COS4jFvchwC2Wrs0EqWpPl82A/TwsZW6U
	 huzEZMk+K84nnRnMb0uHwYskCAr1BDAbRo+erBLb9YGiHels2WMSVkVLLHMRuco06D
	 TTzSoYNPzB0w2YqXqUS8qovUUqsfPwXLH3lIg+5Ah8r0d9YSP5cups/emMjoBWv9po
	 /d7iB+540rd0nethJdpcgHQgsh3nBCSapacUCGfF66CHdLt/8+VQAEPWDt3D9GalZO
	 PvXPCMjgTExyQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Matthew Brost <matthew.brost@intel.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Francois Dugast <francois.dugast@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/xe: reference VM from PT BOs
Date: Mon, 21 Dec 2026 11:48:44 -0500
Message-ID: <20261221171316.1184659-9-sashal@kernel.org>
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

From: Matthew Brost <matthew.brost@intel.com>

[ Upstream commit b7368cd1cf22a38b67273acc77ec41ccb521ef09 ]

PT BOs share the VM's dma-resv and therefore must keep the VM alive
until all PT BOs are destroyed.
 
Take a VM reference from PT BOs to ensure the shared dma-resv remains
valid for the lifetime of the BOs. Scope the change to PT BOs rather
than all kernel BOs to minimize risk and avoid extending VM lifetimes
unnecessarily.

Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Maarten Lankhorst <dev@lankhorst.se>
Reviewed-by: Francois Dugast <francois.dugast@intel.com>
Link: https://patch.msgid.link/20260925201526.1355279-2-matthew.brost@intel.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `b7368cd1cf22` to the checked-out **Linux
v7.3.6** tree. Xe page-table buffer objects borrow their VM’s
`dma_resv`, but this tree takes a VM reference only for user buffer
objects. TTM can still need the borrowed reservation during buffer
destruction. The patch closes that lifetime gap with two matching
condition changes. It applies cleanly, and the patched `xe_bo.o`
compiled with Xe enabled.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/xe`, verb `reference`. A page-table
buffer object (PT BO) should hold its VM alive. |
| 1.2 Tags | `Signed-off-by: Matthew Brost <matthew.brost@intel.com>`.
`Reviewed-by: Maarten Lankhorst <dev@lankhorst.se>`. `Reviewed-by:
Francois Dugast <francois.dugast@intel.com>`. The fourth and final
trailer is the `Link` to the [original submission](https://patch.msgid.l
ink/20260925201526.1355279-2-matthew.brost@intel.com). |
| 1.3 Body | The author identifies a shared reservation whose owner can
be released before its borrowers. The message gives no observed crash,
stack trace, or affected release. |
| 1.4 Hidden fix | The subject describes an ownership change. Its
concrete purpose is to prevent a use-after-free of the shared
reservation. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/gpu/drm/xe/xe_bo.c`, with two
insertions and two deletions across two functions. |
| 2.2 Before and after | `__xe_bo_create_locked()` extends `xe_vm_get()`
to a VM-associated BO carrying `XE_BO_FLAG_PAGETABLE`.
`xe_ttm_bo_destroy()` extends `xe_vm_put()` to exactly the same class.
These are the normal creation and final destruction paths. |
| 2.3 Mechanism | `xe_bo_is_user()` tests `XE_BO_FLAG_USER`. Xe creates
its page tables as kernel BOs with the separate `XE_BO_FLAG_PAGETABLE`
bit, so they missed the existing reference despite receiving
`xe_vm_resv(vm)`. |
| 2.4 Quality | The get and put are balanced. VM close releases its root
and scratch page tables before dropping its own reference, which breaks
the ownership cycle during normal teardown. The change adds no lock,
allocation, or interface. A migration-initialization error path has a
residual risk described in Phase 8. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both user-only guards trace to `dd08ebf6c3525`, the
initial Xe driver. Its original source already passed the VM reservation
to kernel page-table BOs. Ancestry checks place it in v6.8-rc1, after
v6.7, and in local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes` trailer. Blame and
inspection of `dd08ebf6c3525` establish the origin independently.
`b06d47be7c831` subsequently documented the VM-reference ownership rule
during the GPUVA conversion. |
| 3.3 File history | Recent local changes include `448e76cbdc665` for
eviction and `3516f3fae6be3` for an imported DMA-buffer reference.
Neither changes the PT ownership guards. |
| 3.4 Author | Local `MAINTAINERS` lists Matthew Brost as an Intel Xe
maintainer. His path-limited history also includes Xe VM and eviction
fixes. |
| 3.5 Prerequisites | The flag, VM helpers, constructor, and destructor
all exist locally. This was the first patch in its series and builds
independently of the subsequent CPU-bind changes. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the committed diff to
**v8 01/24**. In v7, Dugast asked whether the author had observed a
failure. Brost said he had not. Sashiko had flagged the lifetime issue,
and he identified allocation failure during TTM reservation
individualization as the UAF path. I found no patch-specific NAK or
stable nomination in the retrieved review. [Reviewer’s
question](https://lore.kernel.org/intel-xe/arZiVjq3XJHWFpyM@fdugast-
desk/) · [Author’s reply](https://lore.kernel.org/intel-
xe/aradAY+S0rWaAsen@gsse-cloud1.jf.intel.com/) |
| 4.2 Participants | `b4 dig -w` returned Brost, the `intel-xe` list,
Lankhorst, and Dugast. Dugast reviewed this patch individually.
Lankhorst reviewed the series and reported running an earlier revision.
[Series review](https://lore.kernel.org/intel-
xe/f8917e0b-35e7-4462-8742-b0face89a7e6@lankhorst.se/) |
| 4.3 Bug report | The commit link leads to the patch submission. The
author’s reply documents a static finding. No affected-user count, crash
report, or runtime reproduction was verified. |
| 4.4 Series and tests | The cover letter says v7 replaced an earlier
asynchronous VM-put design with PT-held references. Patchwork’s latest
listed revision, 10, contains the submitted v8 patch. Series KUnit and
Xe BAT passed. Full Xe CI failed, including `xe_vm@bind-array-enobufs`
on three platforms and a cursor-suspend abort. The reports do not
attribute those failures to patch 1. [Cover
letter](https://lore.kernel.org/intel-
xe/20260925201526.1355279-1-matthew.brost@intel.com/) · [Patchwork
revisions and CI](https://patchwork.freedesktop.org/series/149888/) |
| 4.5 Stable discussion | **Unverified.** The stable archive returned
HTTP 403 for subject and bug-description searches. Mirror attempts
returned an access challenge or errors. Public search yielded no stable-
specific discussion I could verify. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The two changed functions are
`__xe_bo_create_locked()` and `xe_ttm_bo_destroy()`. |
| 5.2 Callers | The constructor has five direct local callers:
`xe_bo_create_locked()`, `xe_bo_create_novm()`, `xe_bo_create_user()`,
`xe_bo_create_pin_range_novm()`, and
`xe_bo_create_pin_map_at_aligned()`. Page-table creation uses the last
of these through `xe_bo_create_pin_map()`. `xe_bo_init_locked()`
registers the destructor with TTM and also calls it directly on a
placement error. |
| 5.3 Callees and ownership | `ttm_bo_init_reserved()` stores the
supplied reservation pointer. On final release,
`ttm_bo_individualize_resv()` copies fences before switching the BO to
its private reservation. If the copy returns `-ENOMEM`, the BO retains
the external pointer. TTM’s delayed-delete worker uses `bo->base.resv`.
Meanwhile, final `drm_gpuvm_put()` releases the GEM object that owns the
VM reservation. [TTM release and delayed deletion](/home/sasha/linux-
cve/drivers/gpu/drm/ttm/ttm_bo.c:193) · [Fence-copy
failure](/home/sasha/linux-cve/drivers/dma-buf/dma-resv.c:521) · [GPUVM
reservation release](/home/sasha/linux-
cve/drivers/gpu/drm/drm_gpuvm.c:1158) |
| 5.4 Reachability | The render-node VM-create ioctl allocates a root PT
through `xe_vm_create()` and `xe_pt_create()`. VM destruction releases
the tree through `xe_vm_close_and_put()`. Local DRM `fdinfo` accounting
can independently hold a GEM reference to a client PT BO while accessing
its reservation. Thus dropping the VM’s reference to a PT need not
finish the BO’s lifetime. [PT allocation and accounting
registration](/home/sasha/linux-cve/drivers/gpu/drm/xe/xe_pt.c:122) ·
[Accounting reference](/home/sasha/linux-
cve/drivers/gpu/drm/xe/xe_drm_client.c:238) · [VM
teardown](/home/sasha/linux-cve/drivers/gpu/drm/xe/xe_vm.c:1990) |
| 5.5 Similar patterns | User BOs already use paired VM references. The
migration PT BO also carries the page-table flag and a VM. Display page
tables use a no-VM constructor, so the non-null guard excludes them. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Both original guards are present. [Destruction
guard](/home/sasha/linux-cve/drivers/gpu/drm/xe/xe_bo.c:1979) ·
[Creation guard](/home/sasha/linux-cve/drivers/gpu/drm/xe/xe_bo.c:2666)
|
| 6.2 Application | `git apply --check --verbose` accepted both hunks
with line offsets only. I applied the patch to an isolated source copy,
verified that the build input differed from `HEAD` only at the two
guards, and compiled `drivers/gpu/drm/xe/xe_bo.o` with
`CONFIG_DRM_XE=y`. |
| 6.3 Related fixes | Local `24a22fb3c7314` orders contested VMA removal
before page-table destruction. It addresses a separate teardown hazard
and leaves BO-to-VM reference ownership unchanged. I found no equivalent
fix in the local code. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is Intel Xe GPU memory
management. Exposure is specific to systems using the driver. |
| 7.2 Activity | The latest 20 path-limited local Xe commits include
page-fault, eviction, VM teardown, and runtime-PM fixes. The subsystem
is active, while blame establishes that these particular guards are
longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems running `CONFIG_DRM_XE` on supported
hardware. The additional `fdinfo` path requires `CONFIG_PROC_FS`. The
workspace’s existing `.config` disables Xe, so I enabled it in the
isolated build. |
| 8.2 Trigger | The author’s TTM path requires a failed fence-copy
allocation and BO cleanup that outlives the reservation owner. VM
creation and destruction are available to users with render-node access.
Trigger frequency and deliberate unprivileged reproduction are
unverified. |
| 8.3 Severity | **HIGH.** A stale `dma_resv` can be accessed by kernel
BO cleanup. The pointer lifetime and failure branch are verified in
source. No resulting panic or privilege escalation was demonstrated. |
| 8.4 Trade-off | **High benefit, low overall backport risk.** Two
balanced checks protect an existing memory-safety boundary. One concrete
caveat is `xe_migrate_init()`. If migration queue creation fails after
`m->pt_bo` allocation, its error exit closes the VM before the normal BO
cleanup action has been registered. That already-retained BO can retain
a VM reference as well after this patch. Normal migration teardown drops
the BO before closing the VM. [Migration initialization and
unwind](/home/sasha/linux-cve/drivers/gpu/drm/xe/xe_migrate.c:477) ·
[Normal migration cleanup](/home/sasha/linux-
cve/drivers/gpu/drm/xe/xe_migrate.c:104) |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on a verified ownership
gap, a TTM error path that preserves the borrowed pointer, and a
matching get/put pair that applies and builds independently. The
counterweights are VM retention on the migration-init error path and
mixed series-wide CI. An isolated hardware test, observed crash
frequency, CI failure attribution, and stable-list discussion remain
unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** The paired lifetime change
follows the existing user-BO rule, compiles locally, and received two
reviews and series-level testing. Targeted runtime coverage remains
unverified. |
| Fixes a real bug affecting users | **PASS.** Render-client page tables
share the reservation, and the local tree permits their BO lifetime to
extend beyond VM close. |
| Important issue | **PASS.** Kernel use-after-free risk in reservation
handling. |
| Small and contained | **PASS.** Two changed predicates in one driver
file. |
| No new features or APIs | **PASS.** Only internal reference ownership
changes. |
| Applies to the local tree | **PASS.** Both hunks apply cleanly and the
affected object builds. |

**9.3 Record:** No exception category is needed. This qualifies as a
memory-safety fix.

**9.4 Record:** Backport `b7368cd1cf22` by itself to this tree. The
later CPU-bind and migration-queue features are unnecessary for the fix.

### Verification

- **Phase 1.** Matched the supplied subject and blob IDs to the upstream
  Git object. Read the complete message and all four trailers.
- **Phase 2.** Checked `git show --numstat`, both diff hunks, the flag
  definitions, the creation error exits, and the final destructor.
- **Phase 3.** Ran range-limited blame, inspected the original Xe and
  GPUVA commits, tested release ancestry with `git merge-base --is-
  ancestor`, and searched file and author history with paths restricted
  to Xe.
- **Phase 4.** Ran `b4 dig -c` and `-w`. The `-a` searches timed out.
  Recovered the v7 review from b4’s archive cache and the v8 thread from
  lore’s mbox. Cross-checked the latest listed revision using
  Patchwork’s series page and v1.0 API after its v1.2 endpoint returned
  404. Read the KUnit, BAT, and full-CI reports. Stable-archive access
  failures are recorded in step 4.5.
- **Phase 5.** Semcode was unavailable. Traced the constructors,
  callback registration, render ioctls, client accounting, TTM fence
  copy and delayed deletion, and GPUVM GEM-object release directly in
  the checkout.
- **Phase 6.** Checked the tag, Makefile version, local source against
  `HEAD`, candidate ancestry, nearby fixes, and clean patch application.
  Verified the isolated build input and confirmed both affected
  functions in the compiled object.
- **Phase 7.** Checked Xe’s Kconfig, `MAINTAINERS`, and the latest 20
  local subsystem commits.
- **Phase 8.** Inspected render permissions, accounting configuration,
  VM-close ordering, and migration allocation, cleanup registration, and
  error exits. `/dev/dri` was absent, so there was no local hardware
  run.
- **Phase 9.** Compared these findings with the [checked-out stable
  kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7). The recommendation relies on the local code and
  verified patch behavior.

**YES**

 drivers/gpu/drm/xe/xe_bo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 2d3c9a1080256..f1cf758bce272 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1976,7 +1976,7 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
 		xe_drm_client_remove_bo(bo);
 #endif
 
-	if (bo->vm && xe_bo_is_user(bo))
+	if (bo->vm && (xe_bo_is_user(bo) || bo->flags & XE_BO_FLAG_PAGETABLE))
 		xe_vm_put(bo->vm);
 
 	if (bo->parent_obj)
@@ -2674,7 +2674,7 @@ __xe_bo_create_locked(struct xe_device *xe,
 	 * by having all the vm's bo refereferences released at vm close
 	 * time.
 	 */
-	if (vm && xe_bo_is_user(bo))
+	if (vm && (xe_bo_is_user(bo) || bo->flags & XE_BO_FLAG_PAGETABLE))
 		xe_vm_get(vm);
 	bo->vm = vm;
 
-- 
2.53.0

