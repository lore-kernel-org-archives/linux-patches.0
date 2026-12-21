Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874592;
	b=tYEksW3mlqtmsu+2vbxr1kr+Bv/qiJL5Ygf91sezy7bIp4YLEe7K2p2eb+tJhb0S806t
	 LXvLcAWe+FXV32wkEfyNz2wUigwCKJA+vnR3MwWljAEMXYADQDlrucCBbVC67VnL4duZB
	 STr5mu+N9AhsvZ+O+NA+CAsl3Tz2sLfCMBKlarpuDxsUodu6K4jFH5+nHaBuvwidwXsC0
	 RLTSEN3G2bQrxxIW+t63VOYGZJLVCz3Vve392iRnFafMkBY7QKf23CkH8x9kzt6w4cAGK
	 XX0tvUbLRypKF6KWq1mnfHDgfiTPeYmi3OLOT5Winz4OgRUeL9qYiUuHvyCU9Kn4utw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=V1/IlntviSGV7e439N8lnyU2EKbraWn8LAGV+Ab/kcA=;
	b=L7BieDrtcdKqyYQ0qg677V4wfNccJp2AZu2wTrpd0MMqtIHnfRWFbVZPF/+DAl0sJ//P
	 /pSXNNGw1cMrYBRty4dFWyY/KQxTDpxEKKzQpA4GZ+K2RZW2zIQ9dc7RMTq21Z0PbkzGT
	 v15CnFKRLQmH9DuKrV9Y22lLyNKJJqQxbbitNF6GGJdcpYNlP1mNRXFTjyJTc+BmIIym3
	 Qc4z6URFWjYYaDRgZrHkk+WScL3m+mUM5xVnQaj2kRNIq5lfHshFtmcjCNqChTr//YVtn
	 umGk+mhkbkkjTRrjn52zEcWT9c0RElgo3rlieNwEB/JxpoVQ0yZJxVoSOpY59Jo5enw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSQpFlWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C1B608061F;
	Mon, 21 Dec 2026 17:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSQpFlWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2673A1F000D9;
	Mon, 21 Dec 2026 17:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874592;
	bh=V1/IlntviSGV7e439N8lnyU2EKbraWn8LAGV+Ab/kcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nSQpFlWZrTFwv+s7ezfX7zRrf1COLHHlQTPify13rf7REeKgL68YVJwhTFRn/ejPg
	 Z8wDwydIjlUu/ztxcNj/5Q1JV6byu9PYpHxcWyd8oMJLWaHV/Y0LteG3webeoDfb4I
	 G0K8GJXQyFoSyyKlwdt8Uom70Jna0aknTbOH2ZNAqVg+cR2e/BDVKh2Wh5DvXby6++
	 mlEbmeItjR2u2UjFN1VSnq0wXz6vxvpC4tDytS3ywYVw0Qg6BTp5vuE+584VXnFSI0
	 duPAoR3/5/V5yvpsZ4FXTFmchH5XETNrozcfZHCFusVAiPEFToaKAUueRrGe87tC6N
	 wS+eOFTqPKedw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Mani Tofigh <mt4022@columbia.edu>,
	Oleg Nesterov <oleg@redhat.com>,
	Jens Axboe <axboe@kernel.dk>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] sched/wait: add WQ_FLAG_POLL_EXCLUSIVE for user space waiters
Date: Mon, 21 Dec 2026 12:01:08 -0500
Message-ID: <20261221171316.1184659-753-sashal@kernel.org>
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

From: Linus Torvalds <torvalds@linux-foundation.org>

[ Upstream commit 0694c8f58a541d56e3c71a9cacd24155f9463702 ]

An exclusive waiter whose wake function returns a positive return value
to indicate that it has successfully been woken up stops the wakeup
walk, on the understanding that it will handle the event.

However, user space consumers - like eventpoll or io_uring - want to be
woken up, and want to avoid the thundering herd issue.  So they used an
exclusive wait - but without any actual guarantee that they will then
meaningfully handle the event.

So the wakeup could be lost, and real waiters would be left pending.

Add a separate flag for these kind of "exclusive poll" cases, which is
effectively what these user space waiters are.  Only the first such
entry that accepts a wakeup is woken, as now, but they don't count
against nr_exclusive and it doesn't stop the walk.

Wake-all (nr_exclusive == 0, including POLLFREE) still calls every entry.

