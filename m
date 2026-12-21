Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874928;
	b=ARiZLnS1eYGCY4t2HtwzYWUye3sBY+un//IYjzUkow7EiSnW/gROgL6WG/YtbVWrjEu3
	 cLlfYofG/T3384SAq50Qxcu8W+8drpf16GxmQTrPUXyIBasJ0HofrkcI0a37+3T9cSsok
	 iEiHLj8fesQhOLFTE5lpMfhLtZGdVBRPAVHF8gAO/rWFJeC+cwuvNSWKiuZNyjqrtUX2E
	 jDJGLqEVCFNU+ZPdoOdhyF+/5pvwlEwXBptJVy3ATLClamonDXMRYn2AthyNH5HgXjuZU
	 GRsktDdUq340vf0u2CXaL1utRxYNOn1lFuYLdnePASRPJwugD9WnrivwULWyQpQ1J6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=zc1NdvY0OTZAxhTo6NQ1UV6UkaUu+iODkuyfI7vMLRg=;
	b=RYUL2AivYUgtC/hqt8AroP5YGaw2zM2xq4kTKe1JEX63/KDk/VdeFVAKvtV9IkR/QoSd
	 C6mY9T+w+NS+Pa+NhFdZVAJHyQsxbCtJCBAW3wWprybRN+fLqrEADyNi8Snlp/iOhAftM
	 r2mdDReX2O71afqSo68SAezR8w5RyMzQSj0sfoq6qBRraBCQFKTJFHYLBoPGC8+zSsltg
	 vNXEzowXm0eFPuSL96dNN3eIivQQIdh7eephhYvi0HxexTsY3WTYH/7Vf30/Q/ZNRDx0G
	 xbAl47EMhVXzRj8lNFq88RrkdtPk7oypsLqu1r4vXWNlOfy0m+O9Sa58Kvhbge9bPbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcl81QNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EB460C218C;
	Mon, 21 Dec 2026 17:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcl81QNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57B371F000DA;
	Mon, 21 Dec 2026 17:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874928;
	bh=zc1NdvY0OTZAxhTo6NQ1UV6UkaUu+iODkuyfI7vMLRg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kcl81QNNYjWr/lr422OBarg+zF9gy8eR0IUylsiihbTJpydBl5ZvVevoxgRLY9V5N
	 l0N0RPt8q1frhYG39juPV/tHg4WKfa9VFZuHTislCRwxhCkMfEXUh/udBdfVxQY97/
	 62Oo0/VBhqdrqdPpUFOX8hYKfKfhhhn4c2rPEUpp7+rMWR+gKWCI3f0AaeEvXCQrB0
	 a0dD3ME3klFMEsHIkeLD4sgXZGGRrrRMHUZzrFPTtaKFjyTK146hAM2hFR+ve3WFNX
	 VZur+5C3WeR7BtIOYGeJMECNxECZPWM1WHwRULCoeT0UffNRHuFRz/evqgo7zIZf2B
	 JWuuT6S5qUZ0g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Breno Leitao <leitao@debian.org>,
	Oleg Nesterov <oleg@redhat.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	viro@zeniv.linux.org.uk,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] splice: pass a poll key when waking pipe readers and writers
Date: Mon, 21 Dec 2026 12:04:18 -0500
Message-ID: <20261221171316.1184659-943-sashal@kernel.org>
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

From: Breno Leitao <leitao@debian.org>

[ Upstream commit 5045900e1bc444192835838a4d1522288a755818 ]

wakeup_pipe_readers() and wakeup_pipe_writers() wake the pipe wait queues
with a NULL key.  ep_poll_callback() and pollwake() only filter on the
registered event mask when a key is supplied, so every epoll, poll() and
select() waiter on the pipe is woken, whether or not it asked for the
event that occurred.

anon_pipe_read() and anon_pipe_write() already pass EPOLLIN | EPOLLRDNORM
and EPOLLOUT | EPOLLWRNORM when waking the same wait queues.  Do the same
here.

This is not visible in common pipe use: ordinary pipelines move data with
read()/write(), which already passes the key.

While here, both helpers open-code wq_has_sleeper(); use it instead.

