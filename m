Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874655;
	b=wbtXq5W4LHW0PPm9tbDHLRsbRWXTZ3lGM8X5XICb/CQq33Nza86mQHKK6nWGkAHYDg4c
	 Mt5pqJLJmjYF9/LNyRcXZNAW+NqBnJlile8DobTI3wOVd7dR/HJLbI2LSjb/1FH9uTIgp
	 HeexpXZyA4xkpafjfE7BLh1g/uPZXd8zX0mat0Sm+Lt0F9Fg/Zl+fXxT4sPMq08wVRHdA
	 YejPGmBGgc+YCMDAKgmQVwBNNCwBBH5czQvyp8oucah4pqRo0T+fcYLzgjO1zYx5EQGPp
	 VGMke+dw+b78ENxLpnk+1UV1o5XRwPvWUexvLUoLO4EUnaABAml3xojP9DDNyo1Tkpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5J4/NG0/b4Pva2Z9/Gk2UTwJRGSPFIxRRC4M/wpal+w=;
	b=cg9luRIDUScxurIue2Ca6y117Y/xwzDYJOZyHuji/7B2GQ10Xk6E67gYQxuKchI6igID
	 QNKnJUfevCrVeSdYNOSYBIvD1BbCAGuWt1tJEygIiw8B8pmCv1c6g/hpsYc6XAQ+WTrTz
	 SWc6AHRCwLIXZy7IHDmZV112mqhk89MTldU8Amph+gO+AqMmaYsJf0kI6G383ETULx7tA
	 XHj9L8lw1MlB7w4o4K7kcnH5hYp6l2iXMUeXC6g4ZsjUl9O9kLt8IuKDKpKTP4e6maaw6
	 QpNw3F5DTsbF/pMkLn5tsPuJLPT3MFeKA82O5SRjgCNCW8THxRpusf4e4rnGvgDBstA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lwkq5uIk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0E16081442;
	Mon, 21 Dec 2026 17:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lwkq5uIk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DF6E1F000DB;
	Mon, 21 Dec 2026 17:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874655;
	bh=5J4/NG0/b4Pva2Z9/Gk2UTwJRGSPFIxRRC4M/wpal+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lwkq5uIkME5cS3tOUOWPiQwLBBkrrgKqXI4Io46VbKFmp3Dc3YTj5vDJEg8QYFDcF
	 yCNVCC7rP6dME14DUmzM26nKE5m5wV/QIRHNx0eTLVQTCOSe7QsKEkwl/ED99t4dC0
	 2Lg+A06gPWxUVs8nDUzRb0cUpbCLLrDemIe4NdYhhCtrfRt5QhQs/XXguQ6qj6VJTI
	 sEKFZupp1bZS2ec5XKR4cRKURX8QyN/HEUxkK/10OT2Bmmv9fCJ3ysMIA7oLk1r2GZ
	 7a0f6ANtZa8dEeCJ8fR/pYSJbnfhO8xOQK0dEWjWcgcDRAqI/uwNprsAWXyLkmny0l
	 lsoIuYFjY4axA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] fs/ntfs3: fix stale attr_b in attr_allocate_frame()
Date: Mon, 21 Dec 2026 12:01:43 -0500
Message-ID: <20261221171316.1184659-788-sashal@kernel.org>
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

[ Upstream commit ea25564bf05743da4f1e56ffe3e99aa8b4fa4d25 ]

ni_insert_nonresident() can create an attribute list and move the base
$DATA attribute to another MFT record, which invalidates attr_b and
mi_b. attr_allocate_frame() kept using the stale pointers afterwards
to update valid_size, writing into a record that no longer holds the
attribute. The same situation is already handled in
attr_data_get_block_locked(), which re-reads the base attribute after
the layout changes.

Look up attr_b again after the insertion, and read valid_size from the
attribute before the layout can change.

While here, flatten the 'if (attr)' block in attr_allocate_frame() by
returning early to ins_ext, and simplify an empty-bodied if in
attr_data_get_block_locked().

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES: backport upstream ea25564bf0574 to this tree (v7.3.6).
It fixes a stale-pointer write that corrupts an MFT record in this tree.
The backport of a1972501ffb15, which came in with 7.3.6, turned that
write from harmless into a real one. The patch applies cleanly and the
patched file builds without warnings.

## Phase 1: Commit message

- **Step 1.1 Record:** Subsystem `fs/ntfs3`; verb "fix". It stops
  `attr_allocate_frame()` from writing through a stale `attr_b`/`mi_b`
  after `ni_insert_nonresident()` changes the MFT record layout.
