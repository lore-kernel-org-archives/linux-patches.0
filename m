Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874168;
	b=iLvYGhiRPIkhA23NYg69nhKWWO15K546QxxIc/T8pyCdvLHHXtS0863b7xyNxO1sPbj9
	 xvpBndnAlKinAdTWtAdv7vQpCio4miiM0c3IhL1rVEX5m+s2tdUAHPPBEd1KpkV5/Fv35
	 owWhvP9bLBfPChxwcvKrBqbQ4kSDXesPV7po2BrOMXpJcE7rnT3FfD8jp14hheVH+sIKe
	 atYBrZssVJ3EyLObXGcw9DDQWJddPJILnPwA+8yXSQ6MoHtJtCaScncC+t8Fpy6k1uZ4U
	 dVGaxWDUQSNIGbGHs3rCVZh6b5C8b2brs02jcoxvIhd8ZMfdX3t3Y0EHbD/UbkxUEVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MlW9f3KMOUTTAxU7bsheNmqZVwX7pdEhHBh1ATtay1Q=;
	b=ojzfF1jeKxGILPyM3kMf2rD1VtquecJRaIDKM7AvTrabbn5elzgESkmNMTVpaHqljczd
	 xdBC+b4RiXRqB9ubGRClBNQxc3PkruLeiH19vRMMBeA++8lSGbUQJtu6wffjcF/7MGflo
	 E327V4WusK3B8cPlbRB+5/nDq3RTtOPOt2Z0H6dS7jaUjHI44yCZAzfHrGsNYgOo0qdad
	 0k821s/+Susu9YZ67fWOF8XcMpDotuR92Ani+JCR+4WaNoDn3g2JgHH3IuAUUzzCzMgTG
	 AJk/dVFU2/q5FY8bkGXFwDi19ZFMZ5AM+VMnbFqPi4AfG2eiq83nmxdoW7BtZWriqyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru8ePan4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14E4607842B;
	Mon, 21 Dec 2026 17:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru8ePan4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14921F000DC;
	Mon, 21 Dec 2026 17:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874168;
	bh=MlW9f3KMOUTTAxU7bsheNmqZVwX7pdEhHBh1ATtay1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ru8ePan4V5M/PI3MZpInH97JL0DqfW7ZqxD6751j9GWroFreko6CH/IoabuHwwNyi
	 aZGb4y1DAdUtyEFWe15/Nb6rkUgLtgBb0/1EFY5fVIw8v4Ahsc9dVh5AIZPX055amI
	 OT0pFYR8sm53OTcWKZr4gmxYhNy1+Oppqcb5du1HMorr7f+2gfiK1IIj57bMMeUj8l
	 o2+DqxWHC8EW/QTa2Lu/8cmTpG8rlEXK6cDRQ0GrXGDGSnKTQdkJj4X9h9bu35ouFv
	 2fluSBqrXIyQXzMsRkXZNZBhHs2iXDc1gyY3jv07xH6QScvmAwz3oHdz8QAaAtd2DP
	 iXaaUnSiN1wRg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] fs/ntfs3: convert to non-resident when the new size exceeds the record size
Date: Mon, 21 Dec 2026 11:57:11 -0500
Message-ID: <20261221171316.1184659-516-sashal@kernel.org>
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

[ Upstream commit cd31336c23f6e40826675880396b45b32ef33fcb ]

attr_set_size_res() only checked whether the attribute still fits when
the attribute was growing (dsize > 0), and only against
sbi->max_bytes_per_attr. A resident attribute could therefore be
resized to a value larger than a single MFT record can hold.

Move the check ahead of the memmove() paths and also reject a new size
larger than sbi->record_size, falling back to attr_make_nonresident()
in both cases.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The resident-size check in this 7.3.6 tree still misses a file size at
the top of the legal range and then copies with a wrapped length. That
is a kernel memory corruption, and the patch stops it before the copy.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [fs/ntfs3] [convert] Move a resident attribute to non-resident
when the new size cannot fit in one MFT record.

**Step 1.2**
Record: The message has only `Signed-off-by: Konstantin Komarov
<almaz.alexandrovich@paragon-software.com>`. There is no `Fixes:`,
`Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Link:`, or `Cc: stable`.
He is the NTFS3 maintainer listed in `MAINTAINERS`. Absence of a stable
tag is expected for this review and is not a reason to reject the patch.

