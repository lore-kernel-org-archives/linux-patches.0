Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874542;
	b=e6jKXzIjpizBDTp7WAVTBGqPWNHQdodMO6E85DTovvrtqgZqel//Ww4sI6q/uiAfYYuu
	 niC6nIh+4s/CIScVtbRLzHcr3HJMmOR5Lq1xVehyAFcLeRLioRNy8jfiWAEI8Q/4SWMHj
	 +ikcpxmqwBm21hNFoHGwbFdRNY8hcSpYRI0/JL1UJ4LpPEY47DmoUCaqagoTSmeVFbcHG
	 pxvE2lH7XgHQL0UhJfgoj6kO8/wrJ9YX9DD3NPRRyiz9eW2PbFUk3iEvMIQjQwOuR/90e
	 TUR1/1L4cBmVvQqKlPCb1xkMzDunu996UkRJJaNLaS15uhZSu8dwnfYAq31gEO4Zyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874542;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=YwHuvyOPvaBTvQ4epLYdctyU2cnGgrw5WU3gmsf9km0=;
	b=tR36FtOve78SJSZbs10LZh4c7ySeQyYenAOP8RFFEQvwhQivWCXdwbieojj6UUQClqmk
	 TON1Sh7C6B2HsJIQ3n31D6KKliMtszrILG3H7+vUL6mY55uAJl+nCVtAM51YRpeBstd9h
	 W2wYf8eUAPwQ2mfUBlJqQPpuCwKz30ROpo2x899SOX4/mnBRKBJ3wZtfht2wA/QfHZ9EJ
	 g/1bH95oxOEeKiZz55RXTpSiUZthlN5XrGDhzxdp5/a92idNUuhxX6Ms7q9nFD5H9Lx4d
	 igTidCSCVR0kTO7xu6+onKYjZCk7II7+kArEVay51ktr6xq9t/PX/KTCw5lS/mRYV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmg4RRk6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E53A60AC56B;
	Mon, 21 Dec 2026 17:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmg4RRk6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C33221F000D9;
	Mon, 21 Dec 2026 17:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874542;
	bh=YwHuvyOPvaBTvQ4epLYdctyU2cnGgrw5WU3gmsf9km0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dmg4RRk6xRiBhsYjp9ibDXDpvPf8kz8a/yGkxv9OJVZWfXqRqxBhAcodTLc8NI+vY
	 zp3M+EfKH6tyCIsBOG2AEDd++RG0SqhOucEp8wat10qaw7FEEz8cCTUWFpPKkpOH1O
	 w7mBdB2ykXoYGjAm07gGVFXx/TPLPfbocO5/8QnQpvFRww1vdzF9dnbZ7uKwlX0s7t
	 Lg8dDlgzT7M3vW2WpYIR2Y7rIGhrM8h98aoIkip3U4PztMK06WjkUkMc6EkEYFY4c7
	 5VOeK4u0cBCBl+BUcw3jb7zLdJzcZhRS0cCitdfLPv5+Hy24qYBcb7oFtEPV9K2j6p
	 IOadPdcdAPhcA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: props: validate property values loaded from disk
Date: Mon, 21 Dec 2026 12:00:41 -0500
Message-ID: <20261221171316.1184659-726-sashal@kernel.org>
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

[ Upstream commit 9616d86bedb5b74c862e0956ee4941abc278c30c ]

Sashiko reported an out-of-bounds read during prop_compression_apply().
It only checks the length for "no" and "none", but not for "lzo", "zlib"
and "zstd". A crafted or corrupted image with a short value such as "lz"
makes strncmp() read past the end of the buffer.

Normally a prop is validated before applying, but that only applies to
set and inherit paths, not the loading-from-disk path.

Hardening the behavior by calling handler->validate() for non-empty values
before applying them, the same as the set and inherit paths do. Invalid
values are skipped with a warning.

