Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874611;
	b=haV8mj5UfWdBw2siny8TKzKnyS9AnnFSHS6G6JW/DqQIf2CVdC/MNlMhkyEp0+/nKwDF
	 pWPabH28JjY8e9In5ju4KVyRS1gyGJTK2uvHtezJe1gg+0i9nlbAXT0mlu/+q6ST3NxQn
	 y6JSc30umaUbLOf58jnq7CnXxY0BuAX/NR+J8RfAxxib4A/qZalgygmLjKzDGCwwBvNgD
	 Y/Wy6eRITWciES+aT6LGJDxzMN3UYcPQ9tuQA9N+K6UdNtwz+1CK7QcBdbUkCU2HEM+jP
	 7L6+XRTLqr6y2Y5v36mOVcKqreUSXcnasi8rl9Z+3iW2mddRWF4pl9Y6hMnJq0S6xwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=iQ4e/kEntM4tlhWp+ugMRoXB7J8rs/GnQKop/oiO2hc=;
	b=Rec9/zH0qBAnFKEujM1MEqz9D2sIEnHlG14ZZGpkEAwtpBk9NzyU5x3FI2HEygzgR/pz
	 EYKzsxEcoX7DGenzuCzqoQM2XGp+D8V0hbmyPiPaXMaoJ4YHwSTGirW5j4SvP2O9ieKvx
	 nnL1PUzhtkWhRlJ00Uv3Km2EPo6mtW4thkH+dj+EAOxX2OQsbEZyCpAX7ZiKQeixyfxyF
	 9AKjCyCy0vpuBXumLU64b6fdMe6aEgoGERWwU9DTIXb22R1ZrW32o+oqpWnshzbYbr8f7
	 oTd8NdMNWdgH7ENkQ/ZBLcNoyxyNlNUIMOlpLrSY5KYLdEkmEnlTH8hehiAJOkNFg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBOmrtHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F121613214D;
	Mon, 21 Dec 2026 17:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBOmrtHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C474C1F000DC;
	Mon, 21 Dec 2026 17:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874610;
	bh=iQ4e/kEntM4tlhWp+ugMRoXB7J8rs/GnQKop/oiO2hc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MBOmrtHPalMPRJWITpMUD0fn/F4LMMgj0uTupsjiacgwk+W8+XqRcLhwRAJYUWF7W
	 ABBvXUucVTSGPhk2roC829MjA5qGtsyr5O8HBGxYgx/npFV4xeRHw0iRkQV4voiBx4
	 5z6mEHRB2kX9bvhoxlgTfh9rs/7Z/KcGAzt6KwCYQALkwloNMOllLUOHEtxC68FpR5
	 ifiQNhNIPPgBxueo5Kwy7O1HPEymx2uRCqcp7lxXPDG/+b9EuGGUamuftsUtas4j3P
	 RDcy422yTIOfu+FpxR/3gIzhRdkPwjfUo7ADwwVsX1z05PkpS1c2KFDXvYu4RuBXtI
	 7wExgdqsD5Jdg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Maninder Singh <maninder1.s@samsung.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: take reference of stack before using it in get_wchan
Date: Mon, 21 Dec 2026 12:01:18 -0500
Message-ID: <20261221171316.1184659-763-sashal@kernel.org>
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

From: Maninder Singh <maninder1.s@samsung.com>

[ Upstream commit 5b5df6678080e4852f9e56e13fe0988c82ac8a1b ]

Stack of task can be freed earlier than task in case of
THREAD_INFO_IN_TASK. So separate reference of stack should be there.

Help of THREAD_INFO_IN_TASK config also suggests to take this
reference before calling get_wchan.

KASAN also reports it in case of manual race reproduction:
[   18.400000] BUG: KASAN: vmalloc-out-of-bounds in __get_wchan+0x91/0xd9
[   18.400000] Read of size 8 at addr 00000000648bfad0 by task cat/25
..

Adding try_get_task_stack() to make sure stack's sanity.

Signed-off-by: Maninder Singh <maninder1.s@samsung.com>
Link: https://patch.msgid.link/20260429060755.1541742-1-maninder1.s@samsung.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5b5df6678080` to the checked-out Linux v7.3.6 tree.** Its
UML wait-channel walker can read a task’s kernel stack after the stack
has been released. The author reported an eight-byte invalid read under
KASAN. The patch applies cleanly, builds for 64-bit UML, and passed a
focused test of reference handling on all four return paths.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `um`, the action is “take reference,”
  and the intent is to keep another task’s kernel stack alive while
  reading its wait channel.
