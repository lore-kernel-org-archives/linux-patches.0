Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874834;
	b=Cpi05ii8ONIt+KhKYYHgTTfljOVLW4JY+1zghAbyxrbGatAr93fMKutj+Sn3iDGK6wx/
	 0fwH4E455Uj4wtpNVxfWK0yF12yzYlZQCymcMALjWna2LEaVXeFKm3ZOazazz6fZ43zAy
	 qd++czOLB/Oa1Nwxdlmmqn6TDS8/+4GHOzONGfcXll/M+M+SKFpgnt9GJ0Rxy/cS+G7TY
	 qp+XPUoOtqsEbA7E83GHz/b1qwgoM4a7W7akG2As8a4Skcn6y+UVNiE5FIe6ZKGOzjtNp
	 k73RxYJVHyelZNWmyTBf6fr5wNw8b7dfdiNL0cgOmjKkYRlF/ozflQlOs5H63Hxn7OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=J3wsTan3iUU+0nTq2iNsB/fiAetl0NVzVdENMld6fgk=;
	b=4eqcjbB77X+CGx43Cx4686vRmkJyPRiUtBAydZsI4cD9cf2FIPBdyfDBECZEHwy15tgt
	 /f9DUywj5f8uswAMUKejoAcsfKhzD2eZoZF27z+xSkIX5dGyo+uepvu4u8raIke8zE15A
	 IM662LUAPN5Y82i2UqxbuaYEpCjK+97cK2qCdlapVLSwWGzwaD0XEj/F1HL8FEeeVMem2
	 Mom324DvQf2ymf5lL+uk42NMQJuRr8r/+HlYXdRgthK4IwZoxnHmgFbDknVNsNGH6yFWj
	 zASPgbLp/mG48SIk00PGR27qtYZSm7ObjlNsJ4y6nLy18kKY2z9wOaT3Ld+Vsejf0cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm0wSyOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9886151E0A;
	Mon, 21 Dec 2026 17:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm0wSyOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2181F000D9;
	Mon, 21 Dec 2026 17:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874833;
	bh=J3wsTan3iUU+0nTq2iNsB/fiAetl0NVzVdENMld6fgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rm0wSyOFscJbbSwCyGn5kjGjyddzNTDf3AC60AasqPSybv5EoMKHWpiPKIzbI39lX
	 ihy1EgV+stO9xEoekBP9dpmzvZYgOs9CH6RkQe/YAYHvRxsjhoxRjlJlkQzb4xQ2pf
	 RCLh62NszM9A5IEii3RIY7jwVFpwHxGViUQmmG/j2BJ6kY8Q93huw8smROL/CPwtXR
	 bTa9CVYePRrUYkoRXwmsLqzQ+U45dlI0SSpG8IjujG/HqAvnMmLQdbgMW3EECkT3yG
	 OuRC0Pz7zJBV1AgSrhSvmueTnWhD0fnnorF/bLbDBWtTfUHZ4R86cobXqdD0I6MK5v
	 fLD3P7NW78ZBg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Daeho Jeong <daehojeong@google.com>,
	Chao Yu <chao@kernel.org>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] f2fs: fix livelock in syncing dirty inodes
Date: Mon, 21 Dec 2026 12:03:22 -0500
Message-ID: <20261221171316.1184659-887-sashal@kernel.org>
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

From: Daeho Jeong <daehojeong@google.com>

[ Upstream commit e398da0b9131583e0f52bca733eaefc3b3aeae95 ]

During checkpoint, f2fs_sync_dirty_inodes() and f2fs_sync_inode_meta()
iterate over dirty inodes in their respective lists. If igrab() fails on
an inode (e.g. because it is in the freeing state), the loop continues
without moving the current inode to the tail of the list. As a result,
subsequent iterations pick the same inode repeatedly, preventing other
ready dirty inodes in the list from making forward progress and leading
to a livelock.

Fix this by moving the current inode to the tail of the list
(list_move_tail(&fi->{dirty_list,gdirty_list}, head)) before attempting
igrab() in both f2fs_sync_dirty_inodes() and f2fs_sync_inode_meta().

