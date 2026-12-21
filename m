Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874877;
	b=30oD0vql+n+Jzyuq41urZcMrWL34L8BuS+E8ldCpWjS9jzcw5wExGm9I57IxOxsdmOJX
	 K27lyt7chctorrVS7VXNewO1Grs8ek6KCsHTD40WV2+HM3ZTQj4z6+phKv2LYeTvdGn9R
	 tPZwk29OIWjb8JlcIh3+kk9KmWJVaBLILxZiF4+nsmfrVDkDLQQGeqFls948QazcVPmgj
	 JgfB2JahUWSafhWBGHLd//FF229tCwFeg1NavMGd4Av59b4iXQAaesQP7NxPSM0kTNt5e
	 /yoDTQvD0hzcqEvfbvnUjyobEzvOZ3GPZptep5PQ/ULEkRl2iY8rXPz2NHXQxe8AFsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9nmI5teEnOCF22FlZx6HPfULIN+TvFKxZfiXG/wnKn0=;
	b=bCeLMWJFOasg+79y/4KiW8QoruP/7rddAL+56/YLfftuHCkrOPhj5BsADY/uGkIp9ZS2
	 Fh7OLgrWCIq7bvBPLhdKJ8Oitj3eZMEueuO61EIT1H7ndkJYLQPus/G1kIsj50M0aaETV
	 nvAHsO1tZkU3JL+gtUmggWYjMqoMN4l38siaADUFcgoQfBY6CXsNsM6HfQdYArAbf62hc
	 AxWLvkR9SZWwZNV0gNvWjOiutyHmK5cOYiQjTX6ttLv7KfV0AOtoaUOtWpbys0moJ1ub8
	 oa8n0Zdm57/B5ctvh24Qg+RCwV2zvb/E0R/248CW48PC8gvcQWFqLT8jjuhYutwQmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgKKSSKv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F1360BE4FF;
	Mon, 21 Dec 2026 17:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgKKSSKv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484121F000DE;
	Mon, 21 Dec 2026 17:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874877;
	bh=9nmI5teEnOCF22FlZx6HPfULIN+TvFKxZfiXG/wnKn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YgKKSSKvEj43jRKMwk19knH14MY5/WpQrowY+cwIzGCpiva1pjYEDd5E7xtnJcGEJ
	 fGV6E8UqzWirgrkVF79odM7YK+3PZg/pmrn7knAQDuhjBOdsEUbdYkUVlH//KvfgsG
	 GTugGNbQX0q5jRH/aLfNJQ9nBccwYD3zc50MuQlKvH2kyv5nHFSZOycuQbKlJrJQ/D
	 vaph6SB8QRweUB2g+/6DCXyznS+jeQpn/08u1vDBiSbzeMgbuaVctFjqvDyHsopxmD
	 xOeGYZqGdqKeXnvWd8mi4NaEsVWOu6dzlZKatqu/+wzriaP/j5jK4C7BmyyBjl5pGD
	 06MbA4V9qoJXw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shunbo Shi <shishunbo@cmss.chinamobile.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	miklos@szeredi.hu,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] fuse: fix UBSAN warning in fuse_iomap_writeback_range()
Date: Mon, 21 Dec 2026 12:03:48 -0500
Message-ID: <20261221171316.1184659-913-sashal@kernel.org>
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

From: Shunbo Shi <shishunbo@cmss.chinamobile.com>

[ Upstream commit 71b2cafb76c62c0f800daa94fc4c8f32936a4fbb ]

In fuse_iomap_writeback_range() 'ap' is initialized to '&wpa->ia.ap'
unconditionally, but 'wpa' (== data->wpa) is NULL when the writeback
of the first folio of a batch starts: 'data' is zero-initialized in
fuse_writepages() and fuse_launder_folio(), and fuse_writepages_send()
resets data->wpa to NULL after every batch.

Taking the address of a member of a NULL pointer is undefined
behavior.  The bogus initial value of 'ap' is never actually
dereferenced: all uses are either guarded by 'if (wpa)' or run after
'ap' has been reassigned in the 'data->wpa == NULL' branch, where a
new 'wpa' is allocated first.  Still, the expression lets the
compiler assume that 'wpa' is non-NULL for the whole function, which
could break the 'if (wpa)' check below and turn the latent UB into a
real NULL pointer dereference.