**Step 1.3**
Record: `attr_set_size_res()` grows a resident attribute in place. It
only checks that the attribute still fits when the aligned size is
growing (`dsize > 0`), and only against `sbi->max_bytes_per_attr`. The
author says a resident attribute can therefore be given a size larger
than one MFT record. The fix runs that check before either `memmove()`
and also treats `new_size > sbi->record_size` as “must become non-
resident.” No stack trace, version range, or reproducer is given.

**Step 1.4**
Record: This is an explicit correctness fix, not a cleanup disguised as
one. The claim that every size above the record bypasses the old check
is stronger than the code supports; the real hole is narrower and is
described in Phase 2.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `fs/ntfs3/attrib.c`. About six lines added and four
removed, all inside static `attr_set_size_res()`. Single-function,
single-file change.

**Step 2.2**
Record: Before, a negative `dsize` immediately `memmove()`s the tail of
the record, and a positive `dsize` converts to non-resident only when
`used + dsize > sbi->max_bytes_per_attr`. After that, the function still
zeroes from the old data size through `new_size` and stores `new_size`
with `cpu_to_le32()`. After the patch, either `new_size >
sbi->record_size` or the old growth check returns
`attr_make_nonresident()` before either copy. The in-place grow and
shrink paths are otherwise unchanged.

**Step 2.3**
Record: Memory-safety / logic fix. `dsize` is an `s64` computed as
`ALIGN(new_size, 8) - ALIGN(rsize, 8)` from a `u64` size. For every size
that still fits in a positive `s64` delta, `mi_enum_attr()` has already
required `data_size <= asize - data_off` and `used <= record_size`, so
`new_size > record_size` implies `dsize > 0` and `used + dsize >
max_bytes_per_attr`. The old check already converts those attributes.
The check stops working when `new_size` is at the top of the signed
64-bit range: `ALIGN(LLONG_MAX, 8)` is `2^63`, so `dsize` becomes
negative or `used + dsize` overflows `s64` and the comparison fails.
Execution then falls into `memmove(next + dsize, …)` and `memset(…,
new_size - rsize)` with a length near `2^63`. `max_bytes_per_attr` is a
`u16` and is always below `record_size` (maximum MFT record is 4096). It
is not the hole.

**Step 2.4**
Record: The new condition is a superset of the old one and is obviously
safe for normal sizes: a resident value larger than the whole record
cannot be stored in the record, and `attr_make_nonresident()` copies the
existing resident bytes (`rsize`), not `new_size` (that argument is
unused). No API, locking, or structure-layout change. Regression risk on
ordinary truncate/write is none, because those sizes already take the
same `attr_make_nonresident()` call.

## Phase 3: Git history

**Step 3.1**
Record: `git blame` attributes the whole helper, including the `dsize >
0` check, to `be71b5cba2e648` (“fs/ntfs3: Add attrib operations”,
2021-08-13). `git merge-base --is-ancestor` confirms that commit is in
this tree. The bug has been in the driver since it was merged.

**Step 3.2**
Record: No `Fixes:` tag. Not applicable. The introducing commit is the
original NTFS3 attribute code, and it is present here.

**Step 3.3**
Record: Recent `fs/ntfs3/attrib.c` history is other memory-safety fixes
(`reject an oversized resident attribute on the inline iomap path`,
slab-out-of-bounds in `attr_insert_range()`, and similar). None of them
touch `attr_set_size_res()`. This change is standalone, not “patch X/Y”.

**Step 3.4**
Record: Konstantin Komarov is the NTFS3 maintainer (`MAINTAINERS` NTFS3
FILESYSTEM). His recent commits in `fs/ntfs3/` are driver fixes,
including bounds checks.

**Step 3.5**
Record: No prerequisite commit. `attr_make_nonresident()`,
`sbi->record_size`, and `sbi->max_bytes_per_attr` are all in this tree.
The hunk context matches the current function byte for byte. A later
upstream cleanup drops the unused `new_size` argument of
`attr_make_nonresident()`; this patch still passes it, which matches the
prototype in this tree.

