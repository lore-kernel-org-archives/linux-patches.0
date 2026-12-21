Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874057;
	b=QnF4oS8OvUyHBoLH9o4Ft0gi/tChYLeWgKwTInGGiU/Kc3hWa4kKkNwKtrwV2qTSEnJp
	 pE1xcC53gtdKjy31ZC6gz7jjm3Kzchb2epDbADNs4YM1qL0wud6QG1d6Ai31L7KOJcfNL
	 y563BG1sTs57LhKsx05NRK9w4kf+N+91BUbxNiBWjw/RuZT50RvUjGq6kGpLAUYTiDQPz
	 OnphBcs7ulik4xfx4T6TUn0XITZMmQCC4MOXz1edUE4siNTUlToVK5bbEz/uNowt6FcZR
	 v5XyjKQNelWXHjXe5oDJe1YSbMG6ZFIu39MbbS6VSR6rSDYzlZXOHLgrorImzawISog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WV3KdxKoCO08BqUGi+xR7yY/a1zcXlE64GDXY3UDbDQ=;
	b=iv0cy/r6L5zlZVgd6+LbfNyJEjl1U/jwcCxZDihF0eOrW/yq6x8f7Apn+81/bvzDmLv3
	 cHM8YIJJZ6vwENoSiPR4qy1j6XSscP9Pnn5k70pn9MOs/NP+Oj0D0LQxa/PomlbfPVceB
	 xdoyYHVXzuwIA2LHGucm+pKf2Ln/K4TKUC6WpqJQaDbisGBG+aymD4IdJwiaCzCGEb1hL
	 D1vwqRQ1Q3JSXiETjuDB+gv3yEnVhLTj6/5DQDl4h6Apvj+1tV//J6x1Tej3ml/4wSuwI
	 ekVrXR03Hju3nYPY6FK+hru0IiFNaV9+JHdSe1XA2ZbAPz81U8xHNEl8TL9pCODhKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmQl08Dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C658F607688E;
	Mon, 21 Dec 2026 17:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmQl08Dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF2F1F000D9;
	Mon, 21 Dec 2026 17:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874057;
	bh=WV3KdxKoCO08BqUGi+xR7yY/a1zcXlE64GDXY3UDbDQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LmQl08DcP6dkucFx55UwA/+OkNjavzkFhQM6u1U4Ytx3jioFG6QrvxViGB+K9g83w
	 qwjLGI8eTawtfSZ1Cr86eNZjuXQtHhN80lRIfms7vE2Ll8cosTDSPmqfFyPEhkkf73
	 Gh6Sc1A3iXR+dJ8Q6lOFDqREQIuB91vWLhpKS6bhOqtv4jIPuIFNU25wJSjyEjFt1U
	 a7f+gs76E5b1l5pn8UB7hm1YiJFHwlDXpF2ZFp0HDtM7JliteZ5iGUJhPepP87uPSj
	 B/AOZSaxuDqqCho7Mrbq4noi6SluIQ812KeiHalxzliYJlSlvt9p9bBwaKBUiQS0YX
	 fEAEnMWvM8dYA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Matthias Goergens <matthias.goergens@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] isofs: bound empty directory blocks in isofs_read_level3_size()
Date: Mon, 21 Dec 2026 11:56:11 -0500
Message-ID: <20261221171316.1184659-456-sashal@kernel.org>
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

From: Matthias Goergens <matthias.goergens@gmail.com>

[ Upstream commit a7378b68f816103c68406e6fde71a1afab7224bd ]

isofs_read_level3_size() walks the sections of a level-3 (multi-extent)
directory record and, on a zero length byte, moves on to the next
block with no limit.  A crafted image can put a long run of empty
blocks between two sections of a multi-extent file, and the walk reads
every one of them before it gives up, all the way to the end of the
device if it has to.

Real discs do have trailing empty directory blocks, written by tools
such as Easy CD Creator and Nero, but always at the end of the
directory, never between two sections of a multi-extent record, so
they do not exercise this path [1].

Jan Kara suggested treating an empty block like a section: count it
towards the existing 100-section limit rather than adding a separate
one [2].  Do that: both the section count and the empty-block count
are checked against their combined total, so neither one alone can
reach 100 while the other keeps growing.  Only a zero length byte at
the start of a block counts as an empty block; the same byte later in
a block still just ends that block's records, as it does today, and
is not counted.

Hui Peng's earlier patch for this function added its own, separate
limit on the number of empty blocks [3]; this uses the combined limit
Jan suggested instead.

Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>

