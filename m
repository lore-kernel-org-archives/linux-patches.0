Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873542;
	b=XG+KfB6Dk1gESWTzYvB3kXGyMtkMRQsTCEvQgKLXOG2PT3EX8bjZdMWBw4BG0l0YseLU
	 v6Vv2AVkCPI3kQiENwL8486U2Ut7PSyl20jTDgqPel/0ekbW4hSgC+y2IrsXH2NST4gEZ
	 xv0TVDv41ZUjiWjiocqAbrAV7zsEZCBqgnaTGGxTCk8eLcS/sgWn6XWPeKXjH9hr+SBpH
	 ZNFfb8V6JDce9Fallv41XS4PgTs0cRR9vo0sad2NQmrbJXjNFCqwuKr/vsZIrhjIvTfRr
	 i33InnNxM9j4hiOVVoPl1cMCQuxDeXFe003e4M2r0NigNFAGbTi6/ntjdH39BooyzNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873542;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OeMU75UGGbsB77LR0dRIhaG/BxsV2qJ1g4Ecka5V4/w=;
	b=0cHpBpv0Jg7k1YXlKukxnppnw4wH3ou2cJqeIcUAZcK4jlneMIww9UPQFJ2XeQlAKw4Y
	 x6iBa6PhYf3ZEEhsRmiwjPmNxPjSZ9EHkj4DIgQioFcrhcgfMS21AZFK9eUz76SmYa+Ur
	 k36yyEm6boMWUKuunKh7VjVR46VUYekvo8b9mOmgp8hQroKuLx0YtwTQOTI11xYnuuoy0
	 QI9l7mV2bcYvKVChy9+YVUTlPqqW5dGHwVLFFSsM3qJmKgAamqqjYkQR3f28RgGVuln6Y
	 OkRbclEdA0RDUt0w8IwDc3PkRhs4ugkbTrXazrgncJdak3Dv7UFORRCZWwzIJOrhAng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA3q04Dy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B08606C88A;
	Mon, 21 Dec 2026 17:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA3q04Dy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38DDF1F000DB;
	Mon, 21 Dec 2026 17:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873542;
	bh=OeMU75UGGbsB77LR0dRIhaG/BxsV2qJ1g4Ecka5V4/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aA3q04DyB6gRpJJSpcoBmLfOzPBSqkiucUptDVg3C06x8q0WXE43q5apgbk4Yfy60
	 GN5nFLKRn2yuxn5aoBhuoIGx6vAHO5mv7mDYPoqj9cHkqS3qbgJt8Zh0H3Z/A73mAM
	 J9O1MLEpMFAdiariVInBck5F/01dsrqQ5DLGe3/NMxJUvwXeWXXvSOaw1HLJwX2DAI
	 B2XdOHeMNt365OrtH924H9+0q3pbN0ljMOJ+TTYsl51VotbLYZKHcKzdvoqmILEsx7
	 S4/KBGoII/Dg/xclwBuC2H5v8YUF16Q82QAGsB/zClNBokA/OPbuW8IaVrY9Ziha2y
	 4EDgqE4NCcFhg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netfs: Add some functions to wrap the all-queued handling
Date: Mon, 21 Dec 2026 11:51:41 -0500
Message-ID: <20261221171316.1184659-186-sashal@kernel.org>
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

From: David Howells <dhowells@redhat.com>

[ Upstream commit 90ce99b47cebbf345865fceef138489afeaac732 ]

Add some helper functions to wrap the handling of the NETFS_RREQ_ALL_QUEUED
flag and to insert the appropriate barriers.  Also add an
smb_mb__after_atomic() after the set_bit() to make sure stuff after the
set_bit() in the same thread doesn't get ordered before.

