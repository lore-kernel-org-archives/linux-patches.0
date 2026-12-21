Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874839;
	b=nIYchl5cWw1GDD/hI4AWHzYL8XTkTLccU23mMdQwqPuK3J42DS9GxtbIIWA4K+6DMBdn
	 bWqZzDYanjgqQ97lQLINLBvgGiED+oLzJpioLm88e9FYTlzz9/eRaJS73MTeynlGlYbaw
	 337lLIINab7OvaaIXUGoRtKLHRJlxL/SdQBlRwwDGcygkfAZWzIKiPo9+E8JdYiZ4juKx
	 5GZVcN9BRdGL2P7QXyqtzgC+Ow+dX7nZFbvo6BCfNpCk5eXE28OyoIOGSM2bgDC9m54RR
	 M18/DkDu1FSkgHtx6SN8e06gkVXHU/YwzVpgjMFvi7VafPFmpqkaquqHqawgBMTbLKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=VeKJplQ9YzdvyH0AHZgivXsW5uk37ZvjA5cXXSUXxyA=;
	b=v53JSG0iujwLbOTTu61XFaEaTQvLn7bQe8Gu5CALFKK2MVxOHl80e566dEEfd6350XIW
	 gPPrLQPEo+95MK9mAEq2+FeSrlSEqjc7Xm3zaYNCRDtcImIRB5hoKdOAlIE8a1u3djVHq
	 Q5dF+a1l+hHWc8uGIqqNjSRETyAho/G7mJMVOGCwFeWIHZENNoKLXmF0d6jvZa2ubRwSL
	 TmPeQHS0bzQ786F/ftMCpGNRkscSsS5q4PyL1SFyNwfgy2IbzuBSm10JtLWs5B0ZLrk70
	 FguDNkWcsUbhks+GJnoxmsRCS26Ub143s8zsXO7NGYsu3/tygqP+xbgAH76Iemuw66w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhwLHD0s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764C46153106;
	Mon, 21 Dec 2026 17:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhwLHD0s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 175AA1F008B3;
	Mon, 21 Dec 2026 17:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874839;
	bh=VeKJplQ9YzdvyH0AHZgivXsW5uk37ZvjA5cXXSUXxyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GhwLHD0s2wDY1rwatwaQSpTe86zC+p/htw9oaISGBDMlr9Wc+i4AW/3fTvAVUFKxB
	 WCUHhsrFS0O44sKbObIxq5fbwmPjJ+sGzv35UmNHP/NCaymQ0c8XxndtFu5X5qsrGg
	 SmlmrfPa78ypO5sWQCSuGDA2vEfuWu5tsbX+1hf1fKXMbGGizFw/jRTQa8CWUBOXzY
	 w0F3kjRbg+P0X4OcumxGPU41NdTFgsFK4yBSqBCKef1q48qtwUaTeqynbTPiV8lzl6
	 aiRnL8I92JGRRcOWfxCqiaX6Un0ULRyfXX14n3bRA21oNI8EH5RdursbShy75Lj5bZ
	 jekt13IaDu2Yg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] btrfs: skip fast sync for inodes with encoded writes
Date: Mon, 21 Dec 2026 12:03:25 -0500
Message-ID: <20261221171316.1184659-890-sashal@kernel.org>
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

[ Upstream commit aec8248642ce734dcc2991c069e8edfcf90770c8 ]

[BUG REPORT]
Sashiko reported a bug that encoded writes can have its file extents
recorded before their data reach disks.

[CAUSE]
An encoded write returns to the caller as soon as its bio is submitted,
and its folios are not in the inode's page cache:

  btrfs_ioctl_encoded_write()
   \- btrfs_do_encoded_write()
       |- btrfs_alloc_ordered_extent()
       \- btrfs_submit_compressed_write()   <- returns before the bio ends

A fast fsync only waits for writeback of the folios in the page cache,
so it has nothing to wait for on such an ordered extent:

  btrfs_sync_file()
   |- btrfs_get_ordered_extents_for_logging()
   |- filemap_fdatawait_range()             <- no folio under writeback
   \- btrfs_log_dentry_safe()
       \- ...
           \- log_extent_csums()
               \- log_csums()               <- csum_list may be in flight

