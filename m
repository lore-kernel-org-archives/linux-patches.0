Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874972;
	b=jl3WStu/it2K2SW7NJGJ3YQ7MFHzkCg9V8xS7jHq7lhZ033pAfmQmxSu5lsYRQtLgwjC
	 AMq8R50PtjTkEeemY2C7YLOb0zaHGF+hEYKFyeLb74wd31qqcJvq/Bjwp5B487ESrCz1L
	 cVN+vzP+QaFRcspwgRK9PHAuE5nMvBoPp1CTrl1hOlGk4APMJX1NykYRg73A6qHkG90oo
	 4uZK25TIegG/DsG7WsWkSGu7upDXVpJE8udkaaHJbkwutBfS2bzjngx+rmpoM2L1wC8/C
	 cy+KjvYUy8yw9nBrX/TKCN11mgkxO15IPwSzvrah45U9P9podq+35G4cr9ecmaJ2dnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WNAdxfTJpWGS/c74XQiG9CbvpmvESY4rDSZ9GGgAQzg=;
	b=SuRAmq8Pz01nBiX5Mx0YDz9fzCi07t3N2UCq6251dmLPnASfddmlnci+Jlgi6fxcYR1q
	 8ZwnTUgdgMlC50GMyE/ij3G6nkJ2eFeuWXepRMkcMVhr740iN/Fev2EhsmIhk7QfAxcxU
	 2D+A2ouQklInVwV7v5QlulTXfZpwnsHtIWI3utrIs3K582RnyCkDRivg83Mn317sEZChg
	 eL2jnl4R+et44a3rU40PXPo/UVQjNHDVAajDMUW0l0eDpDCzDBRb8ninaoFf3N4tcvi9y
	 9d/WXz7U4aC8672ggDImSR50znTvWJUoeMrn6bE0I2jgzaDMCrKYcWNnC7CpJmRJa+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DudL7VVI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000EA60726FD;
	Mon, 21 Dec 2026 17:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DudL7VVI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CBCF1F000DC;
	Mon, 21 Dec 2026 17:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874971;
	bh=WNAdxfTJpWGS/c74XQiG9CbvpmvESY4rDSZ9GGgAQzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DudL7VVIpUoEI1UKHpEdXAL7St9JWF6cZNbtRZDJFcza+fKvrKWus0v2bxL/XuTNA
	 kq2MBusrqpnhjkklxQZRnQ6DwnV+7nHFsY94johphs+Avgs0MyJEYUF3fUOEA/alu9
	 0bhfIbairs8tPK933V5b9ebJUZ1B138YBjJabLnyh6G8Fw9qYPagtutmLg7h9Q7u3z
	 5aXRztrcwuF/AlqA94m/R8pNCUrNmvAJfg23itF/WpUf+B+z6e9RXf6HyGasby0UzG
	 2+gkx6dUTRDbnxEcX7i0Hm0qvD3Jze+EhfZgSWDS/Bms6ye+BehDCAQIfY56WGIzNZ
	 VMgTbBvwY9tfw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ntfs: fix incorrect VCN units for index blocks in large clusters
Date: Mon, 21 Dec 2026 12:04:43 -0500
Message-ID: <20261221171316.1184659-968-sashal@kernel.org>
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

From: Hyunchul Lee <hyc.lee@gmail.com>

[ Upstream commit 15b7bc4067bf07e5b8fe9ce137785543076fe830 ]

NTFS stores VCNs for index blocks smaller than their cluster in fixed
512-byte units, independent of logical sector size. Use correct block
units when initializing and traversing these indexes so directory indexes
are located correctly.

Verified on a Windows-created 4Kn/32KB-cluster NTFS volume that when the
index block is smaller than the cluster, the VCN unit is 512 bytes.

Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "ntfs: fix incorrect VCN units for index blocks in large
clusters" go to 7.3.y? Yes

This is upstream commit 15b7bc4067bf0, first in v7.4-rc1. The local tree
is v7.3.6, and the new fs/ntfs driver is in it.

