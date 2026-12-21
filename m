Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873524;
	b=EhHyAY++nHlU8A4eREh2yK4gWUvg9ig2f2a1ZTXgELWSa3TBggZ5Ouv53WOaPkPPFgy8
	 +onnCvwwARTJyqZgkAU56J2Y9kESYJnMKnMinfX9fI3Bx+HXaH6h77qZUr9SgSo6fAsqx
	 dq/349ipv9X5bgKKiMsK6Bvmr47tRuR9Lzb0k+JLPcH5EP8qT/LTKjfzuupOtavJH9g40
	 ZEzwF8+l2ldTP6a8t3oVMZ+lmOiVHwK5CVTVO0LpQx5hKm4H4mTV27GWSU4ipXVGFP2Gr
	 egZ3hoOCpnO+SgGr0NxsicZNGpWxzmG0/tfuvxRrA23nkdNzFE3YKM9lZqgp6m5vuAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3QZX4W0dvAH8AmPzZa1Y4GzpCInUPYxFPeCaXbCxwzQ=;
	b=LwQp6LnRJi0QsyL1TE8RjeHIkOgw3KN0fYgPN0LaRhPHSYZVKexQ8AbvS+hQvlSk0QOn
	 H2fzotQCr802Ly479GANgeMltvOaW+rnKg52TRQgNuX0PqXXZEQAzg0EsJj6c8R77fFE7
	 1rUuQjUiXNaDtaI2MGCDKXnRk8AKEYSVBqLJl3+tkoby9naKvstmHW9IU4p1F8K8MxZtF
	 G+v3rgr0piQW79+AKBSrVJ3o809cdGZYNgCwAbEKFMYEEC/jqxmilcMQxEWYhY2++UI0f
	 CwvnyBoySB98kFurWgkLB9GeI8UXZOfEwKi1hr5FyvVtOVA6I8+vjlppmxe3tlvPQ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5wQBWzN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BE46074FA3;
	Mon, 21 Dec 2026 17:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5wQBWzN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3BD1F00AE9;
	Mon, 21 Dec 2026 17:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873523;
	bh=3QZX4W0dvAH8AmPzZa1Y4GzpCInUPYxFPeCaXbCxwzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G5wQBWzNpxf+bSdm+Kz56PdwttlvNzHke9IzSlk+4fFtV/x6iAO2woTTnry4J60f9
	 gkL6vDa1acf/oAmS9gSE4qY3zjJ7xkAcVyb+CxEcs5pCag1nTf/6ElB6XzhNe9dWn1
	 PqkED3QJW1xb0NKRBHCdp4aX89nZh+lUIkGqYQVkmC1j9so4bkaAGMY9cSg0CshsWz
	 nhQgCHroufJrtOAJ3PnGJfV6L70k25ZMcP9lZ6n+dL9KtEhAsoEGG4N9OyXA5QNg9N
	 mqucIbwaBrQgR5J78UsvbiJAFdR8L9e425W+VVXIvC8kO54IzJC5+BwMNmP96S7qBf
	 INAFEDqPGbc8Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tomas Glozar <tglozar@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	bristot@kernel.org,
	rostedt@goodmis.org,
	linux-trace-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] rtla: Discard trace entries with cpu >= nr_cpus
Date: Mon, 21 Dec 2026 11:51:31 -0500
Message-ID: <20261221171316.1184659-176-sashal@kernel.org>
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

From: Tomas Glozar <tglozar@redhat.com>

[ Upstream commit bdb4d4d5db22bfacade381cf67fe87187b9d6412 ]

The "cpu" field of trace entries processed by rtla in tracefs mode is
used as an index into an array of size nr_cpus. In case the cpu numbers
mismatch because either the kernel or rtla reporting the number
incorrectly, out-of-bounds read/write may occur.

Guard against this by dropping trace entries with cpu >= nr_cpus in
collect_registered_events(). A new counter, "invalid_events", is added
to struct trace_instance, and printed (if non zero) next to the
pre-existing missed events counter.