Signed-off-by: Breno Leitao <leitao@debian.org>
Link: https://patch.msgid.link/20260916-b4-splice-poll-key-v2-1-da9ff83469c3@debian.org
Acked-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5045900e1bc4` to the checked-out Linux v7.3.6 tree
(`1a0388846138`).** A splice wakeup can be consumed by an
`EPOLLEXCLUSIVE` waiter that cannot use the event. The waiter that
actually requested readiness can then time out while the pipe remains
ready. I observed this for both readers and writers. The patch applies
cleanly and supplies the event masks that let the kernel wake the
interested waiter.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `splice`, action `pass`. The stated intent
  is to identify read and write readiness when waking a pipe wait queue.
- **1.2 Record:** The complete trailers are `Signed-off-by: Breno Leitao
  <leitao@debian.org>`, `Link:
  https://patch.msgid.link/20260916-b4-splice-poll-
  key-v2-1-da9ff83469c3@debian.org`, `Acked-by: Oleg Nesterov
  <oleg@redhat.com>`, and `Signed-off-by: Christian Brauner (Amutable)
  <brauner@kernel.org>`. There are no reporter, tester, `Fixes:`, or
  stable trailers. [Original
  submission](https://patch.msgid.link/20260916-b4-splice-poll-
  key-v2-1-da9ff83469c3@debian.org)
- **1.3 Record:** The author describes unnecessary wakeups. A `NULL` key
  bypasses event-mask filtering in epoll, poll, and select. Ordinary
  pipe reads and writes already supply the direction. The message gives
  no affected release, reproducer, or measured impact.
- **1.4 Record:** There is a correctness fix behind that description.
  With exclusive epoll waiters, waking the wrong waiter can exhaust the
  queue’s single wakeup before the matching waiter is visited. This
  finding comes from the local code and the runtime test below. [Epoll
  callback](/home/sasha/linux-cve/fs/eventpoll.c:1545) · [Wait-queue
  stopping condition](/home/sasha/linux-cve/kernel/sched/wait.c:112)

### Phase 2 — Diff

- **2.1 Record:** One file, `fs/splice.c`, with 6 insertions and 6
  deletions across two static helpers.
- **2.2 Record:** `wakeup_pipe_readers()` changes its `NULL` key to
  `EPOLLIN | EPOLLRDNORM`. `wakeup_pipe_writers()` changes its key to
  `EPOLLOUT | EPOLLWRNORM`. Both changes are on normal data-transfer
  paths. [Reader helper](/home/sasha/linux-cve/fs/splice.c:178) ·
  [Writer helper](/home/sasha/linux-cve/fs/splice.c:414)
- **2.3 Record:** The bug is wakeup selection. With a `NULL` key and a
  sleeping exclusive epoll instance, `ep_poll_callback()` can return `1`
  even for a nonmatching registration. The wait-queue walker then stops.
  With a directional key, the nonmatching exclusive callback returns
  `0`, allowing the walk to reach the matching registration. [Mask
  filter](/home/sasha/linux-cve/fs/eventpoll.c:1519) · [Zero-key
  case](/home/sasha/linux-cve/fs/eventpoll.c:1556)
- **2.4 Record:** Regression risk is low. Both wake macros request one
  exclusive wakeup in `TASK_INTERRUPTIBLE`. The local `wq_has_sleeper()`
  performs the same `smp_mb()` and `waitqueue_active()` check as the
  open-coded sequence. The isolated helper test also verified the queue,
  wake count, and `SIGIO` arguments in both directions. [Wait helpers
  and macros](/home/sasha/linux-cve/include/linux/wait.h:151)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the current split-queue wake calls to
  `0ddad21d3e99`, first present in v5.6. The unkeyed behavior goes back
  to the original splice implementation, `5274f052e7b3`, in v2.6.17. The
  exclusive-waiter consequence became possible with `df0108c5da56` in
  v4.5. That release had both the unkeyed splice helpers and the
  exclusive callback’s zero-key path.
- **3.2 Record:** There is no `Fixes:` target. I checked the introducing
  commits and release boundaries directly.
- **3.3 Record:** Recent local changes to `fs/splice.c` include
  `f84674a6ddb5` for a `tee()` retry and `9802608232a6` for file-
  position handling. Neither changes these helpers. The candidate was
  submitted as a single patch.
- **3.4 Record:** Breno Leitao is a prior pipe contributor. Local
  history includes `f7f4665dc520` on per-pipe page pools and
  `212ed884a1ae` on `anon_pipe_write()`. Christian Brauner is a listed
  VFS maintainer. [VFS maintainers](/home/sasha/linux-
  cve/MAINTAINERS:10061)
- **3.5 Record:** No prerequisite was identified. Both target queues,
  the keyed wake macro, the mask definitions, and `wq_has_sleeper()` are
  available in this checkout. The patched translation unit compiled
  against its headers.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the commit to v2 by patch ID and
  found v1 and v2. Oleg Nesterov acknowledged v1 and suggested
  `wq_has_sleeper()`. Breno incorporated that suggestion in v2.
  Christian Brauner recorded the upstream VFS application. Neither
  retrieved thread contains an objection or stable nomination. [Oleg’s
  review](https://lore.kernel.org/all/aqp2CcOnuVEeRV8L@redhat.com/) ·
  [V2 thread](https://lore.kernel.org/all/20260916-b4-splice-poll-
  key-v2-1-da9ff83469c3@debian.org/)
- **4.2 Record:** `b4 dig -w` identified Alexander Viro, Christian
  Brauner, Jan Kara, Mateusz Guzik’s `mjguzik@gmail.com` address, Oleg
  Nesterov, `linux-fsdevel`, `linux-kernel`, and Meta’s kernel team
  among the recipients. Oleg supplied the recorded acknowledgment.
- **4.3 Record:** The `Link:` points to the patch. Neither revision
  contains an independent user report or deployment count. The
  exclusive-waiter result below is from this review.
- **4.4 Record:** Breno separately submitted `b76721a82cbe`, which keys
  the writer wakeup after `pipe_resize_ring()`. That change affects
  `fs/pipe.c` and is independent of the splice helpers. [Resize
  submission](https://patch.msgid.link/20260916-pipe-resize-poll-
  key-v1-1-0f8f04f7dd5e@debian.org)
- **4.5 Record:** The stable-list search found an unrelated cachefiles
  patch using similar wording. I found no stable-specific discussion of
  this splice change. Direct archive-page requests failed, so this is a
  search result, not a claim of exhaustive coverage.

### Phase 5 — Code semantics

- **5.1 Record:** The modified functions are `wakeup_pipe_readers()` and
  `wakeup_pipe_writers()`.
- **5.2 Record:** The reader helper has four direct callers:
  `splice_file_to_pipe()`, `vmsplice_to_pipe()`,
  `splice_pipe_to_pipe()`, and `link_pipe()`. The writer helper also has
  four: `splice_from_pipe_next()`, `splice_from_pipe_end()`,
  `splice_to_socket()`, and `splice_pipe_to_pipe()`.
  `splice_to_socket()` calls it at two sites. [Transfer
  paths](/home/sasha/linux-cve/fs/splice.c:1280)
- **5.3 Record:** The helpers check for sleepers, invoke the
  interruptible wakeup, and call `kill_fasync()`. Ordinary blocking pipe
  reads and writes use a default wake function that ignores the poll
  key. Poll and epoll callbacks inspect it. [Default wake
  function](/home/sasha/linux-cve/kernel/sched/core.c:7628) · [Poll
  callback](/home/sasha/linux-cve/fs/select.c:208)
- **5.4 Record:** The tested path is `splice()` → `__do_splice()` →
  `do_splice()` → `splice_pipe_to_pipe()`. A successful transfer wakes
  readers of the destination. Consuming a source buffer can also wake
  writers of the source. `pipe_poll()` registers wait queues by file
  access mode, so a hangup-only registration can be on the same queue as
  a readiness registration. [Pipe-to-pipe wakeups](/home/sasha/linux-
  cve/fs/splice.c:1839) · [Pipe poll registration](/home/sasha/linux-
  cve/fs/pipe.c:734)
- **5.5 Record:** `anon_pipe_read()` and `anon_pipe_write()` already use
  the proposed masks. Last-endpoint close has a separate wake-all path
  for hangup and error transitions. [Ordinary read](/home/sasha/linux-
  cve/fs/pipe.c:475) · [Ordinary write](/home/sasha/linux-
  cve/fs/pipe.c:670) · [Pipe release](/home/sasha/linux-
  cve/fs/pipe.c:808)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe --exact-match HEAD` returned `v7.3.6`.
  Both unkeyed calls are present in the checked-out source.
