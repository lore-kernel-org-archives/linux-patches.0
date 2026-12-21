Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874060;
	b=fgkyKo1NOMB3Nh/8xhWv8k/oCqLVPAxkPewSH/zg7NvjTR3pStVcyUQd2HbYaJ7j+LD/
	 /lnK6ZOjQvjNltLBzKZx4Aa7Iq5EEuqz36fTke0BvaFp3sB6JdMPQLcnkxJk++NC5UTX3
	 xpgRuzdl+cFT4shQRP+0QO4lSTJ8XFPCs1RNQXNrv3LpQyxSfUSj5nkJYCZgvM2Vq011A
	 Q5bZgkNpX29l1oNYPzQKtPS+ZfICd3SUbHAERfJi16He18ADE2QU/Jae3l/GFUUlZ3G6c
	 Nm8F4as8zExvZ3RQDUGGJRfDYrqsB5iA7ooXM73ydIYXXDEARCB4p+dq/nAgXUgJffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=K7GQpA7Vm96HWcodDdtHWFf3FSqICCSWMw9r0qiZQRA=;
	b=cs39p/37I5CENtT8HCJMQzYc++9vthbfzguKgxX75APRv705Gg2g7lIYaUOpd5dXP4wq
	 CUa76ccKsbXk7KB0Y2sjAsgQv/hVepskUwNkkGL5kFLq0o+hmR6BaAhOgeOi5fXAaxgbP
	 hOfMw8Ey4kob+A3MuveWvgMjCEA1teQkls48gE19zjEtcAxACF7p0w41I9fIS7s60xKMC
	 1dav9cVq5j2GcfOI9MbHtxmDr7cjS6Wd6xB7DNEVFEZSWPAuUy/29Q6l48a2oseswY8HQ
	 IVffqSJ20FHvcYCKcFykM9BKTokX4Kygn6Del4quWZPx0lkZD1QuehKM8oylkuHmcyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyipFzuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B434F607688E;
	Mon, 21 Dec 2026 17:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyipFzuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8124A1F000DD;
	Mon, 21 Dec 2026 17:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874060;
	bh=K7GQpA7Vm96HWcodDdtHWFf3FSqICCSWMw9r0qiZQRA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TyipFzuhTf9lgsomqMmYj8abO4w6VnWY7PzleLFHWxwxex0FK6DWI+YgJnACO5c+5
	 rdzTIaAsgd9SmBlWHRjnyfGh56dnuQoZ7P0FcJ1NhsAz7+eIQakvBndffIWozcnZaS
	 5CGtZoJtD2zCUIsvl38+mMqUJGUH0mw3QvuX5nZWu++wU6rAj650ADR1RdoV/2aAhh
	 w5syG8JhbCJpFVISpvb5tOGGAe6wLdxVL8/Run+U74nAFOMEMBzsFdMfJxvvGxabFW
	 GbZ2R31kLVyqLbj2APtV1wd2KcggEv13qIoq8PtYDEyhKxA9ILKxxUilG9L5biggJ1
	 7OVgTQzOaxgbw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	rostedt@goodmis.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/ftrace: skip gcov symbols when picking a function to probe
Date: Mon, 21 Dec 2026 11:56:13 -0500
Message-ID: <20261221171316.1184659-458-sashal@kernel.org>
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

From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

[ Upstream commit 30af56a227e27b892d34bc44c23298b5274913e3 ]

kprobe_eventname.tc takes the last kallsyms entry whose name ends in
vfs_read and puts a probe on it. On a kernel built with
CONFIG_GCOV_PROFILE_ALL=y the counter symbol gcc emits for the function
sorts after it:

  ffffffff819bd1e0 T vfs_read
  ffffffff845013e0 t __gcov_.vfs_read

so the test picks __gcov_.vfs_read, which is not a function entry, and
the write fails:

  kprobe_eventname.tc: line 10: echo: write error: Invalid argument

Leave those symbols out of the choice. The test then picks vfs_read and
passes; without a coverage build nothing changes, as no such symbol
exists there.

