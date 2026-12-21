Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873884;
	b=QG+AaH2AdQVfPBSUbBpLCzyMpwL8g8EFcaK5qTIYGpBnRZvItmDUofbwvUJ6CFP6FmYR
	 S0gHBrxaz/rboBQ08AgbFWuGsd0KsmgnmeD1pEUgF+lrhDzHUeaNPDG8EV0dhAcjiKw1N
	 IZJszlta1sKsGBNkGpuvVbd+h/eWeFrIrMSfVtR7damPoBYSyICIRRwopBeRMRmLpWn89
	 uzY1cHtQJ/a/VsmdR7fDzReEQWBgmHbyxBYTMziLcWLiBEQKPLOfgiTyPgmvQC22/Ha3/
	 GlLv+z4oyr9mtN/2g7tIkeoHUidS8X1c816QMr+EqGCMzlky+aKaCPopQB6XNzPnstQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=k23sVnxj2WJbDnjKoW1qYIWB3zxyPwrQiC63UaikgoA=;
	b=guWsGYekSzfMN9ic84QtP6iaLZn4lu1X1vZSnPwAwjt64ARQEnr4nU9W1ye8yTmMPm2y
	 fOHFW6ymtjr98XEvVRxRxYg+1AW2N6z87Srh+5iZFNZZWpEnDiCbLmMy8JgbwSwmchdRv
	 XbpG70Hh1v59PgSbcnHnxgxSDNIyutnGUx7ef5ujrLt+gI7EQ4WU4xZm84lyyHZBSSo/c
	 aaQEcUChpKplTswZ69pqxdQfVir+hk39APo9bJ87aBAe/Ss7/VtsqrutzDBTKegbYHuzA
	 VCLDjSNv48fImJm/s3zATXCWZ2nDiRqAbWB6YzPpqHO6BfUNb4dep4cbPVGLT3HKHgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4xuP4YW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DE56073503;
	Mon, 21 Dec 2026 17:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4xuP4YW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D551F000D9;
	Mon, 21 Dec 2026 17:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873883;
	bh=k23sVnxj2WJbDnjKoW1qYIWB3zxyPwrQiC63UaikgoA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d4xuP4YWMVaFzZF1NDC4BoiS3uVFXCuIc4Jfc7dEoLbUb1v5gboNDLlYHZgOI2EIj
	 6saM9iq1FplRC3mdjA5Ay5sVLP1UGaYbyiStz/Tl83eSDlnpqfguziZlk815m5wBOT
	 PepJ31UlQ3tNtHKOA00zU/r/bmlch4zRbo2FAzW7nbcYZU97CtopvPa3vqGM/VElpJ
	 xwjPnSsmSc81ZvVNvvtLdfMCiQcikTwEkhNuar4D2idFIOXfe3Usp7vK4cQisl4fhV
	 po09GDii0b6gQH3OX5qYeOR+UKP3ja3mUerapuQskOXrZzoe+G0K/BHMYKkO/EaEwJ
	 RzlDcZBTWHVng==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Richard Guy Briggs <rgb@redhat.com>,
	Roman Dolgikh <rmd4work@mail.ru>,
	Ricardo Robaina <rrobaina@redhat.com>,
	Bradley Morgan <include@grrlz.net>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>,
	eparis@redhat.com,
	audit@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] audit: free proctitle in context so it can be re-set by fork on exec_binprm
Date: Mon, 21 Dec 2026 11:54:47 -0500
Message-ID: <20261221171316.1184659-372-sashal@kernel.org>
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

From: Richard Guy Briggs <rgb@redhat.com>

[ Upstream commit b09cfc161840ad3544812ad17537b4dc0e40506e ]

Between the actual process startup (fork systemd) and the executable file
replacement (exec), systemd sets a temporary file name (executable file
name in parentheses). If an auditable system call occurs at this point,
the audit context will latch the temporary process name into the cache.
This name will not change again. The patch clears proctitle into the
audit cache when the exec call is made, allowing the new process name to
be latched.

