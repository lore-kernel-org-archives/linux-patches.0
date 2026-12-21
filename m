Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874255;
	b=B6eC66VttLNFIk931JhdZVZEttQ5OzIyRYUbFNu+DSWsbVw9ftOmnaX0hpP5+bCi3rIv
	 VC7+97HOnL925CbV76Unz+pjDAdjQfykx9jKligiWpX7LGEpp/Kd8j1soeaAsRFROLH9s
	 ibf8YdFCs1Dj8YabYHRpGI7C+Bibtk71V3CrBQ5BDVmB7OIqMFyDEWxEnCo+zm+9bYTF7
	 6MuTDN6rVxuiYxB2i9+3foHoD+Dz02aThL3Mm5geE86fIeHV9FmSbc4uEJnoU+m9P4a9s
	 XpZSXEaRuoEW4zzasTrMWLevONWSOEz8ZFWAqUWsl5zOQlERxLYDBIWlejIkA/NwzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GLtc0eEE2Y0SdIv8/4Xf7A3LqkQfjd2KQBKJh6QEZkw=;
	b=E+qZmvyoacivoZPOIkpyOnJSwQqELhAgi64tGyLZ6PMGzjDFK0KUUXGfB26DgMvr9wZO
	 K0sFHLVcnjteM68VxJ0v/cWQ84d3FssyAaRslfw8SOsk+PL+9cV6kez7kvsCI5OQ8CoRi
	 gUPidQrYfwE2oI2sDkkEbF29PyxPiAbbVQdnOzSBk/PYtGXS2MmtM/+Oh5r+q3T6b5Qve
	 urZEjCaps6jpYKoSVevCF74pLHchQE0GWvf1cjw56durNF89/cBlHtH5LnPL8aPRSqJgF
	 uQeb0JdwTPXE9rHvPU7li6m4CwQBHI4Q3CDuFaCWhEg/aGuRVO4S4kDQnP2dlHmRYaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOy92k7E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BCF6097328;
	Mon, 21 Dec 2026 17:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOy92k7E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64EE51F000E7;
	Mon, 21 Dec 2026 17:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874255;
	bh=GLtc0eEE2Y0SdIv8/4Xf7A3LqkQfjd2KQBKJh6QEZkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mOy92k7EmsLVMDhcHlBhAjj20B91srZlUIho2pgkcYd6Y4MwrH5zLo2VFkHwntgtW
	 5altnFOqBBnfgPr6suavOyuwOLUsWYtO/GeqLgsZa2RyOcx+k1dwsQJOnEsOcAA0qK
	 CB80TU3x7UOzaalXilltCAHeEtYx8cLNx2zDjzWpkthuUaKAY5jIrKGWCB0bumOTab
	 HRqT90cWh7SCtexmCsTYjWmobo+HFcxwsRh+3zfy+bKFsPehQnuW7J1cXGnReOanXR
	 JgjfENmzCqLPtOS9Lj3KiDf1xtYcGRNJYl6eN6yaYj5O+LRLk0ZJRuqWoFFvYOE40A
	 kddFEsJrMrbew==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Davy Felipe <davyfelipe34@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] hfs: handle extent B-tree write errors
Date: Mon, 21 Dec 2026 11:58:00 -0500
Message-ID: <20261221171316.1184659-565-sashal@kernel.org>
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

From: Davy Felipe <davyfelipe34@gmail.com>

[ Upstream commit f278d04be3acfd3a9eccf045b9eb180007cceccc ]

hfs_brec_insert() may fail while inserting a new extent record, but
__hfs_ext_write_extent() currently ignores its return value and clears
HFS_FLG_EXT_DIRTY and HFS_FLG_EXT_NEW as if the insertion had
succeeded.

Propagate errors returned by hfs_brec_insert() and only clear the
extent flags after a successful insertion.

When updating an existing extent record, hfs_bnode_write() returns
void. Validate the extent write parameters before calling it so an
invalid update is reported as -ERANGE instead of being treated as
successful.

Use a reusable B-tree node range helper that takes the find data and
the expected record size. The helper validates the bnode and tree
pointers, entry offset and entry length, and ensures that the write
range fits within the node.

Negative-path testing in QEMU confirmed that an insertion error is
propagated to the caller. Testing the existing-record path also
confirmed that invalid write parameters are rejected before
HFS_FLG_EXT_DIRTY is cleared.

Changes in v6:
- Rename hfs_bnode_is_valid_range() to is_hfs_bnode_range_valid().
- Use size_t for the expected record size.
- Drop the redundant expected_len validity check.
- Return -ERANGE for invalid find-data/range parameters.
- Incorporate the final review feedback from Viacheslav Dubeyko.

Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Link: https://lore.kernel.org/r/20260929020329.32911-1-davyfelipe34@gmail.com
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# hfs: handle extent B-tree write errors (upstream f278d04be3acf) on
v7.3.6: backport

