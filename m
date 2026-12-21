Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874735;
	b=hwkZtG8B1ZH4SVu4O78O+8UmZAyGxM1ynK0yM1k5LUX5rqkOccGFeeJ1TSeSD+B9ewNo
	 a4xc6G0NNlj+EO3IKhTb0AvbLK6UpAuCYZnskwrktWzB8ds7R1bFEr2htTlnOQqG16a2z
	 wiEo2DF6TQTLMwtLzYSOYY41+QwMu4gdj8P2kVo6uA7Iqn+iJSq9nzPgIToKeaI7il+eZ
	 zRk+mtYHKWrCw921UI4TxFghA2oczxbQ3KPdU2wqjyGvVaFBevGJ5VW+Hq0GCFHiNrIQj
	 uD1K+9SuxsxlG1QMYmbvjOqX4Am0Twidb2KDnuLvqhmofaWdIVjGIFXqBFDBBTeYDuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=e1OUPnh+d/5vQDnCmS/T7xr/3plaGCU1P+KMIg4GEj8=;
	b=yABCEwuE7U1tieze8es7/OFOnOAmSHcZm1NjJAUPjD/9nSmR5SSpp009R2AMsJyxqeN1
	 MoP5lkt3dHWyb5rQJ50/es/nkr5GiWfVcyzQT1ajj6rpJsZN0gRg8HT0fHKAdmrGbayby
	 U8WjR/OO05pdyjIAIWWSZW3LKIxOmE05cakt3qN+fzz+G40jfze5tCPhfPrLnoIFuY4BM
	 cw+lORoU0c0zuHynkY2T2/TwcAkUn2F+y+2DRRfMd2nI4jAguoIqT4d/Us5MzJQqWqpNW
	 +vPp5s2JyuJ4gKuKX6kqlmhDIbEP1tQBYL4YW51peUluyZjng2EZtODHB+fRR/ERQPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeiBQsGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2619C6072040;
	Mon, 21 Dec 2026 17:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeiBQsGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5357E1F000E7;
	Mon, 21 Dec 2026 17:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874735;
	bh=e1OUPnh+d/5vQDnCmS/T7xr/3plaGCU1P+KMIg4GEj8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QeiBQsGcl3E86T5Z1fBOds5rFicSK7dH34D4wKiDGqxowUM18nNds8O9RNjrvbaWj
	 eQ9po/AT5PQonPRN7hdmUT2soLxUoQRZvBRMT2DU2nOzlDBvoBI3BFLU+hg1DtnsRn
	 L21+ouONjju2cZOhanHaJmfGk4fJZvQ82iFzGeiU08pOme0sTs/cKcSxqacGcSadEy
	 RRGrFjtp9lXBQ+NmP8G9LZ9SGCRsAWTssKk1Z42D4inTEIXHafFzAW5nyDSiYEEegp
	 t/xulXAiUltU2zeST4X9RD+31oHcVi0ahTbtvF0r6iAlaZFbDK2YrWSrUFYoUZ/GLp
	 b1f3aRXzeMgWA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] fs/ntfs3: zero newly allocated clusters when the request is smaller than the frame
Date: Mon, 21 Dec 2026 12:02:26 -0500
Message-ID: <20261221171316.1184659-831-sashal@kernel.org>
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

[ Upstream commit 4ef75fe998262d129d623289f0b2992654caa575 ]

For compressed attributes, allocation is rounded up to a whole
compression frame, so a request covering only part of a frame still
allocates clst_per_frame clusters. The clusters outside the requested
range are then allocated but never written by the caller.

Until now 'zero' was set only when allocation had to start before the
requested VCN. When it started at vcn0 but extended past the end of
the request, the tail clusters were left holding whatever was
previously on disk.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: fs/ntfs3: zero newly allocated clusters when the request is
smaller than the frame

**Short version:** In v7.0 the iomap conversion stopped zeroing part of
each newly allocated compression frame. This tree (v7.3.6) has that
regression. Writing a few clusters into a hole of a Windows-created
sparse file can leave the rest of the 16-cluster frame mapped to
whatever was on disk before. Reading it back then returns old disk data,
possibly from deleted files, where zeros belong. The fix is a one-line
condition that brings back the pre-7.0 behaviour, and it applies cleanly
here.

