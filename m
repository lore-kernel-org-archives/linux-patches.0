Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873608;
	b=c7p4MJhW1gBxmOqFMD2ZH001u+YT7UMtQi0vaENXD0id+TU7IM5O2c5bQCCaqITBgr1E
	 XStEzOQqVTjGibBblLNN7irQP+X4gn4hd4hnP8EnxxVhIokzo3dMsLBWv76Y8CtUVVSXt
	 5CWBcYQlIDNEkedZsBE1CtS8YGPE/6biCmmbekJpzJy/AeqkzveZaMMfbXoNarE2jWW51
	 97IFXv2Pszw3AmK4Iv08K8iRSTl5Qjs3rVWRXHpKptmF9QySQaPIJRQuKq22w/H6ieIIE
	 tcP3DrJ3+Cs6v9n0Ujf1yrYSjIVHimHk6vAhcm7an8DuX+tTPCQTpRC4YDn99a77Rrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=81f1AJ9UM+gS7KTTLxCJoP92SaVBbJJgVpqJ6I284V8=;
	b=hYIDLbRFfwiWj6undh+8ESbdN9nCCAI97OxYHKW2GuVF2AN/ODhItOVTuFe/OG7aeLC+
	 XScELlVNae9x75pU131gkMsi24NVmct9bFBz8ptOkROYH7vFI6+JQtEtD92u5LfE/oVvH
	 rGpQwZisvL07i4lg/ZmplmaMe1CQu36Bh9rFFaGva1m+R9viv9W9smLZVRYyHPmCrFze3
	 sILqK2fPibbGdArKjFoFGC26ggH4mKhF7gzvqb0hJr1uHiFDMYSYizBxO6HEZbWjkI9MZ
	 f7H27SfOA5SK4iyvdiB4pDRKayKCUFWKDBMrSLNZbEKXXqMzp2xfYNb/TmkSir82f9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5N1ur5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6136097328;
	Mon, 21 Dec 2026 17:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5N1ur5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEDF51F000DD;
	Mon, 21 Dec 2026 17:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873607;
	bh=81f1AJ9UM+gS7KTTLxCJoP92SaVBbJJgVpqJ6I284V8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j5N1ur5DGhLxBAOuSveR7ZwI/BmSXGCuZc4SUsZpv/7HMWk/mxJoM0WOSEi2FsdF0
	 JtcnRBeGfvly3SW/77ppOYdXf8ImkqcZU3/7QB1xUTs6LMr/3gJv6EaChIxlrgNQY2
	 6zBPvPCqj5s0KRSPqYLD69szMJ1wvoEH0VFWxcxvthIvzVUICIfTTl9wATZdjJpBpE
	 4PkKOWLBuH1j8uBkHPSjzWF4LtUHySt2EpBKYXAimsxmtSDDvGKMMaKDfYISUt5l+K
	 u3qtLDbbPJVQYwwtIhRd9TydnUTrsUGxkyMS5+HKY/kyNBxfVUhMWQTqAFPQ5/TTQg
	 jCm6YSrS2d02A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: probe for sanitizer support in fchmodat2 and openat2
Date: Mon, 21 Dec 2026 11:52:17 -0500
Message-ID: <20261221171316.1184659-222-sashal@kernel.org>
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

[ Upstream commit e00d0eb8e3e7cb0ce97f40225a3642d3f8118d02 ]

The fchmodat2 and openat2 tests are always built with -fsanitize=address
and -fsanitize=undefined. Toolchains without the sanitizer runtimes,
such as clang without the compiler-rt package, cannot link them and the
tests fail to build:

  ld: cannot find /usr/lib/llvm-21/lib/clang/21/lib/x86_64-unknown-linux-gnu/libclang_rt.asan_static.a: No such file or directory

The same happens with USERLDFLAGS=-static, which AddressSanitizer does
not support. KernelCI's clang builds fail this way on every
architecture.