This may cause a behavior change: validate also rejects compression on
inodes that cannot be compressed (NODATACOW or NODATASUM). Such an inode
with an existing compression xattr, e.g. one set before "chattr +C" on
an empty file, used to get BTRFS_INODE_COMPRESS applied on load. Now the
property is skipped with a warning.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-c5d0a07b-d18d-495f-96b7-9dadef420b95
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The out-of-bounds read is present in this 7.3.6 tree, and the fix is a
small, maintainer-acked validation of on-disk property values before
they are applied. It should be backported here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [btrfs] [validate] [property values loaded from disk must be
checked before `prop_compression_apply()`]

**Step 1.2**
Record: Reported-by: Sashiko <sashiko-bot@kernel.org>. Link:
https://sashiko.dev/#/bug/linux-c5d0a07b-d18d-495f-96b7-9dadef420b95.
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>. Signed-
off-by: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>. No
Fixes: tag and no Cc: stable (expected for this review). Upstream object
`9616d86bedb5b74c862e0956ee4941abc278c30c` has the same body and was
committed by David Sterba.

**Step 1.3**
Record: A short compression property such as `"lz"` is passed to
`strncmp()` for `"lzo"` (3), `"zlib"` (4), and `"zstd"` (4). The on-disk
value is not NUL-terminated and is only `data_len` bytes long, so those
comparisons read past the buffer. Set and inherit already call
`handler->validate()`; the load-from-disk path does not. Invalid values
are skipped with a warning. The author also records a behavior change:
`validate()` rejects compression on `NODATACOW` / `NODATASUM` inodes, so
an existing compression xattr on such an inode is no longer applied at
load.

**Step 1.4**
Record: This is an explicit memory-safety fix, not a cleanup disguised
as one. The `NODATACOW` note is a documented side effect of reusing the
existing validator.

## Phase 2: Diff analysis

**Step 2.1**
Record: `fs/btrfs/props.c` only. The submitted patch is +15 lines in
`inode_prop_iterator()`. Scope: single-function, single-file.

**Step 2.2**
Record: Before, `inode_prop_iterator()` always calls `handler->apply()`.
After, a non-empty value is passed through `handler->validate()` first;
a non-zero result logs `invalid prop ...` and returns without applying
or setting `BTRFS_INODE_HAS_PROPS`. `len == 0` still goes straight to
`apply()`, which resets compression to defaults. This is the inode-load
path (`btrfs_load_inode_props()` → `iterate_object_props()`).

**Step 2.3**
Record: Memory safety / bounds. `iterate_object_props()` allocates
`value_buf` with `kmalloc(data_len)` and copies exactly `data_len`
bytes. In v7.3.6, `prop_compression_apply()` length-checks only `"no"`
and `"none"`, then does `strncmp(value, "lzo", 3)`, `strncmp(value,
"zlib", 4)`, and `strncmp(value, "zstd", 4)`. A 1–3 byte value reads 1–3
bytes past the allocation. `prop_compression_validate()` rejects that
value: `btrfs_compress_is_valid_type()` skips `strncmp` when `len <
comp_len`, and the `"no"` / `"none"` checks require an exact length.

**Step 2.4**
Record: The change matches the set and inherit paths. The only handler
in `prop_handlers[]` at v7.3.6 is compression, and its `.validate` is
`prop_compression_validate` (non-NULL). Regression surface is the
documented `NODATACOW` / `NODATASUM` case. Johannes Thumshirn reviewed
that side effect as correct. No API or locking change.

## Phase 3: Git history

**Step 3.1**
Record: At v7.3.6, the unchecked `strncmp` lines are from
`3dcf96c7b9fe80` (Anand Jain, 2019-03-01). The `"no"` / `"none"` length
checks are from `5548c8c6f55bf0` (David Sterba, 2021-06-14). Both
commits are ancestors of v7.3.6. The exact-sized `value_buf` allocation
is in v7.3.6.

