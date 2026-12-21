Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874189;
	b=VgayfVOvlSH4p69x4IrFxMdfMxmBCpnU9WR4a50oLLUcfrNVdqY7WAFW9BJo/9AtrNQv
	 xUvdXGJdGucJ5bmKcszyH9Od8+0JiFrI+ctcKZ3kD89zDsYXoGcgyY+rrIdpTuZ4A0Qyj
	 Umr+kEjhcecwaVaCzHgrLdgN0NwWjqrfM5KdwTqlYoQSjpM+vVh8tJm+CoZhrK+Z1/qPu
	 RLQn4KuSWc4dqe9BK5S/RpNcmz9KmSJFdU/ALQOKVNTG5IqpGBU7VpQcc0rqDwx4pJXhQ
	 bI7qG/E697tAIoeo5OcBVpFmANjBbuo9XrN1eKFfj0Uu6N9WXuPIuaY82/C/hHBkb0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6pa0C2NN7EIzdh7yHTvqc85zDT9dQ8AYuekOcU04DCc=;
	b=Vfl5avaf6sYREa6P3qu4npdu54hRaGWammi+8Fdp1NVE++dbiSHmp1eO5qMV0aXqvkY3
	 FTwD30sPawG8u2NkY6R5EKHlDjzFiyjsiXlwJm9V+WpbjvEkVQTOlT17bykl9JflHriW4
	 cTgQtOJomNJTySziyfLTGQ4OlkSSsbHkgX6U2Ux8ZEiwEOziQ+fFcKeu8SZkcQQEQUN+X
	 VW60kTCoT6cIApOh79lXssAaKamVPR3h/iiBMLa+G/8nPWI+OM7oDlGZyB5vBq0jrk4VM
	 ybT76Q8gGa3HeAqOqbe73j/Xd72A3BEwJwYfWfUL6OsYkdEHUlSjZVUx2+i7x47zV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTxXuMKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA705609511C;
	Mon, 21 Dec 2026 17:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTxXuMKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251191F000DA;
	Mon, 21 Dec 2026 17:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874189;
	bh=6pa0C2NN7EIzdh7yHTvqc85zDT9dQ8AYuekOcU04DCc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fTxXuMKh+c5CVHwnJfhitO78CVFxLDCl79riy07XrqjYLgqeWJHdvIRUyAmQEYwsj
	 EONGmWRKZt5BxeFEx8FnF0wFvozesmsu1h0xSe/ARJdhNREulMaYBndgkUYR308VZC
	 AnOj2iZyc6riM3zKUxo+/FejA/0fENgCpn3NXfE9Z2lE8RHgzmlcH0pjMWesTyRU4w
	 8ERqWXWhRT27VhcKThrz/u3dT6NJuaDyTbUSEN/MLpxFn4eHjCPNQAVD9HtO9n7Owm
	 sz1XKhXntF62xdmVaqAFrFIZRhILxuPqB/ni5GbIaobVPArBdp1Ekp2yVeaTLsmcOv
	 FbqdK27kgZeow==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Paul E. McKenney" <paulmck@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	frederic@kernel.org,
	quic_neeraju@quicinc.com,
	josh@joshtriplett.org,
	corbet@lwn.net,
	rcu@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] doc: Update stallwarn.rst based on RCU Tasks Trace as SRCU
Date: Mon, 21 Dec 2026 11:57:22 -0500
Message-ID: <20261221171316.1184659-527-sashal@kernel.org>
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

From: "Paul E. McKenney" <paulmck@kernel.org>

[ Upstream commit b3eb16109ae108c3464b0f5f8850ca4b6085561a ]

Now that RCU Tasks Trace has been re-implemented in terms of SRCU,
update stallwarn.rst to remove obsolete verbiage about RCU Tasks Trace
stall warnings.

Signed-off-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `b3eb16109ae1` to the checked-out **Linux v7.3.6** tree. Its
RCU Tasks Trace implementation uses SRCU, but its stall guide still
tells readers to expect `INFO: rcu_tasks_trace detected stalls on tasks`
and to tune that warning with `rcupdate.rcu_task_stall_timeout`. The
conversion removed the code that printed that message. The documentation
patch applies cleanly and preserves the example for classic Tasks RCU,
which still emits its warning.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `doc` (RCU documentation). Action `Update`.
  The stated intent is to bring the stall guide into line with the Tasks
  Trace implementation.
