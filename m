Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873826;
	b=bRSl82JoruB0fl/Qj2zeurIPS4EwQZ8BabEpeJgsbrnWj/0PK76B2iXaGRS4nS5yO078
	 5uGEgzCA9raQP+VyLPHdfBfaxPUy+4wwIUdenTyCijSZbuCrPfUGfC9+4K4PGiePjLWNV
	 96lSW8K0c2D0sOKKvROoe5DsFvulsfJFT483bCZ8C2lW3k/sn5SeDleSXyQnokezf16wF
	 8ZhbA5UjFr9wOF+cAOL+9VvHJaR+FswsZWv5XL8Zm1Td0DFeIF1/6NtkuWVMm003BrG/X
	 bZr+q1gE+CDNwuYmV9mizp40Cn+1Ep8wSug/v1konPLTw0J1ci5hA5aQuD3c7lyid3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=g7WNwN8/GWIQkVrSDUNOVePqqUHCNwVYAmaz198nxKI=;
	b=BaT0JUzcEaeZxIx1fUMhwTPHGAiioYQQYPlPiD37WTsNJpjZ/VQk2fQMJbPFmQp4r0Ur
	 DBLs8XSU9ZUlqPK0eu4KcRAwtZxHdaJ8/dg/QhfaGVeSaQ3SsakYwQV3kdZ0I5Kt3OuAt
	 G41N63tYAc8+ApH9aFiGltLDwqVXq1QBcvxSpPns0yucQMVcgfrhfiySEIGYaijXzSUT+
	 eJ6kgxhS8wPvm9Jvz856NwkOk99j1L8yQ4OvcqLuT0EkrJAgKasHcF+pL4Jncbo/fiZ0S
	 vUs83tTl5zarsyzm3M/eC8N8f3+qW9VIJjBAmZpRuauhjF60abmx6YRaJOwgt+5bc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0nBOOVB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2389F608427A;
	Mon, 21 Dec 2026 17:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0nBOOVB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF621F000DA;
	Mon, 21 Dec 2026 17:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873825;
	bh=g7WNwN8/GWIQkVrSDUNOVePqqUHCNwVYAmaz198nxKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z0nBOOVBbiQqKbS6mRxx+UV6fmfAnMnOLt0oThm/I9lZfZmpoPjTzo/3FRmRXEsqa
	 CSSNI4yo5CLuQ9hk7pmPM0n5GISk7dhHvNWHfPluxjaBbfShPFh0dKK6+V7XjcC5lY
	 t06Lsw7oFdyHeeVV32chXg8UXgKDlcroMt+fpZz7PhPn7QwRthJWOUSp8jH46Pumjp
	 OuhGP0CtWpQ7P8+b7WPSoGyCgdihWUhu2Sj1PKczrX29YORUmemOmODV1Sj5dMqIqB
	 nSCmeimn/dBYRSgLJ4jWYdKR/retUECPsVg6VeXrp9QTFWg4+oaQWi3suUNfjAMclI
	 oTKmJmeXV/52w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] sched/eevdf: Ensure that vprot will never go above a min slice
Date: Mon, 21 Dec 2026 11:54:17 -0500
Message-ID: <20261221171316.1184659-342-sashal@kernel.org>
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

From: Vincent Guittot <vincent.guittot@linaro.org>

[ Upstream commit aae2a33ea66299f39252bc1891bb4f05f631255d ]

