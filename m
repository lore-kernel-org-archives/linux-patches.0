Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874173;
	b=ZFnYPRVvjRREeRdhYGwmUJY6BYTek42LuZI+FBCDQv5ov4b3BPYxR16lfLjJn4Y2+8OO
	 22eKoO9PyFpePREBgCeOji4hmL0F2wSuAuiqQbcxQZepZDusEvocM5IY6yct1c/WjN74m
	 +9QC78zYXb2d22sJ/pigY7ZpibX7WYvhOG05JN3ksn6Zjv6lOhtMbul5deprgtr9h2/Du
	 4MPoaNXYKuWH/U7YTchiDE1tcIOPJB0Hher+EmMeWHyYYMS/lDPh+CLTKYkJgBIc2/OP6
	 KmbdhGJTXFjMtFN9YQCJStFOeGFz4zv2GjvRjdfY4LY6g/SNYwSiePATuNle4c3+y4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ap/V+EwdAvd90AEmS2jb89JXeyaOx5xGUetPOCEZLRc=;
	b=fJ5mnc6bDrTfAHn+z2fCo8xcYHw9zSBghT8PLpF/kA4mKj6cQFTqWovmW8/RNrPxdN/1
	 jxXrwi9KCXKoqvv1plhk0eXQfBdWLRY+d0nRXquZTeYjnFezX04Je7W5nE4r+BFSYSDmJ
	 Bf7h7Xrb/MgfIcAoQAt1EIcdTxpfEdfI6X6UXnhWPRGinmu9lxNdLq7Cbe3C1sbb2Qng3
	 OT/PB6C2YSMi3cxp2k0rHcH3NlTBRRaWNxSG1DTfZKMM2aldQ8eZxpUAoj4YrPW02/pDO
	 7arREngG3OqUDqhgxKegpHw8ARZrykL0RasmEtxyGXfXst0Kw0um3i4jb/FZuORF71A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPlzguZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CDD60EE545;
	Mon, 21 Dec 2026 17:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPlzguZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B87D1F000DD;
	Mon, 21 Dec 2026 17:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874173;
	bh=Ap/V+EwdAvd90AEmS2jb89JXeyaOx5xGUetPOCEZLRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jPlzguZJmsAqNyzksMOiZEo6XmKn3csaT/zLANGnmNOar6ilahvN2gQWwA/VQ/KCJ
	 r6xY8Ad4EKgb5BIdovfpOA2tmy8pog98E3aRG1lMjhpwrzTshA92azHKS9QsinQfnt
	 PDINrmCc4I6SI/pI4w+5NLjlHY3Ofcp0D4My/GVNioDmSEJvoLobAg4wYDh32PZvsx
	 7y7yHoJA3eXHUeX3AfkixZbE2g2MJygxFCT/+xGpwDXuYa8vURzezFbfYj5e9uQLA+
	 pNuL3SCnxYkcc32/9/c9hDH3shy+YRzQ6XrI4Fv8f5GZ+No9fPf6VKRF138D/T1QoK
	 OknXqpGczM9Qg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: defrag: prevent inode truncated to zero from not being defragged again
Date: Mon, 21 Dec 2026 11:57:14 -0500
Message-ID: <20261221171316.1184659-519-sashal@kernel.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit b5af0db0ede2b3897a4313f2f5a4baa1476708c1 ]

If we add an inode to autodefrag and the inode is truncated to an i_size
of zero before it's picked by autodefrag (run by the cleaner kthread),
we exit btrfs_run_defrag_inode() leaving the BTRFS_INODE_IN_DEFRAG flag
set in the inode, which prevents the inode from being auto defragged in
the future until it's evicted, loaded again and small writes happen to
it again.