Link: https://lore.kernel.org/r/20260814135511.2207190-3-tglozar@redhat.com
Signed-off-by: Tomas Glozar <tglozar@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bdb4d4d5db22` to the checked-out v7.3.6 tree.** Its rtla
tracefs dispatcher passes CPU IDs to handlers that read and write arrays
allocated with `nr_cpus` elements. The candidate checks that exact bound
before dispatch. I applied the upstream commit to an isolated copy of
v7.3.6, built rtla, ran all 335 unit checks, and verified the boundary
and reporting behavior separately. The fix works without the other
patches in its series.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `rtla`, action **Discard**. The stated intent
is to drop trace entries whose CPU ID is at least `nr_cpus`. |
| 1.2 Tags | `Signed-off-by: Tomas Glozar <tglozar@redhat.com>` and
`Link:` to the [original submission](https://lore.kernel.org/r/202608141
35511.2207190-3-tglozar@redhat.com). These are the complete trailers.
There is no `Fixes`, reporter, tester, reviewer, acknowledgment, or
stable trailer. |
| 1.3 Body | The author describes a disagreement between rtla’s array
size and the CPU number on a trace entry. The consequence is an out-of-
bounds read or write. The proposed fix discards the entry and counts it
so the operator can see that samples were lost. The message gives no
affected version, crash trace, or reproducer. |
| 1.4 Hidden fix | The memory-safety fix is explicit. The counter serves
a separate purpose: it makes incomplete measurements visible. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | **10 files, 41 insertions, 3 deletions**, all under
`tools/tracing/rtla/src/`. Counts are `common.h` +0/−2, `osnoise.c`
+25/−1, `osnoise.h` +2/−0, `osnoise_hist.c`, `osnoise_top.c`,
`timerlat_hist.c`, and `timerlat_top.c` each +1/−0, `trace.c` +7/−0,
`trace.h` +1/−0, and `utils.h` +2/−0. |
| 2.2 Behavior by hunk | `common.h` and `utils.h` move the existing
`nr_cpus` declaration into a header `trace.c` already includes.
`trace.h` adds the per-instance counter, and `trace_instance_init()`
initializes it. `collect_registered_events()` previously counted every
record as processed and dispatched it when a handler existed. It now
counts an out-of-range record as invalid and returns zero to continue
iteration. `osnoise.c` adds `osnoise_report_invalid_events()` and
includes invalid events in the denominator used by
`osnoise_report_missed_events()`. `osnoise.h` declares the new helper.
The four top/hist statistics functions call it beside the existing
missed-event reporter. |
| 2.3 Mechanism | In `osnoise_top`, rtla allocates `nr_cpus` entries,
selects `cpu_data[record->cpu]`, then increments `sum_cycles`. CPU ID
`nr_cpus` is already one past the allocation. Libtracefs supplies the
same CPU number in the callback argument and in `record->cpu`, so the
new comparison protects the index the handler uses. [Allocation and
handler](/home/sasha/linux-cve/tools/tracing/rtla/src/osnoise_top.c:62)
· [libtracefs iterator source](https://kernel.googlesource.com/pub/scm/l
ibs/libtrace/libtracefs/+/refs/tags/libtracefs-1.8.3/src/tracefs-
events.c) |
| 2.4 Quality | The guard precedes both the processed counter and
handler invocation. A valid sample following a discarded sample still
reaches its handler. One minor defect remains in the diagnostic: the new
`printf` calls use `%lld` for an `unsigned long long` counter. This
affects the rendering of very large counts. [Patch review](https://lore.
kernel.org/r/20260814140258.7A6C81F000E9@smtp.kernel.org) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `b1696371d865` introduced the dispatcher. `1eceb2fc2ca5`
introduced the `osnoise_top` allocation and unchecked indexed write.
Both first appeared in the v5.17 cycle and are ancestors of this
checkout. |
| 3.2 `Fixes` target | No `Fixes` trailer to follow. Blame, the original
commits, and release-tag ancestry establish the history independently. |
| 3.3 Related history | `d6fcd28ffeaa` added missed-event collection,
`2aee44f721a7` added processed-event counting, and `115b06a00875`
consolidated the global CPU count. All three are in local `HEAD`. |
| 3.4 Author | Local `MAINTAINERS` lists Tomas Glozar and Steven Rostedt
as rtla maintainers. Glozar also authored the existing event-accounting
changes and recent rtla CLI, test, and threshold fixes. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:22971) |
| 3.5 Dependencies | The preceding patch, `b3dc9905d730`, changes how
rtla obtains `nr_cpus`. The following patch, `b105ffc19d5e`, checks the
count against the tracer at startup and addresses a separate BPF
concern. Neither is in this checkout. The candidate uses the existing
allocation bound directly, and the standalone build and tests succeeded.
|

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
**v1, patch 2/5**, dated August 14, 2026. `b4 dig -a` found only v1.
Rostedt discussed merge timing. Glozar described the series as
nonurgent. The patch-specific review flagged the signed print format. I
found no NAK, stable nomination, or objection to the bounds check in the
retrieved thread. [Submission](https://lore.kernel.org/r/20260814135511.
2207190-3-tglozar@redhat.com) · [Maintainer discussion](https://lore.ker
nel.org/r/20260814103045.6efc2514@gandalf.local.home) |
| 4.2 Recipients | `b4 dig -w` listed Glozar, Rostedt, John Kacur, Luis
Goncalves, Crystal Wood, Costa Shulyupin, Wander Lairson Costa, `linux-
kernel`, and `linux-trace-kernel`. The thread establishes maintainer
involvement. It contains no formal human review or test endorsement for
this patch. |
| 4.3 Bug report | The link leads to the submission. The cover letter
identifies rtla process crashes or memory corruption as consequences of
inconsistent CPU counts. Bug-focused archive searches returned the
series and its replies. I found no independent incident report,
sanitizer report, or affected-user count. [Series cover letter](https://
lore.kernel.org/r/20260814135511.2207190-1-tglozar@redhat.com) |
| 4.4 Series | Patch 1 changes CPU discovery, patch 2 guards tracefs
dispatch, patch 3 validates the count against the tracer, and patches
4–5 test CPU-list helpers. Those series tests do not exercise this
dispatcher boundary. [Series contents](https://lore.kernel.org/r/2026081
4135511.2207190-1-tglozar@redhat.com) |
| 4.5 Stable discussion | Exact-subject searches scoped to the stable
list and its recipients found no match. Broader searches found other
rtla CPU-count work. I found no stable-specific technical objection to
this change. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `collect_registered_events()`,
`trace_instance_init()`, `osnoise_report_invalid_events()`,
`osnoise_report_missed_events()`, the two file-local
`osnoise_print_stats()` functions, and the two file-local
`timerlat_print_stats()` functions. |
| 5.2 Callers | `top_main_loop()`, `hist_main_loop()`, and
`timerlat_auto_analysis_collect_trace()` pass the dispatcher to
`tracefs_iterate_raw_events()`. `osnoise_init_tool()` calls
`trace_instance_init()`. The four mode-specific print functions are
registered through `.print_stats`; the common runner calls them for
final output, and the top loop also calls them during collection. The
new reporting helper is called at the existing reporting sites. [Common
loops](/home/sasha/linux-cve/tools/tracing/rtla/src/common.c:312) ·
[Auto-analysis collection](/home/sasha/linux-
cve/tools/tracing/rtla/src/timerlat_aa.c:724) |
| 5.3 Callees | The dispatcher calls `event->handler`. Osnoise top
updates `cpu_data[cpu]`, timerlat top and hist pass the CPU to their
update functions, and auto-analysis retrieves `taa_data[cpu]`. The new
reporting helper reads counters and calls `printf`. The existing missed-
event callback maintains the `UINT64_MAX` sentinel for an unknown loss
count. |
| 5.4 Reachability | A normal `rtla osnoise top` invocation reaches
`run_tool()`, the top loop, the libtracefs iterator, and the registered
osnoise handler. Timerlat top and hist select the corresponding loops in
tracefs mode. These are userspace paths. The local CLI requires
effective UID zero for normal tracing. [Command
dispatch](/home/sasha/linux-cve/tools/tracing/rtla/src/cli.c:485) ·
[Privilege check](/home/sasha/linux-
cve/tools/tracing/rtla/src/cli.c:127) |
| 5.5 Similar paths | `parse_cpu_set()` already validates user-supplied
CPU numbers. That check does not cover trace records. Osnoise hist also
has a separate text-histogram reader, and timerlat has separate BPF data
paths. The candidate protects records routed through the common tracefs
dispatcher. [CPU-list parser](/home/sasha/linux-
cve/tools/tracing/rtla/src/utils.c:117) · [Histogram
reader](/home/sasha/linux-cve/tools/tracing/rtla/src/osnoise_hist.c:177)
|

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. `run_tool()` sets `nr_cpus = get_nprocs_conf()` before
mode initialization. The local dispatcher calls the handler without
checking the CPU. [CPU-count initialization](/home/sasha/linux-
cve/tools/tracing/rtla/src/common.c:158) ·
[Dispatcher](/home/sasha/linux-cve/tools/tracing/rtla/src/trace.c:135) |
| 6.2 Application | **The upstream commit applies cleanly.** Its
ordinary three-line-context Git diff passed `git apply --check` across
all ten files. The supplied 20-line-context rendering fails only in
`utils.h`, where unchanged context mentions two helper declarations from
patch 1. Applying the upstream commit introduces neither helper and
requires no source adjustment. |
| 6.3 Existing coverage | Inspection of the dispatcher, its callers, the
CPU-bound checks, and path-limited history found no equivalent trace-
record guard. The existing missed-event counter accounts for ring-buffer
loss and cannot prevent this indexed access. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** under the requested classification.
The changed code belongs to the userspace real-time tracing tool. Its
failure affects the rtla process and the measurements it collects. |
| 7.2 Activity | The latest 20 local rtla commits cover CLI validation,
tracer options, threshold handling, builds, and tests. The subsystem is
actively maintained. Blame establishes that the unchecked access
predates this recent work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Operators using rtla with the osnoise or timerlat
tracers, specifically paths consuming raw tracefs records. The kernel
provides these tracers under `CONFIG_OSNOISE_TRACER` and
`CONFIG_TIMERLAT_TRACER`. |
| 8.2 Trigger | A registered handler must receive a CPU ID at or above
the bound rtla used for allocation. Rtla takes its count at startup.
Libtracefs 1.8.3 separately queries `_SC_NPROCESSORS_CONF` when it opens
CPU buffers. With a consistent CPU view, the iterator stays within the
allocation. The archive establishes no field frequency. The normal CLI’s
root check limits direct unprivileged reachability. [libtracefs implemen
tation](https://kernel.googlesource.com/pub/scm/libs/libtrace/libtracefs
/+/refs/tags/libtracefs-1.8.3/src/tracefs-events.c) |
| 8.3 Severity | **HIGH for the affected process.** The local handler
performs a read-modify-write beyond the allocated array under the stated
condition. Possible consequences are rtla memory corruption, process
termination, and loss of the measurement. A live incident, kernel crash,
or privilege escalation was not established. |
| 8.4 Balance | **High benefit when the mismatch occurs, low regression
risk.** The guard uses the actual allocation bound, continues
collection, and accounts for the discarded sample. The focused test
confirmed that the last valid CPU and a valid sample following rejected
records still dispatch correctly. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** confirmed unchecked write, correct guard
placement, existing local prerequisites, clean application, successful
build, and passing tests. **Against or limiting:** uncertain field
frequency, a minor diagnostic format mismatch, and reporting changes
spread across ten files. **Unresolved:** no independent incident count
or live tracefs run on a mismatched host. |
| 9.2 Stable rules | The six requested criteria are assessed below. |
| 9.3 Exceptions | None applies. The technical justification is a
userspace memory-safety fix in a tool shipped with this tree. |
| 9.4 Decision | Backport this commit to v7.3.6. Its standalone value is
preventing an invalid trace record from reaching a per-CPU write. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | The comparison matches
the allocation bound. The patched build passed 335 unit checks and a
focused dispatch and reporting test. |
| 2. Fixes a real bug affecting users | **PASS** | The local osnoise
handler performs an unchecked indexed write. The cover letter identifies
the CPU-count mismatch and process-level consequence. |
| 3. Important issue | **PASS** | Out-of-bounds access can corrupt or
terminate a running measurement process. |
| 4. Small and contained | **PASS** | 44 changed lines in one tool. The
default diff has 116 lines including context, above the local document’s
literal 100-line guideline. The identical change with two context lines
has 92 lines and also passes the apply check. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7) |
| 5. No new features or APIs | **PASS** | The added state and helper are
internal to rtla. The user-visible addition is a diagnostic for rejected
data. |
| 6. Applies to the local tree | **PASS** | Applied and built the
upstream commit alone against v7.3.6 in `/tmp`. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the subject in path-limited Git history, inspected the
full commit, and parsed its trailers. The `master` lookup had no match;
the `v7.4-rc4` lookup identified `bdb4d4d5db22`. |
| 2 | Read the complete diff, counted changes with `--numstat`, and
compared the hunks to the local allocator, dispatcher, handlers, and
reporting code. Confirmed 12 hunks and the `%lld` mismatch. |
| 3 | Ran ranged blame on the changed areas and indexed write, inspected
the originating and neighboring commits, searched file and author
history, and checked ancestry with `merge-base --is-ancestor`. Release-
tag checks placed both original commits after v5.16 and in v5.17-rc1. An
initially mistyped range endpoint was corrected and the series history
verified. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes, then read all
nine messages in the saved thread. Direct lore web requests failed, so I
used the b4 archive backend for the thread and targeted bug and stable
searches. The original thread was recovered. Independent user impact
remains unquantified. |
| 5 | Searched the actual `src/` files for callers, handler
registrations, operations tables, mode branches, CPU-indexed accesses,
and CLI privilege checks. An initial search included a nonexistent
`src/rtla.c`; the entry point was verified in `src/cli.c`. Checked the
released libtracefs iterator source for CPU identity and callback
continuation. [Iterator documentation](https://www.trace-
cmd.org/Documentation/libtracefs/libtracefs-iterator.html) |
| 6 | Verified `HEAD` against the release tag and Makefile. Checked
standard, two-line, and supplied-length diffs. Applied the standard diff
to an isolated copy, built rtla with tracefs support, and confirmed the
checkout’s rtla files remained clean. |
| 7 | Read the rtla `MAINTAINERS` entry, tracer Kconfig entries, and
latest 20 path-limited subsystem commits. |
| 8 | Linked a focused test against the patched rtla objects. With a
bound of four, CPUs 0, 3, and 1 dispatched; 4 and 7 were discarded.
Verified counters, continuation, silent zero-invalid output, both
percentages, and unknown-loss reporting. Live tracing was unavailable
under the current account. |
| 9 | Read the local stable rules and counted diff lines including
context. The first unit-test invocation skipped because `libcheck` was
missing. After supplying checksum-verified test dependencies under
`/tmp`, the suite completed with **335 checks, 0 failures, 0 errors**. |

**YES**

 tools/tracing/rtla/src/common.h        |  2 --
 tools/tracing/rtla/src/osnoise.c       | 26 +++++++++++++++++++++++++-
 tools/tracing/rtla/src/osnoise.h       |  2 ++
 tools/tracing/rtla/src/osnoise_hist.c  |  1 +
 tools/tracing/rtla/src/osnoise_top.c   |  1 +
 tools/tracing/rtla/src/timerlat_hist.c |  1 +
 tools/tracing/rtla/src/timerlat_top.c  |  1 +
 tools/tracing/rtla/src/trace.c         |  7 +++++++
 tools/tracing/rtla/src/trace.h         |  1 +
 tools/tracing/rtla/src/utils.h         |  2 ++
 10 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/tools/tracing/rtla/src/common.h b/tools/tracing/rtla/src/common.h
index 04b287a03f6d4..051d56182276b 100644
--- a/tools/tracing/rtla/src/common.h
+++ b/tools/tracing/rtla/src/common.h
@@ -114,8 +114,6 @@ struct common_params {
 	struct timerlat_u_params user;
 };
 
-extern int nr_cpus;
-
 #define for_each_monitored_cpu(cpu, common) \
 	for (cpu = 0; cpu < nr_cpus; cpu++) \
 		if (!(common)->cpus || CPU_ISSET(cpu, &(common)->monitored_cpus))
diff --git a/tools/tracing/rtla/src/osnoise.c b/tools/tracing/rtla/src/osnoise.c
index 4ff5dad013b10..b9bcbf9ee430c 100644
--- a/tools/tracing/rtla/src/osnoise.c
+++ b/tools/tracing/rtla/src/osnoise.c
@@ -1224,6 +1224,29 @@ bool osnoise_trace_is_off(struct osnoise_tool *tool, struct osnoise_tool *record
 	return record && !tracefs_trace_is_on(record->trace.inst);
 }
 
+/*
+ * osnoise_report_invalid_events - report number of invalid events
+ */
+void
+osnoise_report_invalid_events(struct osnoise_tool *tool)
+{
+	unsigned long long total_events;
+
+	if (tool->trace.invalid_events > 0) {
+		if (tool->trace.missed_events != UINT64_MAX) {
+			total_events = tool->trace.processed_events + tool->trace.invalid_events +
+				tool->trace.missed_events;
+
+			printf("%lld (%.2f%%) invalid events, results might not be accurate\n",
+				tool->trace.invalid_events,
+				(double) tool->trace.invalid_events / total_events * 100.0);
+		} else {
+			printf("%lld invalid events, results might not be accurate\n",
+				tool->trace.invalid_events);
+		}
+	}
+}
+
 /*
  * osnoise_report_missed_events - report number of events dropped by trace
  * buffer
@@ -1236,7 +1259,8 @@ osnoise_report_missed_events(struct osnoise_tool *tool)
 	if (tool->trace.missed_events == UINT64_MAX)
 		printf("unknown number of events missed, results might not be accurate\n");
 	else if (tool->trace.missed_events > 0) {
-		total_events = tool->trace.processed_events + tool->trace.missed_events;
+		total_events = tool->trace.processed_events + tool->trace.invalid_events +
+			tool->trace.missed_events;
 
 		printf("%lld (%.2f%%) events missed, results might not be accurate\n",
 		       tool->trace.missed_events,
diff --git a/tools/tracing/rtla/src/osnoise.h b/tools/tracing/rtla/src/osnoise.h
index 340ff5a64e6e4..b54e9ebef7f27 100644
--- a/tools/tracing/rtla/src/osnoise.h
+++ b/tools/tracing/rtla/src/osnoise.h
@@ -56,6 +56,8 @@ void osnoise_restore_timerlat_align_us(struct osnoise_context *context);
 int osnoise_set_timerlat_align(struct osnoise_context *context, bool onoff);
 
 int osnoise_set_irq_disable(struct osnoise_context *context, bool onoff);
+
+void osnoise_report_invalid_events(struct osnoise_tool *tool);
 void osnoise_report_missed_events(struct osnoise_tool *tool);
 int osnoise_apply_config(struct osnoise_tool *tool, struct osnoise_params *params);
 
diff --git a/tools/tracing/rtla/src/osnoise_hist.c b/tools/tracing/rtla/src/osnoise_hist.c
index dfa91d0681f8f..bad0b8958ddb2 100644
--- a/tools/tracing/rtla/src/osnoise_hist.c
+++ b/tools/tracing/rtla/src/osnoise_hist.c
@@ -397,6 +397,7 @@ osnoise_print_stats(struct osnoise_tool *tool)
 	trace_seq_reset(trace->seq);
 
 	osnoise_print_summary(params, trace, data);
+	osnoise_report_invalid_events(tool);
 	osnoise_report_missed_events(tool);
 }
 
diff --git a/tools/tracing/rtla/src/osnoise_top.c b/tools/tracing/rtla/src/osnoise_top.c
index 512a6299cb018..3c0ff82a4b5c8 100644
--- a/tools/tracing/rtla/src/osnoise_top.c
+++ b/tools/tracing/rtla/src/osnoise_top.c
@@ -242,6 +242,7 @@ osnoise_print_stats(struct osnoise_tool *top)
 
 	trace_seq_do_printf(trace->seq);
 	trace_seq_reset(trace->seq);
+	osnoise_report_invalid_events(top);
 	osnoise_report_missed_events(top);
 }
 
diff --git a/tools/tracing/rtla/src/timerlat_hist.c b/tools/tracing/rtla/src/timerlat_hist.c
index df7b1398a966d..b6af5ba11340d 100644
--- a/tools/tracing/rtla/src/timerlat_hist.c
+++ b/tools/tracing/rtla/src/timerlat_hist.c
@@ -682,6 +682,7 @@ timerlat_print_stats(struct osnoise_tool *tool)
 
 	timerlat_print_summary(params, trace, data);
 	timerlat_print_stats_all(params, trace, data);
+	osnoise_report_invalid_events(tool);
 	osnoise_report_missed_events(tool);
 }
 
diff --git a/tools/tracing/rtla/src/timerlat_top.c b/tools/tracing/rtla/src/timerlat_top.c
index 6206a0a565ad3..2afd619c16059 100644
--- a/tools/tracing/rtla/src/timerlat_top.c
+++ b/tools/tracing/rtla/src/timerlat_top.c
@@ -456,6 +456,7 @@ timerlat_print_stats(struct osnoise_tool *top)
 
 	trace_seq_do_printf(trace->seq);
 	trace_seq_reset(trace->seq);
+	osnoise_report_invalid_events(top);
 	osnoise_report_missed_events(top);
 }
 
diff --git a/tools/tracing/rtla/src/trace.c b/tools/tracing/rtla/src/trace.c
index e407447773d04..1c3e2b098ba81 100644
--- a/tools/tracing/rtla/src/trace.c
+++ b/tools/tracing/rtla/src/trace.c
@@ -138,6 +138,12 @@ collect_registered_events(struct tep_event *event, struct tep_record *record,
 	struct trace_instance *trace = context;
 	struct trace_seq *s = trace->seq;
 
+	if (cpu >= nr_cpus) {
+		/* Kernel reports event on CPU we don't see, corrupt data? */
+		trace->invalid_events++;
+		return 0;
+	}
+
 	trace->processed_events++;
 
 	if (!event->handler)
@@ -236,6 +242,7 @@ int trace_instance_init(struct trace_instance *trace, char *tool_name)
 				     trace);
 
 	trace->processed_events = 0;
+	trace->invalid_events = 0;
 
 	return 0;
 
diff --git a/tools/tracing/rtla/src/trace.h b/tools/tracing/rtla/src/trace.h
index 95b911a2228b2..715a3616fe45a 100644
--- a/tools/tracing/rtla/src/trace.h
+++ b/tools/tracing/rtla/src/trace.h
@@ -18,6 +18,7 @@ struct trace_instance {
 	struct tep_handle		*tep;
 	struct trace_seq		*seq;
 	unsigned long long		missed_events;
+	unsigned long long		invalid_events;
 	unsigned long long		processed_events;
 };
 
diff --git a/tools/tracing/rtla/src/utils.h b/tools/tracing/rtla/src/utils.h
index 2ba3333669bb4..9e9b0d9267cde 100644
--- a/tools/tracing/rtla/src/utils.h
+++ b/tools/tracing/rtla/src/utils.h
@@ -40,6 +40,8 @@ static inline bool str_has_prefix(const char *str, const char *prefix)
 }
 
 extern bool config_debug;
+extern int nr_cpus;
+
 void debug_msg(const char *fmt, ...);
 void err_msg(const char *fmt, ...);
 void fatal(const char *fmt, ...);
-- 
2.53.0