## Phase 4: Mailing list

**Step 4.1**
Record: The commit is not in this repository, so `b4 dig -c` had no hash
to resolve. The original submission is https://lore.kernel.org/ntfs3/202
60903182931.4871-1-almaz.alexandrovich@paragon-software.com/ (3 Sep
2026, `ntfs3@lists.linux.dev`, `linux-fsdevel`, `linux-kernel`). The
archived thread shows a single version and no replies. The diff index
`b1c315206ffa` is the pre-image of this file’s resident-size helper. A 9
Oct 2026 series still contains the new check and only removes the unused
`new_size` parameter, so the change was applied upstream and kept.

**Step 4.2**
Record: Sent by the maintainer to the NTFS3 list. No separate reviewer
is visible in the thread.

**Step 4.3**
Record: No `Reported-by:` or bug-tracker link. No syzbot report was
found for this subject.

**Step 4.4**
Record: Submitted as one patch, not a series. The October series is a
later refactor on top of it and is not required to apply this fix.

**Step 4.5**
Record: No stable-list discussion of this subject turned up. The commit
message does not nominate stable.

## Phase 5: Call chain

**Step 5.1**
Record: Only `attr_set_size_res()` is modified. It calls
`attr_make_nonresident()` on the new bailout.

**Step 5.2**
Record: `attr_set_size_res()` is static and has one caller,
`attr_set_size_ex()`, when the attribute is still resident. That is
reached from `ntfs_set_size()` (`fs/ntfs3/inode.c`), which is used by
`ntfs_setattr()` (truncate/`ftruncate`) and `ntfs_file_write_iter()`
(extending `write`). `fallocate` also calls `ntfs_set_size()`. New files
are always created resident (`new_file_resident = 1` in
`ntfs_create_inode()`).

**Step 5.3**
Record: The failing path uses `memmove()`, `memset()`, and then stores
`rec->used`, `attr->size`, and `attr->res.data_size`. The fixed path
uses `attr_make_nonresident()`, which duplicates the current attribute,
writes out the existing resident bytes, and inserts a non-resident
attribute. The following loop in `attr_set_size_ex()` then sets the non-
resident size. For a sparse file that is one run entry of a hole, not a
multi-exabyte allocation.

**Step 5.4**
Record: Reachable from `truncate`/`ftruncate` and extending writes by
anyone who can write the file. `mi_enum_attr()` rejects a resident
`data_size` that does not fit in the attribute, so a crafted on-disk
`data_size` above the record never gets here. The overflowing `new_size`
is the userspace size, not the on-disk one.

