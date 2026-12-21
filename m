Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874900;
	b=5Tc54GQxIkO7WAGuaEFNN6OA68owSIZH9Pm0Ir0RtgTZX+8wlXg5/IqXEasWX55xww/l
	 xe7SZteiQ/XmEJkCDzGoQZywpILlUSzGwDcDJ9/xkdOWnR16F7ac20zxMYQrOF22ANc7+
	 fvDswU/HCRAgfI/wTe/YqS3S8CeHmUQYYyN7CL42OEtt+0H1ry5oJmDFC9XGeOzxAtICZ
	 i7vBHpet4oOwi7fRCP+GxSF735HqoVnCv9sv2AGjM8n5EjntODxp4bWE/s96yySkVrpxt
	 ZSRvZPkkmp7RxK4c1pEpGX8PAJRq6n6LTwSehs32QWwNDMp01pkRmdA1eLJFu2ZP/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SKBlkJC5ifXTNgxK6tcucwTgOYQthV+9BpEE00sIhTk=;
	b=Ev33pVfa/wQhxl2v1cVVnxEFggTwzOI5gP+ZI/pLAYPlZDfvlK4NKgyy4dz/4/W7M2N8
	 agvCMwyk4VrZ/DFOIn3TC0BeRnI1a5dTR//MIa8y4oNpqSIpwngBLR1gM+b3xAALn9Ko2
	 AS2JRauM82JLcsIUK5Qqtk/xCBZydcRLsFAl78MH257cuJHlMJrCj/y7WOvOGPCW0ZVU+
	 tGKlZmUiiGk/wm9UqlbBHHcYTmHbNASDm2DYTwaPMQIf2N5bPwCFSPA6iYyQI8nQkdL3g
	 jBgGiOnvzisliqLH2KcjOvJVpCKjCRowQ8xDxTOppF58wyAidazNBIFfdw5oM7oJFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=as7FnnRj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE97C60C047D;
	Mon, 21 Dec 2026 17:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=as7FnnRj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760F31F00AC4;
	Mon, 21 Dec 2026 17:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874899;
	bh=SKBlkJC5ifXTNgxK6tcucwTgOYQthV+9BpEE00sIhTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=as7FnnRjWhhNkMOPc72jb318xYgVaU7mpcGt9fa831ONm0KSIJOpVAY/+fvXE/YRe
	 4zy14qVl1CAyt9dBNs4NTHZLH/jzgbBNZ+5sI6Eo2svMzD2FIV1ddgU5Gz5/YtcaBF
	 AGXOMOR/8V2RdLfS1zSjDhCkUwFd4T3VSc6VJAJobUOIjwSXhJY+pd7UfqLGuoNDle
	 gkvB39UvbWKDEfVNCjwzYTsn++s0Kqk2MuieK5KGuMoNzsDFJglAIiPVniCbZidNh0
	 C6Sza6yVqXia9ugse3yxlmYquZ1Ocvi+UwsWzzVYA2yf1GGG5PIqcvfhC2gfAxrGVt
	 nJowhofG5S02g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexandra Winter <wintera@linux.ibm.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	wenjia@linux.ibm.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net/iucv: Add lock nesting annotation in iucv_sock_close()
Date: Mon, 21 Dec 2026 12:04:01 -0500
Message-ID: <20261221171316.1184659-926-sashal@kernel.org>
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

From: Alexandra Winter <wintera@linux.ibm.com>

[ Upstream commit aa5ec571b93ff8a8d7c0716d6a70b45c02756263 ]

iucv_sock_close() acquires lock_sock(sk) and then, when the socket is in
IUCV_LISTEN state, calls iucv_sock_cleanup_listen() which acquires
lock_sock(child_sk) for each pending child socket. Moreover
iucv_sock_close(child_sk) is called on the pending child sockets.

Avoid lockdep warning by using lock_sock_nested() in iucv_sock_close().
Split off __iucv_sock_close(), so iucv_sock_cleanup_listen() can call it
without nesting.

This is a missing lockdep annotation - not a real deadlock.

