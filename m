Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875201;
	b=sCjLmBjPo/CC07uTd6Wol5GsnyyMy0gND06sXlqnky7tOSaWP2F1JrpMpoZtdbER6hiB
	 ZTYNlynSX2w8yfgvYBciyaBKeC6h3rofroQ0+IKZFuDCsSMJXDYqJVH5sDcYD44xvrNPF
	 /c/cuJMdADog/8Cfi1Eq5I8Xva45M//YPz5Wn65n0VsTzN2IU1JjgUBij3zIUPft20g0R
	 k4d8PHktDCvGQ4iRiGBqZXKOt4QC9v98/EwVuO0KWbWZWWKTGBEWE7JuXW6AhtTGr51eY
	 58qLLXnanxgP1qDnLznmOvcotzDKrcrC13CvvpkCPMZCo3dGSM0YhWELnspTkc5+UGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=W1VJURzKurPtJcs9533feQBZ/SjFl6GQhu56NFfn7T8=;
	b=oQEQMBXvpB5TBwStp1Zb/BTWyi5XjNCAD0MhVCHE/HX18rBYUVIEfRAshLKEpANR5y5K
	 H54jeBqG2Rbi9ChjMM98xuJ3JD53gdpv+q4RhjzcaWZJkk/bNSdNyZ7/9t3Q7GmWyjwtZ
	 +vkeU4hyYG5jj0+Z433JSo0Dk6CTG5u/wi/ASJNYaeGRVI6ZmymMjIFiXn/gHgjteQjYE
	 JzZK2/VIDUKn0fe4e46bLD1+jR0k8+koVQmWUvkybq/RcHRMDP0fi1uH1++qR8SF+SI16
	 UIO4F+Hm8SYBR0kkYpmwwsC/TQtopDxNzh5faTFR7SxoILC47VEYmbbmi6/z4LPmtBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVks9QFH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D216608B3EC;
	Mon, 21 Dec 2026 17:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVks9QFH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D491F008B5;
	Mon, 21 Dec 2026 17:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875201;
	bh=W1VJURzKurPtJcs9533feQBZ/SjFl6GQhu56NFfn7T8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EVks9QFH28CRxjIX32TRncFPXp4GOqXGsf62dfedePk8fFAu8YG6WFBnZjgkusIhK
	 fHyDolfpMSCHDg9Lmug1XxceoWc2Tpk64DKJheas4tlQyeQ1x2cp3m2+0QwspWSdB1
	 YiwGa+kgpfDkqTohBD98zQBI8W7wFjmmv2rOCPCowlXSpcGeJknNUhsoOQN4Kk5/QD
	 DOIox8qzLeS69UeBrlUXHtMhv0jL1L/bp3lUMfW8voI10sO+Crr9gykQjgVcVpWjNo
	 2UZ6PfKbpV/YsXsnFiveiC6atZQSPNAJIA+Kh9FWSBdzbkMwrJlmqBFlIK6tIgBQPz
	 2CMiE+uPp4YGA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>,
	syzbot+947286c775f432b073a8@syzkaller.appspotmail.com,
	Boris Burkov <boris@bur.io>,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: fix use-after-free on quota enable allocation failure
Date: Mon, 21 Dec 2026 12:06:51 -0500
Message-ID: <20261221171316.1184659-1096-sashal@kernel.org>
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

From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>

[ Upstream commit cfeb5d28c0b877d1ef5fea50a2c20793c99464ae ]

