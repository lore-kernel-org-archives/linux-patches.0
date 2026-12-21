Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873749;
	b=1lLb6qk1nLDs9m2YkoFKyxCjKDM6AC7d/FzMxTODyd1KeG7ly2G7cCvPtljd7+8LpkbU
	 4Fvm/2d4IwrZYCT0d9SU7uq4Rhu6YyEFTMHWHYGFnauu5NtbEU2HRTVq4NIBs+QnLDi2d
	 dglBU8FPURwhF7O8RZDTA5i9FQTX2CwGE3QWVkYPUSd94phGXgXwt0QEwMbrlO4eHal0I
	 ACnKPmGcuowLExmTxco+GRRoLyekYG+grYI0VbhTGSKZW6G42g5NNbrMOpzg5YbmO3mjT
	 k6f8vOlKykSyzS/wn+mcG8t3JzK6vZyhjOHYZ5RmdHQS1n9bgv6Y6eyH5YtcRXhoRVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=aydPh3bxOBAFhVZM0RBzdxoF8CCyIdxqgkfAtNfBI3U=;
	b=gFw0x2T2tVEFxYLbIP4JVNmMGP4bkZls8KCBk92pbZP6xhjjFmx3AVqQQJPYAxCRkWPn
	 U30gzJGKiz6EUUxzhtcAzZor/ySB0eEVfbyWqzBNTeBGHCLBizgs6iyHMIfqw06emal0C
	 NAjFK70eRVIJ0XC8mcW/BNMME3KX5SeFwLmrzLotzMsC5nCwpb8uMTXxjoSp0eoKH9adL
	 DRhO2wzjQIupLP8eDFl4nN1DlDyj7DimUcgzvptLUMcrCOfBpapSKJP/XIcYhC7osLULh
	 l7Nz4bDNuDLFsE7/C/6UfyKdDG0IBux5X8luFNuBP7LgpFDlRjMzQRacWoliWW/gVHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgxHNpQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EA860B13A2;
	Mon, 21 Dec 2026 17:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgxHNpQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0081F000DA;
	Mon, 21 Dec 2026 17:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873749;
	bh=aydPh3bxOBAFhVZM0RBzdxoF8CCyIdxqgkfAtNfBI3U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cgxHNpQFPCRH7OJL2K8D2DXpVtnmRg9pmHIKtnf4bNFE/aiKixJTg78YroHNfJc+Q
	 PG353hebno3RJDwho4nRq7hl0dkoq6QbuKMYqAbkKOuLCFCzGe0meVrMQ3rSXBiHCK
	 /FSBW1YwG3iQ6Q5V/gZGMy3I8dTP4uibXLnWz8yzBZm5RoMZ2eq1EDD5fCWuMC6Ydy
	 5mnoGLCJ6i+xHX8hFMKRAL+zOzMu6lgQaXPDGW03vxwA6Kh2dfQTItjxcGVFJ8WSAd
	 tDPx8V+Yk/QlbqDiuaQ4SB42iGOZ3tn6DxoujDi/uP+e+jde01VUyuUt/d9OH62QOI
	 jjV2nPPuDMNjA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Philip Yang <Philip.Yang@amd.com>,
	Mukul Joshi <mukul.joshi@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.6] drm/amdkfd: Fix svm_bo use after free in svm_range_clone
Date: Mon, 21 Dec 2026 11:53:36 -0500
Message-ID: <20261221171316.1184659-301-sashal@kernel.org>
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

From: Philip Yang <Philip.Yang@amd.com>

[ Upstream commit 955418796b2933be41c197b8b210da9191da29f7 ]

prange->svm_bo stays set after the range drops its reference in
svm_range_vram_node_free(), it is only cleared later by
svm_range_bo_release(). Taking a new reference based on old->svm_bo can
therefore hit a svm_bo with refcount 0 and svm_range_bo_release_async()
pending, leaving the clone with a freed svm_bo.

Use svm_bo_ref_unless_zero() under old->lock to only share the svm_bo if
it is still alive, same as svm_range_validate_svm_bo() does.

