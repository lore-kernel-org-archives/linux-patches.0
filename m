Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874389;
	b=1T9YLEHARpT0I9jE9XyinNJ6OQnhkR5Y8qxmYR1/GLdCyNXXldjJpIqwi36XAblkG+gs
	 Si2Lzwfd60pI+/UfvKWryN2isA/mviaTvg9FnRERL7BliKJ4r4zhpIJ23eaEpf6ovetvg
	 RGk2PIvCKEvRgvvO+dxi7POavuWHJp2wGuY3HyNv8tmvmlLbeO7LX+TocTiBtEBibQ/S0
	 lnnmEaTaIv8KAiEVD0EAcA+a8ZeBuUxQJYjv/K1wqMsP8BMH8O9roYNRKWvxhhSANAFBc
	 zFfUr6RZjSfZHN8kybZV1CgEY6J8lTgB3UKl90KESHYn/nr6tRz/AFErb9puXaPQnXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=LOVB75rM+SI2EYCUW/Vt/5sQfTFYY+lHj6gg7+Vqfcw=;
	b=VDPsSQBjI/bL06ezxRA939k/hJivcwSo9JnXg/pQkcoDOXTJu39Epe0dWRBZAVEwS9kk
	 gyBWFyOncQx071L+u2Tb7viYpcwPMvRM4fa6Akxtq7VcRUBUK9kiCrCWnYInKFkinvSMK
	 bcWKTF2J0dOKqUU2z+9kPsLJ+uAOQqYL4xQNl9N3I4I8ucgv0k5oUhH8Cf6dv+89/8w41
	 db+4QC6TpIRO3m/MQtsjv0/Tfk7j7/becJqRYrNmkKYJeeqR1ElaLMbulo2rEPWOb1rTW
	 SZVVIQodBmpZbO8rghMn2HJij2q6CER/bBksGW/wnAnHq+ZfqvSoo8hGUUZfPss9Zpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUPTSrWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DA1607B8F7;
	Mon, 21 Dec 2026 17:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUPTSrWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C43F1F000DB;
	Mon, 21 Dec 2026 17:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874388;
	bh=LOVB75rM+SI2EYCUW/Vt/5sQfTFYY+lHj6gg7+Vqfcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oUPTSrWinxpyp6SpPmpw20E8alsUgy/2OHkLzKQ1xkQaU1P7dCP9ws47hxI0RhCZZ
	 I5k91vZN0NpJqkvzOueUx1V6FjqdaxrPE4W6fu2HdXfhJfiElFb5M05WandlQqyhHN
	 U6tWtEQNDpR8pl184Ag6pfY5n105jTtocroLDxHkM4JND6Pu3tMSmv/HHiCx5S4TZ8
	 3zfHW/yIRq6NLLXZPXfQaFaklWIy+6trUyNk5Do7sai6NxTwKd67wpcGiWRjOj66Qc
	 PYXrOmTgxXP1P7WF72DQkrNvnPHUSawQRVS4CDvqXhcWFHOED1kB5Ebt1ANHuOi+OC
	 Xm8Txw0G/j7hg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Mani Tofigh <mt4022@columbia.edu>,
	Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Sasha Levin <sashal@kernel.org>,
	viro@zeniv.linux.org.uk,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] eventpoll: don't claim real exclusivity for EPOLLEXCLUSIVE
Date: Mon, 21 Dec 2026 11:59:10 -0500
Message-ID: <20261221171316.1184659-635-sashal@kernel.org>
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

[ Upstream commit ad692c9e3ea3a72659ae8e695bfb52cc104c5631 ]

An EPOLLEXCLUSIVE entry that wakes an epoll_wait()er returns 1, and
because it was queued as an exclusive waiter that stops the wakeup walk.

But nothing makes the epoll user consume the event: it may be killed,
time out, pick another ready fd, or just not read.  Anything queued
behind the entry - a blocked pipe reader, an accept()er, a recv()er -
then sleeps with the event pending.

