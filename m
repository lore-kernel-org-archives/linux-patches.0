Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873789;
	b=kxCELrlgZkG4w1PFYIrqF256hVEdCfVngG0eracVb6atPG5icDtPB91FhaXHheIApM3V
	 qdnkicG6zFRPZk1rCfBW2f1BT/B20OGoOLPbmt1upzZMNa5vsLw8DJ8PUTumxpWh6J1i+
	 jqnhF2Lhd/9J+u1YQ/IPf3Jv94FbGXVuIe/VmCVmPYdYZZs09GMMM7k/uMs9hOKhqpTqQ
	 T5QfD64p4eUCDU8Qta0Rm7NETmN0bcXKoahff8zH3QWheCFWw0ORvWoVV6HXh4MGSXocG
	 Tbr4t5rCUKpU+xUFR6rH49hv6iorQNAza2ZS0AMlOSvgCimmEbWK+8rrvWIdVX5ufaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yTkGS4hFrfmVRpTw5LOR1hoJpg9WOKIv+bYvzK+FsIE=;
	b=sII8QWlTAPE1cWYZbnuPuoExfI2z67lwtVWCf94Lm+5q5f8jHbUB0bLT4CoNDAIAJlkZ
	 uJ/1oluz3Muvtz/7KcdPo1eUrRAAHLe1Uq3ogDdq+LA1M13GiacofmbGSnOdAKtX/TCYm
	 9poB9LsH7v87GiktopClAMRfA1hVQTPCibq3bJtvkWPp9+dxzVgdjZSCm3rRGTfBEabE+
	 khwK8B25U6Sb00uChr3MqcbFAPqSrmw6Z+1eogGVhPRorBNK9QvYUJEd224TrPh2kJ7YN
	 kLt9z+nXUMledMiq7oenICzKn16YbFkSVO8ri4FJEjqFacybn2eMBlUMCsgoY/3aT+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZswoFxVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8013960B7165;
	Mon, 21 Dec 2026 17:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZswoFxVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6116E1F00AE9;
	Mon, 21 Dec 2026 17:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873789;
	bh=yTkGS4hFrfmVRpTw5LOR1hoJpg9WOKIv+bYvzK+FsIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZswoFxVrZofNO4GG4Bs/nBZ04rZVkPeK6I/0ZUj3rexSQEXG6sqagVaJbpsUagfgA
	 hu3VwxhHwCKsU/+3bb5chQKKinjbOghP7182QS3u/B7FRSfFTqDm+6NngFOio9zkmA
	 YIg/sRbKWbWsu/c5jJSMWpH5MkaGWTQV7kDXt2WetYGExnm3iSemRudRDCDhU0xnVZ
	 c9ay+0TwVQbn3mu5DsDMTJcXQ8qQk2YrTxmsxZpJKqN6Z+vobcmucZmBb2KtH1GC/s
	 xTFp7wnN6bHB8VOxcsHHpGdsBlvcNzN2Azj9kygzeXT84/IdmmMyBHkyEB1ABClR8h
	 UZ5p+7s6kyFXQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yuan Chen <chenyuan@kylinos.cn>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] bpf: Fix range_tree_clear inconsistency on kmalloc_nolock failure in arena
Date: Mon, 21 Dec 2026 11:53:58 -0500
Message-ID: <20261221171316.1184659-323-sashal@kernel.org>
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

From: Yuan Chen <chenyuan@kylinos.cn>

[ Upstream commit 3941710a504a70502f3848145cee200807aae876 ]

range_tree_clear() pre-allocates the right-half node before modifying
the tree, so an allocation failure returns -ENOMEM without altering the
range tree.