This has two problems:

- fsync can return before the data of the encoded write is on disk, while
  the log tree describing it is already persisted.

- With async data checksum generation, the sums are attached to
  ordered->csum_list by btrfs_csum_one_bio() before the checksums are
  calculated.  log_extent_csums() can then log zeroed or partially
  calculated checksums.

For buffered writes this is not a problem, as writeback of a folio ends
after the bio endio, which in turn runs after the checksums are
generated.

[FIX]
Fix it by requiring full sync for the inode which went through encoded
writes.

Encoded writes are mostly utilized by btrfs-receive, so it's never on
the hot path.
And received subvolumes are set read-only, so normally no one should
even call fsync() on those inodes. Thus the cost of full fsync on encoded
writes should be very acceptable.

Link: https://sashiko.dev/#/patchset/8eb322321cac98013cc46dfe8d89fa58c1ad3dee.1793766229.git.wqu%40suse.com
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `aec8248642ce` to the checked-out `v7.3.6` tree.** A
successful fast `fsync()` can leave a non-inline encoded write
outstanding after its extent has been logged. A crash can then lose data
the application was told was durable, or replay checksums that do not
match the data. The fix adds one executable statement, applies cleanly,
and the patched source compiles. Runtime crash-recovery testing remains
unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `btrfs` is the subsystem. “Skip” is the action. The
intent is to require full inode sync after an encoded write. |
| 1.2 Trailers | `Reviewed-by: Filipe Manana <fdmanana@suse.com>`.
`Signed-off-by: Qu Wenruo <wqu@suse.com>`. `Signed-off-by: David Sterba
<dsterba@suse.com>`. The body credits Sashiko. There is no formal
`Reported-by`, `Tested-by`, `Acked-by`, `Fixes`, or stable `Cc` trailer.
The remaining trailer is the [Sashiko report link](https://sashiko.dev/#
/patchset/8eb322321cac98013cc46dfe8d89fa58c1ad3dee.1793766229.git.wqu%40
suse.com). |
| 1.3 Body | The author describes two failures. The log can reach disk
ahead of the encoded data, and the logger can copy checksums while they
are being calculated. The encoded bio uses private folios, so waiting on
the inode’s page-cache writeback misses it. The message supplies call
paths but gives no affected release, crash trace, or runtime test
result. |
| 1.4 Hidden fix | The subject describes a change in fsync mode. Its
purpose is an explicit durability and checksum-ordering fix. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `fs/btrfs/inode.c`, **+10/−0**, entirely
inside `btrfs_do_encoded_write()`. Nine lines are a comment. |
| 2.2 Before and after | After allocating the encoded ordered extent,
the old code proceeds toward bio submission. The patch first calls
`btrfs_set_inode_full_sync(inode)`. The allocation-error exit precedes
the addition. A successful inline write exits earlier and already
requests full sync in its own path. [Encoded write](/home/sasha/linux-
cve/fs/btrfs/inode.c:10086) · [Inline write](/home/sasha/linux-
cve/fs/btrfs/inode.c:666) |
| 2.3 Mechanism | This is a synchronization bug. Fast fsync takes
references to ordered extents, then waits on folios tagged for
writeback. Taking a reference keeps the extent alive but does not wait
for its I/O. The full-sync branch waits for ordered-extent completion
before logging. [Fsync branch](/home/sasha/linux-
cve/fs/btrfs/file.c:1611) · [Ordered-extent wait](/home/sasha/linux-
cve/fs/btrfs/ordered-data.c:904) |
| 2.4 Quality | The encoded-write caller holds the exclusive inode lock
required by the existing helper. Fsync checks the flag under that lock.
The principal regression risk is additional latency when that inode is
synced. Full inode sync can still use the tree log without forcing a
filesystem-wide transaction commit. [Writer locking](/home/sasha/linux-
cve/fs/btrfs/file.c:1372) · [Helper contract](/home/sasha/linux-
cve/fs/btrfs/btrfs_inode.h:425) · [Log sync](/home/sasha/linux-
cve/fs/btrfs/file.c:1733) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `7c0c7269f7b5` introduced `BTRFS_IOC_ENCODED_WRITE`,
private write pages, and return after compressed-write submission. It is
an ancestor of `HEAD` and `v5.18-rc1`, and absent from `v5.17`. The
fast-fsync page-cache wait also existed at `v5.18-rc1`. This dates the
underlying durability gap to the introduction of encoded writes. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. I checked the
introducing commit and release ancestry directly. |
| 3.3 File history | Recent local commit `a7dbe28d630c` drops extent
maps after an ordered extent fails. It does not make fsync wait for a
successful write still in flight. `dd57c78aec39`, also in this checkout,
introduced the separate async checksum worker relevant to the second
failure. |
| 3.4 Author | Qu Wenruo is a regular Btrfs contributor. Local history
includes his data-checksum changes, and `e1bc83f8b157` changed the
encoded-write submission code itself. `MAINTAINERS` names signatory
David Sterba as Btrfs maintainer. |
| 3.5 Prerequisites | The writer, full-sync helper, flag check, and
ordered-extent wait are all present. The separate proposal to enable
async checksumming more broadly is unnecessary for this fix. The patch
stands alone. |