**Step 5.5**
Record: The same `record_size` / `max_bytes_per_attr` limits exist in
`ni_insert_resident()` and `mi_enum_attr()`. This is the resize path
that was missing the top-end check. No sibling driver has this helper.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION 7`, `PATCHLEVEL 3`,
`SUBLEVEL 6`). `attr_set_size_res()` is present and still has the pre-
patch check only. The bug is in this tree.

**Step 6.2**
Record: The hunk context matches the current function. Expected to apply
cleanly. The iomap resident-size reject (`69945942b1221`) edits
`attr_data_get_block_locked()` later in the same file and does not
conflict with this hunk.

**Step 6.3**
Record: No other commit in this tree changes this check. `git log
--grep` on `fs/ntfs3/attrib.c` does not contain this subject.

## Phase 7: Subsystem

**Step 7.1**
Record: NTFS3 filesystem (`fs/ntfs3/`). Important for anyone who mounts
NTFS, not core VFS/mm. Memory corruption in a write/truncate path is
still a kernel bug, not a per-file data glitch.

**Step 7.2**
Record: Actively fixed. The recent history of `attrib.c` is a series of
bounds and overflow fixes, several already carrying stable tags in this
tree.

## Phase 8: Impact and risk

**Step 8.1**
Record: Users of NTFS3 built with `CONFIG_NTFS3_64BIT_CLUSTER`. That
option is not the default (`Kconfig` says “recommended to say N”) but it
is enabled in `arch/loongarch/configs/loongson64_defconfig`, and it is
what allows 4K clusters on volumes larger than 16TB. With it,
`sb->s_maxbytes` and `sbi->maxbytes_sparse` are `MAX_LFS_FILESIZE`
(`LLONG_MAX`). Without it, `s_maxbytes` is `0xFFFFFFFFull <<
cluster_bits` (at most about `2^53` for a 2MB cluster) and the wrapped
comparison cannot be reached.

**Step 8.2**
Record: `ftruncate()` or an extending write to a size within roughly the
top 80 bytes of `LLONG_MAX`, while the `$DATA` attribute is still
resident. New files start resident. `is_sparsed()` / `is_compressed()`
consult `std_fa`, and `ntfs_set_size()` then allows `maxbytes_sparse`.
The file owner can set `system.ntfs_attrib` (the VFS does not restrict
`system.*`, and this handler does not check a capability), or the volume
can be mounted with `-o sparse`, which creates new files sparse. A non-
sparse file on a normal volume is capped by the volume size and never
gets here. Unprivileged for a user who can write a file on such a mount.
Not a default-config bug.

**Step 8.3**
Record: Failure mode is an unbounded `memmove` / `memset` over the MFT
record buffer. Severity CRITICAL when the config allows that size. A
simulation of the exact C types, for every record size 512..4096 and
every resident `rsize` that can fit, showed the old check catches
`record_size+1`, 1MB, 4GB, `2^44`, and `2^53-1`. It misses `LLONG_MAX`
(`9223372036854775807`): with `rsize == 0`, `dsize` is `S64_MIN` and the
shrink `memmove` runs; with `rsize > 0`, `dsize` stays positive but
`used + dsize` wraps and the comparison fails, then `memset` uses a
~`2^63` length.

**Step 8.4**
Record: Benefit is high for that configuration (stops a wild copy;
sparse extend then records a hole instead). Risk is very low everywhere
else: same call, same arguments, for every size the old check already
rejects. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: maintainer-authored, six-line, behavior-preserving except where the
old arithmetic wraps; that wrap is `ftruncate`/`write` to `LLONG_MAX` on
a resident file when 64-bit clusters are compiled in and the file is
sparse or compressed; result is a wild copy; the code has been wrong
since NTFS3 landed and is unchanged in 7.3.6; the patch applies as
written.
Against: the commit text overstates the bug. Sizes merely larger than
one MFT record already convert to non-resident. The hole needs a non-
default config and a size at the top of `loff_t`. No reporter and no
review thread.
Unresolved: the upstream git SHA is not in this clone. No stable
discussion was found.

**Step 9.2**
1. Obviously correct and tested? PASS for the code. The added predicate
   cannot keep a value resident when it does not fit, and it does not
   change the in-range path. No `Tested-by:` tag.
2. Fixes a real bug that affects users? PASS, limited to
   `CONFIG_NTFS3_64BIT_CLUSTER` plus a resident sparse/compressed file
   sized at `LLONG_MAX`.
3. Important? PASS. Unbounded `memmove`/`memset` in the truncate/write
   path. CRITICAL on that config, not reachable on the default config.
4. Small and contained? PASS. One helper, net two lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The pre-patch function body is what this
   tree has.

**Step 9.3**
Record: Not a device-id, quirk, DT, build, or documentation exception.
It stands or falls as a memory-safety fix.

**Step 9.4**
The patch should be backported to this 7.3.6 tree. Ordinary growth past
an MFT record is already handled. What this tree still does is treat a
legal `LLONG_MAX` size as a tiny or negative delta and then copy that
many bytes. The new `record_size` check returns before that copy, and
for every smaller size it takes the path the driver already takes.

Verification:
- [Phase 1] Parsed the message: only the maintainer’s `Signed-off-by`;
  no `Fixes:`, `Reported-by:`, `Link:`, or stable tag.
- [Phase 2] Read `attr_set_size_res()` at `fs/ntfs3/attrib.c:382-419`.
  Old check is only inside `dsize > 0` and compares `used + dsize` with
  `sbi->max_bytes_per_attr`.
- [Phase 2] `ntfs_fs.h`: `record_size` is `u32`, `max_bytes_per_attr` is
  `u16`. `MAXIMUM_BYTES_PER_MFT` is 4096. `super.c` computes
  `max_bytes_per_attr` as `record_size` minus the record header, so it
  is always smaller than the record.
- [Phase 2] `mi_enum_attr()` (`record.c`) rejects resident `data_size >
  asize - data_off` and `used > total`. A loaded resident value cannot
  already be larger than the record.
- [Phase 2] Compiled the same `ALIGN` / `s64 dsize` / `used + dsize >
  u16` expression. Misses are only `new_size` near `2^63` and `U64_MAX`.
  `LLONG_MAX` misses for both `rsize == 0` (`dsize == S64_MIN`) and
  `rsize > 0` (addition wraps). `2^53-1` and below are caught.
- [Phase 2] `attr_make_nonresident()` reads `attr->res.data_size` and
  never uses its `new_size` argument.
- [Phase 3] `git blame -L 382,419 fs/ntfs3/attrib.c`: helper introduced
  by `be71b5cba2e648`. `git merge-base --is-ancestor` exit 0.
- [Phase 3] `git log --oneline -30 -- fs/ntfs3/attrib.c`: no earlier
  version of this check. Subject search returned no commit.
- [Phase 3] `MAINTAINERS`: Konstantin Komarov is the NTFS3 maintainer.
- [Phase 4] Web search found the 3 Sep 2026 posting; the gnuweeb mirror
  shows one version and no replies. lore.kernel.org returned 403. `b4
  dig` was not run: the commit object is not in this clone.
- [Phase 4] A 9 Oct 2026 patch still contains `new_size >
  sbi->record_size` and only drops the unused argument. That follow-up
  is not required here.
- [Phase 5] Callers: `attr_set_size_ex()` → `ntfs_set_size()` →
  `ntfs_setattr()` and `ntfs_file_write_iter()`. `new_file_resident` is
  hardcoded to 1.
- [Phase 5] `fs/xattr.c`: no VFS restriction on `system.*`.
  `ntfs_setxattr()` sets `std_fa` from `system.ntfs_attrib` with no
  capability check. `is_sparsed()` tests `std_fa`, and `ntfs_set_size()`
  then uses `maxbytes_sparse`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. The pre-patch `if (dsize <
  0)` / `else if (dsize > 0)` body is still in the file.
- [Phase 6] `69945942b1221` edits `attr_data_get_block_locked()`, not
  this helper.
- [Phase 7] `fs/ntfs3/Kconfig`: `NTFS3_64BIT_CLUSTER` depends on
  `64BIT`, help text recommends N. `loongson64_defconfig` sets it to
  `y`. It is the only in-tree defconfig that does.
- [Phase 8] With that option, `super.c` sets `s_maxbytes` and
  `maxbytes_sparse` to `MAX_LFS_FILESIZE`, and `include/linux/fs.h`
  defines that as `LLONG_MAX` on 64-bit. Without it, both caps stay far
  below `2^63`.
- UNVERIFIED: upstream commit SHA (not in this tree) and whether any
  distro config besides `loongson64_defconfig` enables
  `NTFS3_64BIT_CLUSTER`. Neither changes the result: the vulnerable
  source is in this tree, and the patch matches it.

**YES**

 fs/ntfs3/attrib.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index bc923c33013fc..6ef84a290a3b1 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -394,13 +394,15 @@ static int attr_set_size_res(struct ntfs_inode *ni, struct ATTRIB *attr,
 	char *next = Add2Ptr(attr, asize);
 	s64 dsize = ALIGN(new_size, 8) - ALIGN(rsize, 8);
 
+	if (new_size > sbi->record_size ||
+	    (dsize > 0 && used + dsize > sbi->max_bytes_per_attr)) {
+		return attr_make_nonresident(ni, attr, le, mi, new_size, run,
+					     ins_attr, NULL);
+	}
+
 	if (dsize < 0) {
 		memmove(next + dsize, next, tail);
 	} else if (dsize > 0) {
-		if (used + dsize > sbi->max_bytes_per_attr)
-			return attr_make_nonresident(ni, attr, le, mi, new_size,
-						     run, ins_attr, NULL);
-
 		memmove(next + dsize, next, tail);
 		memset(next, 0, dsize);
 	}
-- 
2.53.0