Fix this by clearing BTRFS_INODE_IN_DEFRAG before we check if the current
offset is at or beyond the inode's i_size.

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `b5af0db0ede2` to the checked-out **Linux v7.3.6** tree. Its
Btrfs cleaner can discard the only queued defrag request while leaving
the inode marked as queued. I reproduced the effect in a focused test of
the local worker and queue functions. After a truncate to zero, the
original code rejected the next enqueue and the patched code accepted
it. The upstream patch applies cleanly.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem:** `btrfs: defrag`. **Verb:** `prevent`. The intent
is to keep a file eligible for automatic defragmentation after it has
been truncated to zero and written again. |
| 1.2 | The complete trailers are `Reviewed-by: Qu Wenruo
<wqu@suse.com>`, `Signed-off-by: Filipe Manana <fdmanana@suse.com>`, and
`Signed-off-by: David Sterba <dsterba@suse.com>`. There is no `Fixes`,
`Reported-by`, `Tested-by`, `Acked-by`, `Link`, or `Cc` trailer. |
| 1.3 | The author describes a specific ordering. An inode is queued,
truncated to zero, then picked up by the cleaner. The worker exits with
its runtime flag set. Subsequent qualifying writes cannot queue that
inode again until eviction and reload. The message gives no affected
release, crash trace, or test result. |
| 1.4 | This is an explicit functional fix. The symptom is observable on
a file that is rewritten after truncation. Skipping defrag while the
file is empty is correct. Suppressing later requests is the bug. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 | One file, `fs/btrfs/defrag.c`, one hunk, one function,
**+10/−1**. The only executable change moves an existing `clear_bit()`
in `btrfs_run_defrag_inode()`. The rest is a comment and spacing. |
| 2.2 | Before the patch, `cur >= i_size` takes the `iput()` and cleanup
path before the flag is cleared. After the patch, a successful inode
lookup is followed by the clear and then the size check. An empty file
still gets no defrag I/O. |
| 2.3 | This is a queue-state bug. The picker erases the record from the
tree, the worker frees it, and `btrfs_add_inode_defrag()` treats the
surviving flag as grounds to return immediately. |
| 2.4 | The fix preserves cleanup and uses the existing atomic bit
operation. There is one small cost worth recording. If a writer queues
fresh work during a batch, the worker’s final EOF iteration can clear
the flag for that fresh entry. A later enqueue can then allocate a
temporary record. The locked tree lookup retains the existing entry and
the caller frees the duplicate. I exercised that ordering in the focused
test. |

The relevant local code is the [queue insertion and duplicate
handling](/home/sasha/linux-cve/fs/btrfs/defrag.c:79), [queue
removal](/home/sasha/linux-cve/fs/btrfs/defrag.c:191), and [worker EOF
exit](/home/sasha/linux-cve/fs/btrfs/defrag.c:245).

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Current-line blame points to `b204e5c7d4dc`, which changed the
inode pointer type. Following the code back through the move to
`defrag.c` identified **`26fbac2517fc`**, “btrfs: autodefrag: only scan
one inode once.” Its diff inserts the EOF exit immediately above the
existing flag clear. It first reached mainline in **v5.17-rc6** and is
an ancestor of this checkout. |
| 3.2 | No `Fixes` trailer to follow. The introducing diff and ancestry
checks independently establish the origin and local applicability. |
| 3.3 | Nearby fixes `04136cd21c64` and `eb55bc2bfe20` changed
`btrfs_defrag_leaves()` and `defrag_check_next_extent()`, respectively.
Neither changes this worker. |
| 3.4 | Filipe Manana is a regular Btrfs contributor. The scoped author
history includes both nearby defrag fixes. The local `MAINTAINERS` entry
names David Sterba, who signed off this commit, as Btrfs maintainer. |
| 3.5 | No prerequisite emerged. The candidate parent and local `HEAD`
differ in this file only in `btrfs_defrag_leaves()`. The worker already
has the required flag, lookup, size check, and cleanup. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. `-a` found a single
revision, v1. The retrieved thread contains the patch and Qu Wenruo’s
review. His reply adds `Reviewed-by` without requesting changes or
nominating it for stable. [Original
submission](https://lore.kernel.org/linux-btrfs/a010e1306817aa6aaf248bbd
ce7fc37ce9147a72.1791910727.git.fdmanana@suse.com/) · [Review
reply](https://lore.kernel.org/linux-
btrfs/202d137f-e267-4206-aa68-1fc7d4225f32@gmx.com/) |
| 4.2 | `b4 dig -w` and the message headers identify `linux-
btrfs@vger.kernel.org` as the original recipient and
`fdmanana@kernel.org` as the sender. There was no individual Cc. Qu
reviewed on-list. David’s sign-off is in the committed patch. |
| 4.3 | There is no linked or credited bug report. A Btrfs archive
search for the symptom returned the submission and review. The number of
affected users and production frequency remain unverified. |
| 4.4 | The submission is a standalone `[PATCH]`. The revision search
and thread showed no companion patch. |
| 4.5 | Stable-list searches by subject and by flag name plus symptom
returned the archive’s no-match response. I found no separate stable
nomination or objection in those searches. |