Additionally, if igrab() fails, yield the CPU with cond_resched() to
allow the evicting thread to finish eviction. Remove the redundant
f2fs_submit_merged_write() call, since .writepages already submits cached
bios via f2fs_submit_merged_write_cond().

v2:
- Also apply list_move_tail() to f2fs_sync_dirty_inodes().
- Remove redundant f2fs_submit_merged_write() calls from both functions,
  keeping only cond_resched().
- Update commit title and description.

Signed-off-by: Daeho Jeong <daehojeong@google.com>
Reviewed-by: Chao Yu <chao@kernel.org>
Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e398da0b9131` to the checked-out **Linux v7.3.6** tree. Both
F2FS checkpoint walks can repeatedly select an inode undergoing eviction
while another dirty inode is ready to write. The patch lets that second
inode make progress. All four hunks apply cleanly, the patched
checkpoint object compiled, and a focused test of the patched loops
passed. Mounted-filesystem behavior was not tested. [Upstream
commit](https://git.kernel.org/jaegeuk/f2fs/c/e398da0b9131)

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | Subsystem `f2fs`, action `fix`. The stated intent is to
prevent a livelock while syncing dirty inodes. |
| 1.2 Tags | `Signed-off-by: Daeho Jeong <daehojeong@google.com>` ·
`Reviewed-by: Chao Yu <chao@kernel.org>` · `Signed-off-by: Jaegeuk Kim
<jaegeuk@kernel.org>`. These are all the trailers. |
| 1.3 Body | The author identifies a failed `igrab()` on the first inode
as the cause of repeated retries and starvation of later entries. The
message gives no affected version, crash trace, reproducer, or incident
count. |
| 1.4 Hidden fix | The livelock fix is explicit. The separate claim that
a forced DATA flush is redundant needed verification against this
checkout’s writeback code. |

### Phase 2 — Diff

| Step | Record: finding |
|---|---|
| 2.1 Inventory | `fs/f2fs/checkpoint.c` only, **4 insertions and 5
deletions**, across `f2fs_sync_dirty_inodes()` and
`f2fs_sync_inode_meta()`. |
| 2.2 Four hunks | **①** The data/directory walk moves `dirty_list` to
the tail before `igrab()`. **②** Its failed-grab branch drops the
unconditional DATA flush and retains its existing `cond_resched()`.
**③** The metadata walk moves `gdirty_list` to the tail before
`igrab()`. **④** Its failed-grab branch gains `cond_resched()`. Only one
existing flush is deleted by the committed diff. |
| 2.3 Mechanism | Both walks previously selected the same head until
another operation moved or removed it. The data walk retries directly.
The metadata walk has a finite `total--` budget, but can spend that
entire budget on one inode. `block_operations()` starts another pass
while dirty metadata remains. [Local checkpoint code](/home/sasha/linux-
cve/fs/f2fs/checkpoint.c:1431) |
| 2.4 Quality | Each move holds the lock used for insertion and removal.
Moving an entry preserves its membership and dirty count. Rescheduling
occurs after unlocking. The I/O change is supported locally: when
`f2fs_write_cache_pages()` has submitted pages, it calls
`f2fs_submit_merged_write_cond()` for the mapping’s inode. It also
submits any cached in-place-update bio. [List helper](/home/sasha/linux-
cve/include/linux/list.h:353) · [F2FS writeback](/home/sasha/linux-
cve/fs/f2fs/data.c:3513) |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame and origin | `127e670abfa7` introduced the directory head-
and-retry loop in v3.8. `c227f912732f` generalized the walk in v4.5.
`0f18b462b2e5` introduced the bounded metadata walk in v4.8. All three
are ancestors of local `HEAD`. Blame also points to `939afa943c52` for
the later `list_first_entry()` spelling. The original code already
selected `head->next`. |
| 3.2 `Fixes:` | No such trailer. The introductions above were verified
from their source and diffs. |
| 3.3 Related history | `50c63009f6ab` addressed repeated metadata
**read I/O errors** in the same call path. `2a63531a612f` changed
congestion waiting after a **successful** inode grab. Both leave the
failed-grab list ordering in place. |
| 3.4 Author | Daeho Jeong is a recurring F2FS contributor. Local
history includes `d4f7d5aeb091` on inode truncation and `6d9c89d6dd18`
on xattr recovery. The listed maintainers are Chao Yu and Jaegeuk Kim.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:9942) |
| 3.5 Prerequisites | No missing prerequisite found. Both list members,
their locks, the list helper, and conditional writeback exist locally.
The candidate is a standalone patch. |

### Phase 4 — Mailing-list research

| Step | Record: finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v2 by exact patch ID.
A broader author/function search found v1 under its earlier title. Chao
Yu asked whether the directory/data loop needed the same rotation and
whether `.writepages` already submitted the bio. Daeho Jeong addressed
both points in v2. Chao then gave `Reviewed-by`. The retrieved threads
contain no NAK or stable nomination. [v1 discussion](https://lore.kernel
.org/r/20260904145923.1936598-1-daeho43@gmail.com/) · [v2 review](https:
//lore.kernel.org/r/f5da23a3-7cd2-41dc-b28e-41118cf113e5@kernel.org/) |
| 4.2 Recipients | `b4 dig -w` listed the author’s Gmail and Google
addresses, `linux-kernel@vger.kernel.org`, `linux-f2fs-
devel@lists.sourceforge.net`, and `kernel-team@android.com`. Maintainer
participation is independently visible in Chao’s reply and Jaegeuk’s
sign-off. [v2 submission](https://lore.kernel.org/r/20260909190636.31515
80-1-daeho43@gmail.com/) |
| 4.3 Bug report | No `Reported-by` or `Link` trailer. Neither retrieved
thread supplied a separate incident report, runtime test result, or
affected-user count. |
| 4.4 Series | v1 was a single metadata-walk patch. v2 was a single
replacement covering both walks. The patch ID and maintainer-tree
notification identify v2 as the committed revision. No later revision
surfaced in the searches. |
| 4.5 Stable discussion | Searches by title and by both function names
found no stable-specific discussion. The scoped archive queries returned
HTTP 404, so archive coverage is unverified. |

### Phase 5 — Code semantics

| Step | Record: finding |
|---|---|
| 5.1 Functions | The two modified functions are
`f2fs_sync_dirty_inodes()` and `f2fs_sync_inode_meta()`. |
| 5.2 Callers | `block_operations()` calls the former for `DIR_INODE`
and the latter for `DIRTY_META`. `f2fs_balance_fs_bg()` also calls the
former for `FILE_INODE` when `DATA_FLUSH` and `from_bg` are set. These
are sleepable filesystem paths. [Checkpoint callers](/home/sasha/linux-
cve/fs/f2fs/checkpoint.c:1543) · [Background caller](/home/sasha/linux-
cve/fs/f2fs/segment.c:540) |
| 5.3 Callees | Local `igrab()` can return `NULL` for `I_FREEING` or
`I_WILL_FREE`. After a successful grab, the data walk calls
`filemap_fdatawrite()`. The metadata walk calls `sync_inode_metadata()`
and, if `FI_DIRTY_INODE` persists, `f2fs_update_inode_page()`. Both
release the reference with `iput()`. [VFS `igrab()`](/home/sasha/linux-
cve/fs/inode.c:1595) · [F2FS walks](/home/sasha/linux-
cve/fs/f2fs/checkpoint.c:1398) |
| 5.4 Reachability | `syncfs(fd)` reaches `sync_filesystem()`, the F2FS
`.sync_fs` callback, and `f2fs_issue_checkpoint()`. A dirty, checkpoint-
enabled filesystem can reach `f2fs_write_checkpoint()` and both walks. A
merged checkpoint request can wait for worker completion.
[Syscall](/home/sasha/linux-cve/fs/sync.c:148) · [F2FS
callback](/home/sasha/linux-cve/fs/f2fs/super.c:2123) · [Checkpoint
request](/home/sasha/linux-cve/fs/f2fs/checkpoint.c:2185) |
| 5.5 Sibling pattern | F2FS already selects an inode, rotates its list
entry under the list lock, then calls `igrab()` in both its donation-
list reader and shrinker. [Donation-list reader](/home/sasha/linux-
cve/fs/f2fs/sysfs.c:1943) · [Shrinker](/home/sasha/linux-
cve/fs/f2fs/shrinker.c:178) |

### Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile agrees. Both affected selections remain in
the checkout. [Data/directory selection](/home/sasha/linux-
cve/fs/f2fs/checkpoint.c:1398) · [Metadata selection](/home/sasha/linux-
cve/fs/f2fs/checkpoint.c:1447) |
| 6.2 Application | `git apply --check --verbose` accepted all four
hunks with a six-line offset. The unmodified upstream diff also applied
to a scratch copy of the local source. No backport edits were needed. |
| 6.3 Equivalent fix | Inspection of both local function bodies and
path-limited history found no equivalent rotation. The earlier I/O-error
and scheduling fixes address different conditions. |

### Phase 7 — Subsystem

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **IMPORTANT**, filesystem-specific. The affected
code drains dirty F2FS inodes during checkpoint processing. |
| 7.2 Activity | The latest 20 local `fs/f2fs/` commits include fixes
for quota freeze, inode-record ordering, and checkpoint metadata. The
affected traversal itself predates those changes. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Writable F2FS mounts running with `CONFIG_F2FS_FS`.
Directory and metadata checkpointing are affected independently of the
optional `data_flush` file path. The checkout’s saved `.config` disables
F2FS, but the stable source supports it. |
| 8.2 Conditions | Checkpoint processing overlaps eviction while an
unavailable inode is still linked ahead of ready work. VFS sets
`I_FREEING` before calling filesystem eviction, and F2FS removes dirty-
list entries during cleanup. An unprivileged process with a valid
filesystem descriptor can request `syncfs()`. The frequency of the
overlap and an ability to force it from userspace are unverified. [VFS
eviction](/home/sasha/linux-cve/fs/inode.c:2009) · [F2FS eviction
cleanup](/home/sasha/linux-cve/fs/f2fs/inode.c:927) |
| 8.3 Severity | **HIGH for filesystem availability.** Later dirty
inodes can be starved and a caller waiting for the checkpoint can stall.
The evidence establishes a progress failure. Its duration on a mounted
filesystem is unmeasured. |
| 8.4 Benefit and risk | **High benefit, low regression risk.** Ready
inodes get a turn even while eviction is pending. The main risk is the
change in DATA bio submission timing. Local writeback code and the
maintainer’s review support removing the forced flush. If every
remaining inode is unavailable, completion still depends on eviction. |

### Phase 9 — Synthesis

| Step | Record: finding |
|---|---|
| 9.1 Evidence | **For:** both faulty walks are present, userspace can
wait on the checkpoint, a maintainer reviewed the exact change, the
patch applies cleanly, and the patched loops passed a focused test.
**Against:** the patch changes I/O submission timing as well as
traversal. **Unverified:** mounted-filesystem behavior, production
frequency, and affected-user count. |
| 9.2 Stable rules | See the six checks below. |
| 9.3 Exceptions | None applies. This qualifies as a filesystem progress
fix under the ordinary stable rules. |
| 9.4 Decision | Backport the upstream change unchanged to this
checkout. |

| Stable criterion | Result and evidence |
|---|---|
| 1. Obviously correct and tested | **PASS** — lock-protected rotation
is directly verifiable. A focused test executed both patched function
bodies with simulated inode availability and I/O. The patched object
also compiled. |
| 2. Real user-affecting bug | **PASS** — the existing walks can skip
ready work repeatedly while a synchronous checkpoint caller waits. |
| 3. Important issue | **PASS** — a checkpoint can stall on a writable
filesystem. |
| 4. Small and contained | **PASS** — one file, two functions, `+4/−5`.
|
| 5. No new features or APIs | **PASS** — the diff changes internal
queue handling and writeback behavior only. |
| 6. Applies to this tree | **PASS** — all four hunks applied without
edits. |

### Verification

- **Phase 1:** Located the exact candidate by subject and path in
  `origin/master`. Read its full message, author, and trailers with `git
  show`.
- **Phase 2:** Checked the four diff hunks, `--numstat`, and `--check`.
  Read local list insertion/removal, `list_move_tail()`, the
  `.writepages` dispatch, conditional merged-bio submission, and cached
  in-place-write submission.
- **Phase 3:** Ran narrow `git blame`, inspected the original directory
  and metadata implementations, resolved their release ancestry, and
  checked all three introducing commits against `HEAD` with `git merge-
  base --is-ancestor`. Read the related fixes, path-limited file
  history, author history, and F2FS maintainer entry.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Direct web access
  to lore failed, and the first revision lookup encountered HTTP 503. A
  broader archive search recovered v1 under its original title.
  Downloaded and read both three-message threads. The stable archive
  searches yielded no verifiable discussion.
- **Phase 5:** Used local symbol searches and source reads to trace
  callers, callees, `syncfs()`, direct and worker checkpointing,
  eviction, and the two sibling rotation patterns.
- **Phase 6:** Verified the tag, SHA, Makefile version, local source,
  patch applicability, and absence of changes to the checkout’s
  `checkpoint.c`. The scratch object build initially failed on missing
  compiler settings. With the checkout’s generated configuration and x86
  compiler flags supplied explicitly, it produced an x86-64
  `checkpoint.o`.
- **Phase 7:** Read F2FS Kconfig/Kbuild and the most recent 20 subsystem
  commits.
- **Phase 8:** Ran the patched directory, file, and metadata walks in an
  isolated harness. With the first grab deferred, each walk visited both
  ready inodes before retrying the first. The metadata walk carried the
  deferred inode into its next pass. Empty-list and checkpoint-error
  checks also passed.
- **Phase 9:** Compared the results with the local stable rules. The
  harness used mocked VFS and I/O operations. No mounted-F2FS
  concurrency test, production incident count, or independent runtime
  test report was verified. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

**YES**

 fs/f2fs/checkpoint.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index 0692b198d0b08..8e4dd6fc0fce6 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -1396,6 +1396,7 @@ int f2fs_sync_dirty_inodes(struct f2fs_sb_info *sbi, enum inode_type type,
 		return 0;
 	}
 	fi = list_first_entry(head, struct f2fs_inode_info, dirty_list);
+	list_move_tail(&fi->dirty_list, head);
 	inode = igrab(&fi->vfs_inode);
 	spin_unlock(&sbi->inode_lock[type]);
 	if (inode) {
@@ -1418,11 +1419,6 @@ int f2fs_sync_dirty_inodes(struct f2fs_sb_info *sbi, enum inode_type type,
 		else
 			ino = cur_ino;
 	} else {
-		/*
-		 * We should submit bio, since it exists several
-		 * writebacking dentry pages in the freeing inode.
-		 */
-		f2fs_submit_merged_write(sbi, DATA);
 		cond_resched();
 	}
 	goto retry;
@@ -1446,6 +1442,7 @@ static int f2fs_sync_inode_meta(struct f2fs_sb_info *sbi)
 		}
 		fi = list_first_entry(head, struct f2fs_inode_info,
 							gdirty_list);
+		list_move_tail(&fi->gdirty_list, head);
 		inode = igrab(&fi->vfs_inode);
 		spin_unlock(&sbi->inode_lock[DIRTY_META]);
 		if (inode) {
@@ -1455,6 +1452,8 @@ static int f2fs_sync_inode_meta(struct f2fs_sb_info *sbi)
 			if (is_inode_flag_set(inode, FI_DIRTY_INODE))
 				f2fs_update_inode_page(inode);
 			iput(inode);
+		} else {
+			cond_resched();
 		}
 	}
 	return 0;
-- 
2.53.0

