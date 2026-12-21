Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873478;
	b=WKOFpDvMG2f44XfSrdoexD8B0qrfhUfrbKnuCAX6FaOZdFEZ500T/xVAt1ljLvj1BeeA
	 dOLOAPldj6Qe2clc6sYHHMXOPzIdq2gx1u/pkogFjWgww7h/sFYDIuMGbwaCbRUYtaFgA
	 /uCfTJP8Cz/uWwM6/G7dBIiwJY7TtnWow8+252Z+dRX/HBh3seiDVagDlpQlPwSzQYIH+
	 fhdvlQxj+nZnGlSn0FoSnBoUVPnxkMyf0Z4ItFOhZfpFU8mn6nUQ0FQSxDwarz6xO+pGw
	 kVUv+HN7p0mKYeo9o1d4q/wBLOp518p7C+o4QRYNC1AdoJtS53VWtjDIQNVl1/YWqbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZyexUiyOuTafZdMX6stJMl6kjRTfDtTv0NDgq9U0rpw=;
	b=2fjMud3YU/N8iT+M80CLaSF4N9FuA5/Wtz37+oI1ykDUjyL3G0h+4tIm1FxJ+Vmqbosn
	 eBTe2fcQ9NHB+h+vEXDo5ucYvn8lwGDyq5got3Me8dPV7eyvHZwuitR4/ijkkSnDHfxYb
	 lfE4Hyap3weCy7dz9IPgB841e4UPsx08f8eRi5F00jHaQMPcQGyvNLy25WhD5quxaIBnI
	 qptyM2lO94wl81UgnT08+gQ4FBzbgEgCLqKdbs6BMbTWjPIYFAXpvQS3pGG1e5NbEktGU
	 Jmjesp+PB1/HfUvQMS6PACaS3nmbKnGCwDecifuQHxnslAGyMFLcRcWy+yWk0vyiwiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XX5Po+V6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2CE6072A12;
	Mon, 21 Dec 2026 17:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XX5Po+V6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28A01F000E8;
	Mon, 21 Dec 2026 17:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873477;
	bh=ZyexUiyOuTafZdMX6stJMl6kjRTfDtTv0NDgq9U0rpw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XX5Po+V6Gmbiyd7xfZZAk3GGHQ1b2gPveNtBl07rhJ8aB/wyMPcCH32DVxkcfxSJj
	 VUmRgWjNrLlpnx0vQnS9kdfQM7aM8e6tnf5Pg0WR6ruHvm/wI803Oe7tYzWeKrbk24
	 m8bpwccAG/uiQnqbdg8Wv3VeVgq9dOlTM2oqIlrSiJrqX+9LIFcEEtG/6vxy8IzS1I
	 E3sN12X9VFC8yeV/B2VS8vt/bT5SdYvrlAwEPH+41cOq5+vBds4Kk+NbrsybEYCW4G
	 8plxwkc0tCLHZUEsUA0lRtK7t/VNjUQbX1Ga29x66+CaCz7PCGhqESowByuvfbsNk1
	 kWifStVgMMgFw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Steve Grubb <sgrubb@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: preserve socketpair output on setup failure
Date: Mon, 21 Dec 2026 11:51:05 -0500
Message-ID: <20261221171316.1184659-150-sashal@kernel.org>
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

From: Steve Grubb <sgrubb@redhat.com>

[ Upstream commit 65734bbe4a9fb78fca55b27c969656bfad1c7dc3 ]

socketpair() writes the reserved descriptor numbers to userspace before
creating the sockets and their file objects. A later failure therefore
leaves a modified caller's array despite returning an error, contrary to
POSIX. For example, socketpair(AF_UNIX, SOCK_STREAM, -1, fd) returns
EPROTONOSUPPORT but replaces the array's sentinel values with unused fd
numbers.

Defer the output stores until both file objects have been created, before
installing either descriptor. If a store faults, drop both file references
before releasing the reserved descriptor slots. Keep the early descriptor
reservation and the existing setup-failure cleanup paths.

