Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873935;
	b=sFaLCN5mEOFoq8DzU7K/HupRtGkZD2G1BeWJ2GcTm8FU6/gdt+Q2CthdpilMk8vV4kJ0
	 lhggr9IMYJvl2eaQVd9sxuZkZ73EGSVlcFlD4P9At+Ofo37yJhoTO6U0HW5dP+e7fVc66
	 VwiPzFV0u8KdcjKUrLd4IGfhhX9VY3NKCtofTXARinwyMsYJ/Ctwgs80nV63YfBD3o3jo
	 /xb+96rWA7LcX7CBdFg3lgSdzKmSHEYWHvA2Suxgbxcjhtq/IyFsN0LhCj3x043hdmiNi
	 6DmS/rUY126GYmSXawH6AToSSngKl/6DLTKqtSOgVo8xRYj2k5rjP7siTbf2yLl8ytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Afg3XkCFo0pc32Wr846KxRyv5G23uKTN8HeqmHysyY4=;
	b=NyAtilrdfukIRGXjkYsDlXC5zM0nxLf1BU4vqcUv82OSDVWWR48eNJBxxx10ZU36E+4U
	 C289IuEIw0laN9FLGFIx25xa0B1qyoXUIzkybgvcJePjMd/fg7hURvAmPxT0XgtxjOZsO
	 xUpWfBZKv/If0aumHvUPsq6KBoGkTzQLKIbNrd0PRMiRBOpq9YbTbe+NdelB0QEyjz0PL
	 UioMO6y+e+JkHcsfxIaw/oyjdrgyJYmktJuMSCyZ++7OcNAorxMYmpx7Rzs2rOrr4Q24D
	 LcZTGGKFmDPD6ecOlk2Rn5pFd4HlZR1sSq0dm0d2kz2iaoosu4/2aw+TqY566xotNkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3TtYnXx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335D6608A22A;
	Mon, 21 Dec 2026 17:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3TtYnXx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67FF11F000D9;
	Mon, 21 Dec 2026 17:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873935;
	bh=Afg3XkCFo0pc32Wr846KxRyv5G23uKTN8HeqmHysyY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T3TtYnXxoiSSp1Jy2pgdqf4WZsC+LEAU+5xBI1NZ7QnIeA8B3W7aWB24/XBcjgZMp
	 ZxKZ4DGVzGR9IGQuGzUgLhKU9uLX0TpwQMY3PTBdFq/baAV692En4pUUgVtluK+3FW
	 nLrytz/7SvgBvlVBA3LD+0jNSyEKFr/1ONgsw4f716jjjFmkVZvxK0xKrTG0raA6oM
	 nSl2IXmWHmlqc+lYa7JVzdV1RqoJAWuIL04X9FDwJur9pHkHoM/0+2uY0kIemA/YHt
	 sX35MepCSK/XN+j1Gw6wjqRyzBcrwZkMpag9U8ih5QmPkuEjsqrIqUTwwZYawg0aYr
	 yLtJNL6Pj/Myw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] samples/fprobe: Use trace_printk() and trace_dump_stack()
Date: Mon, 21 Dec 2026 11:55:12 -0500
Message-ID: <20261221171316.1184659-397-sashal@kernel.org>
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

[ Upstream commit df87101f816083ad5da559f8be8eac1cee94e38f ]

Fprobe entry and exit callbacks execute in atomic context with
preemption disabled under ftrace recursion protection. Calling
printk() directly inside handlers can lead to deadlocks if console
or scheduler locks are already held by the probed or interrupted context.

Drop the use_trace module parameter and always use trace_printk()
for handler logging. In addition, replace stack_trace_print() (which
uses printk()) with trace_dump_stack(0) to output backtraces safely
to the ftrace buffer. Also update the module header comment to
reference /sys/kernel/tracing/trace.

Additionally, update CONFIG_SAMPLE_FPROBE in samples/Kconfig to
depend on EVENT_TRACING so that the tracing subsystem is enabled
when building the sample.