Signed-off-by: Yuan Chen <chenyuan@kylinos.cn>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20260923085817.365930-2-chenyuan_fl@163.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3941710a504a7` to the checked-out v7.3.6 tree.** A failed
BPF arena allocation can make the requested range **and every free slot
to its right in the same interval** disappear from the allocator’s
records. Later allocations can fail and later page faults can deliver
`SIGBUS`, even after memory becomes available. The patch applies
unchanged. An isolated test of the patched function verified that both
tree indexes retain the full interval on failure and produce the correct
split on a successful retry.

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 Record: Subject | Subsystem `bpf`, action `Fix`. The stated intent
is to preserve the arena range tree when `kmalloc_nolock()` fails during
a split. |
| 1.2 Record: Tags | `Signed-off-by: Yuan Chen <chenyuan@kylinos.cn>`
and `Signed-off-by: Alexei Starovoitov <ast@kernel.org>`. The only other
trailer is `Link:
https://patch.msgid.link/20260923085817.365930-2-chenyuan_fl@163.com`.
There are no reporter, tester, reviewer, acknowledgement, `Fixes`, or
stable-copy trailers. |
| 1.3 Record: Body | The author explains that allocating the right-half
node first lets `range_tree_clear()` return `-ENOMEM` with the tree
intact. The message gives no affected version, user report, stack trace,
or reproduction. The local callers establish the user-visible
consequences. |
| 1.4 Record: Hidden fix | This is an explicit error-path fix. Its less
obvious consequence is that a failed request can consume arena address
space outside the requested range. |

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 Record: Inventory | One file, `kernel/bpf/range_tree.c`,
**+11/−5**. One hunk changes one function, `range_tree_clear()`. |
| 2.2 Record: Before and after | When a free interval strictly contains
the requested range, the local code removes the node, shortens it to the
left half, reinserts it, and then tries to allocate the right-half node.
On `-ENOMEM`, only the left half remains. The patch allocates and checks
the new node first. Success produces the same two intervals, with the
same endpoints. |
| 2.3 Record: Mechanism | Both the interval index and the size index
record the shortened node. They agree with each other, but both
understate the available space. Because the free intervals are disjoint,
a node strictly containing the request is its only overlap. Returning
before changing that node therefore preserves the entire tree, even
though the function uses a loop. |
| 2.4 Record: Quality and risk | The allocator, flags, NUMA argument,
locking, return code, and number of allocations on success stay the
same. Once allocation succeeds, the remaining split operations have no
failure return. Regression risk is low. [Local split and index
operations](/home/sasha/linux-cve/kernel/bpf/range_tree.c:114) |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 Record: Origin | Blame and the original source identify
`b795379757eb0`, which introduced the BPF range tree. Its original
allocator was `bpf_mem_alloc()`, and it already ran after the node was
shortened. Ancestry checks place the introduction in the v6.13
development cycle and confirm it is in local `HEAD`. |
| 3.2 Record: `Fixes` target | The commit has no `Fixes:` trailer. I
checked the introducing commit directly. The review bot later suggested
`f8c67d8550ee6`, but that commit changed the allocator after the faulty
ordering already existed. |
| 3.3 Record: Related history | The local file history contains
migration-handling changes, `f8c67d8550ee6` switching to
`kmalloc_nolock()`, and `e66fe1bc6d25d` restoring memcg accounting. All
retain the faulty ordering. The candidate was patch 1 of 2. |
| 3.4 Record: Author | Yuan Chen has other BPF fixes in local history,
including queue/stack index overflow and recycled hash-table elements.
`MAINTAINERS` lists signatory Alexei Starovoitov as a BPF maintainer.
[BPF maintainer entry](/home/sasha/linux-cve/MAINTAINERS:4950) |
| 3.5 Record: Dependencies | The allocator and both tree helpers already
exist locally. The companion commit `b51b058999e0c` has this candidate
as its parent and fixes a separate allocation failure in
`range_tree_set()`. The clear-side fix works independently. |

### Phase 4 — Mailing list and testing evidence