## Phase 1: Commit message forensics
- **1.1 Subject.** Subsystem `hfs:` (the classic HFS filesystem). The
  verb is "handle", which signals a fix: errors from the extent B-tree
  write are being ignored.
- **1.2 Tags.**
  - Signed-off-by: Davy Felipe (author).
  - Reviewed-by and Signed-off-by: Viacheslav Dubeyko, the HFS/HFS+
    maintainer, who applied it.
  - Link: points to the v6 posting on lore.
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body.** Two problems are described:
  - `hfs_brec_insert()` can fail, but `__hfs_ext_write_extent()` ignores
    the error and clears `HFS_FLG_EXT_DIRTY|HFS_FLG_EXT_NEW`. The kernel
    then believes the new extent record is on disk when it is not.
  - The existing-record update path calls the void `hfs_bnode_write()`
    with unchecked `fd->entryoffset`/`fd->entrylength`.
  - The author reports QEMU negative-path testing of both paths.
- **1.4 Hidden fix?** Yes. The second hunk is a length check that blocks
  an out-of-bounds read, as explained in 2.3.

## Phase 2: Diff analysis
- **2.1 Scope.** 2 files, +27/-2, one function:
  `__hfs_ext_write_extent()`. It adds one static inline helper,
  `is_hfs_bnode_range_valid()`, in `fs/hfs/btree.h`. This is a surgical
  change.
- **2.2 Hunks.**
  - **NEW path.** Before: the result of `hfs_brec_insert()` was dropped
    and the flags were cleared unconditionally. After: on error it
    returns early and the flags stay set.
  - **Existing path.** Before: `hfs_bnode_write(..., fd->entryoffset,
    fd->entrylength)` ran with no check. After: it returns `-ERANGE`
    unless `entrylength == sizeof(hfs_extent_rec)` (12 bytes),
    `entryoffset >= 0` and offset + length fits within `node_size`.
- **2.3 Mechanism.**
  1. **Ignored error, lost metadata.** On a failed insert the extent
     descriptor of allocated blocks never reaches the extents tree, but
     it is marked clean. `hfs_extend_file()` then overwrites
     `cached_extents` with the next extent. The file's blocks become
     unreachable on disk and the error is never reported.
  2. **Memory safety on crafted images.** `__hfs_brec_find()` sets
     `fd->entrylength = len - keylen` from on-disk values. A negative or
     oversized value becomes a huge u32 length.
     `check_and_correct_requested_length()` only clamps that to
     `node_size - off`. `memcpy_to_page()` then reads past the 12-byte
     `HFS_I(inode)->cached_extents` and writes kernel memory into the
     on-disk B-tree node: an OOB read plus an info leak.

  The read side, `__hfs_ext_read_extent()`, already has exactly this
`entrylength != sizeof(hfs_extent_rec)` check. The write side lacked it.
- **2.4 Quality.** Obviously correct. It only adds early error returns
  in paths that previously continued blindly. On error the flags stay
  dirty, which is the correct state.
  - The only new behaviour is that callers now see errors.
    `hfs_write_inode()`, `hfs_extend_file()` and
    `__hfs_ext_cache_extent()` already propagate `res`.
  - Regression risk is low.

## Phase 3: Git history
- **3.1 Blame.** The insert call and the `hfs_bnode_write()` call date
  to `^1da177e4c3f41` (2.6.12, 2005). The `hfs_bmap_reserve()` hunk is
  from 2018. The bug has been there since the start of git history.
- **3.2 Fixes: target.** None; not applicable.
- **3.3 File history.** Recent HFS work is mostly hardening (CNID
  validation, bitmap corruption check, offset/length signedness). A
  close sibling exists: 627b7865c062f "hfsplus: validate extent record
  length before writing it back" (v7.3-rc1). It is the same entrylength
  bug on the HFS+ side, and is already in this tree.
- **3.4 Author.** Occasional contributor; the only other commit is
  21668258995bd (hfs setattr). It went through the subsystem maintainer.
