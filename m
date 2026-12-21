Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875116;
	b=wJR/H34g2kf0b9y2iDvJ68HJnRWBRWLK4zZCA8RhI7ySsOEVG/V0kEcm5bBmGYVrLOn9
	 DnlQ/0yDleaBD6w7mmOJIQz3s8S8RfoYIyocDmQ0GmGT4p07ilBMOOaB0u2+323L7eMHw
	 F0XG7vrcYuYkIrpRAH2JZaFESRFXohTHSuk6DFHFa3+mcM5aooUT8pRHkDA2TO3Phnc+5
	 7nfBtwXO3sN/JEezr7paAwisJPYOyhHNhSDvCkYWysRbUl/VzxTQPvUPbgWaY6CCAJVHZ
	 Z0f8gPyYqugpGQmrbpXfQBuPrwxHO2WIv4M+Rfl8tnyV5+S9nB8bDEiuP5ksP9UoVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pCu/RjsaqwnO8MSegjXa9hvpYiPPkH3AeTg0S6m7ctA=;
	b=GWx7PgNLlT9chHSyS+ckEIThe6Nxr8arJ6gYoyeim+MjTtPZeVG2ST4wEQ8E4Ikdb9xC
	 SYIZRtnwmu5ZnQiXnztw5znEO8br4VJXff7VQjOp3N+LOVVy3PUrYK1Uk2d2sdJwJ9pnj
	 qVHb5sUpTkKqYhE6EHialS/7VtnxwDF360Xcv93HkNRpIH4uGE7g0ASR5PjRv7EAEX/GQ
	 eZmNwbOQpb7X1H7OJ2MyafN76HJ3App++N+Eklv2+szn7OT6x/4Yh5Rry9oOcr9NcLgbQ
	 wOV77QeF4OnhzPozDfEIRnjSel72HK7BdY2VBf4jXDsKK/fWKeB+60sIsVQHBpl+7KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JT3anO7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD9660895E5;
	Mon, 21 Dec 2026 17:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JT3anO7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38EAD1F000DB;
	Mon, 21 Dec 2026 17:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875115;
	bh=pCu/RjsaqwnO8MSegjXa9hvpYiPPkH3AeTg0S6m7ctA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JT3anO7Z+FPB5Ujn+FTUIewkL3lBA/TWQRyozBVv5nGclV40y33M5JOIziOUWXI5b
	 MLWKvhsNLvNfpNJt059+Q6DXlvDJZ/aRNFXHPU05XhDvzQxXP59OGvQlQNGA7dKhzK
	 S8Eo0tkTanL9FZz0aktTaUFhizWH8YRmJYtpJYGMXNgLaLCRo7IQpaWTN7UVICYyA4
	 tIVLbKi+eMZAyi1RZRPrJ9MlacnZ5ouz6YD3idFHxMxFblJJ1qCrgPt9zypeMA6N6I
	 1JHamKc//JzjQqH7OPMFlPUZPLR4APjldM52CxtTmMXrtbEyqCMw5eYDMYaYAQH0BI
	 5fM2dbiFQMDUw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests/io_uring: cast optval through uintptr_t in mini_liburing.h
Date: Mon, 21 Dec 2026 12:06:05 -0500
Message-ID: <20261221171316.1184659-1050-sashal@kernel.org>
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

[ Upstream commit 699e7ba5915c8b2c76e257e157464f2bfe7ab8bb ]

io_uring_prep_cmd() puts the optval pointer into the 64-bit optval field
of the SQE with a plain cast, which warns on 32-bit architectures:

  mini_liburing.h:272:23: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]

Cast through uintptr_t, and include <stdint.h> for it.