Reported-by: Mani Tofigh <mt4022@columbia.edu>
Reviewed-by: Oleg Nesterov <oleg@redhat.com>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit belongs in the 7.3.6 tree. It is the wakeup-walk half of a
real lost-wakeup hang: an `EPOLLEXCLUSIVE` watcher consumes the only
exclusive slot and leaves a later `eventfd`/`timerfd` reader asleep
while the file is readable.

The checkout is Linux 7.3.6 (`Makefile` `VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`; `git describe` is `v7.3.6-9106-gd1461b6bd0c5b`). Upstream
`0694c8f58a541d` is not an ancestor of `v7.3.6`. The same bug is in this
tree.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [sched/wait] [add] a `WQ_FLAG_POLL_EXCLUSIVE`
class so userspace poll waiters can be wake-one without consuming a real
exclusive wakeup.

**Step 1.2.** Record: Reported-by: Mani Tofigh. Reviewed-by: Oleg
Nesterov. Cc: Jens Axboe, Ingo Molnar, Peter Zijlstra, Juri Lelli,
Vincent Guittot. Signed-off-by: Linus Torvalds. No `Fixes:` tag. The
submission (not the committed text) is `[PATCH 2/7]` and was sent to
`stable@vger.kernel.org`.

**Step 1.3.** Record: An exclusive waiter that returns `>0` stops the
walk, on the promise that it handles the event. `EPOLLEXCLUSIVE` and
io_uring poll make that promise and then do not consume the event, so
the wakeup is dropped and real waiters stay pending. Wake-all
(`nr_exclusive == 0`, including `POLLFREE`) must still call every entry.
Symptom: tasks left asleep with the event still pending.

**Step 1.4.** Record: This is a bug fix, not a disguised cleanup. The
new flag is the mechanism that stops poll waiters from ending the walk.

## Phase 2: Diff analysis

**Step 2.1.** Record: `include/linux/wait.h` (+1), `kernel/sched/wait.c`
(+13/−1). Functions: flag definition and `__wake_up_common()`. Single-
file-pair surgical change.

**Step 2.2.** Record:
- New flag `WQ_FLAG_POLL_EXCLUSIVE` (`0x20`).
- Before calling a waiter, skip further `WQ_FLAG_POLL_EXCLUSIVE` entries
  after one has already accepted a non-wake-all wakeup.
- A positive return from a poll-exclusive waiter sets `poll_woken` only
  when `nr_exclusive > 0`. It does not decrement `nr_exclusive` and does
  not `break`.
- A positive return from a normal exclusive waiter still decrements
  `nr_exclusive` and stops at zero.
- `ret < 0` still breaks. `ret == 0` still continues. Wake-all never
  sets `poll_woken`.

**Step 2.3.** Record: Logic/correctness fix in the core wakeup walk.
Lost wakeups happen because a poll waiter is queued `WQ_FLAG_EXCLUSIVE`
and its callback returns 1. The new flag keeps “wake only one poller”
without treating that poller as the consumer of the event.

**Step 2.4.** Record: The change is obviously equivalent for every
waiter that does not set the new bit. `0x20` is free in 7.3.6. Oleg’s
`wake_up_all()` objection was withdrawn; `nr_exclusive` is a signed
`int`, and `0` (then negative) already means wake-all. Regression risk
for current callers is low. The user-visible effect starts only when
epoll or io_uring sets the flag.

## Phase 3: Git history

**Step 3.1.** Record: `EPOLLEXCLUSIVE` has queued with
`add_wait_queue_exclusive()` since `df0108c5da561` (2016-01-20), which
is an ancestor of `v7.3.6`. In 7.3.6, `fs/eventpoll.c` still does that.
`eventfd_read()` / `timerfd` sleep through
`wait_event_interruptible_locked_irq()` → `do_wait_intr_irq()`, which
queues at the tail with `__add_wait_queue_entry_tail()` and does not set
`WQ_FLAG_EXCLUSIVE`. `eventfd_write()` wakes with
`wake_up_locked_poll()` → `__wake_up_locked_key(..., nr_exclusive=1)`.

**Step 3.2.** Record: No `Fixes:` tag. The behavior is the original
exclusive-poll contract, not a recent regression.

**Step 3.3.** Record: On the lore series this is patch 2/7. Patch 1
(sctp) is a separate bug. Patches 3 and 4 switch epoll and io_uring onto
the new flag. Patches 5–7 reorder the queue and delete helpers; they are
not required for this walk change. Upstream bookmark cleanup
`964d54793da7` (2026-11-26) is not in `v7.3.6` and is not a functional
dependency: the 7.3.6 loop is the leftover bookmark iteration, and this
diff still applies onto it.

