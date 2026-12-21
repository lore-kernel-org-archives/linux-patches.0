Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875144;
	b=kNWBVcrAM67yEfuvfuEyJ6lf/gyE8ChWY5p3UVu2U+XSPFAhgMCQ91WsL0bJjVUTfORl
	 8d5Uplw4vWfwinAIc9nMN2hISD+rJJmcUylmb5CryGQwCq2yWLT24UI2iAUs5LQNEZm5y
	 yRoHVzCsDKOLwsAlxG3rZ0JYL/UoEIcZuo6njDdTDuGWbp6Ry/ocaVRxlL3gRKrCcydrC
	 nAnqmkD/ajnBaY15XdL3XULF8YtZ/2TKl6aA5MjibFzbN8oYFbU643ls0IHtSaHl0XwTk
	 mah+xW3AEWLWwTqZ8hqA8/XNuLDXOvQSZeaBySupat+cla910rOJT+YfIC5ZP0McGHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875144;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=q/ke+Az2AKZ62JMxusK3x0VyGqZ9ZyopN2i4pdSwOAs=;
	b=zGVroiBwnShthwAaYXLP3gAXbx5NYi9nqyrowcUrBGhPE+4pcxXcDT5cMvJW/GlnTiaF
	 yDPrbS9mRY65NCHZ4/BLgOpmMYjqxnOkDShk1tL9T5ShzshJ5OxaQRHFceYRT7bIDgFii
	 XdlJH+S5dFDMEv3bz0Dx5M75XVKiUxkR2VX8e1A2ICiCwhIMoPx1ddX0va37/x5SLD3jK
	 HC8ruKfxTuYiBcR3B8UO1x5Ib3lexnVAwt0G8ztAtRNdhLhu8Az5RtM6xLvNo0cB2C5m5
	 ppz/ULuivaDCIXehy4qB4x9TzgGqeQp9qTAiskepwOcyY8OnChjAzjMrhSbpL6YTgrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xl/qE7cJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C726D608A24D;
	Mon, 21 Dec 2026 17:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xl/qE7cJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06781F000DA;
	Mon, 21 Dec 2026 17:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875144;
	bh=q/ke+Az2AKZ62JMxusK3x0VyGqZ9ZyopN2i4pdSwOAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xl/qE7cJb+TgW9xnosD1lR2odPOe2Mt/Ya8P0YamZdKKF06rvgSek8TC61VSJstah
	 KdgW2lzEayaCnKQWDq8DEcNKtZR+MkpS/bPi+0i+C8/k3YX8M5CqzMIk1q+bYU6oe7
	 YepZvzzV48bKS/CSx7HrtyQ1/IhII2U1cEWmSBkOvmG8HifKsQ6sI3+gPElWYXwGXN
	 hbj5lft6t1v0f3DLDdxBfdymKG+4Y2ZZGVCzSFwBrJXo8AaZJ1FlxlqeXFk9Ng4uXw
	 yPKJlYbSDlD3efMJD+/qxyJ0k5nZMiquSFyDw1wcdR/5KHx06TTrDyoH0FsEbS+oNa
	 fV226GetrGGfw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Sasha Levin <sashal@kernel.org>,
	naveen.n.rao@linux.ibm.com,
	anil.s.keshavamurthy@intel.com,
	davem@davemloft.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] samples/kprobes: Use trace_printk() in probe handlers
Date: Mon, 21 Dec 2026 12:06:21 -0500
Message-ID: <20261221171316.1184659-1066-sashal@kernel.org>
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

[ Upstream commit 07038c33e791e80c6422c26211fcb9c751439f34 ]

Probe handlers execute in atomic/non-preemptible contexts. Furthermore,
unless hit via an unoptimized breakpoint on certain architectures,
they do not run with in_nmi() set (e.g. jump-optimized kprobes,
ftrace-based kprobes, or kretprobe return handlers). Calling printk()
from probe handlers can directly attempt to acquire console and
scheduler locks (via console_unlock()), risking a deadlock if the
probed context or interrupted code already holds one of those locks.

