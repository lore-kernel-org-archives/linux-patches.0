Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873598;
	b=QFuQHmxxTELsxKlvFd1KmNMh5N+MQLC+hATvzPCDJj0QRipMQYziZdWO8KcZooxh5NnO
	 dCGtufAi1xmH+mln8efBunXFKzloxeZf4SkGBLo72YQTtEUYUI3NGSXyH8t3I4BusaW2N
	 oMMqkIYQrAY8ehrlk2hkMJefVpOaAoo23eGC+Pj37yhkCZHFhmtr/jaZPQNeGQJOkhZnK
	 XnmUxy7ZfR9vf0Y4VuPM9355BeuZAgXDXfwAxXhKR0p7Gu0Mxgc9EUmM76DsfUwH7casS
	 MGnMUtRrr+4dukOlyCJoC6YfFUeu2vR1XleaYItLmMuOuu9t5TSd1s3xs8jDD3d2KWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ik6KWqFU/ZUkUuZRGcbbf3v6wH9HHqr3djq0b7SN3n4=;
	b=IekF+bshdHbvAz3ESZXoZvjGcQIPf7H4Fo917ibbu+t6dtgxz4S7g4hdInHw2NIVFlEw
	 RFufvYi2yXAT9O4QrBiGSdFtHYWV4aUTLy92spjCag2nRtDPfVwEfFeVVt6FqZUIpaFHW
	 PpNeTm3b6aew7yGn3F0BN5nV7IrRRJm1+v+/yxn3fKpjwoBkpqbsg3HsZuFbcHv2+PmDm
	 nca9Ez6upwd52uTISpcP48dQ+wk/+VX/+K7nKqzHdGi3LYn96fySIDW7e3AzN6laMvR0L
	 9JBsFsz3ycUI+8xIzPW8Nu6TBzCbX4Kk+oCnl96IPoMGkbS0DY3MBIRquCeiGkmEu5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERPBRhRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9C9606DA6F;
	Mon, 21 Dec 2026 17:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERPBRhRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0548B1F000DC;
	Mon, 21 Dec 2026 17:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873597;
	bh=ik6KWqFU/ZUkUuZRGcbbf3v6wH9HHqr3djq0b7SN3n4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ERPBRhRkPFzrWEFW5Fr5tC+K5BVDJX1bgikuBInxUuRoWd5eg6KtHEcNZUMgG8rSh
	 /6+8IVlK1swDSeS8dtAsjrkEvMTJwbo9drVpl7AivHjSYlMUGMyU+HSnZM5G4NiM++
	 2c4nCscP3pFcQ8XtKL8teh4nP2F/L03s+u3Y8FHPiiAvZ2PR1HRCRn+uSFsih5dglp
	 D49L88vAZHqrKwAojTpikNYmk4nOUZlk1VbC+QNnFi83Ux/5iy6Lt5NX/ddCRI5PH4
	 ehMpO1/3pumsoL5sIlYhxVuGuu8XMs+E/R/dmI3fMUZzu6JNIDlsINFJ89RPoPEuok
	 V63bkiX9Q5jCA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ntfs: fix lookup of POSIX names with Windows-invalid characters
Date: Mon, 21 Dec 2026 11:52:11 -0500
Message-ID: <20261221171316.1184659-216-sashal@kernel.org>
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

From: Hyunchul Lee <hyc.lee@gmail.com>

[ Upstream commit 351bdddcc0f1844c123fd65fa89ef816c76a69f4 ]

POSIX FILE_NAME entries may contain characters such as '?' that are
invalid in the Windows namespace. Directory index lookup currently
passes an invalid-character error value to ntfs_collate_names(),
causing lookup and removal of such names to fail with -EINVAL.

Allow callers to disable invalid-character errors when collation is
used for index traversal, and suppress those errors when comparing
POSIX FILE_NAME attributes.

Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. In this tree, a file with `?`,
`*`, `<`, `>` or `"` in its name can be created on a default mount but
then cannot be deleted or renamed. The fix is small, applies cleanly,
and has a real user report and a tester.