[1] https://lore.kernel.org/all/20260925043804.2091174-1-matthias.goergens@gmail.com/
[2] https://lore.kernel.org/all/cmlro2xzle2aa7ebflvxhbcv74mea7p6qvxhin6egpdvyzyuxh@s45tpgxdal3n/
[3] https://lore.kernel.org/all/20260919222553.3792320-1-benquike@gmail.com/

Link: https://patch.msgid.link/20260926083517.556576-1-matthias.goergens@gmail.com
Signed-off-by: Jan Kara <jack@suse.cz>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# isofs: bound empty directory blocks in isofs_read_level3_size():
backport review for v7.3.6

**Short answer:** yes, take it, but only together with 6e69419ca6a4b
("isofs: validate directory records in isofs_read_level3_size()"). That
earlier commit is not in this tree, and on its own the fix does not
apply.

- **The bug:** this tree has the same unbounded walk over empty blocks
  as mainline, and the code dates back to Linux-2.6.12-rc2.
- **The fix:** 9 lines added, 3 removed, in one function. The isofs
  maintainer applied it and it was tested against real discs.
- **Applying it:** 6e69419ca6a4b applies cleanly here, and the fix then
  applies cleanly on top. I checked that the resulting function is byte-
  for-byte the upstream version.
- **The prerequisite:** 6e69419ca6a4b is a fix in its own right, for
  out-of-bounds reads found by a fuzzer with ASan in this same function.
  It is not queued for 7.3 today.

The dependency is textual only: the counting logic would also work on
the old loop. Without 6e69419ca6a4b the verdict should be NO.

## Phase 1: Commit message
- **1.1 Subject.** Subsystem `isofs:`, verb "bound". It adds a limit to
  a walk that had none, so it is a hardening fix.
- **1.2 Tags.** Suggested-by: Jan Kara, the isofs/fs maintainer. Author
  Matthias Goergens signed off, and Jan signed off on applying it. One
  patch.msgid Link and three lore references. There is no Reported-by,
  Fixes: or Cc: stable.
- **1.3 Body.** A crafted multi-extent file can place a long run of
  empty directory blocks between two of its sections. On a zero length
  byte the loop moves to the next block with no limit, so it can read
  every block up to the end of the device. Real discs (Easy CD Creator,
  Nero) only have empty blocks at the end of a directory, never between
  sections. The fix counts empty blocks toward the existing limit of 100
  sections.
- **1.4 Hidden fix?** No. It says plainly that it bounds a walk a
  crafted image can drive.

## Phase 2: The diff
- **2.1 Scope.** One file, `fs/isofs/inode.c`, +9/−3, all in
  `isofs_read_level3_size()`.
- **2.2 What changes, hunk by hunk:**
  - A new `int empty_blocks = 0`.
  - In the "move on to the next block" branch, a zero byte at `offset ==
    0` (a wholly empty block) increments `empty_blocks`. If
    `empty_blocks + i > 100` the walk stops at `out_toomany`.
  - The section check becomes `i + empty_blocks > 100`.
  - The printk text changes.
- **2.3 Bug type.** A missing bound in a loop driven by data on disk.
  The result is wasted I/O and CPU (a denial of service by crafted
  image), not memory corruption. The walk does end at the device's end,
  because `sb_bread()` then returns NULL and the function exits with
  -EIO.
