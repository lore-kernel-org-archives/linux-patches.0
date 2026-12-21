Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874438;
	b=BYne8WbgG62omfsjv8Cmviy0MqRLfIw9YhICbrRypecaJhyBpnh/TAu3zXX8ky5+KLzU
	 U6JfDgmhApZ6BkUEu+fY9rbtRAG2bSe4/jQxLA7fcBGxHjU0erjqrTGmBdcPUQnXiszbe
	 wq73PMX+M32DjjnxQHdk5XwF9d29r9OFiI4tjNWghcFh6Zf2XASlKaZ/DwaXVGIfvoDBf
	 eARS0XXnrkbtraPjFkpEwPpOBWXOk4/DpDncf+9MMFKoqDI7N6nHFMWCvvb9Pw67ZGWG3
	 mPO6WrbJ7lXucV5E873quR8NUP7DJUcnnHkE78/OMdL6lIqEMs7nbWlXDnsQiSRr5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ylq+92Blkc+pyPVlfJL/FMchqEqgRRz/1gmaZtRhi/0=;
	b=yZ7XOjowXKJXmPyJgpOj7TcWwAFjAd6j31/VybuLo5X9PYifDOD+P/JR4WOlt8dTT2pf
	 sxlpH9py5c1JU/ojxhp7a6kdwE4HKP9CNkA9XcCkuN+BDlFdz88xmF9yaCo5w7k2+XrK1
	 tDk/s7wLBr1gyiCRSdA//QjxWEsu4kxnctKj3J0b7YGB6IYxsmCyh+6jzSRZYjVysSNG0
	 T/AavjLBtXoG2UsLCPjufNMomZmbN84v33eZAhGqpysvMMNC5Dlif1klJ5ZZ4RC2L8lo0
	 8aB0ZDsAjWaM/Zu0cKzg5YC2QmzOW2sI4BlHvxwPG3+LvVr6AbC9FjRdNzNWFruA4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ajf2YWlO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7893160A6F57;
	Mon, 21 Dec 2026 17:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ajf2YWlO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238F71F000DC;
	Mon, 21 Dec 2026 17:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874438;
	bh=ylq+92Blkc+pyPVlfJL/FMchqEqgRRz/1gmaZtRhi/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ajf2YWlOiyye9F2vLNAvZbx3KWUhlu6kKrTvQEkNRp5D4LErpEVQL7gIJO+e/UTit
	 hkMsDF/30lukRYsC2yLVLmHAiCipqt7jZjXVB6X9Kpz/gz8Q5nyFpa5knz5702SLYS
	 KE0jGdkhnbnWtO1wsa2y04AmSNYrKPkaWhkcyR+BAOl/H7BA/AOzLPy6W+BDgZWQbi
	 KZhAA58WfxNRz4dhX9wTxSYREIgZuFT32W0L+oeDU1HHTmpjzoNviFTxri6HFuOmu5
	 RLzhO8/nKA1wRXhuhv24psRrjIHry8bOOtk1GQOTPdkf5+gFqs//KNwJQkrJqgB8Gg
	 6JneLwiX71ZJQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	rostedt@goodmis.org,
	corbet@lwn.net,
	naveen.n.rao@linux.ibm.com,
	anil.s.keshavamurthy@intel.com,
	davem@davemloft.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: trace: Warn against using printk() in probe handlers
Date: Mon, 21 Dec 2026 11:59:37 -0500
Message-ID: <20261221171316.1184659-662-sashal@kernel.org>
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

[ Upstream commit 76a224e04a723af1e2afc185fa0a4b82101f62dd ]

Probe handlers (kprobes, kretprobes, and fprobes) execute in atomic or
non-preemptible contexts. Because handlers do not run in NMI context
(especially when jump-optimized or ftrace-based), calling printk()
directly can attempt to synchronously acquire console driver locks or
scheduler locks (via console_unlock()), risking a deadlock if the probed
or interrupted context already holds those locks.

Document this restriction in both kprobes.rst and fprobe.rst, and
recommend using trace_printk() instead to safely log messages to the
ftrace buffer.