### Phase 1: Commit message
- **1.1** Subsystem `fs/ntfs3`. Verb "zero". Claimed intent: zero the
  clusters at the end of a frame that get allocated but are never
  written.
- **1.2** Tags: only `Signed-off-by: Konstantin Komarov` (ntfs3
  maintainer). No Reported-by, Link, Reviewed-by, Fixes or Cc: stable.
- **1.3** Compressed and frame-based sparse attributes allocate whole
  frames. Before this fix, `zero` was set only when the allocation
  started before `vcn0`. When it started at `vcn0` but ran past the end
  of the request, the tail clusters kept "whatever was previously on
  disk".
- **1.4** The message describes the bug plainly: allocated clusters are
  exposed without being initialized.

Record: an ntfs3 bug fix for stale disk contents showing up in newly
allocated file clusters.

### Phase 2: Diff
- **2.1** `fs/ntfs3/attrib.c`, 1 line changed in
  `attr_data_get_block_locked()`. A single-file surgical fix.
- **2.2** Before: `if (vcn != vcn0) zero = true;`. After: `if (vcn !=
  vcn0 || clen < to_alloc) zero = true;`. With `zero` set,
  `attr_allocate_clusters()` gets `ALLOCATE_ZERO` instead of
  `ALLOCATE_ONE_FR` and runs `blkdev_issue_zeroout()` over everything it
  allocated (attrib.c:215-223).
- **2.3** Category: uninitialized data reaching file contents
  (information leak plus wrong data).
- **2.4** Obviously correct. `clen` and `to_alloc` are locals already in
  scope. The only cost is extra zeroing I/O when a write covers part of
  a frame.

Record: a minimal, obviously correct condition fix with low regression
risk.

### Phase 3: Git history
- **3.1** Blame: the frame logic comes from c380b52f6c570 (v6.2-rc1),
  which set `zero = true;` unconditionally. Commit 099ef9ab9203d
  ("fs/ntfs3: implement iomap-based file operations", v7.0-rc1) changed
  that to `if (vcn != vcn0) zero = true;`. That change is the
  regression.
- **3.2** No Fixes: tag, but 099ef9ab9203d is plainly the cause, and
  `git merge-base --is-ancestor` confirms it is in this tree.
- **3.3** Upstream this is 4ef75fe998262 (v7.4-rc1). The commits around
  it (de426c6554739, c9d3f5031aa91, ea25564bf0574, ec67e8d61eb40) are
  separate changes, not prerequisites. The partial-allocation fix
  ec67e8d61eb40 is already here as c16a49677579c.
- **3.4** The author is the ntfs3 maintainer and wrote the original
  code.
- **3.5** No dependencies. `git apply --check` succeeds (hunk at offset
  -11).

Record: a regression from v7.0 that exists in this tree; the fix stands
alone.

### Phase 4: Mailing list
`b4 dig -c 4ef75fe998262` failed with lore server errors. A direct lore
query returned 403. The review thread, the reviewers, and any stable
discussion are all **unverified**.

### Phase 5: Code semantics
- **5.1** Function changed: `attr_data_get_block_locked()`.
- **5.2** Callers with `new != NULL`:
  - `ntfs_iomap_begin()` (inode.c:985) always passes `zero=false`. It is
    used by buffered writes, direct-I/O writes and writeback.
  - fallocate (file.c:673), mmap (file.c:433) and
    `ni_allocate_da_blocks_locked` (frecord.c:3360) pass `zero=true`, so
    they are not affected.
  - `ni_decompress_file` (frecord.c:2065) passes `false` but writes
    whole frames itself.
- **5.3** It allocates through `attr_allocate_clusters()`.
- **5.4** Reachability:
  - Frame logic runs when `attr_b->nres.c_unit != 0`. ntfs3 creates its
    own sparse files with `c_unit=0` (frecord.c:1769). Windows-created
    sparse files can have 16-cluster frames, and `mi_enum_attr`
    (record.c:370) only rejects `c_unit` on non-sparse, non-compressed
    attributes, so those files load and use the iomap `ntfs_aops`.
  - For `c_unit` files, delayed allocation is forced off (`da = false`),
    so a `write()` into a hole allocates during `iomap_begin`.
  - On read, `ntfs_iomap_begin` reports a mapped cluster below `i_valid`
    as `IOMAP_MAPPED`. The never-written tail clusters are then read
    straight from disk, with their old contents.
  - Any user with write access to such a file can trigger this.