- **Step 1.2 Record:** The only tag is the author's Signed-off-by:
  Konstantin Komarov, the ntfs3 maintainer. There is no Fixes:,
  Reported-by:, Tested-by:, Reviewed-by:, Link: or Cc: stable.
- **Step 1.3 Record:**
  - **Bug:** `ni_insert_nonresident()` can create an attribute list and
    move the base $DATA attribute. The function then updates
    `valid_size` through the old pointers, "writing into a record that
    no longer holds the attribute".
  - **Symptom:** a write to the wrong place in an MFT record buffer,
    which is then marked dirty and written to disk.
  - **Fix:** read `valid_size` early, and look up `attr_b`/`mi_b` again
    after the insert.
  - **Extras:** it also flattens the `if (attr)` block and simplifies an
    empty-bodied `if`.
- **Step 1.4 Record:** This is an explicit memory-safety fix, not a
  hidden one. The extra changes are cosmetic.

## Phase 2: Diff analysis

- **Step 2.1 Record:** One file, `fs/ntfs3/attrib.c`, +57/−52. It
  touches `attr_data_get_block_locked()` (cosmetic only) and
  `attr_allocate_frame()`. Most of the line count is a re-indent from
  flattening the block.
- **Step 2.2 Record:**
  1. In `attr_data_get_block_locked()`, `if (x) {} else {*len = 0;}`
     becomes `if (!x) *len = 0;`, and `&ni->file.run_da` becomes the
     existing local `run_da`. Behaviour is the same.
  2. `valid_size` is now read from `attr_b` at function entry, while
     `attr_b` is still valid. Nothing between entry and `out:` changes
     `valid_size`.
  3. The `if (attr) {...}` body moves to top level behind `if (!attr)
     goto ins_ext;`. The logic is identical; `alloc` and `evcn` become
     function-scope variables.
  4. After `ni_insert_nonresident()` succeeds, `attr_b`/`mi_b` are
     looked up again. If the lookup fails, it returns `-EINVAL` and
     skips the `valid_size` write.
- **Step 2.3 Record:** Stale pointer (a use-after-move into a live
  buffer), which writes into the wrong field of an MFT record. I
  confirmed both ways the layout changes by reading the code:
  - **No attribute list yet:** `mi_insert_attr()` refuses a second
    unnamed $DATA in the same record (`!diff && !is_attr_indexed`
    returns NULL). The insert then goes through `ni_ins_attr_ext()`,
    which calls `ni_create_attr_list()`. That function moves the
    trailing attributes out of the base record and inserts ATTR_LIST
    (type 0x20) near the start, shifting everything after it.
  - **Attribute list already exists:** `ni_ins_new_attr()` calls
    `al_add_le()`. That calls `attr_set_size_ex(ATTR_LIST)`, and
    `attr_set_size_res()` then memmoves the rest of the base record
    forward by the growth. If $DATA lives in the base record, it moves,
    typically by `le_size(0)` = 0x20 bytes.
  - **Consequence:** the old `attr_b + 0x38` (`valid_size`) then lands
    on a different field of the moved attribute. I worked this out from
    the code and did not reproduce it.
- **Step 2.4 Record:** The fix is correct and uses the same re-lookup
  pattern the file already uses after `ni_create_attr_list()`. It
  carries low risk. If `ni_insert_nonresident()` itself fails, `attr_b`
  can still be stale, but that is a remaining gap, not a regression.

## Phase 3: Git history

- **Step 3.1 Record:** `git blame` shows the
  `ins_ext`/`ni_insert_nonresident` block and the `out:` `valid_size`
  write come from be71b5cba2e6 ("fs/ntfs3: Add attrib operations",
  v5.15), with small changes in aaab47f204aa (v6.8). Both are in this
  tree.
- **Step 3.2 Record:** There is no Fixes: tag. The related a1972501ffb15
  ("fix valid_size not being updated in attr_allocate_frame()") is in
  this tree as a31891fb27859, first released in v7.3.6. Before it, the
  `out:` path wrote back the value it had just read from the same stale
  address, so nothing changed in memory. Since it, `new_valid` is really
  written to that stale address. In 7.3.6 this stale-pointer bug is
  therefore an active corruption.
- **Step 3.3 Record:** Recent file history includes c16a49677579c
  (backport of ec67e8d61eb40), ea6e4b5031cfd, a31891fb27859 and
  be310476e8868. Nothing that the fix depends on is missing.