Example warning:
[ 6690.906930] ============================================
[ 6690.906935] WARNING: possible recursive locking detected
[ 6690.906942] 7.3.0-rc1net_KCSAN_KASAN-00240-g641d03105cc0 #23 Not tainted
[ 6690.906948] --------------------------------------------
[ 6690.906953] afiucv_test_loc/5183 is trying to acquire lock:
[ 6690.906959] 000601ad13f20a78 (sk_lock-IUCV){+.+.}-{0:0}, at: iucv_accept_dequeue+0xdc/0x340 [af_iucv]
[ 6690.906984]
               but task is already holding lock:
[ 6690.906989] 000601ad1c115278 (sk_lock-IUCV){+.+.}-{0:0}, at: iucv_sock_close+0x82/0x7d0 [af_iucv]
[ 6690.907006]
               other info that might help us debug this:
[ 6690.907010]  Possible unsafe locking scenario:

[ 6690.907014]        CPU0
[ 6690.907018]        ----
[ 6690.907021]   lock(sk_lock-IUCV);
[ 6690.907028]   lock(sk_lock-IUCV);
[ 6690.907034]
                *** DEADLOCK ***

[ 6690.907038]  May be due to missing lock nesting notation

[ 6690.907043] locks held by afiucv_test_loc/5183: 2, last CPU#0:
[ 6690.907085]  #0: 000601ad137a5550 (&sb->s_type->i_mutex_key#12){+.+.}-{3:3}, at: __sock_release+0x7e/0x230
[ 6690.907109]  #1: 000601ad1c115278 (sk_lock-IUCV){+.+.}-{0:0}, at: iucv_sock_close+0x82/0x7d0 [af_iucv]
[ 6690.907127]
               stack backtrace:
[ 6690.907135] CPU: 0 UID: 0 PID: 5183 Comm: afiucv_test_loc Kdump: loaded Not tainted 7.3.0-rc1net_KCSAN_KASAN-00240-g641d03105cc0 #23 PREEMPT
[ 6690.907140] Hardware name: IBM 8561 T01 703 (z/VM 7.4.0)
[ 6690.907142] Call Trace:
[ 6690.907144]  [<00061ab555fd6208>] dump_stack_lvl+0xe8/0x140
[ 6690.907151]  [<00061ab55623a110>] print_deadlock_bug+0x340/0x350
[ 6690.907156]  [<00061ab55623f768>] __lock_acquire+0x11b8/0x15d0
[ 6690.907159]  [<00061ab55623fc9c>] lock_acquire.part.0+0x11c/0x290
[ 6690.907162]  [<00061ab55623fec4>] lock_acquire+0xb4/0x1e0
[ 6690.907164]  [<00061ab5580d6b96>] lock_sock_nested+0x46/0xf0
[ 6690.907167]  [<00061ab4d66e38dc>] iucv_accept_dequeue+0xdc/0x340 [af_iucv]
[ 6690.907171]  [<00061ab4d66e541c>] iucv_sock_close+0xdc/0x7d0 [af_iucv]
[ 6690.907174]  [<00061ab4d66e5b62>] iucv_sock_release+0x52/0x130 [af_iucv]
[ 6690.907177]  [<00061ab5580c5b24>] __sock_release+0xa4/0x230
[ 6690.907180]  [<00061ab5580c5cdc>] sock_close+0x2c/0x40
[ 6690.907183]  [<00061ab556ac7a00>] __fput+0x2f0/0x880
[ 6690.907187]  [<00061ab556ac8cc0>] fput_close_sync+0xd0/0x1c0
[ 6690.907189]  [<00061ab556abbc70>] __s390x_sys_close+0x90/0xf0
[ 6690.907192]  [<00061ab55894df0e>] __do_syscall+0x1be/0x5a0
[ 6690.907196]  [<00061ab558976a7a>] system_call+0x72/0x90
[ 6690.907200] INFO: lockdep is turned off.

