Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875395;
	b=AQdTsx3MCONuFrCROVFipI0HYiBxq3rlHJAenhtNgdXkddh5SIiDUZfzYPBE0T/ioBZf
	 U1GDRDzhHV63xe+D6EXflYae81HUl509z9lbAGCuzLFGSNPvvN4BNRzUewBOI+Op523sc
	 AV/O1W0XpxwoGQ0UiNKYTrwKQb7YxIFNWnXn3qFVw5e+tjmLnqANovRadLzd/rRTTH8Lh
	 8Z6fOB9lLCOrQMkdeXYFIYrYKHLwX9RzLyHEMKVJWJBMXVi+nhsyt372gv781G+22dZe3
	 TZQWg5p78cRHkQphFFeRsuRIY+qIv7z/nAkIESTbwomxsraCNmz3z0PnL0a3feTeIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=q7soixd7OLbaWLKarNO0Qp5rDi2yfeIA1ReLL5awwc0=;
	b=Q6bka6ytbKYO66AzMNjlblJTnBPD2eksZcXLksRHveaN0GfH+Pw1MAH3m4L0u8vtgfgS
	 CVd7+MegQyPQBg9UpP0R8YgkAM+BEJ6ZWZ8Hcu0HBlGoTm7hIraJjrECq9Qy0bmI21MbB
	 2hqdf7CbwTbgJJQVTnZ3Hxj+HFpVnzZxKD3Vx8OnaqtP1ysT1Wax/L7XJ6b3z2g45LRYA
	 U0SNdT8u9qMroFEp0BPga4A5OFHxal8Fh2DJqnfMbiy3sfwAn7hN3UzIoCk6Hfofu+S+1
	 c8T9Ax/DASoI3qdLwnflwZQxe7ysmc1GhUwqxdpTXm8fX3NjqGP4/73sUCWC3sqF8Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxDlvPpf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB83608EA88;
	Mon, 21 Dec 2026 17:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxDlvPpf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196FB1F008B4;
	Mon, 21 Dec 2026 17:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875395;
	bh=q7soixd7OLbaWLKarNO0Qp5rDi2yfeIA1ReLL5awwc0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VxDlvPpfXhwb7q2AR8QpRtAG4D/5j3psnUXkjrt5BIyldPURWoF2eCJryGBnf0uFk
	 yuKm3nsd7EsMh/hEC7YhqIEzQhVO311bbG1UvFAIbx8GPJHw4H1CIWzpSNsNk+qtsD
	 uuJbs30sa8lPn+LHN4VCKXKup4U+1g7sWyWoVMRd4i8lhj0cTr6ma2DhKlsHBjqFN9
	 1D3ZvNwun2AVot+IFXxPQkW0uGyCbLuZCOhLJxRyAzyWonDbNoBebZuwy+MNGteCoi
	 kdJzq29iYKdcWV2yL6SGe6hmwKx7wkWIwLWTBNTBZBowgug785CvmJchjJP4IUj/cN
	 pc0TGdRibVLWg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] fs/ntfs3: reserve a compression unit in maxbytes_sparse
Date: Mon, 21 Dec 2026 12:08:31 -0500
Message-ID: <20261221171316.1184659-1196-sashal@kernel.org>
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

From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

[ Upstream commit 4bc61b5e98d4815ce062a0f95ab0da382018e857 ]

With 32-bit clusters, the maximum size of a sparse file was computed
as the largest offset addressable by a 32-bit VCN.

Reserve one compression unit below the limit so the rounded-up VCN
still fits.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: fs/ntfs3: reserve a compression unit in maxbytes_sparse
(mainline 4bc61b5e98d48, v7.4-rc1)

**Local tree:** v7.3.6 (`git describe HEAD`, Makefile 7/3/6).

### Phase 1: Commit message
- **1.1** Subsystem `fs/ntfs3`. The verb is "reserve", meaning a limit
  is tightened. Intent: lower `maxbytes_sparse` so that the size,
  rounded up to the compression unit, still fits in a 32-bit VCN.
- **1.2** Tags: only the author's SoB. Konstantin Komarov is the NTFS3
  maintainer in MAINTAINERS. There is no Reported-by, Tested-by,
  Reviewed-by or Link tag.
- **1.3** The body says that with 32-bit clusters, `maxbytes_sparse` was
  the largest offset a 32-bit VCN can address. Rounding that up to a
  compression unit overflows. The code comment adds "xfstest 308 on
  sparse file", so the bug was found with xfstests generic/308. No
  version information is given.
- **1.4** This is a bug fix: it prevents a 32-bit integer overflow, even
  though the message never says "overflow".

