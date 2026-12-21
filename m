Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874212;
	b=3eWoXfs3GNsNQyFLDMAN3t27jKbABymcjnPbFTLcwPusJXSEcIFJ6WFKQulDOLoxBeXu
	 WgL3qcc0GQY74LZXQ68W6kffAoijFWcUQhBy87Qu5qDzqkcAMR93tX2wzh5X9M98MVt6o
	 VPsDTYNs4R/0TzqDwnK/BlmA5hbMfZLJMFjzHSrQvyLxfAsgLL55sjvIha5fqKLZBopDy
	 VgA80ZkDJ2SHpC0n1x06avIKd/d9fA6wbHLnaGAPsgtfl10Gw0Yd0TeOG4yu50toyaHFc
	 GiI8c1zHNEjcyHI+Vz5LVq7iPBhgz/ttDwRbpBK5JrUKyaPicM/MEAuo/ESRceq/AIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=FoAbTQPlbpbZjOxoMOGn75LT1zmaYJ0ErloFKnmTFXQ=;
	b=22GzIhh88EuUw+wQ/pzWLywiBSy9E+4UnmJKtyDZmqLUGuQM58EBwaA9GrmWD0dxlsJB
	 QYpmbT4IbO9BI5sxLQ5PNnjcNSVj15RAxFJKoe1FpaDyiNsoJmVQgz5Vwz8WI0TLNpdSj
	 62O6K+4yjaLn94MtQdB+HoR7+YJU+pPSovPX60hfZ7MRcXiuCoMrfqUywdu3xMVqhfvkc
	 0tXYQw9StIh6zjll02Mdb3Eh4SqrKSCEizGfYO6seCq/eSFo4zdlvDzHMNaxeQBQd+VrL
	 gzQcKbyvmrtblMD9dauIRMOm3p/DJl4lGPzccayqwwbfmYrzOZqvoVzsWUNdnSDaO2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRvJSayM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41952607958E;
	Mon, 21 Dec 2026 17:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRvJSayM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B2451F000E7;
	Mon, 21 Dec 2026 17:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874212;
	bh=FoAbTQPlbpbZjOxoMOGn75LT1zmaYJ0ErloFKnmTFXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CRvJSayMNxZ8PiGjnZFYWwAC3vz4P97yWyAd3Vxesn8UmhUelIYTbuWq5SLZXyp5y
	 TEpWGxTGY4LIy7yaShZbJQuhdMDFNXTJg2yhCFfuPPAzzxQwRnaKqWvBaI7pB3foBE
	 mX5zO/4Aa7d+XRYtsSgBZfQQV3WzvpFc/ZtJGJWS1KFuMtDqsh1AhTSINUyXw7RzeD
	 VLLlS1hd0itLcuJJvnrJWw4O0uaIBvvYIo3OuL1NEqBqmbP5+WEQjD0HC/oamhxLbl
	 A9qsLMX3NJEFg5bQBA1MSHpa9mzvbWwpXYI+L4vApyzSGNOm5Fp2KZViQVTN4cfWZ0
	 qOITpUnhr+pkw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: futex2: fix documented errno names for futex_waitv
Date: Mon, 21 Dec 2026 11:57:36 -0500
Message-ID: <20261221171316.1184659-541-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit baab8aa73d69ef80ea13a205c16d8cb0bfe4d6e2 ]