Link: https://lore.kernel.org/all/179360347512.115681.7201999490892291449.stgit@devnote2/

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `df87101f8160` to the local v7.3.6 tree.** Both fprobe sample
callbacks can enter the synchronous legacy-console printk path while a
probed or interrupted context holds a lock needed for printing. Even
`use_trace=1` leaves that path reachable because the default stack dump
calls `stack_trace_print()`. The fix redirects both messages and stacks
to the trace buffer. It applies cleanly and passed a build and isolated
callback test on v7.3.6.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `samples/fprobe`, the verb is “Use,”
  and the stated intent is to make callback logging safe by using
  `trace_printk()` and `trace_dump_stack()`.
- **1.2 Record:** `git show` found exactly two trailers. `Signed-off-by`
  is `Masami Hiramatsu (Google) <mhiramat@kernel.org>`. `Link` points to
  the original submission. There are no `Fixes`, `Reported-by`, `Tested-
  by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers. [Original sub
  mission](https://lore.kernel.org/all/179360347512.115681.7201999490892
  291449.stgit@devnote2/)
- **1.3 Record:** The author describes a possible deadlock when a
  callback invokes printk while a console or scheduler lock is already
  held. The message supplies the mechanism and the proposed fix. It
  gives no affected version, stack trace, or observed fprobe hang.
- **1.4 Record:** The body identifies a locking bug behind the logging
  change. Reading the old code confirmed a second route to printk
  through stack dumping, independent of the message-output setting.

### Phase 2 — Diff

- **2.1 Record:** `git show --numstat` reported `samples/Kconfig`
  **+1/−1** and `samples/fprobe/fprobe_example.c` **+10/−39**, totaling
  **+11/−40**. The patch modifies `sample_entry_handler()` and
  `sample_exit_handler()` and deletes `show_backtrace()`. Its scope is
  one sample module and its build option.
- **2.2 Record:** The Kconfig hunk adds `EVENT_TRACING` to
  `SAMPLE_FPROBE`. The header comment corrects the documentation and
  output location. The include hunk adds the tracing header and removes
  the old stack-depth constant. The entry-handler hunk removes
  `use_trace` and the stack helper, makes event logging unconditional
  through `trace_printk()`, and calls `trace_dump_stack(0)` when
  `stackdump` is set. The exit-handler hunk makes the corresponding
  changes on return.
- **2.3 Record:** This fixes a lock-context error on the normal probe-
  hit path. The local `stack_trace_print()` calls `printk()` once per
  saved frame. With synchronous legacy printing enabled,
  `vprintk_emit()` can call `console_trylock_spinning()` and
  `console_unlock()`. The replacement helpers record trace-buffer events
  without making that console-flush call. [v7.3.6 printk implementation]
  (https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree
  /kernel/printk/printk.c?h=v7.3.6#n2463)
- **2.4 Record:** The fix covers both callbacks and both kinds of
  output. The compatibility cost is specific: users who read probe hits
  from the kernel log must read tracefs, and scripts referring to the
  removed `use_trace` parameter need adjustment. The diff preserves
  `stackdump`, hit counting, and the entry handler’s return value.

### Phase 3 — Git history

- **3.1 Record:** `git blame`, the introducing diff, and tag ancestry
  identify `6ee64cc3020b` as the origin of both callback `pr_info()`
  calls and the printk-based stack dump. It first appeared in v5.18.
  Commit `c88dbbcd88c2` later added `use_trace`, defaulting to false.
  Both commits are ancestors of the local target.
- **3.2 Record:** There is no `Fixes` target to follow. The introducing
  commit was verified directly from blame and its diff.
- **3.3 Record:** Path-limited history shows later callback-signature
  updates, including `46bc08238856` and `762abbc0d09f`. The local
  sample’s C file is byte-for-byte identical to the candidate’s parent
  version. The candidate is patch 2 of a three-patch series.
- **3.4 Record:** `MAINTAINERS` lists Hiramatsu as a tracing and ftrace
  maintainer. Author-filtered history shows that he introduced the
  sample, added `use_trace`, and contributed subsequent fprobe fixes.
- **3.5 Record:** The preceding commit, `07038c33e791`, changes the
  kprobe samples and their separate Kconfig entry. The following
  documentation commit, `76a224e04a72`, supplies no code dependency. The
  local headers, exported helpers, and standalone build confirm that
  neither sibling is required.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c df87101f8160` matched the patch by exact
  patch ID. `-a` found one revision, v1. The saved 11-message thread
  contains a substantive qualification: Steven Rostedt questioned
  whether printk still posed this risk, and John Ogness confirmed that
  it does when a legacy console is registered. Petr Mladek questioned
  how broadly to recommend `trace_printk()` and said he would not block
  the series. Rostedt described the ring buffer’s recursion protection.
  The thread contains no formal NAK or stable nomination. [Ogness’s expl
  anation](https://lore.kernel.org/all/871p9251ve.fsf@jogness.linutronix
  .de/) · [Mladek’s
  review](https://lore.kernel.org/all/aunBcxXXNhXDd-U5@pathway.suse.cz/)
  · [Rostedt’s reply](https://lore.kernel.org/all/20261103090901.0b5957e
  9@gandalf.local.home/)
- **4.2 Record:** `b4 dig -w` confirmed that Rostedt and the `linux-
  kernel`, `linux-trace-kernel`, and `linux-doc` lists received the
  patch. The substantive review was on the cover-letter thread. No
  independent test was reported there.
- **4.3 Record:** `b4 mbox` recovered Tiezhu Yang’s 2023 report. One
  reporter observed a hang in the **kprobe** sample. The cover letter
  identifies it as related. It does not establish an observed failure in
  the fprobe sample or an affected-user count for this tree. [Original
  bug report](https://lore.kernel.org/all/d179086d-78d8-d0e3-e113-
  9072cffa55f4@loongson.cn/)
- **4.4 Record:** The cover letter and Git diffs agree on the series
  order: kprobe sample fix, fprobe sample fix, then documentation. Each
  addresses a separate deliverable. [Series cover letter](https://lore.k
  ernel.org/all/179360345418.115681.193455787480210412.stgit@devnote2/)
- **4.5 Record:** Separate stable-list discussion is **unverified**.
  Direct archive requests returned HTTP 403, including a retry, and b4’s
  stable-list searches returned HTTP 503. Web search found no
  independent stable discussion. These results carry no weight in the
  verdict.

### Phase 5 — Code semantics

- **5.1 Record:** Hunk inspection identified the two sample callbacks
  and their shared stack helper. Semcode was unavailable, so I traced
  the functions using targeted source searches.
- **5.2 Record:** `fprobe_init()` installs both callbacks. For this
  sample, function-graph dispatch calls `fprobe_fgraph_entry()`, which
  invokes the registered entry handler through `__fprobe_handler()`.
  `fprobe_return()` invokes the registered exit handler. Both graph
  dispatch paths take the ftrace recursion guard, which disables
  preemption. [v7.3.6 fprobe dispatch](https://git.kernel.org/pub/scm/li
  nux/kernel/git/stable/linux.git/tree/kernel/trace/fprobe.c?h=v7.3.6#n5
  59) · [Function-graph dispatch](https://git.kernel.org/pub/scm/linux/k
  ernel/git/stable/linux.git/tree/kernel/trace/fgraph.c?h=v7.3.6#n659)
- **5.3 Record:** Before the fix, either callback could reach printk
  directly through `pr_info()` or indirectly through `show_backtrace()`.
  After the fix, object disassembly shows both callbacks call
  `__trace_bprintk` and conditionally call `trace_dump_stack`. The local
  implementations record `TRACE_BPRINT` and stack events in the tracing
  buffer.
- **5.4 Record:** The default probed symbol is `kernel_clone`. The local
  `fork`, `clone`, and `clone3` implementations call it, so ordinary
  process creation can execute the callbacks after the module is loaded.
  This establishes callback reachability. A deadlock additionally
  requires a conflicting lock context.
- **5.5 Record:** Targeted searches found the same callback-level
  `pr_info()` pattern in the local kprobe and kretprobe samples. Patch 1
  addresses those independently.

### Phase 6 — Local applicability

- **6.1 Record:** At the start of review, `git describe HEAD` returned
  **v7.3.6**, SHA **`1a0388846138`**, and the Makefile independently
  reported 7.3.6. The shared checkout moved during review, so I pinned
  the decisive source, ancestry, application, and build checks to that
  original commit. Its sample contains both vulnerable output paths.
- **6.2 Record:** `git apply --check` and actual application of the
  normal upstream diff succeeded on an isolated copy of the pinned
  source. The patched C file’s blob matched upstream exactly. The
  **20-line-context diff in the question** fails only because it
  includes patch 1’s neighboring `SAMPLE_KPROBES` line. The upstream
  commit applies without any code adjustment. Local Kconfig also shows
  that fprobe’s function-tracing dependencies already bring in
  `EVENT_TRACING`.
- **6.3 Record:** Path-limited history found the older `use_trace`
  change. Direct inspection confirmed it still leaves stack dumping on
  printk. There is no equivalent complete fix in the pinned source.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for exposure. The modified runtime code
  belongs to an optional tracing sample module. The lock it can
  encounter belongs to kernel infrastructure.
- **7.2 Record:** The last 20 path-limited fprobe changes show active
  core maintenance, including registration, RCU, and function-graph
  fixes. The sample’s own history shows its last C changes before this
  candidate were callback-signature updates.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is configuration- and module-specific. The
  sample must be built and loaded. The local module-loading path checks
  `CAP_SYS_MODULE`.
- **8.2 Record:** Once an administrator loads the sample, an
  unprivileged process can hit the default probe through process
  creation. The hazardous case requires synchronous legacy-console
  printing and an overlapping lock dependency. The code and review
  establish that possibility. Its frequency and an unprivileged trigger
  for the deadlock itself are unverified.
- **8.3 Record:** **CRITICAL when triggered**: a kernel deadlock can
  hang the system. The local printk flushing logic and the printk review
  support this assessment. No live fprobe deadlock was reproduced in
  this investigation.
- **8.4 Record:** The benefit is substantial for users of the affected
  sample, with narrow overall exposure. Regression risk is low and
  concentrated in the documented output destination and removed
  parameter. Preventing a kernel hang outweighs that compatibility cost.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the reachable local
  printk paths, the printk reviewer’s confirmation of the legacy-console
  condition, clean application, and focused testing. The costs are the
  changed output destination and removed parameter. The unverified items
  are live-kernel behavior under lock contention, incident frequency,
  and separate stable-list discussion.
- **9.2 Record:** I checked the local stable rules and tested an x86-64
  configuration with `CONFIG_FPROBE=y`, `CONFIG_EVENT_TRACING=y`, and
  `CONFIG_SAMPLE_FPROBE=m`. After supplying the scheduler headers needed
  by the isolated build, Kbuild compiled `fprobe_example.o`. A userspace
  harness exercised the compiled callbacks with stand-ins for the trace
  helpers. It verified entry and exit logging, two stack calls with
  `stackdump` enabled, zero with it disabled, the hit count, and the
  entry return value. The harness required kernel-compatible calling
  conventions. Its result covers callback behavior only. [Local
  release’s stable rules](https://git.kernel.org/pub/scm/linux/kernel/gi
  t/stable/linux.git/tree/Documentation/process/stable-kernel-
  rules.rst?h=v7.3.6)

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Source review, successful object
build, disassembly, and isolated callback test |
| Fixes a real user-affecting bug | PASS | Both local callbacks can
enter synchronous legacy-console printing |
| Important issue | PASS | Conflicting locks can hang the kernel |
| Small and contained | PASS | +11/−40 across one sample and its Kconfig
entry |
| No new feature or API | PASS | Uses existing tracing helpers and
removes one sample parameter |
| Applies to the local tree | PASS | Normal upstream diff applied
cleanly to the pinned v7.3.6 source |

- **9.3 Record:** No exception category is needed. The Kconfig and
  comment edits accompany the runtime deadlock fix.
- **9.4 Record:** Backport the upstream commit unchanged to the reviewed
  v7.3.6 tree.

**YES**

 samples/Kconfig                 |  2 +-
 samples/fprobe/fprobe_example.c | 49 +++++++--------------------------
 2 files changed, 11 insertions(+), 40 deletions(-)

diff --git a/samples/Kconfig b/samples/Kconfig
index a75e8e78330da..347eaceb158e2 100644
--- a/samples/Kconfig
+++ b/samples/Kconfig
@@ -88,7 +88,7 @@ config SAMPLE_HW_BREAKPOINT
 
 config SAMPLE_FPROBE
 	tristate "Build fprobe examples -- loadable modules only"
-	depends on FPROBE && m
+	depends on FPROBE && EVENT_TRACING && m
 	help
 	  This builds a fprobe example module. This module has an option 'symbol'.
 	  You can specify a probed symbol or symbols separated with ','.
diff --git a/samples/fprobe/fprobe_example.c b/samples/fprobe/fprobe_example.c
index bfe98ce826f3a..3b94839b3199a 100644
--- a/samples/fprobe/fprobe_example.c
+++ b/samples/fprobe/fprobe_example.c
@@ -1,12 +1,12 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
  * Here's a sample kernel module showing the use of fprobe to dump a
- * stack trace and selected registers when kernel_clone() is called.
+ * stack trace and function entry/exit when kernel_clone() is called.
  *
- * For more information on theory of operation of kprobes, see
- * Documentation/trace/kprobes.rst
+ * For more information on theory of operation of fprobe, see
+ * Documentation/trace/fprobe.rst
  *
- * You will see the trace data in /var/log/messages and on the console
+ * You will see the trace data in /sys/kernel/tracing/trace
  * whenever kernel_clone() is invoked to create a new process.
  */
 
@@ -15,10 +15,9 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/fprobe.h>
-#include <linux/sched/debug.h>
 #include <linux/slab.h>
+#include <linux/trace_printk.h>
 
-#define BACKTRACE_DEPTH 16
 #define MAX_SYMBOL_LEN 4096
 static struct fprobe sample_probe;
 static unsigned long nhit;
@@ -35,34 +34,14 @@ static bool stackdump = true;
 module_param(stackdump, bool, 0644);
 MODULE_PARM_DESC(stackdump, "Enable stackdump.");
 
-static bool use_trace = false;
-module_param(use_trace, bool, 0644);
-MODULE_PARM_DESC(use_trace, "Use trace_printk instead of printk. This is only for debugging.");
-
-static void show_backtrace(void)
-{
-	unsigned long stacks[BACKTRACE_DEPTH];
-	unsigned int len;
-
-	len = stack_trace_save(stacks, BACKTRACE_DEPTH, 2);
-	stack_trace_print(stacks, len, 24);
-}
-
 static int sample_entry_handler(struct fprobe *fp, unsigned long ip,
 				unsigned long ret_ip,
 				struct ftrace_regs *fregs, void *data)
 {
-	if (use_trace)
-		/*
-		 * This is just an example, no kernel code should call
-		 * trace_printk() except when actively debugging.
-		 */
-		trace_printk("Enter <%pS> ip = 0x%p\n", (void *)ip, (void *)ip);
-	else
-		pr_info("Enter <%pS> ip = 0x%p\n", (void *)ip, (void *)ip);
+	trace_printk("Enter <%pS> ip = 0x%p\n", (void *)ip, (void *)ip);
 	nhit++;
 	if (stackdump)
-		show_backtrace();
+		trace_dump_stack(0);
 	return 0;
 }
 
@@ -72,19 +51,11 @@ static void sample_exit_handler(struct fprobe *fp, unsigned long ip,
 {
 	unsigned long rip = ret_ip;
 
-	if (use_trace)
-		/*
-		 * This is just an example, no kernel code should call
-		 * trace_printk() except when actively debugging.
-		 */
-		trace_printk("Return from <%pS> ip = 0x%p to rip = 0x%p (%pS)\n",
-			(void *)ip, (void *)ip, (void *)rip, (void *)rip);
-	else
-		pr_info("Return from <%pS> ip = 0x%p to rip = 0x%p (%pS)\n",
-			(void *)ip, (void *)ip, (void *)rip, (void *)rip);
+	trace_printk("Return from <%pS> ip = 0x%p to rip = 0x%p (%pS)\n",
+		     (void *)ip, (void *)ip, (void *)rip, (void *)rip);
 	nhit++;
 	if (stackdump)
-		show_backtrace();
+		trace_dump_stack(0);
 }
 
 static int __init fprobe_init(void)
-- 
2.53.0