- **1.2 Record:** The sole trailer is `Signed-off-by: Paul E. McKenney
  <paulmck@kernel.org>`. There are no reporter, tester, reviewer,
  acknowledgment, link, `Fixes`, or stable trailers.
- **1.3 Record:** The body identifies the SRCU conversion as the reason
  the warning description became obsolete. It cites no affected release,
  incident, crash, or reproducer.
- **1.4 Record:** This is an explicit documentation fix. The diff
  contains no hidden runtime change.

### Phase 2 — Diff

- **2.1 Record:** One file, `Documentation/RCU/stallwarn.rst`, with 9
  insertions and 13 deletions in two hunks. No function changes.
- **2.2 Record:** The first hunk explains why Tasks Trace has no CPU
  stall warning of its own and drops the separate RCU-sched listing. The
  second narrows the timeout description to classic Tasks RCU and
  removes the obsolete Tasks Trace example. The local RCU design guide
  also describes RCU-sched as a historical flavor consolidated into RCU.
  [Stall guide](/home/sasha/linux-
  cve/Documentation/RCU/stallwarn.rst:125) · [RCU design
  guide](/home/sasha/linux-
  cve/Documentation/RCU/Design/Requirements/Requirements.rst:2543)
- **2.3 Record:** The bug is incorrect diagnostic guidance. A reader
  investigating a Tasks Trace grace period is directed to a message its
  implementation cannot emit.
- **2.4 Record:** The correction is narrow and introduces no runtime
  regression risk. One pre-existing error survives in the edited
  paragraph. It says the timeout is in **seconds**, while the code
  compares it directly against **jiffies**. The parameter reference
  gives the correct unit. [Timeout comparison](/home/sasha/linux-
  cve/kernel/rcu/tasks.h:875) · [Parameter reference](/home/sasha/linux-
  cve/Documentation/admin-guide/kernel-parameters.txt:6424)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the Tasks Trace wording and example
  to `3abf176d64ac3`, first released in v6.3. The wording became stale
  with `c27cea4416a39`, first released in v7.0. Its diff removes the
  exact warning string and the Tasks Trace registration that used the
  old grace-period wait path.
- **3.2 Record:** No `Fixes` trailer exists. I independently verified
  that the conversion is an ancestor of local `HEAD`.
- **3.3 Record:** Recent local history includes `aa7acf34c50b9` (RCU
  typos) and `bea1d19f03644` (another stall cause). The local file still
  contains both obsolete passages. The candidate is standalone despite
  being posted in a series.
- **3.4 Record:** McKenney is a listed RCU maintainer. He authored the
  conversion and related Tasks Trace documentation, including
  `ad6ef775cbeff` on grace-period semantics.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:22933)