A range only holds a svm_bo reference while ttm_res is set, so drop the
reference again if old had already dropped its own. The clone keeps the
svm_bo pointer and stays on svm_bo->range_list, so svm_range_bo_release()
clears the pointer when the svm_bo goes away. The unref must be done
outside old->lock because svm_range_bo_release() takes the lock of every
range on the list, including old.

v3: drop the reference if ttm_res is not set, don't leak it.
v2: use svm_bo_ref_unless_zero instead of checking old->ttm_res, to keep
    sharing the svm_bo when the range dropped its own reference (Felix).

Signed-off-by: Philip Yang <Philip.Yang@amd.com>
Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 0f862d8774161af543fdf6bbc279ba9182c3f8de)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y (YES). It's a small, reviewed fix
for a use-after-free that has existed since the SVM code was added, and
it applies cleanly to this 7.3.6 tree.

## Phase 1: Commit message

- **1.1 Subject.** Record: `drm/amdkfd:`, verb "Fix". It fixes a use-
  after-free of `svm_bo` in `svm_range_clone()`.
- **1.2 Tags.** Record: Author SoB Philip Yang (AMD). SoBs from Mukul
  Joshi and Alex Deucher (the amdgpu maintainer). Reviewed-by Felix
  Kuehling, the amdkfd maintainer. There is a `(cherry picked from
  commit 0f862d8774161...)` line. There is no Reported-by, Tested-by,
  Link or Fixes tag.
- **1.3 Body.** Record:
  - `svm_range_vram_node_free()` drops the range's reference and clears
    `ttm_res`, but leaves `prange->svm_bo` set.
  - The pointer is only cleared later, by `svm_range_bo_release()`.
  - In between, `svm_range_clone()` can take a reference on a `svm_bo`
    whose refcount is already 0, with an async release already
    scheduled. The clone then holds a freed object.
  - The v2/v3 changelog shows two review rounds.
- **1.4 Hidden fix?** Record: not hidden; it is an explicit UAF fix. It
  also quietly fixes a reference leak. In the old code, when
  `old->ttm_res` was NULL the clone took a reference, but
  `svm_range_vram_node_free()` only drops a reference when `ttm_res` is
  set, so that reference was never dropped.

## Phase 2: The diff

- **2.1 Scope.** Record: one file, `kfd_svm.c`, +13/−2, one function
  (`svm_range_clone`). A single-file surgical fix.
- **2.2 Before and after.** Record:
  - Before: `if (old->svm_bo)` followed by an unconditional `kref_get`
    (`svm_range_bo_ref`), with no lock held.
  - After: under `old->lock`, it calls `svm_bo_ref_unless_zero()` and
    shares the `svm_bo` only if the object is still alive. After
    unlocking, if the new range has a `svm_bo` but no `ttm_res`, it
    drops the extra reference again.
- **2.3 Mechanism.** Record: UAF / refcount bug.
  - `svm_range_bo_release()` clears `prange->svm_bo` under
    `prange->lock`, so holding `old->lock` guarantees the pointer read
    is either valid or NULL.
  - `kref_get_unless_zero` refuses to resurrect an object whose refcount
    has reached 0.
  - The rule matches the existing invariant: a range owns a reference
    only while `ttm_res` is set.
- **2.4 Quality.** Record: this is the same pattern
  `svm_range_validate_svm_bo()` already uses in this tree (lock →
  `ref_unless_zero` → unlock → unref). The unref happens outside
  `old->lock`, so the release path, which locks every range on the list,
  cannot deadlock against it. Regression risk is low.

## Phase 3: Git history

- **3.1 Blame.** Record: the `if (old->svm_bo)` block comes from
  e49fe4040a10c1 (Felix Kuehling, 2021-02), which is from the original
  SVM work around v5.14. The bug is present in this tree.
- **3.2 Fixes tag.** Record: none, so there was nothing to follow.
- **3.3 File history.** Record: the fix is standalone, not part of a
  series. Upstream it sits on top of commits already in this tree
  (b96f261049466, 6aabceae65e77, 25f0b322ffb5b, aa7e29cf9a370). Two
  commits it sits on (a69f4d4076eab, 093cf8842ace3) are not here, but
  the patch doesn't depend on them.