- **6.2 Record:** `git apply --check --verbose` passed. The original
  diff also applied without adjustment to a temporary copy of
  `HEAD:fs/splice.c`. Both original and patched source compiled.
- **6.3 Record:** Local file history and direct inspection found no
  equivalent fix. The earlier splice wait rework, `472e5b056f00`,
  addressed a different wait race. Both helpers still pass `NULL` at
  this HEAD.

### Phase 7 — Subsystem

- **7.1 Record:** **CORE** — VFS pipe and splice infrastructure. Splice
  is built into the filesystem core. The exclusive epoll case requires
  `CONFIG_EPOLL`, which is enabled in the local configuration.
  [Filesystem build rules](/home/sasha/linux-cve/fs/Makefile:15) ·
  [Epoll configuration](/home/sasha/linux-cve/init/Kconfig:1912)
- **7.2 Record:** The last 20 local `fs/` commits show active
  maintenance, including the `tee()` retry. Blame dates the affected
  wake calls to 2019.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is applications that combine
  splice-family pipe transfers with event waiters. The demonstrated loss
  requires competing exclusive registrations.
- **8.2 Record:** I ran the test as UID 1000 with no effective
  capabilities on the running `7.3.4+deb14-amd64` host. Two epoll
  instances watched the same pipe endpoint. The first requested hangup
  and the second requested the relevant readiness event, both with
  `EPOLLEXCLUSIVE`. Both threads were confirmed asleep in
  `do_epoll_wait` before each transfer. Linux documents this flag
  combination. [epoll_ctl(2)](https://man7.org/linux/man-
  pages/man2/epoll_ctl.2.html)