In practice, I doubt anyone notices. But this aligns with the expected
behavior

Signed-off-by: Steve Grubb <sgrubb@redhat.com>
Link: https://patch.msgid.link/JyK226D0S5CWGUpAC4MO4A@redhat.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `65734bbe4a9f` to the checked-out v7.3.6 tree.** On this
tree, `socketpair()` can return `EPROTONOSUPPORT` after overwriting both
entries of a valid output array with descriptor numbers it never
installs. That violates a documented guarantee applications can rely on
during error handling. The patch fixes the ordering in one function and
applies cleanly. Its benefit is syscall correctness. The evidence
establishes neither a crash nor a security issue. [Local socketpair
implementation](/home/sasha/linux-cve/net/socket.c:1839) · [POSIX
return-value specification](https://man7.org/linux/man-
pages/man3/socketpair.3p.html) · [Linux
socketpair(2)](https://man7.org/linux/man-pages/man2/socketpair.2.html)

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | Record: The subsystem is `net`, the verb is *preserve*, and the
intent is to leave the caller’s output intact when socketpair setup
fails. |
| 1.2 | Record: The complete trailers are `Signed-off-by: Steve Grubb
<sgrubb@redhat.com>`, `Link:
https://patch.msgid.link/JyK226D0S5CWGUpAC4MO4A@redhat.com`, and
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. There are no
reporter, tester, reviewer, acknowledgement, `Fixes`, or stable
trailers. |
| 1.3 | Record: The author gives a concrete example. With a writable
array containing sentinels, `socketpair(AF_UNIX, SOCK_STREAM, -1, fd)`
returns an unsupported-protocol error after replacing both sentinels.
The cause is the two stores before socket creation. The message names no
affected release and expresses doubt that applications commonly notice.
[Original submission](https://lists.openwall.net/netdev/2026/09/10/523)
|
| 1.4 | Record: This is an explicit correctness fix. The observable
defect is the change to caller-owned memory on an error return. |

### Phase 2 — Diff and ownership

| Step | Record |
|---|---|
| 2.1 | Record: Only `net/socket.c` changes, with 11 insertions and 12
deletions in `__sys_socketpair()`. |
| 2.2 | Record: The first edit updates the reservation comment. The
second removes both output stores immediately after descriptor
reservation. The third puts them after both `sock_alloc_file()` calls
and before auditing or installing either descriptor. A store error now
drops both file references and takes the existing descriptor-release
exit. |
| 2.3 | Record: The bug is premature publication. The old setup-error
paths correctly release the reserved slots, but that cleanup cannot undo
the earlier writes to userspace. Deferring the stores covers socket
creation, security-hook rejection, protocol pairing, and file allocation
failures. |
| 2.4 | Record: At the new store site, the function owns two files and
two reserved slots. On error, two `fput()` calls drop the file
references and two `put_unused_fd()` calls release the slots. Two
limitations matter. If only the second store faults, the first entry can
still change, as it could before. If the buffer is invalid and setup
also fails, the setup error can now take precedence over `EFAULT`.
[Socket file allocation](/home/sasha/linux-cve/net/socket.c:550) ·
[Descriptor installation and ownership](/home/sasha/linux-
cve/fs/file.c:679) |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | Record: Blame assigns both early stores to Al Viro’s
`016a266bdfeda`, *socketpair(): allocate descriptors first*. Its diff
shows that the stores previously followed file creation. The introducing
commit is absent from v4.14, present in v4.15, and an ancestor of this
checkout. |
| 3.2 | Record: There is no `Fixes` trailer to follow. I inspected the
blame-identified commit directly. Its stated purpose was to simplify
failure exits. |
| 3.3 | Record: Intervening changes include `6debc8d834ebc`, which
introduced the syscall helper, and `d47cd9450d3b1`, which added the
socketpair security hook. Both early stores survived those changes. The
submission is a standalone `1/1` patch. |
| 3.4 | Record: The path-limited author history shows earlier networking
contributions by Steve Grubb, including `d6fe3945b42d0` and
`5bdb98868062c`. The general networking maintainer list names Jakub
Kicinski, the committer. It does not list Grubb as a general networking
maintainer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:19014) |
| 3.5 | Record: No prerequisite is needed. Every helper the patch uses
exists locally, and the entire local file matches the candidate’s parent
blob. |

### Phase 4 — Mailing list and external evidence

| Step | Record |
|---|---|
| 4.1 | Record: `b4 dig` matched the submission by patch ID. `-a` found
one revision, v1, dated September 10, 2026. The automated review
identified the two-store partial-write case and asked that the earlier
ordering change be documented. The retrieved thread contains no human
NAK, request for a stable backport, or later revision. [Original
thread](https://patch.msgid.link/JyK226D0S5CWGUpAC4MO4A@redhat.com) ·
[Review reply](https://lists.openwall.net/netdev/2026/09/11/364) |
| 4.2 | Record: `b4 dig -w` showed netdev and networking maintainers
David Miller, Eric Dumazet, Jakub Kicinski, and Paolo Abeni among the
recipients, along with Kuniyuki Iwashima, Willem de Bruijn, Simon
Horman, and Shuah Khan. Kicinski signed off. The thread supplies no
independent human review or test attestation. [Submission and
recipients](https://lists.openwall.net/netdev/2026/09/10/523) |
| 4.3 | Record: The linked submission contains the author’s example. The
archive search found no independent incident report for it. The POSIX
specification and Linux manual both document preservation of the output
array on failure. The number of affected applications is unknown. [POSIX
socketpair()](https://man7.org/linux/man-pages/man3/socketpair.3p.html)
· [Linux socketpair(2)](https://man7.org/linux/man-
pages/man2/socketpair.2.html) |
| 4.4 | Record: The author and subject search returned the submission,
automated review, and application notification. No companion patch or
test dependency surfaced. |
| 4.5 | Record: Stable-list queries for the subject and the underlying
sentinel behavior returned no matching discussion. I found no technical
objection specific to this stable tree. |

### Phase 5 — Code semantics and reachability

| Step | Record |
|---|---|
| 5.1 | Record: `__sys_socketpair()` is the sole modified function. |
| 5.2 | Record: There are three direct call sites in the searched kernel
sources. The native `socketpair` syscall calls the helper directly. The
native and compat `socketcall` dispatchers also call it for
`SYS_SOCKETPAIR`. All three run on behalf of a userspace caller. [Native
syscall](/home/sasha/linux-cve/net/socket.c:1931) · [Native
dispatcher](/home/sasha/linux-cve/net/socket.c:3255) · [Compat
dispatcher](/home/sasha/linux-cve/net/compat.c:467) |
| 5.3 | Record: The helper reserves slots, creates two sockets, runs the
security hook and protocol pairing operation, allocates two files,
audits the pair, and installs the files. `sock_alloc_file()` releases
its socket on allocation failure. Once it succeeds, the socket is
associated with the file, which explains the use of `fput()` on the new
exit. [Socket file allocation](/home/sasha/linux-cve/net/socket.c:550) ·
[Socket file release](/home/sasha/linux-cve/net/socket.c:1524) |
| 5.4 | Record: For the reported example, `sock_create()` calls
`__sock_create()`, which dispatches to the family’s `create` operation.
AF_UNIX registers `unix_create()`. It rejects protocol `-1` with
`-EPROTONOSUPPORT`. On local HEAD, both output stores have already run
at that point. [Family dispatch](/home/sasha/linux-
cve/net/socket.c:1676) · [AF_UNIX protocol check](/home/sasha/linux-
cve/net/unix/af_unix.c:1149) |
| 5.5 | Record: `do_pipe2()` provides a local comparison. It prepares
both files before copying the descriptor numbers, drops both references
and reservations on a copy fault, and installs the files after
successful output. [Pipe implementation](/home/sasha/linux-
cve/fs/pipe.c:1115) |

### Phase 6 — Applicability to the checkout

| Step | Record |
|---|---|
| 6.1 | Record: `git describe HEAD` gives `v7.3.6`, at `1a0388846138e`.
The two premature stores are at lines 1868 and 1872, before the first
`sock_create()` at line 1881. [Local code](/home/sasha/linux-
cve/net/socket.c:1868) |
| 6.2 | Record: **Clean apply.** Both `HEAD:net/socket.c` and the
candidate’s parent resolve to blob
`c05d86e63abf7d2205ffa983322e9261e5c1884a`. `git apply --check
--verbose` succeeded without modifying the checkout. |
| 6.3 | Record: The local code still exhibits the defect. The path-
limited history search found no equivalent correction, and the candidate
itself is not an ancestor of HEAD. |

### Phase 7 — Subsystem context

| Step | Record |
|---|---|
| 7.1 | Record: **CORE** networking syscall code. The helper is shared
across socket families and syscall entry points. The checkout’s
configuration enables both `CONFIG_NET` and `CONFIG_UNIX`. |
| 7.2 | Record: Networking is actively maintained. The latest 20 local
`net/` commits include fixes in Bluetooth, netlink, TCP, IPv6, and other
networking code. Blame independently establishes that this particular
ordering dates to 2017. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | Record: Affected callers are applications using `socketpair()`
that encounter a setup failure after both slots have been reserved. An
application with a valid output array can observe the bug directly. |
| 8.2 | Record: The unsupported-protocol case is deterministic and needs
no race. I ran the author’s example as UID 1000 with zero effective
capabilities on the separate running host. It returned `-1` with
`EPROTONOSUPPORT` and changed `[-71, -72]` to `[4, 5]`. The frequency in
production is unverified. |
| 8.3 | Record: **MEDIUM** for syscall correctness. The caller loses
both prior values and receives numbers for descriptors the failed call
never installed. The verified consequence ends there. |
| 8.4 | Record: **Moderate benefit, low regression risk.** The patch
restores a documented guarantee across several real setup-error paths.
The concrete trade-off is that a bad output pointer can be detected
later, after setup work, and a competing setup error can determine the
returned errno. The second-store fault limitation predates the patch. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is a reproducible
userspace-visible regression, an exact match to the local source,
balanced cleanup, and a clean application. The considerations against
are limited evidence of production impact, later detection of an invalid
output pointer, and the remaining partial-write case. Independent
production impact and an end-to-end run of a patched v7.3.6 kernel
remain unverified.

**9.2 Record:** I applied the checklist against the checked-out rules.
[Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Assessment |
|---|---|
| Obviously correct and tested | **PASS.** An isolated harness compiled
the exact old and new function bodies. Eleven cases per version verified
output values, return codes, simulated resource ownership, and
installation behavior. Kernel helpers were stubbed. |
| Fixes a real user-visible bug | **PASS.** The local source trace, host
observation, and before-and-after harness agree. |
| Fixes an important issue | **PASS.** A failed public syscall
overwrites a valid output buffer contrary to its documented contract.
That is a concrete stable-user benefit at medium severity. |
| Small and contained | **PASS.** One function, one file, 11 insertions
and 12 deletions. |
| No new feature or API | **PASS.** The existing syscall signature and
successful output are preserved. |
| Applies to this tree | **PASS.** Identical preimage and successful
`git apply --check`. |

**9.3 Record:** No exception category is needed. This qualifies as an
ordinary syscall correctness fix.

**9.4 Record:** Backport the commit as written to v7.3.6. It corrects
the documented setup-failure behavior without a prerequisite or local
adjustment.

### Verification

- **Phase 1.** Compared the supplied message, all trailers, author, and
  committer with `git show -s --format=fuller 65734bbe4a9f`. The
  original submission corroborated the example and the author’s
  assessment of its practical impact.
- **Phase 2.** Compared the preimage and postimage blobs, checked
  `--numstat` and `diff-tree`, and read the full function and file-
  release helpers. These establish the edit counts, store order, cleanup
  ownership, partial-write limitation, and error precedence.
- **Phase 3.** Ran line-limited `git blame`, inspected `git show
  016a266bdfeda`, and tested ancestry against v4.14, v4.15, and HEAD.
  Path-limited file, function, and author histories identified the
  intervening changes. Checked `MAINTAINERS` for the networking roles.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`; read all three
  thread messages and the full automated review. Queried the archive for
  related submissions, the example, and stable-list discussion. Direct
  archive web fetches failed, so I used b4 and the public netdev mirror.
  The Open Group site returned HTTP 403, so I verified the requirement
  in the reproduced POSIX specification and the Linux manual.
- **Phase 5.** Semcode was unavailable. Used `git grep`, syscall tables,
  and direct source reads to locate the three callers, trace AF_UNIX
  dispatch, check file ownership, and compare `do_pipe2()`.
- **Phase 6.** Checked the Makefile version, `git describe HEAD`, both
  file blob IDs, ancestry, local history, and `git apply --check`. The
  reviewed file had no working-tree changes. Initial sandbox launches
  failed because `/tmp` had exhausted its inodes; the subsequent checks
  completed.
- **Phase 7.** Read the networking Makefiles, Kconfig, local `.config`,
  and latest 20 path-limited `net/` commits. These establish that the
  reported AF_UNIX path is configured and that the subsystem is active.
- **Phase 8.** Checked host release, UID, and effective capabilities
  before interpreting the live observation. The host was
  `7.3.4+deb14-amd64`. Separately, the exact-function harness exercised
  success, each descriptor reservation, each socket creation, the
  security hook, protocol pairing, each file allocation, and each
  userspace store. All 22 before-and-after expectations passed,
  including the partial first-entry update on a second-store fault.
- **Phase 9.** Read the local stable rules and confirmed upstream
  ancestry on `origin/master`. The verdict relies on the verified
  syscall contract, local control flow, and clean applicability.
  Production incidence and full-kernel runtime testing of the patched
  checkout remain **unverified**.

**YES**

 net/socket.c | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/net/socket.c b/net/socket.c
index 13b4755d65517..ed89e3b130afd 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -1851,10 +1851,7 @@ int __sys_socketpair(int family, int type, int protocol, int __user *usockvec)
 	if (SOCK_NONBLOCK != O_NONBLOCK && (flags & SOCK_NONBLOCK))
 		flags = (flags & ~SOCK_NONBLOCK) | O_NONBLOCK;
 
-	/*
-	 * reserve descriptors and make sure we won't fail
-	 * to return them to userland.
-	 */
+	/* Reserve both descriptors before creating the sockets. */
 	fd1 = get_unused_fd_flags(flags);
 	if (unlikely(fd1 < 0))
 		return fd1;
@@ -1865,14 +1862,6 @@ int __sys_socketpair(int family, int type, int protocol, int __user *usockvec)
 		return fd2;
 	}
 
-	err = put_user(fd1, &usockvec[0]);
-	if (err)
-		goto out;
-
-	err = put_user(fd2, &usockvec[1]);
-	if (err)
-		goto out;
-
 	/*
 	 * Obtain the first socket and check if the underlying protocol
 	 * supports the socketpair call.
@@ -1916,6 +1905,16 @@ int __sys_socketpair(int family, int type, int protocol, int __user *usockvec)
 		goto out;
 	}
 
+	/* Publish the descriptors now that it shouldn't fail. */
+	err = put_user(fd1, &usockvec[0]);
+	if (!err)
+		err = put_user(fd2, &usockvec[1]);
+	if (err) {
+		fput(newfile2);
+		fput(newfile1);
+		goto out;
+	}
+
 	audit_fd_pair(fd1, fd2);
 
 	fd_install(fd1, newfile1);
-- 
2.53.0