Suggested-by: Roman Dolgikh <rmd4work@mail.ru>
Link: https://github.com/linux-audit/audit-kernel/issues/170
Signed-off-by: Richard Guy Briggs <rgb@redhat.com>
Reviewed-by: Ricardo Robaina <rrobaina@redhat.com>
Reviewed-by: Bradley Morgan <include@grrlz.net>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The proctitle cache in this 7.3.6 tree is never dropped on exec, so a
cmdline sampled between fork and exec stays in every later audit record
for that task. The two-line fix belongs in this tree.

## Phase 1: Commit message forensics

**Step 1.1:** [audit] [free] proctitle in the per-task audit context on
exec so a later record can sample the new cmdline.

**Step 1.2:** Tags on `b09cfc161840` ("audit: free proctitle in context
so it can be re-set by fork on exec_binprm"):
- Suggested-by: Roman Dolgikh <rmd4work@mail.ru>
- Link: https://github.com/linux-audit/audit-kernel/issues/170
- Signed-off-by: Richard Guy Briggs <rgb@redhat.com>
- Reviewed-by: Ricardo Robaina <rrobaina@redhat.com>
- Reviewed-by: Bradley Morgan <include@grrlz.net>
- Signed-off-by: Paul Moore <paul@paul-moore.com> (audit maintainer)
- No Fixes: tag and no Cc: stable. That is expected for a commit in this
  review queue, not a reason to reject it.

**Step 1.3:** systemd, between fork and exec, installs a temporary
cmdline (the executable name in parentheses). If any auditable syscall
runs in that window, `audit_log_proctitle()` stores that string in
`context->proctitle` and never replaces it. Symptom: `AUDIT_PROCTITLE`
stays on the temporary name for the rest of the task, while `comm=` and
`exe=` already show the real binary. Issue #170 shows this on
NetworkManager (`proctitle=(kManager)` with
`exe=/usr/sbin/NetworkManager`), systemd-hostnamed, and syslog-ng. The
reporter's own patch, tested on their 6.1 kernel, changed the post-exec
record to `proctitle=/usr/sbin/NetworkManager --no-daemon`.

**Step 1.4:** Not a hidden bug fix. The subject and body describe a
real, user-visible audit-record bug.

## Phase 2: Diff analysis

**Step 2.1:** One file, `kernel/auditsc.c`, +2 lines. Function modified:
`__audit_bprm()`. Single-file surgical fix.

**Step 2.2:** Before, `__audit_bprm()` only set `context->type =
AUDIT_EXECVE` and `context->execve.argc`. After, it first calls
`audit_proctitle_free(context)`, which `kfree`s the cached string, sets
`value` to NULL, and sets `len` to 0. The next `audit_log_proctitle()`
sees an empty cache and calls `get_cmdline()`. This runs on the
successful-exec path, not on an error path.

**Step 2.3:** Logic/correctness bug in a cache that outlives the data it
describes. `audit_reset_context()` does not free `proctitle`. Only
`audit_free_context()` does, and that runs at task exit.
`audit_log_proctitle()` fills the cache once and then reuses it. Exec
replaces `mm->arg_start`/`mm->arg_end` (ELF: `setup_arg_pages()` then
`create_elf_tables()`) but leaves the cache. The helper is NULL-safe
(`kfree(NULL)`), and it NULLs the pointer, so the later free in
`audit_free_context()` cannot double-free.

**Step 2.4:** Obviously correct and minimal. `__audit_bprm()` is only
reached from `audit_bprm()` when `audit_dummy_context()` is false, so
`context` is non-NULL and not a dummy. The audit context is per-task.
`audit_log_proctitle()` copies into the audit buffer and is only called
from `audit_log_exit()` at syscall exit, which is after `exec_binprm()`
has called `audit_bprm()`. No new API, no lock, no behavior change
except resampling the cmdline after a successful exec. Regression risk
is very low: one extra `get_cmdline()` per successful exec when auditing
is on, which is what the cache was avoiding at the cost of staying
stale.

## Phase 3: Git history

**Step 3.1:** `git blame` on `__audit_bprm()`: the function body dates
to `d9cfea91e97d5` (Richard Guy Briggs, 2013) and `cdfb6b341f0f2`
(2018). `audit_proctitle_free()` was added in `3f1c82502c299` (William
Roberts, 2014, "audit: Audit proc/<pid>/cmdline aka proctitle"). The
lifetime bug was introduced by `c3f3ea8af44d0` (2022-08-26, "audit: free
audit_proctitle only on task exit"), which removed
`audit_proctitle_free()` from `audit_reset_context()` and left it only
in `audit_free_context()`. That commit's own message says the cache
exists to avoid regenerating the string. It is a performance cache, not
a security latch.

**Step 3.2:** No Fixes: tag. The introducing commit `c3f3ea8af44d0` is
an ancestor of HEAD. `git log --oneline --grep=proctitle --
kernel/auditsc.c` shows no later fix of this cache in this tree.

**Step 3.3:** Recent `kernel/auditsc.c` history is unrelated audit/LSM
work. This fix is standalone. Upstream submission was a single patch
(v2, then v3), not a multi-patch series. The "1/5" label on the audit-
tree merge is just pull order next to unrelated audit commits.

**Step 3.4:** Richard Guy Briggs is a long-time audit contributor (he
also wrote `c3f3ea8af44d0`). Paul Moore, the audit maintainer, committed
it.

**Step 3.5:** No prerequisite. `audit_proctitle_free()` is `static
inline` in the same file and already used by `audit_free_context()`.
`git diff cee9395acd804 HEAD -- kernel/auditsc.c` is empty: this file
has not changed since Linux 7.3-rc1, which is the parent of
`b09cfc161840`. The fix cherry-picks cleanly.

## Phase 4: Mailing list and external research

**Step 4.1:** `b4 dig -c b09cfc161840` found https://patch.msgid.link/ef
5bf18a4b3805ec0fe5fb638963ccbdfc01d6fe.1787077711.git.rgb@redhat.com.
`b4 dig -a` shows v2 (2026-08-06) and v3 (2026-08-18). v3 is what was
merged. An earlier draft exported `__audit_proctitle_free()` and called
it from `fs/exec.c`. v2 moved the call into `__audit_bprm()`. v3 reused
the local `context` pointer instead of calling `audit_context()` twice.
Paul Moore merged v3 into audit/dev-staging, then audit/dev, and dropped
a redundant attachment link. No NAKs. He did not add Cc: stable. Bradley
Morgan replied "LGTM" with Reviewed-by.

**Step 4.2:** `b4 dig -w` recipients: linux-audit, LKML, linux-fsdevel,
audit@vger.kernel.org, Paul Moore, Eric Paris, Steve Grubb, Roman
Dolgikh, Ricardo Robaina. The maintainer was on the patch and applied
it.

**Step 4.3:** Issue #170, opened 2025-06-04 by rmd4ctf, labeled "bug" by
Paul Moore. Real audit logs from a running system. The reporter traced
`prctl(PR_SET_NAME, "(yslog-ng)")` in the systemd child, then
`do_execveat_common` of `/usr/sbin/syslog-ng`, and showed that an
audited syscall in between latches the temporary name. Their tested fix
on 6.1 produced the correct post-exec proctitle, including arguments.

**Step 4.4:** Standalone. The other commits in that audit pull
(capability storage, filter accounting, skb length, `unlikely` hints) do
not touch this path.

**Step 4.5:** No stable-list discussion found for this subject. Nothing
on record says it was rejected for stable.

## Phase 5: Code semantic analysis

**Step 5.1:** Modified function: `__audit_bprm()`. Helper used:
`audit_proctitle_free()`. Consumer of the cache:
`audit_log_proctitle()`.

**Step 5.2:** Call chain, verified in this tree:
- `exec_binprm()` (`fs/exec.c`) calls `audit_bprm()` only after
  `search_binary_handler()` returns success.
- `audit_bprm()` (`include/linux/audit.h`) calls `__audit_bprm()` only
  when the context is not dummy.
- `audit_log_proctitle()` has one caller: `audit_log_exit()`, and only
  when `context->context == AUDIT_CTX_SYSCALL`.
- `audit_log_exit()` runs from `__audit_syscall_exit()` / the uring exit
  path's syscall side, at syscall exit, after exec has installed the new
  mm.

**Step 5.3:** `audit_proctitle_free()` only `kfree`s and clears the two
fields. `audit_log_proctitle()` then `kmalloc`s and `get_cmdline()`,
which reads `mm->arg_start`/`arg_end` under `mm->arg_lock`. Those are
set by `setup_arg_pages()` and `create_elf_tables()` before the binfmt
handler returns, so the resample sees the new image.

**Step 5.4:** Reachable from `execve`/`execveat` whenever syscall
auditing is enabled. systemd enables audit on typical distro systems
(the comment on `audit_uring_entry()` in this tree says so). A fresh
`fork` gets a zeroed context from `audit_alloc()` → `kzalloc_obj()`, so
a child that execs with no audited syscall in between is unaffected. The
broken path is any audited syscall in the same task before exec.
systemd's child does that on purpose (mounts, `prctl`, and so on) before
exec. The same task that later serves requests keeps the stale cache
until exit.

**Step 5.5:** No sibling copy of this cache. `comm` and `exe` are read
live at log time. Only proctitle is cached for the life of the task.

## Phase 6: This tree

**Step 6.1:** `git describe HEAD` is `v7.3.6` (`Makefile`: VERSION 7,
PATCHLEVEL 3, SUBLEVEL 6). `__audit_bprm()` in this checkout does not
call `audit_proctitle_free()`. `b09cfc161840` is in the object store and
is **not** an ancestor of HEAD. Its parent is `cee9395acd804` ("Linux
7.3-rc1"), which **is** an ancestor. The bug introduced by
`c3f3ea8af44d0` (2022) is present here.

**Step 6.2:** `kernel/auditsc.c` is identical between 7.3-rc1 and 7.3.6.
Clean apply, no context adjustment.

**Step 6.3:** No other proctitle-refresh fix in this tree's history for
this file.

## Phase 7: Subsystem

**Step 7.1:** `kernel/auditsc.c` is the syscall-audit subsystem.
Criticality: IMPORTANT. It does not run on every machine, but it is the
security audit trail on enterprise and distro kernels, and a wrong
cmdline is a wrong security record.

**Step 7.2:** The file is actively maintained (audit and LSM changes
through 2026). The buggy cache behavior has been in place since 2022,
not added after 7.3 branched.

## Phase 8: Impact and risk

**Step 8.1:** Config-specific (`CONFIG_AUDIT` / syscall auditing) and
then common: every systemd-started service that hits an audit rule
between fork and exec, plus any process that is audited and then execs
in the same task. That is normal service startup, not a rare error path.

**Step 8.2:** Trigger is ordinary service start, not a crafted race.
Unprivileged users do not have to do anything special. The window is the
systemd child setup, which routinely issues audited calls such as
`mount`. Once latched, the bad proctitle is logged on every later
audited syscall of that process.

**Step 8.3:** Failure mode is a permanently wrong `AUDIT_PROCTITLE` (the
full command line, including arguments). `comm` and `exe` stay correct,
so the binary path is not lost, but the arguments and the real argv are.
Severity: HIGH for audit integrity, not a crash or memory corruption.
Stable rules cover this as a real bug that bothers users and an "oh,
that's not good" issue: the audit record does not describe the process
that actually ran.

**Step 8.4:** Benefit is high for anyone relying on audit logs. Risk is
very low (2 lines, existing helper, same-task, NULL-safe, file unchanged
since 7.3-rc1). The reporter already tested the equivalent change and
the maintainer merged this version.

## Phase 9: Synthesis

**For:** User-reported and reproduced; maintainer merged it; two
reviewers signed off; the introducing commit is in this tree; the fix is
two lines and applies cleanly; it restores the cmdline audit is supposed
to record, including arguments `comm`/`exe` do not carry; the stale
value lasts for the life of long-running services.

**Against:** Not a crash, leak, or privilege escalation. `comm` and
`exe` remain accurate. No Cc: stable on the upstream commit. Those do
not outweigh a wrong security log on the common systemd startup path,
given how small and local the fix is.

**Unresolved:** No stable-list thread either nominating or rejecting it.
v1's exact lore message was not in the `b4 dig -a` list (v2 and v3
were); the earlier three-file draft was only seen on a patch-CI page,
and it is not what was merged.

Stable-rules checklist:
1. Obviously correct and tested? **PASS** — maintainer applied v3;
   reporter tested the same behavior change.
2. Fixes a real bug that affects users? **PASS** — issue #170, with
   logs.
3. Important issue? **PASS** — durable corruption of the audit cmdline
   field ("oh, that's not good"), not a crash.
4. Small and contained? **PASS** — +2 lines, one function.
5. No new features or APIs? **PASS** — the merged patch does not export
   anything.
6. Applies to this tree? **PASS** — `auditsc.c` matches the parent of
   the fix.

Exception category: none. It qualifies as a normal bugfix.

This should be backported to the checked-out 7.3.6 tree.

Verification:
- [Phase 1] `git show b09cfc161840`: subject, body, Suggested-by, Link
  to issue #170, two Reviewed-by, Paul Moore's Signed-off-by. No Fixes:,
  no Cc: stable.
- [Phase 2] Diff is two lines in `__audit_bprm()` calling
  `audit_proctitle_free()`. Helper at `kernel/auditsc.c:916` kfree's,
  NULLs `value`, sets `len` to 0. `audit_reset_context()` does not touch
  proctitle. `audit_free_context()` does.
- [Phase 2] `audit_log_proctitle()` (`:1573`) caches only when
  `proctitle.value` is NULL, via `get_cmdline()`.
- [Phase 3] `git blame`: cache lifetime changed by `c3f3ea8af44d0`
  (2022-08-26). `git merge-base --is-ancestor c3f3ea8af44d0 HEAD`
  succeeded. `3f1c82502c299` is also an ancestor.
- [Phase 3] `git log --grep=proctitle -- kernel/auditsc.c`: no later
  refresh fix in this tree.
- [Phase 4] `b4 dig -c b09cfc161840`: v3 thread at the msgid link above.
  `b4 dig -a`: v2 then v3, merged version is v3. `b4 dig -w`: Paul Moore
  and linux-audit were on the submission.
- [Phase 4] Patchew thread: Bradley Morgan "LGTM"; Paul Moore merged to
  audit/dev-staging then audit/dev; no NAK.
- [Phase 4] GitHub issue #170: real logs, reporter's before/after test,
  label "bug".
- [Phase 4] Stable-list search for this subject: no relevant hits.
- [Phase 5] `audit_bprm()` only from `fs/exec.c:1839` after a successful
  `search_binary_handler()`. `audit_log_proctitle()` only from
  `audit_log_exit()` at `:1786`. `get_cmdline()` in `mm/util.c` reads
  `arg_start`/`arg_end`. ELF sets those in `setup_arg_pages()` and
  `create_elf_tables()` before the handler returns.
- [Phase 6] `git describe HEAD` = v7.3.6. `__audit_bprm()` at `:2600`
  has no free. `git merge-base --is-ancestor b09cfc161840 HEAD` failed
  (not in this tree). Parent `cee9395acd804` is "Linux 7.3-rc1" and is
  an ancestor. `git diff` of `kernel/auditsc.c` between that parent and
  HEAD is empty.
- [Phase 8] Failure mode verified from the issue logs and from the cache
  lifetime in this tree: wrong `proctitle` for the rest of the task, not
  an oops.
- UNVERIFIED: exact v1 lore URL (only v2/v3 came back from `b4 dig -a`).
  Not used in the decision.

**YES**

 kernel/auditsc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/auditsc.c b/kernel/auditsc.c
index 2b9ce0b525111..ee7e53d2cd523 100644
--- a/kernel/auditsc.c
+++ b/kernel/auditsc.c
@@ -2601,6 +2601,8 @@ void __audit_bprm(struct linux_binprm *bprm)
 {
 	struct audit_context *context = audit_context();
 
+	/* clear proctitle in audit context to allow replacement */
+	audit_proctitle_free(context);
 	context->type = AUDIT_EXECVE;
 	context->execve.argc = bprm->argc;
 }
-- 
2.53.0

