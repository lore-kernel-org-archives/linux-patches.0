Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873315;
	b=5apgqBkJ5XzFekwJu+Kub9/selhNIMONVL0XabPJ6qgZqMI9wydMllNfLpHMuwrMKj5a
	 8rl73MASq37rfuEYsAZhG5kPYXeZ3wADrrN95dxE+jPX9lHYELuphhTs02XU25riQZ3Un
	 5/ukEM+ApON58UX9KJ4q4eOojiV/BxWIhLeuAoz5j8l1lLUXdSz3uK+u6fmIgZQos3vYR
	 D7TmxCTP50TwmWegnuSSd8NgIllDDzb1sJLo9jgmvi4Mbu7nTJbaIt+C2zSXt+0FJjQfv
	 c3wYL/FWOg7DZw2i8aW5ZcrQrueD411yZpsQnqUTLglUIZ1PNnvY1Df5OatN9XoV10g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=02BV7BveRlYsPtrZW4iaEDxyqsODX46bp49SDk1sN3I=;
	b=g5WTRNRVjQ14ur/HTQoRu86GITHoVNkKGxvx8nFzbKyT3gyylPt6zHT1hfdQYIb5keQK
	 xNdXAXYALFu3tV/bwVSix0QZy3WY8TL7TguvD/iJSN5HP8t6tdk/JWyEvbW0aUQM0XswJ
	 P7MFTj5jhW5485n6bEFnbrJjWTBLUlEk9m71+q1Lt7kIlBmEdcZF1pncbOf+ZUNBoExgu
	 wZKvWEcDeT/5UFBAdo4UwKXLXKHhSWGs2ISbfWXBeXOXsTPBrFonyNOEdycazYMS+qy9R
	 YrR0W5g5ZnBkVbwMdQXwXPGM1JwnXSzFGHkBA3vZEp3wXwqch6KbdUyvoOiDFgGWjEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsTHZqBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77549606CB94;
	Mon, 21 Dec 2026 17:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsTHZqBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31AF1F008B5;
	Mon, 21 Dec 2026 17:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873315;
	bh=02BV7BveRlYsPtrZW4iaEDxyqsODX46bp49SDk1sN3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EsTHZqBsmvX/ebsB173uXn7gIE8nn+xFo8Q+yb4ejDrraLYT3546p9YaaISjD/l7c
	 wyzNN35ZEdBXtM+7dLZ1tEnnvOsFBIZg9cFJw8/po5kQf4hJLQPJ2dTyIrdRY7wFPC
	 5kbWMsafV2JJYiLIodbZCNaCYOxZZkm5WYKXuU4OptRmVU9EyzaRByoBKFMLruuf2l
	 cW6UwjP/xtzOMoMdo5ZKCgys274KUSPF9/uAA0nhJUYgMrfVmeTPBRhFwC0gs6qLo9
	 +MWmeG0/PYjggTxcksLdQpwKQZ8mUnhyCbZpsJcXKiMcNC/B1ulN22JyePwdBdmKsK
	 scHATB84fmNQA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Perry Yuan <perry.yuan@amd.com>,
	Philip Yang <philip.yang@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.6] drm/amdkfd: don't gate userptr cleanup on the owning mm
Date: Mon, 21 Dec 2026 11:49:39 -0500
Message-ID: <20261221171316.1184659-64-sashal@kernel.org>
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

From: Perry Yuan <perry.yuan@amd.com>

[ Upstream commit 679574a7529f4b6497a2bd3d941cf58b013873ab ]

amdgpu_ttm_tt_get_usermm() returns gtt->usertask->mm. By the time KFD
frees its BOs from kfd_process_wq_release(), the process has long since
run exit_mm() and that pointer is NULL, so the cleanup below is simply
skipped on process teardown. mem->user_pages then leaks along with the
page references it still holds, or mem->range on HMM builds.

