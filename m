Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874951;
	b=b73PkhqXSn+oby8hG87IJVEGhNeS5GFiIS6qW1zHjDxkxsjjRngfXj53G2cJysrjXvt3
	 xfMZGS2sZ+5rN5gOvTCzQsukw9VRovY+cbMOH+PMheJfmLA+nyOFSdYAxJneY9vSwgASF
	 xEjh8S81XgaMB6R6K/7p2ilZPThtzVhkEmkQG8rwohd/TjB4Z4Pv5MwQFesweyuAk68A2
	 /GH9dPwUpCvSGP8p/foUMFH1+/lP2LfZfUFbMsnfNGLofHJAMNmyBY1/HMSdqnon2eCMq
	 PKFTPkb/PIz/OyaA0DKGVAAW9S8J8D+QbogZ7I720rgnRsDD1s0wkX00xNYsW2ciO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=t/8+cVlcqgr9z5Q1FMoF8C642wD5i2EteQ41a5XcCjk=;
	b=mN/3DC06sgALdWYADfE4U6u3Piq8w1BJtLQZiFzSyb6bDAbE8VUdd1QuGHyf/6TMqkMv
	 8hgY6AXYlMF230sRBoNAhanbToZhBJwlDrdvcivNx5rWjXzbVHt+9chxAqWRLcqeJQzJ5
	 jbRRvRLYNoI7xvY8Z0QOSlTD4RNlHtbek9d0nioHMs8SL02u16SaDFA7RlB1reHOVTDkR
	 mSsebDInpWwLcX+QXXvF8ZjUdj3//rYDuL53HoPuvQAj/0CwgucJ6RwMxUnypaL3un1Yh
	 6pMIWL3/8q3pJ8odDDQhxNIGGHsLG+AFvzZhdbiAtSgo6cdw2FnzcsVp9CMB9ROQHhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVqhtYWY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1818F6166491;
	Mon, 21 Dec 2026 17:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVqhtYWY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C286F1F000DE;
	Mon, 21 Dec 2026 17:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874950;
	bh=t/8+cVlcqgr9z5Q1FMoF8C642wD5i2EteQ41a5XcCjk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dVqhtYWYazIcayemS4Z2kLyY65AGLXVWSYOXt8zsux/q1M1x9Eo62BkWpTYjg2PGw
	 OWEow1GUJsQ5XI0fegRQI42iaxsAVko/gPbC9E6W+OzrGtipo3XfFmTNM+AeY1K/60
	 iMwb1ukzsIWYCe04NyvbKUFqxUyycJfBhFTqxOV34+9i1nHV5+XdsxEJ+TUp/fdF6g
	 alRD4zlTfE8DjuYofapaCGY4jk8U1XseaZpoVzH5KpFTZrfOUuUD2fXgRB/Bj7hNW2
	 BJwnlbbOki1G3JSK+rLCCI0/tBs9mhP5DYQsGMjPqZcLfztgZfFzP4GyKG95swSQzl
	 NJ2WzTY9+Cj+Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests/bpf: Don't cast a pointer to .bss in arena_htab_asm
Date: Mon, 21 Dec 2026 12:04:31 -0500
Message-ID: <20261221171316.1184659-956-sashal@kernel.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit fcda8096dc5d9cabe86a5bab7fa514d01b5011a7 ]

arena_htab_asm is arena_htab.c with BPF_ARENA_FORCE_ASM. In this variant
__arena has no address space, so arr1 is in .bss, and cast_kern() is a real
insn. cast_kern(arr) turns the pointer to .bss into an offset in the arena.
Each of the 100000 stores to arr[i] faults, and the fault handler of the
arena skips it.

Remove the cast. In the other variant it is a nop. The prog takes 67 ms in
place of 950 ms on a kernel with lockdep.

With one time slice for all may_goto of a prog, may_goto stops the loops of
the old prog after 250 ms. The test does not see that, because it looks at
the first keys only.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261031215543.682284-3-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `fcda8096dc5d9` to the checked-out v7.3.6 tree.** Its
assembly-mode BPF selftest casts the address of a 100,000-byte `.bss`
array into an arena offset. The test can pass while its array writes go
to the wrong address because the harness checks only four hash keys. I
compiled both variants before and after the patch. The fixed assembly
variant writes directly to `arr1[i]`, and the native LLVM variant has
identical instructions and relocations. The fix has value independently
of the later `may_goto` timing change. [Local test
program](/home/sasha/linux-
cve/tools/testing/selftests/bpf/progs/arena_htab.c:37) · [Harness
assertions](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/arena_htab.c:16)

