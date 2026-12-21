Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874851;
	b=1++zoa6Hcv7FbxMIe/ITqBNQ1VBUI05F+24BDGlilR/rUocm5/q6Tpw2iG0MRp30Xmd8
	 ryyrgSZ/QrS/+AmjirUjoL+Y98H54qjgHlH1iYEWZVFZY96xav+EiKUlvJxoF0G8p8G/5
	 /pTbqZZb+vJ00K2n8HKdkSFnlcVLB0SXb8t53N7xWCPPk5WHe2ZtUMYbh4UjoQPKk6nbM
	 x5/8fBe/tm3QHxidGSMFYZex3tc3LtuqZ44U126CT/am0Yjs48ttF9nGaqpQZnd8ESxgD
	 dawFBMQSe66N5sBISQtY45yB6HF0bpQzTL7vcmy9LW5v5tj3aDMERdwolrX3g26RmSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874851;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mUueYD/bnjKvy5+z71PQOmcLQHJjGM8KBmSuKq0w3cI=;
	b=KTr6epGEnM1MEEqvpmuVSbHizyoA9zPRCs6fpyQoQlPSdydaxqAJ4yt29Ja9aietVt/h
	 /bDAf7w70l/G2q7jByBAxqY7NbAfD/4LptDdFue/nn5qNDXJaRYT5+iKF92uAcG962FU2
	 UMrh8TWsZJD/QVkd8hMKNbjkZaQKGQ2IRf8sWM8WOfGoUk77cXuDJox9Mf4yhWYaAu9dV
	 YvCIvkJXitCKBQXpBUGlRpz+eI0E4KCTHijRAkMGls/th6kp6jg3DBAENQ/Z5yqNOH5bS
	 znUDOx/q20DY0FNu7xvojEG5L7XTpH3hnnsaECdyOwFPZ0RyzksdnIhIetQwLhF/08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9ovc64k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F5F60BE728;
	Mon, 21 Dec 2026 17:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9ovc64k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CE41F000DB;
	Mon, 21 Dec 2026 17:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874851;
	bh=mUueYD/bnjKvy5+z71PQOmcLQHJjGM8KBmSuKq0w3cI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H9ovc64kvun9CvKz74GkcuRzQDrMpQSdZtIKQF1chSmZbz0/z6cB4+gIkn5SQzk8d
	 mU6sq5O9IGUnazmZ1ou+3S9qvMu5yh456QdYouviMcE5fnXNbPJzNwo4VgL63VEtrl
	 T6Yc/iaeyW9yXQQ9PRaUTMZrJBqs5/3s5uD+gqKj47BfbfDIrMt1m04yS0ECt+kaXe
	 UGfz57mUe0ex4iyeS8eCoEt3fKNUj5PG3nkcHyxSY8oXtJpp8u9TWY2yY2Q/2mMMkA
	 UE+9CFo9Or1L8GprRMxl9OC3KQazDJu0bbPW1doMDj22pvQfjXTlFP2faiyYJfAc/z
	 9s61iZ+vPEZ8g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] smb: prevent TIF_NOTIFY_SIGNAL from interrupting
Date: Mon, 21 Dec 2026 12:03:33 -0500
Message-ID: <20261221171316.1184659-898-sashal@kernel.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit d0ae35565f5d588b5912e0a5355ada4ca72d2c02 ]

smb blocks every signal during some sends:

	sigfillset(&mask);
	sigprocmask(SIG_BLOCK, &mask, &oldmask);

An incomplete or partial send would cause the connection to become out
of sync. That in turn would cause the session to be torn down and
reconnected.