- **Step 3.4 Record:** The author is the ntfs3 maintainer. This is patch
  11/11 of the "Bugfix and refactoring" series.
- **Step 3.5 Record:** It only uses existing helpers, including
  `ni_find_attr()` with a NULL `le`, which is supported and used
  elsewhere. `git apply --check` on v7.3.6 succeeds with only line
  offsets. It stands alone.

## Phase 4: Mailing list

- **Step 4.1 Record:** `b4 dig` finds `[PATCH 11/11]` of the series
  `<20261009171704.11379-1-almaz.alexandrovich@paragon-software.com>`
  (2026-10-09). The cover letter says: "The main fix is 11:
  attr_allocate_frame() kept using a stale attr_b after
  ni_insert_nonresident() moved the base attribute". The saved thread
  holds 12 messages: the cover letter and 11 patches, with no replies,
  NAKs or later versions.
- **Step 4.2 Record:** The series was posted on the ntfs3 list by the
  maintainer.
- **Step 4.3 Record:** No bug report is linked.
- **Step 4.4 Record:** The other patches in the series touch other
  functions and this patch does not depend on them, since it applies
  cleanly.
- **Step 4.5 Record:** A lei search turned up no stable discussion. The
  only hit was the 7.3.6 announcement diff, which is unrelated.

## Phase 5: Semantic analysis

- **Step 5.1 Record:** The functions changed are `attr_allocate_frame()`
  (functional fix) and `attr_data_get_block_locked()` (cosmetic only).
- **Step 5.2 Record:** `attr_allocate_frame()` has one caller,
  `ni_write_frame()` (frecord.c:2643). `ni_write_frame()` is called from
  `file.c:1081` and `file.c:1166`, on the write path for compressed
  files.
- **Step 5.3 Record:** The important callees are
  `ni_insert_nonresident()` → `ni_insert_attr()`, then either
  `ni_ins_attr_ext()` → `ni_create_attr_list()`, or `ni_ins_new_attr()`
  → `al_add_le()` → `attr_set_size_res()` (memmove).
- **Step 5.4 Record:** The chain is user `write()` to an LZNT-compressed
  file → `ni_write_frame()` → `attr_allocate_frame()`. When the frame's
  runs no longer fit in the current segment, the code reaches `ins_ext`.
  That happens with fragmented compressed files.
- **Step 5.5 Record:** After its own `ni_insert_nonresident()` call,
  `attr_data_get_block_locked()` does not use `attr_b`, so it does not
  have the same bug.

## Phase 6: This tree (v7.3.6)

- **Step 6.1 Record:** The buggy code is present, identical to the
  patch's pre-image, and includes the a1972501 change that makes the
  write real.
- **Step 6.2 Record:** The patch applies cleanly (offset −10). I applied
  it in a scratch worktree on nvme and built `fs/ntfs3/attrib.o` with
  `W=1`, x86_64 defconfig plus `NTFS3_FS` and `NTFS3_LZX_XPRESS`. It
  built with no warnings, and I removed the worktree afterwards.
- **Step 6.3 Record:** No other fix for this is in the tree. No later
  upstream fix to ea25564bf0574 exists in `origin/master`.

## Phase 7: Subsystem

- **Step 7.1 Record:** `fs/ntfs3`, IMPORTANT tier: the filesystem is
  widely used for NTFS media.
- **Step 7.2 Record:** Very active, with many fixes in 7.4.

## Phase 8: Impact and risk

- **Step 8.1 Record:** Affects ntfs3 users writing to compressed files.
- **Step 8.2 Record:** Triggered by a write that grows a compressed
  frame when the run list needs a new $DATA segment. Any user with write
  access to such a file can trigger it.
- **Step 8.3 Record:** The failure is an 8-byte write at the wrong
  offset in an MFT record, which is then marked dirty, so the on-disk
  metadata is corrupted. Severity: HIGH to CRITICAL.
- **Step 8.4 Record:** High benefit, especially since this tree now
  carries a1972501. Low risk: one function, existing re-lookup pattern,
  and a mechanical re-indent.

## Phase 9: Synthesis

- **Step 9.1 Record:**
  - **For:** real stale-pointer write that corrupts filesystem metadata;
    made live in 7.3.6 by the a1972501 backport; maintainer calls it
    "the main fix"; applies cleanly and builds.
  - **Against:** the cosmetic extras inflate the diff; there is no
    report or reproducer.
  - **Open:** the exact field corrupted depends on layout, and I have
    not reproduced it at runtime.