- **3.5 Record:** The SRCU conversion is the semantic prerequisite. It
  is present, and no additional patch is needed to apply the
  documentation change.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` returned server errors. The mirrored RCU
  archive yielded v1, posted September 19 UTC, and v2, posted October 7
  UTC. Both have the same patch ID as the candidate. The archive
  returned exactly those two revisions and showed no direct reply,
  objection, or stable nomination on either patch. [Original
  posting]‌(https://lists.openwall.net/linux-kernel/2026/09/19/97) ·
  [Revision 2](https://lists.openwall.net/linux-kernel/2026/10/07/1803)
- **4.2 Record:** Both messages went to `rcu@vger.kernel.org`, copying
  LKML, Meta’s kernel team, Steven Rostedt, and McKenney. The postings
  record no independent review or test endorsement. [Patch
  headers](https://lists.openwall.net/linux-kernel/2026/10/07/1803)
- **4.3 Record:** There is no linked bug report or named reporter. An
  affected-user count is unverified.
- **4.4 Record:** This was patch 1 of 9 in v1 and patch 1 of 10 in v2.
  The v2 cover letter identifies an added tenth patch and additional
  tags. The documentation diff itself is identical across revisions.
  [Series cover letter](https://lists.openwall.net/linux-
  kernel/2026/10/07/1786)
- **4.5 Record:** The stable-list mirror returned no results for the
  exact subject or for a search combining `stallwarn.rst` and `Tasks
  Trace` over the review period. Direct stable-lore access returned HTTP
  403. No stable-specific discussion was verified.

### Phase 5 — Code semantics

- **5.1 Record:** No functions are modified. The relevant existing
  functions are the Tasks Trace wrappers and the classic Tasks RCU
  holdout scanner.
- **5.2 Record:** Classic Tasks RCU registers `rcu_tasks_wait_gp()` as
  its grace-period function and `check_all_holdout_tasks()` as its
  holdout scanner. That scanner calls `check_holdout_task()`. [Grace-
  period registration](/home/sasha/linux-cve/kernel/rcu/tasks.h:1026) ·
  [Scanner registration](/home/sasha/linux-cve/kernel/rcu/tasks.h:1248)
- **5.3 Record:** `call_rcu_tasks_trace()` calls `call_srcu()`, and
  `synchronize_rcu_tasks_trace()` calls `synchronize_srcu()`, both on
  `rcu_tasks_trace_srcu_struct`. Classic `check_holdout_task()` prints
  the retained warning and calls `sched_show_task()`. [Tasks Trace
  wrappers](/home/sasha/linux-cve/include/linux/rcupdate_trace.h:157) ·
  [Classic warning](/home/sasha/linux-cve/kernel/rcu/tasks.h:1112)
- **5.4 Record:** On the classic path, the timeout check in
  `rcu_tasks_wait_gp()` passes a report flag to the holdout scanner.
  Tasks Trace delegates its grace period to SRCU. The documentation
  error is reachable by reading the guide and requires no syscall or
  privilege.
- **5.5 Record:** A scoped search found the obsolete Tasks Trace message
  in the guide and no emitter in the local RCU implementation. Tree RCU
  has its own CPU/task stall message. [Tree RCU
  warning](/home/sasha/linux-cve/kernel/rcu/tree_stall.h:657)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138e`. Both the SRCU implementation and the stale
  documentation are present. [Local SRCU definition](/home/sasha/linux-
  cve/kernel/rcu/tasks.h:1616) · [Obsolete example](/home/sasha/linux-
  cve/Documentation/RCU/stallwarn.rst:227)
- **6.2 Record:** The local document blob is `d7c8eff633174`, exactly
  the candidate’s preimage. `git apply --check --verbose` succeeded
  without adjustments.
- **6.3 Record:** The file history, matching preimage, and current text
  establish that no equivalent correction has resolved either passage in
  this checkout.

### Phase 7 — Subsystem

- **7.1 Record:** **CORE**, RCU. The affected artifact is its diagnostic
  guide.
- **7.2 Record:** The last 20 path-limited RCU commits show active work,
  including SRCU fixes and Tasks Trace torture-test changes. The
  document’s own history still leads back to the older wording.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers diagnosing RCU
  stalls, particularly on kernels with `CONFIG_TASKS_TRACE_RCU`.
  [Configuration guard](/home/sasha/linux-
  cve/include/linux/rcupdate_trace.h:35)
- **8.2 Record:** The misleading guidance matters when a reader looks
  for a Tasks Trace stall message or tries to tune its interval. How
  often readers encounter it is unverified.
- **8.3 Record:** **LOW severity.** The demonstrated failure is
  inaccurate troubleshooting guidance. No crash, corruption, or security
  impact is attributed to the documentation.
- **8.4 Record:** The benefit is concrete and narrowly scoped. It
  removes a nonexistent diagnostic from the guide. Backport risk is very
  low given the matching preimage, clean application, and successful
  rendering.

### Phase 9 — Stable decision

- **9.1 Record:** The local implementation, removed warning emitter,
  exact document preimage, and clean render favor backporting. The
  limitations are the low severity, absence of a documented user
  incident, and the pre-existing timeout-unit error. None undermines the
  Tasks Trace correction.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Verified the changed
  diagnostic claims against both code paths and rendered both document
  versions. |
  | Fixes a real user-facing bug | PASS | The local guide names a
  warning whose emitter was removed. |
  | Fixes a serious runtime issue | FAIL | Impact is limited to
  troubleshooting guidance. |
  | Small and contained | PASS | Two hunks, one documentation file,
  +9/−13. |
  | No new feature or API | PASS | Only prose and example output change.
  |
  | Applies to the local tree | PASS | Exact preimage and successful
  `git apply --check`. |

- **9.3 Record:** The requested documentation-fix exception applies. The
  correction has a practical diagnostic benefit beyond spelling or
  style. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)