This is the same class of problem as commit 23a4b108accc
("tracing/selftests: Fix kprobe event name test for .isra. functions"),
where a compiler-generated symbol was picked instead of a real function.

Link: https://lore.kernel.org/r/20260925133558.3636030-1-eva.kurchatova@virtuozzo.com
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Shuah Khan <skhan@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `30af56a227e2` to the checked-out **v7.3.6** tree. Its ftrace
selftest still picks `__gcov_.vfs_read` from the reported symbol list
and fails before checking any event name. I ran both versions of the
selector against that input. The patched version picked `vfs_read`, and
the patch passed `git apply --check --index` without adjustment. The
full coverage-kernel test pass was reported by the author. My
independent test covered symbol selection.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **`selftests/ftrace` · `skip`**. Exclude gcov symbols when
selecting a function for the kprobe event-naming test. |
| 1.2 | The four trailers are `Link:` to the original submission,
`Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>`, `Acked-
by: Masami Hiramatsu (Google) <mhiramat@kernel.org>`, and `Signed-off-
by: Shuah Khan <skhan@linuxfoundation.org>`. There are no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, or `Cc` trailers. [Original s
ubmission](https://lore.kernel.org/r/20260925133558.3636030-1-
eva.kurchatova@virtuozzo.com) |
| 1.3 | On the reported GCC build with `CONFIG_GCOV_PROFILE_ALL=y`, both
`T vfs_read` and the later `t __gcov_.vfs_read` satisfy the test’s
pattern. The latter is a coverage counter. Selecting it makes the first
write to `kprobe_events` fail with `Invalid argument`. The author
reports that the test passes with the filter. The report gives no
affected kernel version. |
| 1.4 | This is an explicit test correctness fix. The commit supplies
the triggering input, failing line, error, and result after the change.
|

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `kprobe_eventname.tc`, **+1/−1**. The only hunk
changes the top-level `FUNC` assignment. It changes no function
definition. [Local test, line 8](/home/sasha/linux-
cve/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_eventname.tc:8)
|
| 2.2 | Previously, `tail -n 1` selected the last text-symbol match
ending in `vfs_read`. The added `grep -v __gcov` removes coverage
matches before `tail` runs. The selected name feeds the automatic,
explicit, and grouped event-name checks. |
| 2.3 | **Selection logic error.** The suffix and symbol type do not
distinguish the intended function from the counter in the reported
input. The filter removes the counter while retaining the existing
ordering among the other candidates. |
| 2.4 | The fix is surgical. The filter excludes any candidate line
containing `__gcov`. With only a counter present, it yields an empty
result and the existing `exit_unresolved` guard runs. With no `__gcov`
match, selection is unchanged. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the selector to `8cb0bc9e3f86`, which
introduced the test in 2017. The file is absent from v4.12 and the exact
selector is present in v4.13-rc1 and v4.13. This dates the selector. The
first kernel build to exhibit the reported symbol layout is unverified.
|
| 3.2 | There is no `Fixes:` target. The body cites `23a4b108accc` as an
analogy. Its diff handles duplicate `.isra.` names in `find_dot_func()`,
a separate part of this test. That commit and its predecessor
`604e3548236d` are both ancestors of local `HEAD`. |
| 3.3 | Local file history contains six commits. The two earlier symbol-
selection fixes changed the dotted-function subtest. The original
`vfs_read` selector survived both. |
| 3.4 | The path-limited author search found this candidate in its
upstream history and no earlier Eva Kurchatova commit under
`tools/testing/selftests/ftrace/` in local `HEAD`. Masami Hiramatsu, who
authored the original test, is listed as a tracing and kprobes
maintainer. Shuah Khan is listed as the kselftest maintainer. |
| 3.5 | The fix stands alone. It adds one use of `grep`, which the same
pipeline already invokes. It requires no kernel change or prerequisite
patch. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the original patch by patch ID. `-a` found one
revision, v1. In the three-message thread, Hiramatsu acknowledged the
fix and requested that Khan take it through kselftest. Khan confirmed
taking it upstream. Neither reply raised an objection, requested a
revision, or nominated it for stable. [Hiramatsu’s review](https://lore.
kernel.org/r/20260926213112.9f92e7958c2d12c946799a0f@kernel.org) ·
[Khan’s reply](https://lore.kernel.org/r/c6427104-c510-41d0-8144-
174c002d1dc9@linuxfoundation.org) |
| 4.2 | `b4 dig -w` listed Steven Rostedt, Masami Hiramatsu, Mathieu
Desnoyers, Shuah Khan, and the `linux-kernel`, `linux-trace-kernel`, and
`linux-kselftest` lists. Hiramatsu supplied the explicit technical
acknowledgement. |
| 4.3 | The original submission is the first-hand failure report. An
archive search for the test and counter names returned the submission
and its two replies. The number of affected users is unknown. |
| 4.4 | The submission was a single `[PATCH]`. The revision search and
author/subject search identified no companion patch. |
| 4.5 | Stable-list searches for the subject and symptom returned no
matching discussion. A control query retrieved the v7.3.6 announcement
from that list. I found no independent stable nomination or objection. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | Only top-level shell code changes. `find_dot_func()` runs later
and has its own selector. |
| 5.2 | The kselftest wrapper invokes `ftracetest`. The runner discovers
`.tc` files, calls `run_test` and `__run_test`, checks the case’s
requirements, and sources it from tracefs with `set -e`.
[Wrapper](/home/sasha/linux-
cve/tools/testing/selftests/ftrace/ftracetest-ktap:8) ·
[Runner](/home/sasha/linux-
cve/tools/testing/selftests/ftrace/ftracetest:442) |
| 5.3 | The changed pipeline reads `/proc/kallsyms` using `grep`,
`tail`, and `cut`. The script then writes the selected name to
`kprobe_events`. The local tracefs write handler dispatches that command
to the kprobe event code. [Write handler](/home/sasha/linux-
cve/kernel/trace/trace_kprobe.c:1370) |
| 5.4 | A privileged userspace test run reaches the selector. The runner
requires UID 0, and this case requires `kprobe_events`. Failure of the
first write exits the case before its first naming assertion. [Privilege
check](/home/sasha/linux-
cve/tools/testing/selftests/ftrace/ftracetest:66) · [First
assertion](/home/sasha/linux-
cve/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_eventname.tc:10)
|
| 5.5 | The suffix selector occurs once in the local ftrace suite. A
nearby kprobe test, `probepoint.tc`, likewise excludes compiler-
generated `__pfx_` symbols when inspecting kallsyms. [Sibling
test](/home/sasha/linux-
cve/tools/testing/selftests/ftrace/test.d/kprobe/probepoint.tc:24) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
local script contains the original selector. The checkout defines both
`GCOV_PROFILE_ALL` and `KPROBE_EVENTS`. [Coverage
configuration](/home/sasha/linux-cve/kernel/gcov/Kconfig:40) · [Kprobe
configuration](/home/sasha/linux-cve/kernel/trace/Kconfig:794) |
| 6.2 | Local `HEAD`, the working copy, and the candidate’s parent have
the identical file blob `ba19b81cef39`. `git apply --check --index`
passed. No backport edit is needed. |
| 6.3 | Inspection of line 8 and the path-limited history found no
equivalent gcov fix. The earlier `.isra.` change leaves this lookup
intact. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **Peripheral in runtime scope.** The affected component is the
ftrace kprobe selftest. The patch changes neither the kernel tracing
implementation nor `vfs_read()`. |
| 7.2 | The local ftrace selftest history shows active maintenance.
Examples include `d22c3e0088e8`, which corrected a sibling test’s
unique-symbol check, and `441f25128ec9`, which fixed a first-run error.
|

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are people running this checkout’s ftrace
selftest against a kernel exposing the reported coverage-symbol layout.
|
| 8.2 | The trigger is deterministic for the supplied ordering. The gcov
counter is the last matching entry when the test runs. The normal
harness requires root. The prevalence of that layout across builds is
unverified. |
| 8.3 | **LOW runtime severity.** The observed failure is a false
selftest failure. Its concrete validation impact is that none of the
event-naming assertions run. |
| 8.4 | **Targeted benefit, very low regression risk.** The affected
configuration regains a meaningful test result. The patch changes one
selection pipeline, preserves the result on ordinary input, and applies
to the matching local file. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** first-hand failure and pass report, independently
verified selector behavior, maintainer acknowledgement, identical local
preimage, and clean application. **Against:** benefit is confined to
selftest users with the affected symbol layout. **Unresolved:**
prevalence and an independent end-to-end run on a coverage-built v7.3.6
kernel. |
| 9.2 | **1. Correct and tested — PASS.** Author-reported full pass and
independent selector checks. **2. Real user-visible bug — PASS.** The
submission records the failed write. **3. Importance — PASS for stable
validation.** The false failure prevents the entire case from testing
its stated purpose on the reported configuration. The local stable rules
admit concrete problems that bother users. **4. Small and contained —
PASS.** One line replaced in one script. **5. No new feature or API —
PASS.** **6. Applies locally — PASS.** Verified against the index.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9) |
| 9.3 | No listed exception applies. This qualifies on the merits of
correcting an existing test. |
| 9.4 | The local selector demonstrably makes the wrong choice on the
reported input. Correcting it restores the naming checks for stable
testers at very low cost. |