Check the USERPTR alloc flag instead. It is set when the BO is created
and stays valid no matter what the process does.

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is v7.3.6, and it still skips KFD userptr teardown
cleanup whenever the owner’s `mm` is already gone. That cleanup is what
releases an in-flight HMM range, so the one-line flag check should be
backported here.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1:** Subject is `drm/amdkfd: don't gate userptr cleanup on the
owning mm`. Subsystem is amdgpu KFD GPUVM. The verb is “don’t gate”:
stop deciding userptr teardown from the owner mm.

**Record:** [drm/amdkfd] [don’t gate] [run userptr/HMM cleanup from the
USERPTR alloc flag instead of the owner mm]

**Step 1.2:** Tags in the commit message: `Signed-off-by: Perry Yuan
<perry.yuan@amd.com>`, `Reviewed-by: Philip Yang <philip.yang@amd.com>`,
`Signed-off-by: Alex Deucher <alexander.deucher@amd.com>`. No `Fixes:`,
`Reported-by:`, `Tested-by:`, `Link:`, or `Cc: stable`. Absence of those
tags is expected for this review. The original posting already carried
Philip Yang’s `Reviewed-by`; Alex Deucher’s sign-off is the maintainer
apply.

**Record:** [SOB Perry Yuan, Reviewed-by Philip Yang, SOB Alex Deucher.
No syzbot, no bugzilla link.]

**Step 1.3:** `amdgpu_ttm_tt_get_usermm()` returns `gtt->usertask->mm`.
`kfd_process_wq_release()` frees leftover BOs only after `exit_mm()` has
cleared that pointer, so the cleanup block is skipped. The message says
`mem->user_pages` and its page references leak, or `mem->range` on HMM
builds. This tree has no `mem->user_pages` field; the HMM half is the
one that matches the code.

**Record:** [Bug: teardown free skips userptr cleanup because `task->mm`
is NULL. Symptom: leaked HMM range. Root cause: lifetime of
`usertask->mm` is shorter than the BO.]

**Step 1.4:** Not disguised. The subject and body describe a missed free
on process teardown.

**Record:** [Direct bug fix, not a hidden cleanup.]

## PHASE 2: DIFF ANALYSIS

**Step 2.1:** One file,
`drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c`, one condition in
`amdgpu_amdkfd_gpuvm_free_memory_of_gpu()`. The posted diff is 1 line
changed. Scope is a single-function surgical fix. The same `if` body is
already in this tree at lines 1986–1990.

**Record:** [1 file, +1/−1, function
`amdgpu_amdkfd_gpuvm_free_memory_of_gpu`, surgical]

**Step 2.2:** Before: cleanup runs only when
`amdgpu_ttm_tt_get_usermm(mem->bo->tbo.ttm)` is non-NULL. That helper
returns `gtt->usertask->mm` after a NULL check on `usertask`
(`amdgpu_ttm.c`). After: cleanup runs when `mem->alloc_flags &
KFD_IOC_ALLOC_MEM_FLAGS_USERPTR`. The body is unchanged:
`amdgpu_hmm_unregister()`, `amdgpu_hmm_range_free(mem->range)`,
`mem->range = NULL`. This is the free path, including process teardown.

**Record:** [before: skip cleanup when owner mm is NULL → after: key off
the alloc flag, which is set at create and never cleared]

**Step 2.3:** Resource-leak fix, with a wrong lifetime check.
`(*mem)->alloc_flags = flags` is stored only at allocation.
`KFD_IOC_ALLOC_MEM_FLAGS_USERPTR` is what causes `init_user_pages()` to
register the HMM interval notifier. `mem->range` is not kept for the
whole BO life: `init_user_pages()` frees its local range, and the
restore worker publishes `mem->range` only between
`update_invalid_user_pages()` and `confirm_valid_user_pages_locked()`,
including the `-EAGAIN` and failed-validate exits that reschedule the
worker. `amdgpu_hmm_range_free()` drops that object and its `hmm_pfns`
array. `hmm_range_fault()` in this tree does not take page pins, so this
is not a pinned-page leak. `amdgpu_gem_object_free()` already calls
`amdgpu_hmm_unregister()`, so the interval-notifier `mmgrab` is released
even when this `if` is skipped. The leak this `if` uniquely causes is
`mem->range` when it is still non-NULL: `amdgpu_amdkfd_release_notify()`
then `kfree`s `kgd_mem` without freeing `range`.