### Phase 1 · Commit message

| Record: | Finding |
|---|---|
| 1.1 Subject | Subsystem `selftests/bpf`. Action “Don't cast.” The
intent is to preserve the `.bss` pointer in `arena_htab_asm`. |
| 1.2 Tags | The complete trailers are `Signed-off-by: Alexei
Starovoitov <ast@kernel.org>` and `Link: https://patch.msgid.link/202610
31215543.682284-3-alexei.starovoitov@gmail.com`. There are no reporter,
tester, reviewer, acknowledgement, `Fixes`, or stable Cc trailers. |
| 1.3 Body | The author reports that the arena fault handler skipped the
misdirected stores and that removing the cast reduced runtime from 950
ms to 67 ms with lockdep. The reported 250 ms early exit concerns the
series’ shared time slice. The message names no affected release.
[Original submission](https://lore.kernel.org/bpf/20261031215543.682284-
3-alexei.starovoitov@gmail.com/) |
| 1.4 Hidden fix | The speedup has a correctness explanation. The
compiled assembly-mode program uses an arena address for a store whose
destination is a `.bss` symbol. |

### Phase 2 · Diff

| Record: | Finding |
|---|---|
| 2.1 Inventory | One hunk in
`tools/testing/selftests/bpf/progs/arena_htab.c`, inside
`arena_htab_llvm()`. Zero insertions and two deletions, comprising
`cast_kern(arr);` and a blank line. |
| 2.2 Control flow | Before the first insertion loop, the assembly
variant converts `arr` to an arena pointer. After the patch, the store
uses the `.bss` base plus `i`. The cast of the separately allocated
`htab` remains in place. |
| 2.3 Mechanism | Address-space error. In forced-assembly mode,
`__arena` supplies a BTF type tag and `cast_kern()` emits an
instruction. In native LLVM mode, `__arena` selects address space 1 and
the explicit macro expands to nothing. [Macro
definitions](/home/sasha/linux-
cve/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h:35)
|
| 2.4 Quality | The deletion matches the storage class in both builds.
Disassembly confirms the intended assembly store and byte-identical
native `syscall` code. Regression risk is very low and confined to the
selftest. |

### Phase 3 · Git history

| Record: | Finding |
|---|---|
| 3.1 Blame | `dedf56d775c0b` introduced `arr1`, `cast_kern(arr)`, and
the indexed store together. It first appeared in the v6.11 release cycle
and is an ancestor of this checkout. |
| 3.2 Introducing commit | There is no `Fixes:` target. Inspecting the
blamed commit directly shows that it extended the existing arena hash-
table test for verifier `add_const` coverage. |
| 3.3 File history | The local file has four commits. `8df839ae23b8c`
created the test, `10ebe835c937a` adjusted LLVM support, `6a8260147745f`
changed kfunc prototype handling, and `dedf56d775c0b` added the affected
loop. The candidate was submitted as patch 2 of 9. |
| 3.4 Author | Alexei Starovoitov is listed as a BPF maintainer,
authored the original test and the change introducing the cast, and
authored the related `may_goto` work. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:4950) |
| 3.5 Dependencies | The deletion needs no other series patch. The
shared-budget commit `ec274bb4665c2` is outside `HEAD`. Local code still
keeps the timed-loop count and timestamp in each subprogram’s stack
frame. [Local loop implementation](/home/sasha/linux-
cve/kernel/bpf/fixups.c:1879) |

### Phase 4 · Mailing list