Queue it with WQ_FLAG_POLL_EXCLUSIVE instead: still only one epoll
instance is woken per wakeup, but real waiters are not skipped.

Reported-by: Mani Tofigh <mt4022@columbia.edu>
Reviewed-by: Oleg Nesterov <oleg@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a lost-wakeup fix for `EPOLLEXCLUSIVE` on the 7.3.6 tree. It
belongs in this tree: the bug is present in v7.3.6, and the wait-queue
flag it uses is already in this checkout.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [fs/eventpoll] [don't claim] EPOLLEXCLUSIVE must
not take a real exclusive wakeup slot.

**Step 1.2:** Record: Reported-by: Mani Tofigh <mt4022@columbia.edu>.
Reviewed-by: Oleg Nesterov <oleg@redhat.com>. Cc: Christian Brauner,
Ingo Molnar, Peter Zijlstra, Juri Lelli, Vincent Guittot. Signed-off-by:
Linus Torvalds. No Fixes: tag (expected for this review). The original
posting also Cc'd stable@vger.kernel.org and was sent as patch 3/7.

**Step 1.3:** Record: An `EPOLLEXCLUSIVE` wait entry returns 1 from its
wake function and, queued with `WQ_FLAG_EXCLUSIVE`, stops the exclusive
wakeup walk. Userspace is not required to consume the event (kill,
timeout, another ready fd, or no read). A later exclusive waiter — pipe
reader, `accept()`, `recv()` — then sleeps with the event still pending.
The fix queues the epoll entry with `WQ_FLAG_POLL_EXCLUSIVE` so only one
epoll instance is woken, without skipping real waiters. No kernel
version range is stated.

**Step 1.4:** Record: Not a disguised cleanup. The subject and body
describe a lost wakeup.

## Phase 2: Diff analysis

**Step 2.1:** Record: `fs/eventpoll.c`, +2/−3, function
`ep_ptable_queue_proc` only. Single-file surgical change.

**Step 2.2:** Record: Before, `EPOLLEXCLUSIVE` called
`add_wait_queue_exclusive()` (sets `WQ_FLAG_EXCLUSIVE`, tail insert);
otherwise `add_wait_queue()`. After, the exclusive case only sets
`WQ_FLAG_POLL_EXCLUSIVE`, and both cases call `add_wait_queue()`.
`add_wait_queue()` clears `WQ_FLAG_EXCLUSIVE` and does not clear
`WQ_FLAG_POLL_EXCLUSIVE`. This is the `EPOLL_CTL_ADD` registration path,
not an error path.

**Step 2.3:** Record: Logic / lost-wakeup fix. `ep_poll_callback()`
returns 1 for a matching `EPOLLEXCLUSIVE` event while `ep->wq` is
active. `__wake_up_common()` treats a positive return from a
`WQ_FLAG_EXCLUSIVE` entry as “this waiter consumed the event” and stops
after `nr_exclusive` such successes. Normal `wake_up()` /
`__wake_up_sync_key()` use `nr_exclusive == 1`. The epoll entry was
consuming that slot without consuming the data. `WQ_FLAG_POLL_EXCLUSIVE`
still wakes only the first accepting poll waiter (`poll_woken`) but does
not decrement `nr_exclusive` and does not stop the walk, so one real
exclusive waiter still runs. `nr_exclusive == 0` (wake-all, including
`POLLFREE`) still calls every entry.

**Step 2.4:** Record: The change matches the wake-walk added for this
flag. It keeps one-epoll wakeup and stops epoll from eating the real
slot. Regression risk is low: extra wakeups are the blocked consumer
that was previously skipped. No API, lock, or data-structure change.
Author said he did not runtime-test the epoll path; Oleg reviewed this
exact diff.

## Phase 3: Git history

**Step 3.1:** Record: Buggy `add_wait_queue_exclusive()` path is in
v7.3.6 at `fs/eventpoll.c`. `EPOLLEXCLUSIVE` was added by
`df0108c5da561` (2016-01-20), which is an ancestor of v7.3.6.
`ep_poll_callback()` in v7.3.6 already returns `ewake = 1` for a
matching exclusive event.

**Step 3.2:** Record: No Fixes: tag. Not applicable.

**Step 3.3:** Record: This is patch 3/7. The required predecessor is
`367ca6b6606c5` (“sched/wait: add WQ_FLAG_POLL_EXCLUSIVE for user space
waiters”, upstream `0694c8f58a54`), which is the parent of this change
in this checkout. It defines `WQ_FLAG_POLL_EXCLUSIVE` (0x20) and teaches
`__wake_up_common()`. Later series patches (io_uring conversion, always-
queue-at-tail, helper removal) are not in this checkout and are not
required for this hunk. No follow-up commit after this one touches
`fs/eventpoll.c` or `kernel/sched/wait.c` on this branch.

**Step 3.4:** Record: Author is Linus Torvalds. Reviewer Oleg Nesterov
is the wait-queue reviewer on the thread. Same reporter and reviewer on
the flag commit.

**Step 3.5:** Record: Standalone against vanilla v7.3.6 it does not
build: v7.3.6 `include/linux/wait.h` has no `WQ_FLAG_POLL_EXCLUSIVE`. In
this checkout the flag and the wake-walk are present via the parent
commit, and `add_wait_queue()` preserves that flag. The eventpoll
context in v7.3.6 matches the diff, so the hunk itself applies once the
flag exists.

## Phase 4: Mailing list

**Step 4.1:** Record: https://lore.kernel.org/all/CAHk-=wgFnKO_O0fR_-
O+i5yUGaDcz8_HwpM5QiLM4jPFYZb41Q@mail.gmail.com/ — `[PATCH 3/7]`,
2026-11-24, in Linus’s wait-queue series. Cover note: https://lore.kerne
l.org/all/CAHk-
=wgYc9vFEmyV0Ch_e49j6GOhUCMQMnMV4f1FLLvumZOmRw@mail.gmail.com/. Linus
called the epoll and io_uring changes real bugfixes and said he would
rather backport the series than leave the lost wakeups. He wrote that he
had not tested the epoll or io_uring sides. Oleg’s reply
(https://lore.kernel.org/all/awbMwBDP9TsJBmzV@redhat.com/) noted gmail
line-wrap made `git am` fail, and gave `Reviewed-by:` on this diff. No
NAK. The committed diff matches the reviewed one. stable@vger.kernel.org
was on the Cc list.

**Step 4.2:** Record: To Oleg Nesterov. Cc included Jens Axboe, Peter
Zijlstra, Ingo Molnar, Christian Brauner, linux-fsdevel, linux-kernel,
and stable@vger.kernel.org.

**Step 4.3:** Record: Reported by Mani Tofigh. The failure mode in the
message is a blocked pipe reader, `accept()`, or `recv()` left asleep.
Those are exclusive waiters in this tree:
`wait_event_interruptible_exclusive()` in `fs/pipe.c`,
`prepare_to_wait_exclusive()` in `inet_csk_wait_for_connect()`, and
`prepare_to_wait_exclusive()` in `__skb_wait_for_more_packets()`.

**Step 4.4:** Record: Series order is sctp write-space wakeup, add
`WQ_FLAG_POLL_EXCLUSIVE`, this eventpoll patch, the same change for
io_uring, then tail-queue cleanups. Only the flag commit is a
prerequisite. io_uring in this tree still calls
`add_wait_queue_exclusive()`; that sibling bug is unchanged by this
patch.

**Step 4.5:** Record: Linus’s cover letter argues for backporting the
series. No later stable rejection was found.

## Phase 5: Code paths

**Step 5.1:** Record: `ep_ptable_queue_proc` modified. Behavior depends
on `ep_poll_callback` and `__wake_up_common`.

**Step 5.2:** Record: `ep_ptable_queue_proc` is installed from
`ep_insert()` via `init_poll_funcptr()` and reached from
`epoll_ctl(EPOLL_CTL_ADD)` when `EPOLLEXCLUSIVE` is set. `EPOLL_CTL_MOD`
of that flag is rejected. Wakeups come from the target file (`wake_up` /
`wake_up_interruptible_sync_poll`, both `nr_exclusive == 1`).

**Step 5.3:** Record: Allocates a poll-wait entry, sets
`ep_poll_callback`, and queues it. The callback returns 1 only when the
epoll wait queue is active and the event matches, which is what used to
stop the exclusive walk.

**Step 5.4:** Record: Reachable from userspace `epoll_ctl` plus any
exclusive blocking reader on the same file (pipes, accept, datagram
recv). Not a theoretical helper.

**Step 5.5:** Record: `io_uring/poll.c` still uses
`add_wait_queue_exclusive()` for `EPOLLEXCLUSIVE`. Same class of bug,
separate patch, not introduced or fixed here.

## Phase 6: This tree

**Step 6.1:** Record: Tree is v7.3.6 (`Makefile` 7.3.6; `git describe`
is `v7.3.6-9106-gd1461b6bd0c5b`). v7.3.6 still has
`add_wait_queue_exclusive()` for `EPOLLEXCLUSIVE` and the `ewake = 1`
return. The bug dates from the 2016 `EPOLLEXCLUSIVE` addition and is in
this series.

**Step 6.2:** Record: Eventpoll hunk matches v7.3.6. It builds in this
checkout because `367ca6b6606c5` is the parent and adds the flag and the
wake-walk. It does not build on v7.3.6 alone.

**Step 6.3:** Record: No other fix for this epoll lost wakeup is in the
v7.3.6 history. Nothing after this commit on this branch reverts or
replaces it.

## Phase 7: Subsystem

**Step 7.1:** Record: `fs/eventpoll.c`, epoll. Important: widely used
userspace API, not core mm/scheduler, not peripheral.

**Step 7.2:** Record: The file is long-lived. The exclusive-queue
behavior has been stable since 2016; this is not a fix for code that
appeared after 7.3 branched.

## Phase 8: Impact and risk

**Step 8.1:** Record: Users of `EPOLLEXCLUSIVE` who also have an
exclusive blocker on the same file (pipe read, `accept`, `recv`).
Config-independent.

**Step 8.2:** Record: Trigger is a normal exclusive wakeup
(`nr_exclusive == 1`) while an `EPOLLEXCLUSIVE` epoll waiter is queued
ahead of the real consumer and `ep_poll_callback()` returns 1. An
unprivileged process can arrange that on its own pipes or sockets. Not
every epoll user hits it; the hang is permanent until another wakeup if
the event is not consumed.

**Step 8.3:** Record: Lost wakeup. The reader/accept/recv sleeps with
data or a connection pending. Severity HIGH (indefinite sleep of the
consumer). Not a memory-safety bug.

**Step 8.4:** Record: Benefit is high for that hang. Risk is low: five
lines, reviewed, flag semantics already implemented in this tree.
Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: real lost wakeup of pipe readers, `accept()`, and
`recv()`; bug present since 2016 and in v7.3.6; fix is five lines; Oleg
reviewed it; Linus asked for the series to be backported; stable was
Cc’d; prerequisite flag support is in this checkout; one-epoll behavior
is preserved. Against: author did not runtime-test epoll; patch 3/7 does
not compile without the flag commit; io_uring still has the old pattern.
The missing io_uring patch does not make this hunk wrong. Unresolved: no
public runtime reproducer beyond the reported mechanism and the code
path traced above.

**Step 9.2:**
1. Obviously correct and tested? PASS — wake-walk and callback return
   match the commit; Oleg reviewed the diff. Epoll-specific runtime
   testing was not claimed.
2. Fixes a real bug that affects users? PASS — exclusive consumers sleep
   with the event pending.
3. Important issue? PASS — lost wakeup / hung reader, accept, or recv.
   Severity HIGH.
4. Small and contained? PASS — one function, net −1 line.
5. No new features or APIs? PASS — no new syscall or userspace flag.
6. Can apply to the local tree? PASS — with `367ca6b6606c5`, which is
   already in this checkout. FAIL if applied to v7.3.6 with that commit
   absent.

**Step 9.3:** Record: No device-id, quirk, DT, build, or documentation
exception. It is a straight bugfix.

**Step 9.4:** The hang is user-visible, the patch is small, and this
tree already has the flag it depends on. It should be backported here.

Verification:
- [Phase 1] Commit message tags recorded from the supplied message and
  from `git log -1` of `4de5e460889931` / upstream `ad692c9e3ea3`.
- [Phase 2] Diff is the five-line `ep_ptable_queue_proc` change.
  `add_wait_queue()` only clears `WQ_FLAG_EXCLUSIVE`.
  `__wake_up_common()` skips further `WQ_FLAG_POLL_EXCLUSIVE` entries
  after one accepts, and does not stop the walk for that flag.
- [Phase 2] v7.3.6 and current `ep_poll_callback()` return 1 for a
  matching exclusive event when `ep->wq` is active.
- [Phase 3] `git blame` attributes the new lines to `4de5e460889931`.
  `df0108c5da561` (2016) is an ancestor of v7.3.6. v7.3.6 still calls
  `add_wait_queue_exclusive()`.
- [Phase 3] `git merge-base --is-ancestor 367ca6b6606c5 HEAD` succeeds.
  That commit adds the flag. `git grep WQ_FLAG_POLL_EXCLUSIVE v7.3.6`
  finds nothing.
- [Phase 3] `git log 4de5e460889931..HEAD -- fs/eventpoll.c
  kernel/sched/wait.c` is empty.
- [Phase 4] `b4 dig -c ad692c9e3ea3 -a` placed the patch in Linus’s
  7-patch series. Lore: patch 3/7 and Oleg’s Reviewed-by at the URLs
  above. Oleg’s only objection in that reply was mail line-wrap.
- [Phase 4] Cover letter: Linus preferred backporting the series and
  said the epoll path was not separately tested.
- [Phase 5] `ep_insert()` calls `init_poll_funcptr(...,
  ep_ptable_queue_proc)` then `ep_item_poll()`. `wake_up()` and
  `__wake_up_sync_key()` pass `nr_exclusive == 1`.
- [Phase 5] Pipe readers use `wait_event_interruptible_exclusive()`.
  `inet_csk_wait_for_connect()` and `__skb_wait_for_more_packets()` use
  `prepare_to_wait_exclusive()`.
- [Phase 5] `io_uring/poll.c` still calls `add_wait_queue_exclusive()`
  for `EPOLLEXCLUSIVE`. No matching io_uring commit on this branch.
- [Phase 6] `Makefile` is 7.3.6. `git describe HEAD` is
  `v7.3.6-9106-gd1461b6bd0c5b`. Upstream `ad692c9e3ea3` is not an
  ancestor of HEAD; the backport commit `4de5e460889931` is.
- [Phase 8] Failure mode verified as an exclusive walk stop on return
  value 1, not inferred from the subject line alone.
- UNVERIFIED: No independent runtime reproducer was executed here. Linus
  stated the epoll side was not tested by him.

**YES**

 fs/eventpoll.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/fs/eventpoll.c b/fs/eventpoll.c
index c6e1d683e247f..ac0a280431719 100644
--- a/fs/eventpoll.c
+++ b/fs/eventpoll.c
@@ -1626,9 +1626,8 @@ static void ep_ptable_queue_proc(struct file *file, wait_queue_head_t *whead,
 	pwq->whead = whead;
 	pwq->base = epi;
 	if (epi->event.events & EPOLLEXCLUSIVE)
-		add_wait_queue_exclusive(whead, &pwq->wait);
-	else
-		add_wait_queue(whead, &pwq->wait);
+		pwq->wait.flags |= WQ_FLAG_POLL_EXCLUSIVE;
+	add_wait_queue(whead, &pwq->wait);
 	pwq->next = epi->pwqlist;
 	epi->pwqlist = pwq;
 }
-- 
2.53.0

