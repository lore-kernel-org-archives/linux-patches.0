Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874918;
	b=zrtlAQb63ZkGZ0E3847yaEbOoJMC1wyWqk7b0b0tj9lKa49P0YZ2hc7zqc2NshKE4Ew2
	 ABM4It1Iq4JRIBrpjZmw7v48mXB1BX+B1/6r3EPrNZr/g2veF5Vip0/cJDuXwVlJZUUw2
	 KUBegZ6GfG+15RM4ye330zgmP3fsLQ64NE/UV3BHAXByHGIuTMT3Ok5UsdtlCjAbEG7qc
	 a/BbSGn/JOpP5ThcXjobZVvq7LwUe8tpkOP0ws/vRKSToXZ79SsmTAwxSohbF1t4eVwUa
	 53priUXvJtdLWZcG6qeuzuKZz/W0yOa3fNAJMbMmrvHz2AMtbIOmTTZOI2kL2o0voaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ovCfvCgelCq3HC1qTGcky+ZkmC8Q85iOGtlnxi21FtE=;
	b=aztC1aT8CNjvu+988lxrAGLgTEQjv0QzoT01j9MGHma3VuocNczTDoz0z8bdmJD+r7wj
	 3pBx9gZmxRobV+0hJ8RQyX0RSHalO/ZonPTZhnub748C1cQUhpb58JcVcJlSlYFhCtOgC
	 NR/7pQUqk3sIRs8RuvV5FdjvrY4Z7eszDAiW+tqq33JMs/wwVkMFNud/dalq8cf8yS4H9
	 MNOilsIfMhbz81i/oOUjuTt9QeBo9QnSezsvhHJEir93zV8eUg37AMwWKv1cHAH4OcofQ
	 3txUhdLqezM5cbETJOnxsfgIAOj0OdcO6MbhzQv6s5aIB1sBY0UXhFoSBPhF1yqwWLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuEFoDYH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2BF6161B81;
	Mon, 21 Dec 2026 17:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuEFoDYH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3D961F000DD;
	Mon, 21 Dec 2026 17:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874918;
	bh=ovCfvCgelCq3HC1qTGcky+ZkmC8Q85iOGtlnxi21FtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fuEFoDYHQBWPRuXuEUm25PTtkqXeJ0HwC0UrTDGamupscX5trnkvxIvNhaW+reWOi
	 CglE4zV8S+9g8yXVlh0U65TH5ANPhZg9n0NJu1cFn9YXnEXI573ymO+ryis6JMKZxz
	 hbB3BfRnWL2fwu6t6i4msqjnyy1A+KHYlRh/zF4gJBP9Vnr5rSguw3scadwDKuHvBU
	 jh0/m/1uEJ9wSLxjBQAXz7NIZuH4Ameaw/2ahLzvYInfOqAPIYKBOpNzdtgDxu1dj7
	 40CxKZsw6HoTeFi60/YjaYm7xXCcbNVQwOaqt90EQHdNkJlCWbXQxb9+mmZI1oWHcw
	 862bssmXVNP2A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/bpf: Resolve bpftool through bpftool_helpers in core_reloc
Date: Mon, 21 Dec 2026 12:04:12 -0500
Message-ID: <20261221171316.1184659-937-sashal@kernel.org>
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

From: Kumar Kartikeya Dwivedi <memxor@gmail.com>

[ Upstream commit ce36e38beb6863664994f5676122359c8d323203 ]

run_btfgen() shells out to a hardcoded "./bpftool". That path only
exists in the build tree, where DEFINE_TEST_RUNNER_RULES symlinks
bpftool next to each runner binary. After "make install" it is not
there: commit 0b236ac75d04 ("selftests/bpf: Fix make install target")
dropped bpftool from TEST_GEN_PROGS_EXTENDED, which used to flatten it
into $(INSTALL_PATH), and installs it under $(INSTALL_PATH)/tools/sbin/
instead, matching detect_bpftool_path().

Running test_progs from the install tree therefore fails all 64
core_reloc_btfgen subtests:

  run_core_reloc_tests:FAIL:run_btfgen unexpected error: 32512 (errno 95)
  sh: line 1: ./bpftool: No such file or directory

