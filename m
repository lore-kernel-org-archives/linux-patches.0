Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875112;
	b=CcOy40S6rWhoC7UM1/1LkOyOQonWFFLczMoDGfIIoKQYbABjZSC55aujejf9iyrsD0v2
	 ZxXKvw3S9ytZ3Adqdkel4uXEh5bvZoHwU3+ugs3Bopy/ctp7K/tV5otpAPSuSAbsyMRTP
	 7fDa1Wz1wdEwFtLawDRuLoX7+juMjY3evpGPfGLg4WBpPBWt5jw9JK4DDXw3ROlu+DDoL
	 SWV+jO+TsrgWHfSNRL4dFd0y75rEbc88Y/iA874c0jIvRhnXfsLjRSEfQw+Kjq6PYTG7H
	 LDorfyI41m27LfN00LxvhfHj/rWZFWqsGlTDMn5APNWpIq/VY+zGroIi96rtpkrAPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ama4NqCgmVpkfxiVgolVYfoRn1f1MlxemV5JxtqFQY4=;
	b=DrhxertwMkR1xPsc1vaWko7KLmCvJ/h6ywH1+llU6LNQ6KeBwvDNNK18gJ0lNYH6pXhk
	 hbcaZxGbEYW3std8/tE08grnCr4sFjbperbiQsFpZmHa3ltPBhr+XArzS8doJUHQnV3b5
	 vhI6ZvMJ27RXacdDXHSIchpguTaUr3xnKQjcNBd8XH1O1dHGeaD8rVwQp52XkRkBmLzjV
	 r+ajWs0Mrbweuiamr/2T2kwzhiGIOZrf4FkV355zr9qxvOQ0cnYGPelKrDI6peffJ+zpQ
	 9EbQMNs1Lp2r6g8p9E1As96vEHXCG/ZMCA9apGSL19AV1/eykHVFXrq1272HNxY81Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnNBrLP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C920D617E577;
	Mon, 21 Dec 2026 17:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnNBrLP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FC5B1F000DD;
	Mon, 21 Dec 2026 17:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875112;
	bh=ama4NqCgmVpkfxiVgolVYfoRn1f1MlxemV5JxtqFQY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NnNBrLP9RsaSYl734QpBgJOHrOtahRPnT6uB0XvmWex1UqwMa7NX0svDWf1xl0t70
	 ITRHJKIKw/o0s7WIjIucqkiN7ep2x9MfLslumB+lZjNqCbW0isjbKHZM2/9jSjyAVQ
	 AMI9qATrQMtYpQJPfAwB4NDEh94Gpw5kowfLj8Hsk2tSUsHWKdJR5KV9s8SVQEMHKd
	 UMyxq0gkwV9IeDuW7kqtlU3Ah3gRTv6WdrKHZmCYEosaV7+6nkAwnPa1fwqwC4dbRW
	 YXI8O50cT8XTQfxSjwrVtQxZQX1Ypgeack7KLZlq5Q6DfYeIYCS0d/f6763c48vBc/
	 JHl547JY6Zdsg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>,
	dangyuyan0427@gmail.com,
	vineash <vineash30640@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	mingo@redhat.com,
	acme@kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] perf: Fix refcount_t underflow / UAF in detach_task_ctx_data()
Date: Mon, 21 Dec 2026 12:06:03 -0500
Message-ID: <20261221171316.1184659-1048-sashal@kernel.org>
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

From: Peter Zijlstra <peterz@infradead.org>

[ Upstream commit 4ce5a917c2c09bdf0891365634514a9461629045 ]

Both Yuyan and Vineash found a refcount underflow race between
__detach_global_ctx_data() and perf_event_exit_task(); both can observe
cd->global and cause a double decrement.

  CPU0                               CPU1 (task T exiting)
  __detach_global_ctx_data()
    cd->global = 0;
    detach_task_ctx_data(T)
      refcount_dec_and_test() == true
                                     perf_event_exit_task(T)
                                       detach_task_ctx_data(T)
                                         cd = T->perf_ctx_data;
                                         // still set: underflow
                                         refcount_dec_and_test()
      try_cmpxchg(&T->perf_ctx_data,
                  &cd, NULL)

The observation is that since the task is exiting the refcount is immaterial,
the ctx data needs to get freed unconditionally. So ignore the refcount and
simply free the data on the exit path.

