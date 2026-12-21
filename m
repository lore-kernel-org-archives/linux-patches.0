Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874670;
	b=ithKtCOfWO1B4NMqIjxblZM+uiFXkqF57w2t7udWcKDZ0kc8ir4FxBVDrx6MjjD3U9H6
	 QYjA5TrRManSsPfge4swvBCRok1iFyZsaSTWhuctLnXpGSlvjW/JV9+KdWLf00RcPWpz5
	 8ukoSYDLcbqrUZ/9d+Rtc5qb2Z+DIHMLU3NcQNnEUZrTivCgHVnvtZebFMArtDhqAR5z1
	 2ik6v9T6zVS8AQ1gDr/fVv5mPSMOh8bU+rGQ5rRwoHWjaPbjuj7SJhoDkmrdOo/tOawqs
	 VrhlWm4J49g596y0XNEqui+mUl4lXaR26t8/5h+dQWoUDhAU5fQa6drDUf0nlOvw1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yG2wS+Sb7uzr7MQ6cAZKIX0hyTDYMj02ttS+GyB0As8=;
	b=ytWGPUdhJdEyBh0etahql7uh/RFNsIzypWZyQ5/BGokyCF/aDPmm5XaXXaDm1odJNw1d
	 gmDwNqWPTC2frFjaIerOV0yYRekGMntpBZtz1IrO+tKRE14V5cdK5wC9ntBf2Vd+y1LLl
	 iUd3ZV/c2Gyiva8VW1fWMHuioMG3ohqcIVYd12BT0yY8ttFpqVhLBqxLgOR99NiYt5Pgd
	 zBoyaPVClTkhACC/sI9Fot1LXDfC5ShwnQq9cjYlHPgcyuBhn35WrCqAeS5dilyCWhPUa
	 mdD5a9CLCpptCwW07jzl9JJHrnr8zTYc+c+GOtWWvRcgVd0eIWnpX8WmPKF6fsurHgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZ+gHrKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7907260B467C;
	Mon, 21 Dec 2026 17:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZ+gHrKD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BC841F008B4;
	Mon, 21 Dec 2026 17:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874670;
	bh=yG2wS+Sb7uzr7MQ6cAZKIX0hyTDYMj02ttS+GyB0As8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CZ+gHrKDO/j6ErXtAcpYybB8vT2snbRuwtpEUG31ZR17TJPHVS04KVCEHcJz1Xn8e
	 6SWPbXYl7y46jxw60gpiNfk2klJJ3EyGpLhuC5MdS8T5t4sOxaUioNuBHPOR9ff9QM
	 6hWOOishDfSEN2rXpMZcIAdebsxVBLnPOv4jcb6NvAJ+1ojh5DSM5MsrBtHWdiiiEy
	 /BjWeS2FjpNeriUDiFO6hZwa/EARvNaPaXlaLL4QdgTlJdALKFMV1MaU4/FB0Jp/Oa
	 6q9BrP3K3U75U6fJ3jKcYPi/YIPKq3ulBewbzG1NplyBt4AvnP+1Xo6HP1Y6KH2dXM
	 gPzJXUQfH4fIA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cong Wang <cwang@multikernel.io>,
	Kees Cook <kees@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	keescook@chromium.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] seccomp: allow addfd to transfer O_PATH descriptors
Date: Mon, 21 Dec 2026 12:01:52 -0500
Message-ID: <20261221171316.1184659-797-sashal@kernel.org>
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

From: Cong Wang <cwang@multikernel.io>

[ Upstream commit 54971c8061943d1cd10290ec754b3597452eb15a ]

SECCOMP_IOCTL_NOTIF_ADDFD uses fget() to acquire the supervisor's
source descriptor. fget() rejects FMODE_PATH files, so injecting an
O_PATH descriptor fails with EBADF before the receiving task can
install it.

Use fget_raw() to acquire the source file. This takes the same
reference while allowing FMODE_PATH. The existing receive_fd() and
receive_fd_replace() paths retain their security_file_receive()
checks and preserve the file's O_PATH semantics.