32512 is 127 << 8, i.e. the shell could not find the binary.

Use run_bpftool_command() from bpftool_helpers.h, which locates bpftool
via $BPFTOOL, ./tools/sbin/bpftool or ../tools/sbin/bpftool, the last of
which also covers the test_progs flavors. bpftool_helpers.c is already
in TRUNNER_EXTRA_SOURCES, so no build change is needed.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Acked-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/bpf/20260824195746.3070450-1-memxor@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree. It is Linux
7.3.6 (`v7.3.6`), and the bug it fixes is already present here.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [selftests/bpf] [Resolve] `run_btfgen()` stops
calling a hardcoded `./bpftool` and uses `run_bpftool_command()` so
`core_reloc` finds bpftool after `make install`.

**Step 1.2.** Record: No `Fixes:` tag. No `Reported-by:`. No `Tested-
by:`. `Acked-by: Jiri Olsa <jolsa@kernel.org>`. `Link:
https://lore.kernel.org/bpf/20260824195746.3070450-1-memxor@gmail.com`.
`Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>`. No `Cc:
stable`. The author is a BPF maintainer; the ack is from a BPF reviewer.
No syzbot report.

**Step 1.3.** Record: `run_btfgen()` runs `./bpftool`. That symlink
exists only in the build tree (`DEFINE_TEST_RUNNER_RULES`). Commit
`0b236ac75d04` ("selftests/bpf: Fix make install target") removed
bpftool from `TEST_GEN_PROGS_EXTENDED` and installs it at
`$(INSTALL_PATH)/tools/sbin/bpftool`. Running `test_progs` from the
install tree then fails every `core_reloc_btfgen` subtest with
`unexpected error: 32512` and `./bpftool: No such file or directory`.
32512 is `127 << 8` (shell command-not-found). The fix calls
`run_bpftool_command()`, which searches `$BPFTOOL`,
`./tools/sbin/bpftool`, and `../tools/sbin/bpftool`. `bpftool_helpers.c`
is already in `TRUNNER_EXTRA_SOURCES`.

**Step 1.4.** Record: Not a hidden bug fix. The subject and body
describe a concrete test failure and the path that causes it.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file,
`tools/testing/selftests/bpf/prog_tests/core_reloc.c`. About +5/−5 in
the submitted patch (one include, `run_btfgen()` rewritten). Functions
touched: `run_btfgen()` only. Scope: single-file, surgical, userspace
selftest.

**Step 2.2.** Record:
- Include hunk: add `#include "bpftool_helpers.h"`.
- `run_btfgen()` before: `snprintf` of `"./bpftool gen min_core_btf %s
  %s %s"` into a 4096-byte buffer, then `system()`.
- After: same arguments without the `./bpftool` prefix, then
  `run_bpftool_command(args)`.
- Path affected: `test_core_reloc_btfgen()` →
  `run_core_reloc_tests(true)` → `run_btfgen()`, for every case that has
  a BTF source and is not marked `run_btfgen_fails`. In-tree
  `./test_progs` is unaffected in outcome; the install-tree path starts
  working.

**Step 2.3.** Record: Logic/correctness fix in test infrastructure. The
binary lookup was wrong after the install layout change. Not a kernel
memory-safety, locking, or refcount bug. `run_bpftool_command()` already
implements the layout `0b236ac75d04` installed (`tools/sbin/bpftool`),
including the flavor subdirectory via `../tools/sbin/bpftool` after
`cd_flavor_subdir()`.