In commit 00be6f26a2a7 ("smb: client: transport: avoid reconnects
triggered by pending task work") smb hand-rolled its own solution. Have
it use the new no_notify_signal_save() critical section instead.

This stops io_uring from cancelling a send in flight but that's just
like it is today and it is bounded by sk_sndtimeo at around 15s.

Link: https://patch.msgid.link/20260824-work-tif_notify_signal-v2-4-6609e42b3157@kernel.org
Acked-by: Paulo Alcantara <pc@manguebit.org>
Reviewed-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The SMB send path in this 7.3.6 tree still aborts a blocking send when
`TIF_NOTIFY_SIGNAL` is set. The new critical section stops that abort,
and the helper it needs is already present.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [smb] [prevent] `TIF_NOTIFY_SIGNAL` from interrupting an SMB
send that has already blocked every real signal.

**Step 1.2**
Record: Link `https://patch.msgid.link/20260824-work-
tif_notify_signal-v2-4-6609e42b3157@kernel.org` (series v2, patch 4/5).
Acked-by Paulo Alcantara. Reviewed-by Oleg Nesterov. Signed-off-by
Christian Brauner. No Fixes:, no Reported-by, no Tested-by, no Cc:
stable on this patch. Sibling patches 1, 2, and 5 in the same series do
carry Cc: stable. Absence of that tag is not treated as a reason to
reject.

**Step 1.3**
Record: SMB fills the signal mask around `smb_send_kvec()` because a
partial send desynchronizes the framing and the client tears the session
down and reconnects. Commit `00be6f26a2a7` papered over
`TIF_NOTIFY_SIGNAL` by retrying `-EINTR` when task work was pending.
This patch replaces that with `no_notify_signal_save()`. The author says
io_uring still cannot cancel the in-flight send, and the wait stays
bounded by the socket send timeout (the in-tree comment says about 15s;
this tree sets `sk_sndtimeo` to `5 * HZ`, and a blocking send retries 3
times).

**Step 1.4**
Record: Yes, this is a real fix written as a conversion. The hand-rolled
retry does not stop `signal_pending()` inside the TCP wait, so the send
still fails and the session is still dropped.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `fs/smb/client/transport.c`, +4/−9. Function modified:
`smb_send_kvec()`. Drops `#include <linux/task_work.h>`. Single-file
surgical change. `git apply --check` of upstream `d0ae35565f5d` succeeds
(hunk offset −1).

**Step 2.2**
Record: Before, `sock_sendmsg()` runs with only
`sigprocmask(SIG_BLOCK)`, and `-EINTR` is retried only when
`task_work_pending(current)` is true, at most 3 times on a blocking
socket with `msleep(2)` then `msleep(4)`. After,
`scoped_guard(no_notify_signal)` wraps `sock_sendmsg()`, and only
`-EAGAIN` is retried. Real `-EINTR` returns immediately.

**Step 2.3**
Record: Logic / signal-correctness fix. `signal_pending()` in this tree
already ignores `TIF_NOTIFY_SIGNAL` while `PF_NO_NOTIFY_SIGNAL` is set.
`sk_stream_wait_memory()` returns `-EINTR` immediately when
`signal_pending()` is true, before it sleeps. `sock_intr_errno()`
returns `-EINTR` because the CIFS send timeout is `5 * HZ`, not
`MAX_SCHEDULE_TIMEOUT`. The old check therefore sees that `-EINTR`, but:

- `klp_send_signals()` calls `set_notify_signal()` without queueing task
  work, so `task_work_pending()` is false and the retry does not run.
- When task work is pending, each retry still returns at once because
  the flag stays set. The 5-second wait never happens.
- `__smb_send_rqst()` then does `if (signal_pending(current) &&
  total_len != send_length) rc = -ERESTARTSYS`. `-ERESTARTSYS` is −512,
  which is neither `-EINTR` nor `-EAGAIN`, so the function logs `Error
  -512` and calls `cifs_signal_cifsd_for_reconnect()`. That is the
  failure `00be6f26a2a7` described.

The guard makes the wait actually sleep until buffer space appears or
`sk_sndtimeo` expires. A completed send leaves `total_len ==
send_length`, so that reconnect check does not fire. `TIF_SIGPENDING` is
unchanged, so a real signal still interrupts.

**Step 2.4**
Record: Obviously correct, same pattern as the coredump and pid-
namespace guards already in this tree. No new lock. The flag is restored
by the guard destructor. Worst case, io_uring task work on this task
waits out the existing send timeout instead of killing the SMB session.
Low regression risk.

## Phase 3: Git history

**Step 3.1**
Record: The retry was added by `00be6f26a2a7` (Fiona Ebner, 2025-09-15,
committed in this tree 2025-10-01). `signal_pending()` has treated
`TIF_NOTIFY_SIGNAL` as a pending signal since `12db8b690010` (2020).
`sk_sndtimeo = 5 * HZ` is set in `fs/smb/client/connect.c`.

**Step 3.2**
Record: No Fixes: tag. The commit it names, `00be6f26a2a7`, is an
ancestor of HEAD. Its message reports QEMU on CIFS with io_uring: `CIFS:
VFS: ... Error -512 sending data on socket to server`, because
`sk_stream_wait_memory()` returns `-EINTR` while signals are masked.

**Step 3.3**
Record: Recent `transport.c` history is unrelated SMB client fixes. No
later local fix replaces this one. Upstream order on top of 7.3-rc1 is
signal helper `22b7f491be8f`, coredump `a58d647acfdc`, selftest
`7ac8d57a436c`, this patch `d0ae35565f5d`, pid namespace `5c0985dd3c32`.
`d0ae35565f5d` is not an ancestor of HEAD.

**Step 3.4**
Record: Christian Brauner wrote the series. Paulo Alcantara acked the
SMB patch. Steve French was on the original recipients. Oleg Nesterov
reviewed it. Not part of a multi-patch SMB bug series; the only
prerequisite is the signal helper.

**Step 3.5**
Record: Depends on `no_notify_signal_save()` /
`scoped_guard(no_notify_signal)` / `PF_NO_NOTIFY_SIGNAL`. Those landed
here as `f750c60b24ee` (upstream `22b7f491be8f`, 2026-10-30). The
selftest patch is not required. Applies on its own.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig` matched `[PATCH v2 4/5]` at
`https://patch.msgid.link/20260824-work-
tif_notify_signal-v2-4-6609e42b3157@kernel.org`. v1 (2026-08-18) was the
signal helper only; v2 (2026-08-24) added this SMB patch and is what was
committed. Oleg’s only remark was an offtopic note that `sigprocmask()`
in `__smb_send_rqst()` does not clear `TIF_SIGPENDING`. No NAK. No
reviewer added Cc: stable on this patch. Cover letter subject: stop
`TIF_NOTIFY_SIGNAL` from interrupting work that cannot be restarted. It
names io_uring, livepatch, bpf task work, and landlock as sources of the
bit.

**Step 4.2**
Record: Recipients included Oleg Nesterov, Jens Axboe, Steve French,
Paulo Alcantara, linux-cifs, linux-fsdevel. Signal and SMB maintainers
were on the thread. Oleg reviewed; Paulo acked.

**Step 4.3**
Record: No new bug tracker link. The user-visible failure is the one in
`00be6f26a2a7`: CIFS `Error -512` and a reconnect when the same task
uses io_uring. Proxmox/QEMU was the reported case.

**Step 4.4**
Record: Patches 1, 2, and 5 are already backported here (`f750c60b24ee`,
`2f22342b9f4c`, `f46cd8241d9b`). Patch 3 is a selftest and is not
needed. This patch is the missing functional piece for SMB.

**Step 4.5**
Record: The patch itself was not sent to stable. Lore stable search from
this environment returned HTTP 403, so a separate stable-list thread was
not read. Nothing in the v2 thread says to keep it out of stable.

## Phase 5: Code paths

**Step 5.1**
Record: `smb_send_kvec()` only.

**Step 5.2**
Record: Callers are `__smb_send_rqst()` (three sites: RFC1002 marker,
SMB iov, and the extra iterator) and the RFC1002 session setup in
`fs/smb/client/connect.c`. `__smb_send_rqst()` is reached from
`smb_send_rqst()` for ordinary and encrypted compounds, and from SMB1
via `smb1ops.c`. Those are normal CIFS write/request paths, not init-
only code.

**Step 5.3**
Record: `sock_sendmsg()` → TCP `sk_stream_wait_memory()` →
`signal_pending()`. The guard only sets and restores
`PF_NO_NOTIFY_SIGNAL`.

**Step 5.4**
Record: Reachable from any task issuing SMB I/O. The reported trigger is
that same task also having `TIF_NOTIFY_SIGNAL` raised (io_uring
completions, or livepatch’s fake signal). Unprivileged users who can do
both can hit it. Not a privilege boundary bug.

**Step 5.5**
Record: The same guard is already used in `fs/coredump.c` and
`kernel/pid_namespace.c` in this tree. No other SMB send loop still has
the `task_work_pending()` special case; `transport.c` is the only hit.

## Phase 6: This tree

**Step 6.1**
Record: HEAD is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`,
2026-11-23). The buggy `smb_send_kvec()` loop and the
`__smb_send_rqst()` `signal_pending()` check are both present. The
helper they need is present. The bug predates this branch.