Replace printk() (pr_info) in handler_pre(), handler_post(), and
ret_handler() with trace_printk(), and update the comments to direct
users to /sys/kernel/tracing/trace. Also update the stack backtrace
comment in kprobe_example to reference trace_dump_stack(0).

Also fix a minor format string typo ("p->addr," -> "p->addr =") in the
S390 pre and post handlers while touching those lines.

Additionally, update CONFIG_SAMPLE_KPROBES in samples/Kconfig to
depend on EVENT_TRACING so that the tracing subsystem is enabled
when building the samples.

Link: https://lore.kernel.org/all/179360346488.115681.12990812332058260390.stgit@devnote2/

Reported-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Closes: https://lore.kernel.org/all/d179086d-78d8-d0e3-e113-9072cffa55f4@loongson.cn/
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `07038c33e791` to the checked-out Linux v7.3.6 tree
(`1a0388846138`).** With a legacy console registered, a sample probe
handler can enter synchronous console printing while the probed context
holds a lock that printing needs. The patch removes that deadlock path
from all three handlers. It applies cleanly, and both patched x86-64
sample objects compiled. Disassembly confirmed that each handler calls
the tracing backend.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `samples/kprobes`. Action verb `Use`. The
  stated intent is to send probe-handler diagnostics to the tracing ring
  buffer.
- **1.2 Record:** The four trailers are `Link:` to the patch submission,
  `Reported-by: Tiezhu Yang <yangtiezhu@loongson.cn>`, `Closes:` to
  Yang’s report, and `Signed-off-by: Masami Hiramatsu (Google)
  <mhiramat@kernel.org>`. The commit has no `Fixes:`, `Tested-by:`,
  `Reviewed-by:`, `Acked-by:`, or stable `Cc:` trailer. [Patch submissio
  n](https://lore.kernel.org/all/179360346488.115681.1299081233205826039
  0.stgit@devnote2/) · [Original report](https://lore.kernel.org/all/d17
  9086d-78d8-d0e3-e113-9072cffa55f4@loongson.cn/)
- **1.3 Record:** The stated failure is a possible kernel deadlock.
  Disabling preemption in a handler does not by itself defer legacy
  console printing. The commit gives no affected kernel version, crash
  trace, or frequency estimate.
- **1.4 Record:** This is an explicit locking fix despite the neutral
  subject verb. The changed output destination is how the fix removes
  synchronous console work from the handlers.

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 | `samples/Kconfig` +1/−1, `kprobe_example.c` +35/−34,
`kretprobe_example.c` +5/−5. Total +41/−40 across three files. The three
modified functions are `handler_pre()`, `handler_post()`, and
`ret_handler()`. |
| 2.2 | Kconfig adds `EVENT_TRACING` to `SAMPLE_KPROBES`.
`SAMPLE_KRETPROBES` inherits it. Both C files include
`linux/trace_printk.h` and direct readers to
`/sys/kernel/tracing/trace`. The pre- and post-handlers switch all eight
architecture branches to `trace_printk()`. The return handler switches
its result-and-duration message. The s390 labels and the commented
stack-dump suggestion are corrected. |
| 2.3 | The bug category is lock recursion or lock-order deadlock in a
normal probe-hit path. The patch records the diagnostic through the
tracing backend, removing the handler’s call into legacy console
flushing. |
| 2.4 | The fix preserves the register arguments, return value, and
duration calculation. The observable changes are the tracefs output
destination and the tracing requirement to build the samples.
Registration and teardown still use ordinary kernel logging. |

### Phase 3 — Git history

- **3.1 Record:** Commit `804defea1c02` introduced the buildable modules
  under `samples/kprobes` with `printk()` in the handlers. They are
  present in v2.6.25. Blame attributes most current pre/post format
  lines to `db1ea668843e`, the LoongArch lines to `a6484baa3b02`, and
  the return-format line to `57c24b214043`. The underlying logging
  pattern predates those edits.
- **3.2 Record:** There is no `Fixes:` target. Ancestry checks confirmed
  that all four commits identified above are in the local target.