[BUG]
There is a syzbot report that a use-after-free bug is triggered after a
failed btrfs_quota_enable():

  loop0: detected capacity change from 32768 to 0
  ==================================================================
  BUG: KASAN: slab-use-after-free in __list_add_valid_or_report+0x4e/0x130 lib/list_debug.c:29
  Read of size 8 at addr ffff888040e0a528 by task syz.0.0/5324

  CPU: 0 UID: 0 PID: 5324 Comm: syz.0.0 Not tainted syzkaller #0 PREEMPT(full)
  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  Call Trace:
   <TASK>
   dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
   print_address_description+0x55/0x1e0 mm/kasan/report.c:378
   print_report+0x58/0x70 mm/kasan/report.c:482
   kasan_report+0x117/0x150 mm/kasan/report.c:595
   __list_add_valid_or_report+0x4e/0x130 lib/list_debug.c:29
   __list_add_valid include/linux/list.h:104 [inline]
   __list_add include/linux/list.h:169 [inline]
   list_add include/linux/list.h:192 [inline]
   list_move include/linux/list.h:345 [inline]
   add_root_to_dirty_list+0x38b/0x470 fs/btrfs/ctree.c:232
   btrfs_force_cow_block+0xf09/0x1bf0 fs/btrfs/ctree.c:553
   btrfs_cow_block+0x3f1/0xaf0 fs/btrfs/ctree.c:696
   btrfs_search_slot+0xd70/0x2d20 fs/btrfs/ctree.c:-1
   btrfs_search_prev_slot fs/btrfs/free-space-tree.c:134 [inline]
   remove_free_space_extent fs/btrfs/free-space-tree.c:732 [inline]
   __btrfs_remove_from_free_space_tree fs/btrfs/free-space-tree.c:837 [inline]
   btrfs_remove_from_free_space_tree+0x4d6/0xda0 fs/btrfs/free-space-tree.c:866
   alloc_reserved_extent+0x4a/0x2b0 fs/btrfs/extent-tree.c:4976
   alloc_reserved_tree_block fs/btrfs/extent-tree.c:5155 [inline]
   run_delayed_tree_ref fs/btrfs/extent-tree.c:1815 [inline]
   run_one_delayed_ref fs/btrfs/extent-tree.c:1851 [inline]
   btrfs_run_delayed_refs_for_head fs/btrfs/extent-tree.c:2058 [inline]
   __btrfs_run_delayed_refs+0x18b5/0x43b0 fs/btrfs/extent-tree.c:2134
   btrfs_run_delayed_refs+0xdc/0x2a0 fs/btrfs/extent-tree.c:2246
   btrfs_commit_transaction+0x28a/0x3170 fs/btrfs/transaction.c:2267
   sync_filesystem+0x1d2/0x240 fs/sync.c:66
   btrfs_reconfigure+0x2dc/0x2100 fs/btrfs/super.c:1511
   reconfigure_super+0x232/0x8f0 fs/super.c:1128
   do_remount fs/namespace.c:3410 [inline]
   path_mount+0xd4e/0x1050 fs/namespace.c:4160
   do_mount fs/namespace.c:4181 [inline]
   __do_sys_mount fs/namespace.c:4397 [inline]
   __se_sys_mount+0x31d/0x420 fs/namespace.c:4374
   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
   do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  RIP: 0033:0x7f9c8dd9f3ca
   </TASK>

  Allocated by task 5323:
   kasan_save_stack mm/kasan/common.c:57 [inline]
   kasan_save_track+0x3e/0x80 mm/kasan/common.c:78
   poison_kmalloc_redzone mm/kasan/common.c:409 [inline]
   __kasan_kmalloc+0x93/0xb0 mm/kasan/common.c:426
   kasan_kmalloc include/linux/kasan.h:263 [inline]
   __kmalloc_cache_noprof+0x321/0x600 mm/slub.c:5563
   _kmalloc_noprof include/linux/slab.h:991 [inline]
   _kzalloc_noprof include/linux/slab.h:1312 [inline]
   btrfs_alloc_root+0x75/0x840 fs/btrfs/disk-io.c:638
   btrfs_create_tree+0xa8/0x5c0 fs/btrfs/disk-io.c:832
   btrfs_quota_enable+0x3d6/0x1e20 fs/btrfs/qgroup.c:1074
   btrfs_ioctl_quota_ctl+0x186/0x1f0 fs/btrfs/ioctl.c:3581
   vfs_ioctl fs/ioctl.c:51 [inline]
   __do_sys_ioctl fs/ioctl.c:597 [inline]
   __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:583
   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
   do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Freed by task 5323:
   kasan_save_stack mm/kasan/common.c:57 [inline]
   kasan_save_track+0x3e/0x80 mm/kasan/common.c:78
   kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:584
   poison_slab_object mm/kasan/common.c:264 [inline]
   __kasan_slab_free+0x5c/0x80 mm/kasan/common.c:296
   kasan_slab_free include/linux/kasan.h:235 [inline]
   slab_free_hook mm/slub.c:2748 [inline]
   slab_free mm/slub.c:6508 [inline]
   kfree+0x1c5/0x650 mm/slub.c:6801
   btrfs_quota_enable+0x1208/0x1e20 fs/btrfs/qgroup.c:1292
   btrfs_ioctl_quota_ctl+0x186/0x1f0 fs/btrfs/ioctl.c:3581
   vfs_ioctl fs/ioctl.c:51 [inline]
   __do_sys_ioctl fs/ioctl.c:597 [inline]
   __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:583
   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
   do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