### Phase 4 — Mailing-list and report research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | The default `b4 dig` match pointed to
the checksum proposal that prompted the report. `b4 dig -a` exposed the
actual submission. Its changelog and the archived RFC establish **RFC →
v1**. The RFC added a special wait inside fast fsync. V1 instead reused
the full-sync flag. The committed code retains v1’s executable change
and expands the comment. No later posted revision surfaced in the
searches. [RFC](https://lore.kernel.org/linux-btrfs/c284dccd8c27a6434e56
ed067b0ef4ea67935d8c.1793776224.git.wqu@suse.com/) · [V1
thread](https://lore.kernel.org/linux-btrfs/14e0d19262452be0d9e08478f47b
e08ec6fa6d6f.1793852473.git.wqu@suse.com/) |
| 4.2 Review | `b4 dig -w` also selected the checksum proposal, so I
verified recipients from the actual v1 headers. Qu sent it to `linux-
btrfs@vger.kernel.org`. Filipe Manana reviewed it and asked that the
comment explain the missing I/O wait before inode unlock. The four-
message v1 thread contains his `Reviewed-by` and no NAK or stable
nomination. [Review reply](https://lore.kernel.org/linux-btrfs/CAL3q7H7J
CSuTuGvmwrf3ckBwhm-5Wnnub-6C1mXGX=ZTi0Yo8g@mail.gmail.com/) |
| 4.3 Bug report | Sashiko rated the checksum issue critical and
identified the specific race between publishing checksum storage and
filling it. Qu acknowledged the fast-fsync issue in the originating
thread. I found no affected-user count or observed crash-recovery
result. [Sashiko report](https://sashiko.dev/#/patchset/8eb322321cac9801
3cc46dfe8d89fa58c1ad3dee.1793766229.git.wqu%40suse.com) · [Originating
thread](https://lore.kernel.org/linux-btrfs/8eb322321cac98013cc46dfe8d89
fa58c1ad3dee.1793766229.git.wqu@suse.com/) |
| 4.4 Series | V1 is a standalone patch. The RFC discussion corrected
assumptions about direct I/O. The separate checksum proposal explains
how the bug was discovered. [RFC
discussion](https://lore.kernel.org/linux-btrfs/c284dccd8c27a6434e56ed06
7b0ef4ea67935d8c.1793776224.git.wqu@suse.com/) |
| 4.5 Stable discussion | Exact-subject and broader encoded-write/fsync
searches returned no matching stable-list discussion. I found no stable-
specific objection or nomination in the material checked. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | Only `btrfs_do_encoded_write()` changes. |
| 5.2 Callers | Its sole direct caller is `btrfs_encoded_write()`,
through `btrfs_do_write_iter()`. Both the encoded-write ioctl and the
io_uring encoded-write command reach it. [Write
dispatch](/home/sasha/linux-cve/fs/btrfs/file.c:1397) ·
[Ioctl](/home/sasha/linux-cve/fs/btrfs/ioctl.c:4570) ·
[io_uring](/home/sasha/linux-cve/fs/btrfs/ioctl.c:5021) |
| 5.3 Callees | The writer creates a modified extent map, allocates an
ordered extent, and submits a compressed bio with `writeback` clear. Its
completion callback finishes the ordered extent. When async checksumming
is active, bio end-I/O waits for checksum work before invoking that
callback. Waiting for ordered completion therefore covers both the data
and its checksums. [Compressed write](/home/sasha/linux-
cve/fs/btrfs/compression.c:290) · [Bio completion](/home/sasha/linux-
cve/fs/btrfs/bio.c:112) |
| 5.4 Reachability | VFS fsync dispatches to `btrfs_sync_file()`. The
fast path can reach `btrfs_log_changed_extents()`, `log_one_extent()`,
and `log_extent_csums()`, which copies entries from
`ordered->csum_list`. Its pending-extent accounting makes a later
**transaction commit** wait. A successful **log sync** can return
earlier. [Checksum logging](/home/sasha/linux-cve/fs/btrfs/tree-
log.c:4992) · [Pending accounting](/home/sasha/linux-cve/fs/btrfs/tree-
log.c:5413) · [Transaction wait](/home/sasha/linux-
cve/fs/btrfs/transaction.c:2412) |
| 5.5 Similar paths | Successful inline extent insertion already sets
the same full-sync flag. Buffered compressed writes clear page-cache
writeback at completion. The non-inline encoded path explicitly uses
private folios and has no corresponding page-cache wait. [Inline
extent](/home/sasha/linux-cve/fs/btrfs/inode.c:666) · [Compressed
writeback](/home/sasha/linux-cve/fs/btrfs/compression.c:250) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138`. Its encoded writer submits without setting the flag, and
its fast fsync still uses `filemap_fdatawait_range()`. The source
directly establishes applicability. |
| 6.2 Backport difficulty | The upstream diff passed both worktree and
index `git apply --check` with 20 lines of context. The sole hunk moved
by 56 lines and required no edits. The patched `inode.o` compiled in a
temporary copy using the checkout’s prepared x86-64 headers and Btrfs
module build flags. |
| 6.3 Equivalent fix | The path-limited history search found no
equivalent fix. Inspection confirmed the successful non-inline write
still reaches submission without the full-sync flag or an equivalent
completion wait. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is Btrfs file-data durability
and log replay. The affected population is filesystem-specific. |
| 7.2 Activity | The latest 20 local `fs/btrfs` commits include fixes
for ordered extents, logged extent allocation, defrag, and error
handling. The affected writer itself predates that recent activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Btrfs users whose workload performs non-inline
encoded writes. Qu identifies `btrfs receive` as the usual consumer.
Both local write interfaces require `CAP_SYS_ADMIN` and a writable file.
|
| 8.2 Trigger | An encoded write returns, then fsync takes the fast path
while the ordered extent is outstanding. The local zoned path already
waits. `CONFIG_BTRFS_EXPERIMENTAL` enables the separate checksum worker
described in the report. The underlying omission of the data-completion
wait also exists with that option disabled. Trigger frequency is
unmeasured. [Fsync decision](/home/sasha/linux-cve/fs/btrfs/file.c:1628)
· [Checksum configuration](/home/sasha/linux-cve/fs/btrfs/bio.c:572) |
| 8.3 Severity | **CRITICAL for affected data.** After a successful
fsync and a crash, replay can restore an extent whose data was not
durable, or install checksums that cause subsequent reads to fail
verification. This is a code-verified failure mechanism. No field
incident was verified. [Replay checksum lookup](/home/sasha/linux-
cve/fs/btrfs/tree-log.c:899) · [Replay insertion](/home/sasha/linux-
cve/fs/btrfs/tree-log.c:978) |
| 8.4 Trade-off | **High benefit for affected files, low regression
risk.** The extra wait and full inode logging cost time on fsync
following an encoded write. The flag is per-inode and can be cleared
after it has served its purpose. The patch adds no work to the ordinary
buffered-write path. [Flag clearing](/home/sasha/linux-
cve/fs/btrfs/tree-log.c:7067) |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The evidence for backporting is the missing wait in this
checkout, the crash-replay consequence, subsystem review, and clean
application of one executable line. The costs are additional fsync
latency for the affected inode and uncertainty about runtime test
coverage. Neither field incidence nor performance was measured.

**9.2 Record:** The six requested criteria, assessed against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8), are:

| Criterion | Result |
|---|---|
| Obviously correct and tested | **FAIL on demonstrated runtime
testing.** The locking and completion ordering check out, and the
patched object builds. I could not verify a behavioral regression test.
|
| Fixes a real user-visible bug | **PASS.** A successful fsync can
acknowledge an encoded write before its data is durable. |
| Important issue | **PASS.** Crash recovery can lose acknowledged data
or restore incorrect checksums. |
| Small and contained | **PASS.** One function, +10/−0, one executable
statement. |
| No new feature or API | **PASS.** Uses an existing runtime flag and
fsync implementation. |
| Applies to this tree | **PASS.** Clean worktree and index checks,
followed by a successful patched-object build. |

**9.3 Record:** No exception category applies. This qualifies on
filesystem correctness.

**9.4 Record:** Backport the upstream hunk unchanged to `v7.3.6`. The
source establishes both the durability failure and the ordering supplied
by the fix.

### Verification

- **Phase 1.** Checked the repository root, Makefile, `HEAD`, and
  release tag. Matched the supplied subject and blob IDs to
  `aec8248642ce` in mainline history, then read its full message and
  trailers. The matching project directory had no memory index.
- **Phase 2.** Compared the before/after blobs and inspected the commit
  diff, inline exit, allocation-error exit, helper contract, caller
  lock, and fsync branch. Confirmed one hunk and one executable
  addition.
- **Phase 3.** Ran bounded `git blame`, read the introducing and
  checksum-worker commits, checked ancestry with `git merge-base --is-
  ancestor`, and inspected the historical fsync code. File- and author-
  limited logs established the related changes and contributor history.
- **Phase 4.** Ran `b4 dig`, `-a`, and `-w`. The exact patch-ID lookup
  failed and the default fallback selected the related proposal.
  Retrieved the actual four-message v1 thread, six-message RFC thread,
  and two-message originating thread by Message-ID. Direct lore page
  fetches failed, but the mboxes and Sashiko report API were readable.
  Lore mailbox searches found the v1 discussion and no matching later
  revision, stable discussion, or targeted fstests submission.
- **Phase 5.** Used source searches and direct reads to trace both write
  entry points, the VFS fsync dispatch, page-cache wait, checksum
  worker, bio completion, ordered-extent wait, logging, transaction
  accounting, and replay. Compared the inline and buffered paths.
- **Phase 6.** Checked the upstream hunk against both worktree and
  index. Applied it to a temporary copy of `HEAD`’s Btrfs sources, built
  `inode.o`, and verified the x86-64 object contains
  `btrfs_do_encoded_write`. The checkout’s saved configuration has Btrfs
  disabled, so the isolated object build explicitly selected module
  mode.
- **Phases 7–8.** Read `MAINTAINERS`, the 20 most recent local subsystem
  commits, Kconfig, both capability checks, and the zoned/full-sync
  branch. Severity follows from the verified persistence and replay
  paths. The latency assessment is qualitative.
- **Phase 9.** Checked the local stable rules and mainline ancestry.
  **Unverified:** runtime crash-recovery testing, affected-user count,
  trigger frequency, and measured performance cost.

**YES**

 fs/btrfs/inode.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9cc5464d05fe8..4498cf3994fbc 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -10075,6 +10075,16 @@ ssize_t btrfs_do_encoded_write(struct kiocb *iocb, struct iov_iter *from,
 		ret = PTR_ERR(ordered);
 		goto out_free_reserved;
 	}
+	/*
+	 * A fast fsync can't deal with encoded writes because it neither
+	 * dirties folios nor it waits for ordered extent completion (or finish
+	 * its IO only) before unlocking the inode.
+	 * The consequence is that it results in a race that can make the fast
+	 * fsync log file extent items with the incorrect csum items,
+	 * as the data may not reach disks, or the csum is not properly
+	 * generated yet.
+	 */
+	btrfs_set_inode_full_sync(inode);
 	btrfs_dec_block_group_reservations(fs_info, ins.objectid);
 
 	if (start + encoded->len > inode->vfs_inode.i_size)
-- 
2.53.0

