Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875376;
	b=APMXOqVk6ZTFia5d2CPVjbpFPkqC8XHww6ILSVyGBpBmO5njMldVQhsYA7M3shF7RQjU
	 w1SFDjVfq8SSW6xJ03xh+NTI3+8Ox2dkYPTmG2DIWcb8iRMsN55/+m13jkb61qopTnd5K
	 w5TSeOUcKKjQcnV1IpaOkgAeY7sv5BL1RHY4ilr3yVf/Qw0hboNRRUuTMTY0rpB/WMSuk
	 RnNnkyXpLRHBn05Q8OMNvxQClrI8fC2frx+NNP73jvI3m2VFFol6Zb96UwECof7iQn/46
	 Y4KO5CfS40TnXbTsXbXAwXh+jKPipJ/coGkrUvLRcLy35dJkWo59t+OHW3OVtnrIi5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dK5ymMB6CbuZOAX3u9fQpLXP2OPy970MdbgGm4CJYG4=;
	b=tUupcb2z39X4SvYOBiuvbbP5qEtkyFqCcTwAttx8bAspXBrqpxaCw/oZGAgs7tmCqpb6
	 ngc8S50P7dPtSR0uEbRzvlfcB1q0o7eypxbgEw8Nyb4DwMP1uX4xsTzgqzCWR6K8LkK7o
	 AZhc/Gj9nB2+YrQf/XlvO8yV5Vz3yqcW5wXWUBWxxgS05bTPFMBx+itPGbEtkMeNz2jQK
	 dCDqRwdxYm3gEdRdySA/u3rjMXfXOFDjG76APBYPwqOt8U8rpQwTdjN6yyO6JA0LD1Xm1
	 BHL2+VeslmJcSOke14habXSnapTr7XEMggLz0jubTX8K5i1+36EEtUv5LBjYCWtcV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeN6YUrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932826075AE7;
	Mon, 21 Dec 2026 17:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeN6YUrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5400A1F000D9;
	Mon, 21 Dec 2026 17:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875376;
	bh=dK5ymMB6CbuZOAX3u9fQpLXP2OPy970MdbgGm4CJYG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NeN6YUrIbAwdtEzBE/niDF0Ja3cUZ8v1ig/AQTjz0ET1Cpn2ht78mkN6ilkp2DrmM
	 YuJf+Ch9VG+cL/3/G8pI5pKmEDO1X7v2ctudBfoGPuG3qEA75kNSLRNySnQ/ndnkx0
	 qnK8Vpyw7V2DNRmFxItN+kO3lQDReyXr+0rfgjgmwWY4IUw+Tya4hcM4XHuT+nvAIa
	 TCTDEYE/FI/krhlvN3+s86/wT9XetQliNKFhpR1+pNBzLSXKrDH5HLqWlLj4295QMI
	 gGCmW3zdgeThN7BkJq8vb4SNrmazonwug8E3Pl8F1+ZTRDolpGVDHoW9By14DJZKEl
	 c/XG+1c29Iuew==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Daniel Vacek <neelx@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: tree-log: use kvmalloc() for overwrite_item()
Date: Mon, 21 Dec 2026 12:08:22 -0500
Message-ID: <20261221171316.1184659-1187-sashal@kernel.org>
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

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit 0d8c05fe050ab243489c0b5998e31d7d30003791 ]

The @src_copy buffer utilized inside overwrite_item() can be as large as
the nodesize.

For an existing btrfs with 64KiB nodesize, it means there is a high
chance to fail the kmalloc() call if there is not enough physically
contiguous pages.

Meanwhile there is really no need for such physically contiguous pages,
as we only use that buffer to compare the content of the item.

Use kvmalloc() to replace the kmalloc() call.  For most cases that
kvmalloc() call will be easily fulfilled by regular kmalloc(), but for
really large items and large nodes, kvmalloc() will have a much higher
chance to get memory allocated.

Reviewed-by: Daniel Vacek <neelx@suse.com>
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'm done with the investigation and am writing up the verdict. A safety
check blocked me from removing my scratch directory `/tmp/kvm-ow`, which
holds only the lore thread I downloaded. You can delete it yourself.

## Analysis: btrfs: tree-log: use kvmalloc() for overwrite_item()
(upstream 0d8c05fe050ab)

**Local tree:** v7.3.6 (`git describe HEAD`, Makefile 7.3.6).

### Phase 1: Commit message
- **1.1** Subsystem `btrfs: tree-log:`. Verb "use". It replaces a high-
  order `kmalloc()` with `kvmalloc()` so the allocation is less likely
  to fail.
