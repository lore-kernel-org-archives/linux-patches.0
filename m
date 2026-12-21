Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874487;
	b=YSsH17GQ9YB/ayz21bgM1YfqD4eUHEmwUDdihOwYJy2DnSpvUxVh5eYTq8/zEm6u3SsZ
	 AtxK8bRojJ5Mixgckyx7lPKjO2XYNkNs25ei7UfzMj9zpPZbZViE8pre7sR9hu1cBmhyO
	 XKyuP2Chf3tuQ7OKmGh1XFZOt8DS5xcsJgu3OdXZj5VWhdek0u1jbzsauXLPzm4nbyzlT
	 Z+F+gGGaSBupCkfFOxnUloBu09s1ucgiMn4dotRblYQf1nGxKH81IGSJYTUMIpEsVu+h1
	 vdjDpzgO6WBX8CRMg24be4NK+reGojYX1rUV+GWbw2Ow0Q8ScY5x/jMMUCfQTd1xbcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=kg/q0ebwENGT8Q5mHeZoHt+wMP6cGW1pPx321ZOWXjU=;
	b=Zq4QcqNB1hYHVVmqw4sbpiz5P2IeeukmxccWXhsdcmUxTnh+1ry3U3xhHqQ/vI40T9Gu
	 TvY6zuESg02OSTa49uWJrRfRU6zcxm1Qhse2T1P2/cISpiFJ6jICPGEZeRVntL+FfizVg
	 nXbg1/xpkjsrEjeZP/LtyFa1uPGNMlA44mtjsTctDenZl9N97lmS4Ib5N9xgtJXAjPJz+
	 ACt8/JX7k3cCN7fQxrFKLqkjQwDtuDzv38vIbtordvL9F9yMKRslpSosh1nN01aCBzkL1
	 Uc0gK4R97fvTVDrnhBD+Mk9XNgK1/0U59Br8rHKtFOgnf3dyn2C9K/gI/iBXGyfOFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIwnJAV2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1344D606F3B4;
	Mon, 21 Dec 2026 17:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIwnJAV2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9A21F000DA;
	Mon, 21 Dec 2026 17:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874486;
	bh=kg/q0ebwENGT8Q5mHeZoHt+wMP6cGW1pPx321ZOWXjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eIwnJAV2gLRq4mdZYg+OPTW6/xNHY6erQaLA6QA8ZHp2G2N91M7RNji78Cu/kPEEa
	 OIWikshu1l/vVnKmL/N6ab+d0VQI9RT1ZLZvm1uq+HUP+KoZvndY0vRwCU+3j3soR8
	 xqMrFOAmNRpAXze7P5s4Mr9hVeU2db87yV9uS3x563culu0pXCbTdIvpGMw6vLHtZY
	 VCZ/5NiC6PrutYvPbW++kKDtd2TizMFVllQHj3iP6d3L2Jp9dpzy2RWR5p46cYBDUs
	 vJge+IZAsK8FmLI/ft2//ImrxdwjyJmVBeASXZJUgS8j7k8zhdXdhxoO9P0D/cb5k5
	 KojaXjku8cbRw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	viro@zeniv.linux.org.uk,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] fs: Remove references to mark_buffer_dirty_inode()
Date: Mon, 21 Dec 2026 12:00:09 -0500
Message-ID: <20261221171316.1184659-694-sashal@kernel.org>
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

From: "Matthew Wilcox (Oracle)" <willy@infradead.org>

[ Upstream commit 3732e5a9875f04aba06fd735eb5dcffea4de7947 ]

Complete the removal of mark_buffer_dirty_inode() by changing all
references to it in the documentation to refer to mmb_mark_buffer_dirty()
instead.

