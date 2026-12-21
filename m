Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874494;
	b=AcoLk+WoJtMpAE5EptsipnrQkE/+406Cg7BSldO/cA8DWl8zcl1XVYRbGdSB+iW4oU4W
	 KcTwJKNoZUH8sY5ndWtV2TubrEL+oR59E09j14zsozH+NOF00qcyeDyQv/jzAHzbw3wsA
	 uS0LWXuZ/B6ROdDtoMbXNpnmQsdIy4YI/D6poXw4Cs89YarrcQmY7f8dQQ+4tdQIX7MAG
	 iPQuWGOPT1MCJW5+OeWbSdww0aPJsNUejt759kQBkUZ19k4X/JX+xcG8cpR4wHfRlHHYU
	 GFd8N/8cBDhzshFOE9SFvkS73B4LGLLIBeeElsKGSueytQe0Cwox0Re/ca9Vf/HCFcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=40s6AH2pBTKwZYUBE+VRRp25dO83lnx2VPm+2GRNpr8=;
	b=e5Jm80/tU8AabiotRrD1voACHHWbrFU8z8QJgnWGQJyx48t1JwgMuF/XihMHXQ+IxXSh
	 9s9ke4x+Z9O9INhoneW7pAi+0S7EPTyIh9Moem/3UBu9igSoTEBZrGwFBSQIRADgPXp0v
	 nUVhVhgC9aX/4ZXqdcSHc+Gxa6ot/JsOO/mGD1Gv1R1K34nIgXptdVVmb7yOiUbUhHGsl
	 +i5cgMGWfKXey4h6UlQpbmMwhEdyhFckmlBMW4spyp645b4LfxdnPq/J39mSOmmUlYmK5
	 uCWIucX4we9zuEMrZ/zm28zSelIB9HqMd0qf1qMFQIF/FLQP6prxi5BPWE+ezTzEDhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W1WLUt/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AB7611FDCE;
	Mon, 21 Dec 2026 17:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1WLUt/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9ABB1F000E4;
	Mon, 21 Dec 2026 17:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874493;
	bh=40s6AH2pBTKwZYUBE+VRRp25dO83lnx2VPm+2GRNpr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W1WLUt/hrO77SLNEiJPhLwgoUoctQEzKXYCTlkvYb3+tvs+dMnl6CPLjaPFEJvJs+
	 JXBwJ0ZWAfMbaS+CSRbIzdST+EmDjBD5UH+NHG8WscZYYk/jZqrXqI7GjY3KvY9zQB
	 +pPGcprYVtTvd79S0h03zJRZlr+rY52D/5CGakUWLMGEJa89TsUz6OtpGxSi9oYiML
	 /Ak0PwMQ04tmnDL957tqB5T2Jm4tlU1YhmPftDbXb990TovqAm7Oz5qyYZk7hy2pIU
	 K3aMZQn5ilo62mUjQmb6dbAoS06g2m2q6q6JVCnSa11ZSAj4ZVa3tjDHSg3Hsu0Za5
	 CAQJXD9J10QSA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] sched/wait: Clarify WF_SYNC wakeup semantics
Date: Mon, 21 Dec 2026 12:00:14 -0500
Message-ID: <20261221171316.1184659-699-sashal@kernel.org>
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

From: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>

[ Upstream commit 627ea30aca3b309af40cdd07a35eb1027ba4a0bc ]

The synchronous waitqueue wakeup comments currently state that a
synchronous wakee will not be migrated to another CPU. This is not
guaranteed by the scheduler wakeup path.

WF_SYNC is an advisory hint that the caller expects the waker to
schedule away soon. Scheduler classes may use it for placement or
preemption, but callers must not rely on it to prevent migration,
preserve CPU locality, or make the wakee run next.

Keep this contract next to the flag definition, remove the stale
waitqueue wording, and make the locked helper refer to the unlocked
variant.