**Step 6.2**
Record: Clean apply. `git apply --check` succeeded with a one-line
context offset. `scoped_guard(no_notify_signal)` is supported by
`DEFINE_LOCK_GUARD_0(no_notify_signal)` already in
`include/linux/sched/signal.h`.

**Step 6.3**
Record: `00be6f26a2a7` is the earlier, incomplete workaround and is
already in this tree. No commit here switches SMB to `no_notify_signal`.

## Phase 7: Subsystem

**Step 7.1**
Record: `fs/smb/client`, CIFS/SMB filesystem client. Important for
anyone mounting SMB, not core VM/scheduler code.

**Step 7.2**
Record: Actively fixed (several client transport fixes on top of the
2025 workaround). The signal behavior itself is long-standing.

## Phase 8: Impact and risk

**Step 8.1**
Record: Users of the in-tree CIFS client whose I/O task also gets
`TIF_NOTIFY_SIGNAL`. Demonstrated with QEMU plus io_uring. Also
livepatch’s `set_notify_signal()` with no task work queued, which the
current `task_work_pending()` check never matches.

**Step 8.2**
Record: Trigger is a blocking SMB send that has to wait for socket
memory while the bit is set. io_uring completions raise it from
interrupt context and it stays set until the task returns toward
userspace, so the wait loop sees it on every attempt. Common for that
workload, not a boot-time path.

