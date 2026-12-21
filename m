Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874158;
	b=g4IRcun9MksDWWI/F85wwWTUPjGlkZTe/ggOxZbmX40tIZsO7asigb2GG8ICnuofqOUH
	 IgCexCBqBt/WpQv7H52ZIM2B76mmB9LbUWDVSM8DOf5hVrHUX/heBuxe+MBVAE0/2z72m
	 UpeqFDcx9jCqV+3KPtlJSWAG5EaaUUvfqNVD0n/j/BMFMk4mk2cv6PneVQnlsH5lNnlxD
	 pGjNerTMAbA0gzPYyKeZrcd1i3VM9FEM6eX6XUA89OUHC9k97Z36AtU3WAgbtjgRj96j4
	 RifBHM8Ztcun7hV/BHKw3jncANDSqgrcIZkXbpOTLju8Lhp6Wgs4fJlQCQvOlNAdcaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=m1IBL7dBEnm1PGHk8FbjnDkUTcQ3k2uZ6Ca41niW7M8=;
	b=QWebiEWtr6tVWb8kYqM6wBqBDxYFbLpofFeHjec4TNcWyjzeZkRRdn54IcWxulW0YIw7
	 dRMSGeQDs9IrDHsUv2pRz4Ioy3/C68/EGJobUmqDPdDrrDg+QJ42C5PKxOZP4SO+KmHOK
	 CtOTPijUe0IE4kwrt1UTBPGs1gm3//NkU3CrTU+VsDe7XnGXW5+RBsi8lwMRF+CEDJVoO
	 eefeMtTmWT1BgSa/NO+HVL8EimPThc41TrnTJBQiyqskyt+kdJEqxwXv9jB1NeCm2VE0j
	 V5zAKJ2TF2U+k5Tmm7r1eOZDbR3f9+JgC/H93D4tZcZSTVDl0jlUL4upWW37mtCObMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF22otv4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC8160ED49D;
	Mon, 21 Dec 2026 17:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF22otv4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E161F000D9;
	Mon, 21 Dec 2026 17:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874158;
	bh=m1IBL7dBEnm1PGHk8FbjnDkUTcQ3k2uZ6Ca41niW7M8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JF22otv4iBObwZOhoXpbEXIwcTXzsdddgp76SAKgb1tTFMMDjaFJwUwSz+pAi73mS
	 PyN4mpwZOEs3tuMKo2HnTNwvP5d5X8qVMD8KCaH3+mLSlZ4o9EQcLVczX8BGWHU7ap
	 SSdUwHVfrOxd03tP1BA8va0TdKE8Qmgg/8jmBmLzGFzK42PFnAjvSvyAeRNrLX3G1Y
	 KFaSq1maoEIKZdbEx0hc2uPpA9VS72vcUI4kEwFgzVrWuXaANQD9vg4j+IWaUIsPiR
	 SpNzKVrRUN5jlhkpUrGcHQQ9kYaMPx/Fe47iibPBMrnQV5t84btbeyZvfvJJWTBHj/
	 wWm88xyvxacdA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] fs/ntfs3: reject unaligned hole punching on compressed files
Date: Mon, 21 Dec 2026 11:57:05 -0500
Message-ID: <20261221171316.1184659-510-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

[ Upstream commit c9d3f5031aa911cf0da848d7f72ed0c7d626f713 ]

attr_punch_hole() handles a range that is not cluster aligned by
reporting the frame size back to the caller, which zeroes the partial
clusters and retries.

Return -EINVAL for an unaligned punch on a compressed attribute; the
sparse case is unaffected.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend **YES** for 7.3.6, with medium confidence. The commit
message describes no bug and has no Fixes:, reporter or stable tag. The
case for it comes from my reading of the 7.3.6 code; I did not reproduce
it on a running kernel.

## Phase 1: Commit message

- **1.1 Subject:** `fs/ntfs3:`; verb "reject"; makes an unaligned hole
  punch on a compressed NTFS file fail with -EINVAL.
- **1.2 Tags:** only the author's Signed-off-by (Konstantin Komarov, the
  ntfs3 maintainer). No Fixes:, Reported-by:, Tested-by:, Reviewed-by:,
  Link: or Cc: stable.
- **1.3 Body:** describes the current flow (`attr_punch_hole()` returns
  the frame size and the caller zeroes the partial clusters itself, then
  retries) and the new rule (-EINVAL when the attribute is compressed;
  sparse files are unchanged). It names no symptom.
- **1.4 Hidden fix?** Yes. It closes off a path that sends compressed
  files through the generic iomap write path, which ntfs3 does not
  support for them elsewhere (details in Phase 2).

## Phase 2: Diff

- **2.1 Scope:** `fs/ntfs3/attrib.c`, +6 lines, one hunk in
  `attr_punch_hole()`.