### Phase 2: Diff
- **2.1** One file, `fs/ntfs3/super.c`, about +7/-2 lines in
  `ntfs_init_from_boot()`, inside the `#else`
  (non-`CONFIG_NTFS3_64BIT_CLUSTER`) branch. Surgical.
- **2.2** Before: `maxbytes_sparse = 2^(cb+32) - 1`. After: the same
  value minus `cluster_size << 4` (16 clusters). `s_maxbytes` is
  unchanged.
- **2.3** Integer overflow (wrap) bug. I checked the mechanism in this
  tree:
  - `CLST` is `u32` when 64-bit clusters are off (`ntfs.h:77`). That
    Kconfig option defaults to off ("recommended to say N").
  - In `attr_set_size_ex()` (`fs/ntfs3/attrib.c:482-496`),
    sparse/compressed attributes use `align = cluster_size << c_unit`.
    Compressed files get `c_unit = NTFS_LZNT_CUNIT` (4) (`inode.c:1688`,
    `frecord.c:1774`), so `align` is 16 clusters. The code then computes
    `new_alloc = round_up(new_size, align)` and `new_alen = new_alloc >>
    cluster_bits`, with `new_alen` declared `CLST`.
  - The only size check is in `ntfs_set_size()` (`inode.c:899`), against
    `maxbytes_sparse`. With the old limit, any `new_size` in the last 16
    clusters of the 2^32-cluster range passes. It then rounds up to
    `2^(cb+32)`, so `new_alen` wraps to 0.
  - In the grow path, `to_allocate = new_alen - old_alen`
    (`attrib.c:589`) then underflows. That feeds `run_add_entry()` and
    `mi_pack_runs()`, and `data_size` and `alloc_size` are written from
    inconsistent values.
  - The same wrap exists in `attr_data_get_block_locked()`
    (`attrib.c:1151`): `((vcn0 + clen + clst_per_frame - 1) & cmask)`
    overflows when `vcn0 + clen` is close to 2^32.
  - With the new limit, the highest size rounds to `2^32 - 16` clusters,
    which fits.
- **2.4** The fix is obviously correct arithmetic. The only behaviour
  change: sparse/compressed files cannot grow into the last 16 clusters
  of a 16 TB (4K-cluster) range and get -EFBIG instead. Regression risk
  is negligible. The new comment has a trailing space, which is
  cosmetic.