- **1.2 Record:** The committed message has three trailers, in order:
  `Signed-off-by: Maninder Singh <maninder1.s@samsung.com>`, `Link: http
  s://patch.msgid.link/20260429060755.1541742-1-
  maninder1.s@samsung.com`, and `Signed-off-by: Johannes Berg
  <johannes.berg@intel.com>`. The original submission also carried
  `Fixes: 2f681ba4b352 ("um: move thread info into task")`. [Original
  submission](https://lore-kernel.gnuweeb.org/linux-
  um/20260429060755.1541742-1-maninder1.s@samsung.com/)
- **1.3 Record:** The author manually reproduced a race and reported
  `KASAN: vmalloc-out-of-bounds` in `__get_wchan`, an eight-byte read by
  `cat/25`. The stated cause is the separate lifetime of the kernel
  stack under `THREAD_INFO_IN_TASK`. The report gives no affected
  release number. [Author’s report](https://lore-
  kernel.gnuweeb.org/linux-
  um/20260429060755.1541742-1-maninder1.s@samsung.com/)
- **1.4 Record:** This is an explicit memory-safety fix. The message
  identifies both the missing lifetime guarantee and an observed invalid
  read.

### Phase 2 — Diff

- **2.1 Record:** `arch/um/kernel/process.c` is the only changed file,
  with 18 insertions and 5 deletions. The existing `__get_wchan()`
  becomes a wrapper around a new file-local `___get_wchan()`.
- **2.2 Record:** The first hunk moves the existing walk into the
  private helper and removes its raw stack-pointer NULL check. The
  second hunk acquires a stack reference before calling the helper,
  returns zero if acquisition fails, and releases the reference after
  the helper returns. This covers a successful lookup, an exhausted
  scan, and an out-of-range saved stack pointer.
- **2.3 Record:** The bug is a stack-lifetime race. `task_stack_page()`
  reads `task->stack`. A nonzero value establishes no ownership.
  `try_get_task_stack()` increments the reference count only while it is
  nonzero, and `put_task_stack()` releases the stack on the final
  decrement. [Stack-reference helpers](/home/sasha/linux-
  cve/include/linux/sched/task_stack.h:69) · [Release
  implementation](/home/sasha/linux-cve/kernel/fork.c:517)
- **2.4 Record:** Every successful acquisition reaches exactly one
  release, including when the private helper returns early. The stack
  bounds, symbol-selection logic, public function signature, and zero-
  result convention are preserved. The main runtime cost is one
  reference acquisition and release per successful pin.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the walker and raw pointer check to
  `c11274655558` (“uml: implement get_wchan”), first released in
  v2.6.25. The relevant lifetime change came later: `2f681ba4b352` made
  UML select `THREAD_INFO_IN_TASK`, first appearing in v6.13-rc1. It is
  an ancestor of local `HEAD`. [UML configuration](/home/sasha/linux-
  cve/arch/um/Kconfig:45)
- **3.2 Record:** Although the committed message omits `Fixes:`, I
  checked the target named in the submission. Its diff adds the UML
  Kconfig selection. Eight subsequent local commits touched `process.c`,
  including initial SMP support. The local walker still has the original
  unpinned read. [Local walker](/home/sasha/linux-
  cve/arch/um/kernel/process.c:279)
- **3.3 Record:** File history identifies `42a20f86dc19` as the earlier
  scheduler wrapper that keeps a task blocked while inspecting it. That
  wrapper checks scheduler state under `p->pi_lock`. Stack ownership is
  handled separately. The candidate was posted as `[PATCH 1/1]`.
  [Scheduler wrapper](/home/sasha/linux-cve/kernel/sched/core.c:2166)
- **3.4 Record:** The scoped author search found no earlier Maninder
  Singh commit under `arch/um` in local `HEAD`. Johannes Berg, who
  committed and signed off the fix, is a listed UML maintainer. [UML
  maintainers](/home/sasha/linux-cve/MAINTAINERS:28498)
- **3.5 Record:** Both reference helpers and the required header are
  present locally. The Kconfig help explicitly calls for using this pair
  in `get_wchan()`. The build confirmed that the candidate needs no
  prerequisite patch. [Kconfig contract](/home/sasha/linux-
  cve/init/Kconfig:214)

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the submission by patch ID. Its
  revision search found one version, dated April 29, 2026. The retrieved
  thread contained the submission alone, with no reviewer objection,
  requested revision, or stable nomination. [Patch thread](https://lore-
  kernel.gnuweeb.org/linux-
  um/20260429060755.1541742-1-maninder1.s@samsung.com/)
- **4.2 Record:** `b4 dig -w` confirmed that all three listed UML
  maintainers—Richard Weinberger, Anton Ivanov, and Johannes Berg—were
  recipients, along with `linux-um` and `linux-kernel`. Berg’s sign-off
  is verified. The commit has no `Reviewed-by:` or `Tested-by:` trailer.