- **8.3 Record:** **HIGH for the affected application.** The matching
  waiter can miss the only notification and remain asleep while it could
  make progress. The observed failure was a 280 ms timeout. An
  independent zero-timeout `poll()` confirmed readiness after every
  splice trial.

| Pipe transition | Splice trials delivering the matching event |
Ordinary read/write controls delivering it |
|---|---:|---:|
| Empty pipe received one byte → readable | 0 of 3 | 3 of 3 |
| Full pipe released one page → writable | 0 of 3 | 3 of 3 |

- **8.4 Record:** Benefit is high for the affected waiters and
  regression risk is low. The change fixes both demonstrated directions
  with established masks. Deployment frequency is unknown.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a reproducible
  missed event, the exact stopping condition in the target kernel, a
  clean application, and successful tests of both patched helpers. The
  limiting evidence is that the end-to-end test ran on the host kernel.
  The exact v7.3.6 source was compiled and tested in isolation with
  wakeup and `SIGIO` test doubles. A full patched v7.3.6 boot remains
  unverified.
- **9.2 Record:** The six requested stable criteria are assessed below.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:5)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Established masks, local
callback trace, compiled before/after helper tests, and runtime controls
|
| Fixes a real user-visible bug | PASS | The matching waiter timed out
with independently confirmed readiness |
| Important issue | PASS | A missed notification can stall an
application waiting for pipe I/O |
| Small and contained | PASS | Two static helpers in one file, +6/−6 |
| No new feature or API | PASS | Uses the existing poll-key wakeup
interface |
| Applies to this tree | PASS | Original diff applied cleanly and
patched source compiled |

- **9.3 Record:** No exception category is needed. The change qualifies
  as a functional bug fix.
- **9.4 Record:** Backport the upstream diff unchanged to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited upstream history and read the
full commit body and trailers with `git show`. |
| 2 | Inspected both hunks, `--numstat`, the wait macros, the barrier
implementation, and the exclusive wake-loop return condition. |
| 3 | Ran line-limited blame, inspected introducing commits, checked
release ancestry with `git merge-base --is-ancestor`, and searched file
and author history with path limits. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both revision threads
and searched for sibling patches and stable discussion. Direct web
fetches and the initial `lei` query were inconclusive. The `b4`
mailboxes supplied the review evidence. |
| 5 | Traced callers, callees, syscall entry points, wait registration,
readiness rechecks, and sibling wakeups in source. No semcode tool was
available. |
| 6 | Verified the exact tag, clean patch application, and absence of an
equivalent target change. Compiled both forms of `fs/splice.c`. The
isolated tests checked both queues, empty and active, including key,
task mode, exclusive count, and `SIGIO`. Both forms passed their
expected results and rejected the opposite key expectations. |
| 7 | Checked `MAINTAINERS`, `fs/Makefile`, Kconfig, the local
`.config`, and the last 20 local `fs/` commits. |
| 8 | Ran 12 bounded trials, checked both threads’ wait channels before
transfer, recorded the epoll results, and independently polled the pipe
afterward. |
| 9 | Compared those results with the checked-out stable rules.
Production incidence and end-to-end behavior on a booted patched v7.3.6
kernel remain unverified. |

**YES**

 fs/splice.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index facf72ca9c5eb..a4de1c28b5f77 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -177,9 +177,9 @@ static const struct pipe_buf_operations user_page_pipe_buf_ops = {
 
 static void wakeup_pipe_readers(struct pipe_inode_info *pipe)
 {
-	smp_mb();
-	if (waitqueue_active(&pipe->rd_wait))
-		wake_up_interruptible(&pipe->rd_wait);
+	if (wq_has_sleeper(&pipe->rd_wait))
+		wake_up_interruptible_poll(&pipe->rd_wait,
+					   EPOLLIN | EPOLLRDNORM);
 	kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 }
 
@@ -413,9 +413,9 @@ EXPORT_SYMBOL(nosteal_pipe_buf_ops);
 
 static void wakeup_pipe_writers(struct pipe_inode_info *pipe)
 {
-	smp_mb();
-	if (waitqueue_active(&pipe->wr_wait))
-		wake_up_interruptible(&pipe->wr_wait);
+	if (wq_has_sleeper(&pipe->wr_wait))
+		wake_up_interruptible_poll(&pipe->wr_wait,
+					   EPOLLOUT | EPOLLWRNORM);
 	kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 }
 
-- 
2.53.0

