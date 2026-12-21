Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874700;
	b=KSFB+/EGXx2Bpdrr93XtUAjtlY5pX7VvyIFADj4zuQ/GGAWuDAqpiQEg6ZCoYY30VBjU
	 mCae8CLmELeQ+0/NBTNlUQqKnh7cr5IGzslM+8VuJUxbUi+t7+yXb5z+p5Z4+fGExqfj2
	 6cYo5myjXdqAza0Z7tmYA7uA3B8sknzO4uCp5/R/SJcQ9XuS2hrEwsrjW5pwE3n5RNZi7
	 dfbSLj5SvFYF4d+XK1HDb+20f8kLhOECc84WN9HqpVToUelOnhqTcCFDhw6v4v8ZvJKfO
	 i+Zc5tEsPQ+f3kX9DcTIMhqmFi7i0fCx+OT9gcf1X/XnVNtjRjA70YAaChi01NeQNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2SauabusGU1d94BeTpakeSkhbig6VwciKK4SaeYQ7iY=;
	b=yjcX3NFNiuEexC4T/j6mUBTpvttKAqqXt8TwELojKtHMON6dVAIc2KTr8RU8HKo629UF
	 gUHllLBav3msWsWzomaKn2dA+ymxwvy4x5uL9Sea4TLbvaKLN2czoPkdpVb/JlUvd5SnJ
	 mKc4fBN2rUlf7UDLLNfZPzEDJfqigxfbZ0Rl5D1yNQJGJ7cWAzmCgG6MPoGK2uhPTPjgO
	 m30JI8E0Nad8RcuoNjKRyeESkhZAa2cdAq+FgESA9fTbvbA+xzrr1NADeCPrOrcYLl/2e
	 XBdoIT4YVRRkZxKnxJYafpHQwwGbrrhas5ySHZwDKe2QD2eIectI+LrFdjFnVd9Ovtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orEfzOyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F9C60B6204;
	Mon, 21 Dec 2026 17:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orEfzOyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825541F008B4;
	Mon, 21 Dec 2026 17:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874700;
	bh=2SauabusGU1d94BeTpakeSkhbig6VwciKK4SaeYQ7iY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=orEfzOyhsKcudQuPTAKgP1TyPqZDr5binyZYFxoc+Durf00my/YHrjpeBc03kKz7a
	 gP7NCnmdr5HVpyUCJ3YADZXAMaUsky0ENw23LaDlbx5aQ/C5o7bIGZlGelUwxniFHy
	 6FpI61nOdnaNtmz96M7CCqs2hzjHmWXP288l1VCUfvpYkE2nSw1yfaL0FDQQ71bgvi
	 nE1saFMlRPJ2UeIAKdwvvDSgjXxuh7Zrz9d68ghCsp5uxdH0hAZdQ4XaCTDxvfHxyY
	 imlvZ1IEIzRKQxPj6r23KsR7JFN7QRTsT4cQr2shjZbmKTqv/NIsP4BF7+IoEoON1Z
	 6JX+XJ5lFEq9g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	syzbot+344c09c64fcd8d3d2782@syzkaller.appspotmail.com,
	Dominique Martinet <asmadeus@codewreck.org>,
	Sasha Levin <sashal@kernel.org>,
	ericvh@gmail.com,
	lucho@ionkov.net,
	v9fs-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] 9p: don't WARN_ONCE on racy symlink fid lookup failure
Date: Mon, 21 Dec 2026 12:02:08 -0500
Message-ID: <20261221171316.1184659-813-sashal@kernel.org>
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

From: Deepanshu Kartikey <kartikey406@gmail.com>

[ Upstream commit 64f350a594f97afd590a278f4c4d9c1e99092f14 ]

v9fs_init_request() WARN_ONCE()s when v9fs_fid_lookup() fails for a
symlink read via the page cache. This is a benign TOCTOU race: a
concurrent unlink()/rename() can remove the target between the walk
finding the dentry and p9_client_walk() completing, so the lookup
legitimately fails with -ENOENT (observed: dentry=/file0, err=-2).

With panic_on_warn=1, this WARN escalates to a full kernel panic --
an unprivileged local DoS reachable by racing mount() against a
concurrent unlink/rename.

Return the error directly instead of WARN_ONCE().