**What it fixes.** The bug hits volumes whose sector size is not 512
bytes (in practice 4Kn disks with 4096-byte sectors) and whose clusters
are bigger than the 4 KiB index block (8K–64K). On those volumes the
driver measures index-block positions in units of the sector size. NTFS
actually uses fixed 512-byte units in that case. As a result:
- **Lookups fail.** Opening or stat-ing a name in a large directory
  reads the wrong index block, so the call fails with EIO or ENOENT.
  `readdir` already uses 512-byte units (`fs/ntfs/dir.c:868`), so files
  show up in `ls` but cannot be opened.
- **Writes corrupt the directory index.** New index blocks get the wrong
  VCN numbers, and the wrong bits in the index bitmap are used. Windows,
  chkdsk and the driver's own `readdir` then see an inconsistent index.
- **New directories get a wrong on-disk value.**
  `clusters_per_index_block` is written as 1 instead of 8.

The fix sets the unit to 512 bytes in those spots. That matches ntfs3
(`fs/ntfs3/index.c:946`, `SECTOR_SHIFT`) and this driver's own `readdir`
code. Volumes with 512-byte sectors are unaffected, because the two
values are equal there.

**Stable rules.**
1. **Correct and tested: pass.** The fix is constant substitution. It
   agrees with ntfs3 and with the driver's own `readdir`, and the author
   checked it on a volume created by Windows.
2. **Real bug: pass.** Lookups fail on real volumes.
3. **Important: pass.** It causes on-disk metadata corruption and makes
   files inaccessible.
4. **Small: pass.** 12 lines added and 13 removed. Only 5 of those
   changes alter code; the rest are comments.
5. **No new features: pass.**
6. **Applies to this tree: pass.** `git apply --check` succeeds with
   only line offsets.

**Risk.** Very low. The new value equals the old one on 512-byte-sector
volumes, so behaviour only changes on the affected setup. The constants
used are already defined in `fs/ntfs/ntfs.h` and used in the same files.

**Concerns.**
- Only 4Kn disks with clusters larger than 4 KiB are affected. That
  combination is realistic for large data drives.
- The author's v2 had `Fixes: 27d5cd2d940b` and `Cc: stable`, but the
  maintainer dropped both when applying it. The Fixes tag looks wrong
  anyway: the faulty lines come from the driver import and from the
  classic driver, not from that commit. That commit is in 7.3.6
  regardless, as 08d1c24d04e24.
- I did not compile the patched files or test it on a 4Kn volume.

## Phase walkthrough

### Phase 1: commit message
- **1.1** Record: the subsystem is `ntfs:` and the verb is "fix". The
  claim is that VCNs for index blocks smaller than a cluster were
  converted with the sector size instead of the fixed 512-byte unit.
- **1.2** Record: the tags are Signed-off-by Hyunchul Lee (author),
  Reviewed-by Baolin Liu, and Signed-off-by Namjae Jeon (ntfs
  maintainer). The applied commit has no Fixes:, Reported-by, Link or
  Cc: stable. The v2 on the list had `Fixes: 27d5cd2d940b` and `Cc:
  stable@vger.kernel.org`, and both were dropped on apply.
- **1.3** Record: on volumes with 4K sectors and clusters larger than
  the index block, the driver finds directory index blocks in the wrong
  place. The author checked this on a 4Kn volume with 32 KB clusters
  created by Windows.
- **1.4** Record: this is an explicit fix, not one disguised as cleanup.

### Phase 2: diff
- **2.1** Record: the files are `index.c` (1 line), `inode.c` (4 lines,
  in two functions), `namei.c` (2 spots in `__ntfs_create`), plus
  comment changes in `index.h` and `layout.h`. The changed functions are
  `ntfs_index_lookup()`, `ntfs_read_locked_inode()`,
  `ntfs_read_locked_index_inode()` and `__ntfs_create()`. It is a
  surgical fix in one subsystem.
- **2.2** Record: in every spot the code now uses `NTFS_BLOCK_SIZE` /
  `NTFS_BLOCK_SIZE_BITS` (512 / 9) where it used `vol->sector_size` /
  `sector_size_bits`. This only applies on the branch where the cluster
  is larger than the index block.