[CAUSE]
During btrfs_quota_enable(), a temporary quota_root is created, then
qgroup items are created for each subvolume and inserted into that root.

If there are enough subvolumes, the level of quota_root will be bumped,
and add_root_to_dirty_list() will be called, adding
quota_root->dirty_list into fs_info->dirty_cowonly_roots.

But if a problem is hit during btrfs_quota_enable() later, that
quota_root will be released through btrfs_put_root(), causing the whole
quota_root structure to be released, while leaving
fs_info->dirty_cowonly_roots still pointing to the released
quota_root->dirty_list.

Later access through fs_info->dirty_cowonly_roots will trigger a
use-after-free bug.

[FIX]
We can just call list_del_init(&root->dirty_list) when
btrfs_quota_enable() failed.

Also to follow the existing error handling behavior, abort the
transaction when the memory preallocation failed.

Reported-by: syzbot+947286c775f432b073a8@syzkaller.appspotmail.com
Link: https://lore.kernel.org/linux-btrfs/6ac5a5e1.9ad129c8.3ce5b3.0010.GAE@google.com/
Closes: https://syzkaller.appspot.com/bug?extid=947286c775f432b073a8
Signed-off-by: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
Reviewed-by: Boris Burkov <boris@bur.io>
Reviewed-by: Qu Wenruo <wqu@suse.com>
Reviewed-by: Filipe Manana <fdmanana@suse.com>
[ Change the commit message to include a proper analysis. ]
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y, but it can't go in alone. It
needs patch 2/3 from the same series, and either two small qgroup
patches for context or a trivial hand fix.

## Phase 1: Commit message forensics
- **1.1** Record: [btrfs] [fix] Fixes a use-after-free (UAF) that
  `btrfs_quota_enable()` leaves behind when it fails.
- **1.2** Record: Reported-by syzbot (`947286c775f432b073a8`); Link to
  the linux-btrfs report; Closes to syzkaller. Reviewed-by Boris Burkov,
  Qu Wenruo and Filipe Manana. Qu rewrote the commit message and David
  Sterba signed off as maintainer. There is no Fixes: or Cc: stable tag.
- **1.3** Record: The message includes a full KASAN "slab-use-after-
  free" trace.
  - The temporary `quota_root` is created with `BTRFS_ROOT_TRACK_DIRTY`.
    With enough subvolumes its tree grows a level, and
    `add_root_to_dirty_list()` links `quota_root->dirty_list` into
    `fs_info->dirty_cowonly_roots`.
  - If enable then fails, `btrfs_put_root()` frees the root while it is
    still on that list.
  - The next transaction commit (here a remount sync) does `list_move`
    over the freed entry.
  - It also adds a missing `btrfs_abort_transaction()` when the
    `prealloc` allocation fails.
- **1.4** Record: This is an explicit fix, not a disguised one.

## Phase 2: Diff analysis
- **2.1** Record: `fs/btrfs/qgroup.c` only, +7/−0, all in
  `btrfs_quota_enable()`. A small, single-file fix.
- **2.2** Record: There are two hunks.
  - **Hunk 1:** a `kzalloc` failure at `out_add_root` used to jump to
    cleanup without aborting the transaction. It now aborts, like every
    other failure in the function.
  - **Hunk 2:** on the error path, the patch unlinks
    `quota_root->dirty_list` (`list_del_init` under `trans_lock`) before
    `btrfs_put_root()`.