**Step 3.4.** Record: Author is Linus. Reviewer is Oleg Nesterov, the
wait-queue maintainer. Related commits in the same series, authored the
same minute.

**Step 3.5.** Record: No missing prerequisite in 7.3.6. Applies
standalone. It does not fix the hang until a caller sets the flag. In
this tree the epoll caller is the separate commit `4de5e46088993`; the
io_uring caller is not in this branch. `git log v7.3.6..HEAD -S
WQ_FLAG_POLL_EXCLUSIVE` shows only those two commits.

## Phase 4: Mailing list

**Step 4.1.** Record: https://patch.msgid.link/CAHk-
=wjbK0xyhwvWP1uNiYR6i-X9MpCn8bnm_akxq0MsrYOL+w@mail.gmail.com — `[PATCH
2/7]`. Mani’s report, which Linus answered by writing this series: a
task blocked in `read()` on an eventfd or timerfd can sleep forever
while the file is readable if an `epoll(EPOLLEXCLUSIVE)` watcher was
added first. Linus ran the series on his own kernel. Oleg first thought
`poll_woken = nr_exclusive > 0` broke `wake_up_all()`, then retracted
that and gave `Reviewed-by:`. No NAK on the landed logic.

**Step 4.2.** Record: To Oleg Nesterov. Cc: the reporter, Jens Axboe,
Peter Zijlstra, Ingo Molnar, Christian Brauner, linux-fsdevel, linux-
kernel, and `stable@vger.kernel.org`.

**Step 4.3.** Record: One reporter, with a concrete hang
(eventfd/timerfd readable, reader never woken). Linus treated epoll and
io_uring as the same bug and said he would rather backport this series
than add more wait-queue ordering complexity.

**Step 4.4.** Record: 2/7 is the mechanism. 3/7 and 4/7 are the call
sites. 5/7–7/7 are queue-order cleanups and are not needed for this
patch to be correct. The committed diff matches the reviewed patch.

**Step 4.5.** Record: The patch was mailed to `stable@vger.kernel.org`.
No later objection on that list in the saved thread.

## Phase 5: Code paths

**Step 5.1.** Record: `__wake_up_common()`.

**Step 5.2.** Record: Callers in this tree are `__wake_up_common_lock()`
(normal `__wake_up`), `__wake_up_locked()`, `__wake_up_locked_key()`
(`nr_exclusive=1`, used by `wake_up_locked_poll()`), and
`__wake_up_locked_sync_key()` (`nr_exclusive=1`). That is every wait-
queue wakeup. The new branch runs only for the new flag.

**Step 5.3.** Record: The loop calls each entry’s `func` and, for
ordinary exclusive waiters, stops after `nr_exclusive` successes.
`__wake_up_pollfree()` passes `nr_exclusive=0`, so `POLLFREE` still
invokes every entry.

**Step 5.4.** Record: Reachable from unprivileged `read`/`write` on
eventfd and timerfd, and from `epoll_wait` on any file those wait on.
Not a theoretical path.

**Step 5.5.** Record: `io_uring/poll.c` still uses
`add_wait_queue_exclusive()` when `EPOLLEXCLUSIVE` is set, and
`io_poll_wake()` returns 1. Same class of bug; the io_uring conversion
is a different commit and is not in this branch.

## Phase 6: This tree

**Step 6.1.** Record: The buggy code is in `v7.3.6`.
`ep_ptable_queue_proc()` uses `add_wait_queue_exclusive()` for
`EPOLLEXCLUSIVE`. `ep_poll_callback()` returns 1 for a matched exclusive
event. `do_wait_intr_irq()` queues the eventfd/timerfd reader at the
tail. `WQ_FLAG_POLL_EXCLUSIVE` does not exist in `v7.3.6`. The bug dates
from 2016 and is still present here.

**Step 6.2.** Record: Clean apply. `git apply --check` of
`367ca6b6606c5` onto the `v7.3.6` copies of `include/linux/wait.h` and
`kernel/sched/wait.c` succeeded. The bookmark-style
`list_for_each_entry_safe_from()` loop stays, and the new tests sit
inside it. No bookmarks are inserted anymore; the leftover walk is just
iteration.