**Step 8.3**
Record: Failure is not an oops. It is a failed send, `Error -512`, and
an SMB session reconnect (lost in-flight RPC, extra latency, extra load
on the server). Severity HIGH.

**Step 8.4**
Record: Benefit is high for that workload: the send can finish instead
of resetting the session. Risk is low: four lines, no API change, no new
lock, timeout unchanged. io_uring task work on that task can be delayed
for the existing send timeout; that is the behavior the signal mask was
already trying to get.

## Phase 9: Synthesis

**Step 9.1**
For: user-visible session teardown that the 2025 workaround does not
stop; the wait returns immediately; the caller still turns a leftover
`TIF_NOTIFY_SIGNAL` into `-ERESTARTSYS` and reconnects; livepatch’s
signal has no task work so the workaround ignores it; fix is tiny;
helper and reviewers are already in place; patch applies.
Against: author did not Cc stable and described the io_uring policy as
unchanged; no new SMB selftest; a task can sit in the send for the
existing timeout while notify-signal work is deferred.
Unresolved: a direct stable-list archive search was blocked (HTTP 403).

**Step 9.2**
1. Obviously correct and tested? PASS. Same helper as the two backports
   already in 7.3.6, reviewed by Oleg and acked by Paulo. No dedicated
   SMB test.
2. Fixes a real bug that affects users? PASS. `Error -512` and
   reconnect, still reachable with the in-tree workaround.
3. Important? PASS. Session teardown and failed SMB I/O, not a cosmetic
   errno.
4. Small and contained? PASS. One function, net −5 lines.
5. No new features or APIs? PASS. Uses an existing flag.
6. Applies to this tree? PASS. Prerequisite `f750c60b24ee` is present;
   `git apply --check` succeeded.

**Step 9.3**
Record: Not a device-id, quirk, DT, build, or documentation exception.
It qualifies as a normal bug fix.

**Step 9.4**
Backport it to this 7.3.6 tree. The session is still torn down today
when a blocking SMB send meets `TIF_NOTIFY_SIGNAL`. This makes
`signal_pending()` ignore that bit for the duration of `sock_sendmsg()`,
which is what lets the send finish.

Verification:
- [Phase 1] Parsed subject and tags from upstream `d0ae35565f5d`: Acked-
  by Paulo Alcantara, Reviewed-by Oleg Nesterov, Link to v2 patch 4/5;
  no Fixes, Reported-by, Tested-by, or Cc: stable.
- [Phase 1] Body describes partial-send reconnect and replacement of
  `00be6f26a2a7`.
- [Phase 2] Diff is `fs/smb/client/transport.c` only, `smb_send_kvec()`,
  +4/−9; drops `linux/task_work.h`.
- [Phase 2] `git apply --check` of `d0ae35565f5d` succeeded, hunk at
  line 170, offset −1.
- [Phase 2] Read `signal_pending()` (`include/linux/sched/signal.h`):
  `TIF_NOTIFY_SIGNAL` is ignored when `PF_NO_NOTIFY_SIGNAL` is set;
  `TIF_SIGPENDING` is not.