### Phase 5 — Code paths and reachability

| Step | Record: |
|---|---|
| 5.1 | `btrfs_run_defrag_inode()` is the sole modified function. |
| 5.2 | Its sole direct caller is `btrfs_run_defrag_inodes()`, after
`btrfs_pick_defrag_inode()` has removed the record. The outer loop runs
from `cleaner_kthread()` in process context. |
| 5.3 | The worker gets the root and inode, releases the root reference,
checks file size, and calls `btrfs_defrag_file()` for an eligible batch.
On the EOF path it drops the inode reference and frees the request. |
| 5.4 | Qualifying small writes reach `inode_should_defrag()` from
`cow_file_range()` or `compress_file_range()`, then reach
`btrfs_add_inode_defrag()`. Separately, `ftruncate()` on a writable
regular file reaches `btrfs_setattr()` and `btrfs_setsize()`. An
ordinary writer can therefore produce the required ordering on an
`autodefrag` mount. |
| 5.5 | Searching the Btrfs code for this flag found its setter in queue
insertion, its two tests in the enqueue path, and its explicit clear in
this worker. Inode allocation initializes `runtime_flags` to zero,
confirming why eviction and reload restore eligibility. |

Sources are the [cleaner call site](/home/sasha/linux-cve/fs/btrfs/disk-
io.c:1506), [small-write predicate](/home/sasha/linux-
cve/fs/btrfs/inode.c:767), [VFS truncate path](/home/sasha/linux-
cve/fs/open.c:164), [Btrfs size change](/home/sasha/linux-
cve/fs/btrfs/inode.c:5371), and [inode
initialization](/home/sasha/linux-cve/fs/btrfs/inode.c:8065).

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, commit `1a0388846138`.
The local worker starts `cur` at zero, checks EOF at line 245, and
clears the flag at line 251. The bug is present. |
| 6.2 | `git apply --check --index --verbose` succeeded with the
upstream diff. No backport adjustment is needed. |
| 6.3 | The file history and flag-use search found no equivalent fix.
The original local functions also exhibited the stale flag in the
focused test. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT**, filesystem-specific. The affected code implements
Btrfs background defragmentation and is gated by the `autodefrag` mount
option. |
| 7.2 | The last 20 commits touching `fs/btrfs/` show active maintenance
across defrag, inode handling, extent maps, and other areas. The blame
history establishes that this particular ordering is longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are writers on Btrfs filesystems with
`autodefrag` enabled. The failure follows an individual cached inode. |
| 8.2 | The cleaner must observe size zero after the inode was queued.
The effect becomes visible when the file receives another qualifying
write while the same inode remains cached. A user with ordinary write
access can reach both operations. Trigger frequency is unmeasured. |
| 8.3 | **MEDIUM.** Automatic defragmentation silently stops accepting
work for that inode. The code and test establish a persistent loss of
requested functionality. They provide no evidence of data loss, a crash,
or a security impact. |
| 8.4 | **Moderate benefit, low regression risk.** The change restores
future queueing without performing I/O on an empty file. The concrete
trade-off is the redundant allocation and duplicate lookup possible when
a new request overlaps the worker’s final iteration. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the verified local
failure, a successful before-and-after test, subsystem review, and a
clean one-function patch. Weighing against it are the limited population
and possible redundant enqueue work. Production incidence and full
mounted-filesystem behavior were not independently measured.

