Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874974;
	b=dASrikyIbTQLYFvNgLYR1JkIat2XSQ4BCuFrgTdlxH57I6HZc/h1EyCGVIvg8a8ORfYU
	 00LMjvlBS7AjKmqLmtOnqSGx1tJva2HULJbC0IjNQYM7EeRqChyCgUxSzJZeejyy2roeH
	 rafdHU2g4wWWXefthVsthxiBmlYgAx3J6kgWtWsWaS7CdmV4oP+1NoQRXaDJv8ndG50MF
	 ZEX9trZgBSYxsBfp6uA37QYy+oDOI/ocX2X3CHUhIvXJ/2e4OtjGNWCqxnlpMoQpsO4zh
	 Xi/+k93m+L210ufptfL9v/Iude6CRMpvguZt/thMHqCDzlbDM9tGQIf8Zm+0J8bk+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=s6ovKwqXj5HXHk0dtIq90z8UMR713euQfEQ3BN/ewd0=;
	b=JoDVTkxMtzEaxpKmVySVACFHeZzbYpe+U4SZUZzvOxj0HU13oeh/T4vjHoGJboyK3P3V
	 4nfEzDts3iikGuU+OLGzXIpzYnJjioP86eEE+exiWCgTR1Qjm1SWKgamKhkcJGN5bkHyc
	 DlVhtrEhTW9DknVUpvwZ+zs32uKf51MHIsrlHWimMOCVZlcRLgqPaoj/cf+5nN06A52fD
	 jm7UzQ65AA5F31Ycwo3CW5iQrY8wz6/UVh8qpI49jheeLtZLEbmS3d1mdb5e6+VJC1q2+
	 at7qNnjQWARnuuInZeZ2C2Gg8WA6AcEtMFnX2Rtd3isNvoqoSCJx4wGAoYP5Sf2nnWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdMQ1u2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CB960C55EF;
	Mon, 21 Dec 2026 17:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdMQ1u2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576951F000DC;
	Mon, 21 Dec 2026 17:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874973;
	bh=s6ovKwqXj5HXHk0dtIq90z8UMR713euQfEQ3BN/ewd0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gdMQ1u2U7hIZ3HQvBCN7+nSJkJgB72p8jeM7fh+B5rNtktkQB3rESqyuDTc5F8Zwg
	 3/qvRsknD97PlyyQfiQcIzyl1Jw9q5vSwq8JLJ7w4MMSjYMbPEKTfzIwUBl+8n9S6r
	 YxQZ8xibQxad2H4ckKF4WZ7F+UFMmgDQiSb3BrOWxsKbc4jKmG3QZZo6fuj+1UKVil
	 yCS8AA5XWO5Fyg5DtQWMEojAWjzljS4q1JHtrZg2yygK7HzcUsvCXouDCa8zzKwjJW
	 jR04bQ4tFZQNOPT39gXneqrKexAyBX0GEU3a4/VMNe/paU2mXQEPSpgen2Nst9VKcC
	 Yr077CGFIJdxw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	tglx@linutronix.de,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] um: make stub compilation more robust
Date: Mon, 21 Dec 2026 12:04:44 -0500
Message-ID: <20261221171316.1184659-969-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit d5f40f0b4bd185bf477c4a579774d2eafd302da7 ]

With clang, stub compilation could result in getting stack
frames where none are allowed, or ways of making it be not
relocatable. Set -ftrivial-auto-var-init=uninitialized for
more code, and -fomit-frame-pointer as well to avoid these
issues.