Reported-by: dangyuyan0427@gmail.com
Reported-by: vineash <vineash30640@gmail.com>
Tested-by: vineash <vineash30640@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261208093645.GT2668564@noisy.programming.kicks-ass.net
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to this 7.3.6 tree. It closes a
syzkaller-reproducible `refcount_t` underflow in perf that becomes a
kernel BUG when data-corruption checks are enabled, and the vulnerable
code is present here unchanged.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [perf] [Fix] refcount underflow / use-after-free in
`detach_task_ctx_data()`.

**Step 1.2**
Record: Reported-by: dangyuyan0427@gmail.com; Reported-by: vineash
<vineash30640@gmail.com>; Tested-by: vineash; Signed-off-by: Peter
Zijlstra (Intel); Link: https://patch.msgid.link/20261208093645.GT266856
4@noisy.programming.kicks-ass.net. No Fixes: tag and no Cc: stable
(expected for this review). Two reporters, one independent tester,
author is the perf maintainer.

**Step 1.3**
Record: `__detach_global_ctx_data()` and `perf_event_exit_task()` can
both see `cd->global` and each call `refcount_dec_and_test()` on the
same `perf_ctx_data`. The second decrement underflows. On task exit the
refcount no longer matters, so the exit path frees the object directly.
The public report (yy d, 8 Dec 2026) is a syzkaller crash on v7.4-rc6:
`refcount_t: underflow; use-after-free` and `kernel BUG at
lib/refcount.c:37`, reproducible in about two seconds from
`perf_event_open`. The stack is `__free_event` →
`detach_global_ctx_data` → `__detach_global_ctx_data` →
`detach_task_ctx_data`, racing with task exit. The reporter stated that
this `kernel/events/core.c` logic was still unfixed in linux-next
(next-20261204).

**Step 1.4**
Record: This is an explicit bug fix, not a cleanup disguised as one.

## Phase 2: Diff analysis

**Step 2.1**
Record: `kernel/events/core.c` only. Upstream diff is +11/−1 in
`detach_task_ctx_data()`. Single-function change.

**Step 2.2**
Record: Before, any caller that observed a non-NULL `perf_ctx_data`
dropped the refcount and freed only when it hit zero. After, a missing
`cd` still returns. If `p == current` and `PF_EXITING` is set, the
function leaves the RCU section without touching the refcount and still
publishes NULL with `try_cmpxchg` before `perf_free_ctx_data_rcu()`.
Every other caller keeps `refcount_dec_and_test()`.

**Step 2.3**
Record: Reference-counting / use-after-free race. Two paths dropped the
single global reference. `refcount_dec_and_test()` on a count that is
already 0 takes the `REFCOUNT_SUB_UAF` path in `lib/refcount.c`
(`"underflow; use-after-free"`). `try_cmpxchg` still allows only one
caller to schedule the RCU free. Peter’s explanation on the list: per-
task users sit in `cd->refcount`, CPU-wide users sit in
`global_ctx_data_ref` and add one counted reference marked `cd->global`.
On task exit the task is going away, so that per-task buffer can be
freed unconditionally.

**Step 2.4**
Record: The condition matches the real exit caller.
`perf_event_exit_task()` does `WARN_ON_ONCE(task != current)`, and
`do_exit()` calls `exit_signals()` (which sets `PF_EXITING` in
`kernel/signal.c`) before `perf_event_exit_task()`. Operator precedence
makes `p == current && p->flags & PF_EXITING` mean `(p == current) &&
(p->flags & PF_EXITING)`. The setuid `exec` path also calls
`perf_event_exit_task()` (`fs/exec.c`) but does not set `PF_EXITING`, so
that path still balances the refcount. Regression risk is low: the free
stays behind the existing `try_cmpxchg`, and the object is released with
`call_rcu` while the global walk holds RCU.

## Phase 3: Git history

**Step 3.1**
Record: `detach_task_ctx_data()` was introduced by `506e64e710ff95`
(“perf: attach/detach PMU specific data”, Kan Liang, 14 Mar 2025,
committed by Peter Zijlstra). `git describe` on that commit is `perf-
urgent-2025-03-07-52-g506e64e710ff9`. It is an ancestor of `v7.3.6`.

**Step 3.2**
Record: No Fixes: tag. The race depends on both the exit call and
`__detach_global_ctx_data()` clearing `cd->global` and then calling
`detach_task_ctx_data()`. That shape was already present before Namhyung
Kim’s `da45c8d5f05143` (11 Feb 2026, “perf/core: Simplify
__detach_global_ctx_data()”), which only moved the detach inside the RCU
walk. `da45c8d5f05143` is an ancestor of `v7.3.6`.