Signed-off-by: Shubhang Kaushik (Ampere) <sh@gentwo.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/20260922-sched-wf-sync-doc-v3-1-23ebe9e27bef@gentwo.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The backport is warranted for the checked-out **Linux v7.3.6**
(`1a0388846138`). Both waitqueue helpers promise that a synchronously
awakened task will stay on its CPU. The local scheduler can select a
different CPU and migrate the task. Commit `627ea30aca3b` corrects that
contract, applies cleanly, and passes a kernel-doc check. Its benefit is
accurate guidance for kernel developers using these helpers.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `sched/wait`, verb `Clarify`. The stated
  intent is to document what callers can rely on when passing `WF_SYNC`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Shubhang
  Kaushik (Ampere) <sh@gentwo.org>`, `Signed-off-by: Peter Zijlstra
  (Intel) <peterz@infradead.org>`, `Signed-off-by: Ingo Molnar
  <mingo@kernel.org>`, and the [Link to the original
  submission](https://patch.msgid.link/20260922-sched-wf-sync-
  doc-v3-1-23ebe9e27bef@gentwo.org).
- **1.3 Record:** The author identifies a false no-migration guarantee.
  The waker expects to schedule away soon, and the scheduler may use
  that information for placement or preemption. The message gives no
  affected release, crash, reproducer, or observed runtime failure.
- **1.4 Record:** This is an explicit documentation bug. Inspection of
  all three hunks found no hidden change to wakeup behavior.

## Phase 2 — Diff

- **2.1 Record:** `kernel/sched/sched.h` changes by +7/−2 and
  `kernel/sched/wait.c` by +5/−17. Total +12/−19 across two scheduler
  files. The affected definitions are `WF_SYNC` and the comments for
  `__wake_up_sync_key()` and `__wake_up_locked_sync_key()`.
- **2.2 Record:** The header hunk replaces a categorical description of
  the waker going to sleep with an advisory contract and retains
  `WF_SYNC = 0x10`. The unlocked-helper hunk explains callback
  forwarding, drops the old placement and uniprocessor wording, and
  preserves the memory-barrier statement. The locked-helper hunk
  replaces the duplicate description with a reference to the unlocked
  helper and states that the caller holds `wq_head->lock`.
- **2.3 Record:** The defect is a mismatch between API documentation and
  scheduler behavior. The old comments promise a CPU-placement property
  that the wakeup path does not enforce.
- **2.4 Record:** The correction is surgical. On patched copies of the
  local files, GCC produced identical comment-stripped output before and
  after, including macro definitions. Both updated helper descriptions
  rendered successfully with kernel-doc warnings treated as errors.

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the unlocked wording to
  `b4145872f704`, the v3.13 move from `core.c` to `wait.c`. The wording
  and a sync-aware path capable of calling `set_task_cpu()` were already
  present in the initial Git import, `1da177e4c3f4` (v2.6.12-rc2). The
  locked helper copied the wording in `f94df9890e98`, first released in
  v5.5. The current flag-definition line blames to header cleanup
  `127f6bf16188`.
- **3.2 Record:** The commit has no `Fixes:` trailer to follow. Blame,
  the pre-move source, and release ancestry independently establish that
  the affected text predates this checkout.
- **3.3 Record:** Relevant local history includes `6f63904c8f3e` for a
  separate current-CPU wakeup helper and `ce4dd4429b3c` for simplifying
  `__wake_up_sync_key()`’s arguments. Neither supplies a missing piece
  of this correction.
- **3.4 Record:** Shubhang Kaushik has other scheduler fixes in local
  history, including `122c4b570d03` for fair hrtick and `c6dcd97c8be7`
  for idle accounting. The scheduler section of `MAINTAINERS` lists both
  signers Peter Zijlstra and Ingo Molnar as maintainers.
- **3.5 Record:** The submitted v3 stands alone. Its names, callbacks,
  flag, and locking convention all exist locally. Applying just this
  commit to copies of the two v7.3.6 files succeeded.

## Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched v3 by exact patch ID. The archives
  show an August 25 RFC, a September 17 v2, and a September 22 v3.
  Reviewers raised the maintenance cost of documenting implementation
  details. Zijlstra requested a comment beside the flag and suggested
  deduplicating the helper descriptions. V3 incorporates both
  suggestions, and he responded positively. Shrikanth Hegde flagged a
  misplaced sign-off separator, and Molnar restored the author’s sign-
  off. I found no technical objection to v3 in its thread. [V2 review](h
  ttps://lore.kernel.org/all/20260918113349.GM776954@noisy.programming.k
  icks-ass.net/) · [V3
  discussion](https://lore.kernel.org/all/20260922-sched-wf-sync-
  doc-v3-1-23ebe9e27bef@gentwo.org/)
- **4.2 Record:** `b4 dig -w` confirmed that the recipients included
  Zijlstra, Molnar, Juri Lelli, Vincent Guittot, scheduler reviewers,
  and `linux-kernel`. Zijlstra’s review is visible in his replies.
  [Review of the waitqueue wording](https://lore.kernel.org/all/20260918
  113735.GN776954@noisy.programming.kicks-ass.net/)
- **4.3 Record:** The commit links to the patch submission. Hegde
  described confusion across at least four proposals involving
  `WF_SYNC`. He also linked a separate networking proposal concerning
  callers that continue running after a synchronous wakeup. That
  discussion establishes a concrete audience for the clarification. It
  supplies no affected-user count or runtime failure corrected by this
  patch. [Hegde’s explanation](https://lore.kernel.org/all/1a0997c8-
  844c-48b8-8a66-47bfae752a09@linux.ibm.com/)
- **4.4 Record:** The first two revisions paired a scheduler
  documentation page with waitqueue comment edits. V3 dropped the page
  and consolidated the contract into one patch. The author-and-subject
  archive search found v3 as the latest author revision. [V2 cover
  letter](https://lists.openwall.net/linux-kernel/2026/09/18/350) · [V3
  submission](https://patch.msgid.link/20260922-sched-wf-sync-
  doc-v3-1-23ebe9e27bef@gentwo.org)
- **4.5 Record:** The stable archive returned “No results found” for the
  exact subject. A broader search returned two messages on other
  subjects. I found no stable nomination or objection specific to this
  correction in the material reviewed.

## Phase 5 — Code semantics

- **5.1 Record:** The two documented functions are
  `__wake_up_sync_key()` and `__wake_up_locked_sync_key()`. Neither
  function body changes.
- **5.2 Record:** Direct callers of the unlocked helper include
  `__wake_up_sync()`, `__wake_up_parent()`, and the
  `wake_up_interruptible_sync_poll()` macro. The locked helper is
  reached through `wake_up_interruptible_sync_poll_locked()` in
  `post_one_notification()`, with the pipe waitqueue lock held. [Wait
  macros](/home/sasha/linux-cve/include/linux/wait.h:245) · [Child-exit
  wakeup](/home/sasha/linux-cve/kernel/exit.c:1629) · [Locked
  notification](/home/sasha/linux-cve/kernel/watch_queue.c:141)
- **5.3 Record:** Both helpers pass `WF_SYNC` to `__wake_up_common()`,
  which invokes each entry’s wake callback. The unlocked variant
  acquires the lock through `__wake_up_common_lock()`. The default
  callback forwards the flags to `try_to_wake_up()`. If CPU selection
  returns a different CPU, that function sets `WF_MIGRATED` and calls
  `set_task_cpu()`. [Waitqueue dispatch](/home/sasha/linux-
  cve/kernel/sched/wait.c:93) · [Default callback](/home/sasha/linux-
  cve/kernel/sched/core.c:7628) · [Migration branch](/home/sasha/linux-
  cve/kernel/sched/core.c:4420)
- **5.4 Record:** An ordinary `write()` to an anonymous pipe reaches
  `anon_pipe_write()`. Writing to a previously empty pipe can wake a
  blocked reader through `wake_up_interruptible_sync_poll()`. In the
  fair scheduler, the sync hint can influence `wake_affine()`, after
  which `select_idle_sibling()` can select another CPU. On the
  preemption path, `preempt_sync()` can return `PREEMPT_WAKEUP_NONE`.
  These two decisions disprove both a fixed-CPU promise and a run-next
  promise. [Pipe write](/home/sasha/linux-cve/fs/pipe.c:670) · [CPU
  selection](/home/sasha/linux-cve/kernel/sched/fair.c:9964) ·
  [Preemption decision](/home/sasha/linux-cve/kernel/sched/fair.c:10128)
- **5.5 Record:** A scoped search found the old no-migration wording in
  exactly the two changed waitqueue comments. The existing fair-
  scheduler comment independently describes the expectation that the
  waker will sleep as unenforced. [Fair-scheduler
  comment](/home/sasha/linux-cve/kernel/sched/fair.c:10093)

## Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, consistent with
  the Makefile. Both inaccurate passages are present at local `wait.c`
  lines 177 and 203. [Unlocked helper](/home/sasha/linux-
  cve/kernel/sched/wait.c:177) · [Locked helper](/home/sasha/linux-
  cve/kernel/sched/wait.c:203)
- **6.2 Record:** `git apply --check --verbose` passed for both files.
  The `wait.c` preimage matches exactly. The header hunk applied with a
  seven-line offset. No backport edits are required.
- **6.3 Record:** The local files still contain both promises and the
  old flag description. The path-limited history search found no
  equivalent correction at those sites.

## Phase 7 — Subsystem

- **7.1 Record:** **CORE** — scheduler wakeups and waitqueues. The
  changed text documents kernel-internal interfaces used by multiple
  subsystems.
- **7.2 Record:** The latest 20 non-merge commits under `kernel/sched/`
  show active development in fair scheduling, CPU accounting, idle
  handling, and `sched_ext`. Blame establishes the age of these specific
  comments independently of that activity.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected readers are kernel developers using
  synchronous waitqueues, including pipe, child-exit, and watch-queue
  code. The evidence establishes developer confusion about this
  contract.
- **8.2 Record:** An unprivileged pipe write can exercise the documented
  behavior. CPU migration depends on the placement decision. There is no
  timing race or runtime fault to reproduce for this documentation
  defect.
- **8.3 Record:** **LOW runtime severity.** The concrete problem is
  misleading API guidance. The reviewed evidence establishes no crash,
  corruption, security failure, or performance improvement attributable
  to this correction.
- **8.4 Record:** The benefit is modest and demonstrated by the review
  discussion. Regression risk is very low given the clean application,
  equivalent C text, and successful documentation rendering.

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting is the demonstrably false
  local contract, documented developer confusion, maintainer review, and
  verified clean application. The limiting consideration is the absence
  of a demonstrated runtime failure. The number of affected developers
  and the wording’s pre-Git origin are unverified and carry no weight in
  the decision.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Local scheduler paths confirm
  the wording. Patched kernel-doc rendered and the comment-stripped
  comparison passed. |
  | Fixes a real bug affecting users of the interface | PASS | Two
  helper comments promise behavior their implementation permits the
  scheduler to override. Reviewers documented actual confusion. |
  | Fixes a serious runtime issue | FAIL | The demonstrated defect is in
  the documentation. |
  | Small and contained | PASS | Two files, +12/−19. The standard diff
  is 61 lines including context and headers. |
  | No new feature or API | PASS | Function bodies, signatures, and the
  flag value are preserved. |
  | Applies to the local tree | PASS | Dry-run and isolated application
  both succeeded on v7.3.6. |

- **9.3 Record:** The requested documentation-fix exception applies. The
  local stable rules exclude trivial edits without user benefit.
  Correcting a false API guarantee that confused scheduler contributors
  provides a specific benefit. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)
- **9.4 Record:** Backport the documentation correction to this checkout
  as written.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, HEAD, Makefile and release tag.
Located the candidate by a path-limited subject search on
`origin/master` and read its full message and trailers. The matching
project-memory directory had no memory index. |
| 2 | Inspected `git diff-tree`, the complete patch, `--numstat`, and
`git diff --check`. Verified two files, three hunks, the line counts,
and a clean whitespace check. |
| 3 | Blamed both comments and the flag definition. Inspected the
initial import, pre-move source, named commits, release ancestry, file
history, author history, and function-keyword history. These distinguish
the original wording from its later move and duplication. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mailbox modes.
Some revision lookups returned HTTP 503, direct archive web views
failed, and the mailbox mode selected a tip notification. Direct lore
thread downloads succeeded for v1–v3 and the linked networking
discussion. Read those messages and checked author, topic, and stable-
list searches through the archive’s mailbox interface. |
| 5 | Semcode was unavailable, so I used `git grep` and source
inspection. Traced the pipe, child-exit, and watch-queue callers,
callback dispatch, CPU selection, migration, and conditional preemption.
An initial search for `kernel/sched/ext.c` missed its directory layout
and was rerun against `kernel/sched/ext/`. |
| 6 | Compared HEAD blobs and the candidate parent, checked ancestry and
path-limited history, and ran `git apply --check --verbose`. Applied the
patch to temporary copies of the HEAD files, compared GCC comment-
stripped output with macro definitions retained, and rendered both
helper descriptions with `tools/docs/kernel-doc -Werror`. All checks
passed. |
| 7 | Read the scheduler `MAINTAINERS` entry and the latest 20 non-merge
scheduler commits to verify ownership and activity. |
| 8 | Checked pipe syscall dispatch, the empty-pipe wakeup condition,
and the fair-scheduler decisions against the reported concern. No kernel
build, boot, or runtime benchmark was performed. |
| 9 | Compared the findings with the checkout’s stable rules and the
requested documentation exception. The recommendation depends on the
verified API error and clean backport. |

**YES**

 kernel/sched/sched.h |  9 +++++++--
 kernel/sched/wait.c  | 22 +++++-----------------
 2 files changed, 12 insertions(+), 19 deletions(-)

diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index b86d734705ff7..7436b56819187 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2571,8 +2571,13 @@ static inline int task_on_rq_migrating(struct task_struct *p)
 #define WF_EXEC			0x02 /* Wakeup after exec; maps to SD_BALANCE_EXEC */
 #define WF_FORK			0x04 /* Wakeup after fork; maps to SD_BALANCE_FORK */
 #define WF_TTWU			0x08 /* Wakeup;            maps to SD_BALANCE_WAKE */
-
-#define WF_SYNC			0x10 /* Waker goes to sleep after wakeup */
+/*
+ * Hint that the caller expects the waker to sleep soon.
+ * Scheduler classes may use it for placement or preemption.
+ * Callers must not rely on it to prevent migration,
+ * preserve CPU locality or make the wakee run next.
+ */
+#define WF_SYNC			0x10
 #define WF_MIGRATED		0x20 /* Internal use, task got migrated */
 #define WF_CURRENT_CPU		0x40 /* Prefer to move the wakee to the current CPU. */
 #define WF_RQ_SELECTED		0x80 /* ->select_task_rq() was called */
diff --git a/kernel/sched/wait.c b/kernel/sched/wait.c
index d033f600f48c6..477e4bf9c01e1 100644
--- a/kernel/sched/wait.c
+++ b/kernel/sched/wait.c
@@ -174,15 +174,11 @@ EXPORT_SYMBOL_GPL(__wake_up_locked_key);
  * @mode: which threads
  * @key: opaque value to be passed to wakeup targets
  *
- * The sync wakeup differs that the waker knows that it will schedule
- * away soon, so while the target thread will be woken up, it will not
- * be migrated to another CPU - ie. the two threads are 'synchronized'
- * with each other. This can prevent needless bouncing between CPUs.
+ * Passes WF_SYNC to waitqueue wake functions. The default wake function
+ * forwards it to the scheduler; see WF_SYNC for the hint's semantics.
  *
- * On UP it can prevent extra preemption.
- *
- * If this function wakes up a task, it executes a full memory barrier before
- * accessing the task state.
+ * If this function wakes up a task, it executes a full memory barrier
+ * before accessing the task state.
  */
 void __wake_up_sync_key(struct wait_queue_head *wq_head, unsigned int mode,
 			void *key)
@@ -200,15 +196,7 @@ EXPORT_SYMBOL_GPL(__wake_up_sync_key);
  * @mode: which threads
  * @key: opaque value to be passed to wakeup targets
  *
- * The sync wakeup differs in that the waker knows that it will schedule
- * away soon, so while the target thread will be woken up, it will not
- * be migrated to another CPU - ie. the two threads are 'synchronized'
- * with each other. This can prevent needless bouncing between CPUs.
- *
- * On UP it can prevent extra preemption.
- *
- * If this function wakes up a task, it executes a full memory barrier before
- * accessing the task state.
+ * Same as __wake_up_sync_key(), but called with @wq_head->lock held.
  */
 void __wake_up_locked_sync_key(struct wait_queue_head *wq_head,
 			       unsigned int mode, void *key)
-- 
2.53.0