- **4.3 Record:** The author’s submission is the bug report found by the
  UML archive search. It documents one manual KASAN reproduction. The
  number of affected users and frequency in production are unknown.
  [Archived report](https://lore-kernel.gnuweeb.org/linux-
  um/20260429060755.1541742-1-maninder1.s@samsung.com/)
- **4.4 Record:** The `[PATCH 1/1]` submission, revision search, and
  author/subject search identified a standalone change.
- **4.5 Record:** The stable archive mirror returned no exact-subject
  match. A broader symptom search found older release-summary messages.
  I found no stable-specific technical objection or nomination for this
  change.

### Phase 5 — Code semantics

- **5.1 Record:** The affected functions are the architecture entry
  point `__get_wchan()` and its new private stack walker
  `___get_wchan()`.
- **5.2 Record:** Generic `get_wchan()` calls the architecture entry
  point. It excludes the current task and checks that the target is
  neither running nor waking and is off the run queue. Its local procfs
  caller is `proc_pid_wchan()`. The new private helper has one caller.
  [Scheduler](/home/sasha/linux-cve/kernel/sched/core.c:2166) ·
  [Procfs](/home/sasha/linux-cve/fs/proc/base.c:413)
- **5.3 Record:** The walker reads the saved stack pointer and scans
  stack words using `in_sched_functions()` and `kernel_text_address()`.
  On the release side, `finish_task_switch()` calls
  `put_task_stack(prev)` for a dead task. The generic wait-channel state
  test permits an off-runqueue `TASK_DEAD` task, so holding the task
  reference and scheduler lock leaves a genuine gap in stack ownership.
  [Walker](/home/sasha/linux-cve/arch/um/kernel/process.c:284) ·
  [Scheduler release](/home/sasha/linux-cve/kernel/sched/core.c:5422)
- **5.4 Record:** A permitted `/proc/<pid>/wchan` read reaches
  `proc_single_show()`, `proc_pid_wchan()`, generic `get_wchan()`, and
  the UML walker. `proc_single_show()` holds a `task_struct` reference
  across the callback. `proc_pid_wchan()` checks
  `PTRACE_MODE_READ_FSCREDS`. This is reachable from ordinary process
  context. [Procfs task reference](/home/sasha/linux-
  cve/fs/proc/base.c:781) · [Access check](/home/sasha/linux-
  cve/fs/proc/base.c:423)
- **5.5 Record:** The local x86, arm64, and RISC-V wait-channel
  implementations already use the same acquire/walk/release pattern.
  [x86](/home/sasha/linux-cve/arch/x86/kernel/process.c:1041) ·
  [arm64](/home/sasha/linux-cve/arch/arm64/kernel/process.c:813) ·
  [RISC-V](/home/sasha/linux-cve/arch/riscv/kernel/stacktrace.c:168)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile confirms 7.3.6. Both the UML Kconfig
  selection and the unpinned walker are present.
  [Makefile](/home/sasha/linux-cve/Makefile:2) · [Affected
  code](/home/sasha/linux-cve/arch/um/kernel/process.c:279)
- **6.2 Record:** The entire local `process.c` blob matches the patch
  preimage, `63b38a3f73f78`. `git apply --check --verbose` succeeded.
  The patched object compiled with the local tree’s 64-bit UML
  `defconfig`. No adaptation is needed.
- **6.3 Record:** The local source, scheduler wrapper, and path-limited
  history show no equivalent fix. The procfs reader still reaches the
  unpinned walk.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** in the requested classification. The
  change is confined to User-Mode Linux architecture code.
- **7.2 Record:** The last 20 `arch/um` commits show active maintenance,
  including time-travel scheduling and vector-driver fixes. The scoped
  file history and blame establish the age of this particular walker
  independently of that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is UML guest users. The
  verified userspace path uses procfs and `CONFIG_KALLSYMS`. Both were
  enabled in the UML configuration used for the build.
- **8.2 Record:** The timing condition is a permitted wait-channel read
  overlapping release of the target’s stack. An unprivileged reader can
  reach the lookup when the procfs and ptrace checks permit access. The
  author demonstrated the race manually. Its natural frequency is
  unverified. [Ptrace permissions](/home/sasha/linux-
  cve/kernel/ptrace.c:305) · [Author’s report](https://lore-
  kernel.gnuweeb.org/linux-
  um/20260429060755.1541742-1-maninder1.s@samsung.com/)
- **8.3 Record:** **HIGH** severity for the affected guest. KASAN
  observed an invalid kernel-memory read. The published report does not
  establish a panic, disclosure, or privilege escalation.