**Record:** [Memory leak of an in-flight `amdgpu_hmm_range` plus its pfn
array. Notifier `mmgrab` is already balanced in GEM free. No
`user_pages` pin list in this tree.]

**Step 2.4:** The new predicate matches the only path that registers the
notifier. `amdgpu_hmm_range_free(NULL)` returns immediately. Unregister
is idempotent (`notifier.mm` is cleared). Free takes
`process_info->lock` and removes the BO from the restore list before
dropping the lock and freeing the range, and the restore worker holds
that same lock across `update_invalid_user_pages()`, so it cannot be
using `mem->range` at the same time. No new API, no lock-order change.

**Record:** [Obviously correct, one line, low regression risk. Applies
to the code already in this file.]

## PHASE 3: GIT HISTORY

**Step 3.1:** `git blame` puts the `get_usermm()` check at
`f95f51a4c3357e` (`drm/amdgpu: Add notifier lock for KFD userptrs`,
Felix Kuehling, committed 2022-12-14). `amdgpu_ttm_tt_get_usermm()` has
returned `gtt->usertask->mm` since `0919195f2b0d74` (2018). `exit_mm()`
sets `current->mm = NULL` before `mmput()`.

**Record:** [Buggy check introduced by `f95f51a4c3357e` (2022). Present
in this tree: `git merge-base --is-ancestor` exit status 0.]

**Step 3.2:** No `Fixes:` tag. Nothing to look up.

**Record:** [No Fixes tag.]

**Step 3.3:** Recent history of this file is other KFD leak and lifetime
fixes (`drm_gem` import ref, validate-list double delete, userptr ref
leak). None of them replace this condition. The patch is standalone, not
“patch X/Y”.

**Record:** [Standalone. No prerequisite series in this tree.]

**Step 3.4:** Perry Yuan has other small amdgpu leak fixes in this tree.
Philip Yang has a long series of commits on this file, including
`drm/amdkfd: Fix kfd process ref leaking when userptr unmapping`. Alex
Deucher is the amdgpu maintainer who applied it.

**Record:** [Author is an amdgpu fixer. Reviewer is a KFD userptr
developer. Maintainer SOB.]

**Step 3.5:** The patch uses only symbols already in this file:
`alloc_flags`, `KFD_IOC_ALLOC_MEM_FLAGS_USERPTR`,
`amdgpu_hmm_unregister`, `amdgpu_hmm_range_free`, `mem->range`. No
dependent commit.

**Record:** [Applies standalone.]

## PHASE 4: MAILING LIST

**Step 4.1:** The commit is not in this checkout, so `b4 dig -c <sha>`
has no hash to resolve. Lore search returned HTTP 403. The original
posting is on amd-gfx, 1 Sep 2026, one revision, same diff as the commit
under review: https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150483.html. The fetched page shows no
replies, NAKs, or stable nomination.

**Record:** [Single-version posting, already Reviewed-by Philip Yang. No
NAK visible. Stable nomination not in the fetched copy.]

**Step 4.2:** `b4 dig -w` not run (no local sha). The message itself
lists Philip Yang and Alex Deucher.

**Record:** [KFD developer reviewed it; amdgpu maintainer applied it.]

**Step 4.3:** No `Reported-by` or bug-tracker URL.

**Record:** [No external bug report. Mechanism is from code inspection.]

**Step 4.4:** The fetched posting is a one-patch change, not a series. A
separate Feb 2026 proposal (`cleanup_userptr_resources()`) still gated
cleanup on `amdgpu_ttm_tt_get_usermm()` and is not this fix; it is not
in this tree.

