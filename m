Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875418;
	b=arnpj1WwdJn70m0AfXvjLVfYy4ELQzz9mp1kzbDK5eqgUqjYNsQlO9wQ9tX8Y6Xd1KTJ
	 8+QA9eSWYv9J8oiQl8UJsCEArIDlncWsS8VRGRpJloZbT756YmUo00g1L/lRoHIj9WxTx
	 SrQhCYlg/C3oZCbUVaful9c7A93JmDX3sEzkvC5nh8eq4ht5UcOlRT8bv7fmsh/QXyqxB
	 MwNb9zIx9Yo1IqFeSleWTMRDECEQ9SBkEY7n9cCzZMnOOI/sJhEp09E61p60z66AW4l+L
	 n9TNYKVtXa6HIPLRIUpG2423Zyw9hXADeFvZXEWogliYMakEJce3wzpxZtAcwBSktqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=XuLGr7Hl682UKGitohQzV2PUj8bcVfdyNctGBkMhX00=;
	b=RVnMwx6mIB7V7ENUV6a8gLjfA4r6ggcw0yxnNc/cmbc7FFEeHbcplKdIE/vdt9LSXvNj
	 GGzxdTQV9DEZkq1ABf5yj6R5Z5ACURFLVu4ueLEiANmiWVFpGjBBH8jJpdvcqmRh0lb4l
	 lSp46zKfDAaQeAjNqBpXdKP0jU06xu2vyVkAn1nvTx9969/fq51eURxjOEBb3R9dL/hh3
	 2pGgSq/iSLCItHsCZJUyWA0Rl8O9HA50S7sWHO45g9F6i43SdLx5CbRITKoD18N8YiDia
	 vvS11fw2rPttCvOGbvHUiBSN7Ri7Vx7W+ObEBSjRQjzXPd8p3hAx9JGtdaZge4zZu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gv6MSaM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2381A608ECA7;
	Mon, 21 Dec 2026 17:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gv6MSaM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1441F000D9;
	Mon, 21 Dec 2026 17:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875418;
	bh=XuLGr7Hl682UKGitohQzV2PUj8bcVfdyNctGBkMhX00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gv6MSaM5oKRx9aWRm3s5c9DsDdcQFzbuz6/OyOqYTc+b5dr5aZ0J+9hT9mtyh3AZe
	 Gf09nb8tBGaKwF6h0xzY59tCodHGHb2UeZ7/8u+BvF4xr4pVewnPhX1+yjqpPPJc4N
	 Ow3sFox7cPMc/zywffF1+0nFuiuJkusBHQOyeTxk+xNjKB8bhZSBaCra5ZBQYMTkJL
	 3GgIr+ZS8XABNncutR9MVuS8O7mLYP1UoQdHgUBcyHQ7JXid7ruj4mbh1UoI13Vg41
	 4HChq/23CP1EsagzItYR3duLVrLtTU+OHhFm41Njrs2S51BiGp+DXtaGRnRXjnrUu7
	 i6qh2/a8GA4Ew==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	xavierbachmeyer182 <xavierbachmeyer182@protonmail.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Daniel Vacek <neelx@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] btrfs: use kvmalloc() for b-tree split_item()
Date: Mon, 21 Dec 2026 12:08:44 -0500
Message-ID: <20261221171316.1184659-1209-sashal@kernel.org>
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

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit b2ba99cf6f7ba3cd53fe6bb1b24a4c8cc5d74ba7 ]