Signed-off-by: Matthew Wilcox (Oracle) <willy@infradead.org>
Link: https://patch.msgid.link/20260828205429.3678204-3-willy@infradead.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `3732e5a9875f` to the checked-out **Linux v7.3.6** tree under
the documentation-fix exception. The porting guide and three comments
still direct readers to a removed helper. Its replacement exists in this
tree and performs the operation the comments describe. The upstream
commit applies with standard Git context, and the patched `fs/buffer.c`
produces byte-identical comment-stripped preprocessor output.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `fs` is the subsystem. The verb is **Remove**. The
intent is to replace references to `mark_buffer_dirty_inode()` with
`mmb_mark_buffer_dirty()`. |
| 1.2 Tags | `Signed-off-by: Matthew Wilcox (Oracle)
<willy@infradead.org>` · `Reviewed-by: Jan Kara <jack@suse.cz>` ·
`Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>`. The
`Link:` points to the [original submission](https://patch.msgid.link/202
60828205429.3678204-3-willy@infradead.org). There are no other trailers.
|
| 1.3 Body | The author identifies obsolete documentation left behind
after the helper’s removal. The symptom is a reader finding a function
name that the kernel no longer provides. The message gives no affected
version, runtime failure, or reproducer. |
| 1.4 Hidden fix | The stated purpose accounts for every edit. The two
comments that mention a race already accompany memory barriers. The
patch corrects the name in those comments. |

## Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `Documentation/filesystems/porting.rst` changes +1/−1.
`fs/buffer.c` changes +4/−4. All five replacement lines are prose.
`mmb_sync()` is the only function whose documentation or body comments
are edited. |
| 2.2 Hunks | The porting guide names the current dirtying helper. The
`mmb_sync()` kernel-doc names the same helper and changes “not NULL” to
“set.” The two loop comments, one in each stage of `mmb_sync()`, name
the helper whose lockless check explains the adjacent `smp_mb()`. |
| 2.3 Mechanism | The defect is an obsolete API reference. The current
helper calls `mark_buffer_dirty(bh)` and enters its list-update block
under `if (!bh->b_mmb)`, which supports the revised wording. [Helper
implementation](/home/sasha/linux-cve/fs/buffer.c:621) |
| 2.4 Quality | The edit is narrow and mechanically verifiable. In a
patched copy, `kernel-doc -Werror` rendered the corrected `mmb_sync()`
description, and the comment-stripped C output matched the original byte
for byte. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Blame traces the guide line to the ReST
conversion `25b532cec59e` and the three old helper mentions in
`fs/buffer.c` to `8fed8176312b`. The references became obsolete when
`cb6d109b9ccc` removed the compatibility wrapper. That removal first
appears in the v7.1 release cycle and is an ancestor of local `HEAD`. |
| 3.2 `Fixes:` target | No `Fixes:` trailer is present. Inspection of
the removal commit independently established when the text became stale.
|
| 3.3 Related history | `a8c8122a3dac` introduced the new helper and
kept the old name as a wrapper. `cb6d109b9ccc` subsequently deleted that
wrapper. The candidate follows `c7ea7fb6095b`, a separate comment edit
about `unmap_buffer()`. |
| 3.4 Author | Matthew Wilcox is a listed page-cache maintainer and a
regular contributor to `fs/buffer.c`. Jan Kara, who reviewed this patch,
authored both the replacement-helper and wrapper-removal commits. |
| 3.5 Prerequisites | Both API commits are ancestors of local `HEAD`.
The candidate applies independently of the other patches in its
submission. |

## Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
patch **2/6**. Its revision search returned v1. Jan Kara confirmed that
he had missed the references and supplied his review. The retrieved
discussion contains no objection or stable nomination for this patch.
[Review reply](https://lore.kernel.org/linux-fsdevel/t3egtfesi7rqgdpzbd5
kgxqoyigf7fied7hwa2nkysuqcso35r@s6bqasavpnrg/) |
| 4.2 Recipients | `b4 dig -w` identified Wilcox, Kara, Christian
Brauner, and `linux-fsdevel`. The local `MAINTAINERS` lists Brauner as a
VFS maintainer and Kara as a VFS reviewer. |
| 4.3 Bug report | The commit link leads to the patch submission.
Neither the submission nor its review identifies a separate bug report
or an affected-user count. |
| 4.4 Series | The cover letter describes buffer-head documentation
updates. Patch 1 removes an `unmap_buffer()` reference, and patch 4 adds
kernel-doc for `mmb_mark_buffer_dirty()` itself. Neither is needed for
patch 2. [Series cover letter](https://lore.kernel.org/linux-
fsdevel/20260828205429.3678204-1-willy@infradead.org/) |
| 4.5 Stable discussion | Stable-archive searches for the exact subject
and for both helper names in the review period returned no matches. A
control query for the local release returned messages from the same
archive. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `mmb_sync()` contains the edited comments.
`mmb_mark_buffer_dirty()` is the helper they describe. No function
definition or executable statement changes. |
| 5.2 Callers | BFS, ext2, ext4, FAT, Minix, and UDF call `mmb_sync()`
from inode metadata sync and eviction paths. FAT also calls it from
`fat_file_fsync()` and `fat_cont_expand()`. |
| 5.3 Callees | `mmb_sync()` manipulates the metadata-buffer list under
`mmb->lock`, issues writes with `write_dirty_buffer()`, and waits with
`wait_on_buffer()`. The corrected comments identify the dirtying helper
that checks `bh->b_mmb`. [Sync implementation](/home/sasha/linux-
cve/fs/buffer.c:528) |
| 5.4 Reachability | A verified path is `fsync()` → `do_fsync()` →
`vfs_fsync()` → `vfs_fsync_range()` → FAT’s `fat_file_fsync()` →
`mmb_sync()`. The documentation defect has no runtime trigger on this
path. [VFS dispatch](/home/sasha/linux-cve/fs/sync.c:178) · [FAT
callback](/home/sasha/linux-cve/fs/fat/file.c:187) |
| 5.5 Similar references | The overview in `fs/buffer.c` already uses
the current name. `fs/affs/Changes` mentions the old name in a
historical entry. One separate defect remains in the porting paragraph:
it also names the removed `invalidate_inode_buffers()` wrapper. The
local ext2 eviction path uses `mmb_invalidate()`. [Porting
paragraph](/home/sasha/linux-
cve/Documentation/filesystems/porting.rst:351) · [ext2
eviction](/home/sasha/linux-cve/fs/ext2/inode.c:97) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. All four targeted references are present. The local
header declares `mmb_mark_buffer_dirty()`, and the compatibility wrapper
has been removed. [Local declaration](/home/sasha/linux-
cve/include/linux/buffer_head.h:212) |
| 6.2 Application | The upstream commit’s standard diff passes `git
apply --check` with a two-line offset in `fs/buffer.c`. The **20-line-
context diff in the question** fails verbatim because it includes an
unrelated I/O-error check that differs locally. Applying the standard
diff to copies of the two `HEAD` files succeeded without rework. |
| 6.3 Equivalent fix | A path-limited subject search found no equivalent
correction in local history. Direct inspection confirms that each of the
four old references still needs the edit. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **CORE** filesystem infrastructure. The edited
material serves filesystem developers reading porting guidance or
maintaining buffer-head synchronization. |
| 7.2 Activity | The most recent 20 `fs/` commits show active work.
File-specific history includes buffer I/O and sync changes, which
explains why broad surrounding context can differ even though the edited
lines match. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Filesystem developers and maintainers using the guide
or comments to locate the metadata-buffer helper. |
| 8.2 Trigger | A reader follows the obsolete name. No privilege, timing
condition, or filesystem operation is required to encounter the
documentation error. Its frequency is unverified. |
| 8.3 Severity | **LOW.** The documented identifier is wrong. The diff
and thread establish no crash, corruption, deadlock, or other
operational failure. |
| 8.4 Trade-off | The benefit is modest and concrete: readers can find
the implementation, including the check described beside both memory
barriers. Runtime regression risk is negligible given the identical
comment-stripped C output. |

## Phase 9 — Synthesis

**9.1 Record:** The local mismatch, the reviewer’s confirmation, the
clean standard-context application, and the focused documentation test
support backporting. The limiting factors are low severity and the
separately obsolete invalidation reference in the same paragraph. The
number of readers affected is unknown.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The local declaration and
implementation match the new text. A patched copy passed kernel-doc
extraction and source comparison. |
| Fixes a real defect affecting users | PASS | The developer-facing
porting guide names a removed API. |
| Fixes an important operational issue | FAIL | The verified impact is
documentation accuracy, with low severity. |
| Small and contained | PASS | Five lines replaced across two files,
entirely in prose. |
| No new feature or API | PASS | The replacement helper already exists
in v7.3.6. |
| Applies to the local tree | PASS | The upstream commit applies with
standard context. |

**9.3 Record:** This qualifies under the documentation-and-comment
correction exception specified for this review. The local stable rules
exclude trivial edits without user benefit. Correcting the identifier in
mandatory porting guidance gives readers a concrete benefit. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