The documentation cited -EAGAIN and -ETIMEOUT, but futex_waitv()
returns -EWOULDBLOCK on value mismatch and -ETIMEDOUT when the
timeout expires, per kernel/futex/waitwake.c.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260831143125.151360-2-ivanrwcm25@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `baab8aa73d69e` to the checked-out v7.3.6 tree.** Its
`futex_waitv()` guide names `ETIMEOUT`, which is undefined in the local
Linux errno headers. I verified that a C expression using the documented
name fails to compile and that the corrected `ETIMEDOUT` compiles. The
other edit is narrower: `EWOULDBLOCK` matches the implementation’s
spelling and has the same value as `EAGAIN`. The two-line documentation
change applies cleanly. [Local guide](/home/sasha/linux-
cve/Documentation/userspace-api/futex2.rst:54) · [Errno
definitions](/home/sasha/linux-cve/include/uapi/asm-generic/errno.h:22)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `docs: futex2`; action `fix`; intent is to
correct the two errno names documented for `futex_waitv()`. |
| 1.2 Tags | `Signed-off-by: Iván Ezequiel Rodriguez
<ivanrwcm25@gmail.com>`; `Signed-off-by: Jonathan Corbet
<corbet@lwn.net>`; `Message-ID:
<20260831143125.151360-2-ivanrwcm25@gmail.com>`. These are the complete
trailers. |
| 1.3 Body | The author identifies the value-mismatch and timeout
returns in `kernel/futex/waitwake.c`. The commit describes a discrepancy
in the guide and gives no crash trace, affected release, or user
incident. |
| 1.4 Hidden fix | The subject describes the change directly. The
meaningful distinction is that `ETIMEOUT` is an invalid identifier,
whereas `EAGAIN` is a valid alias for the mismatch result. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `Documentation/userspace-api/futex2.rst`,
with two insertions and two deletions in one hunk. No function changes.
|
| 2.2 Before and after | For a value mismatch, `-EAGAIN` becomes
`-EWOULDBLOCK`. For timeout expiry, `-ETIMEOUT` becomes `-ETIMEDOUT`.
Both edits describe existing return paths. |
| 2.3 Mechanism | A reader using the documented timeout identifier in C
gets an undeclared-identifier error with this tree’s headers. The
mismatch edit makes the guide agree literally with the source. |
| 2.4 Quality | Both replacement names match the relevant return
statements. The corrected page parses as reStructuredText, and both
names render as inline literals. The patch changes no executable code or
UAPI definition. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both lines originate in `dd0aa2cd2e9e3`, “futex2:
Documentation: Document sys_futex_waitv() uAPI.” Ancestry checks place
it after v5.15 and in v5.16-rc1, as well as in local `HEAD`. The wording
dates to the v5.16 release cycle. |
| 3.2 `Fixes:` target | The commit has no `Fixes:` trailer. Blame
independently identifies the original documentation commit. |
| 3.3 File history | The original addition is the sole entry in this
file’s local history. At the candidate commit, the file history contains
the original addition and this correction. |
| 3.4 Author | Rodriguez also authored `2fded3140d606`, an `ntsync`
documentation correction. `MAINTAINERS` lists Corbet as documentation
maintainer. |
| 3.5 Prerequisites | The candidate references no prerequisite commit.
Its parent’s documentation blob is byte-for-byte identical to the one at
local `HEAD`, and the patch passes an independent applicability check. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID to
`[PATCH 1/7]` dated August 31, 2026. Its revision search returned v1
only. Corbet’s cover-letter reply confirms he took the documentation
patches. The retrieved thread contains no objection or stable nomination
specific to the futex edit. [Original submission](https://lore.kernel.or
g/all/20260831143125.151360-2-ivanrwcm25@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/all/87mrti70vy.fsf@trenco.lwn.net/) |
| 4.2 Recipients | `b4 dig -w` lists Corbet, `linux-doc`, and `linux-
kernel` among the recipients. Corbet signed the commit. The thread’s
explicit `Reviewed-by` from Bartosz Golaszewski concerns the GPIO patch.
|
| 4.3 Bug report | The commit has no `Reported-by:` or `Link:` trailer.
The cover letter says the author found the discrepancies by comparing
documentation with the implementation on v7.3-rc1. The number of
affected users is unknown. [Cover letter](https://lore.kernel.org/all/20
260831143125.151360-1-ivanrwcm25@gmail.com/) |
| 4.4 Series | The six sibling patches concern Landlock, GPIO, DMA-BUF
heaps, VDUSE, and the ioctl registry. The futex correction applies
independently. |
| 4.5 Stable discussion | I found no stable-specific discussion. Subject
and errno searches of the stable archive returned HTTP 404, although a
release control query succeeded. An exhaustive negative remains
unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function is modified. The two relevant functions
are `futex_wait_multiple_setup()` and `futex_wait_multiple()`. |
| 5.2 Callers | The `futex_waitv` syscall calls `futex_wait_multiple()`,
which calls `futex_wait_multiple_setup()`. `io_uring` also calls the
setup helper. [Syscall](/home/sasha/linux-
cve/kernel/futex/syscalls.c:348) · [io_uring caller](/home/sasha/linux-
cve/io_uring/futex.c:272) |
| 5.3 Callees and outcomes | Setup reads the futex value and unqueues
earlier entries on mismatch. If no wakeup has already won, it returns
`-EWOULDBLOCK`. After sleeping, the outer function checks for a woken
entry before returning `-ETIMEDOUT` for an expired timer. [Mismatch
return](/home/sasha/linux-cve/kernel/futex/waitwake.c:524) · [Timeout
return](/home/sasha/linux-cve/kernel/futex/waitwake.c:594) |
| 5.4 Reachability | Both outcomes are reachable through the ordinary
userspace syscall. The local `futex_waitv` selftests explicitly expect
`errno == EWOULDBLOCK` on mismatch and `ETIMEDOUT` on timeout with
either supported clock. [Mismatch selftest](/home/sasha/linux-
cve/tools/testing/selftests/futex/functional/futex_wait_wouldblock.c:74)
· [Timeout selftest](/home/sasha/linux-
cve/tools/testing/selftests/futex/functional/futex_wait_timeout.c:168) |
| 5.5 Similar patterns | The single-futex wait path uses the same errno
pair. The affected line was the only `ETIMEOUT` occurrence found under
`Documentation/userspace-api`. [Single-futex
mismatch](/home/sasha/linux-cve/kernel/futex/waitwake.c:678) · [Single-
futex timeout](/home/sasha/linux-cve/kernel/futex/waitwake.c:729) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe` identifies `HEAD` as **v7.3.6**, commit
`1a0388846138e`. Its guide still contains `-EAGAIN` at line 54 and
`-ETIMEOUT` at line 57. [Local guide](/home/sasha/linux-
cve/Documentation/userspace-api/futex2.rst:54) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` succeeded on the exact candidate diff. No adjustment is
needed. |
| 6.3 Equivalent local fix | The current text, file history, and
matching preimage blob establish that this tree still has the original
wording. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **CORE** synchronization interface. The changed
artifact is its userspace reference guide. |
| 7.2 Activity | The last 20 commits under `Documentation/userspace-api`
show ongoing work, including `mseal`, Landlock, and `ntsync`
documentation. This particular futex guide retains its original wording
in local `HEAD`. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The direct beneficiaries are developers consulting
this tree’s `futex_waitv()` documentation. Runtime use of the syscall
requires `CONFIG_FUTEX`. [Build rule](/home/sasha/linux-
cve/kernel/Makefile:68) |
| 8.2 Trigger | Using `ETIMEOUT` as a C identifier is sufficient to
encounter the documentation defect. The documented syscall outcomes
require a mismatching value or an expired wait, respectively. The
syscall path has no capability check for these ordinary waits. Frequency
in deployed applications is unverified. |
| 8.3 Severity | **LOW.** The compiler rejected the erroneous timeout
name. No kernel failure or deployed application incident was
established. |
| 8.4 Trade-off | Modest, concrete benefit for developers implementing
timeout handling. Regression risk is negligible because the patch
changes two inline literals and both were checked against the local
source and headers. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the compiler
diagnostic for `ETIMEOUT`, the matching implementation and selftests,
and the clean apply. The case against is limited severity: the mismatch
spelling already has the correct numeric value, and no deployed failure
was reported. User incidence and any separate stable-list discussion
remain unverified.