| Record: | Finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
v2, patch 2/9. The cover letter says patches 1–6 were added in v2, and
the subject search found only this revision of the candidate. The
retrieved 18-message thread had zero direct replies to patch 2. No
objection or stable nomination for this hunk appeared in the thread. [Pa
tch](https://lore.kernel.org/bpf/20261031215543.682284-3-
alexei.starovoitov@gmail.com/) · [Cover letter](https://lore.kernel.org/
bpf/20261031215543.682284-1-alexei.starovoitov@gmail.com/) |
| 4.2 Recipients | The patch went to `bpf@vger.kernel.org`, with Daniel
Borkmann, Andrii Nakryiko, Eduard Zingerman, and Kumar Kartikeya Dwivedi
copied. Andrii and Eduard are listed as BPF selftest maintainers. The
recipient list establishes delivery. Independent review of this hunk is
unverified. [Selftest maintainers](/home/sasha/linux-
cve/MAINTAINERS:5085) |
| 4.3 Bug report | The commit link leads to the author’s submission and
measurements. I found no separate user or fuzzer report. The number of
affected users is unknown. |
| 4.4 Series | The cover letter groups patches 2–4 as selftest changes
and identifies patch 7 as the shared-budget implementation. It reports
x86-64 selftest runs with no new failures, including a KASAN run. The
wrong `.bss` cast is independently visible in v7.3.6. [Series testing
and revision history](https://lore.kernel.org/bpf/20261031215543.682284-
1-alexei.starovoitov@gmail.com/) |
| 4.5 Stable archive | Two targeted lore searches returned “No results
found” for the candidate subject and the combination `arena_htab_asm` /
`cast_kern`. No stable-specific rationale surfaced in those searches. |

### Phase 5 · Code semantics

| Record: | Finding |
|---|---|
| 5.1 Functions | The only edited definition is `arena_htab_llvm()`. The
assembly wrapper defines `BPF_ARENA_FORCE_ASM`, renames that function
`arena_htab_asm()`, and includes the same C file. [Assembly
wrapper](/home/sasha/linux-
cve/tools/testing/selftests/bpf/progs/arena_htab_asm.c:3) |
| 5.2 Callers | `serial_test_arena_htab()` dispatches the two subtests.
Each opens and loads its skeleton and invokes the corresponding BPF
program through `bpf_prog_test_run_opts()`. [Test
harness](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/arena_htab.c:33) |
| 5.3 Callees | The program allocates and initializes the hash table,
calls `htab_update_elem()` in both loops, and publishes the table
pointer for userspace. The faulty byte store follows the first loop’s
hash update. The verifier recognizes the cast result as `PTR_TO_ARENA`,
and the x86 BPF exception handler advances past a faulting access.
[Verifier](/home/sasha/linux-cve/kernel/bpf/verifier.c:16231) · [x86
exception handler](/home/sasha/linux-
cve/arch/x86/net/bpf_jit_comp.c:1513) |
| 5.4 Reachability | The userspace runner issues `BPF_PROG_TEST_RUN`,
which dispatches to `bpf_prog_test_run_syscall()` for this program type.
The harness checks keys **0, 4, 8, and 12**. It never reads `arr1` or
checks the final iteration. [Kernel test runner](/home/sasha/linux-
cve/net/bpf/test_run.c:1683) · [Key checks](/home/sasha/linux-
cve/tools/testing/selftests/bpf/prog_tests/arena_htab.c:22) |
| 5.5 Similar patterns | A selftest-tree search found only this
`cast_kern(arr)`. Nearby casts operate on arena allocations or arena
bucket pointers. Their operands have a different origin. [Arena
allocator](/home/sasha/linux-
cve/tools/testing/selftests/bpf/bpf_arena_alloc.h:29) · [Bucket
selection](/home/sasha/linux-
cve/tools/testing/selftests/bpf/bpf_arena_htab.h:19) |

### Phase 6 · Local applicability