**Step 6.3.** Record: No earlier fix for this lost wakeup in `v7.3.6`.
The epoll switch is a later candidate, not something already in the
release.

## Phase 7: Subsystem

**Step 7.1.** Record: `kernel/sched/wait.c` is core wait-queue code.
Criticality: CORE. The hang shows up through eventfd, timerfd, epoll,
and pipes/sockets that share a wait queue with an exclusive poller.

**Step 7.2.** Record: Mature code. The exclusive-poll contract has been
stable since 2016; recent commits on this branch are unrelated cleanups
(bookmark leftover, `WF_SYNC` comments, hrtimer accessor).

## Phase 8: Impact and risk

**Step 8.1.** Record: Anyone who combines `EPOLLEXCLUSIVE` with a
blocking reader on the same wait queue. eventfd and timerfd are the
reported cases. Common in networked servers. Not universal, but not an
obscure driver.

**Step 8.2.** Record: Trigger is deterministic ordering, not a rare
race: exclusive poller queued ahead of the reader, then a wake-one
(`nr_exclusive=1`). An unprivileged process can do it with eventfd and
epoll.

**Step 8.3.** Record: The reader sleeps forever while the counter or
ticks are already non-zero. Failure mode: hung task / lost wakeup.
Severity: HIGH.

**Step 8.4.** Record: Benefit is high once epoll (and io_uring) use the
flag: the reader is woken and only one poller is. Risk of this commit
alone is very low: about 14 lines, no behavior change until the flag is
set, and existing exclusive/`ret < 0` behavior is preserved. It is the
piece those call-site fixes need.

## Phase 9: Synthesis

**Step 9.1.** For: user-reported permanent sleep; mechanism checked in
7.3.6 eventfd, timerfd, epoll, and `__wake_up_common`; small and
reviewed by Oleg; Linus asked for stable; applies cleanly; `POLLFREE`
stays wake-all; bit `0x20` is free. Against: by itself it does not wake
anyone, because nothing in 7.3.6 sets the flag yet; the epoll and
io_uring switches are separate commits, and the io_uring one is not on
this branch; it was sent as 2/7 next to queue-order cleanups that should
not be pulled in with it. Unresolved: none that change the verdict.
Whether the io_uring patch is also selected is a separate decision.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. Oleg reviewed the final logic;
   Linus ran the series; the non-flag path matches the old walk.
2. Fixes a real bug that affects users? PASS. It is the fix for the
   reported hang. The call sites are separate commits and cannot work
   without this flag.
3. Important issue? PASS. Hung reader with the event already pending.
   HIGH.
4. Small and contained? PASS. Two files, +14/−1.
5. No new features or APIs? PASS. Internal wait-queue flag, not a
   userspace API.
6. Can apply to this tree? PASS. Applied cleanly onto the `v7.3.6`
   files.

**Step 9.3.** Record: Not a device-id, quirk, devicetree, build, or
documentation exception. It qualifies as a normal bugfix.

**Step 9.4.** Backport it. The 7.3.6 wait queue still lets an
`EPOLLEXCLUSIVE` entry return 1 and stop a wake-one walk, so an eventfd
or timerfd reader queued behind it never runs. This patch teaches
`__wake_up_common()` to wake only one such poller and keep walking. It
is safe before the epoll and io_uring patches set the flag, and those
patches are wrong without it. The later “always queue at the tail”
cleanups are not required.

Verification:
- [Phase 1] Commit `367ca6b6606c5` / upstream `0694c8f58a541d`; tags
  match the message above; submission subject is `[PATCH 2/7]` and the
  mbox `Cc:` includes `stable@vger.kernel.org`.
- [Phase 2] Diff is +1 flag in `include/linux/wait.h` and the
  `poll_woken` walk in `__wake_up_common()`. `v7.3.6` flags stop at
  `WQ_FLAG_PRIORITY 0x10`.
- [Phase 3] `git merge-base --is-ancestor df0108c5da561 v7.3.6`
  succeeded. `964d54793da7` (bookmark cleanup) is not an ancestor.
  `v7.3.6` `ep_ptable_queue_proc()` calls `add_wait_queue_exclusive()`.
- [Phase 3] `eventfd_read()` and `timerfd` use
  `wait_event_interruptible_locked_irq()`; `do_wait_intr_irq()` uses
  `__add_wait_queue_entry_tail()`. `eventfd_write()` uses
  `wake_up_locked_poll()` → `__wake_up_locked_key()` with
  `nr_exclusive=1`.
