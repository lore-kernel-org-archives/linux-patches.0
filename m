Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874927;
	b=iSI71P4Kal1XKQep7uN6TrpccNG7l66dpezRCEEyc8KRtiHd3Z08iBNN+PwLJ/N6A/u0
	 paRNW0nTmL9bMoMISvdtO2Uit+6kOu3R7g0rjYH1VJpNHjGGGBNCAMnxtagihGIxDjezw
	 yZvT3Um0ZNOdd5sbM9FShf91lAUdxUuR/pDXhepCXvSpjbGuEIfFzxWCSt97UqG2o6FVk
	 n/+YmogxTp58lH4CFrKKWj2bmV51g4f8OAyU8u6apB1NuFn187qO0aUrKY+GXnjom1fYm
	 JyX81H8xqa3bzrFke/3I/atUv1SoC2KsIZlDzqXRxxHoW4P2iJaii2bfgE2nKL/giAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dJ9ztAVEVW/tid221FOodGxcaM9n6Zr06nCbSqz4rdM=;
	b=393laJgvBDrLTmt9K3Y9w2EAPoa6bJv/WO+O1WI4titGkkFmSQPoqRPnWQHiQn7InndE
	 0DL3G899caWhchnfSVig7D3cQFxpnt26Ltd7BaH2Q0V1e4+cRnVywomyVXhHoI3TMfbFi
	 ELmFtGc4nQJdGM2YboEWLtkCjrZVrjfpJ1fWDOvXJfNb4D8HTtmbczfY2GLDA+mt5xuOV
	 Dn7gv+fMiW4K17prvp5A1UyASxPlvId1SHLEmGRmdCJjikPzZ6gMq7/Ps9hMvJ8lhB7Nv
	 W/Aga4Bv/juQPIdab0iwiu+hFIdNJROmf+bbNp1/oVrnNp7nP6l6kxnKUPrWzH5u6rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpbgDHcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211CC60C21A8;
	Mon, 21 Dec 2026 17:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpbgDHcx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2E191F000E7;
	Mon, 21 Dec 2026 17:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874926;
	bh=dJ9ztAVEVW/tid221FOodGxcaM9n6Zr06nCbSqz4rdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HpbgDHcxOove8SQ4lP3c4rUGMBybTYWJLE0xDeaZ0rDJWkUmQ9UmrJNXmzqYX9piH
	 vqdYgBKnM/YmtBYmo46ywqH4NJhxNqLO+jCum4jFJsvK9nULtoUAusf+YH7L3ba3jd
	 agGrjoef9DJOJpvdbDJ3nNsSxRciVBNu4mE3DBUJdSvOuwA3sPQ8pIpzGDVDk23f8K
	 M5BmkGgYLJH0wUMfL9vvsLZuIsgPgAJPozGDSgMe15/y7b9tJmzkHKGjU0g4U+TudA
	 jioqkUJw68R45SyZSWr5GiqPL3HJZXwa7pAD4bWMuRJO4p7WPBuTyX6oEEPkNElSuA
	 1YSgxwaaKL4Fw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Joel Granados <joel.granados@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mcgrof@kernel.org,
	keescook@chromium.org,
	yzaikin@google.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] sysctl: quiet unused variable warning in fs/proc/proc_sysctl.c:init_header()
Date: Mon, 21 Dec 2026 12:04:17 -0500
Message-ID: <20261221171316.1184659-942-sashal@kernel.org>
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

From: Ethan Nelson-Moore <enelsonmoore@gmail.com>

[ Upstream commit 6d8dc12317c2df7e09e7e3d02413490401a3ea31 ]