Link: https://patch.msgid.link/20260923173523.9cb03214335b.Ie1487657bc0f464f4911e95f532ab010b32864b8@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d5f40f0b4bd1` to the checked-out v7.3.6 tree.** I built the
x86-64 UML stubs with Clang 22.1.8 and frame pointers enabled. Before
the patch, `stub_signal_restorer()` pushed `%rbp` before issuing
`rt_sigreturn`, moving the stack pointer eight bytes away from where the
host expects it. With the candidate applied alone, the restorer issued
the syscall with `%rsp` unchanged. Both builds linked successfully, so a
build-only check would have missed this defect. [UML
restorer](/home/sasha/linux-cve/arch/um/kernel/skas/stub.c:176) ·
[x86-64 signal-frame lookup](/home/sasha/linux-
cve/arch/x86/kernel/signal_64.c:246)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `um`. Action “make … more robust.” The
  stated intent is to preserve the stack and relocation requirements of
  UML stub code compiled with Clang.
- **1.2 Record:** The two trailers are `Signed-off-by: Johannes Berg
  <johannes.berg@intel.com>` and the `Link:` to the original submission.
  There are no reporter, tester, reviewer, acknowledgement, `Fixes:`, or
  stable trailers. [Original submission](https://patch.msgid.link/202609
  23173523.9cb03214335b.Ie1487657bc0f464f4911e95f532ab010b32864b8@change
  id)
- **1.3 Record:** The author describes two compiler outputs that the
  stubs cannot tolerate: an extra stack frame and code that cannot
  execute after relocation. The commit identifies no affected kernel
  release, crash trace, or specific linker diagnostic. The cover letter
  identifies Clang 23 as the compiler the author was using. [Series
  cover letter](https://lore.kernel.org/linux-
  um/20260923153523.987904-5-johannes@sipsolutions.net/)
- **1.4 Record:** The subject understates a correctness fix. The local
  restorer explicitly requires an untouched stack, and the unpatched
  object violates that requirement in the tested configuration.

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `arch/um/kernel/skas/Makefile` changes by +8/−2 and
`arch/x86/um/Makefile` by +3/−0. Total +11/−2 across two UML build
files. No function body changes. |
| 2.2 | The SKAS hunk adds `-fomit-frame-pointer` to `stub.o` and
`stub_exe.o`. It extends the existing `-ftrivial-auto-var-
init=uninitialized` override from `stub_exe.o` to `stub.o`. The x86 hunk
adds only the initialization override to `stub_segv.o`. |
| 2.3 | A compiler-generated push changes the address from which the
host reads the saved signal context. Separately, automatic stack
initialization can introduce an external helper reference that code
mapped as a standalone stub page cannot rely on. The local build
confirmed the stack defect. It emitted no external `memset` reference in
either build. |
| 2.4 | The per-object flags follow the inherited flags in the actual
compile commands. The scope is narrow. The trade-off is reduced frame-
pointer information in two objects and reduced automatic stack
initialization in two additional objects. |

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `dac494bf54f76` as the commit that
  introduced `stub_signal_restorer()` and its untouched-stack
  requirement. It is absent from v6.15, present in v6.16-rc1, and an
  ancestor of this checkout. The existing initialization override comes
  from `1e3071d629b2`.
- **3.2 Record:** The candidate has no `Fixes:` target to follow. I
  checked the restorer’s introducing commit directly.
- **3.3 Record:** The Makefile history includes `32e8eaf263d9`
  introducing the stub executable, `1e3071d629b2` addressing a
  documented Clang `memset` link failure in that executable, and
  `d3b08e5f3f282` fixing its GCOV build. The earlier `memset` diagnostic
  concerns `stub_exe.o`, which already has the override here.
- **3.4 Record:** `MAINTAINERS` lists Johannes Berg as a UML maintainer.
  Path-limited author history shows other UML work, including the
  neighboring linker-script fix `779c65ede6800`. [UML
  maintainers](/home/sasha/linux-cve/MAINTAINERS)
- **3.5 Record:** The candidate parent has unrelated MMU/NOMMU
  differences near the top of the SKAS Makefile. The three stub C
  sources and the common per-object build rules match the candidate
  parent. Applying and building this patch alone verified that neither
  neighboring patch is required for these objects.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID to `[PATCH 2/3]`.
  Its revision search returned v1. The downloaded thread contained the
  cover letter and three patches, with no review replies, objections, or
  stable nominations. [Patch thread](https://lore.kernel.org/all/2026092
  3173523.9cb03214335b.Ie1487657bc0f464f4911e95f532ab010b32864b8@changei
  d/)