[BUG]
There is a bug report that the kmalloc() call inside split_item() failed
with the following call trace, and triggered a transaction abort:

  kworker/u69:8: page allocation failure: order:4, mode:0x40c40(GFP_NOFS|__GFP_COMP), nodemask=(null)
  CPU: 3 UID: 0 PID: 1154528 Comm: kworker/u69:8 Not tainted 7.0.2 #1 PREEMPTLAZY
  Workqueue: events_unbound btrfs_async_reclaim_metadata_space
  Call Trace:
   <TASK>
   dump_stack_lvl+0x47/0x60
   warn_alloc.cold+0x67/0xec
   __alloc_pages_slowpath.constprop.0+0x9bf/0xed0
   __alloc_frozen_pages_noprof+0x1ac/0x1c0
   ___kmalloc_large_node+0x9d/0xc0
   __kmalloc_noprof+0x17b/0x1f0
   split_item+0x9e/0x2e0
   btrfs_del_csums+0x285/0x400
   __btrfs_free_extent.isra.0+0x6de/0x12b0
   __btrfs_run_delayed_refs+0x522/0x10c0
   btrfs_run_delayed_refs+0x4d/0x1d0
   flush_space+0x34d/0x4e0
   do_async_reclaim_metadata_space+0x89/0x1d0
   btrfs_async_reclaim_metadata_space+0x44/0x60
   process_one_work+0x145/0x230
   worker_thread+0x185/0x2e0
   kthread+0xca/0x100
   ret_from_fork+0x14e/0x200
   ret_from_fork_asm+0x11/0x20
   </TASK>
  BTRFS error (device dm-3 state A): Transaction aborted (error -12)
  BTRFS: error (device dm-3 state A) in btrfs_del_csums:1053: errno=-12 Out of memory
  BTRFS info (device dm-3 state EA): forced readonly
  BTRFS: error (device dm-3 state EA) in do_free_extent_accounting:3168: errno=-12 Out of memory
  BTRFS error (device dm-3 state EA): failed to run delayed ref for logical 1202913873920 num_bytes 274432 type 184 action 2 ref_mod 1: -12
  BTRFS: error (device dm-3 state EA) in btrfs_run_delayed_refs:2247: errno=-12 Out of memory

[CAUSE]
The kmalloc() call is to allocate a buffer to store the full item.
However as shown in the above call trace, the order can be high (4), and
since we're using GFP_NOFS, it's impossible to reclaim memory by writing
back dirty pages.

When there is no physically contiguous memory left, such high order
allocation can easily fail, and if such kmalloc() happens in a critical
path we can trigger a transaction abort.

[FIX]
Instead of kmalloc(), which requires physically contiguous pages, use
kvmalloc().

There is no special requirement for physically contiguous pages here, we
just want virtually contiguous memory as a buffer.

Reported-by: xavierbachmeyer182 <xavierbachmeyer182@protonmail.com>
Link: https://lore.kernel.org/linux-btrfs/250decb0-d940-4fe6-9b54-d06e1b293a1b@suse.com/
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Reviewed-by: Daniel Vacek <neelx@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Recommendation: backport this to 7.3.6.** It is a two-line change that
stops a high-order allocation failure from aborting the transaction and
forcing the btrfs filesystem read-only.

## Phase 1: Commit message

- **1.1 Subject:** `btrfs:`; action is "use kvmalloc()"; it fixes a
  kmalloc failure in `split_item()` that causes a transaction abort.
- **1.2 Tags:**
  - Reported-by: xavierbachmeyer182 (a single user report on kernel
    7.0.2).
  - Link: the linux-btrfs report thread.
  - Reviewed-by: Johannes Thumshirn, Daniel Vacek and David Sterba
    (btrfs maintainer). Signed-off by Qu Wenruo and David Sterba.
  - No Fixes:, no Cc: stable, no syzbot.
- **1.3 Body:** it includes a real trace. An order-4
  `GFP_NOFS|__GFP_COMP` allocation failed in `split_item()`, called from
  `btrfs_del_csums()`, called from `__btrfs_free_extent()`, called from
  delayed refs in the async metadata reclaim worker. The result was
  "Transaction aborted (error -12)", then "forced readonly", then more
  ENOMEM errors in `do_free_extent_accounting()` and
  `btrfs_run_delayed_refs()`. Root cause: the buffer only needs to be
  virtually contiguous, but kmalloc asks for physically contiguous pages
  under NOFS.
- **1.4 Hidden fix?** No, it is an explicit fix for a reported failure.

## Phase 2: Diff

- **2.1 Scope:** `fs/btrfs/ctree.c`, +2/-2, all in `split_item()`.
  Single-file, surgical.
- **2.2 Before/after:** `kmalloc(item_size, GFP_NOFS)` becomes
  `kvmalloc(item_size, GFP_NOFS)`, and `kfree(buf)` becomes
  `kvfree(buf)`.