ineligible_vruntime() can be after the duration of a min slice but we
want to make sure that current will not run more than a min slice.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20260921152238.3804392-2-vincent.guittot@linaro.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `aae2a33ea662` to the checked-out **v7.3.6** tree. The local
fair scheduler can keep the current task protected after a shorter-slice
task becomes eligible and has the earlier virtual deadline. In a focused
test using the local picker, the old code retained the current task at 1
ms. With the patch, the picker selected the eligible 1 ms task at the
same decision point. The patch applies cleanly and works independently
of the rest of its series.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | **Subsystem:** `sched/eevdf`. **Verb:** “Ensure.” The
stated intent is to cap the current entity’s protected runtime at the
applicable minimum slice. |
| 1.2 Tags | `Signed-off-by: Vincent Guittot
<vincent.guittot@linaro.org>`, `Signed-off-by: Peter Zijlstra (Intel)
<peterz@infradead.org>`, and the [original submission link](https://patc
h.msgid.link/20260921152238.3804392-2-vincent.guittot@linaro.org). These
are the complete trailers. There is no `Fixes`, `Reported-by`, `Tested-
by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies the root cause directly.
`ineligible_vruntime()` can fall later than the end of the minimum
slice. Using it as the sole cap under `PREEMPT_SHORT` can therefore
protect the current entity too long. The message gives no affected
version, trace, reproducer, or measured delay. |
| 1.4 Hidden fix | This is an explicit correctness fix. The function’s
existing comment says the shortest enqueued slice sets the protected
period under `RUN_TO_PARITY`. The affected branch can exceed that
period. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one function, one hunk:
`set_protect_slice()` in `kernel/sched/fair.c`, **+1/−2**. |
| 2.2 Before and after | When the selected slice is shorter than the
entity’s own slice, the old code chooses **either** the ineligibility
point **or** the weight-adjusted slice endpoint, according to
`PREEMPT_SHORT`. The patch always caps protection at the slice endpoint,
then tightens it to the ineligibility point when `PREEMPT_SHORT` is
enabled. The entity’s virtual deadline remains an upper bound
throughout. |
| 2.3 Mechanism | A conditional omitted a required bound on the normal
task-selection path. An excessively late `vprot` lets `pick_eevdf()`
retain an eligible current entity before considering a queued entity
with an earlier deadline. |
| 2.4 Quality and risk | The fix reuses `min_vruntime()` and
`calc_delta_fair()`, preserving virtual-time comparison and weight
scaling. Equal-slice behavior and the `PREEMPT_SHORT`-disabled result
are preserved. The changed branch adds one slice conversion and
comparison on a scheduler hot path. |

The bound determines when the scheduler may reconsider the current
entity. Actual dispatch still depends on a scheduling opportunity and
which entities are eligible. [Local protection
calculation](/home/sasha/linux-cve/kernel/sched/fair.c:1128) · [Local
picker](/home/sasha/linux-cve/kernel/sched/fair.c:1187)

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The entire affected conditional traces to `0d1e7a2bab35`,
“sched/eevdf: Speedup short slice task scheduling.” Its diff shows that
it replaced an unconditional shorter-slice cap with the two-way choice.
Release-tag ancestry places its first mainline release in **v7.3**, and
it is an ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. I
inspected the blame-identified commit directly. Its stated aim was to
switch away from longer-slice tasks sooner. An intermediate fix,
`04998aa54848`, handles delayed-dequeue tasks in `wakeup_preempt_fair()`
and leaves the faulty conditional intact. |
| 3.3 File history | The candidate is patch 1 of 8. Its immediate
upstream successors are `4bf32ec3327d`, which changes protection
updates, and `d2e010082757`, which changes short-slice wakeup selection.
Both follow the candidate in Git. |
| 3.4 Author | The local `MAINTAINERS` file lists Vincent Guittot for
`SCHED_NORMAL` and Peter Zijlstra as a scheduler maintainer. Guittot
authored the introducing change, this correction, and the two immediate
follow-ups. |
| 3.5 Dependencies | All helpers and fields used by the candidate exist
in v7.3.6. The local function matches the candidate’s parent function
exactly. The focused test exercised the correction without either
successor. |

[Scheduler maintainer entry](/home/sasha/linux-cve/MAINTAINERS:24506)

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the September 21
submission by patch ID. The retrieved thread had 32 messages. I found no
patch-1 objection, NAK, or reviewer request for stable. The candidate
appeared as v1. The broader series later reached v2 and v3, and their
patch lists omitted this candidate. [Original patch](https://patch.msgid
.link/20260921152238.3804392-2-vincent.guittot@linaro.org) · [v2 cover](
https://lore.kernel.org/r/20261002154415.2270586-1-
vincent.guittot@linaro.org) · [v3 cover](https://lore.kernel.org/r/20261
106151947.3991524-1-vincent.guittot@linaro.org) |
| 4.2 Recipients | `b4 dig -w` confirmed that Ingo Molnar, Peter
Zijlstra, Juri Lelli, the scheduler reviewers, and `linux-
kernel@vger.kernel.org` were included. Peter committed and signed the
patch. No independent patch-specific review or test trailer was found. |
| 4.3 Bug report and tests | The linked message is the submission. The
cover letter reports DragonBoard RB5 tests with cyclictest alone, with
rt-app, and with hackbench. For cyclictest plus rt-app, the 99.9th-
percentile latency fell from 1,104 to 832 µs **for the complete
series**. The thread supplies neither an isolated measurement for patch
1 nor an affected-user count. [Author’s test report](https://lore.kernel
.org/r/20260921152238.3804392-1-vincent.guittot@linaro.org) |
| 4.4 Series context | Patch 2 aligns the wakeup-time protection update.
Patch 3 handles more simultaneous short-slice wakeups. Later patches
address lag and CPU selection. Patch 1 independently corrects the
initial protection bound. |
| 4.5 Stable discussion | Exact-subject, commit-ID, and underlying-bug
searches found no stable-specific nomination or objection for this
change. A broader search returned an unrelated `vprot` change. This is a
finding about the archives searched. |

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `set_protect_slice()` is the only modified
function. |
| 5.2 Caller | Its sole direct caller is `set_next_task_fair()`. The
local guards require an on-runqueue entity and `SNT_PICK`, the dispatch
of a different task. A same-task repick bypasses this initialization.
[Dispatch code](/home/sasha/linux-cve/kernel/sched/fair.c:15550) |
| 5.3 Callees and consumers | `cfs_rq_min_slice()` obtains the shortest
applicable runqueue slice. `calc_delta_fair()` converts it to the
entity’s virtual runtime. `ineligible_vruntime()` computes a separate
boundary from the other entities’ weighted virtual runtimes.
`protect_slice()` tests `vruntime < vprot`. Both `pick_eevdf()` and
`update_curr()` consume that test. [Eligibility
calculation](/home/sasha/linux-cve/kernel/sched/fair.c:814) · [Runtime
accounting](/home/sasha/linux-cve/kernel/sched/fair.c:2250) |
| 5.4 Call chain | `__schedule()` → `pick_next_task()` → fair task
selection → `put_prev_set_next_task()` → `set_next_task_fair()` →
`set_protect_slice()`. Userspace reaches this through ordinary
scheduling. A process can also request a different fair slice for itself
with `sched_setattr()` without raising its priority, subject to the
normal security checks. [Core selection](/home/sasha/linux-
cve/kernel/sched/core.c:6157) · [System call](/home/sasha/linux-
cve/kernel/sched/syscalls.c:958) · [Fair slice
assignment](/home/sasha/linux-cve/kernel/sched/fair.c:6369) |
| 5.5 Similar patterns | The local `update_protect_slice()` already
tightens an existing `vprot` with a slice-derived endpoint. It runs on a
wakeup update path. It cannot guarantee the correct initial value when a
task is dispatched. [Update helper](/home/sasha/linux-
cve/kernel/sched/fair.c:1149) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned **`v7.3.6`**, at
`1a0388846138`. The Makefile agrees. The offending `PREEMPT_SHORT`
branch is present at [fair.c:1140](/home/sasha/linux-
cve/kernel/sched/fair.c:1140). |
| 6.2 Application | `git apply --check` passed against both the worktree
and the index. The hunk moved nine lines and required no edit. |
| 6.3 Equivalent fixes | The candidate is absent from local ancestry.
Inspection of the current function, its callers, and related file
history found no equivalent correction. The local picker test also
demonstrated that the excessive protection is observable in this code. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **CORE.** This is the EEVDF fair-class dispatch
path. Its intended support for latency-sensitive tasks requesting short
slices is documented in the tree. [EEVDF
documentation](/home/sasha/linux-cve/Documentation/scheduler/sched-
eevdf.rst:13) |
| 7.2 Activity | The latest 20 local scheduler commits show active
development. Recent changes include fair hrtick handling and fair-class
throttle-state fixes. The affected conditional itself still blames to
its introducing commit. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Fair-class workloads with mixed slices sharing a CPU.
`RUN_TO_PARITY` and `PREEMPT_SHORT` are both enabled by default.
[Feature defaults](/home/sasha/linux-cve/kernel/sched/features.h:20) |
| 8.2 Trigger | A newly selected entity has a longer slice than the
applicable minimum, and both its deadline and its ineligibility point
lie beyond the minimum-slice endpoint. The difference becomes visible
when an earlier-deadline peer is eligible at a subsequent pick. Ordinary
users can create mixed-slice workloads. Trigger frequency in production
is unverified. |
| 8.3 Failure and severity | **MEDIUM — scheduling latency.** In a
three-entity, equal-weight test, the current entity had an 8 ms slice
and its peer had a 1 ms slice. The old function set `vprot` to
**4,000,001 ns**. The fixed function set it to **1,000,000 ns**. At 1 ms
the peer was eligible: the old picker kept the current entity, and the
fixed picker selected the peer. This establishes a concrete dispatch
consequence. |
| 8.4 Benefit and risk | **Moderate benefit, low backport risk.** The
change restores the previous slice cap while retaining the earlier
ineligibility cutoff whenever that cutoff is tighter. The main residual
risk is the cost of the extra calculation and earlier reconsideration on
affected dispatches. Its standalone throughput effect is unmeasured. |

## Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting is the identified v7.3
regression, a demonstrated wrong pick on the local code, default-enabled
features, and a clean single-hunk correction. Evidence weighing against
is its location on a core hot path and the lack of standalone workload
measurements. Production incidence and the size of the latency
improvement attributable to this patch alone remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Direct bound correction, a
before/after picker test, 128 additional bound checks, and upstream
workload testing of the series. |
| Fixes a real user-affecting bug | PASS | The local picker retained the
current entity while an eligible shorter-slice peer had an earlier
deadline. |
| Important issue | PASS | A default scheduler path violates its
intended latency protection. Severity is medium. The case for
backporting rests on the demonstrated dispatch error. |
| Small and contained | PASS | One function, one hunk, +1/−2. |
| No new feature or API | PASS | Uses existing bounds, helpers, feature
flags, and fields. |
| Applies to this tree | PASS | Both dry-run checks succeeded on v7.3.6.
|

[Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

**9.3 Record:** No device-ID, quirk, device-tree, build, or
documentation exception applies.

**9.4 Record:** The standalone correction warrants inclusion in v7.3.6
on its technical merits.

## Verification

- **Phase 1.** Checked the repository root, `HEAD`, Makefile version,
  and `git describe`. A date- and path-limited subject search on
  `origin/master` found `aae2a33ea66299f39252bc1891bb4f05f631255d`. Read
  its full message and trailers. The checkout-specific project-memory
  directory was absent.
- **Phase 2.** Read `git show --numstat` and the contextual diff.
  Verified the single changed function, both feature branches, and the
  deadline and slice comparisons. `checkpatch.pl` produced no
  diagnostics.
- **Phase 3.** Ran line-limited blame, inspected the introducing diff,
  checked release-tag and `HEAD` ancestry, and read path-limited file,
  subsystem, and author histories. Inspected the intermediate wakeup
  fix, both successors, and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the
  32-message thread and the later cover letters. Direct web access
  failed and direct HTTP returned 403. The combined `-a -w` invocation
  was rejected, and an initial library lookup lacked initialized
  configuration. Separate b4 commands and its configured archive client
  recovered the records. Exact stable-list queries returned 404, a
  positive-control query returned stable mail, and broader results were
  filtered for candidate mentions.
- **Phase 5.** Semcode was unavailable. Searched local source for
  callers, callees, feature defaults, `vprot` consumers, wakeup
  handling, syscall permission checks, and fair-slice assignment. Read
  the implementations and local EEVDF documentation.
- **Phase 6.** Compared the complete local setter with the upstream
  parent, checked candidate and introducer ancestry, searched for
  equivalent changes, and dry-ran the patch against the worktree and
  index. The initial sandbox commands failed before execution because
  `/tmp` had exhausted its inodes. The checks completed outside that
  sandbox, and the temporary test directory was cleaned up.
- **Phase 7.** Read the 20 most recent path-limited scheduler commits
  and checked the fair scheduling-class callbacks and maintainer
  entries.
- **Phase 8.** Compiled the extracted local eligibility, protection, and
  picker functions with a controlled runqueue fixture. Ran the old and
  fixed setters against identical state. All 128 additional checks
  passed across feature settings, slice lengths, weights, earlier
  deadlines, earlier ineligibility points, and virtual-time wraparound.
- **Phase 9.** Compared the findings with the local stable rules and
  confirmed mainline ancestry. **Unverified:** no patched-kernel boot or
  standalone end-to-end benchmark was performed, and no production
  incident count was established. The series-level timing gains were
  excluded from the standalone benefit assessment.

**YES**

 kernel/sched/fair.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index f13a546a1f9a7..1cf958d4c9f21 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1139,10 +1139,9 @@ static inline void set_protect_slice(struct cfs_rq *cfs_rq, struct sched_entity
 
 	/* If there are shorter slices than se's one */
 	if (slice != se->slice) {
+		vprot = min_vruntime(vprot, se->vruntime + calc_delta_fair(slice, se));
 		if (sched_feat(PREEMPT_SHORT))
 			vprot = min_vruntime(vprot, ineligible_vruntime(cfs_rq));
-		else
-			vprot = min_vruntime(vprot, se->vruntime + calc_delta_fair(slice, se));
 	}
 
 	se->vprot = vprot;
-- 
2.53.0