Reported-by: syzbot+344c09c64fcd8d3d2782@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=344c09c64fcd8d3d2782
Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
Message-ID: <20260725014448.18711-1-kartikey406@gmail.com>
Signed-off-by: Dominique Martinet <asmadeus@codewreck.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `64f350a594f97` to the checked-out **v7.3.6** tree. It contains
the exact error path syzbot observed. A 9p symlink lookup returned
`-ENOENT`, but the kernel issued `WARN_ONCE` and substituted `-EINVAL`.
With `panic_on_warn=1`, that warning can panic the kernel. The candidate
preserves the lookup error, applies cleanly, and matches the patch that
passed syzbot’s test. [Local error path](/home/sasha/linux-
cve/fs/9p/vfs_addr.c:168) · [Diagnostic
report](https://syzkaller.appspot.com/x/report.txt?x=147a5fde580000) ·
[Syzbot test
results](https://syzkaller.appspot.com/bug?extid=344c09c64fcd8d3d2782)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `9p`. Action “don't WARN_ONCE.” The stated
intent is to return an error when lookup of a symlink’s 9p file
identifier (fid) fails. |
| 1.2 Trailers | `Reported-by:
syzbot+344c09c64fcd8d3d2782@syzkaller.appspotmail.com` · `Closes:
https://syzkaller.appspot.com/bug?extid=344c09c64fcd8d3d2782` · `Signed-
off-by: Deepanshu Kartikey <kartikey406@gmail.com>` · `Message-ID:
<20260725014448.18711-1-kartikey406@gmail.com>` · `Signed-off-by:
Dominique Martinet <asmadeus@codewreck.org>`. These are all five commit
trailers. The test confirmation appears separately in the bug thread. |
| 1.3 Body | The author attributes the failure to a pathname
disappearing during lookup and reports `err=-2`. The message describes a
conditional panic and claims unprivileged local denial of service. It
identifies no affected kernel version. The diagnostic report verifies
the failed walk and errno. The privilege claim is assessed in step 8.2.
|
| 1.4 Hidden fix | The defect is explicit. The diff also corrects a
second observable consequence on systems that continue after the
warning: callers receive the original lookup errno. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/9p/vfs_addr.c`, one function,
`v9fs_init_request()`, **+4/−1**. Three additions are a comment. |
| 2.2 Before and after | In the file-less symlink branch, the code calls
`v9fs_fid_lookup()` and drops the dentry reference with `dput()`.
Previously, `IS_ERR(fid)` jumped to `no_fid`, warned, and returned
`-EINVAL`. The replacement immediately returns `PTR_ERR(fid)`. |
| 2.3 Mechanism | A fid lookup is fallible even after a dentry reference
has been obtained. The shared error label treated that ordinary lookup
failure as a violated kernel invariant. The patch corrects the error
handling without changing synchronization. |
| 2.4 Quality | The return comes after `dput()` and before any
dereference of `fid`. Netfs already frees the request when this callback
returns a negative errno. The behavioral change covers every error
pointer from this lookup, including errors other than `-ENOENT`. The
separate missing-alias and missing-open-fid checks retain their warning.
|

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `712da38d134b6` (“9p: Enable symlink caching in page
cache”) introduced the symlink branch and its jump to `no_fid`. The
commit is absent from v7.1, present in v7.2-rc1, and an ancestor of
local `HEAD`. The shared `-EINVAL` error path predates that change. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspection of the blame-identified commit confirms that it added exactly
the affected lookup and jump. |
| 3.3 File history | The subsequent substantive local change to this
file, `c60ae98c5aa64`, concerns write-size accounting in
`v9fs_issue_write()`. The symlink error branch still matches its
upstream pre-fix form. |
| 3.4 Author | The path-limited author search found this candidate alone
through the candidate commit and no matching commits through local
`HEAD`. `MAINTAINERS` lists signatory Dominique Martinet as a 9p
maintainer. It does not list author Deepanshu Kartikey in that role. |
| 3.5 Prerequisites | The symlink-caching implementation is present. The
candidate introduces no helper, type, or interface. Its parent’s entire
`vfs_addr.c` blob matches the local file, so it can stand alone here. |

## Phase 4 — Mailing list and bug report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the submitted patch by
patch ID. The thread contains two author reminders and Martinet’s
upstream acceptance. `b4 dig -a` found the unnumbered v1 and diagnostic
forwards. No later revision, objection, requested change, or stable
nomination appeared in the retrieved thread.
[Submission](https://lkml.iu.edu/2607.3/02222.html) · [Maintainer
reply](https://lkml.iu.edu/2609.1/13509.html) |
| 4.2 Recipients | `b4 dig -w` identified all three listed 9p
maintainers, reviewer Christian Schoenebeck, the v9fs and linux-kernel
lists, and syzbot. Martinet replied. The other recipients’ inclusion
does not establish that they reviewed the code. |
| 4.3 Bug and test | The dashboard lists three crash entries on
`1590cf032971` (v7.2-rc4) and a C reproducer. An instrumented run
identified `-ENOENT` from the single-component 9p walk. On July 25,
syzbot reported that the proposed patch passed. Its patch ID matches the
candidate exactly. The later October warnings were on a revision with
the original file blob. The number of affected production users is
unknown. [Bug and test
history](https://syzkaller.appspot.com/bug?extid=344c09c64fcd8d3d2782) ·
[Diagnostic
result](https://syzkaller.appspot.com/x/report.txt?x=147a5fde580000) ·
[Tested
patch](https://syzkaller.appspot.com/text?tag=Patch&x=12e02232580000) |
| 4.4 Series | The two diagnostic patches distinguished the warning
sites and traced the source of `-ENOENT`. Neither supplies code needed
by the submitted fix. [First diagnostic
submission](https://lkml.iu.edu/2607.3/00848.html) · [Second diagnostic
submission](https://lists.openwall.net/linux-kernel/2026/07/24/2391) |
| 4.5 Stable discussion | The stable-list subject and bug-ID searches
found no matching discussion. Direct archive requests returned HTTP 403,
and the list-filtered lore query returned no match. Archive coverage is
therefore unverified. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `v9fs_init_request()` is the only modified
function. |
| 5.2 Caller | 9p registers it as `v9fs_req_ops.init_request`.
`netfs_alloc_request()` calls it during request initialization. The
reported invocation ran in task context during pathname resolution. [9p
registration](/home/sasha/linux-cve/fs/9p/vfs_addr.c:210) · [Netfs
caller](/home/sasha/linux-cve/fs/netfs/objects.c:84) |
| 5.3 Callees | `d_find_any_alias()` takes a dentry reference.
`v9fs_fid_lookup()` can obtain a fid via `p9_client_walk()`. The walk
propagates RPC errors and can itself return `-ENOENT` for an incomplete
walk. The lookup also explicitly handles a dentry becoming unhashed.
[Dentry reference](/home/sasha/linux-cve/fs/dcache.c:1183) · [Fid
lookup](/home/sasha/linux-cve/fs/9p/fid.c:189) · [9p
walk](/home/sasha/linux-cve/net/9p/client.c:1033) |
| 5.4 Reachability | The recorded userspace stack passes through
pathname resolution, `v9fs_vfs_get_link_dotl()`, `page_get_link()`,
`netfs_read_folio()`, and `netfs_alloc_request()`. Local code confirms
that reading the symlink folio supplies a null `struct file *`,
selecting the modified branch. [Syzkaller
stack](https://syzkaller.appspot.com/bug?extid=344c09c64fcd8d3d2782) ·
[Local page-cache read](/home/sasha/linux-cve/fs/namei.c:6475) |
| 5.5 Sibling behavior | The uncached 9P2000.L symlink implementation
already propagates a failed `v9fs_fid_lookup()` with `ERR_CAST(fid)`.
The candidate gives cached reads the same error semantics. [Uncached
symlink lookup](/home/sasha/linux-cve/fs/9p/vfs_inode_dotl.c:902) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The checked-out source still takes `goto no_fid` on the
symlink lookup error. [Local branch](/home/sasha/linux-
cve/fs/9p/vfs_addr.c:172) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` passed on the candidate diff. The working file, `HEAD` blob,
and upstream parent blob all hash to
`13cf87a5f90cb75783b57a6beabd91d034a26f5f`. No adjustment is needed. |
| 6.3 Equivalent fix | The scoped history search found no equivalent
fix, and direct inspection confirms both the warning and the `-EINVAL`
return are reachable from the affected branch. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, filesystem-specific.** The change is
confined to the 9p filesystem client. Netfs and VFS are callers, but the
patch changes neither. |
| 7.2 Activity | The latest 20 commits touching `fs/9p` include recent
fixes to link counts, cache reporting, and session lifetime. The symlink
branch has a separately identifiable introduction in `712da38d134b6`. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_9P_FS` and a 9P2000.L mount
with `CACHE_META` or `CACHE_LOOSE` set, including `cache=loose`. This is
the condition under which the symlink operation uses `page_get_link()`.
[Cache dispatch](/home/sasha/linux-cve/fs/9p/vfs_inode_dotl.c:927) ·
[Cache modes](/home/sasha/linux-cve/fs/9p/v9fs.h:66) |
| 8.2 Trigger | A symlink needs a page-cache read and its fid lookup
fails. The report verifies userspace reachability and the failed walk.
Its sample task shows UID 0. An independently demonstrated unprivileged
trigger on v7.3.6 and the production trigger frequency are both
unverified. Neither is needed for the verdict. |
| 8.3 Severity | **CRITICAL when `panic_on_warn=1`** because the warning
path calls `panic()`. With the default setting, the observed failure
produces a warning and the caller receives the wrong errno. The
diagnostic run directly establishes the warning. The conditional panic
follows from local kernel code. [Panic
implementation](/home/sasha/linux-cve/kernel/panic.c:528) · [Sysctl
documentation](/home/sasha/linux-cve/Documentation/admin-
guide/sysctl/kernel.rst:893) |
| 8.4 Trade-off | **High benefit for affected configurations, low
regression risk.** One executable-line replacement removes the panic
condition and restores the real errno. The caller already handles
negative errors, and the dentry reference has been released. |

## Phase 9 — Stable rules and decision

**9.1 Record:** The observed walk failure, matching successful patch
test, conditional kernel panic, and exact local source match favor
backporting. The main behavioral consideration is that *all* fid lookup
errors on this branch now propagate. The helper’s error contract and the
uncached sibling support that choice. Local runtime behavior was not
independently tested.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Correct error-pointer
handling after `dput()`. Syzbot tested the identical patch ID. |
| Fixes a real user-reachable bug | **PASS** | The reported stack and
instrumented `-ENOENT` identify the affected path. |
| Fixes an important issue | **PASS** | A legitimate filesystem lookup
error can cause a kernel panic under the documented setting. |
| Small and contained | **PASS** | One function, +4/−1, one executable-
line replacement. |
| No new feature or API | **PASS** | Uses the existing lookup and netfs
error contracts. |
| Applies to the local tree | **PASS** | Matching preimage and
successful dry run on v7.3.6. |

**9.3 Record:** No exception category is needed. This qualifies as an
ordinary runtime bug fix.

**9.4 Record:** The verified warning-to-panic path and the tested,
cleanly applicable correction justify backporting this commit to v7.3.6.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master` with a file-limited
history search. Read the commit body and extracted its trailers with
`git show`. |
| 2 | Checked the full unified diff, `--numstat`, `--shortstat`, and
`--check`. Read the local function through its error label. Confirmed
+4/−1, one function, and the old `-EINVAL`. |
| 3 | Blamed lines 163–196, inspected `712da38d134b6`, and checked
ancestry against v7.1, v7.2-rc1, v7.2, and `HEAD`. Read the file
history, searched the function and author within the relevant paths, and
checked `MAINTAINERS`. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. Read the four-message
submission thread and the bot’s test reply. Checked the dashboard,
diagnostic report, tested diff, and October retest revisions. `git
patch-id --stable` returned `e662ffb9cf2484c8e6a89949b3fde24ebdeb829c`
for both tested and committed patches. Direct lore web requests failed,
but `b4` recovered the submission and review. Stable-list searches
yielded no match. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace the registered callback, VFS and netfs read path, fid walk,
dentry release, unlink and rename handling, and uncached sibling. Cross-
checked the read path against the syzbot stack. |
| 6 | Checked `git describe HEAD`, the Makefile version, file status,
ancestry, local history, and blob hashes. Ran `git apply --check
--verbose` successfully. The tracked file remained unmodified. |
| 7 | Read the 9p `MAINTAINERS` entry, Kconfig, and the latest 20 path-
limited subsystem commits. |
| 8 | Read the protocol and cache dispatch, cache-mode definitions,
netfs error cleanup, `check_panic_on_warn()`, and the sysctl
documentation. The sample report establishes userspace reachability.
Unprivileged reproduction on this checkout and production incidence
remain unverified. |
| 9 | Compared the results with the local stable rules and verified the
candidate is in `origin/master`. Runtime test evidence comes from
syzbot. No local kernel build or runtime test was performed. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |

**YES**

 fs/9p/vfs_addr.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/9p/vfs_addr.c b/fs/9p/vfs_addr.c
index a48cc34b9a23a..0a0564ecaeb4c 100644
--- a/fs/9p/vfs_addr.c
+++ b/fs/9p/vfs_addr.c
@@ -169,13 +169,16 @@ static int v9fs_init_request(struct netfs_io_request *rreq, struct file *file)
 			goto no_fid;
 		p9_fid_get(fid);
 	} else if (S_ISLNK(rreq->inode->i_mode)) {
+		/* racing unlink/rename can make this fail with -ENOENT;
+		 * that's expected, not a kernel bug, so don't WARN
+		 */
 		dentry = d_find_any_alias(rreq->inode);
 		if (!dentry)
 			goto no_fid;
 		fid = v9fs_fid_lookup(dentry);
 		dput(dentry);
 		if (IS_ERR(fid))
-			goto no_fid;
+			return PTR_ERR(fid);
 	} else {
 		fid = v9fs_fid_find_inode(rreq->inode, writing, INVALID_UID, true);
 		if (!fid)
-- 
2.53.0