**Record:** [Standalone patch. Not part of the batch-userptr refactor.]

**Step 4.5:** No stable-list discussion found. Lore was 403.

**Record:** [No stable-list thread retrieved.]

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1:** Only `amdgpu_amdkfd_gpuvm_free_memory_of_gpu()` changes.

**Record:** [One function.]

**Step 5.2:** Callers:

- `kfd_ioctl_free_memory_of_gpu()` and the alloc error path in
  `kfd_chardev.c` (process still alive)
- `kfd_process_free_gpuvm()` / map helper (kernel BOs, not userptr)
- `kfd_process_device_free_bos()` from `kfd_process_wq_release()`
  (process teardown)

`kfd_process_ref_release()` queues that work from the mmu-notifier
`free_notifier`, which runs only after `exit_mmap()` / `exit_mm()`.

**Record:** [Teardown caller is `kfd_process_wq_release` →
`kfd_process_device_free_bos`. Explicit ioctl free still happens with a
live mm.]

**Step 5.3:** The block calls `amdgpu_hmm_unregister()`
(`mmu_interval_notifier_remove()`, which `mmdrop`s the `mmgrab` taken at
insert) and `amdgpu_hmm_range_free()` (`kvfree` of `hmm_pfns`,
`amdgpu_bo_unref`, `kfree`). GEM destroy repeats the unregister.

**Record:** [Range free is the cleanup that nothing else does.
Unregister is also in `amdgpu_gem_object_free`.]

**Step 5.4:** Userspace reaches this via the KFD free ioctl, and every
leftover userptr BO reaches it from process exit. `do_exit()` calls
`exit_mm()` before `exit_files()`. `exit_mm()` clears `current->mm`
before `mmput()`. The workqueue runs later. `gtt->usertask` is
`current->group_leader` from `amdgpu_ttm_tt_set_userptr()`. After the
leader has run `exit_mm()`, `get_usermm()` is NULL even if the free is
this late workqueue pass. Unprivileged users who can open KFD can
allocate userptr and exit.

**Record:** [Reachable from KFD process exit. The mm check is false on
that path.]

**Step 5.5:** Other `get_usermm()` uses in this file are map/validate
paths that are not supposed to run after the mm is gone. The free path
is the one that must run after it is gone.

**Record:** [Same helper, different lifetime. Only the free-path use is
wrong.]

## PHASE 6: THIS TREE

**Step 6.1:** `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`). The old check is still at
`amdgpu_amdkfd_gpuvm.c:1986`. `kgd_mem.range` exists.
`KFD_IOC_ALLOC_MEM_FLAGS_USERPTR` exists. The introducing commit is an
ancestor of HEAD.

**Record:** [Bug is in v7.3.6. Fix is not.]

**Step 6.2:** The hunk context matches this file (reserve, then the
cleanup comment, then `amdgpu_hmm_unregister` /
`amdgpu_hmm_range_free`). Clean apply.

**Record:** [Clean apply.]

**Step 6.3:** No other commit in this file changes this condition. `git
log -S` on the helper shows the 2022 introduction and unrelated later
callers, not a replacement fix.

**Record:** [No existing fix for this bug in this tree.]

## PHASE 7: SUBSYSTEM

**Step 7.1:** DRM amdgpu / amdkfd. GPU compute memory management.
Important for ROCm/KFD users, not global kernel core.

**Record:** [IMPORTANT, driver-specific.]

**Step 7.2:** The file is actively fixed (several 2026 leak and lifetime
patches). The buggy check itself has been stable since 2022.

**Record:** [Active driver, long-lived bug.]

## PHASE 8: IMPACT AND RISK

**Step 8.1:** Users of AMD KFD userptr (ROCm/HIP process allocations).
Config-dependent on amdgpu HMM userptr, which this tree builds with
(`amdgpu_hmm_range_free` is the real function, not the empty stub).