**9.2 Record:** I applied the criteria in the [local stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The focused test exercised the
actual worker and enqueue functions before and after the change. Kernel
services were stubbed. |
| Fixes a real user-affecting bug | PASS | The old code rejected the
next enqueue for a rewritten inode. The patched code accepted it. |
| Important enough for stable | PASS | An explicitly enabled filesystem
service silently stops processing a file across later writes. The
failure persists for the cached inode’s lifetime. |
| Small and contained | PASS | One function, +10/−1, one executable
statement moved. |
| No new feature or API | PASS | The patch changes the placement of an
existing runtime-flag clear. |
| Applies to this checkout | PASS | The unmodified upstream diff passed
the index and worktree applicability check. |

**9.3 Record:** No exception category applies. This qualifies as a
functional bug fix.

**9.4 Record:** The persistent loss of autodefrag for a rewritten file
outweighs the small, verified enqueue overhead on an overlapping
request.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the Makefile, `git describe HEAD`, commit metadata, body, and
trailers. A path-limited search on local `master` returned no match. The
same search on `origin/master` identified `b5af0db0ede2`; ancestry
confirmed it is in mainline. |
| 2 | Compared the commit’s full diff, stat, and numstat against the
local worker. Read the picker, enqueue logic, duplicate handling, and
`rb_find_add()` implementation. |
| 3 | Blamed the local worker and its predecessor in `fs/btrfs/file.c`.
Inspected `b204e5c7d4dc`, `6e3df18ba7e8`, and `26fbac2517fc`. Ancestry
checks placed the introduction after v5.17-rc5 and in v5.17-rc6 and
local `HEAD`. Checked file, function, and author history with path
limits. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read both archived
messages. Direct web and Atom requests failed. The b4 archive client
recovered the thread and Btrfs search results. Stable-list queries
returned HTTP 404, the client’s documented no-match response. |
| 5 | With no semcode tool available, searched the local source for
callers, callees, mount-option handling, truncate permission checks,
flag references, and inode initialization. Traced the cleaner,
writeback, and truncate paths. |
| 6 | Compared the candidate parent with `HEAD`, searched local history
for a related fix, checked patch application against the index and
worktree, and confirmed `fs/btrfs/defrag.c` remained unmodified. |
| 7 | Read the Btrfs `MAINTAINERS` entry, Kconfig/build wiring, and the
last 20 subsystem commits. |
| 8 | Compiled the local and patched worker and queue functions into a
standalone harness. At zero size, both versions made zero defrag calls.
Only the patched version accepted the subsequent enqueue. A nonempty
control passed on both. An enqueue during a batch retained one queued
record on both and showed the extra allocation and free on the patched
version. |
| 9 | Checked the local stable rules against the diff, review,
applicability check, and test. **Unverified:** a mounted-kernel
integration run, production frequency, and the number of affected users.
|

**YES**

 fs/btrfs/defrag.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 70f1d7d78c437..228e3456bdb81 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -242,13 +242,22 @@ static int btrfs_run_defrag_inode(struct btrfs_fs_info *fs_info,
 		goto cleanup;
 	}
 
+	/*
+	 * Clear the flag right away. On the first iteration (cur == 0) if the
+	 * inode happened to have been truncated to 0 after it was added to
+	 * autodefrag and before we were called, then we need to clear the flag,
+	 * otherwise if writes are done to the inode we won't be able to add it
+	 * to autodefrag again (unless the inode is evicted, loaded again, and
+	 * small writes to it happen again).
+	 */
+	clear_bit(BTRFS_INODE_IN_DEFRAG, &inode->runtime_flags);
+
 	if (cur >= i_size_read(&inode->vfs_inode)) {
 		iput(&inode->vfs_inode);
 		goto cleanup;
 	}
 
 	/* Do a chunk of defrag */
-	clear_bit(BTRFS_INODE_IN_DEFRAG, &inode->runtime_flags);
 	memset(&range, 0, sizeof(range));
 	range.len = (u64)-1;
 	range.start = cur;
-- 
2.53.0