| Record: | Finding |
|---|---|
| 6.1 Target | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138e`. The affected cast is present at line 37. |
| 6.2 Application | The local file and the candidate’s parent have the
identical Git blob `81eaa94afeb01`. Both the worktree and index dry-run
application checks passed. No adjustment is needed. |
| 6.3 Equivalent fixes | The path history and current source show the
original cast. The locally compiled assembly object still emits it
immediately after loading the `arr1` address. |

### Phase 7 · Subsystem

| Record: | Finding |
|---|---|
| 7.1 Criticality | **IMPORTANT for BPF validation.** The affected file
is a selftest program. The patch changes no installed kernel execution
path or public interface. |
| 7.2 Activity | The latest 20 local BPF selftest commits include arena
instruction tests, assertion corrections, and test-runner fixes. This
particular source file’s most recent local change is the 2024 commit
that introduced the cast. |

### Phase 8 · Impact and risk

| Record: | Finding |
|---|---|
| 8.1 Population | Developers, CI systems, and stable-tree testers
running the assembly arena hash-table subtest on an arena-capable
kernel. |
| 8.2 Trigger | Running that subtest reaches the affected store during
its normal insertion loop. Loading this program and creating its arena
require BPF-capable credentials or delegated authority. The trigger
requires no race. [Program-load check](/home/sasha/linux-
cve/kernel/bpf/syscall.c:2983) · [Arena-map check](/home/sasha/linux-
cve/kernel/bpf/syscall.c:1523) |
| 8.3 Severity | **MEDIUM for test correctness.** The test can report
success despite skipped stores. The author observed substantial fault-
handling overhead. A production crash, data loss, or security impact
from this candidate was not demonstrated. |
| 8.4 Trade-off | The benefit is restoring the intended memory operation
in a test shipped with this tree. The cost is one executable-line
deletion, with no native LLVM instruction change. That favors
backporting even without assuming a particular runtime or fault count. |

### Phase 9 · Synthesis

| Record: | Finding |
|---|---|
| 9.1 Evidence | **For:** confirmed local address-space error,
incomplete assertions, author-tested correction, clean application, and
direct bytecode confirmation. **Against:** impact is confined to test
runs, and the series’ shared 250 ms deadline is absent here.
**Unresolved:** exact fault count and timing on a running v7.3.6 kernel.
|
| 9.2 Stable rules | **1 PASS** — correctness follows from the compiled
code, with upstream runtime testing reported. **2 PASS** — a shipped
test performs the wrong store. **3 PASS** — silent loss of intended test
coverage is a concrete correctness issue, medium severity. **4 PASS** —
one file, two deleted lines. **5 PASS** — no feature or API addition.
**6 PASS** — clean application to the exact local source. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exceptions | No device ID, hardware quirk, DT, build, or
documentation exception applies. The technical basis is the existing
selftest bug. |
| 9.4 Decision | Backport the candidate as a standalone change to
v7.3.6. |

### Verification

- **Phase 1.** Located the candidate through path-limited history and
  read its full Git message and trailers. The timings and fault count
  above are attributed to the author.
- **Phase 2.** Checked `git show --numstat` and the full hunk. Compiled
  both variants before and after with Clang 22 using checkout headers
  and host BTF. `llvm-objdump` showed `arr1` in `.bss` for forced
  assembly and `.addr_space.1` for native LLVM. Compared native
  `syscall` section bytes, disassembly, and relocations. They matched.
- **Phase 3.** Ran targeted blame, inspected the introducing diff,
  searched file and author history, and checked ancestry.
  `dedf56d775c0b` is outside v6.10, present by v6.11-rc1, and in `HEAD`.
  `ec274bb4665c2` is outside `HEAD`. Read the local timer implementation
  and maintainer entries.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  the saved thread, cover letter, recipients, and replies. Direct web
  fetches failed, and one revision lookup returned HTTP 503. Lore’s
  mailbox search succeeded for the candidate and returned explicit no-
  result responses for both stable queries.
- **Phase 5.** Semcode was unavailable. Searched the checkout for both
  function names, the cast, and sibling uses. Traced the harness, libbpf
  syscall wrapper, kernel dispatch, allocation helpers, verifier, and
  x86 exception handling.
- **Phase 6.** Verified the version with `git describe HEAD` and the
  Makefile. Compared the local and parent blob IDs, searched for
  equivalent fixes, and ran `git apply --check` and `git apply --check
  --index`. Both passed.
- **Phase 7.** Read the local BPF maintainer entries and inspected the
  last 20 path-limited selftest commits.
- **Phase 8.** Checked the map and program capability gates, the loop
  bounds, and the exact userspace assertions. **Unverified locally:**
  runtime fault count, elapsed time, and loop completion on v7.3.6. The
  running host was `7.3.4+deb14-amd64` and the session had no effective
  capabilities.
- **Phase 9.** Compared the verified scope, mainline ancestry, upstream
  testing, and local applicability with the checkout’s stable rules. The
  decision rests on the incorrect store and the compiled correction.

**YES**

 tools/testing/selftests/bpf/progs/arena_htab.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/arena_htab.c b/tools/testing/selftests/bpf/progs/arena_htab.c
index 81eaa94afeb01..80cc14bb1c0f9 100644
--- a/tools/testing/selftests/bpf/progs/arena_htab.c
+++ b/tools/testing/selftests/bpf/progs/arena_htab.c
@@ -34,8 +34,6 @@ int arena_htab_llvm(void *ctx)
 	cast_kern(htab);
 	htab_init(htab);
 
-	cast_kern(arr);
-
 	/* first run. No old elems in the table */
 	for (i = zero; i < 100000 && can_loop; i++) {
 		htab_update_elem(htab, i, i);
-- 
2.53.0