- **4.2 Record:** `b4 dig -w` identified the UML mailing list and
  Johannes Berg’s two addresses. The thread establishes maintainer
  authorship and submission to the subsystem list. Independent review
  and testing were unverified.
- **4.3 Record:** The commit link leads to the patch. The cover letter
  describes the author’s Clang 23 experience. A dated archive search for
  `stub_signal_restorer` and Clang returned the patch itself. The number
  of affected installations is unknown.
- **4.4 Record:** Patch 1 places `.lbss`, `.ldata`, and `.lrodata` in
  the appropriate linker sections. Patch 3 changes how UML probes `--no-
  warn-rwx-segments`. Neither supplies a flag, symbol, or build rule
  used by patch 2. [Series cover letter and
  patches](https://lore.kernel.org/linux-
  um/20260923153523.987904-5-johannes@sipsolutions.net/)
- **4.5 Record:** Searches of the stable archive by subject terms and by
  restorer name plus Clang returned no match between submission and
  November 28, 2026. I found no stable-specific technical objection.

### Phase 5 — Code semantics

- **5.1 Record:** No C function is edited. The critical function whose
  generated code changes is `stub_signal_restorer()`. The affected
  objects also contain the stub startup and signal-handling code.
- **5.2 Record:** `userspace_tramp()` supplies the relocated addresses
  of `stub_signal_interrupt()` and `stub_signal_restorer()` in seccomp
  mode. In ptrace mode it supplies `stub_segv_handler()` and a zero
  restorer address. `init_syscall_regs()` separately sets the
  instruction pointer for `stub_syscall_handler()`. [Process
  setup](/home/sasha/linux-cve/arch/um/os-Linux/skas/process.c:294) ·
  [Syscall stub setup](/home/sasha/linux-cve/arch/um/os-
  Linux/skas/mem.c:69)
- **5.3 Record:** `_start()` enters `real_init()`, which maps the stub
  code page and installs the handlers with `rt_sigaction`. The seccomp
  signal handler returns through the restorer, which issues
  `stub_syscall0(__NR_rt_sigreturn)`. On x86-64 the host locates the
  frame from `regs->sp - sizeof(long)`. [Stub
  initialization](/home/sasha/linux-
  cve/arch/um/kernel/skas/stub_exe.c:55) · [Restorer](/home/sasha/linux-
  cve/arch/um/kernel/skas/stub.c:170) · [Host
  implementation](/home/sasha/linux-cve/arch/x86/kernel/signal_64.c:255)
- **5.4 Record:** The address-space setup path is `mm_init()` →
  `init_new_context()` → `start_userspace()` → `userspace_tramp()`. Once
  seccomp mode is active, ordinary guest application syscalls are
  redirected through a signal. An unprivileged guest process can
  therefore exercise the affected return path. [UML address-space
  creation](/home/sasha/linux-cve/arch/um/kernel/skas/mmu.c:43) ·
  [Seccomp mode description](/home/sasha/linux-cve/arch/um/os-
  Linux/start_up.c:443)
- **5.5 Record:** The existing `stub_exe.o` initialization override is
  the local precedent. The x86 fault handler and the generic stub
  handlers occupy `.__syscall_stub`, which the UML linker scripts
  collect for mapping. [x86 fault stub](/home/sasha/linux-
  cve/arch/x86/um/stub_segv.c:11) · [Linker section](/home/sasha/linux-
  cve/arch/um/kernel/dyn.lds.S:88)

### Phase 6 — Local applicability

- **6.1 Record:** HEAD is `1a0388846138`, tagged **v7.3.6**. The top-
  level Makefile agrees. The local restorer and original per-object
  flags are present, and the baseline disassembly demonstrates the
  defect in this tree.