- **3.5 Dependencies.** None. The helper uses only existing struct
  fields and types. It is standalone, not part of a series.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` found v1 through v6 (2026-09-20 to 09-28), and the
  committed version is v6.
  - Slava's v1 review asked about the ignored `hfs_bnode_write()`
    result, which led to the second hunk.
  - Later rounds produced the reusable helper, `size_t` for the expected
    length, and `-ERANGE`.
  - Slava gave his Reviewed-by on v6. There were no NAKs.
- **4.2 Reviewers.** The HFS maintainer reviewed every revision.
- **4.3 Bug report.** None; found by code inspection.
- **4.4 Related.** Slava proposed refactoring `hfs_bnode_write()` to
  return errors as future work. That is not a prerequisite.
- **4.5 Stable discussion.** A lei search of lore found no stable
  discussion of this patch.

## Phase 5: Semantic analysis
- **5.1 Function.** `__hfs_ext_write_extent()`.
- **5.2 Callers.**
  - `hfs_ext_write_extent()`, called from `hfs_write_inode()` (inode
    writeback) and from `hfs_extend_file()` at `insert_extent:` (every
    file growth that needs a new extent record).
  - `__hfs_ext_cache_extent()`, used by block mapping and truncate.
- **5.3 Callees.** `hfs_brec_find()`, `hfs_bmap_reserve()`,
  `hfs_brec_insert()` and `hfs_bnode_write()`. `hfs_brec_insert()`
  returns errors from `hfs_bnode_find()` (I/O error or corrupt node) and
  from `hfs_bnode_split()`.
- **5.4 Reachability.** Plain `write()` or `truncate()` on a mounted HFS
  volume reaches it. Mounting needs privilege or an automounter, but
  desktop automount of removable HFS media makes a crafted image a
  realistic attack vector.
- **5.5 Similar patterns.** The HFS+ twin was fixed by 627b7865c062f.
  HFS's own read path already has the length check.

## Phase 6: Local tree (v7.3.6)
- **6.1 Buggy code present?** Yes. `fs/hfs/extent.c:124` drops the
  insert result, and `fs/hfs/extent.c:129` does the unchecked
  `hfs_bnode_write()`.
- **6.2 Applies?** `git apply --check` of the upstream patch on v7.3.6
  succeeds cleanly.
- **6.3 Already fixed here?** No HFS equivalent is present. The HFS+
  sibling is in this tree, and stable also took it for 6.12.y
  (af09bbb010f0d) and 6.18.y (fe976b0e3c8a4).

## Phase 7: Subsystem
- **7.1** `fs/hfs`, a legacy filesystem: **important** for its users
  (removable/legacy Mac media), **peripheral** overall.
- **7.2** Actively maintained, with a steady flow of hardening fixes
  that stable trees take routinely, such as 00c14a09a70e and
  966cb76fb285.

## Phase 8: Impact and risk
- **8.1 Who is affected.** Users of HFS volumes.
- **8.2 Trigger.**
  - Insert failure: I/O error or corrupt node during extent insert or
    split.
  - Length check: a crafted or corrupted image that is then written to.
- **8.3 Severity.**
  - Silent loss of extent metadata, with no error returned: **medium-
    high** (data loss).
  - OOB read of kernel memory written to disk: **high** on crafted
    images (info leak).
- **8.4 Risk vs benefit.** About 25 lines, error paths only, maintainer
  reviewed, no follow-up fixes upstream. Low risk, moderate benefit.

## Phase 9: Synthesis
- **For:**
  - A real error-handling bug causing silent metadata or data loss.
  - Closes an OOB read and info leak on crafted images that stable
    already accepted fixing for HFS+.
  - Small and maintainer reviewed.
  - Applies cleanly.
  - The bug dates back to 2.6.12.
- **Against:** No reporter, and the trigger needs I/O errors or a
  corrupted or crafted image. The existing-record OOB is probably hard
  to reach, since the read path validated the same record earlier; it
  needs a corrupt tree where the write-path lookup lands on a different
  record.
- **Stable rules:**
  1. Obviously correct and tested: PASS (author's QEMU negative testing,
     maintainer review).
  2. Real bug: PASS.
  3. Important: PASS (metadata loss, OOB read / info leak).
  4. Small: PASS (+27/-2).
  5. No new features or APIs: PASS (internal static inline helper only).
  6. Applies to this tree: PASS.
- **Exception category:** none applies.

## Verification
- [Phase 1] Read the upstream commit f278d04be3acf in `origin/master`
  (`git describe --contains` reports `pm-7.4-rc1-2~30^2`). Tags are as
  listed, with no Fixes:, Cc: stable or Reported-by.
- [Phase 2] Read `fs/hfs/extent.c:110-133`: insert result dropped,
  unchecked `hfs_bnode_write()`.
- [Phase 2] Read `fs/hfs/bfind.c`: `entrylength = len - keylen` comes
  from disk values.
- [Phase 2] Read `fs/hfs/bnode.c:95-118` and `btree.h:151-171`: the
  length is only clamped to `node_size - off`, then `memcpy_to_page()`
  copies from `buf`.
- [Phase 2] `fs/hfs/hfs_fs.h:48`: `cached_extents` is a 12-byte
  `hfs_extent_rec`.
- [Phase 2] `__hfs_ext_read_extent()` already checks `entrylength !=
  sizeof(hfs_extent_rec)`.
- [Phase 2] `fs/hfs/brec.c:65-175`: `hfs_brec_insert()` returns errors
  from `hfs_bnode_find()` and `hfs_bnode_split()`.
- [Phase 3] `git blame`: lines from `^1da177e4c3f41` (2005),
  `9509f17851da29` (2013) and `54640c7502e5ed` (2018).
- [Phase 3] `git log f278d04be3acf..origin/master -- fs/hfs/extent.c
  fs/hfs/btree.h` and a `--grep` for the SHA: no follow-ups or fixes-of-
  fix.
- [Phase 3] 627b7865c062f (HFS+ sibling) is in v7.3 and in
  stable/linux-6.12.y and linux-6.18.y.
- [Phase 4] `b4 dig -a`: v1–v6 found.
- [Phase 4] `b4 dig -m`: read the maintainer's reviews of v1, v2, v4 and
  v5, then Reviewed-by on v6. No NAKs and no stable nomination.
- [Phase 4] `lei q` (f:davyfelipe34, s:hfs): 10 messages, none on
  stable.
- [Phase 5] grep for callers: `hfs_write_inode()` (`inode.c:475`),
  `hfs_extend_file()` (`extent.c:461`), `__hfs_ext_cache_extent()`
  (`extent.c:174`). All propagate errors.
- [Phase 6] `git describe HEAD` = v7.3.6; the buggy code is present.
- [Phase 6] `git apply --check` of the upstream patch: clean.
- [Phase 7] Memory records show earlier HFS/HFS+ hardening fixes
  (00c14a09a70e, 966cb76fb285) backported across stable.
- UNVERIFIED: I did not compile the patch on this tree. It uses only
  existing types and struct fields and applies cleanly.
- UNVERIFIED: I did not reproduce a concrete trigger for the existing-
  record OOB on HFS. It is inferred by analogy with the HFS+ sibling and
  from the code paths.

The fix stops silent loss of extent metadata when `hfs_brec_insert()`
fails, and adds the same 12-byte length check that stable already took
for HFS+, which blocks an OOB read and kernel memory leak into the image
on crafted volumes. It is small, reviewed by the maintainer, has no
dependencies and applies cleanly to 7.3.6.

**YES**

 fs/hfs/btree.h  | 19 +++++++++++++++++++
 fs/hfs/extent.c | 10 ++++++++--
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/fs/hfs/btree.h b/fs/hfs/btree.h
index b4c3f2a314710..1f703f2c53d8c 100644
--- a/fs/hfs/btree.h
+++ b/fs/hfs/btree.h
@@ -84,6 +84,25 @@ struct hfs_find_data {
 	int entryoffset, entrylength;
 };
 
+static inline bool is_hfs_bnode_range_valid(struct hfs_find_data *fd,
+					    size_t expected_len)
+{
+	struct hfs_bnode *node;
+
+	if (!fd)
+		return false;
+
+	node = fd->bnode;
+	if (!node || !node->tree)
+		return false;
+
+	if (fd->entryoffset < 0 || fd->entrylength != expected_len)
+		return false;
+
+	return (u64)fd->entryoffset + fd->entrylength <=
+	       node->tree->node_size;
+}
+
 
 /* btree.c */
 extern struct hfs_btree *hfs_btree_open(struct super_block *sb, u32 id,
diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
index f066a99a863bc..26357086517fc 100644
--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -121,12 +121,18 @@ static int __hfs_ext_write_extent(struct inode *inode, struct hfs_find_data *fd)
 		res = hfs_bmap_reserve(fd->tree, fd->tree->depth + 1);
 		if (res)
 			return res;
-		hfs_brec_insert(fd, HFS_I(inode)->cached_extents, sizeof(hfs_extent_rec));
+		res = hfs_brec_insert(fd, HFS_I(inode)->cached_extents,
+				      sizeof(hfs_extent_rec));
+		if (res)
+			return res;
 		HFS_I(inode)->flags &= ~(HFS_FLG_EXT_DIRTY|HFS_FLG_EXT_NEW);
 	} else {
 		if (res)
 			return res;
-		hfs_bnode_write(fd->bnode, HFS_I(inode)->cached_extents, fd->entryoffset, fd->entrylength);
+		if (!is_hfs_bnode_range_valid(fd, sizeof(hfs_extent_rec)))
+			return -ERANGE;
+		hfs_bnode_write(fd->bnode, HFS_I(inode)->cached_extents,
+				fd->entryoffset, fd->entrylength);
 		HFS_I(inode)->flags &= ~HFS_FLG_EXT_DIRTY;
 	}
 	return 0;
-- 
2.53.0

