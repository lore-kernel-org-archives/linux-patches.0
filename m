Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874395;
	b=He6iycj6gjVh3WlOFXzXmu3Dvo330YwzrlAmy+VcBRL4a3O9ugtHhb/gcbuAOe2YtMyH
	 uXzKg8JfhpScafMJklzAj48ovUH6IDJeXRAVAtG/ejw3syrit7thSV/EsLM8H38y5Bxvo
	 FrYLP9+zIJ5FPptIlnO8mt+rtWDTUWxwqQJgHBSirOp1ti4ORli6QUQIY4aGpd+WYfaAU
	 HfrwovYhNbee1PIarjzAkVW336q46irkHnppfgAFxTK/CKlNgCGg4+xSGdh8XfY5BVcPn
	 I4IqF2TmCa+PcmqkCLWLM3HDr9xfShE6Sfu0EQUaXAf4PY3Qyf56kITim8Zljlbdutg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=TAqsxxkHmvyu05AG5wjCgeskgDrTpxw+cpSWzPDRoEo=;
	b=K6AZAhM+4IsK79I+z68T3f/41+Ng9ViqLWIhGHWYVES5qTUqOKvhGLZd7H71njTR+o79
	 j4ED5fdubfw0gXENsDuq3lz3wiuM9mm3MPvrSjDlH2t9oPts2anBMt6UzFQh1Kx3EYcEv
	 /cDSvxlWeIBb7mcjLzssX76WnAW+PvGoRUpojxjl8+g24whoNn+1usyAeMKlsydKVnzYl
	 lWbWocPdC20aGyiwDTSNadAFlzGKAXxGHZQA+GOrzYulrVHXcfzo6ag18LdFGUR/yfGrN
	 j4VEqtZGlypeJ0TNWIUNKslepwjBkEGs8TxwRfSuniv+xQxKTZItVZFbVs0sRlSGSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdh4Dwxs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38479611217A;
	Mon, 21 Dec 2026 17:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdh4Dwxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559021F008B4;
	Mon, 21 Dec 2026 17:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874395;
	bh=TAqsxxkHmvyu05AG5wjCgeskgDrTpxw+cpSWzPDRoEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kdh4Dwxs1nqy4TiT26VKXhGU8o8Fg6Vwtu6+F8NBvWrr/jR7InIvP0IeP2gyIVrJR
	 MgHKtKdAvSXNDxZmsomk0CxUfE1L8r3FW5B3beogzvFDHj8oSJf7u7VlCmQ823KJri
	 4QdifinyEP/f/7ja9BSuo1H/Fandwf19+ei0nStCFgEEw9N/LsccAYu7djPAkERu+x
	 Y+vLj+RSXbf7164IE3ji3mJzYYnFMm9TtXzCIJ9DMcmakLVNEU791IFTggOp0z4vah
	 QRrZ1R3Re5y27bjBpocvZnx8CQgr3pXShqBwpIa9RsEsYdn90G5+RionWJBgTpN+EI
	 FtIlxHj70s+Dw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	vyasevich@gmail.com,
	nhorman@tuxdriver.com,
	davem@davemloft.net,
	edumazet@google.com,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] sctp: don't let a blocked reader take write-space wakeups
Date: Mon, 21 Dec 2026 11:59:13 -0500
Message-ID: <20261221171316.1184659-638-sashal@kernel.org>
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

[ Upstream commit de59f08259545ba089fe7d33ac95f6b4b479abe0 ]

sctp_wait_for_packet() waits exclusively on sk_sleep() with the default
autoremove wake function, so it accepts any wakeup and consumes it.

Then __sctp_write_space() sends EPOLLOUT with a wake-one wakeup:
sctp_wait_for_packet() wakes up, finds no data, goes back to sleep, and
the walk stops.

End result: anybody else queued behind it that was waiting for EPOLLOUT
will never see it.