Signed-off-by: Alexandra Winter <wintera@linux.ibm.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20260910162919.2100124-1-wintera@linux.ibm.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `aa5ec571b93f` to the checked-out v7.3.6 tree.** Closing an
AF_IUCV listener with a pending child can produce a false recursive-
locking report that turns off lockdep for the running kernel. The patch
gives the listener and child distinct lock subclasses, following the
convention already used by `accept()`. It applies unchanged. I cross-
built the patched s390 object with lockdep enabled and verified the
subclass arguments in the generated code. A post-fix run on z/VM remains
unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `net/iucv`. **Action** “Add.” The stated intent is
to annotate the lock nesting in `iucv_sock_close()`. |
| 1.2 | `Signed-off-by: Alexandra Winter <wintera@linux.ibm.com>` ·
`Reviewed-by: Simon Horman <horms@kernel.org>` · `Signed-off-by: Jakub
Kicinski <kuba@kernel.org>`. The fourth trailer is the submission link.
There are no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable
`Cc` trailers. [Link trailer](https://patch.msgid.link/20260910162919.21
00124-1-wintera@linux.ibm.com) |
| 1.3 | The author recorded `afiucv_test_loc` closing a socket on an IBM
z/VM 7.4.0 system running a `7.3.0-rc1` development kernel. The trace
shows **different socket addresses** with the same `sk_lock-IUCV` class.
It ends with lockdep disabled. The report documents a lockdep diagnostic
failure. It records no hang, corruption, or sanitizer finding. [Original
report](https://lists.openwall.net/linux-kernel/2026/09/10/2350) |
| 1.4 | The word “Add” describes a real diagnostic fix. The author
explicitly identifies the missing annotation and later explains that the
false report interfered with investigating other bugs. [Review
thread](https://lore-kernel.gnuweeb.org/linux-
s390/20260910162919.2100124-1-wintera@linux.ibm.com/T/) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | The committed diff changes one file, `net/iucv/af_iucv.c`, with
**14 insertions and 6 deletions**. It changes
`iucv_sock_cleanup_listen()` and `iucv_sock_close()` and introduces the
file-local `__iucv_sock_close()`. |
| 2.2 | **Hunk 1** replaces the forward declaration with one for the new
helper. **Hunk 2** makes listener cleanup explicitly lock each dequeued
child, call the helper, release the child, then call `iucv_sock_kill()`.
**Hunk 3** moves the close state machine into the helper and removes its
entry-time lock acquisition. **Hunk 4** makes the outer wrapper acquire
subclass 1, call the helper, and release the socket. These changes
affect socket teardown. |
| 2.3 | **Lockdep classification error.** The old close path presents
the listener and child as subclass 0 of the same family lock class. The
fix records the listener as subclass 1. Both child acquisitions use
subclass 0, first during dequeue and then during child close. Dequeue
releases the child before returning it. [Local dequeue
code](/home/sasha/linux-cve/net/iucv/af_iucv.c:539) |
| 2.4 | The socket-core implementation uses the subclass argument for
`mutex_acquire()` bookkeeping. Socket ownership and waiting use the same
implementation for either value. The helper preserves the close state
machine and lock boundaries. The main review consideration is that the
wrapper also annotates ordinary closes, so I checked its release and
receive-error callers. [Socket lock implementation](/home/sasha/linux-
cve/net/core/sock.c:3833) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the listener lock, child dequeue lock, and
recursive close call to `eac3731bd04c` (`[S390]: Add AF_IUCV socket
support`). That commit is in local `HEAD` and in `v2.6.21-rc1`, and is
absent from `v2.6.20`. The pattern dates to the original AF_IUCV
implementation. |
| 3.2 | No `Fixes` trailer to follow. The introduction was verified
independently by blame and ancestry. |
| 3.3 | The closest precedent is `561e036006dc`, which annotated the
listener in `iucv_sock_accept()`. Another close-related commit,
`f558120cd709`, changed path-pointer ownership in `iucv_sever_path()`.
Recent receive-window and ingress-device fixes affect other code. |
| 3.4 | Alexandra Winter is a listed S390 IUCV maintainer. Her local
subsystem history includes `f558120cd709` and `80230a18c164`. Simon
Horman is a listed networking reviewer, and Jakub Kicinski is a
networking maintainer. [IUCV maintainers](/home/sasha/linux-
cve/MAINTAINERS:24134) · [Networking maintainers and
reviewers](/home/sasha/linux-cve/MAINTAINERS:19014) |
| 3.5 | The change is standalone. The local tree already provides
`lock_sock_nested()` and `SINGLE_DEPTH_NESTING` and uses them in this
file. The compiled backport required no prerequisite or adjustment. |

### Phase 4 — Mailing lists and testing evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the September 10 submission by author and
subject after its patch-ID query returned a server error. `b4 dig -a`
found one revision, v1. Simon reviewed it and considered the automated
review’s concerns about pre-existing code orthogonal. Jakub removed a
redundant forward declaration when applying it, and Alexandra
acknowledged the edit. The eight-message thread contains no NAK or
direct stable nomination. [Full review thread](https://lore-kernel.gnuwe
eb.org/linux-s390/20260910162919.2100124-1-wintera@linux.ibm.com/T/) |
| 4.2 | `b4 dig -w` confirmed that IUCV co-maintainer Thorsten Winkler,
networking maintainers including Jakub, and reviewer Simon were
recipients, together with `netdev`, `linux-s390`, and `linux-kernel`.
Simon supplied the review trailer. [Submission
recipients](https://lists.openwall.net/netdev/2026/09/10/468) · [Simon’s
review](https://lists.openwall.net/netdev/2026/09/13/56) |
| 4.3 | The submission itself contains the bug report. It documents one
test instance. The trace identifies UID 0. Neither an affected-user
count nor an independent post-fix z/VM run was established. [Reported
trace](https://lists.openwall.net/linux-kernel/2026/09/10/2350) |
| 4.4 | The original submission was a single patch. Netdev Patchwork
records successful build checks and CI runs for the submission. A later
receive-locking RFC explicitly names this commit because its own change
uses `__iucv_sock_close()`. That dependency runs from the later RFC to
this patch. [Patchwork checks](https://patchwork.kernel.org/project/netd
evbpf/patch/20260910162919.2100124-1-wintera@linux.ibm.com/) · [Later
RFC](https://lore-kernel.gnuweeb.org/b4-sent/20261110-b4-disp-2a6b4364-
v3-4-35677b68e697%40proton.me/T/) |
| 4.5 | The later RFC provides a verified stable-related prerequisite
discussion. The official stable archive returned HTTP 403 for the direct
subject query, including on retry. A separate nomination or objection
specific to this checkout remains unverified and carries no weight in
the verdict. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The affected functions are `iucv_sock_close()`,
`__iucv_sock_close()`, and `iucv_sock_cleanup_listen()`. The unchanged
`iucv_accept_dequeue()` performs the acquisition identified in the
warning. |
| 5.2 | After the patch, `iucv_sock_release()` and the HiperSockets
receive-over-limit error path in `iucv_sock_recvmsg()` call the outer
wrapper. The wrapper and listener cleanup call the helper. Only the
helper’s `IUCV_LISTEN` case calls listener cleanup. [Release
caller](/home/sasha/linux-cve/net/iucv/af_iucv.c:1494) · [Receive-error
caller](/home/sasha/linux-cve/net/iucv/af_iucv.c:1317) |
| 5.3 | Listener cleanup calls dequeue, closes the returned child under
its own socket lock, releases it, then calls `iucv_sock_kill()`. The
connection-request paths allocate a separate `nsk` and enqueue it on the
listener. This explains the two distinct lock addresses in the report.
[Classic IUCV connection path](/home/sasha/linux-
cve/net/iucv/af_iucv.c:1615) · [HiperSockets connection
path](/home/sasha/linux-cve/net/iucv/af_iucv.c:1872) |
| 5.4 | The reported userspace path is `close()` → final file release →
`sock_close()` → `__sock_release()` → `iucv_sock_release()` →
`iucv_sock_close()` → listener cleanup → child dequeue. The local socket
operations table and the reported stack agree. [Socket release
dispatch](/home/sasha/linux-cve/net/socket.c:726) · [AF_IUCV
operations](/home/sasha/linux-cve/net/iucv/af_iucv.c:2249) |
| 5.5 | The sibling `iucv_sock_accept()` path already takes the
**listener** with `SINGLE_DEPTH_NESTING` before calling the same dequeue
routine. The patch follows that established subclass order. [Local
accept path](/home/sasha/linux-cve/net/iucv/af_iucv.c:826) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, at `1a0388846138`.
The Makefile independently reports 7.3.6. The checkout still has the
original listener lock and recursive child close. [Local close
path](/home/sasha/linux-cve/net/iucv/af_iucv.c:398) |
| 6.2 | **Clean apply.** The entire local `af_iucv.c` blob is
`db261ecd19af`, exactly the candidate’s preimage. `git apply --check`
passed. Applying it to an isolated copy produced `5ba875798aa4`, exactly
the candidate’s postimage. |
| 6.3 | The affected source and path-limited history show no equivalent
close annotation. The earlier accept annotation covers a different entry
point. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** by platform scope. AF_IUCV is an s390 socket
family supporting z/VM IUCV and HiperSockets. `CONFIG_AFIUCV` controls
compilation of `af_iucv.o`. [Kconfig](/home/sasha/linux-
cve/net/iucv/Kconfig:11) · [Makefile](/home/sasha/linux-
cve/net/iucv/Makefile:6) |
| 7.2 | The local 20-commit subsystem history shows active maintenance,
including receive-window handling, socket references, and locking fixes.
Blame separately establishes the age of this particular defect. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is AF_IUCV users on s390 kernels running
lock-dependency validation. Once the warning fires, the loss of lockdep
coverage extends beyond AF_IUCV because the kernel disables the global
`debug_locks` state. [Lockdep report path](/home/sasha/linux-
cve/kernel/locking/lockdep.c:3054) · [Global debug
state](/home/sasha/linux-cve/lib/debug_locks.c:25) |
| 8.2 | The trigger is final close of a listening socket with a child
still queued. It needs no particular scheduling interleaving. AF_IUCV
create, bind, listen, and release have no explicit capability check on
this path. An unprivileged run was not demonstrated, and trigger
frequency is unknown. |
| 8.3 | **MEDIUM severity.** The observed failure is loss of subsequent
lock-dependency checking. That had a concrete consequence for the
maintainer investigating other issues. The evidence establishes neither
a production hang nor a security or data-integrity failure. [Maintainer
discussion](https://lore-kernel.gnuweeb.org/linux-
s390/20260910162919.2100124-1-wintera@linux.ibm.com/T/) |
| 8.4 | **Moderate benefit for affected debug kernels, low regression
risk.** The patch preserves useful diagnostics with a one-file change,
an existing subclass convention, an exact source match, and a successful
target-architecture build. The remaining uncertainty is post-fix runtime
coverage. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes the captured failure,
global loss of lockdep coverage, the maintainer’s account of its impact,
the matching accept-path convention, independent review, exact
applicability, and the s390 build. The limiting factors are the narrow
configuration and diagnostic severity. Post-fix hardware behavior,
unprivileged reproduction, and wider incidence remain unverified.

**9.2 Record:** The local stable rules require a real problem that
bothers users and allow consequential problems beyond crashes and
corruption. This case meets that threshold because one false report
disables further checking. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS** — the existing accept path
establishes the intended order. Patchwork CI and the local lockdep-
enabled s390 build passed. Disassembly confirms the relevant subclass
arguments. Runtime retesting has not been verified. |
| 2. Fixes a real bug | **PASS** — the trace records both the false
report and lockdep turning off. |
| 3. Important issue | **PASS** — medium-severity loss of kernel-wide
diagnostic coverage, with documented impact on debugging. |
| 4. Small and contained | **PASS** — one file, 14 insertions, 6
deletions. |
| 5. No new feature or API | **PASS** — the new helper is `static`. The
change affects internal lock accounting. |
| 6. Applies to the local tree | **PASS** — exact preimage and
postimage, clean application, successful s390 object build. |

**9.3 Record:** No exception category is needed. This qualifies as a
diagnostic correctness fix.

**9.4 Record:** The verified loss of lockdep coverage justifies the
small, directly applicable change in v7.3.6.

### Verification

- **Phase 1** — `git show` identified
  `aa5ec571b93ff8a8d7c0716d6a70b45c02756263` and confirmed the subject,
  four trailers, reported environment, distinct socket addresses, and
  final lockdep message.
- **Phase 2** — `git show --numstat --patch`, `git diff --check`, and
  inspection of `lock_sock()` and `lock_sock_nested()` confirmed the
  four hunks, scope, subclass semantics, and lock boundaries.
- **Phase 3** — Targeted `git blame`, `git show`, release-tag ancestry
  checks, path-limited file and author logs, and `MAINTAINERS`
  established the introduction, accept precedent, unrelated prior close
  fix, and reviewer roles.
- **Phase 4** — `b4 dig -c`, `-a`, and `-w` found the submission,
  revision, and recipients. Direct lore fetches and `b4 dig -m` failed.
  I recovered and read the eight-message thread from an archive mirror.
  Patchwork supplied CI results. The later RFC supplied the dependency
  reference. The direct stable-list search remained inaccessible.
- **Phase 5** — Semcode was unavailable. `git grep` on both revisions
  and inspection of the socket operations, connection callbacks,
  dequeue, accept, release, and receive paths established the callers
  and lock order.
- **Phase 6** — `git describe`, Makefile inspection, blob comparisons,
  `git apply --check`, and application to an isolated copy verified the
  target and patch fit. The checkout’s source file retained its original
  hash.
- **Phase 7** — I checked `net/iucv/Kconfig`, its Makefile, the IUCV
  maintainer entry, and the 20 most recent path-limited subsystem
  commits.
- **Phase 8** — I checked the global lock-debug disable path, protocol
  capability checks, and reported trace. Frequency, wider incidence, and
  unprivileged execution remain unverified.
- **Phase 9** — I checked the local stable rules and cross-built the
  patched `net/iucv/af_iucv.o` with `CONFIG_AFIUCV=y`,
  `CONFIG_PROVE_LOCKING=y`, and `CONFIG_LOCKDEP=y`. `readelf` confirmed
  an IBM S/390 object. `objdump` showed subclass **1** in the outer
  wrapper and **0** at both child lock sites. No post-fix z/VM runtime
  result was verified.

**YES**

 net/iucv/af_iucv.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index b02c865c71fa5..ce13fe3c85b52 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -90,7 +90,7 @@ do {									\
 static struct sock *iucv_accept_dequeue(struct sock *parent,
 					struct socket *newsock);
 static void iucv_sock_kill(struct sock *sk);
-static void iucv_sock_close(struct sock *sk);
+static void __iucv_sock_close(struct sock *sk);
 
 static void afiucv_hs_callback_txnotify(struct sock *sk, enum iucv_tx_notify);
 
@@ -302,7 +302,9 @@ static void iucv_sock_cleanup_listen(struct sock *parent)
 
 	/* Close non-accepted connections */
 	while ((sk = iucv_accept_dequeue(parent, NULL))) {
-		iucv_sock_close(sk);
+		lock_sock(sk);
+		__iucv_sock_close(sk);
+		release_sock(sk);
 		iucv_sock_kill(sk);
 	}
 
@@ -394,15 +396,16 @@ static int iucv_send_ctrl(struct sock *sk, u8 flags)
 	return err;
 }
 
-/* Close an IUCV socket */
-static void iucv_sock_close(struct sock *sk)
+/**
+ * __iucv_sock_close() - close socket, caller holds lock_sock(sk)
+ * @sk: network socket
+ */
+static void __iucv_sock_close(struct sock *sk)
 {
 	struct iucv_sock *iucv = iucv_sk(sk);
 	unsigned long timeo;
 	int err = 0;
 
-	lock_sock(sk);
-
 	switch (sk->sk_state) {
 	case IUCV_LISTEN:
 		iucv_sock_cleanup_listen(sk);
@@ -454,7 +457,12 @@ static void iucv_sock_close(struct sock *sk)
 
 	/* mark socket for deletion by iucv_sock_kill() */
 	sock_set_flag(sk, SOCK_ZAPPED);
+}
 
+static void iucv_sock_close(struct sock *sk)
+{
+	lock_sock_nested(sk, SINGLE_DEPTH_NESTING);
+	__iucv_sock_close(sk);
 	release_sock(sk);
 }
 
-- 
2.53.0