- [Phase 2] Read `sk_stream_wait_memory()`: `signal_pending()` returns
  `-EINTR` via `sock_intr_errno()` before sleeping. `sock_intr_errno()`
  yields `-EINTR` unless the timeout is `MAX_SCHEDULE_TIMEOUT`.
- [Phase 2] Read `__smb_send_rqst()`: incomplete send plus
  `signal_pending()` forces `-ERESTARTSYS`, then `rc < 0 && rc != -EINTR
  && rc != -EAGAIN` logs and calls `cifs_signal_cifsd_for_reconnect()`.
- [Phase 3] `git merge-base --is-ancestor 00be6f26a2a7 HEAD` is true.
  Blame of the retry lines is that commit. Its message quotes `Error
  -512` with QEMU/io_uring.
- [Phase 3] `git merge-base --is-ancestor d0ae35565f5d HEAD` is false.
  Upstream parents: `22b7f491be8f` → `a58d647acfdc` → `7ac8d57a436c` →
  `d0ae35565f5d` → `5c0985dd3c32`, on top of 7.3-rc1.
- [Phase 3] Helper in this tree is `f750c60b24ee`
  (`PF_NO_NOTIFY_SIGNAL`, `no_notify_signal_save()`,
  `DEFINE_LOCK_GUARD_0(no_notify_signal)`). `git describe HEAD` is
  `v7.3.6`.
- [Phase 4] `b4 dig -c d0ae35565f5d` found the v2 thread. `b4 dig -a`:
  v1 was the helper only; v2 is the committed series. `b4 dig -w`: Oleg,
  Jens Axboe, Steve French, Paulo, linux-cifs. Mbox: Oleg Reviewed-by
  for patches 1–2 and 4–5, no NAK. Patches 1, 2, and 5 have Cc: stable;
  patch 4 does not.
- [Phase 4] UNVERIFIED: lore stable archive fetch returned HTTP 403, so
  no separate stable-list discussion was read.
- [Phase 5] Callers of `smb_send_kvec()`: three in `__smb_send_rqst()`,
  one in `connect.c`. `task_work.h` is used only for the check this
  patch removes.
- [Phase 5] `klp_send_signals()` calls `set_notify_signal()` without
  `task_work_add()`. `kthread_stop()` sets `TIF_NOTIFY_SIGNAL` directly.
  `task_work_add(TWA_SIGNAL)` both queues work and sets the bit.
- [Phase 6] `connect.c` sets `sk_sndtimeo = 5 * HZ`. Coredump and pid-
  namespace already use `guard(no_notify_signal)`.
- [Phase 8] Failure mode verified in code as `-ERESTARTSYS` (−512) plus
  `cifs_signal_cifsd_for_reconnect()`, matching the 2025 report. Not an
  oops.

**YES**

 fs/smb/client/transport.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index a94b672a7a91d..91e960ef057a2 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -22,7 +22,6 @@
 #include <linux/mempool.h>
 #include <linux/sched/signal.h>
 #include <linux/task_io_accounting_ops.h>
-#include <linux/task_work.h>
 #include "cifsglob.h"
 #include "cifsproto.h"
 #include "cifs_debug.h"
@@ -171,15 +170,11 @@ smb_send_kvec(struct TCP_Server_Info *server, struct msghdr *smb_msg,
 		 * after the retries we will kill the socket and
 		 * reconnect which may clear the network problem.
 		 *
-		 * Even if regular signals are masked, EINTR might be
-		 * propagated from sk_stream_wait_memory() to here when
-		 * TIF_NOTIFY_SIGNAL is used for task work. For example,
-		 * certain io_uring completions will use that. Treat
-		 * having EINTR with pending task work the same as EAGAIN
-		 * to avoid unnecessary reconnects.
+		 * Task work must not abort the send, see signal_pending().
 		 */
-		rc = sock_sendmsg(ssocket, smb_msg);
-		if (rc == -EAGAIN || unlikely(rc == -EINTR && task_work_pending(current))) {
+		scoped_guard(no_notify_signal)
+			rc = sock_sendmsg(ssocket, smb_msg);
+		if (rc == -EAGAIN) {
 			retries++;
 			if (retries >= 14 ||
 			    (!server->noblocksnd && (retries > 2))) {
-- 
2.53.0