Link an empty program with the sanitizer flags first, and only add them
when that works. With the runtimes available the tests are built as
before.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Link: https://patch.msgid.link/20261103142756.132111-1-sashal@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e00d0eb8e3e7` to the checked-out **v7.3.6** tree. I reproduced
both reported build failures. With either static GCC linking or Clang
missing its sanitizer runtimes, the original Makefiles produced **zero
of five** selftest binaries. The patch produced **all five** in both
configurations. Ordinary GCC and Clang builds retained both sanitizers.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `selftests`, verb `probe`. The patch checks
whether the toolchain can link with sanitizers before enabling them for
`fchmodat2` and `openat2`. |
| 1.2 Tags | `Signed-off-by: Sasha Levin <sashal@kernel.org>` · `Link:`
[original submission](https://patch.msgid.link/20261103142756.132111-1-
sashal@kernel.org) · `Signed-off-by: Christian Brauner (Amutable)
<brauner@kernel.org>`. These are the complete trailers. |
| 1.3 Body | The author reports a missing Clang ASan archive and a
second failure with `USERLDFLAGS=-static`. The symptom is a link error
while building the tests. The message identifies Clang 21 and reports
failures across KernelCI architectures. It gives no affected kernel-
version range. [Commit](https://linux.googlesource.com/linux/kernel/git/
torvalds/linux.git/+/e00d0eb8e3e7cb0ce97f40225a3642d3f8118d02) |
| 1.4 Hidden fix | The build failure is explicit. The subject describes
the remedy, and the body supplies the linker diagnostic. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | Two Makefiles, one hunk each, each **+13/−5**. Total
**+26/−10**. No C functions change. [fchmodat2
Makefile](/home/sasha/linux-
cve/tools/testing/selftests/fchmodat2/Makefile:3) · [openat2
Makefile](/home/sasha/linux-
cve/tools/testing/selftests/filesystems/openat2/Makefile:3) |
| 2.2 Before and after | Both hunks remove the unconditional sanitizer
flags and include `lib.mk` before probing, so the probe sees the
selected `CC` and `USERLDFLAGS`. `fchmodat2` retains its one program.
`openat2` retains its four programs and its `helpers.h` dependency. |
| 2.3 Mechanism | During Makefile evaluation, the compiler links a
trivial `main` with ASan, UBSan and, on the non-LLVM path, `-static-
libasan`. A successful link enables the flag set. A failed link leaves
it out. The probe does not execute the resulting program. |
| 2.4 Quality and risk | The probe tests the operation that failed,
including the link step. I verified two limits on `fchmodat2`. First,
the new flag order overrides an explicit `USERCFLAGS=-fno-sanitize=all`
on a capable GCC build. Second, putting Clang’s runtime-directory
override solely in `CPPFLAGS` makes the probe miss it and the real link
still fail. The first is a behavior change. The second is a
configuration the patch leaves unfixed. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `openat2` required both sanitizers from its
introduction in `b28a10aedcd4d`, first released in v5.6. `fchmodat2` did
so from `4859c257d2959`, first released in v6.6. Both commits are
ancestors of local `HEAD`. Blame identifies later edits to the current
lines, but the original Makefiles establish when the requirement began.
|
| 3.2 Fixes target | There is no `Fixes:` trailer. The two introducing
commits were verified directly. |
| 3.3 Related changes | `c652df8a4a9d7` added static libasan linkage.
`ed3994ac847e0` and `442b15a2d7a3f` later made `-static-libasan`
conditional for Clang compatibility. Both Makefiles continued to require
ASan and UBSan. The subsequent `openat2` directory move and
`O_EMPTYPATH` addition are present locally. |
| 3.4 Author | Sasha Levin also authored the nearby `mount_setattr`
build fix `8fa19db00bf36` and `statmount` format fix `de48f2a93e4f2`.
`MAINTAINERS` lists Shuah Khan for kselftest and Christian Brauner as a
VFS maintainer. |
| 3.5 Dependencies | The patch needs only the compiler selection, user
flags, and link rules already in local `lib.mk`. Neither neighboring fix
is required. The build succeeded with this patch alone. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID. It
found one revision, v1, submitted November 3, 2026. The thread contains
the submission and Brauner’s November 5 reply accepting it into
`vfs.fixes`. It contains no objection, requested revision, or stable
nomination. [Submission](https://patch.msgid.link/20261103142756.132111-
1-sashal@kernel.org) · [Maintainer
reply](https://lore.kernel.org/all/20261105-erlauben-zureden-
fanartikel-4e2f6df8cb89@brauner/) |
| 4.2 Recipients | Shuah Khan, Christian Brauner, Aleksa Sarai, John
Hubbard, Nathan Chancellor, and the kselftest, fsdevel, LLVM, and kernel
lists were included. Brauner replied. The commit carries no formal
`Reviewed-by:` or `Tested-by:` trailer. [Original
recipients](https://lists.openwall.net/linux-kernel/2026/11/03/2517) |
| 4.3 Report and testing | The submission records x86-64 testing with
GCC 16 and Clang 21, including successful fallback builds and matching
test results. The archive search found the patch thread. Independent
KernelCI job logs, the architecture count, and the number of affected
users remain unverified. [Author’s test report](https://www.mail-
archive.com/linux-kselftest%40vger.kernel.org/msg31423.html) |
| 4.4 Series | Standalone patch. `b4 dig -a` found a single patch, and
Brauner identified it as `[1/1]`. |
| 4.5 Stable discussion | The stable archive returned “No results found”
for both the exact subject and a query combining `fchmodat2`, `openat2`,
and `compiler-rt`. |

### Phase 5 — Build-path analysis

| Step | Record: |
|---|---|
| 5.1 Modified functions | None. The affected entry points are the two
suite Makefiles. |
| 5.2 Callers | The selftests Makefile lists both suites in `TARGETS`.
Its `all` recipe invokes each suite’s Makefile. Direct per-suite builds
use the same rules. [Target list](/home/sasha/linux-
cve/tools/testing/selftests/Makefile:34) · [Recursive
build](/home/sasha/linux-cve/tools/testing/selftests/Makefile:227) |
| 5.3 Callees | `lib.mk` selects GCC or Clang, incorporates `USERCFLAGS`
and `USERLDFLAGS`, and invokes `$(LINK.c)` for generated C programs.
[Compiler selection](/home/sasha/linux-
cve/tools/testing/selftests/lib.mk:3) · [Flags and link
recipe](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:205) |
| 5.4 Reachability | A user building either suite reaches the affected
link step. I reproduced it as UID 1000. The failure occurs before any
selftest syscall runs. |
| 5.5 Siblings | A selftest Makefile search found the unconditional
ASan/UBSan pair in these two suites. BPF gates ASan on `ASAN`, and
nolibc probes a UBSan trap-mode compiler option. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. Both local Makefiles contain the unconditional sanitizer
flags. Both failures reproduced here. |
| 6.2 Backport difficulty | **Clean apply.** The local Makefile blobs
exactly match the candidate’s parent in both paths. `git apply --check
--verbose` succeeded. No path or context adjustment is needed. |
| 6.3 Equivalent fix | The local file histories and current recipes show
the earlier Clang flag fix but no equivalent link probe. The pre-patch
build results confirm the bug persists. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for kernel runtime impact. The
changed files build userspace filesystem selftests. Their availability
matters to people and CI systems validating the kernel. |
| 7.2 Activity | The latest 20 local selftest changes show active
maintenance across multiple suites. The narrower histories show four
commits touching the `fchmodat2` Makefile and three touching the current
`openat2` Makefile path. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Toolchain-specific. Affected users build either suite
with unavailable sanitizer runtimes or an incompatible static-link
configuration. |
| 8.2 Trigger | An ordinary unprivileged build suffices. Both
configurations failed on every attempted pre-patch binary in the local
x86-64 check. |
| 8.3 Severity | **MEDIUM.** The failure prevents five validation
programs from building. Its demonstrated impact is lost test coverage. |
| 8.4 Risk versus benefit | **High benefit for affected builders, low
overall backport risk.** Both suites become buildable, and default
sanitizer-capable builds retain instrumentation. The explicit opt-out
regression is the principal downside. |

### Phase 9 — Decision

**9.1 Record:** The strongest evidence for backporting is the local
before-and-after result across five binaries, the exact preimage match,
and the preservation of instrumentation on ordinary builds. The evidence
against is the changed precedence of `USERCFLAGS` and the incomplete
probe for configurations that supply link-relevant options through
`CPPFLAGS`. The decision does not depend on the unverified breadth of
the KernelCI failures.

**9.2 Record:** The local stable rules explicitly include build errors.
[Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Correct and tested for the reported failures | PASS | Both failures
reproduced and cleared locally. Both sanitizer-capable controls retained
instrumentation. The flag-handling limits are recorded in 2.4. |
| 2. Fixes a real user-facing bug | PASS | Both suites failed to link
with the original Makefiles. |
| 3. Important issue | PASS | Reproducible build failure eliminates five
selftest binaries. Build errors qualify under the local rules. |
| 4. Small and contained | PASS | Two Makefiles, +26/−10, 68 diff lines
including context and headers. |
| 5. No new feature or API | PASS | Only build-time selection of
existing compiler flags changes. |
| 6. Applies to this tree | PASS | Exact preimages, successful apply
check, successful local builds. |

**9.3 Record:** Build-fix exception.

**9.4 Record:** The reproducible recovery of both suites justifies the
backport to v7.3.6. The observed flag-precedence issue narrows the claim
that every previously working configuration behaves identically.

### Verification

- **Phase 1.** Located the upstream commit with a path-limited subject
  search and read its complete message and trailers with `git show`.
- **Phase 2.** Inspected both hunks, `--numstat`, the common link
  recipe, and the 68-line diff. Built `fchmodat2` before and after with
  an explicit sanitizer opt-out and with a runtime-directory override in
  `CPPFLAGS`. The verbose commands and binary symbols confirmed both
  limitations.
- **Phase 3.** Used line-limited blame, path-limited logs including the
  former `openat2` path, original Makefile contents, author history, and
  `MAINTAINERS`. `git merge-base --is-ancestor` against adjacent release
  tags and `HEAD` confirmed both introduction versions and local
  ancestry.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, and read both
  messages in the resulting thread. Direct browser and generic HTTP
  archive requests failed. The b4 archive interface retrieved the
  discussion and returned explicit no-match responses for both stable
  queries.
- **Phase 5.** Traced the top-level kselftest target, suite recursion,
  compiler selection, user flags, and final link command directly in the
  Makefiles. Searched sibling Makefiles for sanitizer flags.
- **Phase 6.** Checked `HEAD`, the version Makefile, preimage blob IDs,
  candidate ancestry, and clean patch application. Used temporary
  patched Makefiles with the checkout’s real sources and `lib.mk`. A
  final targeted `git diff` confirmed the reviewed files stayed
  unmodified.
- **Phase 7.** Read the most recent 20 selftest changes and the
  histories of both affected Makefiles.
- **Phase 8.** Built as UID 1000 on x86-64 using GCC 16.2 and Clang
  21.1.8. `nm` checked ASan and UBSan symbols in each binary. `file`
  confirmed all five GCC static outputs were statically linked.

  | Local configuration | Original v7.3.6 | With patch |
  |---|---:|---:|
  | GCC, normal | 5/5 with ASan and UBSan | 5/5 with ASan and UBSan |
  | Clang, normal | 5/5 with ASan and UBSan | 5/5 with ASan and UBSan |
  | GCC, `USERLDFLAGS=-static` | 0/5, incompatible ASan flag | 5/5
  static, without sanitizers |
  | Clang, resource directory containing headers but no runtimes | 0/5,
  missing ASan archives | 5/5 without sanitizers |

- **Phase 9.** Compared the measured results and diff against the
  checked-out stable rules. Local verification covered building and
  linking. Runtime equivalence comes from the author’s test report.
  Independent cross-architecture KernelCI results remain unverified.

**YES**

 tools/testing/selftests/fchmodat2/Makefile     | 18 +++++++++++++-----
 .../selftests/filesystems/openat2/Makefile     | 18 +++++++++++++-----
 2 files changed, 26 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/fchmodat2/Makefile b/tools/testing/selftests/fchmodat2/Makefile
index 4373cea79b794..21f6b0b0cdc8f 100644
--- a/tools/testing/selftests/fchmodat2/Makefile
+++ b/tools/testing/selftests/fchmodat2/Makefile
@@ -1,15 +1,23 @@
 # SPDX-License-Identifier: GPL-2.0-or-later
 
-CFLAGS += -Wall -O2 -g -fsanitize=address -fsanitize=undefined $(KHDR_INCLUDES)
+CFLAGS += -Wall -O2 -g $(KHDR_INCLUDES)
+
+TEST_GEN_PROGS := fchmodat2_test
+
+include ../lib.mk
 
 # gcc requires -static-libasan in order to ensure that Address Sanitizer's
 # library is the first one loaded. However, clang already statically links the
 # Address Sanitizer if -fsanitize is specified. Therefore, simply omit
 # -static-libasan for clang builds.
+SANITIZER_CFLAGS := -fsanitize=address -fsanitize=undefined
 ifeq ($(LLVM),)
-    CFLAGS += -static-libasan
+    SANITIZER_CFLAGS += -static-libasan
 endif
 
-TEST_GEN_PROGS := fchmodat2_test
-
-include ../lib.mk
+# Build without the sanitizers when the toolchain cannot link them.
+ifeq ($(shell echo 'int main(void) { return 0; }' | $(CC) $(CFLAGS) \
+	$(SANITIZER_CFLAGS) $(LDFLAGS) -x c - -o /dev/null >/dev/null 2>&1 && \
+	echo y),y)
+CFLAGS += $(SANITIZER_CFLAGS)
+endif
diff --git a/tools/testing/selftests/filesystems/openat2/Makefile b/tools/testing/selftests/filesystems/openat2/Makefile
index d848aac96bded..2f712dfcbf75c 100644
--- a/tools/testing/selftests/filesystems/openat2/Makefile
+++ b/tools/testing/selftests/filesystems/openat2/Makefile
@@ -1,17 +1,25 @@
 # SPDX-License-Identifier: GPL-2.0-or-later
 
 CFLAGS += $(KHDR_INCLUDES)
-CFLAGS += -Wall -O2 -g -fsanitize=address -fsanitize=undefined $(TOOLS_INCLUDES)
+CFLAGS += -Wall -O2 -g $(TOOLS_INCLUDES)
 TEST_GEN_PROGS := openat2_test resolve_test rename_attack_test emptypath_test
 
+LOCAL_HDRS += helpers.h
+
+include ../../lib.mk
+
 # gcc requires -static-libasan in order to ensure that Address Sanitizer's
 # library is the first one loaded. However, clang already statically links the
 # Address Sanitizer if -fsanitize is specified. Therefore, simply omit
 # -static-libasan for clang builds.
+SANITIZER_CFLAGS := -fsanitize=address -fsanitize=undefined
 ifeq ($(LLVM),)
-    CFLAGS += -static-libasan
+    SANITIZER_CFLAGS += -static-libasan
 endif
 
-LOCAL_HDRS += helpers.h
-
-include ../../lib.mk
+# Build without the sanitizers when the toolchain cannot link them.
+ifeq ($(shell echo 'int main(void) { return 0; }' | $(CC) $(CFLAGS) \
+	$(SANITIZER_CFLAGS) $(LDFLAGS) -x c - -o /dev/null >/dev/null 2>&1 && \
+	echo y),y)
+CFLAGS += $(SANITIZER_CFLAGS)
+endif
-- 
2.53.0