## Phase 1: Commit message

**1.1 Subject.** Record: subsystem `ntfs:`; verb "fix"; it fixes lookup
of POSIX names that contain characters Windows doesn't allow.

**1.2 Tags.** Record:
- Author and SoB: Hyunchul Lee, an NTFS co-developer and reviewer of the
  related 71feaa7686fb9.
- Tested-by: Baolin Liu (kylinos).
- SoB: Namjae Jeon, the NTFS maintainer.
- No Fixes:, Reported-by:, Link: or Cc: stable tags.

**1.3 Body.** Record: POSIX FILE_NAME entries can hold `?` and similar
characters. Directory index lookup passes "return an error on invalid
characters" to `ntfs_collate_names()`, so lookup and removal of such
names fail. The user sees failed deletes.

**1.4 Hidden fix?** Record: no, it is an explicit fix.

## Phase 2: Diff analysis

**2.1 Inventory.** Record: 5 files, +33/−22.
- `unistr.c`: `ntfs_collate_names()` and `ntfs_file_compare_values()`.
- `collate.c`: `ntfs_collate_file_name()`.
- `dir.c`: two pairs of calls in `ntfs_lookup_inode_by_name()`.
- `attrib.c`: `ntfs_attr_find()` and `ntfs_external_attr_find()`.
- `ntfs.h`: prototypes.

All changes stay inside the ntfs driver.

**2.2 Hunks.** Record:
- **`unistr.c`:** `int err_val` becomes `bool check_invalid`. When it is
  true the function returns -EINVAL, otherwise it ignores invalid
  characters. `ntfs_file_compare_values()` turns the check off when the
  key is `FILE_NAME_POSIX`.
- **`collate.c`:** -EINVAL becomes true. The return is the same, but
  POSIX keys now collate normally.
- **`dir.c`:**
  - Before: `err_val=1`. Reaching an invalid character returned 1, so
    the loop took "continue" (treated the key as sorting after this
    entry). That walks the B+tree the wrong way and can miss a matching
    entry that sits in a child node.
  - After: names collate by character value.
- **`attrib.c`:** 1 becomes true, so the return changes from 1 to
  -EINVAL. Both are non-zero and not -1, so the caller still does
  "continue". No behaviour change.

**2.3 Mechanism.** Record: logic/correctness bug in collation.
`ntfs_index_lookup()` (`index.c:702-707`) turns -EINVAL from
`ntfs_collate()` into "Collation error. Perhaps a filename contains
invalid characters?" and returns -ERANGE.

**2.4 Quality.** Record: the fix is minimal and easy to check. It only
changes results when the key holds one of the five invalid characters.
Every caller is converted; grep shows no others in this tree. Regression
risk is low.

## Phase 3: Git history

**3.1 Blame.** Record: the collation code comes from 5218cd102aec7 and
1e9ea7e04472d (the ntfs driver revival, first in v7.1). The `index.c`
-ERANGE handling comes from 0a8ac0c1fa0b99. All of it is in v7.3.6.