This can be observed with a kernel built with -fsanitize=null (not
part of the default CONFIG_UBSAN flag set) when writeback of an mmap
dirty region is triggered, e.g. via msync()/fsync():

  UBSAN: member access within null pointer of type
  'struct fuse_writepage_args'
  Call Trace:
   __ubsan_handle_type_mismatch_v1+0x3f/0x50
   fuse_iomap_writeback_range+0x79c/0xbd0
   iomap_writepages+0x64/0x140
   fuse_writepages+0xe0/0x260
   do_writepages+0xaa/0x360

Initialize 'ap' to NULL when 'wpa' is NULL.  With this change the
warning above is gone while the writeback path is exercised
identically.

Signed-off-by: Shunbo Shi <shishunbo@cmss.chinamobile.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `71b2cafb76c6` to the local v7.3.6 tree.** The first dirty
range in a fresh FUSE writeback context reaches `&wpa->ia.ap` with `wpa
== NULL`. The author observed a UBSAN warning on that path and reported
that the patch eliminated it. I applied the one-line change to a
temporary copy of the exact v7.3.6 source and verified that the
resulting callback matched upstream byte for byte. A production crash is
unverified and is unnecessary to justify this fix. [Upstream commit](htt
ps://linux.googlesource.com/linux/kernel/git/torvalds/linux.git/+/71b2ca
fb76c62c0f800daa94fc4c8f32936a4fbb)

### Phase 1 — Commit message

- **1.1 Record:** `fuse` is the subsystem. The verb is `fix`. The stated
  intent is to eliminate a UBSAN warning in
  `fuse_iomap_writeback_range()`.