- **3.4 Author.** Record: Philip Yang is a long-time amdkfd SVM
  developer and wrote much of `kfd_svm.c`.
- **3.5 Dependencies.** Record: the fix needs
  `svm_bo_ref_unless_zero()`, which exists at `kfd_svm.c:382`. `git
  apply --check` succeeds; the hunk applies at an offset of −8 lines.

## Phase 4: Mailing list

- **4.1 Original submission.** Record: `b4 dig -a` found v1, v2 and v3
  (2026-10-05/06). The committed version is v3 (msgid
  20261006135641.312419-1-Philip.Yang@amd.com).
  - v1 checked `old->ttm_res`. Felix objected that this lost legitimate
    `svm_bo` sharing and suggested `svm_bo_ref_unless_zero`.
  - v2 adopted that. Xiaogang Chen questioned whether the lock really
    protects the pointer; Philip explained that release clears it under
    `prange->lock`.
  - v3 added the unref when `ttm_res` is NULL, closing the leak.
- **4.2 Reviewers.** Record: Felix gave Reviewed-by on both v2 and v3.
  On v3 his only nit was to comment why the unref sits after the unlock,
  and that comment is in the committed version. Xiaogang suggested
  `old->ttm_res && ref_unless_zero` on v3, which is essentially the v1
  design Felix had already rejected. No NAKs.
- **4.3 Bug report.** Record: none; the bug was found by code analysis.
- **4.4 Series.** Record: single patch.
- **4.5 Stable discussion.** Record: a lore search on `svm_range_clone`
  returned only the 10 messages of this thread, none on the stable list.

## Phase 5: Code semantics

- **5.1 Function.** Record: `svm_range_clone()`.
- **5.2 Caller.** Record: `svm_range_add()`, which runs under
  `svms->lock` from the `KFD_IOCTL_SVM` SET_ATTR path. It clones a range
  when an attribute update only partly overlaps it.
- **5.3 How the refcount reaches 0.** Record:
  - `svm_migrate_folio_free()` (`kfd_migrate.c`) calls
    `svm_range_bo_unref_async()` → `svm_range_bo_release_async()` →
    `schedule_work`.
  - `svm_range_vram_node_free()` (called from `kfd_migrate.c:560/884`
    after migrating to RAM) drops the range's reference but leaves the
    pointer set.
- **5.4 Reachability.** Record: a range is migrated VRAM→RAM, and its
  last device pages are freed, so the refcount hits 0 and the release is
  queued. Before the worker runs, userspace issues SET_ATTR on part of
  that range, and `svm_range_clone` then does a `kref_get` on 0. Any
  process with `/dev/kfd` access can reach this; it is a timing window.
- **5.5 Similar patterns.** Record: `svm_range_split_nodes()` also takes
  a reference via `svm_range_bo_ref`, but its caller only does so when
  `old->actual_loc && old->ttm_res` (line 1109), so it is safe.
  `svm_range_clone` was the only unguarded site.

## Phase 6: This tree

- **6.1 Buggy code present?** Record: the tree is v7.3.6, and the buggy
  code is at `kfd_svm.c:2153-2160`. The upstream commit (0f862d8774161)
  is not in HEAD. The cherry-pick (955418796b293) reached mainline in
  v7.4-rc1.
- **6.2 Backport difficulty.** Record: applies cleanly.
- **6.3 Already fixed here?** Record: no other fix for this bug is in
  the tree. Nothing in linux-next up to next-20261127 references it as a
  fix target or reverts it.

## Phase 7: Subsystem

- **7.1** Record: amdkfd SVM/HMM, the ROCm compute stack. Criticality is
  IMPORTANT for AMD GPU compute users.
- **7.2** Record: actively developed; many SVM fixes are landing in this
  period.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: ROCm users of the SVM/HMM API on AMD
  GPUs.
- **8.2 Trigger.** Record: a race between async freeing of device pages
  and an attribute ioctl that splits the range. Userspace can drive it;
  it is timing-dependent.