**3.2 Fixes: tag.** Record: none present. The closely related
71feaa7686fb9 ("ntfs: apply Windows name checks only with
windows_names", v7.3-rc1) is in this tree. It moved the bad-character
check behind the `windows_names` option, so a default mount now accepts
`question?mark`. That makes this collation bug reachable by any user on
a default mount.

**3.3 File history.** Record: the ntfs driver is getting many active
fixes in 7.3.y (for example 08d1c24d04e24 and 5594e147c4831). This
commit is standalone, not part of a series.

**3.4 Author.** Record: the author is a core NTFS developer, and the
patch was applied by the maintainer.

**3.5 Dependencies.** Record: none. `git apply --check` against v7.3.6
succeeds, with line offsets only.

## Phase 4: Mailing list

**4.1 Thread.** Record: `b4 dig` found a single v1 at
https://patch.msgid.link/20260913010236.17541-1-liubaolin12138@163.com,
a 5-message thread.
- Baolin Liu posted the patch on Hyunchul's behalf; it came from GitHub
  issue #87.
- Namjae replied "Applied it to #ntfs-next."
- No NAKs and no stable discussion.

**4.2 Reviewers.** Record: the maintainer (Namjae Jeon) and the ntfs
list were on the thread.

**4.3 Bug report.** Record: GitHub issue #87, a real user report with a
specific filename. The tester ran:
- create, sync, drop caches, look up again, then delete, for
  `question?mark`, `asterisk*mark`, `less<than`, `greater>than`,
  `double"quote` and the issue's filename;
- the same in a 1000-entry directory;
- and checked that neither "Collation error" nor "Delete failed" showed
  up in the log.

**4.4 Related patches.** Record: none needed. 71feaa7686fb9 is already
in this tree.

**4.5 Stable discussion.** Record: none found.

## Phase 5: Code semantics

**5.1 Functions.** Record: `ntfs_collate_names`,
`ntfs_file_compare_values`, `ntfs_collate_file_name`,
`ntfs_lookup_inode_by_name`, `ntfs_attr_find`,
`ntfs_external_attr_find`.

**5.2 Callers.** Record: `ntfs_collate()` → `ntfs_index_lookup()`, which
is used by:
- `ntfs_ie_add()` (create and link);
- `ntfs_index_remove()` (unlink at `namei.c:936`, rename);
- inode writeback (`inode.c:2716`, which updates the index entry's size
  and flags);
- `object_id.c` and `reparse.c`, which use different collation rules and
  are not affected.

**5.3 Callees.** Record: not relevant. Collation is pure computation.

**5.4 Reachability.** Record: reachable by any user through `touch
'a?b'; rm 'a?b'` on a default rw mount. Unlink compares the key against
its own entry, reaches the `?`, and gets -EINVAL, which becomes -ERANGE.
It fails cleanly before `ntfs_attr_record_rm()` (`namei.c:936-938`), so
the file simply can't be removed.

**5.5 Similar patterns.** Record: all callers are covered by the patch.

## Phase 6: Local tree

**6.1 Code present?** Record: yes. The tree is v7.3.6; the buggy code
has been here since v7.1 and is reachable by default since 71feaa7686fb9
(v7.3-rc1).

**6.2 Backport difficulty.** Record: clean apply.

**6.3 Earlier fix here?** Record: no. 351bdddcc0f18 is not an ancestor
of HEAD, and I found no follow-up fix up to v7.4-rc5.

## Phase 7: Subsystem

**7.1** Record: fs/ntfs, IMPORTANT (a filesystem, data-access level).

**7.2** Record: very active, with many fixes flowing to 7.3.y.

## Phase 8: Impact and risk

**8.1 Affected users.** Record: ntfs users, specifically files with
`"*<>?` in their names (created by this driver or by ntfs-3g).

**8.2 Trigger.** Record: deterministic, and an unprivileged user can
trigger it on a writable mount.

**8.3 Failure mode.** Record:
- the file can't be deleted or renamed (-ERANGE plus a kernel error
  message);
- lookups in large directories can miss the file;
- inode writeback silently fails to update the directory index entry.

Severity is MEDIUM-HIGH: a functional filesystem failure, not a crash.

**8.4 Ratio.** Record: benefit is medium-high, risk is low (about 55
lines, mechanical, only changes the invalid-character case). Favourable.

## Phase 9: Synthesis

**9.1 Evidence.**
- For: real user report, Tested-by with a full reproducer, applied by
  the maintainer, clean apply, small and contained. The bug is reachable
  on a default mount in this tree because of 71feaa7686fb9.
- Against: not a crash or corruption; no Cc: stable.
- Unresolved: I did not build the tree with the patch applied.

**9.2 Stable rules.**

| Rule | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Tested-by with full reproducer |
| Real bug | PASS | GitHub #87 |
| Important | PASS | files can't be deleted or renamed, writeback fails
|
| Small | PASS | +33/−22 |
| No new features | PASS | |
| Applies to this tree | PASS | clean apply |