- **1.2 Record:** The complete trailer list is `Signed-off-by: Shunbo
  Shi <shishunbo@cmss.chinamobile.com>` and `Signed-off-by: Miklos
  Szeredi <mszeredi@redhat.com>`. The commit has no `Fixes`, `Reported-
  by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or stable `Cc`
  trailer.
- **1.3 Record:** The author reports a null-member-access diagnostic
  during writeback of a dirty FUSE mapping with `-fsanitize=null`, and
  reports that the same writeback completed without the warning after
  the fix. The message gives no affected release. One detail differs
  from the source. When an existing batch is sent and replaced,
  `fuse_iomap_writeback_range()` clears `data->wpa` immediately after
  `fuse_writepages_send()` returns. The send helper itself does not
  clear it.
- **1.4 Record:** This is an explicit correctness fix. Forming the
  member address is the invalid operation. The later checks already
  protect uses of `ap` but occur after the initializer has run.

### Phase 2 — Diff analysis

- **2.1 Record:** One hunk changes one initializer in `fs/fuse/file.c`,
  with one insertion and one deletion. The only modified function is
  `fuse_iomap_writeback_range()`.
- **2.2 Record:** Previously, every entry evaluated `&wpa->ia.ap`. The
  replacement, `wpa ? &wpa->ia.ap : NULL`, evaluates the member
  expression only for an existing request. On the new-request path,
  allocation failure returns `-ENOMEM`, and successful allocation
  assigns `ap` before its first use.
- **2.3 Record:** The bug is undefined behavior from accessing a member
  through a null base pointer during normal writeback. The reported
  symptom is a sanitizer diagnostic.
- **2.4 Record:** Regression risk is very low. An existing request
  produces the identical pointer. A fresh request follows the same
  allocation, error handling, and folio accounting. The patch changes no
  locking, I/O submission, structure layout, or interface.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the initializer to `33826ebbbe4b` (“fuse:
  convert writepages to simple api”), first released in v5.4. Its
  original `fuse_writepages()` explicitly set `data.wpa = NULL`. Commit
  `ef7e7cbb323f` (“fuse: use iomap for writeback”), first released in
  v6.17, carried the initializer into the current callback. Both commits
  are ancestors of the local target.
- **3.2 Record:** There is no `Fixes` trailer to follow. The introducing
  diff, its parent, and release ancestry independently establish the
  origin.
- **3.3 Record:** Local file history includes `5f8b531d751c`, which
  rejects bad inodes during folio laundering, and `c3880a7b10e4`, which
  fixes writeback array capacity. Neither corrects the initializer on an
  ordinary dirty file.
- **3.4 Record:** The author-filtered `fs/fuse/` history through the
  candidate returned only this commit for Shunbo Shi. `MAINTAINERS`
  lists Miklos Szeredi as FUSE core maintainer. He committed and signed
  off the fix.
- **3.5 Record:** No prerequisite patch is needed. The entire v7.3.6
  callback is byte-identical to the candidate’s upstream parent, and the
  submitted hunk applies directly.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the original November 3 submission by
  patch ID despite its different subject. It found one revision, v1. The
  downloaded thread contained the submission alone, with no reviewer
  objection, requested change, or stable nomination. [Original submissio
  n](https://lore.kernel.org/all/20261103032210.5533-1-
  shishunbo@cmss.chinamobile.com/)
- **4.2 Record:** The patch went to Miklos Szeredi, with `fuse-devel`
  and `linux-kernel` copied. His sign-off is present on the final
  commit. A separate linux-next message flagged a missing committer
  sign-off on an earlier commit object; it raised no code concern.
  [linux-next
  message](https://lore.kernel.org/all/awA_aiwBB5gD_eX2@sirena.org.uk/)
- **4.3 Record:** The author’s submission contains the sanitizer trace
  and the before-and-after result. I found no separate reporter or
  independent test result. The number of affected users is unknown.
- **4.4 Record:** The submission is a standalone `[PATCH]`. The revision
  and author searches found no companion patch or later revision.
- **4.5 Record:** I found no stable-specific discussion. Direct stable
  archive requests returned HTTP 403, and targeted `liblore` searches
  returned HTTP 404. The absence of a separate stable discussion remains
  unverified and carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** `fuse_iomap_writeback_range()` is the sole changed
  function.
- **5.2 Record:** FUSE registers it as
  `fuse_writeback_ops.writeback_range`. The iomap range walker
  dispatches to it. Both `fuse_writepages()` and `fuse_launder_folio()`
  supply that operations table and a zero-initialized
  `fuse_fill_wb_data`.
- **5.3 Record:** `fuse_folios_need_send()` and `fuse_pages_realloc()`
  operate inside the existing-request guard. For a new request,
  `fuse_writepage_args_setup()` must succeed before `ap` is assigned and
  passed through to folio accounting.
- **5.4 Record:** For a dirty FUSE file, `fsync()` reaches
  `fuse_fsync()`, then `file_write_and_wait_range()`, `do_writepages()`,
  `fuse_writepages()`, and the iomap folio and range walkers.
  `msync(MS_SYNC)` on a shared file mapping reaches the same filesystem
  sync operation through `vfs_fsync_range()`. This verifies ordinary
  userspace reachability.
- **5.5 Record:** The nearby `fuse_pages_realloc()` also derives an
  address from `data->wpa`, but its sole caller is inside `if (wpa)`.
  `fuse_writepage_args_setup()` derives the address after checking
  allocation success. Neither helper needs a companion change.

### Phase 6 — Local applicability

- **6.1 Record:** At the start of review, `git describe HEAD` returned
  `v7.3.6` at `1a0388846138e`. The shared worktree moved during
  investigation, so I repeated the decisive checks against that exact
  commit. Its `fs/fuse/file.c:2241` contains the faulty initializer.
  Lines 2323 and 2345 establish the two zero-initialized contexts.
- **6.2 Record:** The unmodified upstream patch passed `git apply
  --check` against the pinned file with a 34-line offset. Actual
  application to a temporary copy produced the exact upstream fixed
  callback. No backport adjustment is required.
- **6.3 Record:** The local bad-inode and capacity fixes address
  different conditions. Direct inspection confirms the unconditional
  initializer remains reachable on the target.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, filesystem-specific. The callback
  serves FUSE page-cache writeback. `CONFIG_FUSE_FS` controls the
  filesystem build.
- **7.2 Record:** The last 20 local `fs/fuse/` changes show active
  maintenance, including fixes to folio handling, direct reads, and copy
  replies. Blame establishes that this particular initializer is
  longstanding.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of FUSE files that
  undergo page-cache writeback. Observing the reported diagnostic
  additionally requires null sanitization.
- **8.2 Record:** The invalid expression is reached on the first dirty
  range processed with a fresh context. It requires no race, allocation
  failure, or special mount-administration privilege from the process
  syncing an accessible file.
- **8.3 Record:** **MEDIUM observed severity.** The documented failure
  is a UBSAN warning. The local kernel’s standard UBSAN flags omit
  `-fsanitize=null`, and its Makefile specifies `-fno-delete-null-
  pointer-checks`. I found no demonstrated compiler-induced oops,
  corruption, or security impact.
- **8.4 Record:** **Moderate benefit, very low regression risk.** The
  change removes verified undefined behavior on ordinary writeback using
  a single conditional initializer. The code comparison and application
  test make the trade-off favorable.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** Evidence for backporting includes the reachable null
  state, the author’s sanitizer trace and post-fix test, identical
  callback context, and clean application. The limiting evidence is that
  the observed warning requires extra instrumentation and no independent
  runtime test or production failure was verified.
- **9.2 Record:** The six requested criteria evaluate as follows.

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both pointer states and the
allocation-error path were checked. The author reports exercising
writeback before and after. |
| Fixes a real user-reachable bug | PASS | Fresh writeback evaluates a
member address through NULL. The reported stack matches the local call
path. |
| Important enough for stable | PASS | A sanitizer-confirmed correctness
defect on ordinary filesystem writeback meets the local rules’ real-bug
criterion. Observed severity is medium. |
| Small and contained | PASS | One initializer, one function, one file,
`+1/−1`. |
| No new feature or API | PASS | Only the evaluation of a local pointer
initializer changes. |
| Applies to this tree | PASS | Clean application to the exact v7.3.6
source, with byte-identical post-fix callback. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  regular bug fix.
- **9.4 Record:** The verified writeback defect and clean one-line
  correction justify backporting to `1a0388846138e`.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate with a path-limited subject search. `git