- **8.3 Failure mode.** Record:
  - `kref_get` on 0 produces a "refcount_t: addition on 0; use-after-
    free" warning.
  - The clone keeps a dangling `svm_bo` pointer, or is linked into the
    `range_list` of an object that is being freed.
  - Severity is HIGH (UAF in kernel memory). The secondary `svm_bo` leak
    pins VRAM.
- **8.4 Risk vs benefit.** Record: medium-high benefit; low risk, since
  the change is about 13 lines and copies an established in-file
  pattern.

## Phase 9: Synthesis

**For backporting:**
- It is a real UAF that userspace can reach and that has existed since
  SVM was introduced.
- The fix is small, reviewed by the maintainer, refined over three
  revisions, and already in mainline v7.4-rc.
- It applies cleanly, and the only helper it needs is already here.

**Against:**
- There is no observed crash report or reproducer; the bug was found by
  code analysis.

**Stable rules:**
1. Correct and reviewed: PASS.
2. Real bug: PASS.
3. Important (UAF): PASS.
4. Small (+13/−2): PASS.
5. No new feature or API: PASS.
6. Applies to this tree: PASS.

**Exception category:** none applies.

## Verification

- [Phase 1] Read the upstream message with `git show 0f862d8774161`:
  tags as listed above, no Reported-by or Fixes.
- [Phase 2] Read `svm_range_clone`, `svm_range_vram_node_free`,
  `svm_range_bo_release`, `svm_range_validate_svm_bo` and
  `svm_bo_ref_unless_zero` in this tree: the mechanism is as described.
- [Phase 3] `git blame`: the block comes from e49fe4040a10c1 (2021).
- [Phase 3] `git merge-base --is-ancestor 0f862d8774161 HEAD`: not in
  this tree.
- [Phase 3] `git describe --contains 955418796b293`: v7.4-rc1.
- [Phase 3] `git apply --check`: clean, offset −8.
- [Phase 4] `b4 dig -a`: v1, v2 and v3 found. Read the thread mboxes:
  Felix's Reviewed-by, the design discussion, and Xiaogang's questions.
  No NAK and no stable nomination.
- [Phase 5] Callers: the only caller is `svm_range_add()` (ioctl path).
  Async unref happens in `svm_migrate_folio_free()`, and
  `svm_range_vram_node_free()` is called from `kfd_migrate.c:560/884`.
  The split path is guarded by `ttm_res` (line 1109).
- [Phase 6] Searched linux-next up to next-20261127 for follow-up fixes
  or reverts: none found.
- UNVERIFIED: no runtime reproduction. Severity is inferred from the
  code: `kref_get` on a zero refcount, plus the async release.

**YES**

 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 7db703eec0d2c..9489daff04002 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -2214,14 +2214,25 @@ static struct svm_range *svm_range_clone(struct svm_range *old)
 		svm_range_free(new, false);
 		return NULL;
 	}
-	if (old->svm_bo) {
+
+	/* old->lock keeps old->svm_bo alive while taking the reference */
+	mutex_lock(&old->lock);
+	if (svm_bo_ref_unless_zero(old->svm_bo)) {
 		new->ttm_res = old->ttm_res;
 		new->offset = old->offset;
-		new->svm_bo = svm_range_bo_ref(old->svm_bo);
+		new->svm_bo = old->svm_bo;
 		spin_lock(&new->svm_bo->list_lock);
 		list_add(&new->svm_bo_list, &new->svm_bo->range_list);
 		spin_unlock(&new->svm_bo->list_lock);
 	}
+	mutex_unlock(&old->lock);
+
+	/* prange only holds an svm_bo reference while ttm_res is set, unref
+	 * outside old->lock, svm_range_bo_release takes it and would deadlock.
+	 */
+	if (new->svm_bo && !new->ttm_res)
+		svm_range_bo_unref(new->svm_bo);
+
 	new->flags = old->flags;
 	new->preferred_loc = old->preferred_loc;
 	new->prefetch_loc = old->prefetch_loc;
-- 
2.53.0

