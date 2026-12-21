Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875311;
	b=ckfy+IKGTVvNVSW34PDPOVxcQJi4d3HF6Wm1ViF8D4kLkaTolXsmqZDW/yRhv6w1WjkH
	 Qf96aVnpKil2+VcE272y1FTyuuqW139Kfi3IMalauY6DMB73ts7QXsk6mAsHREGw1ekYm
	 4lI9r2NDWGt+Sb8nTsIkC8JIe6pLWeVjw9scroh4A8UsGBSbkTuhJZyhimFo2vIsFa8fa
	 71MsoLhnPfg7x1cm+Gw8RZnTQtcqjiQfzawiuo9nkFUnW2cOtQKFXmftdqO+g054zs8Ty
	 hoq7hqb/3yVj9aE3rrmfYWSzyAxERE5QdvJG9vqFkHnDCsSgzmBpugBohB152NuWZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875311;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lIFhrGowhsP+PcTh6yFlAkrPou/fyctfWOIjFO9WfgI=;
	b=pK7RstxTMiHsKjcOs93Y0K7di/Gp8hirp8MYun/KWny6rc5FCpYpq8leMU3esRaDeFyR
	 zuVdwE2hK3cYY0jyZ9D5R2k8qM+cxHmSqjbvzUp5EF9aiHEW5b0WeZUKhTnTe50oOiVr4
	 kbk8Ah95HuGz36A6OpHgXTiCBdyr402DxZb7eMQJYdwAI39GbQZSocxWA+c3FPuzY4QVf
	 9rmXpmYiB0RYQDpIYivvt4SiAkeF6flVaL0mJd3CeKzE8/XDaEHQ71HbucEci4T8MOwCI
	 JqYHy/HlRZuwe+Q+QrE0+GXA0j0N1gY2wV3K//bRhTF0sXXjalqgL+6HvSHAKR3BNPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVFfkYzl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C6760D51F1;
	Mon, 21 Dec 2026 17:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVFfkYzl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8661F000DB;
	Mon, 21 Dec 2026 17:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875310;
	bh=lIFhrGowhsP+PcTh6yFlAkrPou/fyctfWOIjFO9WfgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DVFfkYzl4B1OUNZpatj98bOoSE9+Qfr8AU8OWzi3/Gi2vzLhVRf1wUxEBn8/2Lt40
	 e7/Xspbkd4450KXEDWxB1PFpfL4QIo6vNCMw1ldiNa6GmkfknHa0xSl8PhRYMIYtIX
	 96s9owO4wWIhA3okTn52VN2h5n+JlteUlaOg4WiKJmabHQXLHjobWgrvfM/Fbyvb5J
	 kN7D161UAoEV3+OE6+h7XeudyNMUy9ZfoU2fceUWSHQQtNCZeorO2u5ACwXkSQsO8M
	 Hotv8T6/3p05QIzZ2g0r7UuWn2KE6EIgm4pyChwPrUHxGJrH6V05X/ylhKsm9YjAC5
	 sKb9bMZS3uYcQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Emil Tsalapatis <emil@etsalapatis.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/bpf: libarena: Disable IRQs during allocation
Date: Mon, 21 Dec 2026 12:07:45 -0500
Message-ID: <20261221171316.1184659-1150-sashal@kernel.org>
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

From: Emil Tsalapatis <emil@etsalapatis.com>

[ Upstream commit 620e1e2b4377f03834894f86ac85ec865983ad0a ]

The libarena buddy allocator currently uses arena_spin_lock/unlock
to protect its internal data structures in its critical section.
These locks disable preemption, but not IRQs. This in turns can cause
ABBA deadlocks when an allocation/free operation gets an IRQ while
in the critical section, and can only resume after another operation
that in turn blocks on the buddy lock. We have concretely seen this
with sched_ext schedulers:

a) Task 1 on CPU A attempts an allocation during initialization,
which is done without holding an rq lock. The task takes an IRQ
in the middle of the allocation.
b) Task 2 on CPU B exits. It attempts to take the buddy allocator
lock during its sched-ext state teardown, and blocks on the spinlock.
It does so while holding CPU B's rq lock.
c) The scheduler run on CPU A and attempts to move tasks from CPU
B's rq to CPU A's rq before resuming running Task 1. This requires
B's rq lock, which requires Task 2 to take the buddy allocator lock
first.