- **6.2 Record:** `git apply --check --verbose` passed for both
  Makefiles. The SKAS hunk applied with a four-line offset. No edits
  were needed. The patched build compiled all three affected objects and
  linked and embedded the static stub executable.
- **6.3 Record:** The earlier fix covers `stub_exe.o` automatic
  initialization. The checked-out rules still allow the unwanted frame
  in `stub.o`, as confirmed by its compiler command and disassembly.
  [Local SKAS rules](/home/sasha/linux-
  cve/arch/um/kernel/skas/Makefile:40) · [Local x86
  rules](/home/sasha/linux-cve/arch/x86/um/Makefile:47)

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** by kernel-wide scope. The affected code
  implements x86 User-Mode Linux. Within a UML instance using seccomp,
  the restorer is part of ordinary guest execution.
- **7.2 Record:** The last 20 path-limited commits show ongoing UML
  maintenance, including host compatibility and scheduling fixes. The
  relevant restorer predates this stable release.

### Phase 8 — Impact and risk

- **8.1 Record:** The demonstrated impact is specific to x86-64 UML
  built with Clang and frame pointers enabled, running with seccomp
  process handling.
- **8.2 Record:** Seccomp mode is opt-in in this checkout. Once selected
  and operational, an ordinary guest syscall can reach signal return.
  The stack displacement is present in the compiled instructions and
  requires no timing race. [Mode selection](/home/sasha/linux-
  cve/arch/um/os-Linux/start_up.c:424)
- **8.3 Record:** **HIGH** for the affected configuration. The host
  reads the saved context from the wrong address. Its bad-frame path
  forces `SIGSEGV`. The incorrect address is verified from the object
  and host source. The exact guest-visible termination or boot symptom
  was not runtime-tested. [Host bad-frame handling](/home/sasha/linux-
  cve/arch/x86/kernel/signal.c:368)
- **8.4 Record:** **High benefit for affected UML users, low backport
  risk.** The patch corrects a verified calling-convention violation on
  an ordinary execution path. Its scope is three objects, and the same
  configuration successfully built the embedded executable before and
  after the change.

### Phase 9 — Synthesis

- **9.1 Record:** The strongest evidence for backporting is the before-
  and-after machine code, the host’s stack-based frame lookup, and the
  successful standalone application and build. The factors weighing
  against are the opt-in runtime mode and the localized loss of compiler
  hardening and unwind information. Open questions are the exact runtime
  symptom, Clang 23 and 32-bit behavior, and which compiler
  configuration emits an external initialization helper in the newly
  covered objects.
- **9.2 Record:** The six requested stable criteria give the following
  results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | **PASS** | Targeted Clang build and
  disassembly show the restorer preserves `%rsp` after the fix. |
  | Fixes a real user-affecting bug | **PASS** | The original object
  supplies the wrong stack address on a reachable guest signal-return
  path. |
  | Important issue | **PASS** | Restoring guest execution depends on
  reading the correct signal frame. |
  | Small and contained | **PASS** | +11/−2 in two UML Makefiles. |
  | No new features or APIs | **PASS** | Only per-object compiler
  options and comments change. |
  | Applies to the local tree | **PASS** | Clean application and
  successful targeted build on v7.3.6. |

- **9.3 Record:** This qualifies as a compiler/build correctness fix.
  Its demonstrated consequence is incorrect executable code even when
  linking succeeds.