- **5.5** The head-of-frame case already set `zero`; only the tail case
  was missed.

### Phase 6: This tree
- **6.1** v7.3.6 has 099ef9ab9203d and the buggy line at attrib.c:1156.
- **6.2** Applies cleanly.
- **6.3** No other fix for this is present.

### Phase 7: Subsystem
ntfs3 is a filesystem, so IMPORTANT criticality. It is actively
developed, with many recent fixes after the iomap conversion.

### Phase 8: Impact and risk
- **8.1** Affects ntfs3 users writing to sparse files that use
  16-cluster frames, typically files created on Windows.
- **8.2** Triggered by an ordinary write into a hole that starts on a
  frame boundary and covers less than a whole frame. No privileges are
  needed beyond write access to the file.
- **8.3** Holes read back as old disk data instead of zeros. That is
  both corruption of file contents and a cross-file information leak.
  Severity HIGH.
- **8.4** High benefit, very low risk. The fix brings back the
  `ALLOCATE_ZERO` behaviour that this path had from v6.2 through v6.19.

### Phase 9: Synthesis
- **For:** it fixes a v7.0 regression present in this tree; the failure
  is a real leak of disk contents into files; it is one line from the
  maintainer; it applies cleanly; and it restores long-standing
  behaviour.
- **Against:** no reporter, and the review thread could not be checked.
- **Stable rules:**

| Rule | Result |
|---|---|
| Obviously correct | PASS |
| Fixes a real bug | PASS (stale data exposed) |
| Important issue | PASS (info leak and data corruption) |
| Small | PASS (1 line) |
| No new feature | PASS |
| Applies to this tree | PASS |

- No exception category applies; it qualifies as a regular bug fix.

### Verification
- [Phase 1] Read the upstream commit 4ef75fe998262: only the author's
  SoB, no other tags.
- [Phase 2] Read attrib.c:991-1330 in this tree: `zero` controls
  `ALLOCATE_ZERO`, and `ALLOCATE_ZERO` calls `blkdev_issue_zeroout`
  (attrib.c:215).
- [Phase 3] `git blame`: the line comes from 099ef9ab9203d
  (v7.0-rc1~55^2~10); `git show` confirms it replaced the unconditional
  `zero = true;`.
- [Phase 3] `git merge-base --is-ancestor 099ef9ab9203d HEAD`: it is in
  this tree.
- [Phase 3] `git describe --contains 4ef75fe998262`: v7.4-rc1~36^2~25.
  No later commit in origin/master references it.
- [Phase 4] `b4 dig` failed on lore server errors and a direct lore
  query got 403: **unverified**.
- [Phase 5] `git grep attr_data_get_block`: confirmed each caller's
  `zero` argument. `ntfs_iomap_begin` sets `zero=false` (inode.c:956,
  985).
- [Phase 5] frecord.c:1769 and record.c:370: confirmed that sparse
  attributes with non-zero `c_unit` are accepted, and that ntfs3's own
  new sparse files use `c_unit=0`.
- [Phase 6] `git describe HEAD`: v7.3.6. `git apply --check` of the
  upstream patch succeeded.
- **Unverified:** that Windows typically creates sparse files with
  `c_unit=4` (only the code comment says so). The patched file was not
  compiled; the change only uses locals already in scope.

**YES**

 fs/ntfs3/attrib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 6ef84a290a3b1..c87b2ea605496 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1155,7 +1155,7 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 		to_alloc = ((vcn0 + clen + clst_per_frame - 1) & cmask) - vcn;
 		if (fr < clst_per_frame)
 			fr = clst_per_frame;
-		if (vcn != vcn0)
+		if (vcn != vcn0 || clen < to_alloc)
 			zero = true;
 
 		/* Check if 'vcn' and 'vcn0' in different attribute segments. */
-- 
2.53.0