**Step 3.2**
Record: No Fixes: tag. The upstream fix `9616d86bedb5` is not an
ancestor of v7.3.6 (`git merge-base --is-ancestor` exit 1). The bug-
introducing commits are in this tree.

**Step 3.3**
Record: Between v7.3.6 and this change, `fs/btrfs/props.c` also has
`a0fac8a8efcae` (`btrfs: remove fs_info argument from
btrfs_block_rsv_add()`). That hunk is only the `btrfs_block_rsv_add()`
call in `btrfs_inode_inherit_props()`. It does not overlap
`inode_prop_iterator()`. Standalone fix.

**Step 3.4**
Record: Qu Wenruo is a long-time btrfs developer. David Sterba (btrfs
maintainer) committed the upstream patch. Other recent props.c work from
Qu in this history is unrelated (`btrfs: make module init/exit match
their sequence`).

**Step 3.5**
Record: `handler->validate`, `prop_compression_validate()`, and
`btrfs_compress_is_valid_type()` already exist at v7.3.6. The patch
context matches v7.3.6's `inode_prop_iterator()` exactly. No
prerequisite commit.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig` found a single revision: https://patch.msgid.link/27eb7
29ab79e98927812e0e1df9e699716df6036.1794522787.git.wqu@suse.com
(2026-11-13, Qu Wenruo). Johannes Thumshirn replied on 2026-11-17 that
skipping compression on inodes that cannot be compressed “is the correct
thing to do either way” and added Reviewed-by. No NAK, no v2.

**Step 4.2**
Record: Sent to linux-btrfs@vger.kernel.org, Cc Sashiko. Reviewed by
Johannes Thumshirn; committed by David Sterba.

**Step 4.3**
Record: The Sashiko URL is a client-rendered page; the fetch returned
the project description, not the bug body. The report content used here
is the one quoted by the author and present on lore. Trigger described
there: short on-disk value `"lz"` during `prop_compression_apply()`.

**Step 4.4**
Record: One-patch series. The load-path check is self-contained.

**Step 4.5**
Record: A lore stable search for this subject returned only routine
stable-release mail, not a discussion of this patch. Linux 7.3.6 was
announced on 2026-11-23, after the 2026-11-13 submission and 2026-11-17
review, which is consistent with the fix missing that tag.

## Phase 5: Code paths

**Step 5.1**
Record: Modified function: `inode_prop_iterator()`. Callees relied on:
`prop_compression_validate()`, `btrfs_compress_is_valid_type()`,
`prop_compression_apply()`.

**Step 5.2**
Record: `btrfs_load_inode_props()` has one caller,
`btrfs_read_locked_inode()` in `fs/btrfs/inode.c`, when the inode item
is followed by an xattr. That runs on ordinary inode instantiation
(lookup, open, stat) for any inode that has xattrs.

**Step 5.3**
Record: `validate()` checks `btrfs_inode_can_compress()` and the value
length, then `apply()` updates inode compression flags. The value buffer
is not NUL-terminated.

**Step 5.4**
Record: Reachable from userspace by mounting a filesystem whose
compression xattr is short and then accessing the inode.
`btrfs_xattr_handler_set_prop()` calls `btrfs_validate_prop()` before
`btrfs_set_prop()`, so a normal `setxattr` of `"lz"` is rejected. The
bad value comes from disk corruption or a crafted image.

**Step 5.5**
Record: Set (`btrfs_set_prop()`) and inherit
(`btrfs_inode_inherit_props()`) already validate before apply. The load
iterator was the remaining path. `"no"` and `"none"` were already
length-checked inside `apply()`; the algorithm names were not.

## Phase 6: This tree

**Step 6.1**
Record: This checkout is 7.3.6 (`Makefile` `VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`; `git describe` base tag `v7.3.6`). v7.3.6's
`inode_prop_iterator()` calls `apply()` with no preceding `validate()`.
The short-value `strncmp` and the exact-sized `value_buf` are both
present. Upstream fix `9616d86bedb5` is not in v7.3.6.

**Step 6.2**
Record: Clean apply. v7.3.6's iterator matches the patch context.
`a0fac8a8efcae` does not touch this function.

**Step 6.3**
Record: No other fix for this load-path overread is in v7.3.6. `git log
v7.3.6..bb5412cb9f669 -- fs/btrfs/props.c` shows only the unrelated
`btrfs_block_rsv_add()` signature change and this patch.

## Phase 7: Subsystem

**Step 7.1**
Record: btrfs, filesystem. Criticality: IMPORTANT (widely used
filesystem; inode load is a common path).

**Step 7.2**
Record: props.c has a long history (property support from 2014,
compression-value parsing since 2019). The missing length check has been
in this tree's history since those commits.

## Phase 8: Impact and risk

**Step 8.1**
Record: Users of btrfs who mount a corrupted or crafted filesystem and
access an inode whose compression property is shorter than the algorithm
name.

**Step 8.2**
Record: Trigger is a compression xattr of length 1, 2, or 3 (anything
shorter than `"zstd"` / `"zlib"`, or shorter than `"lzo"`). Not a normal
`setxattr`. It runs on every load of that inode. An unprivileged user
reaches it if they can mount such an image.

**Step 8.3**
Record: Out-of-bounds read of 1–3 bytes. With KASAN this is a slab-out-
of-bounds report. Those bytes are leftover object contents; a match
makes `apply()` treat the property as lzo, zlib, or zstd and can set the
compression type and the filesystem incompat bit from bytes that are not
part of the xattr. Severity: HIGH.

**Step 8.4**
Record: Benefit is high for a memory-safety bug on inode load. Risk is
low: 15 lines, existing validator, one handler. The `NODATACOW` /
`NODATASUM` change only drops an in-memory compression flag that
`btrfs_inode_can_compress()` already refuses to honor
(`inode_need_compress()` returns 0). The reviewer explicitly accepted
that. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: real overread of a non-terminated, exact-sized disk buffer; common
inode-read path; fix is the same check the set and inherit paths already
use; 15 lines; maintainer commit and reviewer endorsement of the only
behavior change; buggy code is in v7.3.6 and the upstream fix is not.
Against: trigger is a corrupt or crafted image, not a normal syscall;
overread is a few bytes; inodes that cannot be compressed stop receiving
`BTRFS_INODE_COMPRESS` from a leftover compression xattr.
Unresolved: the Sashiko page did not render the original report body.
The lore mail already contains the bug description used above.

**Step 9.2**
1. Obviously correct and tested? PASS. Same validator as the other
   paths; length checks are in `btrfs_compress_is_valid_type()` and the
   `"no"` / `"none"` comparisons; reviewed and merged upstream.
2. Fixes a real bug that affects users? PASS. Short on-disk compression
   values overread on inode load.
3. Important? PASS. Out-of-bounds read that can also mis-classify the
   compression type. Severity HIGH.
4. Small and contained? PASS. +15 lines, one function, one file.
5. No new features or APIs? PASS. It refuses values the set path already
   refuses.
6. Applies to this tree? PASS. v7.3.6 context matches; dependencies are
   already present.

**Step 9.3**
Record: No device-ID, quirk, devicetree, build, or documentation
exception. It qualifies as a normal bugfix.

**Step 9.4**
This 7.3.6 tree still loads compression properties from disk without the
length check that set and inherit already perform. The repair is the
existing validator, it applies as written, and the only behavior change
was reviewed as the right outcome.

Verification:
- [Phase 1] Parsed the supplied message and `git log -1` of upstream
  `9616d86bedb5`: Reported-by Sashiko, Link, Reviewed-by Johannes
  Thumshirn, SOB Qu Wenruo and David Sterba. No Fixes: tag.
- [Phase 2] Diff is +15 lines in `inode_prop_iterator()` calling
  `handler->validate()` before `apply()` when `len > 0`.
- [Phase 2] v7.3.6 `iterate_object_props()` uses `kmalloc(data_len)` and
  `read_extent_buffer(..., data_len)`; name buffer is the one that gets
  a trailing NUL.
- [Phase 2] v7.3.6 `prop_compression_apply()` length-checks `"no"` /
  `"none"` only, then `strncmp` of 3 or 4 bytes for lzo/zlib/zstd.
- [Phase 2] v7.3.6 `btrfs_compress_is_valid_type()` continues when `len
  < comp_len` before `strncmp`.
- [Phase 2] v7.3.6 `prop_handlers[]` has one entry, `.validate =
  prop_compression_validate`.
- [Phase 3] `git merge-base --is-ancestor 3dcf96c7b9fe80 v7.3.6` and
  `5548c8c6f55bf0 v7.3.6` both exit 0. Upstream `9616d86bedb5` vs v7.3.6
  exits 1.
- [Phase 3] `git blame -L 314,355 v7.3.6 -- fs/btrfs/props.c` assigns
  the unchecked `strncmp` to `3dcf96c7b9fe80` (2019-03-01).
- [Phase 3] `a0fac8a8efcae` changes only `btrfs_block_rsv_add()` in
  `btrfs_inode_inherit_props()` (`@@ -440`).
- [Phase 4] `b4 dig -c 9616d86bedb5` and `-a`: single v1 at the msgid
  above. `b4 dig -m` review: Johannes Thumshirn, “correct thing to do
  either way”, Reviewed-by.
- [Phase 4] `b4 dig -w`: To linux-btrfs, Cc Sashiko.
- [Phase 4] WebFetch of the Sashiko URL returned the site description;
  bug-body details are UNVERIFIED beyond the lore text.
- [Phase 4] lore stable search did not show a dedicated thread for this
  patch.
- [Phase 5] `btrfs_load_inode_props()` caller is
  `btrfs_read_locked_inode()` (`fs/btrfs/inode.c` around the xattr
  slot). `btrfs_xattr_handler_set_prop()` calls `btrfs_validate_prop()`
  before `btrfs_set_prop()`.
- [Phase 5] `inode_need_compress()` returns 0 when
  `btrfs_inode_can_compress()` is false (`NODATACOW`, `NODATASUM`, or
  data-reloc root).
- [Phase 6] `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
  Makefile is 7.3.6. v7.3.6 `inode_prop_iterator()` matches the pre-
  patch code.