**9.4 Record:** Backport the upstream commit to v7.3.6. Its
documentation benefit is verified, and it requires no accompanying code
change.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `git describe HEAD`, Makefile version
fields, and commit metadata. A path-limited search on `origin/master`
found `3732e5a9875f`; the older local `master` search returned no match.
The matching project directory had no memory index. |
| 2 | Inspected `git show --numstat` and every diff hunk. Counted one
guide reference and three C-comment references. |
| 3 | Ran line-limited blame, file- and author-limited logs, helper-name
history searches, `git show` on the API changes, and ancestry checks.
The wrapper removal is absent from v7.0, present at v7.1-rc1, and
present at local `HEAD`. |
| 4 | Ran `b4 dig` in match, revision, recipient, and mbox modes and
read the retrieved thread. Direct web retrieval failed, and an initial
archive-client configuration lookup failed. Subsequent archive POST
queries returned no stable matches and passed positive controls for both
the release and the original submission. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct
inspection of the helper bodies, filesystem callers, VFS dispatch, and
FAT operation table. Also checked the AFFS history entry and the
adjacent invalidation guidance. |
| 6 | Checked touched-file history, local symbols, standard and
extended-context application, and actual application to temporary
copies. All four targeted old names disappeared from the copies. The two
repository files remained clean. |
| 7 | Read the VFS and page-cache `MAINTAINERS` entries and the latest
path-limited `fs/` and touched-file histories. |
| 8 | Compared preprocessor output before and after application. All
47,764 bytes matched. `scripts/kernel-doc -Werror` emitted the corrected
helper name. A full kernel build and runtime test were not run. |
| 9 | Compared the verified results with the checkout’s stable rules and
the requested documentation exception. Reader frequency and affected-
user counts were excluded from the decision. |

**YES**

 Documentation/filesystems/porting.rst | 2 +-
 fs/buffer.c                           | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/filesystems/porting.rst b/Documentation/filesystems/porting.rst
index 60880eb0c49d1..de96b6745600b 100644
--- a/Documentation/filesystems/porting.rst
+++ b/Documentation/filesystems/porting.rst
@@ -348,7 +348,7 @@ simply of return 1.  Note that all actual eviction work is done by caller after
 As before, clear_inode() must be called exactly once on each call of
 ->evict_inode() (as it used to be for each call of ->delete_inode()).  Unlike
 before, if you are using inode-associated metadata buffers (i.e.
-mark_buffer_dirty_inode()), it's your responsibility to call
+mmb_mark_buffer_dirty()), it's your responsibility to call
 invalidate_inode_buffers() before clear_inode().
 
 NOTE: checking i_nlink in the beginning of ->write_inode() and bailing out
diff --git a/fs/buffer.c b/fs/buffer.c
index 3f430fb824500..71ef203efc92e 100644
--- a/fs/buffer.c
+++ b/fs/buffer.c
@@ -520,8 +520,8 @@ EXPORT_SYMBOL_GPL(mmb_has_buffers);
  *
  * Do this in two main stages: first we copy dirty buffers to a
  * temporary inode list, queueing the writes as we go. Then we clean
- * up, waiting for those writes to complete. mark_buffer_dirty_inode()
- * doesn't touch b_assoc_buffers list if b_mmb is not NULL so we are sure the
+ * up, waiting for those writes to complete. mmb_mark_buffer_dirty()
+ * doesn't touch b_assoc_buffers list if b_mmb is set so we are sure the
  * buffer stays on our list until IO completes (at which point it can be
  * reaped).
  */
@@ -542,7 +542,7 @@ int mmb_sync(struct mapping_metadata_bhs *mmb)
 		bh = BH_ENTRY(mmb->list.next);
 		WARN_ON_ONCE(bh->b_mmb != mmb);
 		__remove_assoc_queue(mmb, bh);
-		/* Avoid race with mark_buffer_dirty_inode() which does
+		/* Avoid race with mmb_mark_buffer_dirty() which does
 		 * a lockless check and we rely on seeing the dirty bit */
 		smp_mb();
 		if (buffer_dirty(bh) || buffer_locked(bh)) {
@@ -580,7 +580,7 @@ int mmb_sync(struct mapping_metadata_bhs *mmb)
 		bh = BH_ENTRY(tmp.prev);
 		get_bh(bh);
 		__remove_assoc_queue(mmb, bh);
-		/* Avoid race with mark_buffer_dirty_inode() which does
+		/* Avoid race with mmb_mark_buffer_dirty() which does
 		 * a lockless check and we rely on seeing the dirty bit */
 		smp_mb();
 		if (buffer_dirty(bh)) {
-- 
2.53.0