- **2.3** Record: this is a unit-conversion bug. With 4K sectors,
  `ntfs_ib_vcn_to_pos()` shifts VCN 8 to 32K instead of 4K. That gives
  lookup failures and EIO (the `index_block_vcn` mismatch check), wrong
  VCNs in newly allocated blocks, wrong bitmap bits
  (`ntfs_ibm_vcn_to_pos`/`ntfs_ibm_pos_to_vcn`), and a wrong
  `clusters_per_index_block` on disk.
- **2.4** Record: the fix is obviously correct. It matches `dir.c:868`
  and ntfs3. Regression risk is negligible because nothing changes when
  the sector size is 512.

### Phase 3: git history
- **3.1** Record: `git blame` traces the faulty lines to 1e9ea7e04472d
  (Revert "fs: Remove NTFS classic"), 0a8ac0c1fa0b9 ("ntfs: update
  directory operations") and af0db57d4293c ("ntfs: update inode
  operations"). All three came in the v7.1 merge window and are in 7.3.
- **3.2** Record: the v2's Fixes target 27d5cd2d940b corresponds to
  mainline 3581ef455875a. It is in this tree as 08d1c24d04e24. That
  commit did not introduce the sector-size usage.
- **3.3** Record: fs/ntfs is very active and 7.3.y already carries many
  ntfs fixes. The patch is standalone, and nothing in mainline carries a
  `Fixes:` pointing at it.
- **3.4** Record: the author is a regular contributor to ntfs and also
  reviews for it. Namjae Jeon, the maintainer, applied it.
- **3.5** Record: no dependencies. The constants exist in `ntfs.h:76-77`
  and are already used in these files.

### Phase 4: mailing list
- **4.1** Record: `b4 dig` found v2 at https://patch.msgid.link/20260918
  -fix-c8k-index-v2-1-7c7c5d0b78ac@gmail.com. v1 differed only by the
  missing Fixes/Cc tags. Baolin Liu replied "Looks good to me" with a
  Reviewed-by, and Namjae Jeon replied "Applied it to #ntfs-next". There
  were no objections.
- **4.2** Record: I did not run `b4 dig -w`. The ntfs maintainer did
  handle the patch himself.
- **4.3** Record: there is no separate bug report. The author reproduced
  it on real Windows-formatted media.
- **4.4** Record: single patch, not part of a series.
- **4.5** Record: the author nominated it for stable in v2 (`Cc:
  stable`). I did not search the stable list beyond that.

### Phase 5: code semantics
- **5.1–5.4** Record: `itype.index.vcn_size_bits` is used by
  `ntfs_lookup_inode_by_name()` (`dir.c:316,339`), the VFS lookup path
  that any user hits with open or stat. `icx->vcn_size_bits` drives
  `ntfs_ib_read()`, `ntfs_ib_write()` and the bitmap helpers used for
  create, unlink and rename. `__ntfs_create()` runs on mkdir. All of it
  is reachable from userspace on a mounted volume.
- **5.5** Record: `readdir` (`dir.c:868`) already uses
  `NTFS_BLOCK_SIZE_BITS`, which confirms the inconsistency and the
  intended unit. ntfs3 uses `SECTOR_SHIFT`.

### Phase 6: local tree
- **6.1** Record: all five changed spots exist in v7.3.6: `index.c:876`,
  `inode.c:1050,1652`, `namei.c:438,572`. Mount accepts sector sizes up
  to 4096 (`super.c:667`).
- **6.2** Record: `git apply --check` applies cleanly with offsets only.
- **6.3** Record: no other fix for this is in the tree.

### Phase 7: subsystem
- **7.1** Record: filesystem, rated IMPORTANT. The new ntfs driver
  handles NTFS volumes from Windows.
- **7.2** Record: very active development with a steady stream of stable
  fixes.

### Phase 8: impact and risk
- **8.1** Record: users of the new ntfs driver whose NTFS volume has
  non-512-byte sectors and clusters larger than 4 KiB.
- **8.2** Record: any lookup or modification in a directory big enough
  to need index blocks. It is deterministic, not a race, and an
  unprivileged user with access to the mount can trigger it.
- **8.3** Record: HIGH. Files in such directories cannot be accessed,
  and directory changes corrupt the on-disk index.
- **8.4** Record: the benefit is high for affected users. The risk is
  very low because nothing changes on 512-byte-sector volumes. The
  trade-off is favourable.

### Phase 9: synthesis
- **9.1** For: real metadata corruption and lookup failures, a tiny and
  obviously correct change, agreement with ntfs3 and the driver's own
  `readdir`, maintainer-applied, the author's stable nomination, a clean
  apply. Against: the affected population is narrow. Unresolved: no
  compile or runtime test here.
- **9.2** The checklist passes on all six points (details above).
- **9.3** No exception category applies; this is a plain bug fix.
- **9.4** Decision: YES.

## Verification
- [Phase 1] Read the commit in mainline (`git show 15b7bc4067bf0`).
  Tags: author SoB, one Reviewed-by, maintainer SoB, no Fixes/Cc.
- [Phase 2] Checked every hunk in the tree.
  `ntfs_ib_vcn_to_pos`/`ntfs_ib_pos_to_vcn` (`index.c:90-97`),
  `ntfs_ib_read` and its VCN consistency check (`index.c:765-790`), and
  the bitmap helpers (`index.c:1021-1032`) all use `vcn_size_bits`.
- [Phase 3] Ran `git blame` on the faulty lines and `git describe
  --contains` on the three commits; all come from the v7.1-era import.
  `git describe --contains` puts 15b7bc4067bf0 in v7.4-rc1. Grepping
  mainline found no follow-up `Fixes:` referencing it.
- [Phase 3] `git merge-base --is-ancestor` shows 27d5cd2d940b is not an
  ancestor of 7.3; its backport 08d1c24d04e24 is in HEAD.
- [Phase 4] `b4 dig -a` found the series (v1 and v2, v2 applied). `b4
  dig -m` gave the thread: the v2 changelog "Add a Fixes and Cc tags",
  the Reviewed-by, and "Applied it to #ntfs-next".
- [Phase 5] `dir.c:316,339` (lookup) uses `itype.index.vcn_size_bits`;
  `dir.c:865-868` (`readdir`) already uses `NTFS_BLOCK_SIZE_BITS`;
  `fs/ntfs3/index.c:946` uses `SECTOR_SHIFT`.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check -v`
  succeeds. `super.c:667` accepts sector sizes up to 0x1000.
  `NTFS_BLOCK_SIZE_BITS` is defined at `ntfs.h:77` and `namei.c`
  includes `ntfs.h`.
- UNVERIFIED: no compile of the patched tree and no runtime test on a
  4Kn volume. The compile risk is negligible because only existing enum
  constants are swapped in.
- UNVERIFIED: how common 4Kn volumes with large clusters are among users
  of this driver.

**YES**

 fs/ntfs/index.c  | 2 +-
 fs/ntfs/index.h  | 2 +-
 fs/ntfs/inode.c  | 8 ++++----
 fs/ntfs/layout.h | 6 +++---
 fs/ntfs/namei.c  | 7 +++----
 5 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index 676ae22678141..ee1c69ecde383 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -897,7 +897,7 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 	if (ni->vol->cluster_size <= icx->block_size)
 		icx->vcn_size_bits = ni->vol->cluster_size_bits;
 	else
-		icx->vcn_size_bits = ni->vol->sector_size_bits;
+		icx->vcn_size_bits = NTFS_BLOCK_SIZE_BITS;
 
 	icx->cr = ir->collation_rule;
 	if (!ntfs_is_collation_rule_supported(icx->cr)) {
diff --git a/fs/ntfs/index.h b/fs/ntfs/index.h
index 9a03f53bba479..a898e348f2c9e 100644
--- a/fs/ntfs/index.h
+++ b/fs/ntfs/index.h
@@ -37,7 +37,7 @@
  *		(maximum is MAX_PARENT_VCN)
  * @ib_dirty:	true if the current index block (@ia/@ib) was modified
  * @block_size:	size of index blocks in bytes (from $INDEX_ROOT or $Boot)
- * @vcn_size_bits: log2(cluster size)
+ * @vcn_size_bits: log2 of the VCN unit size
  * @sync_write:	true if synchronous writeback is requested for this context
  *
  * @idx_ni is the index inode this context belongs to.
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ee0dfe388f0f..8cad92d20f24d 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1065,8 +1065,8 @@ static int ntfs_read_locked_inode(struct inode *vi)
 			ni->itype.index.vcn_size = vol->cluster_size;
 			ni->itype.index.vcn_size_bits = vol->cluster_size_bits;
 		} else {
-			ni->itype.index.vcn_size = vol->sector_size;
-			ni->itype.index.vcn_size_bits = vol->sector_size_bits;
+			ni->itype.index.vcn_size = NTFS_BLOCK_SIZE;
+			ni->itype.index.vcn_size_bits = NTFS_BLOCK_SIZE_BITS;
 		}
 
 		/* Setup the index allocation attribute, even if not present. */
@@ -1667,8 +1667,8 @@ static int ntfs_read_locked_index_inode(struct inode *base_vi, struct inode *vi)
 		ni->itype.index.vcn_size = vol->cluster_size;
 		ni->itype.index.vcn_size_bits = vol->cluster_size_bits;
 	} else {
-		ni->itype.index.vcn_size = vol->sector_size;
-		ni->itype.index.vcn_size_bits = vol->sector_size_bits;
+		ni->itype.index.vcn_size = NTFS_BLOCK_SIZE;
+		ni->itype.index.vcn_size_bits = NTFS_BLOCK_SIZE_BITS;
 	}
 
 	/* Find index allocation attribute. */
diff --git a/fs/ntfs/layout.h b/fs/ntfs/layout.h
index e4d246f0159fe..2de83d4ca40b9 100644
--- a/fs/ntfs/layout.h
+++ b/fs/ntfs/layout.h
@@ -1883,8 +1883,8 @@ struct index_header {
  * @index_block_size:   Size of each index block in bytes
  *                      (in $INDEX_ALLOCATION).
  * @clusters_per_index_block:
- *                      Clusters per index block (or log2(bytes)
- *                      if < cluster).
+ *                      Clusters per index block, or 512-byte units when
+ *                      the index block is smaller than a cluster.
  *                      Power of 2; used for encoding block size.
  * @reserved:           3 bytes reserved/alignment (zero).
  * @index:              Index header for root entries (entries follow
@@ -1924,7 +1924,7 @@ struct index_root {
  * @lsn:                Log sequence number of last modification.
  * @index_block_vcn:    VCN of this index block.
  *                      Units: clusters if cluster_size <= index_block_size;
- *                      sectors otherwise.
+ *                      512-byte blocks otherwise.
  * @index:              Index header describing entries in this block.
  *
  * When creating the index block, we place the update sequence array at this
diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index 850555bc22b22..e2fa1b685613d 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -433,9 +433,8 @@ static struct ntfs_inode *__ntfs_create(struct mnt_idmap *idmap, struct inode *d
 			ni->itype.index.vcn_size_bits =
 				vol->cluster_size_bits;
 		} else {
-			ni->itype.index.vcn_size = vol->sector_size;
-			ni->itype.index.vcn_size_bits =
-				vol->sector_size_bits;
+			ni->itype.index.vcn_size = NTFS_BLOCK_SIZE;
+			ni->itype.index.vcn_size_bits = NTFS_BLOCK_SIZE_BITS;
 		}
 	}
 
@@ -571,7 +570,7 @@ static struct ntfs_inode *__ntfs_create(struct mnt_idmap *idmap, struct inode *d
 				NTFS_B_TO_CLU(vol, ni->vol->index_record_size);
 		else
 			ir->clusters_per_index_block =
-				ni->vol->index_record_size >> ni->vol->sector_size_bits;
+				ni->vol->index_record_size >> NTFS_BLOCK_SIZE_BITS;
 		ir->index.entries_offset = cpu_to_le32(sizeof(struct index_header));
 		ir->index.index_length = cpu_to_le32(index_len);
 		ir->index.allocated_size = cpu_to_le32(index_len);
-- 
2.53.0