**9.2 Record:** The local stable rules exclude trivial spelling changes
*without user benefit*. Correcting an undefined identifier in syscall
reference documentation has a demonstrable benefit. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Checked both return
statements, compiled both corrected names against local headers, and
parsed the corrected page. |
| 2. Fixes a real user-facing bug | PASS | The guide supplies an invalid
identifier for timeout handling. |
| 3. Serious runtime issue | FAIL | Low-severity documentation defect. |
| 4. Small and contained | PASS | Two replacements in one documentation
hunk. |
| 5. No new feature or API | PASS | The diff changes prose only. |
| 6. Applies to the local tree | PASS | Identical preimage and
successful `git apply --check`. |

**9.3 Record:** The requested documentation-fix exception applies. The
compiler check demonstrates why this correction matters to readers.

**9.4 Record:** Take the standalone documentation correction for v7.3.6
as written.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master`, read the full commit
and trailers with `git show`, and verified upstream ancestry. Initial
sandbox commands failed before execution because `/tmp` had exhausted
its inodes. The read-only checks were rerun successfully. The checkout-
specific project directory had no `memory/` directory. |
| 2 | Inspected `git show --numstat` and the full hunk. Compared both
replacements against `waitwake.c` and generic and architecture-specific
errno headers. |
| 3 | Ran line-range blame, inspected the introducing commit, tested
release and `HEAD` ancestry, and searched file- and author-scoped
histories. Checked the documentation and futex entries in `MAINTAINERS`.
|
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`; read the cover letter,
original submission, sibling subjects, and replies. The web reader could
not open the archive and direct requests returned 403. `b4` recovered
the thread. After initializing the archive client, stable-scoped
searches returned 404; the original-submission and stable-release
control searches succeeded. |
| 5 | Semcode was unavailable. Searched local call sites and read the
syscall, wait helpers, sibling paths, syscall table, and selftest
assertions. Runtime selftests were inspected but not executed on a
booted v7.3.6 kernel. |
| 6 | Checked `git describe`, the Makefile, local line contents, blob
IDs, and file history. Dry-ran the exact patch successfully and verified
the tracked worktree was clean. |
| 7 | Inspected the last 20 commits scoped to `Documentation/userspace-
api` and compared them with the history of `futex2.rst`. |
| 8 | Compiled syntax-only C assertions using the names extracted from
the original and corrected pages. The original failed on undeclared
`ETIMEOUT`; the corrected pair passed and matched the implementation.
Parsed the corrected reStructuredText and verified both literals. |
| 9 | Read this checkout’s stable rules and assessed the documentation
exception against the demonstrated compiler error, diff scope, and local
applicability. |

**YES**

 Documentation/userspace-api/futex2.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/userspace-api/futex2.rst b/Documentation/userspace-api/futex2.rst
index 9693f47a7e628..615616305c57c 100644
--- a/Documentation/userspace-api/futex2.rst
+++ b/Documentation/userspace-api/futex2.rst
@@ -51,10 +51,10 @@ future extension.
 
 For each entry in ``waiters`` array, the current value at ``uaddr`` is compared
 to ``val``. If it's different, the syscall undo all the work done so far and
-return ``-EAGAIN``. If all tests and verifications succeeds, syscall waits until
+return ``-EWOULDBLOCK``. If all tests and verifications succeeds, syscall waits until
 one of the following happens:
 
-- The timeout expires, returning ``-ETIMEOUT``.
+- The timeout expires, returning ``-ETIMEDOUT``.
 - A signal was sent to the sleeping task, returning ``-ERESTARTSYS``.
 - Some futex at the list was woken, returning the index of some waked futex.
 
-- 
2.53.0