The init_header() function uses list_for_each_table_entry() without
using the entry argument. This causes a warning when building with W=1.
Since the code is correct, mark the associated variable as
__maybe_unused.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Signed-off-by: Joel Granados <joel.granados@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `6d8dc12317c2d` to the checked-out **v7.3.6** tree. With GCC
16.2, `W=1`, and the checkout’s `CONFIG_WERROR=y`, I reproduced a build
failure at `init_header()`. Applying the one-line patch made the same
compilation succeed. The patched object was byte-for-byte identical to
the unpatched object built with that diagnostic demoted to a warning.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `sysctl`, the verb is “quiet,” and
  the stated intent is to silence an unused-variable warning in
  `init_header()`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ethan
  Nelson-Moore <enelsonmoore@gmail.com>` and `Signed-off-by: Joel
  Granados <joel.granados@kernel.org>`. The commit has no other
  trailers.
- **1.3 Record:** The author reports that `list_for_each_table_entry()`
  sets `entry` while the loop body uses only `node`. The symptom is a
  `W=1` compiler warning. The message gives no affected kernel version,
  crash trace, or runtime symptom.
- **1.4 Record:** The build consequence goes beyond the subject line. In
  the local configuration, the warning prevents GCC from producing
  `proc_sysctl.o`.

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, `+1/−1`. The only modified
  function is `init_header()`. [Changed declaration]( /home/sasha/linux-
  cve/fs/proc/proc_sysctl.c:209)
- **2.2 Record:** Before and after the patch, the iterator runs for
  `head->ctl_table_size` entries, assigns `node->header = head`, and
  advances `node`. The sole edit adds `__maybe_unused` to the local
  `entry` declaration in the `if (node)` initialization path. [Iterator
  definition](/home/sasha/linux-cve/fs/proc/proc_sysctl.c:23)
- **2.3 Record:** This is a compiler-diagnostic fix. The macro
  initializes and increments `entry`, but the loop condition uses an
  independent index and the body never consumes `entry`. GCC 16.2
  diagnoses that exact variable as set but unused.
- **2.4 Record:** The annotation expands to
  `__attribute__((__unused__))` and applies to one variable. The
  identical object files provide a direct check on runtime regression
  risk for the tested build. [Attribute definition](/home/sasha/linux-
  cve/include/linux/compiler_attributes.h:352)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `18d4b42e9de6` as introducing the
  iterator at this call site. The change that explains the warning is
  `d7a76ec87195`, which removed `entry->procname` from the loop
  condition. That change first reached a mainline release in v6.11 and
  is an ancestor of local `HEAD`. The later `29e1095bb1ad` made the
  pointer `const`.
- **3.2 Record:** There is no `Fixes:` trailer to follow. The
  attribution above comes from inspecting the historical diff and
  checking ancestry.
- **3.3 Record:** The last 20 commits touching the file include const
  conversions, procfs lookup changes, and sysctl fixes. The local
  function retains the size-controlled loop. The submitted patch is
  standalone.
- **3.4 Record:** The path-limited author search found this candidate in
  upstream history and no earlier commit by Ethan Nelson-Moore in the
  searched local sysctl/proc paths. `MAINTAINERS` lists Kees Cook and
  committer Joel Granados for PROC SYSCTL. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:21874)
- **3.5 Record:** The iterator and compiler attribute both exist
  locally. The exact upstream diff passed `git apply --check` and
  compiled in isolation without a prerequisite patch.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. `b4
  dig -a` found one revision, v1. Joel Granados initially could not
  reproduce the warning and asked for the compiler version. Ethan
  identified GCC 16.2, after which Joel said he would take the patch
  into `sysctl-next`. The four-message thread contains no NAK or stable
  nomination. [Original discussion](https://lore.kernel.org/all/20260918
  062338.1039303-1-enelsonmoore@gmail.com/)
- **4.2 Record:** `b4 dig -w` listed Ethan Nelson-Moore, `linux-
  fsdevel`, Kees Cook, and Joel Granados. Both listed sysctl maintainers
  were included. Joel participated in the discussion. [Maintainer reply]
  (https://lore.kernel.org/all/lxanrovazjrvpykivwtqmq2cgj657zfafp5msnk32
  qa5adxbt4@gotthttxuza4/)
- **4.3 Record:** The commit has no `Link:` or `Reported-by:` trailer.
  The thread documents the author’s observation. The number of other
  affected builders is unverified. [Author’s compiler
  details](https://lore.kernel.org/all/CADkSEUhL1bH7BRS-
  cTxA7UHfqdGB=y4RQnoH6aV+d1L2iDQ+qQ@mail.gmail.com/)
- **4.4 Record:** The archive identifies a single `[PATCH]` submission.
  The thread contains no companion patch or dependency.
- **4.5 Record:** Stable-list mailbox searches for the subject and for
  `unused-but-set-variable` with `init_header` returned “No results
  found.” No stable-specific rationale surfaced in those searches.

### Phase 5 — Code semantics

- **5.1 Record:** `init_header()` is the only function changed.
- **5.2 Record:** It has four direct callers. `new_dir()` initializes a
  directory header, `new_links()` initializes a link-table header, and
  `__register_sysctl_table()` initializes a registered table header.
  `setup_sysctl_set()` passes `node = NULL` and skips the annotated
  block. [Directory caller](/home/sasha/linux-
  cve/fs/proc/proc_sysctl.c:977) · [Link caller](/home/sasha/linux-
  cve/fs/proc/proc_sysctl.c:1216) · [Registration
  caller](/home/sasha/linux-cve/fs/proc/proc_sysctl.c:1384) · [Set
  caller](/home/sasha/linux-cve/fs/proc/proc_sysctl.c:1552)
- **5.3 Record:** The function initializes header fields and the inode
  list, associates nodes with their header, and marks the special mount-
  point header when applicable. The changed block performs no
  allocation, locking, or I/O. [Function body](/home/sasha/linux-
  cve/fs/proc/proc_sysctl.c:192)
- **5.4 Record:** One verified runtime path runs from `proc_sys_init()`
  through `sysctl_init_bases()`, the `register_sysctl_init()` wrapper,
  `register_sysctl_sz()`, and `__register_sysctl_table()` to
  `init_header()`. The reported failure occurs when compiling the file,
  before any userspace sysctl operation. [Proc
  initialization](/home/sasha/linux-cve/fs/proc/proc_sysctl.c:1559) ·
  [Base table registration](/home/sasha/linux-cve/kernel/sysctl.c:1446)
- **5.5 Record:** Sibling loops consume `entry`. For example,
  `erase_header()` passes it to `erase_entry()`, `insert_header()`
  passes it to `insert_entry()`, and `new_links()` reads
  `entry->procname`. This supports placing the annotation at this
  declaration. [Sibling iterator](/home/sasha/linux-
  cve/fs/proc/proc_sysctl.c:224)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The working file matched `HEAD` and contained the
  unannotated declaration at line 209.
- **6.2 Record:** The exact upstream hunk applies cleanly. I applied it
  to a temporary copy of the local source and compiled that file with
  the checkout’s Kbuild compiler flags. No adjustment was required.
- **6.3 Record:** The local source and compiler result rule out an
  equivalent fix here. A path-limited history search also surfaced an
  older unused-variable cleanup, `47981787092a`, which removed a
  different variable from `__register_sysctl_table()`.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** — procfs sysctl registration.
  `fs/proc/Makefile` builds this object under `CONFIG_SYSCTL`, which
  depends on `CONFIG_PROC_FS`. Both are enabled locally. [Build
  rule](/home/sasha/linux-cve/fs/proc/Makefile) ·
  [Kconfig](/home/sasha/linux-cve/fs/proc/Kconfig:83)
- **7.2 Record:** The last 20 `fs/proc/` commits show active
  maintenance, including fixes to `kcore`, `task_mmu`, and proc timers.
  The affected iterator predates those changes.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is kernel builders compiling
  proc sysctl support with a compiler and warning settings that diagnose
  this variable.
- **8.2 Record:** On this checkout, GCC 16.2 compiled the unpatched file
  cleanly with ordinary warning settings. With `W=1`, it emitted the
  warning. With `W=1` and the configured `CONFIG_WERROR=y`, it stopped
  at line 209. This is a deterministic build trigger. Runtime privileges
  and timing do not enter into it. [Warning
  selection](/home/sasha/linux-cve/scripts/Makefile.warn:111) ·
  [Warnings-as-errors setting](/home/sasha/linux-
  cve/scripts/Makefile.warn:201)
- **8.3 Record:** **MEDIUM** overall severity. The affected
  configuration cannot produce a required object. The ordinary
  configuration compiled successfully, and the report identifies no
  runtime failure.
- **8.4 Record:** The benefit is restoring a verified strict build. The
  regression risk is very low given the declaration-only scope, clean
  application, successful recompilation, and identical generated object.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the reproducible
  local build failure, successful patched compilation, identical code
  generation, maintainer acceptance, and clean application. The limiting
  factor is the optional `W=1` trigger. Builder prevalence and whole-
  kernel build status remain unverified.
- **9.2 Record:** The local stable rules explicitly include build
  errors. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | GCC 16.2 failed before the
annotation and succeeded afterward. |
| Fixes a real issue affecting users | PASS | Reproduced the author’s
report on the target checkout. |
| Important issue | PASS | Warnings-as-errors prevented compilation of
`proc_sysctl.o`. |
| Small and contained | PASS | One declaration, one file, `+1/−1`. |
| No new feature or API | PASS | Only a local compiler attribute
changes. |
| Applies to this tree | PASS | Exact diff passed the applicability
check and the patched file compiled. |

- **9.3 Record:** The build-fix exception applies.
- **9.4 Record:** The verified build benefit and very low regression
  risk justify backporting this commit to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository root, `HEAD`, release tag, and Makefile
version. Checked for project memory and applicable on-disk `AGENTS.md`
files. Located the candidate by path-limited history and read its full
message and trailers with `git show`. Initial sandbox startup failed
because `/tmp` had exhausted its inodes. The checks succeeded on retry
using authorized commands and checkout-local scratch space. |
| 2 | Inspected `git show --numstat`, the full hunk, the iterator, the
local function, and the `__maybe_unused` definition. Confirmed one
declaration changed. |
| 3 | Ran line-limited `git blame`, inspected the historical iterator
diff, and checked ancestry against v6.10, v6.11-rc1, v6.11, and local
`HEAD`. Checked file history, function-related subjects, author history,
`MAINTAINERS`, and the candidate’s upstream ancestry. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read all four messages from
the saved mailbox. The web viewer could not open the thread and the HTML
stable search returned HTTP 403. The b4 mailbox retrieval succeeded, and
three public-inbox mailbox queries returned explicit no-match responses
for stable discussion. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to verify all four direct callers, the initialization chain,
helper macros, and sibling iterator uses. |
| 6 | Compared the working source with `HEAD`, searched for prior
warning fixes, inspected the older cleanup, ran `git apply --check`, and
applied the exact patch to a scratch copy. |
| 7 | Checked the procfs Makefile, Kconfig dependency, generated
configuration, maintainer entries, and the last 20 subsystem commits. |
| 8 | Extracted the object’s actual GCC command from Kbuild dry runs.
Unpatched ordinary build exited `0`. Unpatched `W=1` strict build exited
`1`. Demoting only the diagnostic produced the warning and exited `0`.
Patched strict build exited `0` without diagnostics. The two resulting
`W=1` objects had identical SHA-256 hashes. |
| 9 | Compared the evidence with the checkout’s stable rules. Removed
the review scratch directory and verified the target source still
matched `HEAD`. Testing covered the affected translation unit. A full
kernel build, boot test, and count of affected users were outside the
verified results. |

**YES**

 fs/proc/proc_sysctl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/proc/proc_sysctl.c b/fs/proc/proc_sysctl.c
index eb10dbec16c59..c312aaa48c6ed 100644
--- a/fs/proc/proc_sysctl.c
+++ b/fs/proc/proc_sysctl.c
@@ -206,7 +206,7 @@ static void init_header(struct ctl_table_header *head,
 	head->node = node;
 	INIT_HLIST_HEAD(&head->inodes);
 	if (node) {
-		const struct ctl_table *entry;
+		const struct ctl_table *entry __maybe_unused;
 
 		list_for_each_table_entry(entry, head) {
 			node->header = head;
-- 
2.53.0