- **2.3 Bug type:** allocation failure under fragmentation. Any ENOMEM
  here aborts the transaction, so the filesystem goes read-only.
- **2.4 Quality:**
  - The buffer is used only with `read_extent_buffer()` and
    `write_extent_buffer()` (memcpy-style). There is no DMA and no need
    for physically contiguous pages.
  - There is one allocation and one free, so the pairing is complete.
  - kmalloc with `GFP_NOFS` could already sleep, so there is no new
    context problem.
  - Regression risk is very low.

## Phase 3: Git history

- **3.1 Blame:** the `kmalloc(item_size, GFP_NOFS)` line comes from
  459931eca5f4b8 (Chris Mason, 2008-12, v2.6.29). The bug is present in
  every tree.
- **3.2 Fixes: tag:** none to follow.
- **3.3 Related commits:**
  - The mainline commit is b2ba99cf6f7ba and is part of v7.4-rc1.
  - Sibling, independent kvmalloc conversions exist: 0d8c05fe050ab
    (tree-log `overwrite_item`), 883a1a260cf84 (`uncompress_inline`) and
    0f2cb9a9e95f3 (zlib/zstd workspaces). None of them is a
    prerequisite.
- **3.4 Author:** Qu Wenruo is a core btrfs developer.
- **3.5 Dependencies:** none. `git apply --check` of the upstream patch
  against v7.3.6 succeeds cleanly. `split_item()` in HEAD differs from
  origin/master only in these two lines.

## Phase 4: Mailing list

- **4.1** `b4 dig` matched a single revision: v1 "[PATCH] btrfs: use
  kvmalloc() for split_item()" from 2026-09-08. The thread holds the
  patch, Daniel Vacek's R-b, Johannes Thumshirn's R-b and David Sterba's
  reply. There are no NAKs.
- Sterba's reply covers trade-offs, not objections:
  - "For order 4 we don't have other options."
  - With 16K nodesize on 4K pages, the vmalloc fallback "comes with its
    own cost and failure modes."
  - "What plays in favor for us is that the allocations are short
    lived."
  - He then added his own Reviewed-by and merged it.
- **4.2** Recipients were linux-btrfs and the maintainers, who reviewed
  it.
- **4.3** The report is one real-world user on 7.0.2 with a full trace
  (it is in the commit message).
- **4.4** Standalone single patch.
- **4.5** `lei` searches for stable-specific discussion came back empty.
  That check is limited.

## Phase 5: Semantic analysis

- **Callers:** `split_item()` is called only by `btrfs_split_item()`,
  which is called only by `btrfs_del_csums()` (`fs/btrfs/file-
  item.c:1068`). That call site aborts the transaction on any error
  other than -EAGAIN.
- **`btrfs_del_csums()` callers:**
  - `extent-tree.c:1983` and `:3170`: delayed-ref head cleanup and
    `do_free_extent_accounting()`, i.e. every data-extent free.
  - `tree-log.c:967` and `:4734`.
- **Reachability:** any unprivileged user deleting or overwriting data
  on a csum-enabled btrfs reaches this path. The failure needs memory
  fragmentation plus large csum items.
- **Callee check (this tree):** `__kvmalloc_node_noprof()` in
  `mm/slub.c:7000` first tries kmalloc with direct reclaim stripped. For
  sizes above `PAGE_SIZE` it then falls back to
  `__vmalloc_node_range_noprof()` with the caller's flags. There is no
  restriction against `GFP_NOFS`, so the fallback works here.

## Phase 6: This tree

- Tree is v7.3.6. The buggy line is at `fs/btrfs/ctree.c:3946` and the
  fix is not present.
- The patch applies cleanly.
- No other fix for this bug is in the tree.

## Phase 7: Subsystem

- btrfs is an IMPORTANT filesystem and is actively developed. The
  affected code has been unchanged since 2008.

## Phase 8: Impact and risk

- **Who is affected:** btrfs users whose csum items are large. Order 4
  means items over 32K, which in practice is 64K nodesize on 4K-page
  systems. With the common 16K nodesize this is an order-2 allocation,
  which seldom fails.