**Record:** [Driver-specific, KFD userptr users.]

**Step 8.2:** Every free from `kfd_process_wq_release()` skips the
block, because the leader’s `mm` is already NULL. `mem->range` is NULL
in the steady state, so the skip is a no-op then. It is non-NULL while a
userptr restore has faulted pages in and has not yet passed
`confirm_valid_user_pages_locked()` (concurrent invalidation `-EAGAIN`,
or validate failure). The worker retries every 1 ms
(`AMDGPU_USERPTR_RESTORE_DELAY_MS`). Killing the process in that window,
which is a normal job-cancel path, leaks the range. An unprivileged KFD
client can do this.

**Record:** [Trigger: process teardown while a userptr restore range is
outstanding. Not every exit; every such exit leaks.]

**Step 8.3:** Leaked object is `struct amdgpu_hmm_range` plus `hmm_pfns`
(`unsigned long` per page). A 1 GiB userptr is about 2 MiB of pfn
storage; larger mappings scale linearly. It is not a pinned-page leak
and not an oops. The notifier pin on `mm_struct` is dropped later by GEM
free.

**Record:** [Failure: permanent kernel memory leak sized to the userptr.
Severity HIGH for the leak, not CRITICAL (no crash or corruption).]

**Step 8.4:** Benefit is real for KFD userptr workloads that exit or are
killed during restore. Risk is one condition, same body, already
serialized with the restore worker by `process_info->lock`.

**Record:** [Benefit: stops a real teardown leak. Risk: very low. Favor
backport.]

## PHASE 9: SYNTHESIS

**Step 9.1:** For: wrong condition on the standard teardown free path;
verified `exit_mm()` clears `task->mm` before this work runs;
`mem->range` is then leaked by `kfree(kgd_mem)`; fix is one line;
reviewed by a KFD userptr developer and applied by the amdgpu
maintainer; code and symbols exist here; clean apply. Against: no crash,
no pinned-page leak in this tree (`mem->user_pages` does not exist;
`hmm_range_fault` does not pin); leak only when a restore range is still
published; notifier `mmgrab` is already released in
`amdgpu_gem_object_free()`. Unresolved: full lore reply thread (403) and
whether anyone nominated it for stable.

**Step 9.2:**

1. Obviously correct and tested? **PASS** — flag is set only for userptr
   create; NULL range free is safe; reviewer sign-off. No separate
   `Tested-by`.
2. Fixes a real bug that affects users? **PASS** — teardown skips
   `amdgpu_hmm_range_free()` whenever the owner mm is gone.
3. Important? **PASS** — kernel memory leak proportional to the userptr,
   on process kill/exit during restore. Not a crash.
4. Small and contained? **PASS** — one condition, one function.
5. No new features or APIs? **PASS**.
6. Applies to this tree? **PASS** — v7.3.6 still has the old check and
   the same body.

**Step 9.3:** Not a device ID, quirk, DT, build, or docs fix.

**Record:** [No exception category. It qualifies as a leak fix.]

**Step 9.4:** Backport it to this tree. v7.3.6 contains the 2022 check
and the HMM range object. Process-exit free runs only after `exit_mm()`
has NULLed `usertask->mm`, so the cleanup that releases `mem->range`
does not run. GEM destroy still unregisters the notifier; it does not
free `mem->range`. The replacement test is the alloc flag set when the
userptr BO is created.

## Verification

- [Phase 1] Parsed subject and tags from the commit message: Perry Yuan,
  Reviewed-by Philip Yang, SOB Alex Deucher. No Fixes/Reported-by/Cc
  stable.
- [Phase 1] Body claims `get_usermm()` is `usertask->mm` and that
  `kfd_process_wq_release()` runs after `exit_mm()`. Both checked in
  tree.