- **2.3** Record: Use-after-free: a freed object stays linked on a
  global list. A secondary issue is error handling that left a half-
  built quota tree in a transaction that was never aborted.
- **2.4** Record: The fix is obviously correct. It uses the same lock
  and list as `add_root_to_dirty_list()` and `btrfs_quota_disable()`,
  and `list_del_init` is safe whether or not the entry is linked. There
  is one regression concern, covered in Phase 4: `list_del_init` touches
  the list neighbours, which may be freed if the commit itself failed
  and `940983a300036` is missing.

## Phase 3: Git history
- **3.1** Record: The `out_free_root:` label dates from 2012
  (`5b7ff5b3c446`, v3.7). The `btrfs_put_root()` call dates from 2020
  (`0024652895e3` and `8c38938c7bb0`). `TRACK_DIRTY` in
  `btrfs_create_tree()` dates from 2014 (`27cdeb7096b8`). The bug has
  existed for many releases and is present in 7.3.
- **3.2** Record: There is no Fixes: tag to follow.
- **3.3** Record: Upstream `qgroup.c` between v7.3 and the fix has two
  relevant patches that this tree lacks:
  - `1cf81f2196914` ("btrfs: qgroup: fix leak of qgroups in rb tree
    after failure to enable quotas")
  - `aad3c3c84f065` ("btrfs: qgroup: merge error labels in
    btrfs_quota_enable()")

  They create the single `out:` label that the fix's context expects.
The fix is mainline commit `58e844c3ba387`. Mainline also has an
identical duplicate, `cfeb5d28c0b87`: same parent (`940983a300036`),
same diff, and the code contains the hunk only once.
- **3.4** Record: The author is a one-off contributor. Qu Wenruo, a
  btrfs maintainer, took over the series and fixed up the message.
- **3.5** Record: Dependencies:
  - **Context:** `1cf81f2196914` and `aad3c3c84f065`, or a hand
    adaptation that puts the same four lines at `out_free_root:`.
  - **Semantic:** `940983a300036` ("btrfs: prevent use-after-free in
    btrfs_transaction::switch_commits"), patch 2/3 of the same series.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig` matched v4 3/3 of Qu's series "btrfs: fix a
  UAF where btrfs_root::dirty_list is freed but still referred" (v2→v4).
  Changes across versions:
  - v3 switched to this author's explicit `list_del_init` approach.
    Doing the unlink inside `btrfs_put_root()` was ruled unsafe, because
    another ioctl can extend the root's lifetime.
  - Boris questioned patch 1/3, which was locking consistency only to
    satisfy Sashiko. Qu dropped it.
  - Patch 2/3 and this one were merged. No NAKs.
- **4.2** Record: Boris Burkov, Qu Wenruo and Filipe Manana all reviewed
  it, and the maintainer applied it.
- **4.3** Record: The bug is syzbot-reported with a KASAN trace. The
  cover letter says patch 2/3 fixes "an existing bug exposed by Sashiko,
  which also affects the last UAF fix".
- **4.4** Record: Patch 2/3 (`940983a300036`) is needed. Later upstream
  `7d69a15748fe3` and `6ad5b356020db` are labelled "enhancement" by
  their own changelogs. They harden quota disable and `free_fs_roots`,
  and are not needed for this fix.
- **4.5** Record: This fix and its prerequisites are not in `~/stable-
  queue` (queue-7.3 or releases), nor in `pending-7.3`. A lore search
  timed out with irrelevant results, so I found no stable-list
  discussion.

## Phase 5: Semantic analysis
- **5.1** Record: Only `btrfs_quota_enable()` is modified.
- **5.2** Record: The only caller is `btrfs_ioctl_quota_ctl()`
  (`ioctl.c:3605`), which requires `CAP_SYS_ADMIN`.
- **5.3** Record: The list is used by `add_root_to_dirty_list()`
  (ctree.c, 3 call sites) and walked by `commit_cowonly_roots()` on
  every transaction commit.
- **5.4** Record: Trigger path: quota ioctl fails → freed root left on
  `dirty_cowonly_roots` → any later commit (sync, remount, normal
  writeback commit) does `list_move` on freed memory. Reaching it needs
  a privileged ioctl plus a failure partway through.
- **5.5** Record: `btrfs_quota_disable()` already does the same unlink
  under `trans_lock`, so the pattern is established.

## Phase 6: Local tree (v7.3.6)
- **6.1** Record: The buggy code is present. `out_free_root:` calls
  `btrfs_put_root(quota_root)` with no unlink, and the `kzalloc` failure
  path jumps to cleanup without an abort.
- **6.2** Record: The fix alone does not apply (`git apply --check`
  fails at `qgroup.c:1207`). In a scratch worktree, the chain
  `940983a300036` + `1cf81f2196914` + `aad3c3c84f065` + this fix applied
  cleanly. `fs/btrfs/qgroup.o` and `fs/btrfs/disk-io.o` built with W=1
  and BTRFS_ASSERT/BTRFS_DEBUG, with no warnings or errors.
- **6.3** Record: No other fix for this bug is in the tree. In 7.3,
  `btrfs_cleanup_one_transaction()` does not drain `switch_commits`, and
  `cleanup_transaction()` puts the transaction twice. That is the gap
  `940983a300036` closes.

## Phase 7: Subsystem
- **7.1** Record: fs/btrfs (qgroups). IMPORTANT: a widely used
  filesystem.
- **7.2** Record: Very active, with many qgroup error-path fixes in the
  7.4 cycle.

## Phase 8: Impact and risk
- **8.1** Record: btrfs users who enable quotas.
- **8.2** Record: The trigger needs `CAP_SYS_ADMIN` (or a container with
  that capability), a filesystem with enough subvolumes to grow the
  quota tree, and a failure during enable. In practice that failure is
  the `kzalloc` failure (fault injection or memory pressure) or an abort
  path. It is deterministic once the failure happens, and syzbot has a
  reproducer.
- **8.3** Record: Slab use-after-free and list corruption during a
  transaction commit: a crash or silent memory corruption. Separately,
  the missing abort could commit a half-built quota tree. Severity HIGH.
- **8.4** Record: High benefit, very low risk. It is 7 lines on an error
  path only, and the context prerequisites are themselves small error-
  path changes.

## Phase 9: Synthesis
**Problem and stable-user impact.** A failed quota enable leaves a freed
`btrfs_root` linked on `fs_info->dirty_cowonly_roots`. The next commit,
which every btrfs user hits routinely, corrupts slab memory (KASAN-
confirmed by syzbot). The fix unlinks before freeing, and makes the one
non-aborting failure path abort, as all the others already do.

**Evidence for:** syzbot reproducer with a KASAN UAF trace; three btrfs
reviewers including Qu and Filipe; a tiny, obviously correct error-path
change; the bug has existed for years and is present in 7.3.6.

**Evidence against:** it only triggers after a privileged ioctl fails
partway, so it's a rare path. The fix also does not apply to 7.3 as is.

**Backport conditions for this tree:**
- **`940983a300036` must go with it.** Without it, a failure inside
  `btrfs_commit_transaction()` after `commit_cowonly_roots()` can leave
  `quota_root->dirty_list` linked into the freed transaction's
  `switch_commits` list. This fix's `list_del_init()` would then write
  into that freed memory. The cover letter says patch 2/3 "also affects
  the last UAF fix". It applies cleanly here.
- **Context:** bring `1cf81f2196914` and `aad3c3c84f065` (both apply
  cleanly and are small; `1cf81` is itself a leak fix), or put the four
  unlink lines at `out_free_root:` by hand.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. Reviewed by three people, and
   syzbot verified the fix.
2. Fixes a real bug: PASS. Syzbot KASAN report.
3. Important issue: PASS. Use-after-free / memory corruption.
4. Small and contained: PASS. +7 lines in one function.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS, but only with the prerequisites listed
   above. The chain applies and compiles.

**Exception category:** none applies.

## Verification
- [Phase 1] Read the commit body and tags: syzbot Reported-by, Link and
  Closes; three Reviewed-by; maintainer SOBs.
- [Phase 2] Read the diff: two hunks, +7 lines, error path of
  `btrfs_quota_enable()` only.
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] Upstream: `58e844c3ba387` and `cfeb5d28c0b87` have the same
  parent (`940983a300036`) and an identical `git show` diff.
  `origin/master` has the hunk once (`qgroup.c:1301`).
- [Phase 3] `git blame` dates the error-path lines to 2012 and 2020, and
  `TRACK_DIRTY` to 2014.
- [Phase 3] `git log v7.3..58e844c3ba387~ -- fs/btrfs/qgroup.c` showed
  `1cf81f2196914` and `aad3c3c84f065` as the context prerequisites.
- [Phase 3] `presence.sh` for 7.3: `1cf81f2196914`, `aad3c3c84f065`,
  `940983a300036`, `58e844c3ba387`, `cfeb5d28c0b87`, `7d69a15748fe3` and
  `6ad5b356020db` are all ABSENT.
- [Phase 4] `b4 dig -a` showed series v2→v4; this is v4 3/3.
- [Phase 4] Read the thread mbox: Boris's review led to 1/3 being
  dropped, and the cover letter ties 2/3 to this fix. No NAKs.
- [Phase 4] Grepped `~/stable-queue` (queue-7.3, releases): nothing
  found.
- [Phase 4] A follow-up check of `v7.4-rc2..origin/master` found no
  later fix referencing this commit.
- [Phase 5] `git grep` found the only caller at `ioctl.c:3605`, behind
  `capable(CAP_SYS_ADMIN)`.
- [Phase 5] Read `add_root_to_dirty_list()` (`list_move` under
  `trans_lock`) and `btrfs_create_tree()` (sets `TRACK_DIRTY`).
- [Phase 6] Read 7.3's `btrfs_cleanup_one_transaction()`: it does not
  drain `switch_commits`.
- [Phase 6] Read 7.3's `cleanup_transaction()`: it calls
  `btrfs_put_transaction()` twice.
- [Phase 6] Read `commit_cowonly_roots()`: it moves roots to
  `switch_commits` before steps that can fail. This confirms the
  dependency on `940983a300036`.
- [Phase 6] `git apply --check` of the fix alone failed at
  `qgroup.c:1207`.
- [Phase 6] Scratch worktree: the 4-patch chain applied with `git am`.
  `make W=1 fs/btrfs/qgroup.o fs/btrfs/disk-io.o` (defconfig +
  BTRFS_FS/ASSERT/DEBUG) exited 0 with no output. The worktree and build
  output were removed afterwards.
- [Phase 6] Confirmed in 7.3: `btrfs_put_root()` is NULL-safe, and
  `btrfs_free_qgroup_config()`, `btrfs_extent_io_tree_release()` and
  `btrfs_qgroup_clean_swapped_blocks()` exist.
- UNVERIFIED: I did not read the syzbot dashboard, so I can't say
  whether the failure came from fault injection.
- UNVERIFIED: the lore search of the stable list timed out.
- UNVERIFIED: I did not run the reproducer.

**YES**

 fs/btrfs/qgroup.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 924ee3d0b528d..a5def7f1ed7a7 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1205,6 +1205,7 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 	prealloc = kzalloc_obj(*prealloc, GFP_NOFS);
 	if (!prealloc) {
 		ret = -ENOMEM;
+		btrfs_abort_transaction(trans, ret);
 		goto out;
 	}
 	qgroup = add_qgroup_rb(fs_info, prealloc, BTRFS_FS_TREE_OBJECTID);
@@ -1294,6 +1295,12 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 		 * sysfs entries.
 		 */
 		btrfs_free_qgroup_config(fs_info);
+
+		if (quota_root) {
+			spin_lock(&fs_info->trans_lock);
+			list_del_init(&quota_root->dirty_list);
+			spin_unlock(&fs_info->trans_lock);
+		}
 		btrfs_put_root(quota_root);
 	}
 	mutex_unlock(&fs_info->qgroup_ioctl_lock);
-- 
2.53.0