show -s` verified its author, committer, message, and two trailers. |
| 2 | `git show --numstat` and the full hunk verified `+1/−1`. Reading
the complete callback and send helper verified the null guard, reset
location, allocation check, and reassignment. |
| 3 | Range-limited `git blame`, both introducing diffs, and `git merge-
base --is-ancestor` established the v5.4 origin, v6.17 callback
conversion, and target ancestry. Path-limited file, author, and
function-name histories identified related fixes. |
| 4 | `b4 dig -c`, `-a`, `-w`, and `-m` verified the patch-ID match,
revision, recipients, and thread contents. Archive searches found the
separate sign-off message. Direct web access failed, and an independent
stable-list disposition could not be verified. |
| 5 | Semcode was unavailable. Pinned `git grep` and function-body
inspection across FUSE, iomap, filemap, page writeback, `fsync`, and
`msync` verified callback dispatch, both entry points, and the guarded
sibling helper. |
| 6 | `git describe`, the Makefile, and the reflog established the
starting target and subsequent checkout movement. Repeated the source
comparison, ancestry checks, dry-run application, and actual temporary-
file application against `1a0388846138e`. |
| 7 | Read the pinned `MAINTAINERS`, FUSE Kconfig and Makefile, and the
last 20 subsystem commits to verify ownership, build scope, and
activity. |
| 8 | Compared the author’s reported trace with the pinned call chain
and checked the compiler and UBSAN flags. I did not build or boot a
patched kernel. Independent runtime reproduction and a production crash
remain unverified. |
| 9 | Checked the findings against the pinned
`Documentation/process/stable-kernel-rules.rst`. The verdict uses the
observed diagnostic, verified source defect, and clean application. |

**YES**

 fs/fuse/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 767adcf4f78f4..9f2e3e720db71 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -2244,7 +2244,7 @@ static ssize_t fuse_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
 {
 	struct fuse_fill_wb_data *data = wpc->wb_ctx;
 	struct fuse_writepage_args *wpa = data->wpa;
-	struct fuse_args_pages *ap = &wpa->ia.ap;
+	struct fuse_args_pages *ap = wpa ? &wpa->ia.ap : NULL;
 	struct inode *inode = wpc->inode;
 	struct fuse_inode *fi = get_fuse_inode(inode);
 	struct fuse_conn *fc = get_fuse_conn(inode);
-- 
2.53.0