- **2.4 Fix quality.**
  - Small and easy to check by reading.
  - `i` still counts only sections, so the `i == 1` code that records
    where the next section starts behaves as before. The author spelled
    this out on the list.
  - A zero byte in the middle of a block (padding at the end of that
    block's records) is not counted.
  - Regression risk is very low. Only images with more than 100 sections
    plus empty blocks are affected, and those are already treated as
    bogus.

## Phase 3: Git history
- **3.1 Blame.** The `de_len == 0` move to the next block, and the loop,
  come from `1da177e4c3f41` (Linux-2.6.12-rc2). The `i > 100` check
  comes from `9eb7f2c67c41d2` (2005). So the bug is present here and is
  ancient.
- **3.2 Fixes: tag.** There is none. A competing v2 by Hui Peng used
  `Fixes: 1da177e4c3f4` with Cc: stable, which matches what blame shows.
- **3.3 Related commits.** Upstream order in v7.4-rc1:
  1. `6e69419ca6a4b` validate records (the prerequisite).
  2. `a7378b68f8161` this fix.
  3. `595373206d0c0` Jan's follow-up, "Simplify
     isofs_read_level3_size()".

  The follow-up is cleanup only and fixes nothing. In this tree,
`e2ee4078ec58d`, `b2eb2e2886042`, `883b776abe48f` and `f4ec089b0508c`
(backported from b8253bcf92d63) are already present. `pending-7.3` also
carries "isofs: handle Rock Ridge long-form dates before 1900". So 7.3.y
is already taking the same isofs hardening work.
- **3.4 Author.** Matthias Goergens wrote this series of isofs hardening
  fixes in v7.4, including `b8253bcf92d63`, which is already backported
  here. The maintainer, Jan Kara, reviewed it and applied it.
- **3.5 Dependencies.** The patch does **not** apply to v7.3.6 by
  itself: `git apply --check` fails at `inode.c:1175`. Its context (the
  `offset >= bufsize || de->length[0] == 0` test, the
  `isofs_dir_record_valid()` call, and the removed `tmpde` code) comes
  from `6e69419ca6a4b`. That commit applies cleanly here, and the fix
  then applies cleanly on top. The helper `isofs_dir_record_valid()` is
  already in this tree, in `namei.c` and declared in `isofs.h`.

## Phase 4: Mailing list
- **4.1 Original submission.** b4 dig found it at
  `20260926083517.556576-1-matthias.goergens@gmail.com`. There was one
  version from this author. Jan asked why it doesn't just use `++i`. The
  author answered that the `i == 1` next-section logic needs a separate
  count and showed that the alternative read the wrong bytes. Jan then
  wrote the separate Simplify patch, which the author reviewed and
  tested against 67 images. No NAKs.
- **4.2 Reviewers.** Jan Kara, Christian Brauner, Al Viro, linux-fsdevel
  and LKML were on Cc.
- **4.3 Bug report.** There is no external report. Jan's position in the
  earlier "reject short directory records" thread was to keep skipping
  empty blocks but cap sections plus empty blocks at 100, because "no
  sane disk image should exceed that".
- **4.4 Competing patch.** Hui Peng's v2 did the same thing and carried
  `Cc: stable` plus `Fixes: 1da177e4c3f4`. Jan declined it only because
  Matthias's patch was already in his tree.
- **4.5 Stable history.** None found. There is no record of either
  commit in the stable-ai pipeline files or the deps lists.

## Phase 5: Code reach
- The only caller is `isofs_read_inode()` (`inode.c:1359`), when a
  directory record has the multi-extent flag (0x80) set.
- That function runs on every inode load: lookups, iget, and NFS export
  paths. Anyone who can mount an ISO image (loop mount, or desktop auto-
  mount of removable media) can reach it.
- Jan's follow-up commit keeps the same bound, so the pattern carries
  forward upstream.

## Phase 6: This tree
- **6.1** v7.3.6. The buggy loop is present and unchanged since 2.6.12.
- **6.2** The fix needs `6e69419ca6a4b` first, and then applies cleanly.
  After both, `isofs_read_level3_size()` is identical to upstream at
  `a7378b68f8161`.
- **6.3** No equivalent fix is in this tree, and `6e69419ca6a4b` is not
  queued for 7.3.

## Phase 7: Subsystem
- isofs is an important filesystem for parsing untrusted images, though
  peripheral in day-to-day use.
- It is very active right now with fuzzing-driven hardening, and the
  maintainer is engaged.

## Phase 8: Impact and risk
- **8.1 Who is affected:** users who mount ISO9660 images, including
  automatically mounted untrusted media.
- **8.2 Trigger:** a crafted image with a multi-extent file and many
  empty blocks between its sections. Mounting normally needs privilege,
  except where auto-mount applies.
- **8.3 Severity:** medium. Each inode load can read up to the whole
  device, which ties up a task in uninterruptible I/O waits. No memory
  corruption.
- **8.4 Benefit vs risk:** moderate benefit, very low risk. The
  prerequisite brings extra benefit of its own (the out-of-bounds read
  fix).

## Phase 9: Synthesis
**For backporting:**
- Real, very old bug, reachable from a crafted image.
- Maintainer-suggested and maintainer-applied.
- Tested with ASan, UBSan and KASAN, and against real discs.
- Tiny, and leaves the `i == 1` next-section logic unchanged.
- An equivalent patch was nominated for stable.
- 7.3.y is already taking this isofs hardening series.

**Against:**
- It needs `6e69419ca6a4b` to apply.
- The impact is denial of service, not memory corruption.
- Jan did not add Cc: stable.

**Stable rules checklist:**
1. Obviously correct and tested: PASS.
2. Fixes a real bug: PASS.
3. Important issue: PASS, at medium severity (I/O amplification from an
   untrusted image).
4. Small and contained: PASS.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS only with `6e69419ca6a4b` as a
   prerequisite; FAIL standalone.

No exception category applies.

## Verification
- [Phase 1] Read the full upstream commit `a7378b68f8161`: no Fixes:, no
  Cc: stable, Suggested-by Jan Kara.
- [Phase 2] Read the diff: +9/−3 in `isofs_read_level3_size()`; empty
  blocks counted only at `offset == 0`.
- [Phase 3] `git describe HEAD` gives v7.3.6. Blame on the `de_len == 0`
  branch gives `1da177e4c3f41`; the `i > 100` check gives
  `9eb7f2c67c41d2`.
- [Phase 3] `git merge-base --is-ancestor`:
  - `6e69419ca6a4b`, `a7378b68f8161` and `595373206d0c0` are NOT in this
    tree.
  - `e2ee4078ec58d`, `b2eb2e2886042` and `883b776abe48f` ARE in it.
  - `a7378b68f8161` is in v7.4-rc1.
- [Phase 3] `git apply --check` of the fix alone fails at inode.c:1175.
  `6e69419ca6a4b` applies cleanly. Applied in sequence to a copy of the
  file, both apply cleanly, and the resulting function is identical to
  upstream at `a7378b68f8161`.
- [Phase 3] No later commits in fs/isofs carry a Fixes: tag pointing at
  `a7378b68f8161` or `6e69419ca6a4b`.
- [Phase 4] Read the full thread (b4 dig -m) and a lei search on the
  function name (23 messages): Jan's review, the author's `i == 1`
  explanation, Hui Peng's v2 with Cc: stable that Jan declined only as a
  duplicate, Jan's "limit sections + empty blocks to 100" position. No
  NAKs.
- [Phase 5] `git grep`: the only caller is `isofs_read_inode()` at
  `inode.c:1359`, behind the multi-extent flag.
- [Phase 6] `~/stable-queue/queue-7.3` and `pending-7.3` hold only the
  Rock Ridge dates isofs patch; the prerequisite is not queued. No
  records of either commit in the stable-ai pipeline files or the deps
  lists.
- UNVERIFIED: I did not compile the result here. Since the resulting
  function matches upstream byte for byte, and its helper and types
  exist in this tree, a build failure is unlikely.

**YES**

 fs/isofs/inode.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/isofs/inode.c b/fs/isofs/inode.c
index 184350d2e6ad5..e884618c0c535 100644
--- a/fs/isofs/inode.c
+++ b/fs/isofs/inode.c
@@ -1175,6 +1175,7 @@ static int isofs_read_level3_size(struct inode *inode)
 	struct buffer_head *bh = NULL;
 	unsigned long block, offset, block_saved, offset_saved;
 	int i = 0;
+	int empty_blocks = 0;
 	int more_entries = 0;
 	struct iso_inode_info *ei = ISOFS_I(inode);
 
@@ -1202,9 +1203,14 @@ static int isofs_read_level3_size(struct inode *inode)
 
 		/*
 		 * If we are at the end of a block (or at its zero-padded
-		 * tail), move on to the next block.
+		 * tail), move on to the next block.  A zero length byte at
+		 * the start of a block means the whole block is empty;
+		 * count that towards the same limit as sections below, or a
+		 * chain of empty blocks could be walked without bound.
 		 */
 		if (offset >= bufsize || de->length[0] == 0) {
+			if (offset == 0 && ++empty_blocks + i > 100)
+				goto out_toomany;
 			brelse(bh);
 			bh = NULL;
 			++block;
@@ -1233,7 +1239,7 @@ static int isofs_read_level3_size(struct inode *inode)
 		more_entries = de->flags[-high_sierra] & 0x80;
 
 		i++;
-		if (i > 100)
+		if (i + empty_blocks > 100)
 			goto out_toomany;
 	} while (more_entries);
 out:
@@ -1245,7 +1251,7 @@ static int isofs_read_level3_size(struct inode *inode)
 	return -EIO;
 
 out_toomany:
-	printk(KERN_INFO "%s: More than 100 file sections ?!?, aborting...\n"
+	printk(KERN_INFO "%s: More than 100 file sections/empty blocks ?!?, aborting...\n"
 		"isofs_read_level3_size: inode=%llu\n",
 		__func__, inode->i_ino);
 	goto out;
-- 
2.53.0