- **9.4 Record:** Backport the candidate alone to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by a path-limited subject search. `git show`
verified the subject, author, body and complete trailer list. |
| 2 | `git show --numstat --patch`, both local Makefiles, the top-level
compiler flags and `arch/um/scripts/Makefile.rules` verified the counts,
affected objects and flag ordering. The generated `.cmd` files confirmed
the effective options. |
| 3 | Ranged `git blame`, path-limited file and author histories, commit
inspection, `MAINTAINERS`, and `git merge-base --is-ancestor`
established provenance, release bounds and local prerequisites. A
parent-to-HEAD comparison verified source parity for all three stub C
files and the common rules. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read all four messages.
Direct web access failed for some archive URLs. Initial `lei` queries
also hit `/tmp` inode exhaustion or returned overly broad results. The
corrected, dated `lei` searches completed and returned the original
patch on the combined archive and zero matches on stable. |
| 5 | Semcode was unavailable. `git grep` and source inspection traced
address-space creation, handler registration, stub placement, handler
return and the host’s frame lookup. |
| 6 | The exact tag and Makefile verified v7.3.6. `git apply --check
--verbose` passed. An isolated Kbuild used `ARCH=um`, Clang 22.1.8,
`CONFIG_FRAME_POINTER=y`, and `CONFIG_INIT_STACK_ALL_ZERO=y`. Initial
scratch setup encountered an unmatched export path, a missing scheduler
header, and exhausted `/tmp` inodes. After correcting the scratch setup,
both builds completed. |
| 7 | The `MAINTAINERS` entry and the last 20 commits under `arch/um`
and `arch/x86/um` verified subsystem ownership and activity. |
| 8 | `llvm-objdump` showed `pushq %rbp` before the baseline syscall and
no stack adjustment before the patched syscall. `llvm-nm` and `llvm-
readelf` found no undefined helper or syscall-stub text relocation in
this comparison. Both builds emitted the same unused `-mno-3dnow`
warning. |
| 9 | Compared the results with the checkout’s stable rules. Removed the
temporary build and verified that the checkout’s UML files were
unchanged. **Unverified:** full UML boot, Clang 23, 32-bit execution,
and a newly introduced `memset` failure. The verdict rests on the
verified x86-64 restorer defect. |

**YES**

 arch/um/kernel/skas/Makefile | 10 ++++++++--
 arch/x86/um/Makefile         |  3 +++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/um/kernel/skas/Makefile b/arch/um/kernel/skas/Makefile
index 3384be42691f8..0df1e49300f66 100644
--- a/arch/um/kernel/skas/Makefile
+++ b/arch/um/kernel/skas/Makefile
@@ -40,8 +40,14 @@ targets += stub_exe.dbg stub_exe $(stub_exe_objs-y)
 CFLAGS_stub.o := $(CFLAGS_NO_HARDENING)
 CFLAGS_stub_exe.o := $(CFLAGS_NO_HARDENING)
 
-# Clang will call memset() from __builtin_alloca() when stack variable
-# initialization is enabled, which is used in stub_exe.c.
+# stub_signal_restorer() must not touch stack pointer, clang doesn't
+# always omit the frame pointer automatically
+CFLAGS_stub.o += -fomit-frame-pointer
+CFLAGS_stub_exe.o += -fomit-frame-pointer
+
+# Clang's stack var initialisation can use memset() or similar and that
+# cannot be done for this code since we embed/move the stub
+CFLAGS_stub.o += $(call cc-option, -ftrivial-auto-var-init=uninitialized)
 CFLAGS_stub_exe.o += $(call cc-option, -ftrivial-auto-var-init=uninitialized)
 
 UNPROFILE_OBJS := stub.o stub_exe.o
diff --git a/arch/x86/um/Makefile b/arch/x86/um/Makefile
index f9ea75bf43aca..100b68f601f92 100644
--- a/arch/x86/um/Makefile
+++ b/arch/x86/um/Makefile
@@ -47,4 +47,7 @@ include/generated/user_constants.h: $(obj)/user-offsets.s FORCE
 UNPROFILE_OBJS := stub_segv.o
 CFLAGS_stub_segv.o := $(CFLAGS_NO_HARDENING)
 
+# see arch/um/kernel/skas/Makefile - this goes into the stub
+CFLAGS_stub_segv.o += $(call cc-option, -ftrivial-auto-var-init=uninitialized)
+
 include $(srctree)/arch/um/scripts/Makefile.rules
-- 
2.53.0