Signed-off-by: David Howells <dhowells@redhat.com>
Link: https://patch.msgid.link/20260909072105.1663687-8-dhowells@redhat.com
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
cc: netfs@lists.linux.dev
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `90ce99b47ceb` to **v7.3.6**. This tree has a missing memory
barrier between setting `NETFS_RREQ_ALL_QUEUED` and checking whether the
collector needs a final wakeup. I verified the difference in arm64
machine code at both affected conditional-wakeup sites. The patch
applies cleanly and builds on x86-64 and arm64. I did not reproduce a
hung request at runtime.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem:** netfs. **Verb:** Add. The stated intent is to
centralize access to `ALL_QUEUED` and enforce its ordering. |
| 1.2 | `Signed-off-by: David Howells <dhowells@redhat.com>` · `Link:
https://patch.msgid.link/20260909072105.1663687-8-dhowells@redhat.com` ·
`Reviewed-by: Paulo Alcantara <pc@manguebit.org>` · `cc:
netfs@lists.linux.dev` · `cc: linux-fsdevel@vger.kernel.org` · `Signed-
off-by: Christian Brauner (Amutable) <brauner@kernel.org>`. No `Fixes`,
`Reported-by`, `Tested-by`, `Acked-by` or stable Cc appears. |
| 1.3 | The author identifies the ordering defect explicitly. Operations
following `set_bit()` can move before it. The body gives no crash trace,
affected release, reproducer or observed symptom.
`smb_mb__after_atomic()` is a typo in the message. The code uses
`smp_mb__after_atomic()`. |
| 1.4 | **The helper conversion contains a substantive fix.** The
previous `smp_wmb()` orders earlier list writes before the flag. The new
barrier also orders the flag update before a *later load*, including the
queue inspection that decides whether to wake the collector. [Original
submission](https://lists.openwall.net/linux-kernel/2026/09/09/616) |

## Phase 2 — Diff analysis

**2.1 Record:** Ten files, 36 insertions and 30 deletions. The change
covers one request-completion protocol, with ten setter calls and three
query calls.

**2.2 Record:** The table covers each changed path. File names without a
directory are under `fs/netfs/`.

| File | +/− | Function and behavior change |
|---|---:|---|
| `buffered_read.c` | 3/6 | `netfs_read_to_pagecache()` publishes the
flag through the new setter before issuing the final slice, and before
waking the collector on an early exit. |
| `direct_read.c` | 3/6 | `netfs_dispatch_unbuffered_reads()` makes the
same change on final dispatch and early exit. |
| `internal.h` | 20/0 | Adds `netfs_all_subreqs_queued()` with
`smp_wmb()`, `set_bit()`, `smp_mb__after_atomic()` and a trace call.
Adds `netfs_are_all_subreqs_queued()` with `test_bit_acquire()`. |
| `misc.c` | 1/1 | `netfs_collect_in_app()` upgrades its plain flag test
to acquire. Its initial list lookup still precedes the test. |
| `read_collect.c` | 1/3 | `netfs_read_collection()` replaces the plain
flag test and subsequent `smp_rmb()` with an acquire test before the
final empty-list check. |
| `read_pgpriv2.c` | 1/2 | `netfs_pgpriv2_end_copy_to_cache()` now
orders the flag update before `list_empty_careful()` decides whether to
wake the cache-write collector. |
| `read_single.c` | 3/6 | `netfs_single_dispatch_read()` uses the setter
for server reads, cache reads and cancellation. |
| `write_collect.c` | 1/2 | `netfs_write_collection()` uses the acquire
test before examining active streams for outstanding subrequests. |
| `write_issue.c` | 2/4 | `netfs_end_issue_write()` orders publication
before the `needs_poke` decision. `netfs_writeback_single()` uses the
setter before its unconditional wake. |
| `include/trace/events/netfs.h` | 1/0 | Adds the `ALL-Q` reason to the
existing `netfs_rreq` trace event. |

**2.3 Record:** This is a synchronization bug. The issuer can observe a
still-nonempty list and skip the wake. Meanwhile, the collector can
drain the last entry, observe `ALL_QUEUED` clear, and return with the
request still in progress. Once the last subrequest has completed, there
may be no further completion to schedule the collector. The patch
removes the issuer-side store-to-load reordering that permits this
missed handoff. [Issuer](/home/sasha/linux-
cve/fs/netfs/write_issue.c:524) · [Cache-copy issuer](/home/sasha/linux-
cve/fs/netfs/read_pgpriv2.c:153) · [Collector completion
gate](/home/sasha/linux-cve/fs/netfs/write_collect.c:370)

**2.4 Record:** The barrier is immediately after the unordered atomic
operation, as specified by the kernel’s atomic API. No new lock,
allocation or error path is introduced. The costs are a barrier at end
of issuance and a trace call. Prepending the trace reason also shifts
existing numeric reason values, which matters to consumers that hard-
code them. [Atomic bit operations](/home/sasha/linux-
cve/Documentation/atomic_bitops.txt:53) · [Post-atomic barrier
semantics](/home/sasha/linux-cve/Documentation/atomic_t.txt:192) ·
[Trace encoding](/home/sasha/linux-cve/include/trace/events/netfs.h:254)

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame identifies two origins for the conditional-wakeup code.
`1ca4169c391c`, first in v6.12, introduced the write issuer’s
`needs_poke` check. `89635eae076c`, first in v6.16, introduced the
cache-copy empty-list check. Both are ancestors of local `HEAD`. Read-
side publication and collection also trace to `e2d46f2ec332`, with later
adjustments in `6f0f7ac1915a`. |
| 3.2 | There is no `Fixes:` target. I inspected both wakeup commits
directly. `1ca4169c391c` explains why a drained queue can leave
`IN_PROGRESS` set indefinitely. The diff of `89635eae076c` confirms that
its added wake is conditional. |
| 3.3 | Local history includes `da8cf4bd4587`, which repaired the in-app
DIO completion decision, and `ba6a9f6533c7`, which made writethrough use
offloaded collection. Both matter to understanding the local code. The
candidate was submitted as patch 7/8. |
| 3.4 | `MAINTAINERS` lists both David Howells and reviewer Paulo
Alcantara as netfs maintainers. The path-limited author history also
shows Howells’s work on read progress, readahead synchronization and
subrequest lifetimes. [Netfs maintainers](/home/sasha/linux-
cve/MAINTAINERS:10112) |
| 3.5 | No functional prerequisite from patches 1–6 is needed here. The
local tree already has the atomic primitives, trace infrastructure,
stream lists and collector functions. Applying and compiling patch 7
alone verified this independently of the series order. |

## Phase 4 — Mailing-list and external research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the patch by exact patch ID. It found v12 and
v13 of the split series. I compared both submissions. **v12 lacked the
post-atomic barrier.** The v13 cover letter says Howells added it after
Sashiko raised the issue. The review identifies the two conditional-
wakeup sites and the potential indefinite I/O wait. v13 was the latest
matching revision found. Its thread contained no objection or stable
nomination for patch 7. [v13 cover
letter](https://lists.openwall.net/linux-kernel/2026/09/09/606) · [v12
review](https://sashiko.dev/#/review/159417) |
| 4.2 | `b4 dig -w` confirmed that Brauner, Alcantara, netfs, linux-
fsdevel and several client-filesystem lists received the patch.
Alcantara’s `Reviewed-by` is present in both revisions. Brauner
acknowledged applying the series to his VFS branch. [Submission and
recipients](https://lists.openwall.net/linux-kernel/2026/09/09/616) |
| 4.3 | The candidate links to its submission. A related historical
report from Max Kellermann documents writes hanging on Ceph with
CacheFiles and outages in hosting clusters. It establishes the
operational impact of a lost completion in this area. Attribution of
that incident to this particular missing barrier is **unverified**.
[Original user report](https://lore.kernel.org/r/CAKPOu+8z_ijTLHdiCYGU_U
k7yYD=shxyGLwfe-L7AV3DhebS3w@mail.gmail.com/) |
| 4.4 | The cover letter calls this a preparatory series split from a
larger v11. Other patches change offset types, remove writethrough,
adjust tracing and make `PG_private_2` support opt-in. The local
standalone build confirms that these changes can be omitted. [Series
cover letter](https://lists.openwall.net/linux-kernel/2026/09/09/606) |
| 4.5 | The stable-list exact-subject query returned no match for the
candidate. A separate query found the earlier cache-write completion fix
and its stable-list posting. I found no stable-specific technical
objection to this candidate. [Earlier stable discussion](https://lore.ke
rnel.org/stable/20250722134347.213935942@linuxfoundation.org/) |

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The diff modifies nine existing functions and adds two inline
helpers, identified in Phase 2. |
| 5.2 | `netfs_read_to_pagecache()` is called by readahead, read-folio,
gap-read and two write-preparation paths. `netfs_unbuffered_read()`
calls the direct dispatcher. `netfs_read_single()` calls the single-read
dispatcher. The in-app collector is called by the completion and pause
wait loops. Read and write collection run from their workers or as
callbacks in those loops. Read completion calls the cache-copy
finalizer. `netfs_writepages()` and `netfs_end_writethrough()` call
`netfs_end_issue_write()`. AFS directory and symlink writeback call
`netfs_writeback_single()`. |
| 5.3 | The decisive callees are `netfs_issue_write()`, which returns
immediately when there is no constructed subrequest, and
`netfs_wake_collector()`, which queues offloaded collection or wakes the
request wait queue. The write collector removes completed entries and
clears `IN_PROGRESS` only after passing the final completion gate.
[Issue path](/home/sasha/linux-cve/fs/netfs/write_issue.c:262) · [Wake
path](/home/sasha/linux-cve/fs/netfs/misc.c:339) ·
[Completion](/home/sasha/linux-cve/fs/netfs/write_collect.c:408) |
| 5.4 | A concrete userspace path is an AFS buffered synchronous write.
Its file operation calls `netfs_file_write_iter()`, which reaches
`netfs_perform_write()`. `IOCB_SYNC` or `IOCB_DSYNC` selects
writethrough. `netfs_end_writethrough()` invokes the conditional-wake
issuer and a synchronous caller then waits for completion. **Ordinary
`netfs_writepages()` has an additional unconditional wake.** The
writethrough caller and cache-copy finalizer are the stronger evidence
for this checkout. [AFS file operation](/home/sasha/linux-
cve/fs/afs/file.c:39) · [Writethrough selection](/home/sasha/linux-
cve/fs/netfs/buffered_write.c:109) · [Synchronous
wait](/home/sasha/linux-cve/fs/netfs/write_issue.c:703) · [Ordinary
writeback](/home/sasha/linux-cve/fs/netfs/write_issue.c:593) |
| 5.5 | Nearby `netfs_subreq_clear_in_progress()` already places
`smp_mb__after_atomic()` between changing a completion flag and testing
whether to wake the collector. The read and write collectors also
already use acquire helpers for their `IN_PROGRESS` checks. [Sibling
wakeup protocol](/home/sasha/linux-cve/fs/netfs/misc.c:354) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
matching Makefile version is 7.3.6. All ten target files and all
thirteen flag access sites are present. Both conditional-wakeup sites
lack the post-atomic barrier. |
| 6.2 | `git apply --check --verbose` succeeded on the unmodified local
files. Some hunks moved, including a 102-line offset in `write_issue.c`.
No edits or prerequisite cherry-picks were required. |
| 6.3 | Path-limited history found the earlier wakeup, flag-placement
and DIO fixes. Inspection of the current source and baseline arm64
objects confirmed that those changes leave the issuer-side ordering gap
in place. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT.** `fs/netfs` supplies shared I/O code to network
filesystem clients. AFS, 9p, Ceph and SMB select `NETFS_SUPPORT`. Ceph
explicitly enables the `PG_private_2` request behavior involved in the
cache-copy path. [Netfs configuration](/home/sasha/linux-
cve/fs/netfs/Kconfig:3) · [Ceph request
initialization](/home/sasha/linux-cve/fs/ceph/addr.c:483) |
| 7.2 | The latest 20 local netfs commits show active maintenance,
including fixes for read progress, short reads, readahead
synchronization and writeback error handling. Blame establishes that the
conditional-wakeup code itself predates this release. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure is filesystem- and configuration-specific. Verified
examples are buffered synchronous writes through AFS and offloaded
cache-copy requests through Ceph with caching active. |
| 8.2 | The timing condition is that the final subrequest completes and
the collector drains it around the issuer’s publication of `ALL_QUEUED`.
An ordinary user with file access can enter the affected I/O path. The
frequency of the missed wake on production hardware is unverified. |
| 8.3 | **HIGH** for affected I/O. A missed final wake can leave the
request in progress and a synchronous task waiting indefinitely. The
local wait loop uses `TASK_UNINTERRUPTIBLE`. There is no candidate-
specific evidence of corruption, privilege escalation or a system-wide
lockup. [Request wait loop](/home/sasha/linux-cve/fs/netfs/misc.c:453) |
| 8.4 | **High benefit for affected requests, low backport risk.** The
patch supplies a required ordering edge at final publication and
preserves the existing completion decisions. The costs are the stronger
ordering and the trace change. Performance impact was not measured. |

## Phase 9 — Stable criteria and decision

**9.1 Record:** The evidence for backporting is the reachable
conditional wake, the collector’s verified early return, the review-
driven barrier correction, clean application and successful builds. The
reservations are the ten-file footprint, trace ordinal change and
absence of an end-to-end runtime test. The earlier Ceph report is
corroborating history only. The local decision rests on the code and its
generated ordering.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The primitive provides the
required issuer ordering. Before-and-after arm64 disassembly verifies
the new fence at both conditional-wakeup sites. Build and instruction-
level testing passed. Runtime incidence remains unverified. |
| Fixes a real user-reachable bug | **PASS** | A reachable issuer uses
an unordered flag update before deciding whether the last wake is
necessary. |
| Important issue | **PASS** | Losing the final wake can strand I/O
indefinitely. |
| Small and contained | **PASS** | One flag protocol, +36/−30. The
default three-context diff has 156 hunk lines. The identical change with
one context line has 98 and also passes `git apply --check`. |
| No new feature or public API | **PASS** | Two private helpers and a
reason in an existing diagnostic event. |
| Applies to this tree | **PASS** | Clean application and standalone
builds against v7.3.6. |

**9.3 Record:** No device-ID, quirk, device-tree, build or documentation
exception applies. This qualifies as a synchronization fix.

**9.4 Record:** The local tree benefits from the candidate on its own.
The other seven patches in the submission are unnecessary for this
backport.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject with a path-limited Git search. Read the
commit object and compared its body and trailers with the matched
submission. |
| 2 | Read every hunk and checked `--numstat`, the setter/query call
counts, atomic-bitops documentation and trace-enum definition. These
establish the inventory, ordering change and trace ordinal effect. |
| 3 | Ran line-limited blame on all ten files. Read the wakeup and
related fix commits, checked ancestry against `HEAD` and adjacent
release tags, and inspected file history, author history and
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w` and `-m`. Read the v12 and v13
messages, cover letter, replies, Sashiko review and historical reporter
email. Direct archive web requests failed, but `b4` retrieved the
messages and public-inbox queries returned the stable-list results
recorded above. |
| 5 | Traced callers and callees through VFS, AFS, Ceph, netfs dispatch,
wait loops and workqueue initialization. Checked the conditional and
unconditional wakes separately. |
| 6 | Verified the release with Git and the Makefile. Compared the
candidate parent with local files, inspected related local fixes, and
checked application with both three-line and one-line context. Built all
eight modified C files plus the trace-defining `main.o` with the local
x86-64 SMP tracing configuration. Confirmed all nine objects used the
patched trace header. Built the arm64 netfs subsystem, including a
configuration with Ceph, FS-Cache and CacheFiles enabled. |
| 7 | Inspected client Kconfig selections, Ceph request initialization
and the latest 20 path-limited netfs commits. |
| 8 | Built baseline and patched arm64 objects. At both
`netfs_end_issue_write()` and `netfs_pgpriv2_end_copy_to_cache()`, the
baseline lacked a full fence after the bit update. The patched code
emits `dmb ish` before the subsequent loads on both arm64 atomic
implementation paths. Checked the collector’s return and the waiter’s
sleep state in local source. |
| 9 | Checked the local stable rules, counted context-inclusive hunk
lines and verified that the reviewed files in the checkout had no
tracked changes. **Unverified:** runtime reproduction, field frequency,
performance cost and attribution of the historical outage to this
precise barrier omission. |

**YES**

 fs/netfs/buffered_read.c     |  9 +++------
 fs/netfs/direct_read.c       |  9 +++------
 fs/netfs/internal.h          | 20 ++++++++++++++++++++
 fs/netfs/misc.c              |  2 +-
 fs/netfs/read_collect.c      |  4 +---
 fs/netfs/read_pgpriv2.c      |  3 +--
 fs/netfs/read_single.c       |  9 +++------
 fs/netfs/write_collect.c     |  3 +--
 fs/netfs/write_issue.c       |  6 ++----
 include/trace/events/netfs.h |  1 +
 10 files changed, 36 insertions(+), 30 deletions(-)

diff --git a/fs/netfs/buffered_read.c b/fs/netfs/buffered_read.c
index e6506942aeda1..0b1ea39331aee 100644
--- a/fs/netfs/buffered_read.c
+++ b/fs/netfs/buffered_read.c
@@ -355,10 +355,8 @@ static void netfs_read_to_pagecache(struct netfs_io_request *rreq)
 		}
 		start += slice;
 		size -= slice;
-		if (size <= 0) {
-			smp_wmb(); /* Write lists before ALL_QUEUED. */
-			set_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags);
-		}
+		if (size <= 0)
+			netfs_all_subreqs_queued(rreq);
 
 		if (fq) {
 			/* See if the cache indicated this should be cached. */
@@ -378,8 +376,7 @@ static void netfs_read_to_pagecache(struct netfs_io_request *rreq)
 	} while (size > 0);
 
 	if (unlikely(size > 0)) {
-		smp_wmb(); /* Write lists before ALL_QUEUED. */
-		set_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags);
+		netfs_all_subreqs_queued(rreq);
 		netfs_wake_collector(rreq);
 	}
 
diff --git a/fs/netfs/direct_read.c b/fs/netfs/direct_read.c
index 6a8fb0d55e040..f2d68bc82ff2b 100644
--- a/fs/netfs/direct_read.c
+++ b/fs/netfs/direct_read.c
@@ -84,10 +84,8 @@ static void netfs_dispatch_unbuffered_reads(struct netfs_io_request *rreq)
 		size -= slice;
 		start += slice;
 		rreq->submitted += slice;
-		if (size <= 0) {
-			smp_wmb(); /* Write lists before ALL_QUEUED. */
-			set_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags);
-		}
+		if (size <= 0)
+			netfs_all_subreqs_queued(rreq);
 
 		rreq->netfs_ops->issue_read(subreq);
 
@@ -99,8 +97,7 @@ static void netfs_dispatch_unbuffered_reads(struct netfs_io_request *rreq)
 	} while (size > 0);
 
 	if (unlikely(size > 0)) {
-		smp_wmb(); /* Write lists before ALL_QUEUED. */
-		set_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags);
+		netfs_all_subreqs_queued(rreq);
 		netfs_wake_collector(rreq);
 	}
 }
diff --git a/fs/netfs/internal.h b/fs/netfs/internal.h
index 947dbf4c538dd..13373c1dab478 100644
--- a/fs/netfs/internal.h
+++ b/fs/netfs/internal.h
@@ -322,6 +322,26 @@ static inline bool netfs_check_subreq_in_progress(const struct netfs_io_subreque
 	return test_bit_acquire(NETFS_SREQ_IN_PROGRESS, &subreq->flags);
 }
 
+/*
+ * Indicate that we've generated and queued all the subrequests we're going to.
+ */
+static inline void netfs_all_subreqs_queued(struct netfs_io_request *rreq)
+{
+	smp_wmb(); /* Write lists before ALL_QUEUED. */
+	set_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags);
+	smp_mb__after_atomic();
+	trace_netfs_rreq(rreq, netfs_rreq_trace_all_queued);
+}
+
+/*
+ * Query if all subrequests are queued.
+ */
+static inline bool netfs_are_all_subreqs_queued(const struct netfs_io_request *rreq)
+{
+	/* Read lists after ALL_QUEUED. */
+	return test_bit_acquire(NETFS_RREQ_ALL_QUEUED, &rreq->flags);
+}
+
 /*
  * fscache-cache.c
  */
diff --git a/fs/netfs/misc.c b/fs/netfs/misc.c
index 523057390d6f4..d73c7b332c2ae 100644
--- a/fs/netfs/misc.c
+++ b/fs/netfs/misc.c
@@ -425,7 +425,7 @@ static int netfs_collect_in_app(struct netfs_io_request *rreq,
 			need_collect = true;
 			break;
 		}
-		if (subreq || !test_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags))
+		if (subreq || !netfs_are_all_subreqs_queued(rreq))
 			done = false;
 	}
 
diff --git a/fs/netfs/read_collect.c b/fs/netfs/read_collect.c
index c5bfaf2c6f259..e2bc72764e1ad 100644
--- a/fs/netfs/read_collect.c
+++ b/fs/netfs/read_collect.c
@@ -491,10 +491,8 @@ bool netfs_read_collection(struct netfs_io_request *rreq)
 	/* We're done when the app thread has finished posting subreqs and the
 	 * queue is empty.
 	 */
-	if (!test_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags))
+	if (!netfs_are_all_subreqs_queued(rreq))
 		return false;
-	smp_rmb(); /* Read ALL_QUEUED before subreq lists. */
-
 	if (!list_empty(&stream->subrequests))
 		return false;
 
diff --git a/fs/netfs/read_pgpriv2.c b/fs/netfs/read_pgpriv2.c
index a4b7bb88cbdb6..689001ff6519a 100644
--- a/fs/netfs/read_pgpriv2.c
+++ b/fs/netfs/read_pgpriv2.c
@@ -158,8 +158,7 @@ void netfs_pgpriv2_end_copy_to_cache(struct netfs_io_request *rreq)
 		return;
 
 	netfs_issue_write(creq, &creq->io_streams[1]);
-	smp_wmb(); /* Write lists before ALL_QUEUED. */
-	set_bit(NETFS_RREQ_ALL_QUEUED, &creq->flags);
+	netfs_all_subreqs_queued(creq);
 	trace_netfs_rreq(rreq, netfs_rreq_trace_end_copy_to_cache);
 	if (list_empty_careful(&creq->io_streams[1].subrequests))
 		netfs_wake_collector(creq);
diff --git a/fs/netfs/read_single.c b/fs/netfs/read_single.c
index de67ac41548d1..ccb5fc809d993 100644
--- a/fs/netfs/read_single.c
+++ b/fs/netfs/read_single.c
@@ -113,14 +113,12 @@ static int netfs_single_dispatch_read(struct netfs_io_request *rreq)
 				goto cancel;
 		}
 
-		smp_wmb(); /* Write lists before ALL_QUEUED. */
-		set_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags);
+		netfs_all_subreqs_queued(rreq);
 		rreq->netfs_ops->issue_read(subreq);
 		rreq->submitted += subreq->len;
 		break;
 	case NETFS_READ_FROM_CACHE:
-		smp_wmb(); /* Write lists before ALL_QUEUED. */
-		set_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags);
+		netfs_all_subreqs_queued(rreq);
 		trace_netfs_sreq(subreq, netfs_sreq_trace_submit);
 		netfs_single_read_cache(rreq, subreq);
 		rreq->submitted += subreq->len;
@@ -136,8 +134,7 @@ static int netfs_single_dispatch_read(struct netfs_io_request *rreq)
 	return ret;
 cancel:
 	netfs_cancel_read(subreq, ret);
-	smp_wmb(); /* Write lists before ALL_QUEUED. */
-	set_bit(NETFS_RREQ_ALL_QUEUED, &rreq->flags);
+	netfs_all_subreqs_queued(rreq);
 	netfs_wake_collector(rreq);
 	return ret;
 }
diff --git a/fs/netfs/write_collect.c b/fs/netfs/write_collect.c
index 210eb8f3958d7..aebe0a98c10a5 100644
--- a/fs/netfs/write_collect.c
+++ b/fs/netfs/write_collect.c
@@ -372,9 +372,8 @@ bool netfs_write_collection(struct netfs_io_request *wreq)
 	/* We're done when the app thread has finished posting subreqs and all
 	 * the queues in all the streams are empty.
 	 */
-	if (!test_bit(NETFS_RREQ_ALL_QUEUED, &wreq->flags))
+	if (!netfs_are_all_subreqs_queued(wreq))
 		return false;
-	smp_rmb(); /* Read ALL_QUEUED before lists. */
 
 	transferred = LONG_MAX;
 	for (s = 0; s < NR_IO_STREAMS; s++) {
diff --git a/fs/netfs/write_issue.c b/fs/netfs/write_issue.c
index d3d61bd309cd9..3546e1e0fdba7 100644
--- a/fs/netfs/write_issue.c
+++ b/fs/netfs/write_issue.c
@@ -527,8 +527,7 @@ static void netfs_end_issue_write(struct netfs_io_request *wreq)
 {
 	bool needs_poke = true;
 
-	smp_wmb(); /* Write subreq lists before ALL_QUEUED. */
-	set_bit(NETFS_RREQ_ALL_QUEUED, &wreq->flags);
+	netfs_all_subreqs_queued(wreq);
 
 	for (int s = 0; s < NR_IO_STREAMS; s++) {
 		struct netfs_io_stream *stream = &wreq->io_streams[s];
@@ -893,8 +892,7 @@ int netfs_writeback_single(struct address_space *mapping,
 stop:
 	for (int s = 0; s < NR_IO_STREAMS; s++)
 		netfs_issue_write(wreq, &wreq->io_streams[s]);
-	smp_wmb(); /* Write lists before ALL_QUEUED. */
-	set_bit(NETFS_RREQ_ALL_QUEUED, &wreq->flags);
+	netfs_all_subreqs_queued(wreq);
 
 	netfs_wake_collector(wreq);
 
diff --git a/include/trace/events/netfs.h b/include/trace/events/netfs.h
index 3fec3e8f91c85..6a5b0622b6f5a 100644
--- a/include/trace/events/netfs.h
+++ b/include/trace/events/netfs.h
@@ -49,6 +49,7 @@
 	E_(NETFS_PGPRIV2_COPY_TO_CACHE,		"2C")
 
 #define netfs_rreq_traces					\
+	EM(netfs_rreq_trace_all_queued,		"ALL-Q  ")	\
 	EM(netfs_rreq_trace_assess,		"ASSESS ")	\
 	EM(netfs_rreq_trace_collect,		"COLLECT")	\
 	EM(netfs_rreq_trace_complete,		"COMPLET")	\
-- 
2.53.0