Fix this by disabling IRQs when taking the buddy lock. We use the
already existing arena_spin_[lock_irqsave, unlock_irqrestore] calls
for this.

Signed-off-by: Emil Tsalapatis <emil@etsalapatis.com>
Link: https://lore.kernel.org/bpf/20260817191616.11071-4-emil@etsalapatis.com
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The buddy allocator in this tree still takes its lock with preemption
disabled and IRQs left on. That is the deadlock this commit closes, and
the change applies to v7.3.6 as written.

## Phase 1: Commit message forensics

**Step 1.1:** Subject is `selftests/bpf: libarena: Disable IRQs during
allocation`. Subsystem is BPF selftests / libarena. The verb is
"disable". The claimed intent is to mask IRQs around the buddy
allocator's critical section.

**Record:** [selftests/bpf: libarena] [disable] [mask IRQs while the
buddy lock is held]

**Step 1.2:** Tags in the committed message:

- Signed-off-by: Emil Tsalapatis \<emil@etsalapatis.com\> (author)
- Link: https://lore.kernel.org/bpf/20260817191616.11071-4-
  emil@etsalapatis.com
- Signed-off-by: Kumar Kartikeya Dwivedi \<memxor@gmail.com\> (BPF
  maintainer, applied the series)

No `Fixes:`, no `Reported-by:`, no `Tested-by:`, no `Cc: stable`. The
lore thread shows this was `[PATCH 3/6]` of "selftests/bpf: Fixes and
improvements for libarena". A bpf CI bot suggested `Fixes: 86426a28c52d
("selftests/bpf: Add buddy allocator for libarena")`. That tag was not
added.

**Record:** Author SOB, maintainer SOB, lore Link. No syzbot, no stable
tag. Patch 3 of 6.

**Step 1.3:** `arena_spin_lock`/`unlock` disable preemption and leave
IRQs enabled. An IRQ inside the critical section can form an ABBA
deadlock with a sched_ext scheduler:

- CPU A allocates without the rq lock and takes an IRQ while holding the
  buddy lock.
- CPU B's exiting task takes the buddy lock while holding CPU B's rq
  lock and blocks.
- The scheduler on CPU A needs CPU B's rq lock before it can resume the
  allocator, so both sides wait.

The fix switches those sites to the existing `arena_spin_lock_irqsave` /
`arena_spin_unlock_irqrestore` helpers. The cover letter says NMI safety
is a later, larger change. No kernel version list and no stack trace.

**Record:** [IRQ taken inside the buddy critical section deadlocks
against sched_ext rq-lock holders] [system hang] [no version range in
the message] [lock masks preemption only, so IRQ re-entry waits on the
same lock while the holder needs an rq lock]

**Step 1.4:** This is an explicit deadlock fix, not a cleanup disguised
as one.

**Record:** Not a hidden bug fix. The message describes a concrete ABBA
deadlock and the locking change that closes it.

## Phase 2: Diff analysis

**Step 2.1:** One file,
`tools/testing/selftests/bpf/libarena/src/buddy.bpf.c`. About 22
insertions and 22 deletions. The inline `buddy_lock`/`buddy_unlock`
helpers become macros that pass a flags word into the irqsave helpers.
`unsigned long flags` is added in `buddy_chunk_get`, `buddy_init`,
`buddy_alloc_from_new_chunk`, `buddy_alloc`, and `buddy_free`. Every
lock and unlock site in those functions is updated. No other file
changes.

**Record:** [buddy.bpf.c, +22/−22] [buddy_lock/unlock, buddy_chunk_get,
buddy_init, buddy_alloc_from_new_chunk, buddy_alloc, buddy_free]
[single-file surgical fix]

**Step 2.2:**

- Lock helpers: `arena_spin_lock` / `arena_spin_unlock` become
  `arena_spin_lock_irqsave` / `arena_spin_unlock_irqrestore`.
- Each critical section saves IRQ state, takes the lock, and restores
  IRQs on unlock. The macro restores IRQs if the lock itself fails.
- Paths covered are chunk refill, init, alloc, alloc-from-new-chunk, and
  free, including the error unlocks inside `buddy_chunk_get`.
- `buddy_alloc_from_existing_chunks` and `buddy_free_unlocked` stay
  unlocked internally. Callers hold the lock.

**Record:** [preempt-disabled critical sections] → [IRQ-disabled
critical sections, IRQs restored on lock failure]. Normal and error
paths both updated.

**Step 2.3:** Synchronization fix. The lock already calls
`bpf_preempt_disable()`. It does not call `bpf_local_irq_save()`. The
irqsave macro, already in `bpf_arena_spin_lock.h`, does
`bpf_local_irq_save`, then `arena_spin_lock`, and restores IRQs if the
lock fails. Unlock order is spin unlock, then `bpf_local_irq_restore`,
matching `spin_lock_irqsave`.

**Record:** [deadlock / missing IRQ masking] [buddy lock could be taken
from IRQ context while another CPU held an rq lock and waited for the
buddy lock]

**Step 2.4:** The transformation is mechanical and matches the existing
helper. All five `buddy_lock` call sites in this file are updated, so
the new macro signature stays consistent. IRQ-off time is the freelist
update. `bpf_arena_alloc_pages` in `buddy_chunk_get` runs before the
lock. A maintainer note on the thread points at a pre-existing leak: if
`buddy_alloc_from_new_chunk` fails to take the lock, the new chunk is
dropped. That leak is already in this tree and is not introduced here.
NMI re-entry remains possible. The author deferred that on purpose.

**Record:** [obvious and minimal] [regression risk is a longer IRQ-
disabled section and the still-open NMI case; no new leak]

## Phase 3: Git history

**Step 3.1:** `git blame` shows `buddy_lock` using `arena_spin_lock`
from `86426a28c52d7` ("selftests/bpf: Add buddy allocator for libarena",
Emil Tsalapatis, 2026-04-26). `arena_spin_lock_irqsave` has been in the
header since `88d706ba7cc5a` (Kumar Kartikeya Dwivedi, 2025-03-05).
`bpf_local_irq_save` has been a kfunc since `c8e2ee1f3df05`
(2024-12-04).

**Record:** [buggy lock introduced by 86426a28c52d7, April 2026] [first
release that contains it is v7.3]

**Step 3.2:** No `Fixes:` tag in the commit. The CI suggestion points at
`86426a28c52d7`, which is an ancestor of HEAD. No later commit in this
tree changes the same lock.

**Record:** [introducing commit is in this tree] [no intermediate fix on
this file]

**Step 3.3:** Recent libarena history is bitmap, rbtree, spmc, and ASAN
work. None of it changes buddy locking. Upstream, this was patch 3 of 6.
The other patches are SPDX normalization, inlined bitmap ops, a new
`calloc()`, a benchmark, and a public `arena_memset`. The IRQ patch's
diff does not depend on them. A later bpf-next patch (9 Oct 2026,
Qiliang Yuan) changes `buddy_init` to return the lock error and is
written against the irqsave version (`buddy_lock(buddy, flags)`, blob
`2490ab1396de`). That follow-up is not required for this fix and is not
in this tree.

**Record:** [standalone relative to the rest of the series] [later
error-code patch builds on it but is not a prerequisite]

**Step 3.4:** Emil Tsalapatis wrote the buddy allocator and most of
libarena. Kumar Kartikeya Dwivedi applied the series.

**Record:** [author owns libarena; applied by the arena-spinlock
maintainer]

**Step 3.5:** The patch uses `arena_spin_lock_irqsave`,
`arena_spin_unlock_irqrestore`, and `bpf_local_irq_save`. All three
exist here. `libarena/common.h` already includes `bpf_arena_spin_lock.h`
for BPF builds, and the Makefile defines `ENABLE_ATOMICS_TESTS`, which
is what exposes those helpers. The extra include is redundant and
guarded.

**Record:** [no missing dependency] [applies on its own]

## Phase 4: Mailing list

`b4 mbox` retrieved the thread for
`20260817191616.11071-4-emil@etsalapatis.com` (19 messages). Direct lore
fetches returned an Anubis challenge page.

**Step 4.1:** Cover letter: "Patch 3 makes it safe to use the arena
allocator under IRQ reentrancy." Only one revision was on the list. bpf
CI's only comment was to add a `Fixes:` tag. Sashiko flagged the pre-
existing chunk leak on lock failure. Kumar applied the series, then
wrote: "The rest are meh, but this one seems plausible. Please check and
follow up." He did not NAK the IRQ change. No `Cc: stable` suggestion.

**Record:** [https://lore.kernel.org/bpf/20260817191616.11071-4-
emil@etsalapatis.com] [v1 only] [maintainer asked for a follow-up on a
pre-existing leak, not on the IRQ change] [no stable nomination, no NAK]

**Step 4.2:** Series copied to `bpf@vger.kernel.org`, Alexei
Starovoitov, Daniel Borkmann, Andrii Nakryiko, Eduard Zingerman,
Yonghong Song, and Kumar Kartikeya Dwivedi. Patchwork recorded the apply
to bpf-next:

- `[3/6]` → https://git.kernel.org/bpf/bpf-next/c/620e1e2b4377

**Record:** [BPF maintainers were on the series; Kumar applied it]

**Step 4.3:** No separate bug report, syzbot, or bugzilla link. The only
report is the author's sched_ext scenario in the commit message.

**Record:** [no external bug tracker; author reports a concrete
sched_ext hang]

**Step 4.4:** Patches 4–6 add a `calloc()` API and a benchmark. Those
are features and are not part of this fix. Patch 3's file diff stands
alone.

**Record:** [series mixes one locking fix with unrelated features; this
commit is the locking fix only]

**Step 4.5:** No stable-list discussion showed up on the thread. Syzbot
CI skipped the series as having no functional impact on the kernel,
which matches a tools/selftests BPF source change.

**Record:** [no stable discussion found; syzbot skipped it as non-
kernel]

## Phase 5: Code semantic analysis

**Step 5.1:** Functions touched: `buddy_lock`, `buddy_unlock`,
`buddy_chunk_get`, `buddy_init`, `buddy_alloc_from_new_chunk`,
`buddy_alloc`, `buddy_free`.

**Record:** [those seven]

**Step 5.2:** In this tree, `buddy_alloc` / `buddy_free` are used by
`arena_malloc` / `arena_free` in `common.bpf.c`, and from there by
libarena bitmap, rbtree, and spmc, plus the libarena selftests
(`test_buddy.bpf.c`, `test_asan_buddy.bpf.c`, `test_rbtree.bpf.c`).
`prog_tests/libarena.c` loads that BPF and runs it from a syscall
program. Nothing under `kernel/` or `tools/sched_ext` calls this
allocator. The sched_ext deadlock in the message is from out-of-tree
schedulers built from this source. That part of the call chain is not in
this tree.

**Record:** [in-tree callers are libarena selftests and the other
libarena structures; sched_ext use is described by the author and is not
an in-tree caller]

**Step 5.3:** Under the lock the code updates freelist metadata, ASAN
poison state, and chunk list pointers. Page allocation via
`bpf_arena_alloc_pages` happens before `buddy_lock` in
`buddy_chunk_get`. The irqsave macro calls `bpf_local_irq_save` /
`bpf_local_irq_restore`.

**Record:** [locked work is allocator metadata; IRQ mask is the new side
effect]

**Step 5.4:** A userspace test can reach `buddy_alloc` through the
libarena syscall programs. The ABBA hang needs a sched_ext op that
allocates, an IRQ inside that section, and another CPU freeing while
holding an rq lock. That sequence is not what the in-tree selftests do.
It is reachable for a scheduler built from this file.

**Record:** [reachable from BPF programs compiled from this file; the
hang needs sched_ext plus an IRQ, which the author reports having hit]

**Step 5.5:** The only `arena_spin_lock(` call in libarena sources is
this buddy lock. Bitmap, rbtree, and spmc do not take it. No sibling
copy of the same bug in this tree.

**Record:** [only the buddy allocator has this lock]

## Phase 6: This tree

**Step 6.1:** HEAD is `v7.3.6` (`VERSION = 7`, `PATCHLEVEL = 3`,
`SUBLEVEL = 6`, tag date of v7.3 is 2026-10-18).
`tools/testing/selftests/bpf/libarena/src/buddy.bpf.c` exists.
`buddy_lock()` still calls `arena_spin_lock(&buddy->lock)`. `git merge-
base --is-ancestor 86426a28c52d7 HEAD` succeeds. `git merge-base --is-
ancestor 620e1e2b4377 HEAD` fails. The blob of the file is
`c674ee5cfcc1d4ef9a5d2c1d6db4fc7350d6fb71`, the same blob the patch was
written against.

**Record:** [bug is present in v7.3.6] [introduced in 7.3 by
86426a28c52d7] [upstream bpf-next commit 620e1e2b4377 is not in this
tree]

**Step 6.2:** The pre-image matches the patch index exactly. irqsave
helpers and the `bpf_local_irq_save` kfunc are already in this tree. No
context drift.

**Record:** [clean apply]

**Step 6.3:** `git log --grep='Disable IRQs during allocation' --
tools/testing/selftests/bpf/libarena/` is empty. No other IRQ masking
was added around this lock.

**Record:** [not already fixed here]

## Phase 7: Subsystem

**Step 7.1:** This is BPF selftest library code under
`tools/testing/selftests/bpf/libarena/`, not code linked into vmlinux.
It is a reusable allocator (LGPL-2.1 OR BSD-2-Clause) that sched_ext BPF
programs compile in. Criticality is peripheral for the kernel image and
important for anything that runs this allocator inside the scheduler.

**Record:** [BPF selftests / libarena] [PERIPHERAL as kernel code,
IMPORTANT for schedulers that embed it]

**Step 7.2:** libarena was added in the 7.3 cycle and is still being
extended (bitmap, rbtree, spmc, ASAN). Active new code.

**Record:** [actively developed through the 7.3 cycle]

## Phase 8: Impact and risk

**Step 8.1:** Only processes that load BPF built from this allocator.
In-tree, that is the libarena selftests. The reported hang is sched_ext
schedulers that use the same source. Installing a new vmlinux does not
update an already-loaded BPF program. The fix takes effect when that
program is rebuilt from the updated source.

**Record:** [users of libarena BPF, including sched_ext schedulers built
from this tree; not every kernel user]

**Step 8.2:** Trigger is an IRQ inside `buddy_alloc`/`buddy_free` while
another CPU holds an rq lock and waits for the buddy lock. The author
reports that this happened. An unprivileged user can hit it only if they
can load such a scheduler. Loading sched_ext BPF is privileged.

**Record:** [IRQ during alloc/free concurrent with sched_ext teardown on
another CPU] [observed, timing-dependent] [not an unprivileged syscall
trigger]

**Step 8.3:** The failure is an ABBA deadlock between the buddy lock and
a runqueue lock. The scheduler cannot migrate the task that holds the
buddy lock, so the machine hangs.

**Record:** [scheduler deadlock / hang] [CRITICAL when this allocator
runs inside sched_ext; not hit by the plain libarena selftests]

**Step 8.4:** Benefit is a hang fix for schedulers built from the 7.3
libarena sources. This is the first release that contains the allocator,
so 7.3.y is the series that has the bug. Risk is low: one file, existing
helpers, same blob the patch was written against, no API or feature
change. The open NMI case and the pre-existing lock-failure leak stay as
they are.

**Record:** [high benefit for embedders of this allocator, none for the
kernel image alone] [low risk] [favorable]

## Phase 9: Synthesis

**Step 9.1:**

For: observed ABBA deadlock with sched_ext; hang involves rq locks; fix
is the standard irqsave pairing; helpers and kfunc already exist;
introducing commit is in this tree; patch applies with an identical
blob; maintainer applied it; independent of the feature patches in the
same series.

Against: code lives under selftests and is not in vmlinux; in-tree tests
do not reproduce the sched_ext IRQ scenario; NMI re-entry is still
unsafe; a pre-existing chunk leak on lock failure remains; syzbot
treated the series as having no kernel impact; no stable nomination.

Unresolved: the GitHub Actions run cited by bpf CI was not opened, so
verifier success is inferred from the maintainer applying the patch and
from a later bpf-next patch that still uses `buddy_lock(buddy, flags)`.
The out-of-tree sched_ext caller is not in this tree, so that call path
is taken from the commit message rather than from local callers.

**Step 9.2:**

1. Obviously correct and tested? **PASS** — mechanical switch to helpers
   already in this tree; maintainer applied it. No separate `Tested-by`.
2. Fixes a real bug that affects users? **PASS** — author reports the
   deadlock with sched_ext schedulers using this allocator, which 7.3
   ships.
3. Important issue? **PASS** — scheduler ABBA deadlock, a hang.
4. Small and contained? **PASS** — one file, about 44 lines of context,
   well under the 100-line rule.
5. No new features or APIs? **PASS** — same `buddy_alloc` / `buddy_free`
   interface. The `calloc` and benchmark patches are not part of this
   commit.
6. Applies to this tree? **PASS** — blob `c674ee5cfcc1d` matches the
   patch index; irqsave macros and `bpf_local_irq_save` are present.

**Step 9.3:** Not a device ID, quirk, DT, build, or documentation
exception.

**Record:** [no exception category; it qualifies as a deadlock fix]

**Step 9.4:** v7.3.6 contains the buggy buddy lock and does not contain
the fix. The change is small, uses helpers this tree already has, and
closes a scheduler hang that the author hit with sched_ext programs
built from this source. The rest of the series should not come with it.
The pre-existing leak Kumar mentioned is not caused by this patch.

**YES**

 .../selftests/bpf/libarena/src/buddy.bpf.c    | 44 +++++++++----------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/tools/testing/selftests/bpf/libarena/src/buddy.bpf.c b/tools/testing/selftests/bpf/libarena/src/buddy.bpf.c
index c674ee5cfcc1d..2490ab1396de0 100644
--- a/tools/testing/selftests/bpf/libarena/src/buddy.bpf.c
+++ b/tools/testing/selftests/bpf/libarena/src/buddy.bpf.c
@@ -5,6 +5,8 @@
 #include <libarena/asan.h>
 #include <libarena/buddy.h>
 
+#include <bpf_arena_spin_lock.h>
+
 /*
  * Buddy allocator arena-based implementation.
  *
@@ -45,15 +47,8 @@ enum {
 	BUDDY_CHUNK_PAGES	= BUDDY_CHUNK_BYTES / __PAGE_SIZE
 };
 
-static inline int buddy_lock(struct buddy __arena *buddy)
-{
-	return arena_spin_lock(&buddy->lock);
-}
-
-static inline void buddy_unlock(struct buddy __arena *buddy)
-{
-	arena_spin_unlock(&buddy->lock);
-}
+#define buddy_lock(buddy, flags) (arena_spin_lock_irqsave(&(buddy)->lock, (flags)))
+#define buddy_unlock(buddy, flags) (arena_spin_unlock_irqrestore(&(buddy)->lock, (flags)))
 
 /*
  * Reserve part of the arena address space for the allocator. We use
@@ -385,6 +380,7 @@ static struct buddy_chunk __arena *buddy_chunk_get(struct buddy __arena *buddy)
 {
 	u64 order, ord, min_order, max_order;
 	struct buddy_chunk __arena  *chunk;
+	unsigned long flags;
 	size_t left;
 	int power2;
 	u64 vaddr;
@@ -416,7 +412,7 @@ static struct buddy_chunk __arena *buddy_chunk_get(struct buddy __arena *buddy)
 		return NULL;
 	}
 
-	if (buddy_lock(buddy)) {
+	if (buddy_lock(buddy, flags)) {
 		/*
 		 * We cannot reclaim the vaddr space, but that is ok - this
 		 * operation should always succeed. The error path is to catch
@@ -520,7 +516,7 @@ static struct buddy_chunk __arena *buddy_chunk_get(struct buddy __arena *buddy)
 			arena_stderr(
 				"chunk has size of 0x%lx bytes (left %lx bytes)\n",
 				sizeof(*chunk), left);
-			buddy_unlock(buddy);
+			buddy_unlock(buddy, flags);
 
 			return NULL;
 		}
@@ -531,7 +527,7 @@ static struct buddy_chunk __arena *buddy_chunk_get(struct buddy __arena *buddy)
 		order = (power2 >= BUDDY_MIN_ALLOC_SHIFT) ? power2 - BUDDY_MIN_ALLOC_SHIFT : 0;
 
 		if (idx_set_allocated(chunk, idx, true)) {
-			buddy_unlock(buddy);
+			buddy_unlock(buddy, flags);
 			return NULL;
 		}
 
@@ -547,7 +543,7 @@ static struct buddy_chunk __arena *buddy_chunk_get(struct buddy __arena *buddy)
 		 */
 		min_order = left ? order + 1 : order;
 		if (add_leftovers_to_freelist(chunk, idx, min_order, max_order)) {
-			buddy_unlock(buddy);
+			buddy_unlock(buddy, flags);
 			return NULL;
 		}
 
@@ -556,7 +552,7 @@ static struct buddy_chunk __arena *buddy_chunk_get(struct buddy __arena *buddy)
 		max_order = order;
 	}
 
-	buddy_unlock(buddy);
+	buddy_unlock(buddy, flags);
 
 	return chunk;
 }
@@ -564,6 +560,7 @@ static struct buddy_chunk __arena *buddy_chunk_get(struct buddy __arena *buddy)
 __weak int buddy_init(struct buddy __arena *buddy)
 {
 	struct buddy_chunk __arena *chunk;
+	unsigned long flags;
 	int ret;
 
 	if (!asan_ready())
@@ -579,7 +576,7 @@ __weak int buddy_init(struct buddy __arena *buddy)
 
 	chunk = buddy_chunk_get(buddy);
 
-	if (buddy_lock(buddy)) {
+	if (buddy_lock(buddy, flags)) {
 		bpf_arena_free_pages(&arena, chunk, BUDDY_CHUNK_PAGES);
 		return -EINVAL;
 	}
@@ -591,7 +588,7 @@ __weak int buddy_init(struct buddy __arena *buddy)
 	/* Put the chunk at the beginning of the list. */
 	buddy->first_chunk = chunk;
 
-	buddy_unlock(buddy);
+	buddy_unlock(buddy, flags);
 
 	return chunk ? 0 : -ENOMEM;
 }
@@ -730,9 +727,10 @@ static u64 buddy_alloc_from_existing_chunks(struct buddy __arena *buddy, int ord
  */
 static u64 buddy_alloc_from_new_chunk(struct buddy __arena *buddy, struct buddy_chunk __arena *chunk, int order)
 {
+	unsigned long flags;
 	u64 address;
 
-	if (buddy_lock(buddy))
+	if (buddy_lock(buddy, flags))
 		return (u64)NULL;
 
 
@@ -745,7 +743,7 @@ static u64 buddy_alloc_from_new_chunk(struct buddy __arena *buddy, struct buddy_
 
 	address = buddy_chunk_alloc(buddy->first_chunk, order);
 
-	buddy_unlock(buddy);
+	buddy_unlock(buddy, flags);
 
 	return (u64)address;
 }
@@ -754,6 +752,7 @@ void __arena *buddy_alloc(struct buddy __arena *buddy, size_t size)
 {
 	void __arena *address = NULL;
 	struct buddy_chunk __arena *chunk;
+	unsigned long flags;
 	int order;
 
 	if (!buddy)
@@ -765,11 +764,11 @@ void __arena *buddy_alloc(struct buddy __arena *buddy, size_t size)
 		return NULL;
 	}
 
-	if (buddy_lock(buddy))
+	if (buddy_lock(buddy, flags))
 		return NULL;
 
 	address = (u8 __arena *)buddy_alloc_from_existing_chunks(buddy, order);
-	buddy_unlock(buddy);
+	buddy_unlock(buddy, flags);
 	if (address)
 		goto done;
 
@@ -880,6 +879,7 @@ static __always_inline int buddy_free_unlocked(struct buddy __arena *buddy, u64
 
 __weak int buddy_free(struct buddy __arena *buddy, void __arena *addr)
 {
+	unsigned long flags;
 	int ret;
 
 	if (!buddy)
@@ -889,13 +889,13 @@ __weak int buddy_free(struct buddy __arena *buddy, void __arena *addr)
 	if (!addr)
 		return 0;
 
-	ret = buddy_lock(buddy);
+	ret = buddy_lock(buddy, flags);
 	if (ret)
 		return ret;
 
 	ret = buddy_free_unlocked(buddy, (u64)addr);
 
-	buddy_unlock(buddy);
+	buddy_unlock(buddy, flags);
 
 	return ret;
 }
-- 
2.53.0