- **Step 9.2 Record:** Stable rules checklist:
  1. Correct: PASS.
  2. Real bug: PASS.
  3. Important (metadata corruption): PASS.
  4. Small (one function, mostly re-indent): PASS.
  5. No new feature: PASS.
  6. Applies here: PASS.
- **Step 9.3 Record:** No exception category applies (not an ID, quirk,
  DT, build or doc change).
- **Step 9.4 Record:** YES.

## Verification

- [Phase 1] Read the full upstream message of ea25564bf0574 (in
  v7.4-rc1); its only tag is the author's SoB.
- [Phase 2] Read the diff hunk by hunk; the
  `attr_data_get_block_locked()` hunk changes no behaviour.
- [Phase 2] Read `ni_insert_attr()`, `ni_ins_attr_ext()`,
  `ni_create_attr_list()`, `mi_insert_attr()`, `al_add_le()` and
  `attr_set_size_res()`; each path moves or shifts the base record's
  contents.
- [Phase 3] `git blame`: the code comes from be71b5cba2e6 (v5.15) and
  aaab47f204aa (v6.8).
- [Phase 3] a31891fb27859 (backport of a1972501ffb15) is in HEAD, first
  released in v7.3.6; it changed the write from the old value to
  `new_valid`.
- [Phase 3] `git log ea25564bf0574..origin/master -- fs/ntfs3/` shows no
  later fix to this commit.
- [Phase 4] `b4 dig -a` and `-m`: series 11/11, single version, no
  replies; the cover letter calls it the main fix.
- [Phase 4] lei lore search: no stable-list discussion.
- [Phase 5] `grep`: the only caller is `ni_write_frame()`, reached from
  the compressed-write paths in `file.c`.
- [Phase 6] `git describe` gives v7.3.6; `git apply --check` succeeds;
  the targeted `W=1` build of `attrib.o` was clean.
- UNVERIFIED: a runtime reproduction, and exactly which field gets
  overwritten in every layout. The 0x20-byte shift onto `evcn` comes
  from reading the code only.

**YES**

 fs/ntfs3/attrib.c | 109 ++++++++++++++++++++++++----------------------
 1 file changed, 57 insertions(+), 52 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index c87b2ea605496..73ccb4816e691 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1010,11 +1010,8 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 	int step;
 
 again:
-	if (run_lookup_entry_da(run, da ? &ni->file.run_da : NULL, vcn, lcn,
-				len)) {
-	} else {
+	if (!run_lookup_entry_da(run, da ? run_da : NULL, vcn, lcn, len))
 		*len = 0;
-	}
 
 	if (*len) {
 		if (*lcn != SPARSE_LCN || !new)
@@ -1804,7 +1801,7 @@ int attr_allocate_frame(struct ntfs_inode *ni, CLST frame, size_t compr_size,
 	struct ATTR_LIST_ENTRY *le, *le_b;
 	struct mft_inode *mi, *mi_b;
 	CLST svcn, evcn1, next_svcn, len;
-	CLST vcn, end, clst_data;
+	CLST vcn, end, clst_data, alloc, evcn;
 	u64 total_size, valid_size, data_size;
 
 	le_b = NULL;
@@ -1822,6 +1819,7 @@ int attr_allocate_frame(struct ntfs_inode *ni, CLST frame, size_t compr_size,
 	svcn = le64_to_cpu(attr_b->nres.svcn);
 	evcn1 = le64_to_cpu(attr_b->nres.evcn) + 1;
 	data_size = le64_to_cpu(attr_b->nres.data_size);
+	valid_size = le64_to_cpu(attr_b->nres.valid_size);
 
 	if (svcn <= vcn && vcn < evcn1) {
 		attr = attr_b;
@@ -1941,63 +1939,63 @@ int attr_allocate_frame(struct ntfs_inode *ni, CLST frame, size_t compr_size,
 	attr = ni_find_attr(ni, attr, &le, ATTR_DATA, ni->file.ads.name,
 			    ni->file.ads.len, &svcn, &mi);
 
-	if (attr) {
-		CLST alloc = bytes_to_cluster(
-			sbi, le64_to_cpu(attr_b->nres.alloc_size));
-		CLST evcn = le64_to_cpu(attr->nres.evcn);
-
-		if (end < next_svcn)
-			end = next_svcn;
-		while (end > evcn) {
-			/* Remove segment [svcn : evcn). */
-			mi_remove_attr(NULL, mi, attr);
-
-			if (!al_remove_le(ni, le)) {
-				err = -EINVAL;
-				goto out;
-			}
+	if (!attr)
+		goto ins_ext;
 
-			if (evcn + 1 >= alloc) {
-				/* Last attribute segment. */
-				evcn1 = evcn + 1;
-				goto ins_ext;
-			}
+	alloc = bytes_to_cluster(sbi, le64_to_cpu(attr_b->nres.alloc_size));
+	evcn = le64_to_cpu(attr->nres.evcn);
 
-			if (ni_load_mi(ni, le, &mi)) {
-				attr = NULL;
-				goto out;
-			}
+	if (end < next_svcn)
+		end = next_svcn;
+	while (end > evcn) {
+		/* Remove segment [svcn : evcn). */
+		mi_remove_attr(NULL, mi, attr);
 
-			attr = mi_find_attr(ni, mi, NULL, ATTR_DATA,
-					    ni->file.ads.name, ni->file.ads.len,
-					    &le->id);
-			if (!attr) {
-				err = -EINVAL;
-				goto out;
-			}
-			svcn = le64_to_cpu(attr->nres.svcn);
-			evcn = le64_to_cpu(attr->nres.evcn);
+		if (!al_remove_le(ni, le)) {
+			err = -EINVAL;
+			goto out;
 		}
 
-		if (end < svcn)
-			end = svcn;
+		if (evcn + 1 >= alloc) {
+			/* Last attribute segment. */
+			evcn1 = evcn + 1;
+			goto ins_ext;
+		}
 
-		err = attr_load_runs(attr, ni, run, &end);
-		if (err)
+		if (ni_load_mi(ni, le, &mi)) {
+			attr = NULL;
 			goto out;
+		}
 
-		evcn1 = evcn + 1;
-		attr->nres.svcn = cpu_to_le64(next_svcn);
-		err = mi_pack_runs(mi, attr, run, evcn1 - next_svcn);
-		if (err)
+		attr = mi_find_attr(ni, mi, NULL, ATTR_DATA, ni->file.ads.name,
+				    ni->file.ads.len, &le->id);
+		if (!attr) {
+			err = -EINVAL;
 			goto out;
+		}
+		svcn = le64_to_cpu(attr->nres.svcn);
+		evcn = le64_to_cpu(attr->nres.evcn);
+	}
 
-		le->vcn = cpu_to_le64(next_svcn);
-		ni->attr_list.dirty = true;
-		mi->dirty = true;
+	if (end < svcn)
+		end = svcn;
+
+	err = attr_load_runs(attr, ni, run, &end);
+	if (err)
+		goto out;
+
+	evcn1 = evcn + 1;
+	attr->nres.svcn = cpu_to_le64(next_svcn);
+	err = mi_pack_runs(mi, attr, run, evcn1 - next_svcn);
+	if (err)
+		goto out;
+
+	le->vcn = cpu_to_le64(next_svcn);
+	ni->attr_list.dirty = true;
+	mi->dirty = true;
+
+	next_svcn = le64_to_cpu(attr->nres.evcn) + 1;
 
-		next_svcn = le64_to_cpu(attr->nres.evcn) + 1;
-	}
 ins_ext:
 	if (evcn1 > next_svcn) {
 		err = ni_insert_nonresident(ni, ATTR_DATA, ni->file.ads.name,
@@ -2006,6 +2004,14 @@ int attr_allocate_frame(struct ntfs_inode *ni, CLST frame, size_t compr_size,
 					    &attr, &mi, NULL);
 		if (err)
 			goto out;
+		/* Layout of records is changed. */
+		attr_b = ni_find_attr(ni, NULL, NULL, ATTR_DATA,
+				      ni->file.ads.name, ni->file.ads.len, NULL,
+				      &mi_b);
+		if (!attr_b) {
+			err = -EINVAL;
+			goto out;
+		}
 	}
 ok:
 	run_truncate_around(run, vcn);
@@ -2014,7 +2020,6 @@ int attr_allocate_frame(struct ntfs_inode *ni, CLST frame, size_t compr_size,
 		if (new_valid > data_size)
 			new_valid = data_size;
 
-		valid_size = le64_to_cpu(attr_b->nres.valid_size);
 		if (new_valid != valid_size) {
 			attr_b->nres.valid_size = cpu_to_le64(new_valid);
 			mi_b->dirty = true;
-- 
2.53.0