- **1.2** Tags: Reviewed-by Daniel Vacek, Johannes Thumshirn and David
  Sterba (maintainer); SoB Qu Wenruo and David Sterba. There is no
  Reported-by, Link, Fixes or Cc: stable.
- **1.3** `src_copy` can be as large as the item, which can approach
  nodesize. With a 64K nodesize, an order-4 `kmalloc(GFP_NOFS)` can fail
  on fragmented memory. The buffer is only used for a memcmp, so it
  doesn't need contiguous pages.
- **1.4** This is a reliability fix written as an improvement. A failure
  here aborts log replay.

### Phase 2: Diff
- **2.1** One file, +2/-2, inside `overwrite_item()`:
  `kmalloc`→`kvmalloc` and `kfree`→`kvfree`.
- **2.2** Before: the allocation needs physically contiguous pages, up
  to nodesize. After: it tries kmalloc first and falls back to vmalloc
  when the size is over PAGE_SIZE.
- **2.3** Category: allocation failure that leads to an error-path
  abort.
- **2.4** Obviously correct. `read_extent_buffer()` and
  `memcmp_extent_buffer()` only access the buffer through the CPU, and
  the alloc/free pair is matched. I found no regression risk.

### Phase 3: Git history
- **3.1** Blame: the `kmalloc` line comes from e02119d5a7b439 (Chris
  Mason, 2008, the original tree-log code). Surrounding lines were
  refactored by Filipe Manana in 2025 (`wc->` conversions,
  `btrfs_abort_log_replay`). All of that is in v7.3.6.