Filter on EPOLLIN | EPOLLERR like receiver_wake_function() in
net/core/datagram.c.  State changes (using sock_def_wakeup()) use an
unkeyed wake-all and still get through and will ignore the exclusive
nature of sctp_wait_for_packet().

Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: Xin Long <lucien.xin@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is 7.3.6 (`v7.3.6-9106-gd1461b6bd0c5b`, Makefile
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`). A blocked SCTP reader sleeps
as an exclusive waiter on the socket wait queue and accepts every
wakeup, so it consumes the single `EPOLLOUT` wake from
`__sctp_write_space()` and the walk stops. Waiters queued behind it
never observe that the send buffer has space again. The patch stops that
reader from taking write-space wakeups, using the same filter UDP has
used since 2009.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [sctp] [don't let] a blocked reader take write-
space wakeups. The verb is a prohibition of the current behavior: a
receiver must not consume an unrelated wakeup.

**Step 1.2:** Record: No `Fixes:` tag. No `Reported-by:`. No `Tested-
by:` in the commit text. `Cc:` Oleg Nesterov, Marcelo Ricardo Leitner,
Xin Long, Eric Dumazet, Jakub Kicinski. `Acked-by: Paolo Abeni`. Author
`Signed-off-by: Linus Torvalds`. The Sasha Levin sign-off and the `[
Upstream commit de59f08259545ba089fe7d33ac95f6b4b479abe0 ]` marker are
pipeline annotations and are ignored for the verdict. The original
submission also Cc'd `stable@vger.kernel.org` (see Phase 4).

**Step 1.3:** Record: `sctp_wait_for_packet()` sleeps exclusively on
`sk_sleep()` with `autoremove_wake_function`, so any wakeup is accepted
and consumed. `__sctp_write_space()` then does a wake-one `EPOLLOUT`.
The reader wakes, finds no data, sleeps again, and the walk stops.
Anyone queued behind that reader who was waiting for `EPOLLOUT` never
runs. Symptom: a missed write-space wakeup, so the waiter stays asleep
after send buffer space has been freed. Root cause, as stated by the
author: the reader does not filter the wake key. State changes go
through `sock_def_wakeup()`, an unkeyed wake-all, and still reach the
reader.

**Step 1.4:** Record: This is an explicit lost-wakeup fix, not a cleanup
disguised as a fix.

## Phase 2: Diff analysis

**Step 2.1:** Record: `net/sctp/socket.c`, +10/−1. New static
`sctp_receiver_wake_function()`. `sctp_wait_for_packet()` switches from
`DEFINE_WAIT(wait)` to `DEFINE_WAIT_FUNC(wait,
sctp_receiver_wake_function)`. Single-file, surgical.

**Step 2.2:** Record: Before, the exclusive waiter uses
`autoremove_wake_function`, which wakes the task for every key and
returns success. After, the waiter returns 0 when `key` is non-NULL and
`key_to_poll(key)` has neither `EPOLLIN` nor `EPOLLERR`, and otherwise
calls `autoremove_wake_function`. The affected path is the blocking
receive sleep in `sctp_wait_for_packet()`, reached from
`sctp_skb_recv_datagram()`.

**Step 2.3:** Record: Lost wakeup / synchronization. In this tree
`__wake_up_common()` does `if (!ret) continue;` before the exclusive
accounting. A 0 return neither wakes the reader nor decrements
`nr_exclusive`, so the walk continues. `wake_up_interruptible_poll(...,
EPOLLOUT | EPOLLWRNORM | EPOLLWRBAND)` passes `nr_exclusive == 1`. A
successful exclusive wake (`autoremove_wake_function()` →
`default_wake_function()` → `try_to_wake_up()`, which returns true) hits
`else if ((flags & WQ_FLAG_EXCLUSIVE) && !--nr_exclusive) break;` and
stops the walk. `prepare_to_wait_exclusive()` sets `WQ_FLAG_EXCLUSIVE`
and queues at the tail.

**Step 2.4:** Record: The predicate is the same one
`receiver_wake_function()` in `net/core/datagram.c` has used since
`bf368e4e70cd4` (2009), including the `key_to_poll()` form from
`a9a08845e9acbd`. It adds no lock and no allocation. Read wakeups from
`sctp_data_ready()` carry `EPOLLIN`. `sock_def_error_report()` carries
`EPOLLERR`. `sock_def_wakeup()` is `wake_up_interruptible_all()` with a
NULL key, which this filter accepts, and SCTP calls
`sk->sk_state_change()` on association state changes
(`net/sctp/sm_sideeffect.c`). SCTP does not replace `sk_state_change`.
Regression risk is low.

## Phase 3: Git history

**Step 3.1:** Record: `DEFINE_WAIT(wait)` in this function goes back to
`1da177e4c3f41` (v2.6.12-rc2). The keyed wake-one that makes the filter
effective was introduced in this tree by `af295892a7abbf` (`sctp: Do not
wake readers in __sctp_write_space()`, 2025-05-20), which replaced
`wake_up_interruptible(&wq->wait)` with `wake_up_interruptible_poll(...,
EPOLLOUT | EPOLLWRNORM | EPOLLWRBAND)`. That commit is an ancestor of
HEAD. It stopped epoll from treating a write-space wake as “any event”,
and it left the in-kernel exclusive reader accepting every key.

**Step 3.2:** Record: No `Fixes:` tag. The upstream hash
`de59f08259545ba089fe7d33ac95f6b4b479abe0` is not an ancestor of HEAD.
The behavior being fixed is the pre-change `sctp_wait_for_packet()` in
the parent of `b74f7e83d7bc4`, which is in this tree.

**Step 3.3:** Record: Recent SCTP socket history is unrelated
association/migration and getsockopt fixes. This change is the latest
commit touching `net/sctp/socket.c`. No follow-up to this function. On
the list it was sent as `[PATCH 1/7]` in Linus’s wait-queue series.
Patches 2 and 3 are in this tree (`367ca6b6606c5`, `4de5e46088993`). The
io_uring exclusivity patch and the “always queue at the tail” / helper-
removal patches are not: `io_uring/poll.c` still calls
`add_wait_queue_exclusive()`, and `__add_wait_queue_entry_tail()` is
still present. This patch does not call any of that new infrastructure.

**Step 3.4:** Record: Author is Linus Torvalds. The same series also
changes `kernel/sched/wait.c` and `fs/eventpoll.c`. Oleg Nesterov
reviewed the wait-queue patches in the thread. Paolo Abeni, a networking
maintainer, is recorded as `Acked-by` on the committed patch.

**Step 3.5:** Record: No prerequisite commit. `DEFINE_WAIT_FUNC`,
`key_to_poll`, `autoremove_wake_function`, `EPOLLIN`, and `EPOLLERR` are
all in this tree (`include/linux/wait.h`, and the datagram copy). The
patch applies on its own. Blocking `sendmsg` waits on `asoc->wait` via
`sctp_wait_for_sndbuf()`, which `__sctp_write_space()` wakes separately
with `wake_up_interruptible(&asoc->wait)` before the socket poll wakeup.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig -c b74f7e83d7bc4` matched https://patch.ms
gid.link/CAHk-=wiBBNtcLyu2fq47oXi-
v2hX02m2=xFiG7tNa_hssaMNTw@mail.gmail.com and saved the thread to an
mbox. Subject on the list: `[PATCH 1/7] sctp: don't let a blocked reader
take write-space wakeups`. Linus sent it on 24 Nov 2026 as part of seven
patches, Cc `stable@vger.kernel.org`, and wrote that he was running a
kernel with the series applied and that it built cleanly with
`allmodconfig` and his local config. `b4 dig -a` also associated the
message with an unrelated Mani Tofigh `sched/wait` v1/v2 thread because
this series was posted as a reply there. No newer revision of the SCTP
patch itself. No NAK and no review comment aimed at patch 1/7.

**Step 4.2:** Record: To: Oleg Nesterov. Cc includes Mani Tofigh
(reporter of the surrounding lost-wakeup issue), Jens Axboe, Peter
Zijlstra, Ingo Molnar, Christian Brauner, `linux-fsdevel`, `linux-
kernel`, and `stable@vger.kernel.org`. The patch body also Cc’s Marcelo
Ricardo Leitner, Xin Long, Eric Dumazet, Jakub Kicinski, and Paolo
Abeni. Oleg’s replies in the mbox review patches 2, 3, and 5 (`Reviewed-
by: Oleg Nesterov` on the wait-queue changes). The separate Acked-by
email from Paolo is not in the saved mbox; the ack is in the committed
message.

**Step 4.3:** Record: No syzbot or bugzilla link on this patch. The
surrounding report is Mani Tofigh’s lost-wakeup report, cited on patches
2 and 3 (`Reported-by: Mani Tofigh <mt4022@columbia.edu>`). The failure
mode Linus describes for SCTP is the same class: a waiter that returns
success stops a wake-one walk, and a later waiter never runs.

**Step 4.4:** Record: Series shortlog from Linus’s cover note: (1) this
SCTP fix, (2) `WQ_FLAG_POLL_EXCLUSIVE`, (3) eventpoll, (4)
io_uring/poll, (5) always queue new waiters at the tail, (6) remove
`__add_wait_queue_entry_tail()`, (7) remove exclusive add helpers. Patch
1 only changes SCTP’s wake callback. It is the fix for this protocol;
the later patches change core wait-queue policy and are not required for
the filter to work.

**Step 4.5:** Record: The submission was posted on
`stable@vger.kernel.org` with `Cc: stable@vger.kernel.org`. No objection
to backporting it appears in the saved thread.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: `sctp_receiver_wake_function()` added.
`sctp_wait_for_packet()` modified.

**Step 5.2:** Record: `sctp_wait_for_packet()` has one caller,
`sctp_skb_recv_datagram()` (`net/sctp/socket.c`). That is called from
`sctp_recvmsg()`, which is `.recvmsg` for both SCTP proto ops (IPv4 and
IPv6), so a blocking `recvmsg()` reaches it.
`sctp_ulpevent_read_nxtinfo()` calls `sctp_skb_recv_datagram()` with
`MSG_PEEK | MSG_DONTWAIT`, which does not sleep. The waker is
`__sctp_write_space()`, called from `sctp_wake_up_waiters()` /
`sctp_write_space()`, and `sctp_wfree()` calls `sctp_wake_up_waiters()`
from the transmit-buffer destructor.

**Step 5.3:** Record: The new function calls `key_to_poll()` and
`autoremove_wake_function()`. `sctp_wait_for_packet()` uses
`prepare_to_wait_exclusive()`, `sock_error()`, the receive queue,
`schedule_timeout()`, and `finish_wait()`.

**Step 5.4:** Record: Userspace `recvmsg()` → `sctp_recvmsg()` →
`sctp_skb_recv_datagram()` → `sctp_wait_for_packet()`. The stolen event
is produced when transmitted data is freed and `__sctp_write_space()`
finds the socket writable. Both sides are ordinary SCTP socket use. In
this tree, non-exclusive poll/epoll entries are inserted at the head and
exclusive sleepers at the tail, so a normal poll/epoll entry is visited
before the reader. An `io_uring` `EPOLLEXCLUSIVE` waiter still uses
`add_wait_queue_exclusive()` and sits at the tail; if the reader is
already queued, that waiter is behind the consumer of the single
exclusive slot.

**Step 5.5:** Record: `net/core/datagram.c` `receiver_wake_function()`
is the same filter. `sctp_wait_for_accept()` is still
`prepare_to_wait_exclusive(sk_sleep(sk))` with the default wake
function. It waits for an association on a listening socket, which is
not the write-space path this patch describes. `sctp_wait_for_sndbuf()`
waits on `asoc->wait`, a different queue.

## Phase 6: This tree

**Step 6.1:** Record: The buggy code is in this tree. The parent of
`b74f7e83d7bc4` has `DEFINE_WAIT(wait)` plus
`prepare_to_wait_exclusive(sk_sleep(sk), ...)`. `__sctp_write_space()`
already uses the keyed wake-one from `af295892a7abbf`, which is an
ancestor of HEAD. The socket code has been here since v2.6.12-rc2; the
keyed form has been here since May 2025, which is inside the history of
7.3.6.

**Step 6.2:** Record: The patch is 11 lines against symbols and control
flow that match this file (`key_to_poll`, `DEFINE_WAIT_FUNC`,
`autoremove_wake_function`, `sctp_wait_for_packet`). Expected apply:
clean.

**Step 6.3:** Record: No other commit on `net/sctp/socket.c` adds
`sctp_receiver_wake_function`. `af295892a7abbf` is the related earlier
change; it keys the wakeup and does not filter the in-kernel reader.
`git log --grep` of this subject finds only `b74f7e83d7bc4`.

## Phase 7: Subsystem

**Step 7.1:** Record: Networking, SCTP (`net/sctp/socket.c`).
Criticality: IMPORTANT. SCTP is not on every machine; it is the
transport for the applications that use it (telecom signaling, WebRTC
data channels, and similar), and a stuck writer is a functional failure
for those sockets.

**Step 7.2:** Record: The file is actively fixed (association migration,
connect races, getsockopt bounds, this wakeup bug). The sleep/wake
pattern itself is old.

## Phase 8: Impact and risk

**Step 8.1:** Record: SCTP socket users who block in `recvmsg()` while
the association is also sending. Config-specific (`CONFIG_IP_SCTP` / the
SCTP module) and protocol-specific.

**Step 8.2:** Record: Trigger is a blocked reader on `sk_sleep()`
together with `__sctp_write_space()` after send buffer space is freed
(`sctp_wfree()` on transmit completion). That is a normal full-duplex
SCTP association, not an error path. An unprivileged process that can
use an SCTP socket can block in `recvmsg()` and also wait for
writability. With this tree’s queue order, a non-exclusive poll/epoll
entry is in front of the reader and is still visited. A real exclusive
waiter queued later is not. `io_uring` `EPOLLEXCLUSIVE` is that later
waiter here, because patch 4 of the series is not in this tree.

**Step 8.3:** Record: The reader returns success from
`autoremove_wake_function()`, `__wake_up_common()` stops the wake-one
walk, and a later `EPOLLOUT` waiter stays asleep even though
`sctp_writeable()` is true. That is a lost wakeup and can hang the
waiter until some other event (data, error, or an unkeyed state change)
happens. Severity: HIGH. The same path also schedules the blocked reader
on every write-space wake, which is the extra wakeup `bf368e4e70cd4`
removed for UDP.

**Step 8.4:** Record: Benefit is high for any SCTP user whose exclusive
write waiter sits behind a blocked reader, and the reader no longer
wakes on unrelated write-space events. Risk is low: one predicate,
copied from datagram receive, no API or lock change. Benefit outweighs
risk.

## Phase 9: Synthesis

**Step 9.1:** For: lost wake-one is a hang; the mechanism matches
`__wake_up_common()` in this tree; the waker is the existing keyed
`EPOLLOUT` path from `af295892a7abbf`; the fix is the datagram receiver
filter; Linus wrote it, ran it, and Cc’d stable; Paolo Abeni is Acked-
by; Oleg Nesterov was the direct recipient and reviewed the rest of the
wakeup series; 11 lines, one file; symbols it uses exist here; read,
error, and unkeyed state-change wakes still match the filter.

Against: it was mailed as 1/7, and patches 4–7 are not in this tree.
Those later patches change wait-queue ordering and io_uring exclusivity;
this patch does not depend on them. Ordinary non-exclusive poll is
queued at the head in this tree, so it is visited before the reader. The
hang is for exclusive waiters behind the reader, which still includes
`io_uring` `EPOLLEXCLUSIVE`.

Unresolved: the Acked-by email from Paolo was not in the saved mbox (the
tag is on the committed patch). No separate user report naming only this
SCTP function was found; the user-visible class is the lost wakeup Linus
describes.

**Step 9.2:**
1. Obviously correct and tested? PASS. Same filter as
   `receiver_wake_function()`; Linus ran the series and built
   `allmodconfig`.
2. Fixes a real bug that affects users? PASS. Exclusive `recvmsg()`
   consumes the write-space wake-one.
3. Important issue? PASS. Missed `EPOLLOUT` leaves the later waiter
   asleep (hang).
4. Small and contained? PASS. +10/−1, one function, one file.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. Buggy `sctp_wait_for_packet()` and
   keyed `__sctp_write_space()` are both in this 7.3.6 tree.

**Step 9.3:** Record: No device-ID, quirk, devicetree, build, or
documentation exception. It qualifies as a normal bugfix.

**Step 9.4:** Backport it to this tree. The reader filter is self-
contained, the bug it closes is present, and a consumed wake-one is a
stuck waiter.

Verification:
- [Phase 1] `git show -s --format=fuller b74f7e83d7bc4`: author Linus
  Torvalds, Acked-by Paolo Abeni, Cc list as above; no Fixes/Reported-
  by. Upstream marker and Sasha Levin sign-off ignored.
- [Phase 2] Diff is +10/−1 in `net/sctp/socket.c`: new
  `sctp_receiver_wake_function()`, `DEFINE_WAIT` → `DEFINE_WAIT_FUNC`.
- [Phase 2] `kernel/sched/wait.c` `__wake_up_common()`: `if (!ret)
  continue;`; exclusive success decrements `nr_exclusive` and breaks.
  `default_wake_function()` returns `try_to_wake_up()`.
- [Phase 2] `include/linux/wait.h`: `wake_up_interruptible_poll()` is
  `__wake_up(..., 1, poll_to_key(m))`. `DEFINE_WAIT` uses
  `autoremove_wake_function`.
- [Phase 2] `sctp_data_ready()` wakes with `EPOLLIN | EPOLLRDNORM |
  EPOLLRDBAND`. `sock_def_wakeup()` is `wake_up_interruptible_all()`.
  `sock_def_error_report()` uses `EPOLLERR`. No `sk_state_change`
  assignment under `net/sctp`.
- [Phase 3] `git log -S 'DEFINE_WAIT(wait)' -- net/sctp/socket.c`:
  removed by this commit, introduced in `1da177e4c3f41`.
- [Phase 3] `git show af295892a7abbf`: switched `__sctp_write_space()`
  to keyed `EPOLLOUT` wake-one. `git merge-base --is-ancestor
  af295892a7abbf HEAD` exit 0. Upstream `de59f0825954` ancestor check
  exit 1.
- [Phase 3] `git merge-base --is-ancestor` of the wait-queue commits:
  `367ca6b6606c5` and `4de5e46088993` are in the log. `io_uring/poll.c`
  still has `add_wait_queue_exclusive()`.
  `__add_wait_queue_entry_tail()` still exists.
- [Phase 4] `b4 dig -c b74f7e83d7bc4` → patch.msgid.link
  `CAHk-=wiBBNtcLyu2fq47oXi-v2hX02m2=xFiG7tNa_hssaMNTw@mail.gmail.com`.
  Mbox shows `[PATCH 1/7]`, Cc `stable@vger.kernel.org`, Linus’s
  “running a kernel with these” note. No NAK on patch 1. `b4 dig -a`
  lists it inside that 7-patch series.
- [Phase 4] WebFetch of patch.msgid.link returned 403; the mbox from `b4
  dig -m` was used instead.
- [Phase 5] `sctp_recvmsg()` calls `sctp_skb_recv_datagram()`; proto ops
  `.recvmsg = sctp_recvmsg` at both SCTP ops tables. `sctp_wfree()`
  calls `sctp_wake_up_waiters()`.
- [Phase 5] `sctp_wait_for_sndbuf()` and `sctp_wait_for_connect()` wait
  on `asoc->wait`. `sctp_wait_for_accept()` is a separate exclusive
  waiter on `sk_sleep()`.
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `7.3.6`. Parent of the patch still has `DEFINE_WAIT` +
  `prepare_to_wait_exclusive`.
- [Phase 6] `net/core/datagram.c` `receiver_wake_function()` matches the
  new predicate. Blame: filter body from `bf368e4e70cd4`,
  `key_to_poll()` from `a9a08845e9acbd`.
- [Phase 8] Failure mode verified from `__wake_up_common()` plus
  exclusive `prepare_to_wait_exclusive()`: a positive wake return stops
  a wake-one walk. Severity HIGH (stuck `EPOLLOUT` waiter).
- UNVERIFIED: Paolo Abeni’s ack mail was not in the saved mbox. No count
  of affected production users beyond the mechanism and Linus’s stable
  Cc.

**YES**

 net/sctp/socket.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index 519063833aac8..e97eb78e202f0 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -9073,6 +9073,15 @@ static int sctp_msghdr_parse(const struct msghdr *msg, struct sctp_cmsgs *cmsgs)
 	return 0;
 }
 
+/* Don't take wakeups for other events, e.g. EPOLLOUT from write space. */
+static int sctp_receiver_wake_function(wait_queue_entry_t *wait,
+				       unsigned int mode, int sync, void *key)
+{
+	if (key && !(key_to_poll(key) & (EPOLLIN | EPOLLERR)))
+		return 0;
+	return autoremove_wake_function(wait, mode, sync, key);
+}
+
 /*
  * Wait for a packet..
  * Note: This function is the same function as in core/datagram.c
@@ -9081,7 +9090,7 @@ static int sctp_msghdr_parse(const struct msghdr *msg, struct sctp_cmsgs *cmsgs)
 static int sctp_wait_for_packet(struct sock *sk, int *err, long *timeo_p)
 {
 	int error;
-	DEFINE_WAIT(wait);
+	DEFINE_WAIT_FUNC(wait, sctp_receiver_wake_function);
 
 	prepare_to_wait_exclusive(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);
 
-- 
2.53.0