- **2.2 Before and after:**
  - Before: an unaligned range on a non-resident sparse or compressed
    attribute returned `E_NTFS_NOTALIGNED` with `*frame_size = mask +
    1`. `ntfs_fallocate()` then zeroed the head and tail with
    `iomap_zero_range(..., &ntfs_iomap_ops, ...)` and punched the
    aligned middle.
  - After: a compressed attribute returns -EINVAL right away. Sparse
    attributes behave as before.
- **2.3 Bug mechanism** (logic error: wrong I/O path for compressed
  files), all checked in this tree:
  - `ntfs_aops_cmpr` (`fs/ntfs3/inode.c:2313`) has only `read_folio`,
    `dirty_folio`, `release_folio` and `invalidate_folio`. It has **no
    `writepages`**; only `ntfs_aops` has one (inode.c:2305).
  - `do_writepages()` (`mm/page-writeback.c:2561`) returns 0 when
    `->writepages` is missing, so the folio stays dirty and nothing is
    written.
  - Compressed writes never go through writeback. `ntfs_write_iter`
    sends them to `ntfs_compress_write()`, which calls
    `ni_write_frame()` directly (`file.c:1295`, `file.c:1081`). Writable
    mmap of a compressed file is refused with "mmap(write) compressed
    not supported" (`file.c:409`).
  - `ntfs_fallocate` allows a punch when `is_sparsed(ni) ||
    is_compressed(ni)`. The `NI_FLAG_COMPRESSED_MASK` WARN at
    `file.c:514` covers only externally (WOF) compressed files, not
    native NTFS compression.
  - Result: the zeroed head and tail of the punch exist only in the page
    cache and never reach disk, yet fallocate returns success. After the
    inode is evicted or the volume remounted, the old data is back.
  - In `ntfs_iomap_begin`, a lookup that hits the run cache returns the
    raw LCN of compressed data clusters. A sub-block zero range then
    reads raw compressed bytes into a folio and marks it uptodate.
    Readers can see those bytes, and a later `ntfs_compress_write` in
    the same frame skips re-reading uptodate folios, so it could
    compress them and write them to disk.
  - When the run is not cached, the slow path returns `COMPRESSED_LCN`,
    which `ntfs_iomap_begin` rejects with -EOPNOTSUPP ("should never be
    here").
- **2.4 Fix quality:** the check is a plain early return, before
  `run_lock` is taken and before any state changes. It cannot deadlock
  or leak. The only behaviour change is that some calls now get -EINVAL
  instead of a success that was not real.

## Phase 3: Git history

- **3.1 Blame:** the unaligned-handling block in `attr_punch_hole` dates
  from `be71b5cba2e64` (2021, the original ntfs3). The iomap zeroing in
  the punch path comes from `099ef9ab9203d` ("fs/ntfs3: implement iomap-
  based file operations"), which is in v7.0 and therefore in this tree.
  Before that conversion `ntfs_aops_cmpr` had no `writepages` either.
- **3.2 Fixes: tag:** none to follow.
- **3.3 Series:** patch 10/11 of "[PATCH 00/11] Bugfix and refactoring".
  The cover letter lists patch 11 as the main fix and says patch 10
  "rejects unaligned hole punching on compressed attributes". Patch 10
  does not depend on any other patch in the series.
- **3.4 Author:** the ntfs3 maintainer.
- **3.5 Dependencies:** none. `is_attr_compressed()` exists in this tree
  (`ntfs.h:422`). `git apply --check` succeeds with a -10 line offset.

## Phase 4: Mailing list

- **4.1** `b4 dig` found
  `20261009171704.11379-11-almaz.alexandrovich@paragon-software.com`.
  The saved mbox has no replies, so no review, objections or stable
  nomination. Only one revision was found.
- **4.2** Sent to ntfs3@lists.linux.dev, with Cc to linux-kernel and
  linux-fsdevel.
- **4.3** No bug report exists.
- **4.4** No other patch in the series is needed.
- **4.5** A `lei` search found no stable-list discussion. The search
  matched loosely, so this is only a weak negative.

## Phase 5: Code semantics

- **5.1** One function changes: `attr_punch_hole()`.
- **5.2** It is called only from `ntfs_fallocate()`, at file.c:539 (with
  `frame_size`) and file.c:569 (aligned range, `NULL`). The second call
  is not affected.
- **5.3** The functions that matter are `iomap_zero_range`,
  `ntfs_iomap_begin`, `attr_data_get_block` and `do_writepages`.
- **5.4 Reachability:** `fallocate(FALLOC_FL_PUNCH_HOLE)` with an
  unaligned range on a natively compressed ntfs3 file. Any user with
  write access to such a file can trigger it.
- **5.5 Same pattern elsewhere:** ntfs3 already refuses page-cache
  writes for compressed files (mmap write, `ntfs_compress_write`). This
  change makes the punch path follow the same rule.

## Phase 6: This tree

- **6.1** This is v7.3.6. The code the patch touches is identical here,
  and the iomap punch path has been present since v7.0.
- **6.2** The patch applies cleanly at a -10 line offset.
- **6.3** No related fix is in v7.3..v7.3.6. Upstream has no follow-up
  or revert of `c9d3f5031aa9` up to v7.4-rc5.

## Phase 7: Subsystem

- **7.1** fs/ntfs3, a specific filesystem, rated IMPORTANT. Volumes
  shared with Windows often use NTFS compression.
- **7.2** ntfs3 is actively developed, with many fixes in v7.3.y.

## Phase 8: Impact and risk

- **8.1 Who is affected:** ntfs3 users who punch holes in natively
  compressed files.
- **8.2 Trigger:** an unprivileged fallocate punch that is not aligned
  to the compression frame (usually 64K). A 4K-aligned punch is enough.
- **8.3 Severity:** HIGH for the affected users. The punched data is not
  persistently removed despite a success return, raw compressed bytes
  can show up in the page cache, and a later write to the same frame
  could put that garbage on disk.
- **8.4 Risk-benefit:** six lines, early return, low risk. The benefit
  is moderate (a niche case, but a data-integrity one). The change to
  -EINVAL is visible to applications, but the success it replaces was
  false.

## Phase 9: Decision

**For:**
- Stops a path that reports success while leaving the data on disk.
- Stops a path that can put raw compressed bytes in the page cache and
  possibly on disk.
- Tiny and self-contained, written by the maintainer, applies cleanly,
  no upstream follow-up needed.

**Against:**
- The commit message claims no bug, there is no report, and no one
  reviewed it on the list.
- It is a user-visible change from success to -EINVAL.
- The corruption analysis is from code reading, not a runtime test.

**Stable rules:**
1. Obviously correct: PASS (an early return before any state changes).
2. Fixes a real bug: PASS from code analysis (not reproduced at
   runtime).
3. Important: PASS, a data-integrity problem on a filesystem.
4. Small: PASS (+6 lines).
5. No new feature: PASS (it removes a broken case).
6. Applies here: PASS.

No exception category applies.

## Verification

- [Phase 1] `git show c9d3f5031aa9`: only the author's SoB; dated Oct
  2026; in origin/master before v7.4-rc5.
- [Phase 2] Read `attr_punch_hole` (attrib.c:2323-2389), the
  `ntfs_fallocate` punch path (file.c:469-575), and
  `ntfs_iomap_begin`/`_end`/`put_folio` (inode.c:940-1162).
- [Phase 2] Confirmed `ntfs_aops_cmpr` has no `writepages`
  (inode.c:2313-2318) and that only `ntfs_aops` sets `.writepages`
  (inode.c:2305).
- [Phase 2] Confirmed `do_writepages` returns 0 without `->writepages`
  (mm/page-writeback.c:2561-2565).
- [Phase 2] Confirmed compressed writes use `ntfs_compress_write` and
  `ni_write_frame` (file.c:1295, 987-1100), and that writable mmap is
  refused for compressed files (file.c:409-414).
- [Phase 2] Confirmed the fast path in `attr_data_get_block` returns
  cached LCNs without checking for compression, and the slow path
  returns `COMPRESSED_LCN` (attrib.c:963-971, 1107-1115).
- [Phase 3] `git blame`: the unaligned branch is from `be71b5cba2e6`
  (2021); the iomap zeroing in the punch path is from `099ef9ab9203d`
  (in v7.0 and v7.1).
- [Phase 3] `git log v7.3..v7.3.6 -- fs/ntfs3`: no related fix present.
- [Phase 3] `git log c9d3f5031aa9..origin/master -- fs/ntfs3`: no revert
  or follow-up.
- [Phase 4] `b4 dig -c`: found patch 10/11; saved the mbox; no replies;
  the cover letter describes patch 10 as rejecting unaligned compressed
  punches.
- [Phase 4] `lei` search: no stable-list discussion found (the query
  matched loosely).
- [Phase 6] `git describe HEAD` = v7.3.6; `git apply --check` succeeds
  (Hunk #1 at 2376, offset -10).
- UNVERIFIED: I did not run the pre-patch behaviour in a VM. The claims
  that the punch data is not persisted and that raw compressed bytes
  reach the page cache come from code reading only.

**YES**

 fs/ntfs3/attrib.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 73ccb4816e691..03f1a68abb6c9 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -2383,6 +2383,12 @@ int attr_punch_hole(struct ntfs_inode *ni, u64 vbo, u64 bytes, u32 *frame_size)
 
 	if ((vbo | bytes) & mask) {
 		/* We have to zero a range(s). */
+		if (is_attr_compressed(attr_b)) {
+			/* Compressed file punch must be frame aligned. */
+			return -EINVAL;
+		}
+
+		/* Sparse files can be punched. */
 		if (!frame_size) {
 			/* Caller insists range is aligned. */
 			return -EINVAL;
-- 
2.53.0