- **3.2** No Fixes: tag.
- **3.3** Upstream it sits next to b2ba99cf6f7ba ("use kvmalloc() for
  b-tree split_item()"). That sibling has a real report: an order-4
  `GFP_NOFS` failure on 7.0.2 with 64K nodesize led to a transaction
  abort and a read-only fs. The same series also has 883a1a260cf84
  (uncompress_inline) and 0f2cb9a9e95f3 (compression workspaces). The
  cover letter says only patch 1, this one, matters when blocksize
  equals page size; the other two mainly matter for bs > ps.
- **3.4** Qu Wenruo is a long-time btrfs core developer, and the patch
  was merged by maintainer David Sterba.
- **3.5** No prerequisites. The context in v7.3.6 matches the upstream
  diff exactly.

### Phase 4: Mailing list
- **4.1** b4 dig found v1 only, "[PATCH 1/3] btrfs: use kvmalloc() for
  overwrite_item()", 2026-09-08. There were no later revisions and no
  NAKs. Sterba confirmed that vmalloc-backed allocations are not a
  problem on 64-bit systems.
- **4.2** Reviewed by Vacek and Thumshirn (for the whole series), merged
  by Sterba.
- **4.3** Nobody reported this call site. The related report is linked
  from the split_item sibling.
- **4.4** The patch stands alone; the other series patches touch
  different functions.
- **4.5** Searching lore for "overwrite_item" since 2026-09-01 found
  only the patch and its review. There was no stable discussion.

### Phase 5: Semantics
- **5.1–5.4** `overwrite_item()` is called from `replay_one_buffer()`
  for inode items and xattr items, from `replay_one_extent()` for inline
  extents, and from `add_inode_ref()`. All of these run during
  `btrfs_recover_log_trees()`, called from disk-io.c:2072, which is log
  replay at mount after a crash or power loss. The large allocation is
  reached when the item already exists with the same size. Xattrs and
  inode-ref items can approach nodesize.
- A failure calls `btrfs_abort_log_replay()` →
  `btrfs_abort_transaction()`, so log replay fails and the mount fails.
- In this tree `kvmalloc()` accepts `GFP_NOFS`:
  `__kvmalloc_node_noprof()` and `kmalloc_gfp_adjust()` in mm/slub.c
  have no `GFP_KERNEL` restriction.
- **5.5** The same pattern existed in `split_item()`, fixed separately
  upstream.

### Phase 6: Local tree
- **6.1** The buggy code is present at fs/btrfs/tree-log.c:506 and :517.
- **6.2** The patch applies cleanly; the context is identical.
- **6.3** The split_item sibling is not in pending-7.3 (presence.sh:
  ABSENT). Nothing else here addresses this.

### Phase 7: Subsystem
btrfs is an important filesystem and actively developed. Crash-recovery
(log replay) code paths are important for data availability.

### Phase 8: Impact and risk
- **Who is affected:** btrfs with large nodesize (64K on 4K-page
  systems, where the allocation is order-4, above
  `PAGE_ALLOC_COSTLY_ORDER`), or large xattr/inode-ref items.
- **Trigger:** mounting after an unclean shutdown with a populated log
  tree while memory is fragmented. This is more likely for data
  filesystems mounted after boot. The sibling report shows order-4
  `GFP_NOFS` failures do happen in the field.
- **Failure mode:** log replay aborts and the mount fails with -ENOMEM.
  That is an availability problem after a crash; the replay may succeed
  on a retry. Severity MEDIUM-HIGH.
- **Risk:** very low. It is a two-line swap to a standard allocator with
  matching free semantics.
- **Ratio:** a small benefit for an essentially zero risk.

### Phase 9: Synthesis
- **For:** it removes a realistic mount-time failure on 64K-nodesize
  filesystems; the sibling site has a real-world report of the same
  allocation failure; the patch is tiny and was reviewed by three people
  including the maintainer; it applies cleanly; and 7.3.y already took
  similar kvmalloc changes (e.g. 5376403f27146 "nft_set_pipapo: prefer
  kvmalloc").
- **Against:** no report exists for this specific call site, and it
  needs a non-default nodesize.
- **Stable rules:**
  1. Correct and tested: PASS
  2. Real bug: PASS (allocation failure aborts log replay)
  3. Important: PASS, borderline (mount failure after a crash)
  4. Small: PASS (2 lines)
  5. No new features or APIs: PASS
  6. Applies to the local tree: PASS
- **Exception categories:** none apply.

The fix carries essentially no risk and prevents a log-replay abort, and
so a mount failure, during crash recovery. It meets the stable criteria.
The split_item sibling (b2ba99cf6f7ba) has the stronger report and is
also missing from 7.3; it is worth considering as a separate candidate.

### Verification
- [Phase 1] Read the full upstream message with `git show
  0d8c05fe050ab`: no Fixes, Reported-by or stable tags; three reviewers.
- [Phase 2] Diff is +2/-2 in `overwrite_item()`; the buffer is used only
  by `read_extent_buffer()` and `memcmp_extent_buffer()`.
- [Phase 3] `git blame`: the kmalloc line is from e02119d5a7b439 (2008).
  Sibling b2ba99cf6f7ba carries the order-4 failure trace (7.0.2, 64K
  nodesize, transaction abort). Upstream series = 0d8c05fe050ab,
  883a1a260cf84, 0f2cb9a9e95f3.
- [Phase 4] b4 dig found the v1 3-patch series; I read the thread mbox:
  cover letter, LGTM/R-b from Vacek and Thumshirn, Sterba's comments. No
  NAK, no stable request.
- [Phase 4] lei search of lore for `s:overwrite_item` since 2026-09-01
  returned only the patch and one review reply.
- [Phase 5] grep: callers at tree-log.c:784, 1731, 2828 and 2903 (log
  replay); `btrfs_recover_log_trees` is called from disk-io.c:2072.
  `do_abort_log_replay` calls `btrfs_abort_transaction`.
- [Phase 5] mm/slub.c `__kvmalloc_node_noprof()` /
  `kmalloc_gfp_adjust()`: GFP_NOFS falls back to vmalloc with no
  restriction.
- [Phase 6] `git describe` = v7.3.6; tree-log.c:506/517 match the diff
  context exactly.
- [Phase 6] presence.sh: b2ba99cf6f7ba ABSENT from pending-7.3.
- UNVERIFIED: no one has reported a failure at this specific
  `overwrite_item()` call site; its failure probability is inferred from
  the sibling report and allocator behaviour.

**YES**

 fs/btrfs/tree-log.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index c0d534e2ad1dd..a95df51986b86 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -503,7 +503,7 @@ static int overwrite_item(struct walk_control *wc)
 			btrfs_release_path(wc->subvol_path);
 			return 0;
 		}
-		src_copy = kmalloc(item_size, GFP_NOFS);
+		src_copy = kvmalloc(item_size, GFP_NOFS);
 		if (!src_copy) {
 			btrfs_abort_log_replay(wc, -ENOMEM,
 			       "failed to allocate memory for log leaf item");
@@ -514,7 +514,7 @@ static int overwrite_item(struct walk_control *wc)
 		dst_ptr = btrfs_item_ptr_offset(dst_eb, dst_slot);
 		ret = memcmp_extent_buffer(dst_eb, src_copy, dst_ptr, item_size);
 
-		kfree(src_copy);
+		kvfree(src_copy);
 		/*
 		 * they have the same contents, just return, this saves
 		 * us from cowing blocks in the destination tree and doing
-- 
2.53.0