### Phase 3: Git history
- **3.1** The formula dates back to 82cae269cfa95 ("Add initialization
  of super block", v5.15); 96de65a9413e0 (v6.3) last reformatted it. So
  the bug has been in every ntfs3 release, including 7.3.
- **3.2** There is no Fixes: tag. The effective origin is the initial
  ntfs3 import.
- **3.3** The commit is patch 08/11 of "Bugfix and refactoring". It is
  standalone: it only changes a constant expression and needs no other
  patch. Patch 09/11 of the same series (312d2d9bf2e88, "take ni_lock()
  once in ntfs_readdir()") is already in v7.3.6.
- **3.4** The author is the subsystem maintainer.
- **3.5** No dependencies. `NTFS_LZNT_CUNIT` and `sbi->cluster_size`
  exist in this tree.

### Phase 4: Mailing list
- **4.1** `b4 dig` found the thread
  `20261009171704.11379-1-almaz.alexandrovich@paragon-software.com`.
  There is only one revision (v1). The cover letter lists patches 02,
  05, 07 and 08 as fixes for "cluster allocation and sparse file size
  handling".
- **4.2** The thread holds 12 messages: the cover letter and 11 patches.
  There are no replies, no review and no NAK.
- **4.3** There is no external bug report. The trigger is xfstests
  generic/308, per the code comment.
- **4.4** The fix is standalone. Its siblings are independent.
- **4.5** A lei search for the subject found no stable-specific
  discussion.

### Phase 5: Semantics
- **5.1–5.2** `maxbytes_sparse` is used in four places:
  - `ntfs_set_size()`, which the write-extend path (`file.c:1290`),
    truncate/setattr (`file.c:744`) and fallocate (`file.c:658,682`) all
    call
  - `attr_insert_range()`
  - `ntfs_get_maxbytes()`, used by llseek and the iomap report path
- **5.4** It is reachable from userspace. Any user with write access to
  a compressed file can write at an offset near 16 TiB (with 4K
  clusters). For example, files created in a compressed directory
  inherit compression (`inode.c:1481`). Since the file is
  sparse/compressed, no real space is needed. Generic checks allow this,
  because `s_maxbytes` is `0xFFFFFFFF << cb`, which is above the new
  limit.
- **5.5** The same frame-rounding pattern in
  `attr_data_get_block_locked()` is also protected by the tighter limit.

### Phase 6: Local tree
- **6.1** The buggy line is at `fs/ntfs3/super.c:1239`, identical to the
  parent of the upstream commit.
- **6.2** `git apply --check` of the upstream patch on v7.3.6 succeeds,
  so it applies cleanly.
- **6.3** There is no earlier or alternative fix in this tree.

### Phase 7: Subsystem
- **7.1** Filesystem (ntfs3), criticality IMPORTANT: it is used for
  Windows and dual-boot volumes and removable media.
- **7.2** Very active: many fixes per release, and many already
  backported to 7.3.y.

### Phase 8: Impact and risk
- **8.1** Affects ntfs3 users with the default 32-bit `CLST`, on
  compressed files (and sparse files with `c_unit=4`).
- **8.2** Triggered by extending a compressed/sparse file to within 16
  clusters of the 32-bit VCN limit. That is cheap to do with a single
  pwrite at a large offset and needs no privilege beyond write access.
  Uncommon in normal use, but deterministic, and xfstests hits it.
- **8.3** Failure mode: u32 wraparound in the allocation/run arithmetic,
  leaving inconsistent attribute sizes and runs on disk. That is
  metadata corruption, MEDIUM-HIGH severity. The exact downstream
  symptom (corruption vs. error vs. crash) is not runtime-verified.
- **8.4** Benefit is moderate. Risk is very low: one constant, mount-
  time only.

### Phase 9: Synthesis
- **For:** the overflow is real and confirmed in this tree's code. The
  fix is a single obviously-correct line from the maintainer, has no
  dependencies and applies cleanly. The bug can be reached from
  userspace and has been present since v5.15.
- **Against:** the commit message is terse and the patch had no external
  review. The trigger is an edge case near the 16 TB logical size.
- **Unresolved:** the exact runtime symptom when `new_alen` wraps was
  not reproduced.

**Stable rules:**
1. Obviously correct: PASS.
2. Real bug: PASS (u32 VCN wrap, verified by reading the code).
3. Important: PASS, metadata corruption of the attribute.
4. Small: PASS, one line.
5. No new features: PASS.
6. Applies: PASS.

**Exception category:** none applies.

### Verification
- [Phase 1] Read the commit: SoB only. The author is the NTFS3
  maintainer (checked in MAINTAINERS).
- [Phase 2] Confirmed `typedef u32 CLST` (`ntfs.h:77`) and that
  `new_alen`/`to_allocate` are `CLST` in `attr_set_size_ex()`. Confirmed
  that compressed files use `c_unit=4` and `align = cluster_size <<
  c_unit`. Confirmed that `ntfs_set_size()` is the only gate against
  `maxbytes_sparse`.
- [Phase 3] `git blame`: the line comes from 82cae269cfa95 (v5.15),
  reformatted in 96de65a9413e0 (v6.3).
- [Phase 3] Sibling 312d2d9bf2e88 (patch 09/11) is already in v7.3.6.
- [Phase 4] `b4 dig -a`: one revision. The saved mbox has 12 messages
  and no replies. lei found no stable discussion.
- [Phase 5] Checked the callers of `ntfs_set_size` in `file.c` (write,
  setattr, fallocate) and the `s_maxbytes` value.
- [Phase 6] v7.3.6 `super.c:1239` matches the pre-image. `git apply
  --check` succeeds.
- [Phase 6] Kconfig: `NTFS3_64BIT_CLUSTER` is off by default, so the
  buggy branch is the common one.
- UNVERIFIED: whether generic/308 crashes or only corrupts metadata on
  an unpatched 7.3. The concrete runtime symptom was not reproduced.

The fix is one obviously-correct line that stops a u32 cluster-count
wrap on compressed/sparse ntfs3 files near the size limit. It has no
dependencies and applies cleanly to v7.3.6.

**YES**

 fs/ntfs3/super.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 58ef6be3286b1..3320deaa779f7 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -1235,8 +1235,13 @@ static int ntfs_init_from_boot(struct super_block *sb, u32 sector_size,
 	sbi->maxbytes_sparse = MAX_LFS_FILESIZE;
 	sb->s_maxbytes = MAX_LFS_FILESIZE;
 #else
-	/* Maximum size for sparse file. */
-	sbi->maxbytes_sparse = (1ull << (cluster_bits + 32)) - 1;
+	/* 
+	 * Maximum size for sparse file:
+	 * 16 aligned up clusters should fit in 32 bits.
+	 * xfstest 308 on sparse file.
+	 */
+	sbi->maxbytes_sparse = (1ull << (cluster_bits + 32)) - 1 -
+			       (sbi->cluster_size << NTFS_LZNT_CUNIT);
 	sb->s_maxbytes = 0xFFFFFFFFull << cluster_bits;
 #endif
 
-- 
2.53.0