Link: https://lore.kernel.org/all/179360348516.115681.16358304979974648339.stgit@devnote2/

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `76a224e04a72` to the checked-out **v7.3.6** tree. Its kprobes
guide uses `printk()` inside a handler as an example, and its fprobe
guide omits the logging hazard. On this tree, a handler can
synchronously enter a legacy console driver and attempt to reacquire a
lock already held by the interrupted code. The patch gives probe authors
a debugging alternative, applies exactly, and changes only
documentation. [Local kprobes guide](/home/sasha/linux-
cve/Documentation/trace/kprobes.rst:565) · [Local console flushing
code](/home/sasha/linux-cve/kernel/printk/printk.c:2463) · [Printk
maintainer’s confirmation](https://lore.kernel.org/all/871p9251ve.fsf@jo
gness.linutronix.de/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `docs: trace`. Verb `Warn`. The stated intent
is to warn against console logging from probe handlers. |
| 1.2 Tags | `Signed-off-by: Masami Hiramatsu (Google)
<mhiramat@kernel.org>` and one `Link:` to the [original submission](http
s://lore.kernel.org/all/179360348516.115681.16358304979974648339.stgit@d
evnote2/). There are no other trailers, including `Fixes`, `Reported-
by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`. |
| 1.3 Body | The author describes a possible deadlock on console-driver
or scheduler locks when a handler calls `printk()`. The proposed remedy
is to use `trace_printk()` for debugging output. The message names no
affected release and provides no crash trace or reproducer. |
| 1.4 Hidden fix | The safety correction is explicit. The old kprobes
example illustrates nested-probe suppression but omits the independent
danger of re-entering console or scheduler locking. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `Documentation/trace/fprobe.rst` gains 5 lines.
`Documentation/trace/kprobes.rst` gains 9 and loses 2. Total **+14/−2**,
three hunks, zero functions modified. |
| 2.2 Hunk behavior | The fprobe hunk adds entry/exit callback logging
guidance. The first kprobes hunk changes the nested-probe example from
`printk()` to `trace_printk()`. The second adds the deadlock warning and
points readers to the trace buffer. |
| 2.3 Mechanism | The documentation addresses lock re-entry. Disabling
preemption does not by itself defer legacy console output. An eligible
`printk()` call can therefore reach a driver lock or a scheduler wakeup
while the handler runs. [Flush selection](/home/sasha/linux-
cve/kernel/printk/internal.h:195) · [Deferral
conditions](/home/sasha/linux-cve/kernel/printk/printk_safe.c:59) |
| 2.4 Quality | The debugging recommendation matches the local tracing
guide. One qualification matters when reading the new paragraph: x86
kernel-mode INT3 handling enters NMI context, which defers legacy
printing. The warning is warranted because optimized and ftrace-based
probes can run outside that protection. [x86 INT3
entry](/home/sasha/linux-cve/arch/x86/kernel/traps.c:1028) · [Tracing
guide](/home/sasha/linux-cve/Documentation/trace/debugging.rst:24) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `d27a4dddd96f4` introduced the kprobes `printk()` example
in v2.6.13. The fprobe guide first appeared in v5.18 with
`aba09b44a985f`, and `54b6b4a3d499b` supplied the adjacent callback
wording in v6.14. These dates establish the history of the guidance. The
first release capable of the underlying deadlock was not established. |
| 3.2 Fixes target | No `Fixes:` trailer is present, so there is no
nominated introducing commit to follow. |
| 3.3 Related changes | Local file history includes a callback-
documentation update, link repairs, and spelling fixes. Upstream, the
candidate follows `07038c33e791e` and `df87101f81608`, which change the
kprobe and fprobe samples respectively. |
| 3.4 Author | `MAINTAINERS` lists Masami Hiramatsu for both KPROBES and
TRACING. His local subsystem history includes `e0a6249190402`, which
changes fprobe callback context handling. [KPROBES
maintainers](/home/sasha/linux-cve/MAINTAINERS:14598) · [TRACING
maintainers](/home/sasha/linux-cve/MAINTAINERS:27738) |
| 3.5 Dependencies | The two sample patches touch sample code and
Kconfig. Neither supplies an API, behavior, or documentation preimage
required by this warning. The candidate applies independently. |

### Phase 4 — Mailing list and bug report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched patch **3/3** by patch ID
and identified v1. Steven Rostedt questioned whether the hazard still
existed. John Ogness confirmed it for registered legacy consoles. Petr
Mladek questioned a blanket recommendation but explicitly declined to
block the series. Rostedt explained the ring buffer’s recursion
protection. No formal NAK or stable nomination appeared in the retrieved
series thread. [Ogness](https://lore.kernel.org/all/871p9251ve.fsf@jogne
ss.linutronix.de/) ·
[Mladek](https://lore.kernel.org/all/aunBcxXXNhXDd-U5@pathway.suse.cz/)
· [Rostedt](https://lore.kernel.org/all/20261103090901.0b5957e9@gandalf.
local.home/) |
| 4.2 Recipients | `b4 dig -w` listed Steven Rostedt, Jonathan Corbet,
Naveen N Rao, David S. Miller, Mathieu Desnoyers, Shuah Khan, Randy
Dunlap, Tiezhu Yang, and the kernel, tracing, and documentation lists,
alongside the author. The commit carries no formal reviewer trailer. |
| 4.3 Bug report | The cover letter cites Tiezhu Yang’s 2023 report of
an x86 hang involving the kprobe sample. Hiramatsu distinguished the
earlier mechanism from the legacy-console hazard. The report establishes
a historical hang. It does not establish an incident count or reproduce
this specific lock path on v7.3.6. [Original report](https://lore.kernel
.org/all/d179086d-78d8-d0e3-e113-9072cffa55f4@loongson.cn/) · [Series
cover letter](https://lore.kernel.org/all/179360345418.115681.1934557874
80210412.stgit@devnote2/) |
| 4.4 Series | Patches 1/3 and 2/3 change executable samples to follow
the guidance. Patch 3/3 independently corrects the guides that authors
of other handlers read. [Series cover letter](https://lore.kernel.org/al
l/179360345418.115681.193455787480210412.stgit@devnote2/) |
| 4.5 Stable discussion | No candidate-specific stable request or
objection was verified. Separate stable-archive searches returned no
usable result, and direct archive access returned HTTP 403. The older
report discusses stable handling of a different issue. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions changed | None. I traced the runtime functions
supporting the documentation claim. |
| 5.2 Callers | On x86, `kprobe_ftrace_handler()` dispatches registered
pre/post callbacks, and `optimized_callback()` dispatches under disabled
preemption. The kretprobe return path calls `rp->handler()`. Fprobe
dispatches entry callbacks through `__fprobe_handler()` and exit
callbacks through `fprobe_return()`. [Kprobe
dispatch](/home/sasha/linux-cve/arch/x86/kernel/kprobes/ftrace.c:17) ·
[Optimized dispatch](/home/sasha/linux-
cve/arch/x86/kernel/kprobes/opt.c:173) · [Kretprobe
return](/home/sasha/linux-cve/kernel/kprobes.c:2231) · [Fprobe
dispatch](/home/sasha/linux-cve/kernel/trace/fprobe.c:236) |
| 5.3 Callees | `pr_info()` reaches `printk()`. In the direct legacy
path, `vprintk_emit()` can call `console_unlock()`, which can flush
through `con->write()`. The local LPUART console writer takes its port
lock. Releasing the console semaphore can also wake a waiter and enter
scheduler locking. The recommended tracing path reserves and commits a
ring-buffer record. [Console write](/home/sasha/linux-
cve/kernel/printk/printk.c:3183) · [LPUART locking](/home/sasha/linux-
cve/drivers/tty/serial/fsl_lpuart.c:2506) · [Semaphore
wakeup](/home/sasha/linux-cve/kernel/locking/semaphore.c:239) · [Trace
record commit](/home/sasha/linux-cve/kernel/trace/trace_printk.c:643) |
| 5.4 Reachability | The sample modules register handlers for
`kernel_clone()` by default. Ordinary process creation can invoke a
handler once installed. Loading a sample module requires
`CAP_SYS_MODULE`. This establishes callback reachability independently
of whether a particular invocation encounters a conflicting lock.
[Sample registration](/home/sasha/linux-
cve/samples/kprobes/kprobe_example.c:108) · [Fork
path](/home/sasha/linux-cve/kernel/fork.c:2852) · [Module permission
check](/home/sasha/linux-cve/kernel/module/main.c:3223) |
| 5.5 Similar patterns | The local kprobe pre/post handlers, kretprobe
return handler, and fprobe sample all contain `pr_info()` calls. The
fprobe sample defaults to that logging path. [Kprobe
sample](/home/sasha/linux-cve/samples/kprobes/kprobe_example.c:28) ·
[Kretprobe sample](/home/sasha/linux-
cve/samples/kprobes/kretprobe_example.c:57) · [Fprobe
sample](/home/sasha/linux-cve/samples/fprobe/fprobe_example.c:38) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and defect | `git describe HEAD` returned `v7.3.6`, and the
Makefile confirms `7.3.6`. HEAD is `1a0388846138`. Both guides contain
the pre-patch text, and the direct legacy-console path exists. [Local
version](/home/sasha/linux-cve/Makefile:2) |
| 6.2 Backport difficulty | **Clean apply.** Both local documentation
blobs are byte-identical to the candidate’s parent blobs. `git apply
--check --verbose` accepted both files without adjustment. |
| 6.3 Equivalent fix | Inspection of the guides and their path-limited
history found no equivalent handler warning. The local tracing debugging
guide already describes the trace-buffer alternative. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for users of kernel probes and
tracing. The exposure depends on installed instrumentation and console
configuration. |
| 7.2 Activity | The last 20 local `kernel/trace` changes include fprobe
dispatch, function-graph data, and ring-buffer fixes. The old kprobes
example survived that development. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Authors and operators of kprobe, kretprobe, or fprobe
instrumentation. A system running an affected handler can hang. |
| 8.2 Trigger | A handler logs through `printk()` or a `pr_*()` wrapper
while direct legacy printing is eligible and a required lock is already
held. An unprivileged process can hit an installed probe through
ordinary activity. An unprivileged path to install these sample
handlers, or a trigger frequency, was not established. |
| 8.3 Severity | **CRITICAL if triggered** because lock re-entry can
deadlock the kernel. The code and printk maintainer confirm the
mechanism. No v7.3.6 runtime reproduction was verified. |
| 8.4 Trade-off | **High benefit for affected probe authors, very low
backport risk.** The warning helps authors avoid a serious failure in
new or maintained handlers. Existing compiled handlers receive no
runtime repair from these two RST edits. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes the local unsafe
example, a verified synchronous console path, confirmation from printk
review, exact preimage matches, and successful documentation builds. The
limitations are the conditional exposure, the overly broad NMI wording,
and the continued use of `pr_info()` by local samples. Incident
frequency, independent runtime testing on v7.3.6, and exhaustive stable-
list history remain unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** for the documentation
correction. The recommendation was checked against callback and console
code. Both patched guides passed a focused, warnings-as-errors Sphinx
build and rendered the new warning. |
| 2. Fixes a real user problem | **PASS**. It corrects guidance about a
logging pattern present in the local samples. |
| 3. Important issue | **PASS**. The documented failure mode is a kernel
deadlock. |
| 4. Small and contained | **PASS**. Two documentation files, +14/−2. |
| 5. No new features or APIs | **PASS**. All three hunks change prose. |
| 6. Applies to this tree | **PASS**. Exact preimages and a successful
dry run. |

**9.3 Record:** Documentation correction with a concrete safety benefit.
It meets the requested documentation exception and the local stable rule
requiring user benefit. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

**9.4 Record:** The warning is independently useful on v7.3.6 and can be
taken as written.

### Verification

- **Phase 1.** Located the subject with a path-limited `git log` on
  `origin/master`, verified its ancestry there, and read the full commit
  message and trailers with `git show`.
- **Phase 2.** Inspected all three hunks and the `--numstat` output.
  Built the two baseline guides and the two candidate guides as isolated
  Sphinx HTML builds with `-W`. Both builds exited successfully. HTML
  inspection found the warning in each patched guide.
- **Phase 3.** Ran line-limited blame on both guides, checked the
  introducing documentation commits against adjacent release tags with
  `git merge-base --is-ancestor`, and inspected path-limited file and
  author histories, `MAINTAINERS`, and the sibling commit diffs.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the recovered
  11-message series thread and retrieved the older report with `lei`.
  Some `b4` lookups returned HTTP 503, and direct web fetches failed.
  Only v1 was found. A stable search timed out and follow-up searches
  yielded no usable match, so the absence of other revisions or stable
  discussion is unverified.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection covered probe dispatch, ftrace recursion guards, x86
  INT3 entry, printk flush selection, the console writer, semaphore and
  scheduler wakeups, trace-buffer commits, sample registration, and
  module permissions.
- **Phase 6.** Checked `git describe HEAD`, Makefile version fields,
  both `git ls-tree` preimages, local file history, and `git apply
  --check --verbose`. The checkout’s documentation files were
  unmodified.
- **Phase 7.** Read the KPROBES and TRACING maintainer entries and the
  last 20 path-limited tracing changes.
- **Phase 8.** Checked probe Kconfig entries, sample defaults,
  `kernel_clone()` callers, and the legacy-console deferral conditions.
  Severity is based on the verified locking path and maintainer review.
  Frequency and a local runtime incident are unverified.
- **Phase 9.** Compared the diff, applicability check, build results,
  and locking evidence with the checked-out
  `Documentation/process/stable-kernel-rules.rst`.

**YES**

 Documentation/trace/fprobe.rst  |  5 +++++
 Documentation/trace/kprobes.rst | 11 +++++++++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/Documentation/trace/fprobe.rst b/Documentation/trace/fprobe.rst
index 46dd46a97c1f9..72e0fd9e18089 100644
--- a/Documentation/trace/fprobe.rst
+++ b/Documentation/trace/fprobe.rst
@@ -101,6 +101,11 @@ handler.
 If the entry callback function returns !0, the corresponding exit callback
 will be cancelled.
 
+Since the callbacks run with preemption disabled under ftrace recursion
+protection, calling printk() or pr_*() from these callbacks is not safe
+and can cause deadlocks on console driver or scheduler locks. Use
+trace_printk() instead to log debugging output.
+
 @fp
         This is the address of `fprobe` data structure related to this handler.
         You can embed the `fprobe` to your data structure and get it by
diff --git a/Documentation/trace/kprobes.rst b/Documentation/trace/kprobes.rst
index 0b19d82d7d4cb..91b76ed435b15 100644
--- a/Documentation/trace/kprobes.rst
+++ b/Documentation/trace/kprobes.rst
@@ -563,8 +563,8 @@ course, has no way to distinguish the deliberately injected faults
 from the accidental ones.  Don't drink and probe.
 
 Kprobes makes no attempt to prevent probe handlers from stepping on
-each other -- e.g., probing printk() and then calling printk() from a
-probe handler.  If a probe handler hits a probe, that second probe's
+each other -- e.g., probing trace_printk() and then calling trace_printk()
+from a probe handler.  If a probe handler hits a probe, that second probe's
 handlers won't be run in that instance, and the kprobe.nmissed member
 of the second probe will be incremented.
 
@@ -579,6 +579,13 @@ which depends on the architecture and optimization state.  (e.g.,
 kretprobe handlers and optimized kprobe handlers run without interrupt
 disabled on x86/x86-64).  In any case, your handler should not yield
 the CPU (e.g., by attempting to acquire a semaphore, or waiting I/O).
+Furthermore, probe handlers should avoid calling printk() or pr_*().
+Because probe handlers execute in atomic/non-preemptible contexts without
+being in NMI context (especially when jump-optimized or ftrace-based),
+calling printk() may attempt to synchronously acquire console driver locks
+or scheduler locks via console_unlock(), risking a deadlock if the probed
+or interrupted context already holds those locks. Use trace_printk()
+instead to safely output messages to the trace buffer.
 
 Since a return probe is implemented by replacing the return
 address with the trampoline's address, stack backtraces and calls
-- 
2.53.0