- **9.4 Record:** Recommend the backport to v7.3.6 on the verified
  documentation mismatch and clean applicability.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository, checked for its project-memory index,
and read the candidate’s full Git message. No matching memory index was
present. The subject, body, author, and sole trailer match the supplied
candidate. |
| 2 | Read the full patch and `--numstat`, inspected both local
passages, and compared the RCU design guide and parameter reference with
the implementation. Confirmed the scope, RCU-sched consolidation, and
pre-existing units discrepancy. |
| 3 | Ran line-limited blame, path-limited file and author histories,
`git show` on the wording and conversion commits, and `git merge-base
--is-ancestor` against release tags and `HEAD`. Verified both release
boundaries and local ancestry. |
| 4 | Ran `b4 dig -c`, retried, and ran `-a` and `-w`. Direct lookups
failed. Read both mirrored thread mailboxes and their recipients and
reply headers. `git patch-id --stable` yielded
`305cdf21aba3834399830e44cd22ff7cd15320da` for both postings and the
candidate. Checked the cover letter, RCU revision search, and stable-
list searches. |
| 5 | Used scoped source searches and read the wrappers, SRCU object,
classic grace-period registration, timeout comparison, holdout
callbacks, and diagnostic emitters. These establish which warning the
timeout controls. |
| 6 | Checked `git describe`, `HEAD`, Makefile version fields, file blob
IDs, local diff, file history, and patch applicability. Confirmed
v7.3.6, an exact preimage, and a clean application check. |
| 7 | Read the RCU `MAINTAINERS` entry and the last 20 path-limited
subsystem commits. |
| 8 | Checked the config guard and rendered both document blobs to HTML
with Docutils. Both rendered without warnings. Assertions confirmed the
classic warning and parameter heading appear in both, and the obsolete
Tasks Trace example appears only in the original. |
| 9 | Compared those results with the local stable rules and the
requested documentation exception. Independent testing, affected-user
count, and discussion outside the searched archives remain unverified
and carry no weight in the verdict. |

**YES**

 Documentation/RCU/stallwarn.rst | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/Documentation/RCU/stallwarn.rst b/Documentation/RCU/stallwarn.rst
index d7c8eff633174..a986358a5c279 100644
--- a/Documentation/RCU/stallwarn.rst
+++ b/Documentation/RCU/stallwarn.rst
@@ -122,10 +122,11 @@ warnings:
 	of RCU CPU stall warnings, eventually leading to the realization
 	that the CPU had failed.
 
-The RCU, RCU-sched, RCU-tasks, and RCU-tasks-trace implementations have
-CPU stall warning.  Note that SRCU does *not* have CPU stall warnings.
-Please note that RCU only detects CPU stalls when there is a grace period
-in progress.  No grace period, no CPU stall warnings.
+The RCU and RCU-tasks implementations have CPU stall warning.  Note that
+SRCU does *not* have CPU stall warnings, and now that RCU-tasks-trace
+is implemented in terms of SRCU, neither does it.  Please note that
+RCU only detects CPU stalls when there is a grace period in progress.
+No grace period, no CPU stall warnings.
 
 To diagnose the cause of the stall, inspect the stack traces.
 The offending function will usually be near the top of the stack.
@@ -213,21 +214,16 @@ RCU_STALL_RAT_DELAY
 rcupdate.rcu_task_stall_timeout
 -------------------------------
 
-	This boot/sysfs parameter controls the RCU-tasks and
-	RCU-tasks-trace stall warning intervals.  A value of zero or less
-	suppresses RCU-tasks stall warnings.  A positive value sets the
-	stall-warning interval in seconds.  An RCU-tasks stall warning
-	starts with the line:
+	This boot/sysfs parameter controls the RCU-tasks stall warning
+	interval.  A value of zero or less suppresses RCU-tasks stall
+	warnings.  A positive value sets the stall-warning interval
+	in seconds.  An RCU-tasks stall warning starts with the line:
 
 		INFO: rcu_tasks detected stalls on tasks:
 
 	And continues with the output of sched_show_task() for each
 	task stalling the current RCU-tasks grace period.
 
-	An RCU-tasks-trace stall warning starts (and continues) similarly:
-
-		INFO: rcu_tasks_trace detected stalls on tasks
-
 
 Interpreting RCU's CPU Stall-Detector "Splats"
 ==============================================
-- 
2.53.0