- **3.3 Record:** Recent sample history includes module descriptions, a
  typo fix, LoongArch support, and a registration-error fix. None
  replaced handler logging. The candidate is patch 1 of 3.
- **3.4 Record:** `MAINTAINERS` lists Hiramatsu as a kprobes and tracing
  maintainer. His local history includes kprobe optimizer, blacklist,
  and registration fixes. His two companion commits address the fprobe
  sample and documentation.
- **3.5 Record:** The trace header, GPL-exported backend, and Kconfig
  symbol exist in v7.3.6. Neither companion patch supplies a
  prerequisite.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the committed patch by patch ID. It
  found one revision, v1, posted November 2, 2026. Steven Rostedt
  questioned whether modern `printk()` still posed a risk. John Ogness
  confirmed that the risk remains with a registered legacy console. Petr
  Mladek raised a tracing-recursion concern and accepted that the series
  addressed real problems. Rostedt explained the ring buffer’s recursion
  protection. The retrieved thread contains no NAK or stable nomination
  for this patch. [Ogness’s confirmation](https://lore.kernel.org/all/87
  1p9251ve.fsf@jogness.linutronix.de/) · [Mladek’s
  review](https://lore.kernel.org/all/aunBcxXXNhXDd-U5@pathway.suse.cz/)
  · [Rostedt’s reply](https://lore.kernel.org/all/20261103090901.0b5957e
  9@gandalf.local.home/)
- **4.2 Record:** `b4 dig -w` confirmed the original distribution
  included kprobes maintainers Naveen N. Rao and David S. Miller,
  tracing maintainer Rostedt, reporter Yang, and the kernel, tracing,
  and documentation lists. No formal review or test trailer resulted. [S
  ubmission](https://lore.kernel.org/all/179360346488.115681.12990812332
  058260390.stgit@devnote2/)
- **4.3 Record:** Yang reported an actual x86-64 hang involving `memcpy`
  on Linux 5.7. In the local tree, x86-64 `memcpy` is in
  `.noinstr.text`, which kprobes blacklists. Hiramatsu also
  distinguished the old report from his legacy-console analysis. The
  report establishes one affected reporter for the historical hang. A
  v7.3.6 occurrence of the candidate’s exact deadlock remains
  unverified. [Original report](https://lore.kernel.org/all/d179086d-
  78d8-d0e3-e113-9072cffa55f4@loongson.cn/) · [Hiramatsu’s cover letter]
  (https://lore.kernel.org/all/179360345418.115681.193455787480210412.st
  git@devnote2/)
- **4.4 Record:** Patch 2 changes `samples/fprobe`. Patch 3 documents
  safe logging in probe handlers. Patch 1 builds independently. [Series
  overview](https://lore.kernel.org/all/179360345418.115681.193455787480
  210412.stgit@devnote2/)
- **4.5 Record:** Targeted stable-archive searches found no nomination
  or objection specific to this change. The older report thread
  discussed backporting protection for `memcpy`, a different change.
  [Historical stable discussion](https://lore.kernel.org/all/20230114224
  558.63bc010f06f67e2e534db9fe@kernel.org/)

### Phase 5 — Code semantics

- **5.1 Record:** The affected callbacks are `handler_pre()`,
  `handler_post()`, and `ret_handler()`.
- **5.2 Record:** `kprobe_init()` registers the pre/post pair. The x86
  ftrace backend can dispatch both with preemption disabled. The
  sample’s post-handler rules out **jump** optimization. The x86 kernel-
  mode INT3 path enters NMI context, where legacy printing is deferred.
  For return probes, the rethook and kretprobe trampoline
  implementations dispatch `rp->handler`. [x86 ftrace
  dispatch](/home/sasha/linux-cve/arch/x86/kernel/kprobes/ftrace.c:16) ·
  [Optimization check](/home/sasha/linux-cve/kernel/kprobes.c:764)
- **5.3 Record:** In v7.3.6, ordinary `pr_info()` can reach
  `vprintk_emit()`, `console_trylock_spinning()`, and `console_unlock()`
  when direct legacy flushing is active. Releasing the console semaphore
  can wake a waiter and enter scheduler locking. The patched constant-
  format calls reach `__trace_bprintk()` and the tracing buffer.
  [Console selection](/home/sasha/linux-
  cve/kernel/printk/internal.h:194) · [Direct flush](/home/sasha/linux-
  cve/kernel/printk/printk.c:2463) · [Tracing
  backend](/home/sasha/linux-cve/kernel/trace/trace_printk.c:607)
- **5.4 Record:** Both samples default to `kernel_clone`. Ordinary
  process creation reaches that function after a privileged user loads
  the module. This verifies handler reachability. A deadlock
  additionally requires the relevant console mode and conflicting lock
  context. [Process creation](/home/sasha/linux-cve/kernel/fork.c:2884)
  · [Module-load permission check](/home/sasha/linux-
  cve/kernel/module/main.c:3223)
- **5.5 Record:** The sibling fprobe sample already offers
  `trace_printk()` for callback output alongside `pr_info()`. Its
  separate series patch converts that sample. [Local fprobe
  example](/home/sasha/linux-cve/samples/fprobe/fprobe_example.c:58)

### Phase 6 — Local applicability

- **6.1 Record:** Both local sample C files match the candidate’s parent
  blobs exactly. All 17 source-level handler logging sites are present.
  The checkout briefly moved during the investigation, so I repeated the
  applicability check against an index pinned to `1a0388846138`. The
  checkout returned to v7.3.6 before the final build.
- **6.2 Record:** The complete upstream diff passed `git apply --check`
  against that pinned index. The Kconfig divergence concerns an
  unrelated Landlock sample. No backport edits are needed. Kbuild
  compiled both patched x86-64 objects, and disassembly showed
  `__trace_bprintk` in all three callbacks.
- **6.3 Record:** The target still has the original `pr_info()` calls.
  The existing `.noinstr.text` blacklist addresses the historical x86
  `memcpy` case. It leaves the legacy-console path available at
  permitted probe sites.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this patch’s exposure. It changes
  two optional sample modules and their build dependency. The console
  and scheduler are involved in the failure path.
- **7.2 Record:** The most recent local change under `samples/kprobes`
  was a June 2024 module-description update. Core kprobes continued
  receiving fixes in 2026, including optimizer and blacklist changes.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is configuration-specific. It requires sample
  support and a loaded affected module. The workspace build
  configuration has `CONFIG_SAMPLES` disabled, so I explicitly requested
  both sample object targets for compile verification.
- **8.2 Record:** A hang requires a probe hit in a context where legacy
  printing can run directly and encounter a conflicting lock. An
  unprivileged process can hit the default probe after an administrator
  loads it. The frequency of the dangerous lock overlap is unknown.
- **8.3 Record:** **CRITICAL if triggered.** The potential outcome is a
  kernel deadlock. The maintainer discussion and local lock path
  establish the hazard. No runtime hang on v7.3.6 was verified.
- **8.4 Record:** Benefit is high for the exposed configurations.
  Regression risk is low and concentrated in how sample users collect
  output. Users relying on kernel-log capture must read tracefs, and
  configurations without event tracing lose these sample build options.

### Phase 9 — Synthesis

- **9.1 Record:** The evidence for backporting is the confirmed legacy-
  console hazard, the matching local call path, clean applicability,
  independent build, and verified callback call targets. The
  counterweights are limited exposure, a diagnostic destination change,
  and patch length. Runtime effectiveness on v7.3.6, trigger frequency,
  and non-x86 builds remain unverified.
- **9.2 Record:** The six requested stable checks are below. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Source inspection, x86-64
compilation, and object-code checks verify removal of the console call
from each handler. Testing was build-level. |
| Fixes a real user-affecting bug | PASS | A registered legacy console
permits synchronous printing from these callbacks. The review confirms
the resulting lock hazard. |
| Important issue | PASS | A conflicting lock can hang the kernel. |
| Small and contained | FAIL on literal length | The three files contain
81 changed lines and 159 hunk-body lines with standard context,
exceeding the documented 100-line limit with context. Most of the diff
repeats the same change across architecture branches. |
| No new features or APIs | PASS | Uses an existing tracing API and an
existing configuration symbol. |
| Applies to the local tree | PASS | The full patch passed the pinned-
index applicability check, and both patched sample objects compiled. |

- **9.3 Record:** No device-ID, quirk, device-tree, build-fix, or
  documentation-only exception applies.
- **9.4 Record:** The deadlock risk warrants the backport on technical
  merit. The repeated architecture-specific edits account for the
  length, and the fix is confined to the sample modules.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `git describe HEAD`, the Makefile version, and the commit
object. A path-limited search of `origin/master` located `07038c33e791`.
Read its complete message and trailers. The matching project directory
had no memory index. |
| 2 | Used `git show --numstat`, read all diff hunks and both complete
sample files, and counted standard-context hunk lines. Confirmed
+41/−40, three callbacks, and 159 lines including context. |
| 3 | Ran targeted blame, path-limited file and author histories,
historical tag inspection, and `merge-base --is-ancestor` checks.
Confirmed the origin of the sample logging, subsequent edits, and
maintainer attribution. |
| 4 | Ran `b4 dig` with its default, `-a`, `-w`, and `-m` forms. Read
the 11-message series and the 10-message reporter thread. Direct web
fetches failed, including HTTP 403 responses. `b4` recovered both
threads. Stable-specific archive queries returned no relevant match. |
| 5 | Semcode was unavailable. Used source search and function-body
inspection to trace registration, dispatch, process creation, console
flushing, semaphore wakeup, and trace recording. Checked the x86
breakpoint and ftrace distinction and the sibling fprobe sample. |
| 6 | Compared local and upstream-parent blobs, checked the reflog, and
ran `git apply --cached --check` on the pinned target. Applied the patch
to temporary copies, built both objects with v7.3.6 checked before and
after, and inspected relocations with `objdump -dr`. The reviewed
workspace files were clean afterward. |
| 7 | Checked `MAINTAINERS` and the last 20 path-limited commits for the
samples and kprobe core. |
| 8 | Checked the sample Kconfig and Makefile, workspace configuration,
module permission gate, `kernel_clone` callers, NMI deferral checks, and
direct legacy-console branch. These establish conditional reachability
and severity. |
| 9 | Compared the evidence with the checked-out stable rules. No
matching runnable v7.3.6 image was present in the checkout or `/boot`.
Runtime behavior, incidence, and non-x86 builds remain unverified. |

**YES**

 samples/Kconfig                     |  2 +-
 samples/kprobes/kprobe_example.c    | 69 +++++++++++++++--------------
 samples/kprobes/kretprobe_example.c | 10 ++---
 3 files changed, 41 insertions(+), 40 deletions(-)

diff --git a/samples/Kconfig b/samples/Kconfig
index 347eaceb158e2..cd140dc1981b1 100644
--- a/samples/Kconfig
+++ b/samples/Kconfig
@@ -71,7 +71,7 @@ config SAMPLE_KOBJECT
 
 config SAMPLE_KPROBES
 	tristate "Build kprobes examples -- loadable modules only"
-	depends on KPROBES && m
+	depends on KPROBES && EVENT_TRACING && m
 	help
 	  This build several kprobes example modules.
 
diff --git a/samples/kprobes/kprobe_example.c b/samples/kprobes/kprobe_example.c
index 53ec6c8b8c40d..0f516a2b04be0 100644
--- a/samples/kprobes/kprobe_example.c
+++ b/samples/kprobes/kprobe_example.c
@@ -6,7 +6,7 @@
  * For more information on theory of operation of kprobes, see
  * Documentation/trace/kprobes.rst
  *
- * You will see the trace data in /var/log/messages and on the console
+ * You will see the trace data in /sys/kernel/tracing/trace
  * whenever kernel_clone() is invoked to create a new process.
  */
 
@@ -15,6 +15,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/kprobes.h>
+#include <linux/trace_printk.h>
 
 static char symbol[KSYM_NAME_LEN] = "kernel_clone";
 module_param_string(symbol, symbol, KSYM_NAME_LEN, 0644);
@@ -28,39 +29,39 @@ static struct kprobe kp = {
 static int __kprobes handler_pre(struct kprobe *p, struct pt_regs *regs)
 {
 #ifdef CONFIG_X86
-	pr_info("<%s> p->addr = 0x%p, ip = %lx, flags = 0x%lx\n",
-		p->symbol_name, p->addr, regs->ip, regs->flags);
+	trace_printk("<%s> p->addr = 0x%p, ip = %lx, flags = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->ip, regs->flags);
 #endif
 #ifdef CONFIG_PPC
-	pr_info("<%s> p->addr = 0x%p, nip = 0x%lx, msr = 0x%lx\n",
-		p->symbol_name, p->addr, regs->nip, regs->msr);
+	trace_printk("<%s> p->addr = 0x%p, nip = 0x%lx, msr = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->nip, regs->msr);
 #endif
 #ifdef CONFIG_MIPS
-	pr_info("<%s> p->addr = 0x%p, epc = 0x%lx, status = 0x%lx\n",
-		p->symbol_name, p->addr, regs->cp0_epc, regs->cp0_status);
+	trace_printk("<%s> p->addr = 0x%p, epc = 0x%lx, status = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->cp0_epc, regs->cp0_status);
 #endif
 #ifdef CONFIG_ARM64
-	pr_info("<%s> p->addr = 0x%p, pc = 0x%lx, pstate = 0x%lx\n",
-		p->symbol_name, p->addr, (long)regs->pc, (long)regs->pstate);
+	trace_printk("<%s> p->addr = 0x%p, pc = 0x%lx, pstate = 0x%lx\n",
+		     p->symbol_name, p->addr, (long)regs->pc, (long)regs->pstate);
 #endif
 #ifdef CONFIG_ARM
-	pr_info("<%s> p->addr = 0x%p, pc = 0x%lx, cpsr = 0x%lx\n",
-		p->symbol_name, p->addr, (long)regs->ARM_pc, (long)regs->ARM_cpsr);
+	trace_printk("<%s> p->addr = 0x%p, pc = 0x%lx, cpsr = 0x%lx\n",
+		     p->symbol_name, p->addr, (long)regs->ARM_pc, (long)regs->ARM_cpsr);
 #endif
 #ifdef CONFIG_RISCV
-	pr_info("<%s> p->addr = 0x%p, pc = 0x%lx, status = 0x%lx\n",
-		p->symbol_name, p->addr, regs->epc, regs->status);
+	trace_printk("<%s> p->addr = 0x%p, pc = 0x%lx, status = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->epc, regs->status);
 #endif
 #ifdef CONFIG_S390
-	pr_info("<%s> p->addr, 0x%p, ip = 0x%lx, flags = 0x%lx\n",
-		p->symbol_name, p->addr, regs->psw.addr, regs->flags);
+	trace_printk("<%s> p->addr = 0x%p, ip = 0x%lx, flags = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->psw.addr, regs->flags);
 #endif
 #ifdef CONFIG_LOONGARCH
-	pr_info("<%s> p->addr = 0x%p, era = 0x%lx, estat = 0x%lx\n",
-		p->symbol_name, p->addr, regs->csr_era, regs->csr_estat);
+	trace_printk("<%s> p->addr = 0x%p, era = 0x%lx, estat = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->csr_era, regs->csr_estat);
 #endif
 
-	/* A dump_stack() here will give a stack backtrace */
+	/* A trace_dump_stack(0) here will give a stack backtrace */
 	return 0;
 }
 
@@ -69,36 +70,36 @@ static void __kprobes handler_post(struct kprobe *p, struct pt_regs *regs,
 				unsigned long flags)
 {
 #ifdef CONFIG_X86
-	pr_info("<%s> p->addr = 0x%p, flags = 0x%lx\n",
-		p->symbol_name, p->addr, regs->flags);
+	trace_printk("<%s> p->addr = 0x%p, flags = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->flags);
 #endif
 #ifdef CONFIG_PPC
-	pr_info("<%s> p->addr = 0x%p, msr = 0x%lx\n",
-		p->symbol_name, p->addr, regs->msr);
+	trace_printk("<%s> p->addr = 0x%p, msr = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->msr);
 #endif
 #ifdef CONFIG_MIPS
-	pr_info("<%s> p->addr = 0x%p, status = 0x%lx\n",
-		p->symbol_name, p->addr, regs->cp0_status);
+	trace_printk("<%s> p->addr = 0x%p, status = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->cp0_status);
 #endif
 #ifdef CONFIG_ARM64
-	pr_info("<%s> p->addr = 0x%p, pstate = 0x%lx\n",
-		p->symbol_name, p->addr, (long)regs->pstate);
+	trace_printk("<%s> p->addr = 0x%p, pstate = 0x%lx\n",
+		     p->symbol_name, p->addr, (long)regs->pstate);
 #endif
 #ifdef CONFIG_ARM
-	pr_info("<%s> p->addr = 0x%p, cpsr = 0x%lx\n",
-		p->symbol_name, p->addr, (long)regs->ARM_cpsr);
+	trace_printk("<%s> p->addr = 0x%p, cpsr = 0x%lx\n",
+		     p->symbol_name, p->addr, (long)regs->ARM_cpsr);
 #endif
 #ifdef CONFIG_RISCV
-	pr_info("<%s> p->addr = 0x%p, status = 0x%lx\n",
-		p->symbol_name, p->addr, regs->status);
+	trace_printk("<%s> p->addr = 0x%p, status = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->status);
 #endif
 #ifdef CONFIG_S390
-	pr_info("<%s> p->addr, 0x%p, flags = 0x%lx\n",
-		p->symbol_name, p->addr, regs->flags);
+	trace_printk("<%s> p->addr = 0x%p, flags = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->flags);
 #endif
 #ifdef CONFIG_LOONGARCH
-	pr_info("<%s> p->addr = 0x%p, estat = 0x%lx\n",
-		p->symbol_name, p->addr, regs->csr_estat);
+	trace_printk("<%s> p->addr = 0x%p, estat = 0x%lx\n",
+		     p->symbol_name, p->addr, regs->csr_estat);
 #endif
 }
 
diff --git a/samples/kprobes/kretprobe_example.c b/samples/kprobes/kretprobe_example.c
index 65d6dcafd742e..9dd5cf9a7432b 100644
--- a/samples/kprobes/kretprobe_example.c
+++ b/samples/kprobes/kretprobe_example.c
@@ -14,9 +14,8 @@
  * Documentation/trace/kprobes.rst
  *
  * Build and insert the kernel module as done in the kprobe example.
- * You will see the trace data in /var/log/messages and on the console
- * whenever the probed function returns. (Some messages may be suppressed
- * if syslogd is configured to eliminate duplicate messages.)
+ * You will see the trace data in /sys/kernel/tracing/trace
+ * whenever the probed function returns.
  */
 
 #include <linux/kernel.h>
@@ -24,6 +23,7 @@
 #include <linux/kprobes.h>
 #include <linux/ktime.h>
 #include <linux/sched.h>
+#include <linux/trace_printk.h>
 
 static char func_name[KSYM_NAME_LEN] = "kernel_clone";
 module_param_string(func, func_name, KSYM_NAME_LEN, 0644);
@@ -63,8 +63,8 @@ static int ret_handler(struct kretprobe_instance *ri, struct pt_regs *regs)
 
 	now = ktime_get();
 	delta = ktime_to_ns(ktime_sub(now, data->entry_stamp));
-	pr_info("%s returned %lu and took %lld ns to execute\n",
-			func_name, retval, (long long)delta);
+	trace_printk("%s returned %lu and took %lld ns to execute\n",
+		     func_name, retval, (long long)delta);
 	return 0;
 }
 NOKPROBE_SYMBOL(ret_handler);
-- 
2.53.0