- [Phase 4] `b4 dig -c 0694c8f58a541d56e3c71a9cacd24155f9463702` found
  the thread; Oleg’s `wake_up_all` concern and later `Reviewed-by:` are
  in `/tmp/poll-excl.mbox`. Linus quoted the eventfd/timerfd hang.
- [Phase 5] `__wake_up_common()` callers are the four sites in
  `kernel/sched/wait.c`. `__wake_up_pollfree()` passes `nr_exclusive=0`
  in `v7.3.6` and in the current file. `io_uring/poll.c` still calls
  `add_wait_queue_exclusive()` and `io_poll_wake()` returns 1.
- [Phase 6] `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
  Upstream and the local commit are not ancestors of `v7.3.6`. `git
  apply --check` of this commit onto the `v7.3.6` wait files succeeded;
  the resulting loop keeps `list_for_each_entry_safe_from()` and adds
  `poll_woken`.
- [Phase 6] `git log v7.3.6..HEAD -S WQ_FLAG_POLL_EXCLUSIVE` lists only
  this commit and `4de5e46088993` (eventpoll).
- [Phase 8] Failure mode verified from the 7.3.6 queue order and wake-
  one path: exclusive poller first, reader at the tail, walk stops,
  reader stays asleep. Severity HIGH.
- UNVERIFIED: No later mainline follow-up that rewrites `poll_woken` was
  searched outside this branch and the lore thread. The landed patch
  matches the acked version.

**YES**

 include/linux/wait.h |  1 +
 kernel/sched/wait.c  | 14 +++++++++++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/include/linux/wait.h b/include/linux/wait.h
index 7e215330199cf..b5920435f166a 100644
--- a/include/linux/wait.h
+++ b/include/linux/wait.h
@@ -21,6 +21,7 @@ int default_wake_function(struct wait_queue_entry *wq_entry, unsigned mode, int
 #define WQ_FLAG_CUSTOM		0x04
 #define WQ_FLAG_DONE		0x08
 #define WQ_FLAG_PRIORITY	0x10
+#define WQ_FLAG_POLL_EXCLUSIVE	0x20
 
 /*
  * A single wait-queue entry structure:
diff --git a/kernel/sched/wait.c b/kernel/sched/wait.c
index 477e4bf9c01e1..cb9de053fdb1b 100644
--- a/kernel/sched/wait.c
+++ b/kernel/sched/wait.c
@@ -86,6 +86,11 @@ EXPORT_SYMBOL(remove_wait_queue);
  * may be at the head of the list, and can consume the event without any other
  * tasks being woken if it's also an exclusive task.
  *
+ * An exclusive waiter that returns >0 promises to handle the event. Pollers
+ * (EPOLLEXCLUSIVE) can't promise that, since userspace may never consume it.
+ * They use WQ_FLAG_POLL_EXCLUSIVE instead: only one of them is woken, but they
+ * never count against nr_exclusive or stop the walk.
+ *
  * There are circumstances in which we can try to wake a task which has already
  * started to run but is not in state TASK_RUNNING. try_to_wake_up() returns
  * zero in this (rare) case, and we handle it by continuing to scan the queue.
@@ -94,6 +99,7 @@ static int __wake_up_common(struct wait_queue_head *wq_head, unsigned int mode,
 			int nr_exclusive, int wake_flags, void *key)
 {
 	wait_queue_entry_t *curr, *next;
+	bool poll_woken = false;
 
 	lockdep_assert_held(&wq_head->lock);
 
@@ -106,10 +112,16 @@ static int __wake_up_common(struct wait_queue_head *wq_head, unsigned int mode,
 		unsigned flags = curr->flags;
 		int ret;
 
+		if ((flags & WQ_FLAG_POLL_EXCLUSIVE) && poll_woken)
+			continue;
 		ret = curr->func(curr, mode, wake_flags, key);
 		if (ret < 0)
 			break;
-		if (ret && (flags & WQ_FLAG_EXCLUSIVE) && !--nr_exclusive)
+		if (!ret)
+			continue;
+		if (flags & WQ_FLAG_POLL_EXCLUSIVE)
+			poll_woken = nr_exclusive > 0;
+		else if ((flags & WQ_FLAG_EXCLUSIVE) && !--nr_exclusive)
 			break;
 	}
 
-- 
2.53.0