**Step 3.3**
Record: Related history on this file includes `b455bcb135026` (“perf:
Fix UAF in attach_task_ctx_data()”) and `cca4980630b3c` (“perf/core: Fix
a refcount leak in attach_perf_ctx_data()”), both ancestors of `v7.3.6`.
This patch is a single change, not part of a numbered series. Between
the fix (`4ce5a917c2c09`, committed 10 Dec 2026) and `v7.4` there is no
later change to this function. `4ce5a917c2c09` is an ancestor of `v7.4`
(`v7.4-rc5-297-g4ce5a917c2c09`) and is not an ancestor of `v7.3.6` or
`v7.3.10`.

**Step 3.4**
Record: Peter Zijlstra maintains this code (he committed the original
attach/detach work and this fix into `perf/urgent`).

**Step 3.5**
Record: No prerequisite commit is missing. `git diff --stat v7.3.6
4ce5a917c2c09^ -- kernel/events/core.c` is 352 insertions and 122
deletions elsewhere in the file, but `detach_task_ctx_data()`,
`__detach_global_ctx_data()`, and the exit-path call in `v7.3.6` match
the pre-fix code the patch edits. The patch uses only `PF_EXITING`,
`current`, `scoped_guard(rcu)`, and `refcount_dec_and_test()`, all
already present.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig -c 4ce5a917c2c09` found the tip commit notice and the
original reply. Bug report: https://lore.kernel.org/all/CADCevRa+3A-
b9_Ws1qzaXBpzpC5+o_ZbJ4MxUcK5GJ=3w8XYhg@mail.gmail.com/ (“[BUG]
perf/core: refcount_t underflow / UAF in detach_task_ctx_data()”, yy d,
8 Dec 2026). Fix: https://lore.kernel.org/all/20261208093645.GT2668564@n
oisy.programming.kicks-ass.net/ (Peter’s reply the same day). Merged as
`[tip: perf/urgent]` on 10 Dec 2026. One revision; the reply diff is the
committed diff. No NAK in the saved thread. No Cc: stable in the
discussion.

**Step 4.2**
Record: The reply was sent to yy d and Cc’d Ingo Molnar, Arnaldo
Carvalho de Melo, Namhyung Kim, Mark Rutland, Alexander Shishkin, Jiri
Olsa, Ian Rogers, Adrian Hunter, James Clark, linux-perf-users, and
linux-kernel. The tip-bot commit notice lists the two reporters, Peter,
x86@kernel.org, and linux-kernel.

**Step 4.3**
Record: Syzkaller on v7.4-rc6, UID 0, `syz.2.4259`, QEMU i440FX. Crash
is an invalid-opcode oops in `refcount_warn_saturate` via
`perf_event_open`. The reporter also described a separate window where
`attach_global_ctx_data()` sets `cd->global = 1` before
`refcount_inc_not_zero()` succeeds. Peter’s committed fix addresses the
exit-versus-global double drop, which is the crash he answered. Nothing
in `4ce5a917c2c09..v7.4` for this file revisits
`detach_task_ctx_data()`.

**Step 4.4**
Record: Standalone fix, not a multi-patch series.

**Step 4.5**
Record: A lore stable search URL returned HTTP 404, so no stable-list
thread was retrieved. The perf-users thread does not discuss stable.

## Phase 5: Code paths

**Step 5.1**
Record: `detach_task_ctx_data()` is the only function modified.

**Step 5.2**
Record: Callers in this tree are `__detach_global_ctx_data()` (last CPU-
wide event teardown), `detach_perf_ctx_data()` for per-task events, and
`perf_event_exit_task()`. The syzkaller stack reaches the global walk
from `__free_event()` during a failed `perf_event_alloc()` inside
`__do_sys_perf_event_open()`. `perf_event_exit_task()` is called from
`do_exit()` and from setuid `setup_new_exec()`.

**Step 5.3**
Record: The function RCU-reads `task->perf_ctx_data`, optionally drops
`cd->refcount`, swaps the pointer to NULL, and `call_rcu`s
`free_perf_ctx_data()` (cache free of `cd->data`, then `kfree`). Intel
LBR call-stack save/restore reads the same pointer in
`intel_pmu_lbr_sched_task()` under RCU (`arch/x86/events/intel/lbr.c`).

**Step 5.4**
Record: Reachable from the `perf_event_open` syscall on the failure
unwind, concurrently with task exit. That is the published reproducer.
The buffer itself is only allocated when a PMU has `task_ctx_cache` (LBR
call stack), but the crashing decrement is in generic perf core.

**Step 5.5**
Record: The same double-drop pattern is specific to this global-plus-
exit pair. Earlier fixes in this file (`b455bcb135026`, `cca4980630b3c`)
cover different attach-path bugs and are already in `v7.3.6`.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`. Makefile is
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`. `make kernelversion` is
`7.3.6`. `v7.3.6:kernel/events/core.c` still has `if (!cd ||
!refcount_dec_and_test(&cd->refcount))` in `detach_task_ctx_data()`, and
`perf_event_exit_task()` still calls it without `global_ctx_data_rwsem`.
The same line is at `v7.3.10:kernel/events/core.c:5613`. `v7.3.10` (19
Dec 2026) does not contain `4ce5a917c2c09`. The bug dates from the March
2025 introduction and is in this tree.

**Step 6.2**
Record: Clean apply. The hunk context is present at `v7.3.6` with a line
offset only (function starts at line 5557 there, versus about 5610
upstream).

**Step 6.3**
Record: No other commit in `v7.3.6` or `v7.3.10` adds the `PF_EXITING`
bypass. `git grep immaterial v7.3.10 -- kernel/events/core.c` does not
find this fix’s comment.

## Phase 7: Subsystem

**Step 7.1**
Record: Performance events core (`kernel/events/core.c`). Important: it
is a syscall-reachable core subsystem, and the crash requires a PMU that
uses `perf_ctx_data` (Intel LBR call stack / system-wide
`task_ctx_cache`), not every perf user.

**Step 7.2**
Record: Actively maintained. The mechanism has been in the tree since
2025 and is unchanged in the 7.3 stable series through 7.3.10.

## Phase 8: Impact and risk

**Step 8.1**
Record: Users of system-wide perf events that attach `perf_ctx_data`, on
kernels with `CONFIG_PERF_EVENTS`. The published crash is from
`perf_event_open` as root. Whether an unprivileged user can open the
same events depends on `perf_event_paranoid`; that was not re-tested
here. The oops itself was demonstrated for a privileged syscall.

**Step 8.2**
Record: Task exit concurrent with teardown of the last global ctx-data
event, including the `perf_event_open` error path. Syzkaller hit it in
about two seconds. Timing-dependent, but the window is wide enough to be
reliable under fuzzing.

**Step 8.3**
Record: `REFCOUNT_SUB_UAF`. With `CONFIG_BUG_ON_DATA_CORRUPTION`
(default N in `security/Kconfig.hardening`) `lib/refcount.c` calls
`BUG()` and the report is an oops. Without that option the same site is
`WARN_ONCE`. The refcount saturates instead of wrapping, and the second
`refcount_dec_and_test()` returns false, so this particular double drop
does not by itself double-`call_rcu`. Severity is high: a reproducible
refcount use-after-free warning, and a kernel BUG on hardened configs,
on a syscall path.

**Step 8.4**
Record: Benefit is high for anyone who can hit system-wide ctx-data
events (stable users running perf, and hardened kernels that turn this
into an oops). Risk is low: about a dozen lines, one function, free
still serialized by `try_cmpxchg` and RCU, maintainer-authored, tester-
acked, and already in v7.4 with no follow-up revert.

## Phase 9: Synthesis

**Step 9.1**
For: real syzkaller crash with an oops trace; two reporters; tested;
maintainer fix merged to `perf/urgent` and v7.4; identical vulnerable
sequence in this 7.3.6 tree and in 7.3.10; small and local; exit-path
free matches `PF_EXITING` being set before `perf_event_exit_task()`.

Against: limited to perf ctx-data users; `CONFIG_BUG_ON_DATA_CORRUPTION`
is off by default, so many kernels warn rather than BUG; the reporter’s
second note (setting `cd->global` before `refcount_inc_not_zero()`) is
not what this patch changes.

Unresolved: vineash’s original mail was not fetched separately (the
commit records Reported-by and Tested-by). The stable-list search URL
404’d.

**Step 9.2**
1. Obviously correct and tested? PASS. The bypass matches the documented
   exit caller; vineash tested it; it landed in v7.4 unchanged.
2. Fixes a real bug that affects users? PASS. Syzkaller oops via
   `perf_event_open`, and the same code is in this tree.
3. Important? PASS. Refcount use-after-free; kernel BUG when corruption
   checks are on, otherwise a warning on a syscall path.
4. Small and contained? PASS. One function, +11/−1.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Context is present in v7.3.6.

**Step 9.3**
Record: No device-id, quirk, DT, build, or documentation exception. It
qualifies as an ordinary memory-safety fix.

**Step 9.4**
This 7.3 tree still double-drops `perf_ctx_data` when task exit races
with global detach. The fix is the one that went upstream for that
crash, and it applies as written.

Verification:
- [Phase 1] Parsed subject and tags from the commit message; two
  Reported-by, one Tested-by, Peter’s Signed-off-by, msgid link. No
  Fixes: and no Cc: stable.
- [Phase 1] Curl of https://lore.kernel.org/all/20261208093645.GT2668564
  @noisy.programming.kicks-ass.net/raw quotes yy d’s syzkaller BUG on
  v7.4-rc6 and the stack through `perf_event_open`.
- [Phase 2] Local `detach_task_ctx_data()` (`kernel/events/core.c`
  around 5566) skips `refcount_dec_and_test` only for `p == current &&
  PF_EXITING`, then `try_cmpxchg` + `perf_free_ctx_data_rcu`. Parent of
  the local commit still has `if (!cd ||
  !refcount_dec_and_test(&cd->refcount))`.
- [Phase 2] `include/linux/refcount.h` `__refcount_sub_and_test` warns
  with `REFCOUNT_SUB_UAF` when `old <= 0` and returns false.
  `lib/refcount.c` turns that into `BUG()` only if
  `CONFIG_BUG_ON_DATA_CORRUPTION`.
- [Phase 3] `git blame` on the function: introduced by `506e64e710ff95`;
  `PF_EXITING` lines attributed to the Dec 2026 fix. `506e64e710ff95`
  and `da45c8d5f05143` are ancestors of `v7.3.6`.
- [Phase 3] `git merge-base --is-ancestor 4ce5a917c2c09 v7.4` succeeded;
  the same check failed for `v7.3.6`, `v7.3.10`, and HEAD. `git log
  4ce5a917c2c09..v7.4 -- kernel/events/core.c` has no follow-up to this
  function.
- [Phase 3] `git diff --stat v7.3.6 4ce5a917c2c09^ --
  kernel/events/core.c` shows other drift in the file; the detach and
  exit snippets at `v7.3.6` match the pre-fix body.
- [Phase 4] `b4 dig -c 4ce5a917c2c09` and `-a`/`-w` found one applied
  version and the tip-bot recipient list. Curl retrieved the bug mail
  and Peter’s reply. WebFetch to lore returned 403. Stable-list search
  URL returned 404.
- [Phase 5] Grep: callers are `__detach_global_ctx_data`,
  `detach_perf_ctx_data`, and `perf_event_exit_task`. `do_exit` calls
  `perf_event_exit_task` after `exit_signals()`. `kernel/signal.c`
  `exit_signals()` sets `PF_EXITING`. `fs/exec.c` calls
  `perf_event_exit_task` on non-owner-dumpable exec. LBR sched-task
  reads `task->perf_ctx_data` under RCU.
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`; Makefile
  and `make kernelversion` are 7.3.6. `v7.3.6` and `v7.3.10` both still
  contain the single `refcount_dec_and_test(&cd->refcount)` check.
  `v7.3.10` does not contain the fix.
- [Phase 8] Failure mode taken from the fetched syzkaller oops and from
  `lib/refcount.c` / `security/Kconfig.hardening`
  (`BUG_ON_DATA_CORRUPTION` default N).
- UNVERIFIED: vineash’s separate report mail was not fetched; only the
  commit trailer and Peter’s reply were read. Unprivileged
  `perf_event_open` reachability was not executed on this tree.

**YES**

 kernel/events/core.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 6f83fe43085a1..d683a66813e28 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5610,7 +5610,17 @@ detach_task_ctx_data(struct task_struct *p)
 
 	scoped_guard (rcu) {
 		cd = rcu_dereference(p->perf_ctx_data);
-		if (!cd || !refcount_dec_and_test(&cd->refcount))
+		if (!cd)
+			return;
+
+		/*
+		 * When called from perf_event_exit_task(); the refcount is
+		 * immaterial; simply free the cd.
+		 */
+		if (p == current && p->flags & PF_EXITING)
+			break;
+
+		if (!refcount_dec_and_test(&cd->refcount))
 			return;
 	}
 
-- 
2.53.0