- [Phase 8] Failure mode is a 1–3 byte read past a `kmalloc(data_len)`
  buffer on inode load. Severity HIGH.

**YES**

 fs/btrfs/props.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/btrfs/props.c b/fs/btrfs/props.c
index bb77d46376d4b..5f706fe73127f 100644
--- a/fs/btrfs/props.c
+++ b/fs/btrfs/props.c
@@ -273,6 +273,21 @@ static void inode_prop_iterator(void *ctx,
 	struct btrfs_root *root = BTRFS_I(inode)->root;
 	int ret;
 
+	/*
+	 * The value comes from disk and is not trustworthy, nor NUL terminated.
+	 * An empty value is valid and just resets the property to defaults.
+	 */
+	if (len > 0) {
+		ret = handler->validate(BTRFS_I(inode), value, len);
+		if (unlikely(ret)) {
+			btrfs_warn(root->fs_info,
+				   "invalid prop %s for ino %llu (root %llu): %d",
+				   handler->xattr_name, btrfs_ino(BTRFS_I(inode)),
+				   btrfs_root_id(root), ret);
+			return;
+		}
+	}
+
 	ret = handler->apply(BTRFS_I(inode), value, len);
 	if (unlikely(ret))
 		btrfs_warn(root->fs_info,
-- 
2.53.0