Assisted-by: Codex:gpt-6
Signed-off-by: Cong Wang <cwang@multikernel.io>
Link: https://patch.msgid.link/20260924223018.564548-2-xiyou.wangcong@gmail.com
Signed-off-by: Kees Cook <kees@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `54971c806194` to the checked-out Linux v7.3.6 tree.** Its
seccomp notification ioctl rejects a valid `O_PATH` descriptor, which
prevents the Sandlock supervisor from returning the descriptor an
application requested. The one-line fix applies cleanly, compiles
against the local configuration, and preserves the receiver’s security
checks. The submission includes a regression test that distinguishes the
broken behavior from the fixed behavior. [Local failing
lookup](/home/sasha/linux-cve/kernel/seccomp.c:1738) · [Sandlock report
and test results](https://lore.kernel.org/all/20260924223018.564548-1-
xiyou.wangcong@gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `seccomp`. Action `allow`. The stated intent
is to transfer `O_PATH` descriptors through the existing ADDFD ioctl. |
| 1.2 Tags | The commit contains `Assisted-by: Codex:gpt-6`, `Signed-
off-by: Cong Wang <cwang@multikernel.io>`, `Link: https://patch.msgid.li
nk/20260924223018.564548-2-xiyou.wangcong@gmail.com`, and `Signed-off-
by: Kees Cook <kees@kernel.org>`. The mailed patch additionally
identifies `7cf97b125455` in a `Fixes:` trailer. The commit carries no
reporter, tester, reviewer, acknowledgement, or stable trailer. |
| 1.3 Body | The supervisor receives `EBADF` because `fget()` filters
out `FMODE_PATH` before the descriptor reaches the receiving task. The
author proposes changing the source lookup. The body gives no affected
version or crash trace. |
| 1.4 Hidden fix | The subject reads like an extension. The original
ADDFD commit explicitly intended supervisors to emulate `open()` and
install the resulting descriptor. The cover letter identifies a broker
for which that operation fails. [Original submission](https://lore.kerne
l.org/all/20200603011044.7972-4-sargun@sargun.me/) · [Cover letter](http
s://lore.kernel.org/all/20260924223018.564548-1-
xiyou.wangcong@gmail.com/) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `kernel/seccomp.c`, one addition and one
deletion, one function, `seccomp_notify_addfd()`. |
| 2.2 Before and after | The sole hunk replaces `fget(addfd.srcfd)` with
`fget_raw(addfd.srcfd)` on the normal ioctl path. A valid `O_PATH`
source can proceed to notification validation and installation. An
invalid source still returns `EBADF`. |
| 2.3 Mechanism | This is a descriptor-lookup logic error. Both helpers
look up the supervisor’s descriptor and acquire a reference through the
same implementation. `fget()` supplies the exclusion mask `FMODE_PATH`,
while `fget_raw()` supplies zero. Opening with `O_PATH` sets
`FMODE_PATH`. [Lookup helpers](/home/sasha/linux-cve/fs/file.c:1105) ·
[`O_PATH` initialization](/home/sasha/linux-cve/fs/open.c:947) |
| 2.4 Quality | The existing `fput()` balances the source reference.
Both receiver helpers call `security_file_receive()` before installing
the same file, so the transfer preserves its path-only mode. The diff
changes no locking, notification state, flag validation, or UAPI layout.
Regression risk is low. [Reference release](/home/sasha/linux-
cve/kernel/seccomp.c:1822) · [Receive helpers](/home/sasha/linux-
cve/fs/file.c:1385) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` attributes the local `fget()` and `-EBADF`
lines to `7cf97b125455`, “seccomp: Introduce addfd ioctl to seccomp user
notifier.” Release ancestry places its first mainline release at v5.9.
It is an ancestor of local HEAD. |
| 3.2 Introducing commit | Although the candidate commit has no `Fixes:`
trailer, the mailed patch names the same commit that blame identified.
Its original diff introduced both the lookup and the early return.
Subsequent changes split the receive helpers and added atomic add-and-
send, while the local source lookup retained `fget()`. |
| 3.3 Related history | Local commit `71a0eaa2ac84` fixes interrupted
`SECCOMP_ADDFD_FLAG_SEND` state handling later in this function. The
candidate was submitted as patch 1/2. Patch 2/2, `c96a4cb2c8ba`, adds
the regression test. |
| 3.4 Author | Path-limited history shows Cong Wang authored this
change, its test, and a separate notification-restart change and test.
Local `MAINTAINERS` identifies Kees Cook, the candidate’s committer, as
seccomp maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:24684) |
| 3.5 Prerequisites | The local tree supplies `fget_raw()`,
`receive_fd()`, and `receive_fd_replace()`. The candidate applies and
compiles independently of the restart changes, companion test, and later
explanatory comment. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the exact patch ID. Its revision
search found v1. The four-message thread contains the cover letter, two
patches, and Kees Cook’s acceptance. It contains no objection, requested
revision, or explicit stable nomination. [Patch](https://lore.kernel.org
/all/20260924223018.564548-2-xiyou.wangcong@gmail.com/) · [Maintainer re
ply](https://lore.kernel.org/all/179127542653.155111.1802753417132891175
5.b4-ty@kernel.org/) |
| 4.2 Recipients | `b4 dig -w` listed Cong Wang, Kees Cook, Andy
Lutomirski, Will Drewry, Christian Brauner, and `linux-
kernel@vger.kernel.org`. Cook’s reply verifies maintainer acceptance.
The recipient list alone establishes no individual review endorsement. |
| 4.3 Bug report | The author identifies **Sandlock** as a seccomp open
broker that needs to return genuine `O_PATH` descriptors for application
compatibility. This establishes one affected project. The number of
affected deployments is unverified. [Cover letter](https://lore.kernel.o
rg/all/20260924223018.564548-1-xiyou.wangcong@gmail.com/) |
| 4.4 Series and tests | The companion test reports failure with
`fget()` and success with `fget_raw()`. It checks the received `O_PATH`
flag, requested `FD_CLOEXEC`, and `EBADF` on `read()`. The author
reports 112 functional tests and seven benchmark checks passed. These
are upstream results. [Regression test](https://lore.kernel.org/all/2026
0924223018.564548-3-xiyou.wangcong@gmail.com/) · [Test totals](https://l
ore.kernel.org/all/20260924223018.564548-1-xiyou.wangcong@gmail.com/) |
| 4.5 Stable discussion | Searches of the stable archive for the exact
subject and for `addfd`, `O_PATH`, and `EBADF` returned no matches. I
found no stable-specific technical objection or nomination in the
material retrieved. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `seccomp_notify_addfd()` is the only modified
function. |
| 5.2 Callers | Its direct caller is `seccomp_notify_ioctl()`, through
the ADDFD command on a seccomp notification listener. Native and compat
ioctl entries use that handler in process context.
[Dispatch](/home/sasha/linux-cve/kernel/seccomp.c:1827) · [Listener
operations](/home/sasha/linux-cve/kernel/seccomp.c:1885) |
| 5.3 Callees | The function copies and validates the request, obtains
the source file, checks the notification under `notify_lock`, queues the
transfer, waits for completion, and drops its reference. The local
failure occurs before the lock or queue. [Handler](/home/sasha/linux-
cve/kernel/seccomp.c:1710) |
| 5.4 Reachability | The supervisor issues the ioctl on its listener. In
the notified task, `SECCOMP_RET_USER_NOTIF` leads to
`seccomp_do_user_notification()`, which dispatches queued transfers to
`seccomp_handle_addfd()`. That function selects `receive_fd()` or
`receive_fd_replace()` according to `SETFD`. [Notification
dispatch](/home/sasha/linux-cve/kernel/seccomp.c:1335) · [Queue
processing](/home/sasha/linux-cve/kernel/seccomp.c:1217) ·
[Receiver](/home/sasha/linux-cve/kernel/seccomp.c:1124) |
| 5.5 Similar patterns | The local `SCM_RIGHTS` source-copy path and
`dup()` already use `fget_raw()` to obtain a file for transfer or
duplication. The affected line is the only `fget()` or `fget_raw()` call
in local `kernel/seccomp.c`. [SCM source lookup](/home/sasha/linux-
cve/net/core/scm.c:115) · [`dup()`](/home/sasha/linux-
cve/fs/file.c:1481) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile agrees. The checked-out source still
contains the original failing lookup at line 1738.
[Makefile](/home/sasha/linux-cve/Makefile:2) · [Failing
lookup](/home/sasha/linux-cve/kernel/seccomp.c:1738) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted the
upstream diff with an eight-line offset and no edits. I applied the
exact diff to a temporary copy of the local file and successfully
compiled `seccomp.o` with the local v7.3.6 configuration. |
| 6.3 Equivalent fixes | A path-limited local history search found no
`O_PATH` fix in `kernel/seccomp.c`. The current function body
independently confirms that a valid path-only source still reaches
`-EBADF`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **CORE**, seccomp syscall filtering. This change is
confined to its userspace-notification descriptor-transfer operation. |
| 7.2 Activity | The last 20 local changes across seccomp
implementation, headers, documentation, and tests include notification
state fixes, syscall-entry work, and selftest fixes. Blame shows the
particular lookup survived that activity from ADDFD’s introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Config- and workload-specific. The affected users are
seccomp supervisors transferring `O_PATH` descriptors. The local build
configuration enables `CONFIG_SECCOMP_FILTER`. |
| 8.2 Trigger | A supervisor with a notification listener submits a
valid `O_PATH` source to ADDFD. The rejection follows directly from the
mode mask, independent of timing. Unprivileged use is reachable when
filter setup is permitted with `no_new_privs`, as exercised by the
upstream selftest. Deployment frequency is unverified. [Filter
permission check](/home/sasha/linux-cve/kernel/seccomp.c:691) |
| 8.3 Severity | **MEDIUM.** The ioctl fails outright and prevents
faithful emulation of the requested open. Sandlock supplies a concrete
compatibility impact. The verified failure is a userspace operation
returning `EBADF`. |
| 8.4 Trade-off | **High benefit for affected brokers, low regression
risk.** The operation becomes usable for the reported workload. Ordinary
source descriptors follow the same reference-taking path, invalid
descriptors still fail, and both destination paths retain the security
hook. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a named affected project, deterministic
failure in this checkout, an upstream before-and-after regression test,
a one-line fix, clean application, and a successful local object build.
**Against:** the impact is limited to brokers using this descriptor
class, and accepting it changes a longstanding observable error.
**Unresolved:** deployment count and runtime results on a booted,
patched v7.3.6 kernel. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** The code and
upstream regression test agree. **2. Real user bug — PASS.** Sandlock
reports the failed operation. **3. Important issue — PASS.** It prevents
an existing ioctl from performing a documented broker operation, with
medium functional severity. **4. Small and contained — PASS.** One line
in one function. **5. No new feature or API — PASS.** It corrects source
lookup for the existing descriptor-transfer interface. **6. Local
applicability — PASS.** The exact patch applies and compiles. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) · [Local ADDFD documentation](/home/sasha/linux-
cve/Documentation/userspace-api/seccomp_filter.rst:262) |
| 9.3 Exceptions | No exception is needed. This qualifies as a user-
visible correctness fix. |
| 9.4 Decision basis | The verified broker failure and narrow, tested
correction justify backporting the candidate to v7.3.6. |

### Verification

- **Phase 1.** Matched the subject in path-limited upstream history,
  read `git show` for `54971c806194`, and compared the commit text with
  the archived submission. This established the trailers and the mailed
  `Fixes:` distinction.
- **Phase 2.** Checked `git show --numstat --patch`, read the complete
  local ioctl handler, and inspected `fs/open.c`, the common file
  lookup, both receive helpers, and the LSM hook. These establish the
  mode rejection, reference handling, security checks, and one-line
  scope.
- **Phase 3.** Blamed lines 1735–1741, inspected the introducing diff,
  and checked ancestry against HEAD and release tags. The introduction
  is absent from v5.8 and present in v5.9-rc1 and v5.9. Reviewed path-
  limited file, function, and author history, the companion test, and
  `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  all four saved messages and checked the related documentation
  discussion. Direct web fetches failed, and direct archive queries
  returned HTTP 403. The `b4` archive interface recovered the thread.
  After initializing its search configuration, author/subject search
  confirmed the series, and stable-list queries returned the archive’s
  HTTP 404 no-match response. This establishes the search result only.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source reads to trace listener creation, ioctl dispatch,
  target-side notification handling, both receiver branches, and the
  analogous `SCM_RIGHTS` and `dup()` lookups.
- **Phase 6.** Cross-checked the tag, HEAD, Makefile, and clean local
  source. An initial combined blob lookup failed, then individual
  lookups verified both candidate blob IDs. Dry-ran the candidate and
  companion test separately. Built the patched x86-64 object in a
  temporary directory and used `nm` to confirm its references to
  `fget_raw`, `receive_fd`, and `receive_fd_replace`.
- **Phase 7.** Checked the seccomp maintainer entry, Kconfig
  dependencies, and the last 20 path-limited subsystem changes.
- **Phase 8.** Compared the local permission and mode checks with the
  Sandlock cover letter and the companion test assertions.
  **Unverified:** affected deployment count and a runtime test on
  patched v7.3.6. The local verification was an object build. Runtime
  pass/fail results are attributed to the submitter.
- **Phase 9.** Compared the verified impact and diff with the checked-
  out stable rules and ADDFD documentation. The verdict rests on the
  local failure, reported user impact, test evidence, and successful
  applicability checks.

**YES**

 kernel/seccomp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/seccomp.c b/kernel/seccomp.c
index 94c7ba80a8f74..78f602b420db7 100644
--- a/kernel/seccomp.c
+++ b/kernel/seccomp.c
@@ -1735,7 +1735,7 @@ static long seccomp_notify_addfd(struct seccomp_filter *filter,
 	if (addfd.newfd && !(addfd.flags & SECCOMP_ADDFD_FLAG_SETFD))
 		return -EINVAL;
 
-	kaddfd.file = fget(addfd.srcfd);
+	kaddfd.file = fget_raw(addfd.srcfd);
 	if (!kaddfd.file)
 		return -EBADF;
 
-- 
2.53.0