### Verification

- **Phase 1.** Located the candidate by exact subject in path-limited
  history. `git show` confirmed the author, committer, body, cited
  commit, and four trailers.
- **Phase 2.** Inspected the complete candidate diff, its unrestricted
  `--numstat`, and the full local script. Confirmed one changed
  assignment, three uses of its result for naming tests, and the
  existing empty-result guard.
- **Phase 3.** Ran line-limited blame, inspected the introducing and
  related commits, compared release-tag file contents, searched local
  file and author history, and checked ancestry with `git merge-base
  --is-ancestor`. Cross-checked maintainer roles in `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read all
  three messages. Direct web fetches failed and direct HTTP searches
  returned 403. The b4 archive interface retrieved the thread. Its
  stable-list subject and symptom queries returned 404, while the
  control query returned two messages from the stable list.
- **Phase 5.** With no semcode tool available, traced the wrapper,
  runner, requirements check, shell case, and tracefs write handler in
  source. Searched sibling tests for the same selector and related
  filters.
- **Phase 6.** Checked `git describe HEAD`, the Makefile version, local
  source, blob identities, file history, and `git apply --check
  --index`. Both script revisions passed `sh -n`.
- **Phase 7.** Inspected the latest 20 commits scoped to
  `tools/testing/selftests/ftrace/` and verified the sibling unique-
  symbol fix touched a different test.
- **Phase 8.** Executed the selectors extracted from both Git revisions
  under `/bin/sh`. On the reported input, the result changed from
  `__gcov_.vfs_read` to `vfs_read`. Both picked `vfs_read` on ordinary
  input and on the host’s live kallsyms. Additional fixtures verified
  dotted-symbol preservation, counter-only input, and no-match behavior.
  **Unverified locally:** a full tracefs run on coverage-built v7.3.6.
  The host ran `7.3.4+deb14-amd64` as UID 1000, without access to
  `kprobe_events`.
- **Phase 9.** Compared the observed failure, test results, patch scope,
  and clean application with this checkout’s
  `Documentation/process/stable-kernel-rules.rst`.

**YES**

 .../testing/selftests/ftrace/test.d/kprobe/kprobe_eventname.tc  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_eventname.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_eventname.tc
index ba19b81cef39a..0688a5c47d1ea 100644
--- a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_eventname.tc
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_eventname.tc
@@ -5,7 +5,7 @@
 
 :;: "Add an event on function without name" ;:
 
-FUNC=`grep " [tT] .*vfs_read$" /proc/kallsyms | tail -n 1 | cut -f 3 -d " "`
+FUNC=`grep " [tT] .*vfs_read$" /proc/kallsyms | grep -v __gcov | tail -n 1 | cut -f 3 -d " "`
 [ "x" != "x$FUNC" ] || exit_unresolved
 echo "p $FUNC" > kprobe_events
 PROBE_NAME=`echo $FUNC | tr ".:" "_"`
-- 
2.53.0