- **8.4 Record:** **High benefit for affected UML users, low regression
  risk.** The patch closes the observed lifetime gap with an existing
  API. A focused test of the compiled function verified that failed
  acquisition skips the walk and that all three acquired paths restore
  the reference count.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the KASAN report,
  confirmed local lifetime mismatch, documented helper contract,
  matching architecture precedents, exact preimage, clean build, and
  passing control-flow test. The limiting evidence is the UML-specific
  reach and the absence of a post-fix KASAN run in a booted guest. No
  missing dependency or conflicting local change was found.
- **9.2 Record:** The six requested criteria give the following results.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Balanced ownership by
  inspection, successful UML build, four return paths exercised |
  | Real user-reachable bug | PASS | Procfs call chain and author-
  reported KASAN read |
  | Important issue | PASS | Kernel stack memory-safety violation |
  | Small and contained | PASS | One architecture file, 18 additions and
  5 deletions |
  | No new feature or API | PASS | Existing entry point and return
  convention preserved |
  | Applies to this tree | PASS | Identical preimage, clean apply check,
  successful object build |

- **9.3 Record:** No exception category is needed. The patch qualifies
  as a runtime memory-safety fix.
- **9.4 Record:** The technical evidence supports applying the candidate
  unchanged to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history, read
the commit with `git show`, and parsed its trailers. Compared the
committed text with the original email to verify the submission-only
`Fixes:` line. |
| 2 | Checked the full diff and `--numstat`, read both hunks, and
inspected the helper definitions and final-release implementation.
Confirmed one changed file and balanced ownership. |
| 3 | Blamed the walker and Kconfig selection, inspected the introducing
commits, and checked release boundaries and local ancestry with `git
merge-base --is-ancestor`. Reviewed file history, intervening changes,
author history, function-name history, and `MAINTAINERS`. The initial
subject search on `master` and `HEAD` had no match. The path-limited
`origin/master` search found the candidate. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read the matched
message and checked original, related, bug-report, and stable-list
searches. Direct lore HTTP requests returned 403 and web fetches failed.
The public archive mirror supplied the original message and search
results. |
| 5 | Semcode was unavailable. Used source searches and direct reads of
procfs, ptrace, scheduler, stack helpers, and UML code to trace access
and release. Compared three sibling architectures. |
| 6 | Checked the HEAD tag, Makefile, file identity, working-tree diff,
related history, and `git apply --check`. The sandbox initially
exhausted `/tmp` inodes. An initial disposable build attempt hit the
same limit in `patch`. Retrying with temporary files inside the
disposable workspace directory succeeded. |
| 7 | Read the UML `MAINTAINERS` entry and the last 20 subsystem commits
to verify ownership, scope, and activity. |
| 8 | Built the patched `arch/um/kernel/process.o` with `ARCH=um`,
`SUBARCH=x86_64`, and `defconfig`. Linked the compiled function to a
controlled fixture with stand-ins for symbol classification and stack
release. It passed unavailable-stack, symbol-found, exhausted-scan, and
below-base cases, checking return values and reference balance. A
booted-guest post-fix KASAN run, production frequency, and wider impact
remain unverified. |
| 9 | Compared the verified findings with the checkout’s stable rules.
The decision rests on the observed invalid read, the local ownership
gap, and the tested patch. |

**YES**

 arch/um/kernel/process.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/arch/um/kernel/process.c b/arch/um/kernel/process.c
index 63b38a3f73f78..dfca9e0aeec9c 100644
--- a/arch/um/kernel/process.c
+++ b/arch/um/kernel/process.c
@@ -276,16 +276,12 @@ unsigned long arch_align_stack(unsigned long sp)
 }
 #endif
 
-unsigned long __get_wchan(struct task_struct *p)
+static unsigned long ___get_wchan(struct task_struct *p)
 {
 	unsigned long stack_page, sp, ip;
 	bool seen_sched = 0;
 
 	stack_page = (unsigned long) task_stack_page(p);
-	/* Bail if the process has no kernel stack for some reason */
-	if (stack_page == 0)
-		return 0;
-
 	sp = p->thread.switch_buf->JB_SP;
 	/*
 	 * Bail if the stack pointer is below the bottom of the kernel
@@ -306,4 +302,21 @@ unsigned long __get_wchan(struct task_struct *p)
 	}
 
 	return 0;
+
+}
+
+unsigned long __get_wchan(struct task_struct *p)
+{
+	unsigned long ret;
+
+	/* Bail if the process has no kernel stack for some reason */
+	if (!try_get_task_stack(p))
+		return 0;
+
+	ret = ___get_wchan(p);
+
+	put_task_stack(p);
+
+	return ret;
+
 }
-- 
2.53.0