- [Phase 2] Diff is one condition in
  `amdgpu_amdkfd_gpuvm_free_memory_of_gpu`. Local lines 1986–1990 still
  call `amdgpu_ttm_tt_get_usermm()` around `amdgpu_hmm_unregister` /
  `amdgpu_hmm_range_free`.
- [Phase 2] `amdgpu_ttm_tt_get_usermm()` returns `gtt->usertask->mm`
  (`amdgpu_ttm.c`). `usertask` is `current->group_leader` with a task
  ref (`amdgpu_ttm_tt_set_userptr`).
- [Phase 2] `exit_mm()` assigns `current->mm = NULL` before `mmput()`
  (`kernel/exit.c`). `do_exit()` calls `exit_mm()` before
  `exit_files()`.
- [Phase 2] `kgd_mem` has `range` and `alloc_flags`, not `user_pages`
  (`amdgpu_amdkfd.h`). `alloc_flags` is assigned only at create.
- [Phase 2] `init_user_pages()` frees its local range and does not store
  `mem->range`. `mem->range` is assigned only in
  `update_invalid_user_pages()`, freed in
  `confirm_valid_user_pages_locked()` or on get-pages failure.
- [Phase 2] `amdgpu_hmm_range_free()` frees pfns and the struct; no
  `put_page`. `mm/hmm.c` has no `pin_user_pages` / `get_page` in the
  fault path.
- [Phase 2] `amdgpu_gem_object_free()` always calls
  `amdgpu_hmm_unregister()`. `mmu_interval_notifier_insert()` does
  `mmgrab`; remove does `mmdrop`.
- [Phase 2] `amdgpu_amdkfd_release_notify()` `kfree`s `bo->kfd_bo` with
  no `range` free.
- [Phase 2] Restore worker holds `process_info->lock` across the range
  update; free deletes the BO from the list under that lock before
  `range_free`.
- [Phase 3] `git blame -L 1980,1995` → `f95f51a4c3357e` for the check.
  `git merge-base --is-ancestor f95f51a4c3357e HEAD` succeeded.
- [Phase 3] `git log -S 'amdgpu_ttm_tt_get_usermm(mem->bo->tbo.ttm)' --
  drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c` shows introduction,
  not a later replacement. `git log --oneline -25 -- <file>` shows no
  equivalent fix.
- [Phase 3] `git log --author='Perry Yuan'` and `--author='Philip Yang'`
  on the amdgpu/KFD paths show both as active fix authors. No `Fixes:`
  tag to follow.
- [Phase 4] `b4 dig` not run: the patch is not in this checkout, so
  there is no sha. Lore query returned 403. Mail-archive msg150483 is
  the v1 posting (1 Sep 2026), same one-line diff, Reviewed-by Philip
  Yang, no replies on that page.
- [Phase 5] `git grep amdgpu_amdkfd_gpuvm_free_memory_of_gpu` callers:
  ioctl and alloc-error paths in `kfd_chardev.c`, kernel-BO frees and
  `kfd_process_device_free_bos()` in `kfd_process.c`. The last is called
  from `kfd_process_wq_release()`, queued from the mmu-notifier free
  path.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Old condition still present.
- [Phase 8] Restore delay is 1 ms (`AMDGPU_USERPTR_RESTORE_DELAY_MS`).
  Leak size is the pfn array, not pinned user pages.
- UNVERIFIED: later lore replies or an explicit stable nomination (lore
  fetch was 403; mail-archive page showed none). This did not decide the
  verdict.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index d5b676c6e711a..a6616447abc80 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1983,7 +1983,7 @@ int amdgpu_amdkfd_gpuvm_free_memory_of_gpu(
 		return ret;
 
 	/* Cleanup user pages and MMU notifiers */
-	if (amdgpu_ttm_tt_get_usermm(mem->bo->tbo.ttm)) {
+	if (mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_USERPTR) {
 		amdgpu_hmm_unregister(mem->bo);
 		amdgpu_hmm_range_free(mem->range);
 		mem->range = NULL;
-- 
2.53.0