| Step | Record |
|---|---|
| 4.1 Record: Submission and revisions | `b4 dig` matched the patch by
exact patch ID. It found v1 through v7, with v7 matching the commit.
Alexei asked the author to drop an earlier third patch about free-path
handling and resubmit the two tree fixes. The v7 bot response to patch 1
suggested a `Fixes:` tag. I found no outstanding objection to the split
change in the retrieved thread. [Original patch](https://patch.msgid.lin
k/20260923085817.365930-2-chenyuan_fl@163.com) · [Maintainer reply](http
s://lore.kernel.org/bpf/DLMBR82RJV2B.3401V0ZRMT392@gmail.com/) |
| 4.2 Record: Recipients | `b4 dig -w` confirmed delivery to the BPF and
Linux kernel lists and to BPF maintainers Alexei Starovoitov, Daniel
Borkmann, Andrii Nakryiko, Eduard Zingerman, and Kumar Kartikeya
Dwivedi. Alexei signed the commit. |
| 4.3 Record: Reports and CI | The linked message is the submission. I
found no independent incident report or affected-user count. Series CI
built the kernel and selftests on x86-64, arm64, and s390x. `test_progs`
passed on x86-64 and arm64. The s390x run reported one failure,
`cgrp_local_storage/yes_rcu_lock`. The separate automated review
workflow also reported failure and posted trailer feedback on this
patch. [Series CI](https://github.com/kernel-
patches/bpf/actions/runs/35841442704) · [s390x
annotations](https://api.github.com/repos/kernel-patches/bpf/check-
runs/107120454463/annotations) · [Automated
review](https://github.com/kernel-patches/bpf/actions/runs/35841441642)
|
| 4.4 Record: Series | The v7 cover letter distinguishes patch 1, which
preserves a containing interval on a failed clear, from patch 2, which
preserves overlapping intervals on a failed set. Applying patch 1 alone
fixes the direct arena callers below. [Series cover letter](https://lore
.kernel.org/bpf/20260923085817.365930-1-chenyuan_fl@163.com/) |
| 4.5 Record: Stable discussion | A stable-list search for both function
names returned two v7.3.6 release messages containing related code.
Neither discussed this candidate by subject. I found no candidate-
specific stable nomination or objection in the records retrieved. |

### Phase 5 — Code semantics and reachability

| Step | Record |
|---|---|
| 5.1 Record: Modified function | `range_tree_clear()` is the only
function changed. |
| 5.2 Record: Callers | The checkout has six call sites across five
functions. `arena_vm_fault()` clears one slot. `arena_adjust_tree()` has
explicit-address and best-fit allocation calls. `arena_free_range()`
clears a span during synchronous or deferred free.
`arena_reserve_pages()` clears an explicit reservation.
`range_tree_set()` calls clear after an early containment check, which
excludes this particular split. [Arena callers](/home/sasha/linux-
cve/kernel/bpf/arena.c:736) · [Set-side containment
check](/home/sasha/linux-cve/kernel/bpf/range_tree.c:200) |
| 5.3 Record: Callees | `range_it_iter_first()` finds the overlap.
`range_it_remove()` and `range_it_insert()` update both indexes.
`kmalloc_nolock()` supplies the split node and documents `NULL` as
allocation failure. `kfree_nolock()` is used in the separate whole-node
removal branch. [Allocator contract](/home/sasha/linux-
cve/include/linux/slab.h:1062) |
| 5.4 Record: Reachability | An arena mapping installs
`arena_vm_fault()` as its fault handler. A later fault on an unbacked
slot lost from the free tree returns `VM_FAULT_SIGBUS`. Explicit-address
allocation can return `NULL`, and reservation can reject the lost slot
as busy. Automatic best-fit allocation starts at a free interval’s first
slot, so it cannot initiate this interior split, but it can subsequently
fail to find the lost capacity. The local free path also treats a failed
split of an already-free span as a completed no-op. [Fault
checks](/home/sasha/linux-cve/kernel/bpf/arena.c:546) · [Free
path](/home/sasha/linux-cve/kernel/bpf/arena.c:936) ·
[Reservation](/home/sasha/linux-cve/kernel/bpf/arena.c:1053) |
| 5.5 Record: Similar pattern | The nearby `range_tree_set()` has its
own clear-before-allocation case, addressed by the companion commit. The
XFS `xbitmap32_clear()` code cited as the BPF implementation’s origin
also shortens before allocating. The verdict here concerns the BPF
function. [XFS comparison](/home/sasha/linux-
cve/fs/xfs/scrub/bitmap.c:373) |

### Phase 6 — Local applicability

| Step | Record |
|---|---|
| 6.1 Record: Target and presence | `git describe HEAD` returned
**v7.3.6** at `1a0388846138`. The Makefile independently reports 7.3.6.
The checked-out `range_tree.c` hash is `2f28886f3ff75`, identical to the
candidate’s parent blob. [Local version](/home/sasha/linux-
cve/Makefile:2) |
| 6.2 Record: Application | `git apply --check --index --verbose` passed
for the exact commit diff. No conflict resolution, caller change, or
prerequisite backport is required. |
| 6.3 Record: Equivalent fixes | Recent local arena commits
`a9406fd559128` and `6557d00d3ec22` address free/allocate
synchronization and faulted-page revalidation. The current source still
shortens the interval before allocating, so those changes leave this
failure path intact. |

### Phase 7 — Subsystem context

| Step | Record |
|---|---|
| 7.1 Record: Criticality | **Important, workload-specific.** The
affected code manages virtual address space in BPF arena maps. The local
Makefile builds it with `CONFIG_BPF_SYSCALL`, `CONFIG_MMU`, and
`CONFIG_64BIT`; map creation also checks `bpf_jit_supports_arena()`.
[Build conditions](/home/sasha/linux-cve/kernel/bpf/Makefile:19) ·
[Arena creation](/home/sasha/linux-cve/kernel/bpf/arena.c:271) |
| 7.2 Record: Activity | The most recent 20 local `kernel/bpf/` commits
include active arena, verifier, map, and lifetime fixes. The narrower
`range_tree.c` history contains five commits, and the split ordering
dates to the first. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 Record: Affected users | Workloads using BPF arena maps on
supported kernels. This checkout’s current `.config` disables
`CONFIG_BPF_SYSCALL`, so a kernel built with that configuration excludes
the affected objects. The v7.3.6 source supports configurations that
build them. |
| 8.2 Record: Trigger | The clear must fall strictly inside one free
interval, and allocation of the split node must fail. No concurrent
modification is required. Arena creation checks
`bpf_token_capable(token, CAP_BPF)`. Once a process has a permitted
arena mapping, its ordinary page faults reach the code without a fresh
capability check. Field frequency is unverified. [Map permission
check](/home/sasha/linux-cve/kernel/bpf/syscall.c:1523) · [Mapping and
fault operations](/home/sasha/linux-cve/kernel/bpf/arena.c:619) |
| 8.3 Record: Severity | **High for an affected arena.** A transient
metadata allocation failure can cause persistent loss of usable virtual
address space, including slots outside the failed request. The verified
downstream consequences are allocation failure and `SIGBUS` on an
unbacked, formerly free slot. |
| 8.4 Record: Trade-off | **High benefit for affected workloads, low
backport risk.** The fix eliminates the persistent effect of a single
failed allocation. It changes only the order of operations in the one
branch that needs a second node. |

### Phase 9 — Synthesis

**9.1 Record: Evidence and limits.** The local tree contains the exact
faulty source. The caller behavior makes the impact observable, the
patch applies unchanged, and the focused test exercises the failure
condition. The limits are the unknown field incidence, the absence of a
full local boot test, and the reported s390x CI failure in a different
named selftest. The recommendation rests on the local code and focused
test.

**9.2 Record: Stable criteria.** [Local stable-kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Allocation precedes the
first mutation. The isolated test checked both indexes after `-ENOMEM`
and after a successful retry. |
| Fixes a real user-visible bug | **PASS** | Fault, allocation, and
reservation paths consult the damaged free-space records. |
| Important issue | **PASS** | Free arena capacity can become unusable
beyond the failed request, causing later allocation failures or
`SIGBUS`. |
| Small and contained | **PASS** | One hunk, one function, one file,
+11/−5. |
| No new feature or API | **PASS** | Existing function signature, caller
contract, and successful split result are preserved. |
| Applies to the local tree | **PASS** | Exact parent blob match and
successful indexed apply check. |

**9.3 Record: Exceptions.** None needed. This qualifies as a user-
visible allocator correctness fix.

**9.4 Record: Decision.** Backport this commit independently to v7.3.6.

### Verification

- **Phase 1.** Located the original commit with a file-scoped subject
  search and read its complete message with `git show`. Verified the
  three trailers against the original submission.
- **Phase 2.** Compared the parent and result blobs, checked
  `--numstat`, read the whole function and both index helpers, and ran
  `git diff --check`. Confirmed +11/−5 and no whitespace errors.
- **Phase 3.** Ran line-limited blame, inspected the original function
  in `b795379757eb0`, checked release and `HEAD` ancestry, and searched
  file- and author-scoped history. Verified the later allocator changes,
  the companion’s parent, and candidate ancestry in `origin/master`.
- **Phase 4.** Ran `b4 dig` in patch-ID, revision, recipient, and mbox
  modes. Read the cover letter, patch, replies, and companion. Direct
  lore web access failed, so I used the retrieved mbox, b4 archive
  search, and the local mail index. Checked Patchwork and GitHub job
  results. The raw s390x log endpoint returned HTTP 403; the public job
  annotations identified the failed subtest.
- **Phase 5.** Semcode was unavailable. Searched the checkout for direct
  calls and read the callers, allocation and free paths, VMA
  registration, interval helpers, allocator contract, and comparable XFS
  branch. The local arena selftest source also confirms the ordinary
  userspace fault-in path.
- **Phase 6.** Verified `HEAD`, Makefile version, index and working-file
  hashes, recent local arena fixes, and clean application against the
  index. The sandbox initially could not start because `/tmp` had
  exhausted its inodes. The checks completed through an approved shell.
  Temporary review files were removed and the tracked source files were
  unchanged.
- **Phase 7.** Checked `MAINTAINERS`, the BPF Makefile, arena creation
  checks, `.config`, and the last 20 path-limited subsystem commits.
- **Phase 8.** Read the capability check, mmap and fault handlers,
  caller error returns, and best-fit lookup. Compiled the exact patched
  `range_tree.c` with the checkout’s userspace rbtree implementation and
  a controllable allocator. A failed interior split preserved the full
  range in both indexes. A successful retry left both expected free
  intervals and excluded the cleared slots.
- **Phase 9.** Compared the findings with the checked-out stable rules.
  Production frequency, affected-user count, and full-kernel execution
  of this particular allocation failure remain unverified.

**YES**

 kernel/bpf/range_tree.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/range_tree.c b/kernel/bpf/range_tree.c
index 2f28886f3ff75..15b588377a769 100644
--- a/kernel/bpf/range_tree.c
+++ b/kernel/bpf/range_tree.c
@@ -143,16 +143,22 @@ int range_tree_clear(struct range_tree *rt, u32 start, u32 len)
 		if (rn->rn_start < start && rn->rn_last > last) {
 			u32 old_last = rn->rn_last;
 
+			/*
+			 * Pre-allocate the right-half node before modifying
+			 * the tree. If allocation fails we return -ENOMEM
+			 * without altering the range tree.
+			 */
+			new_rn = kmalloc_nolock(sizeof(struct range_node),
+						__GFP_ACCOUNT, NUMA_NO_NODE);
+			if (!new_rn)
+				return -ENOMEM;
+
 			/* Overlaps with the entire clearing range */
 			range_it_remove(rn, rt);
 			rn->rn_last = start - 1;
 			range_it_insert(rn, rt);
 
-			/* Add a range */
-			new_rn = kmalloc_nolock(sizeof(struct range_node), __GFP_ACCOUNT,
-						NUMA_NO_NODE);
-			if (!new_rn)
-				return -ENOMEM;
+			/* Add right-half range */
 			new_rn->rn_start = last + 1;
 			new_rn->rn_last = old_last;
 			range_it_insert(new_rn, rt);
-- 
2.53.0