- **Trigger:** freeing data extents under memory fragmentation.
- **Failure mode:** transaction abort, then the filesystem is forced
  read-only, with the rest of the transaction lost. Severity is HIGH,
  because the system loses availability of its filesystem.
- **Benefit vs risk:** the benefit is moderate to high for affected
  users. The risk is very low: a 2-line allocator swap for a short-lived
  scratch buffer.

## Phase 9: Synthesis

**For:**
- A real user report with a trace on a recent kernel.
- The failure is severe (forced read-only).
- Trivial fix, three reviewers including the maintainer.
- Clean apply, no dependencies, and the bug has existed since v2.6.29.

**Against:**
- Mainly hits non-default 64K nodesize setups.
- Sterba noted possible extra cost from the vmalloc fallback on 16K
  nodesize, a performance concern rather than a correctness one.

**Unresolved:**
- No stable-list discussion was found, and the `lei` search was limited.

**Stable rules checklist:**
1. Obviously correct and reviewed: PASS
2. Fixes a real bug that users hit: PASS
3. Important (transaction abort and forced read-only): PASS
4. Small and contained (2 lines): PASS
5. No new features or APIs: PASS
6. Applies to this tree: PASS (clean `git apply --check`)

No exception category applies; it qualifies as a plain bug fix.

## Verification

- [Phase 1] Read the full upstream commit b2ba99cf6f7ba (`git show`).
  Tags and trace match the candidate. `git describe --contains` places
  it in the v7.4-rc1 merge window.
- [Phase 2] The diff changes exactly the alloc/free pair. I read
  `split_item()` in this tree and the buffer is used only through
  extent-buffer copy helpers.
- [Phase 3] `git blame`: the kmalloc line is from 459931eca5f4b8 (2008).
  `git diff HEAD origin/master -- fs/btrfs/ctree.c` shows that inside
  `split_item()` only these two lines differ.
- [Phase 3] `git format-patch -1 b2ba99cf6f7ba | git apply --check`
  against v7.3.6 succeeds.
- [Phase 3] `git log --grep=kvmalloc origin/master -- fs/btrfs/` found
  the sibling conversions; none is required.
- [Phase 4] `b4 dig -a` found only v1. `b4 dig -m` saved the thread, and
  I read the review replies: two R-bs plus Sterba's trade-off note, no
  NAK.
- [Phase 4] `lei` searches for stable discussion returned nothing
  (UNVERIFIED whether that is complete).
- [Phase 5] `git grep`: the only caller is `btrfs_del_csums()` (`file-
  item.c:1068`), which aborts the transaction on error.
  `btrfs_del_csums()` is called from `extent-tree.c` and `tree-log.c`.
- [Phase 5] Read `__kvmalloc_node_noprof()` in this tree's `mm/slub.c`:
  it falls back to vmalloc with the caller's gfp flags for sizes above
  `PAGE_SIZE`, and nothing rejects `GFP_NOFS`.
- [Phase 6] `git describe HEAD` gives v7.3.6. The buggy kmalloc is
  present at `ctree.c:3946`.
- UNVERIFIED: that only 64K-nodesize setups realistically reach order 4.
  This comes from page-order arithmetic and Sterba's remark, not a test.

**YES**

 fs/btrfs/ctree.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
index 8fe330d81b8ff..fef0e49dd9188 100644
--- a/fs/btrfs/ctree.c
+++ b/fs/btrfs/ctree.c
@@ -3943,7 +3943,7 @@ static noinline int split_item(struct btrfs_trans_handle *trans,
 	orig_offset = btrfs_item_offset(leaf, path->slots[0]);
 	item_size = btrfs_item_size(leaf, path->slots[0]);
 
-	buf = kmalloc(item_size, GFP_NOFS);
+	buf = kvmalloc(item_size, GFP_NOFS);
 	if (!buf)
 		return -ENOMEM;
 
@@ -3981,7 +3981,7 @@ static noinline int split_item(struct btrfs_trans_handle *trans,
 	btrfs_mark_buffer_dirty(trans, leaf);
 
 	BUG_ON(btrfs_leaf_free_space(leaf) < 0);
-	kfree(buf);
+	kvfree(buf);
 	return 0;
 }
 
-- 
2.53.0