Reviewed-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Link: https://patch.msgid.link/20261104144623.3803717-1-sashal@kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `699e7ba5915c` to the checked-out v7.3.6 tree.** I reproduced
the 32-bit GCC warning and verified a second effect in the generated
submission queue entry (SQE). For the same pointer value `0x80000000`,
the old helper stored `0xffffffff80000000`. The patched helper stored
`0x0000000080000000`. The patch applies cleanly and fixes the strict
build of the network selftest. A separate warning still blocks the
strict 32-bit GCC build of the BPF socket-option test.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem:** `selftests/io_uring`. **Verb:** `cast`. The
stated intent is to convert `optval` through `uintptr_t` before
assigning it to the 64-bit SQE field. |
| 1.2 | The complete trailers are `Reviewed-by: Breno Leitao
<leitao@debian.org>`, `Signed-off-by: Sasha Levin <sashal@kernel.org>`,
`Link:` to the v2 submission, and `Signed-off-by: Jens Axboe
<axboe@kernel.dk>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
`Acked-by`, or stable `Cc` trailer. The verdict gives no weight to Sasha
Levin’s sign-off. [Linked submission](https://patch.msgid.link/202611041
44623.3803717-1-sashal@kernel.org) |
| 1.3 | The body identifies the direct cast from `const void *` to
`unsigned long long` and gives GCC’s `-Wpointer-to-int-cast` diagnostic
at line 272. It specifies 32-bit architectures and gives no kernel
version, crash trace, or runtime failure report. |
| 1.4 | The build fix is explicit. The additional effect, verified
locally, is that 32-bit GCC can set the upper 32 bits of `optval` when
bit 31 of the pointer is set. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, two insertions, one deletion. The only modified
function is `io_uring_prep_cmd()`. [Local header]( /home/sasha/linux-
cve/tools/include/io_uring/mini_liburing.h:259) |
| 2.2 | The first hunk includes `<stdint.h>` so the header declares its
own dependency on `uintptr_t`. The second changes the assignment on the
normal SQE preparation path from a direct pointer cast to `(unsigned
long long)(uintptr_t)optval`. |
| 2.3 | This is a type-conversion bug. The intermediate unsigned
pointer-sized integer preserves the 32-bit address before widening it to
the SQE’s `__u64` field. [SQE declaration](/home/sasha/linux-
cve/include/uapi/linux/io_uring.h:113) |
| 2.4 | The change is surgical. Both tested compilers emitted identical
before-and-after x86-64 assembly for the helper wrapper. On i386, GCC
changed the upper-word store from sign extension to zero. The diff
changes no signature, field layout, locking, or allocation. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | `git blame` attributes the helper and cast to Breno Leitao’s
`ba6e0e5cb5b2`, “selftests/net: Extract uring helpers to be reusable.”
Ancestry checks place it in v6.7-rc1 and v6.7, outside v6.6, and in the
local `HEAD`. The first final release containing this header assignment
was v6.7. |
| 3.2 | There is no `Fixes:` target. I inspected the blame-identified
introduction directly. It created the shared header, and the preceding
network-test source had no `io_uring_prep_cmd()` or `optval` assignment.
|
| 3.3 | Local file history shows two later changes, `73061dbeca78` for
queue initialization parameters and `145e00743925` for `NO_SQARRAY`.
Neither changed the blamed assignment. |
| 3.4 | Sasha Levin authored the candidate. The scoped author search
found only this change in `tools/include/io_uring` over the period
examined. The local `MAINTAINERS` lists Jens Axboe for io_uring. Breno
Leitao, who wrote the original helper, reviewed the fix.
[Maintainers](/home/sasha/linux-cve/MAINTAINERS:13732) |
| 3.5 | The patch references no prerequisite commit. The local header is
byte-for-byte identical to the candidate’s parent version, and the patch
applies standalone. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v2 by patch ID. It found v1 on November 3 and
v2 on November 4, 2026. Breno independently reproduced the warning with
`gcc -m32`, confirmed the cast removed it, and requested the explicit
`<stdint.h>` include. V2 incorporated that request. Jens acknowledged
applying v2 upstream. The two threads contained no NAK or request for
stable. [Reviewer’s reply](https://lore.kernel.org/r/ausFj54fk-
_oP5i5@gmail.com) · [V2 thread](https://lore.kernel.org/r/20261104144623
.3803717-1-sashal@kernel.org) |
| 4.2 | `b4 dig -w` listed Sasha Levin, Jens Axboe, Pavel Begunkov,
Breno Leitao, Shuah Khan, and the io-uring, linux-kselftest, and linux-
kernel lists. The reviewer on record is Breno. Jens and Shuah are the
listed io_uring and kselftest maintainers respectively. |
| 4.3 | The author reported testing with GCC 16 and Clang 21 and seeing
the warning in KernelCI’s 32-bit ARM builds. Breno’s reply independently
confirms GCC. I did not verify the ARM build log or establish a count of
affected users. [Original report](https://lore.kernel.org/r/202611031639
26.641431-1-sashal@kernel.org) |
| 4.4 | This was one patch submitted twice. The v2 changelog identifies
the include as the revision, and Jens’s reply identifies the patch as
`1/1`. [Maintainer reply](https://lore.kernel.org/r/179380485099.4021488
.15926225621505501263.b4-ty@b4) |
| 4.5 | Stable-archive searches for the exact subject and for the
function plus diagnostic returned no matches. I found no stable-specific
technical objection or nomination in the material retrieved. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The sole affected function is the userspace inline helper
`io_uring_prep_cmd()`. |
| 5.2 | A tree-wide symbol search found one direct caller,
`uring_sockopt()` in the BPF selftests. The network test
`io_uring_zerocopy_tx.c` also includes the header. GCC diagnoses the
inline definition while compiling that file even though it does not call
the helper. [BPF call site](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/sockopt.c:1032) · [Network
test include](/home/sasha/linux-
cve/tools/testing/selftests/net/io_uring_zerocopy_tx.c:39) |
| 5.3 | The helper calls `memset()` and fills the SQE. Its caller
obtains the entry, calls the helper, submits the entry, and waits for
completion. The kernel socket-command handlers read `sqe->optval`
through `u64_to_user_ptr()`. [Caller](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/sockopt.c:1014) · [Kernel
consumers](/home/sasha/linux-cve/io_uring/cmd_net.c:25) |
| 5.4 | For cases marked `io_uring_support`, `test_sockopt()` invokes
`run_test()` with io_uring enabled. The get/set wrappers reach
`uring_sockopt()` and the changed assignment. Compiling either including
source is enough to reach the diagnostic, without running a test or
issuing a syscall. [Test entry point](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/sockopt.c:1220) |
| 5.5 | The neighboring `io_uring_prep_send()` converts its buffer
pointer through `unsigned long`. The direct `optval` cast occurs once in
this header. [Neighboring helper](/home/sasha/linux-
cve/tools/include/io_uring/mini_liburing.h:287) |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The top-level Makefile agrees. The affected assignment is present at
line 272. [Local source](/home/sasha/linux-
cve/tools/include/io_uring/mini_liburing.h:272) |
| 6.2 | **Clean apply.** The local header and upstream parent both have
blob ID `44be4446feda5978e52d52389d49637941da9336`. `git apply --check
--verbose` succeeded without adjustments. |
| 6.3 | The local file history and scoped searches found no equivalent
fix. Compiling the unchanged checkout reproduced the diagnostic. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for this change. The affected code is shared
userspace selftest infrastructure for networking and BPF. The patch
modifies one file under `tools/include`. |
| 7.2 | The local `io_uring/` history shows active development,
including polling, cancellation, and networking changes in November
2026. The shared test header has only three commits in local `HEAD`
history, with the original cast intact. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The verified build impact is on people compiling these selftests
for 32-bit x86 with GCC. The local 64-bit GCC and Clang object builds
passed before and after. |
| 8.2 | Compiling the network test with GCC 16, `-m32 -Wall` produces
the warning. Adding `-Werror` makes compilation fail. The patched object
passes both. No privileges, kernel configuration, or timing condition is
needed to trigger the compiler diagnostic. |
| 8.3 | **MEDIUM for selftest builds.** GCC’s strict network-test build
fails before the patch and passes afterward. The BPF Makefile enables
`-Werror` by default. Its socket-option object loses the header error
but still fails on two pointer casts in `ASSERT_NEQ(sqe, NULL, ...)`.
The SQE value difference was verified in userspace. An end-to-end
socket-option failure was not established. [BPF build
flags](/home/sasha/linux-cve/tools/testing/selftests/bpf/Makefile:59) ·
[Separate assertion](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/sockopt.c:1027) |
| 8.4 | **Modest benefit, very low regression risk.** The fix restores
one strict 32-bit selftest build and makes the stored address correct
for the tested high-bit pointers. Its limited scope and exact source
match favor backporting. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For:** reproducible diagnostic, strict network-test build
restored, corrected SQE value, independent reviewer confirmation, clean
application. **Limits:** the affected code is test infrastructure, and
the BPF test has a separate build blocker. **Unverified:** an end-to-end
socket-option failure, the original ARM CI log, and the number of
affected users. |
| 9.2 | **1. Correct and tested — PASS.** Local compiler and value
checks plus independent review. **2. Real bug — PASS.** Reproduced on
the checked-out source. **3. Important issue — PASS under the build-fix
criterion.** A strict selftest build fails. **4. Small and contained —
PASS.** One header, `+2/−1`. **5. No new feature or API — PASS.** Only
an include and conversion change. **6. Applies locally — PASS.** Exact
preimage and successful dry run. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 | **Build-fix exception applies.** The local stable rules
explicitly recognize build errors, and this one was reproduced. |
| 9.4 | The verified build and pointer-conversion benefits justify the
backport to v7.3.6. |

### Verification

- **Phase 1.** Located `699e7ba5915c` with a date- and path-limited
  subject search. `git show --format=fuller` confirmed the message,
  author, committer, and trailers.
- **Phase 2.** Checked the full diff, numstat, helper body, and UAPI
  field declaration. Compared optimized wrapper assembly with GCC 16 and
  Clang 21 on i386 and x86-64. Only GCC i386 changed the upper-word
  store.
- **Phase 3.** Ran line-limited blame, inspected the introducing commit
  and its parent, checked release ancestry with `git merge-base --is-
  ancestor`, and examined path-limited file, function, and author
  history. Verified the candidate is in the local `origin/master`
  history.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, retrieved v1 with
  `b4 mbox`, and read both threads. Direct web retrieval failed and
  `lei` timed out. The `b4` archive backend recovered the messages.
  Stable subject and diagnostic searches returned no matches, and a
  control search returned messages from the same stable archive.
- **Phase 5.** Used `git grep` and source inspection because semcode was
  unavailable. Traced the sole caller, both header consumers, the
  get/set wrappers, the submission path, the kernel field reads, and the
  neighboring send helper.
- **Phase 6.** Checked the tag, Makefile version, `HEAD`, working-file
  hash, and upstream parent blob. Checked scoped history for an
  equivalent fix and dry-ran the candidate with `git apply --check`. The
  checkout’s header remained unmodified.
- **Phase 7.** Read the io_uring and kselftest `MAINTAINERS` entries and
  compared the last 20 `io_uring/` commits with the shared header’s
  history.
- **Phase 8.** Compiled both real selftest translation units before and
  after with GCC 16 and Clang 21 using `-m32` and `-m64`. The 32-bit
  tests used multilib headers staged under `/tmp`. After correcting
  include order, GCC isolated the header error and the separate BPF
  assertion errors. Local Clang passed both sources before and after
  under `-Wall -Werror`. A userspace probe, initially blocked by the
  sandbox and then run successfully, confirmed the stored values for
  both a real stack pointer and `0x80000000`. It did not submit an SQE.
- **Phase 9.** Checked the local stable rules against the diff, clean-
  apply result, review thread, compiler results, and measured SQE
  values. The decision does not depend on a full selftest-suite run or
  an inferred kernel failure.

**YES**

 tools/include/io_uring/mini_liburing.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/include/io_uring/mini_liburing.h b/tools/include/io_uring/mini_liburing.h
index 44be4446feda5..6afe7efb44978 100644
--- a/tools/include/io_uring/mini_liburing.h
+++ b/tools/include/io_uring/mini_liburing.h
@@ -3,6 +3,7 @@
 #include <linux/io_uring.h>
 #include <sys/mman.h>
 #include <sys/syscall.h>
+#include <stdint.h>
 #include <stdio.h>
 #include <string.h>
 #include <unistd.h>
@@ -269,7 +270,7 @@ static inline void io_uring_prep_cmd(struct io_uring_sqe *sqe, int op,
 
 	sqe->level = level;
 	sqe->optname = optname;
-	sqe->optval = (unsigned long long)optval;
+	sqe->optval = (unsigned long long)(uintptr_t)optval;
 	sqe->optlen = optlen;
 }
 
-- 
2.53.0