**9.3 Exception category.** Record: none applies.

## Verification
- [Phase 1] Read the upstream commit 351bdddcc0f18 (v7.4-rc1) with `git
  show`: tags as listed above.
- [Phase 2] Read `unistr.c`, `collate.c` and `index.c:680-740` in the
  local tree: confirmed -EINVAL leads to -ERANGE in
  `ntfs_index_lookup()`, and that `dir.c` passes 1 and `attrib.c` treats
  any non -1 value as "continue".
- [Phase 3] `git blame`: code from 5218cd102aec7 and 1e9ea7e04472d (in
  v7.1, not in v7.0); 71feaa7686fb9 is in this tree and moved the bad-
  character check behind `windows_names`.
- [Phase 3] `git apply --check` on v7.3.6: clean, offsets only.
- [Phase 4] `b4 dig -a` found a single v1; read the `-m` mbox: tester's
  procedure, "Applied it to #ntfs-next", no objections.
- [Phase 5] Grepped callers: `ntfs_ie_add`, `ntfs_index_remove`
  (`namei.c:936`), `inode.c:2716`; unlink fails before modifying the
  record.
- [Phase 6] `git describe` gives v7.3.6; the fix is not an ancestor of
  HEAD; no follow-ups found up to v7.4-rc5.
- UNVERIFIED: no compile test of the patched tree (the signature change
  converts every caller found by grep).
- UNVERIFIED: GitHub issue #87 itself was not fetched; I relied on the
  tester's summary in the thread.