**Step 2.4.** Record: Obviously correct and minimal. `ASSERT_OK` only
requires a zero status; both `system()` and `pclose()` return 0 on
success. Failure still fails the assertion. Stdout/stderr are discarded
by the helper; this test does not parse them. No new API, no kernel
code, no lock. Regression risk to the running kernel is none. Risk to
the in-tree build workflow is low: native builds install bpftool at
`$(OUTPUT)/tools/sbin/bpftool` (`DEFAULT_BPFTOOL`), which
`detect_bpftool_path()` checks before giving up.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` of `run_btfgen()`: the function is
from `704c91e59fe04` (Mauricio Vásquez, 2022-02-15, "selftests/bpf: Test
bpftool gen min_core_btf"); the `./bpftool` string is from
`b03e19465b972` (Andrii Nakryiko, 2022-02-19, "selftests/bpf: Fix btfgen
tests"). The install-tree breakage is newer.

**Step 3.2.** Record: No `Fixes:` tag. The body names `0b236ac75d04`.
That commit is an ancestor of `HEAD` and of `v7.3` (committed
2026-07-21, before v7.3 on 2026-10-18). It is the change that moved the
installed bpftool off `./bpftool` and onto `tools/sbin/`. The helper it
matches, `detect_bpftool_path()`, came from `f21fae577446` (2026-01-26),
also in this tree.

**Step 3.3.** Record: Recent `core_reloc.c` history is new CO-RE cases
and compile fixes, not another bpftool-path fix. `bpftool_helpers.c` in
this tree already has path detection, `$BPFTOOL`, `strscpy`, larger
buffers (`7e2f40ef0a75f`), and NUL-terminated output (`7f738b9380334`).
Standalone; not "patch X/Y".

**Step 3.4.** Record: Kumar Kartikeya Dwivedi is a regular BPF author
and the committer of the install-target fix. Recent commits under
`tools/testing/selftests/bpf` are BPF selftests, not one-off drive-by
edits.

**Step 3.5.** Record: Depends on `run_bpftool_command()` and on bpftool
being installed at `tools/sbin/`. Both are in this tree
(`bpftool_helpers.c`, `Makefile` `INSTALL_RULE` and
`TRUNNER_EXTRA_SOURCES`). No later helper change is required. Can apply
on its own.

## Phase 4: Mailing list

**Step 4.1.** Record: Lore web UI returned 403 (Anubis). `b4 mbox`
retrieved the thread: one patch, sent 2026-08-24 to
`bpf@vger.kernel.org` as `[PATCH bpf-next]`, and one reply. Jiri Olsa
acked it the next day. No v2. The committed diff matches that
submission. No NAK, no stable nomination in the thread.

**Step 4.2.** Record: To `bpf@vger.kernel.org`. Cc: Alexei Starovoitov,
Andrii Nakryiko, Daniel Borkmann, Eduard Zingerman, Emil Tsalapatis,
Ihor Solodrai, `kkd@meta.com`, `kernel-team@meta.com`. Ack from Jiri
Olsa.

**Step 4.3.** Record: No separate bug tracker or syzbot report. The
failure is reproduced in the patch: `run_btfgen unexpected error: 32512`
and `sh: ./bpftool: No such file or directory`.

**Step 4.4.** Record: Single patch, not a series. No companion patch is
required.

**Step 4.5.** Record: The thread does not mention stable. A web search
of `lore.kernel.org/stable` was blocked by the same bot check, so a
separate stable-list discussion was not retrieved. Nothing in the
retrieved thread says the patch was rejected for stable.

## Phase 5: Code semantics

**Step 5.1.** Record: `run_btfgen()` modified. It calls
`run_bpftool_command()` (already defined).

**Step 5.2.** Record: `run_btfgen()` is static. Its only caller is
`run_core_reloc_tests()` when `use_btfgen` is true. That is
`test_core_reloc_btfgen()`, which `prog_tests/tests.h` generation picks
up with `sed` on `void test_*` (`Makefile` around the `TEST-HDR` rule)
and `test_progs.c` runs through `DEFINE_TEST`. Userspace test harness
only. Not interrupt, syscall, or kernel context.

**Step 5.3.** Record: After the change, `snprintf` plus
`run_bpftool_command()` → `detect_bpftool_path()` → `popen()` of
`bpftool gen min_core_btf`. `gen min_core_btf` is implemented in
`tools/bpf/bpftool/gen.c` (`do_min_core_btf`) and is part of the bpftool
that `install-bin` places in `tools/sbin`.

**Step 5.4.** Record: Reachable by running installed `test_progs` (or
`test_progs-<flavor>`, which `cd_flavor_subdir()` chdirs into `no_alu32`
/ `cpuv4` / `bpf_gcc`). Unprivileged in the sense that it is a userspace
test binary; it does not run inside the kernel. Default in-tree runs
keep working because `./tools/sbin/bpftool` exists under
`$(OUTPUT)/tools`.

**Step 5.5.** Record: `./bpftool` remains only in `core_reloc.c`. Other
bpftool tests already use `run_bpftool_command()`. This is the leftover
caller.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). The buggy `system("./bpftool ...")` is
still in `run_btfgen()` at lines 986–998. The install layout from
`0b236ac75d04` is in `v7.3` and in `HEAD`. The bug was introduced in
this series by that July 2026 commit, not after the branch point.

**Step 6.2.** Record: Clean apply. The include block and `run_btfgen()`
body match the patch context. `bpftool_helpers.h` declares
`run_bpftool_command()`. No conflict expected.

**Step 6.3.** Record: `git log --grep=core_reloc --
prog_tests/core_reloc.c` shows older CO-RE fixes (`b03e19465b972`,
`b75dacaac4650`) and no later replacement for this path lookup. The
candidate itself is not in `HEAD`.

## Phase 7: Subsystem

**Step 7.1.** Record: BPF kselftests (`tools/testing/selftests/bpf`).
Criticality for production kernels: peripheral. Criticality for
validating BPF CO-RE on this stable tree: important, because
`core_reloc_btfgen` is the installed-tree check that `bpftool gen
min_core_btf` still works.

**Step 7.2.** Record: Active. `v7.3..HEAD` already contains many
`selftests/bpf` updates, including fixes to `bpftool_helpers.c` itself.

## Phase 8: Impact and risk

**Step 8.1.** Record: Not universal kernel users. Affected: anyone who
installs BPF selftests and runs `test_progs` from the install directory.
In-tree runs from the build directory still find the `./bpftool` symlink
and pass.

**Step 8.2.** Record: Trigger is deterministic, not a race: `make
install` then `test_progs` / `test_core_reloc_btfgen`. Every non-skipped
btfgen subtest hits `run_btfgen()` and fails before the CO-RE program
runs. The patch states that is all 64 subtests; that count was not re-
expanded from the case macros here. A normal user of the kernel does not
trigger it. A kselftest install run does, every time.

**Step 8.3.** Record: Failure mode is a false test failure (`ENOENT` on
`./bpftool`), not an oops, hang, corruption, or privilege bug. Severity
for the running kernel: none. Severity for stable validation of BPF CO-
RE: high, because the whole btfgen group reports failure and never
checks relocation.

**Step 8.4.** Record: Benefit is restoring an existing test group broken
by a commit already in 7.3.y. Risk is very low: five-line userspace
change, helper already linked, same success code (`0`) that `ASSERT_OK`
checks. Benefit outweighs risk for this tree.

## Phase 9: Synthesis

**Step 9.1.** For: real, deterministic failure; reproducing error in the
changelog; bug introduced by `0b236ac75d04`, which is in v7.3; helper
and install path already here; patch matches the file; ack from Jiri
Olsa; BPF maintainers were on the submission; no kernel behavior change.

Against: no production crash, leak, or security bug; in-tree
`./test_progs` still works; no `Cc: stable` in the thread (expected, and
not treated as a reason to reject).

Unresolved: the literal "64" was not recounted by expanding every case
macro. The stable mailing list search did not get past the lore bot
check. Neither changes the verdict: the failing call is unconditional
for non-skipped btfgen cases, and the patch thread itself has no
objection.

**Step 9.2.**
1. Obviously correct and tested? PASS. The lookup helper is the one the
   install rule already uses, and the ack is on this exact diff. Success
   still returns 0.
2. Fixes a real bug that affects users? PASS for kselftest users of this
   tree. The installed `test_progs` cannot run this group.
3. Important issue? PASS as an "oh, that's not good" test regression of
   a fix already shipped in v7.3, not as a kernel oops. The stable rules
   in this tree allow a real bug that bothers people, not only crashes.
4. Small and contained? PASS. One function, well under 100 lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Context matches; prerequisites are
   present.

**Step 9.3.** Record: Not a device ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4.** Backport it. v7.3 changed where `make install` puts
bpftool and left `core_reloc` looking at the old `./bpftool` path, so
the installed CO-RE btfgen tests fail before they test anything. The
replacement helper is already built into `test_progs` on this tree, and
the patch does not touch the kernel.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message; only
  Acked-by, Link, and the author's Signed-off-by.
- [Phase 1] Body describes exit status 32512 and `./bpftool: No such
  file or directory` after `0b236ac75d04`.
- [Phase 2] Read `run_btfgen()` at `core_reloc.c:986-998`: still
  `system("./bpftool gen min_core_btf ...")`.
- [Phase 2] Read `bpftool_helpers.c`: search order is `$BPFTOOL`,
  `./tools/sbin/bpftool`, `../tools/sbin/bpftool`;
  `run_bpftool_command()` returns `pclose()` status.
- [Phase 2] `ASSERT_OK` in `test_progs.h` requires the result `== 0`.
- [Phase 3] `git blame -L 986,998`: `704c91e59fe04` and `b03e19465b972`.
- [Phase 3] `git merge-base --is-ancestor 0b236ac75d04 HEAD` and `v7.3`:
  both ancestors. Commit date 2026-07-21. `f21fae577446` is also an
  ancestor (2026-01-26).
- [Phase 3] `Makefile`: bpftool removed from `TEST_GEN_PROGS_EXTENDED`;
  `INSTALL_RULE` copies `$(TRUNNER_BPFTOOL)` to
  `$(INSTALL_PATH)/tools/sbin/`; `bpftool_helpers.c` is in
  `TRUNNER_EXTRA_SOURCES`; symlink is still `$(OUTPUT)/.../bpftool` for
  the build tree. `DEFAULT_BPFTOOL` is `$(OUTPUT)/tools/sbin/bpftool`
  for native builds.
- [Phase 3] `cd_flavor_subdir()` in `test_progs.c` chdirs into the
  flavor name, so `../tools/sbin/bpftool` matches flavor runs.
- [Phase 4] `b4 mbox` of `20260824195746.3070450-1-memxor@gmail.com`: 2
  messages, single revision, Acked-by Jiri Olsa, Cc list is the BPF
  maintainers, no NAK, no stable tag.
- [Phase 4] WebFetch and curl of lore returned the Anubis challenge, not
  the thread. UNVERIFIED: a separate stable-list thread, if any.
- [Phase 5] Only caller of `run_btfgen()` is `run_core_reloc_tests()`;
  entry point `test_core_reloc_btfgen()`; harness regex in the Makefile
  emits `DEFINE_TEST`.
- [Phase 5] `do_min_core_btf` is in `tools/bpf/bpftool/gen.c`.
  `./bpftool` appears nowhere else under `tools/testing/selftests/bpf`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Candidate subject is absent
  from `git log --grep` on this path.
- [Phase 6] File context at the include and at `run_btfgen()` matches
  the patch.
- [Phase 8] Failure is a missed test binary, confirmed by the `system()`
  command string and the install rule, not a kernel fault.
- UNVERIFIED: exact subtest count of 64 was not recomputed by expanding
  every case macro.

**YES**

 tools/testing/selftests/bpf/prog_tests/core_reloc.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc.c b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
index 08963c82f30ba..80432c4656b50 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
@@ -7,6 +7,7 @@
 #include <sys/mman.h>
 #include <sys/syscall.h>
 #include <bpf/btf.h>
+#include "bpftool_helpers.h"
 
 static int duration = 0;
 
@@ -985,16 +986,15 @@ static size_t roundup_page(size_t sz)
 
 static int run_btfgen(const char *src_btf, const char *dst_btf, const char *objpath)
 {
-	char command[4096];
+	char args[4096];
 	int n;
 
-	n = snprintf(command, sizeof(command),
-		     "./bpftool gen min_core_btf %s %s %s",
+	n = snprintf(args, sizeof(args), "gen min_core_btf %s %s %s",
 		     src_btf, dst_btf, objpath);
-	if (n < 0 || n >= sizeof(command))
+	if (n < 0 || n >= sizeof(args))
 		return -1;
 
-	return system(command);
+	return run_bpftool_command(args);
 }
 
 static void run_core_reloc_tests(bool use_btfgen)
-- 
2.53.0