**YES**

 fs/ntfs/attrib.c  |  8 ++++----
 fs/ntfs/collate.c |  6 +++---
 fs/ntfs/dir.c     |  8 ++++----
 fs/ntfs/ntfs.h    |  4 ++--
 fs/ntfs/unistr.c  | 29 ++++++++++++++++++++---------
 5 files changed, 33 insertions(+), 22 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 12444cbf34916..900ff1e52acef 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -949,7 +949,7 @@ static int ntfs_attr_find(const __le32 type, const __le16 *name,
 
 				rc = ntfs_collate_names(name, name_len,
 						(__le16 *)((u8 *)a + le16_to_cpu(a->name_offset)),
-						a->name_length, 1, IGNORE_CASE,
+						a->name_length, true, IGNORE_CASE,
 						upcase, upcase_len);
 				/*
 				 * If @name collates before a->name, there is no
@@ -962,7 +962,7 @@ static int ntfs_attr_find(const __le32 type, const __le16 *name,
 					continue;
 				rc = ntfs_collate_names(name, name_len,
 						(__le16 *)((u8 *)a + le16_to_cpu(a->name_offset)),
-						a->name_length, 1, CASE_SENSITIVE,
+						a->name_length, true, CASE_SENSITIVE,
 						upcase, upcase_len);
 				if (rc == -1)
 					return -ENOENT;
@@ -1353,7 +1353,7 @@ static int ntfs_external_attr_find(const __le32 type,
 			register int rc;
 
 			rc = ntfs_collate_names(name, name_len, al_name,
-					al_name_len, 1, IGNORE_CASE,
+					al_name_len, true, IGNORE_CASE,
 					vol->upcase, vol->upcase_len);
 			/*
 			 * If @name collates before al_name, there is no
@@ -1366,7 +1366,7 @@ static int ntfs_external_attr_find(const __le32 type,
 				continue;
 
 			rc = ntfs_collate_names(name, name_len, al_name,
-					al_name_len, 1, CASE_SENSITIVE,
+					al_name_len, true, CASE_SENSITIVE,
 					vol->upcase, vol->upcase_len);
 			if (rc == -1)
 				goto not_found;
diff --git a/fs/ntfs/collate.c b/fs/ntfs/collate.c
index 744fdfd7bf585..5417288c58256 100644
--- a/fs/ntfs/collate.c
+++ b/fs/ntfs/collate.c
@@ -100,11 +100,11 @@ static int ntfs_collate_file_name(struct ntfs_volume *vol,
 {
 	int rc;
 
-	rc = ntfs_file_compare_values(data1, data2, -EINVAL,
-			IGNORE_CASE, vol->upcase, vol->upcase_len);
+	rc = ntfs_file_compare_values(data1, data2,
+				      true, IGNORE_CASE, vol->upcase, vol->upcase_len);
 	if (!rc)
 		rc = ntfs_file_compare_values(data1, data2,
-			-EINVAL, CASE_SENSITIVE, vol->upcase, vol->upcase_len);
+			true, CASE_SENSITIVE, vol->upcase, vol->upcase_len);
 	return rc;
 }
 
diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 95a07d091f037..edc72244043ed 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -238,7 +238,7 @@ u64 ntfs_lookup_inode_by_name(struct ntfs_inode *dir_ni, const __le16 *uname,
 		 */
 		rc = ntfs_collate_names(uname, uname_len,
 				(__le16 *)&ie->key.file_name.file_name,
-				ie->key.file_name.file_name_length, 1,
+				ie->key.file_name.file_name_length, false,
 				IGNORE_CASE, vol->upcase, vol->upcase_len);
 		/*
 		 * If uname collates before the name of the current entry, there
@@ -257,7 +257,7 @@ u64 ntfs_lookup_inode_by_name(struct ntfs_inode *dir_ni, const __le16 *uname,
 		 */
 		rc = ntfs_collate_names(uname, uname_len,
 				(__le16 *)&ie->key.file_name.file_name,
-				ie->key.file_name.file_name_length, 1,
+				ie->key.file_name.file_name_length, false,
 				CASE_SENSITIVE, vol->upcase, vol->upcase_len);
 		if (rc == -1)
 			break;
@@ -495,7 +495,7 @@ u64 ntfs_lookup_inode_by_name(struct ntfs_inode *dir_ni, const __le16 *uname,
 		 */
 		rc = ntfs_collate_names(uname, uname_len,
 				(__le16 *)&ie->key.file_name.file_name,
-				ie->key.file_name.file_name_length, 1,
+				ie->key.file_name.file_name_length, false,
 				IGNORE_CASE, vol->upcase, vol->upcase_len);
 		/*
 		 * If uname collates before the name of the current entry, there
@@ -514,7 +514,7 @@ u64 ntfs_lookup_inode_by_name(struct ntfs_inode *dir_ni, const __le16 *uname,
 		 */
 		rc = ntfs_collate_names(uname, uname_len,
 				(__le16 *)&ie->key.file_name.file_name,
-				ie->key.file_name.file_name_length, 1,
+				ie->key.file_name.file_name_length, false,
 				CASE_SENSITIVE, vol->upcase, vol->upcase_len);
 		if (rc == -1)
 			break;
diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
index dcf827dae79a4..dda29707315fc 100644
--- a/fs/ntfs/ntfs.h
+++ b/fs/ntfs/ntfs.h
@@ -235,14 +235,14 @@ bool ntfs_are_names_equal(const __le16 *s1, size_t s1_len,
 		const __le16 *upcase, const u32 upcase_size);
 int ntfs_collate_names(const __le16 *name1, const u32 name1_len,
 		const __le16 *name2, const u32 name2_len,
-		const int err_val, const u32 ic,
+		const bool check_invalid, const u32 ic,
 		const __le16 *upcase, const u32 upcase_len);
 int ntfs_ucsncmp(const __le16 *s1, const __le16 *s2, size_t n);
 int ntfs_ucsncasecmp(const __le16 *s1, const __le16 *s2, size_t n,
 		const __le16 *upcase, const u32 upcase_size);
 int ntfs_file_compare_values(const struct file_name_attr *file_name_attr1,
 		const struct file_name_attr *file_name_attr2,
-		const int err_val, const u32 ic,
+		const bool check_invalid, const u32 ic,
 		const __le16 *upcase, const u32 upcase_len);
 int ntfs_nlstoucs(const struct ntfs_volume *vol, const char *ins,
 		const int ins_len, __le16 **outs, int max_name_len);
diff --git a/fs/ntfs/unistr.c b/fs/ntfs/unistr.c
index 7f11a2825527f..733bd6fe8599d 100644
--- a/fs/ntfs/unistr.c
+++ b/fs/ntfs/unistr.c
@@ -64,7 +64,8 @@ bool ntfs_are_names_equal(const __le16 *s1, size_t s1_len,
  * @name1_len:	first Unicode name length
  * @name2:	second Unicode name to compare
  * @name2_len:	second Unicode name length
- * @err_val:	if @name1 contains an invalid character return this value
+ * @check_invalid:	if true and @name1 contains an invalid character,
+ *			return -EINVAL
  * @ic:		either CASE_SENSITIVE or IGNORE_CASE
  * @upcase:	upcase table (ignored if @ic is CASE_SENSITIVE)
  * @upcase_len:	upcase table size (ignored if @ic is CASE_SENSITIVE)
@@ -74,13 +75,14 @@ bool ntfs_are_names_equal(const __le16 *s1, size_t s1_len,
  *  -1 if the first name collates before the second one,
  *   0 if the names match,
  *   1 if the second name collates before the first one, or
- * @err_val if an invalid character is found in @name1 during the comparison.
+ * -EINVAL if @check_invalid is true and an invalid character is found in
+ * @name1 during the comparison.
  *
  * The following characters are considered invalid: '"', '*', '<', '>' and '?'.
  */
 int ntfs_collate_names(const __le16 *name1, const u32 name1_len,
 		const __le16 *name2, const u32 name2_len,
-		const int err_val, const u32 ic,
+		const bool check_invalid, const u32 ic,
 		const __le16 *upcase, const u32 upcase_len)
 {
 	u32 cnt, min_len;
@@ -98,8 +100,8 @@ int ntfs_collate_names(const __le16 *name1, const u32 name1_len,
 			if (c2 < upcase_len)
 				c2 = le16_to_cpu(upcase[c2]);
 		}
-		if (c1 < 64 && legal_ansi_char_array[c1] & 8)
-			return err_val;
+		if (check_invalid && c1 < 64 && legal_ansi_char_array[c1] & 8)
+			return -EINVAL;
 		if (c1 < c2)
 			return -1;
 		if (c1 > c2)
@@ -111,8 +113,8 @@ int ntfs_collate_names(const __le16 *name1, const u32 name1_len,
 		return 0;
 	/* name1_len > name2_len */
 	c1 = le16_to_cpu(*name1);
-	if (c1 < 64 && legal_ansi_char_array[c1] & 8)
-		return err_val;
+	if (check_invalid && c1 < 64 && legal_ansi_char_array[c1] & 8)
+		return -EINVAL;
 	return 1;
 }
 
@@ -191,14 +193,23 @@ int ntfs_ucsncasecmp(const __le16 *s1, const __le16 *s2, size_t n,
 
 int ntfs_file_compare_values(const struct file_name_attr *file_name_attr1,
 		const struct file_name_attr *file_name_attr2,
-		const int err_val, const u32 ic,
+		const bool check_invalid, const u32 ic,
 		const __le16 *upcase, const u32 upcase_len)
 {
+	bool compare_check = check_invalid;
+
+	/*
+	 * POSIX file names may contain characters that are invalid in the
+	 * Windows namespace, so compare them without treating them as errors.
+	 */
+	if (file_name_attr1->file_name_type == FILE_NAME_POSIX)
+		compare_check = false;
+
 	return ntfs_collate_names((__le16 *)&file_name_attr1->file_name,
 			file_name_attr1->file_name_length,
 			(__le16 *)&file_name_attr2->file_name,
 			file_name_attr2->file_name_length,
-			err_val, ic, upcase, upcase_len);
+			compare_check, ic, upcase, upcase_len);
 }
 
 /*
-- 
2.53.0

