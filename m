Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873205;
	b=mRxR1dY8m8GxOKxmfJX+gVglhZ8Et7ohvYH5U9LRYvynwqQXooKt1c2meAM/qd2pG4B6
	 q/vxX22pmsZlDmnOYXw1jetenH9ivCv4WCBQTXFq67p+n6ASAUHWNQkoDc6WiZbyK8X2m
	 qJUnIcbq8uOK2rC4ONSLXBEYbcA6beCY5e0KDc0aq/CMy0LZs/zjrF+4GBB3HVuG3iOsv
	 ACRj5x7f+sGDLl/aYdRcwLDNWr8j68SjIP05GYOELrWn99jF3bP+bTZzi4O+VzLU40Jma
	 ohT53XJrQ0Y05S9p5g68WUO47d6BmaZrzLJcq4kiGLMTU2TH5kZkliIhb4BwXH93ddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8RsEyiCenXuk6hNtBZ/YmTbpMphp+hpDwuwd6tQgAW4=;
	b=p/TDv0Ym5O+PVhVTgCAEXjNBnCNlWUMpCqn3TJiK+4yivLleoA9RedCHhuLNcfZaljlz
	 pZDUFmWic/Qllt14jPLFRtIaikd+Ol6/OeRKxNbTABhfm6sU/cU3IITjP8Si2jqgtMyFL
	 znHFqnHMw1LL1v/XtWnlFulL4v0sBsc3IZzTAHwvvfSreFzZuNP62m5gdAO0Om15kIAO2
	 jdyLBLhHCQRboo8oFhiskfrhF0eJrA5ywsT0phLMlHToyWvTZEHSUBfTR0MakcOeVH/t5
	 MH4FYMtmOHvW6EWz+gWYD7BvZiyq1Uzs3xih52zV+30AsETWNHR+csSlvMDYRfdCkpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQXlIWEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAE4606A697;
	Mon, 21 Dec 2026 17:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQXlIWEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F9AA1F000DA;
	Mon, 21 Dec 2026 17:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873205;
	bh=8RsEyiCenXuk6hNtBZ/YmTbpMphp+hpDwuwd6tQgAW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lQXlIWEFY+v5oBHRxYSOt4uHcb+FdFkfcHdKcPGL4sycaVYw5Eh85IcJSX39wrngz
	 nC87LG9aN0Si/D0Jks3TvV9b57owyovBdH2f+D3eMOWze9zwUUFeWXUYhh8sRxXk9y
	 TwySmMbicLxqnGs9y4RqhFp4XJJiyGjbyaJsRCnv0+7Nw9yK6B1Er3dCPh7ku0HdKs
	 7Im6kMsKVZa1Fg4ApOS8RBnpucVeMGHnBKbFiqojllQZw06cEbJNajVhdThfXsR3Nn
	 qigZHaG2Q2k1LOf4sSYQaOoyRqBpn1fQpv24PNsxehxK4Hs+1C3GPmoMuwWPZUBuLN
	 X96+Fi3kcw7fA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Baolin Liu <liubaolin@kylinos.cn>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ntfs: validate EA chains and link zero-terminated tails
Date: Mon, 21 Dec 2026 11:48:40 -0500
Message-ID: <20261221171316.1184659-5-sashal@kernel.org>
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

From: Baolin Liu <liubaolin@kylinos.cn>

[ Upstream commit 7973cd834dbd01b778c134e264daabfda08c150a ]

A zero next-entry offset terminates an EA list. Appending an entry
without linking the old tail makes the new entry unreachable. Invalid
entries are also treated as missing names, allowing setters to proceed
on corrupt metadata.

Validate the entire chain before modifying it and connect a zero tail to
the append position. Check name terminators and retain the full tail
span when removing an entry. Return EUCLEAN for malformed EA structures
and inconsistent information lengths, preserving that error through the
get, set and list paths. Keep ENOENT for a missing name and translate it
to ENODATA only at the xattr read boundary. Preserve lower-level read
errors.

Reuse the same full-chain validation in ntfs_listxattr(), including
size-only queries, before copying names. Reject malformed lists with
EUCLEAN instead of returning an empty or partial list.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ntfs: validate EA chains and link zero-terminated tails (upstream
7973cd834dbd0), decided for v7.3.6

The verdict is YES, but it's a borderline call. This fixes real data-
integrity bugs in the extended-attribute (EA) code, but it does not fix
a crash or a memory-safety hole. The code was already bounds-checked.
The patch applies cleanly here and compiles without warnings.

## Phase 1: Commit message

**1.1** Subsystem `ntfs:` (the new read-write fs/ntfs driver). The verbs
are "validate" and "link", which means added checks plus a correctness
fix. Record: [ntfs] [validate/link] [stop losing appended EAs and stop
writing on corrupt EA chains]

**1.2** Tags:
- Signed-off-by: Baolin Liu (author)
- Reviewed-by: Hyunchul Lee (ntfs co-maintainer)
- Signed-off-by: Namjae Jeon (maintainer)
- No Fixes:, Reported-by:, Tested-by:, Link: or Cc: stable.

Record: the maintainer reviewed it and the maintainer applied it. There
is no outside report.

**1.3** The message names three problems:
- **Zero tail.** A zero next-entry offset ends the list. Appending a new
  entry without linking the old tail leaves the new entry unreachable.
- **Corrupt entries read as "missing".** Setters therefore go ahead and
  write on top of corrupt metadata.
- **Removal span.** Removing the tail entry keeps only `actual_size`
  bytes instead of the full span.

The fix validates the whole chain before changing it, links a zero tail,
checks the name terminator, and returns EUCLEAN for malformed chains.
Record: the failure modes are silent loss of EA data, more corruption,
and wrong errnos. No affected versions are named.

**1.4** Record: this is a real fix. The "unreachable entry" and "setters
proceed on corrupt metadata" cases are functional bugs, not cleanup.

## Phase 2: Diff analysis

**2.1** One file, `fs/ntfs/ea.c`, +48/−33. Four functions change:
`ntfs_ea_lookup`, `ntfs_get_ea`, `ntfs_set_ea` and `ntfs_listxattr`.
Record: surgical, single file.

**2.2** Hunk by hunk:
- **`ntfs_ea_lookup`:** malformed entries used to `break` and return
  ENOENT. They now return -EUCLEAN, and the function adds a check for
  the name's terminating NUL. A NULL name means "validate only". The
  matched size is now the full span `p_ea_size` instead of `next ? next
  : actual_size`.
- **`ntfs_get_ea`:** EIO becomes EUCLEAN. Only ENOENT is turned into
  ENODATA, so corruption errors reach the caller.
- **`ntfs_set_ea`:** before modifying anything, it validates the whole
  chain (`err != -ENOENT` → bail out). It then walks the chain and sets
  the tail's `next_entry_offset` to `qsize - off` if it was 0. The
  second, named lookup now propagates errors other than ENOENT.
- **`ntfs_listxattr`:** its own checks are replaced by the shared full-
  chain validation, which also runs for size-only queries. The `qsize ==
  0` case still returns 0.

**2.3** Record: logic and correctness bug, with validation added. Two
mechanisms:
- **Zero tail:** with a zero tail, lookups stop at the old tail, so an
  EA appended at `qsize` is never found.
- **Removal:** removing a zero-tail entry that has slack after it left
  bytes that later parse as a bogus entry.

**2.4** The two walk loops use the same offset logic, and validation
guarantees forward progress (each step ≥ `sizeof(ea_attr)`) and stays in
bounds. Zero tails are still accepted on read. Record: good quality, low
regression risk. The new rejections (EUCLEAN) only affect EA lists that
are already malformed.

## Phase 3: Git history

**3.1** Blame on `ntfs_ea_lookup`: fc053f05ca282 ("add reparse and ea
operations", v7.1), plus hardening from c451d34ae1420 (v7.1) and
937282f7d15b5 (v7.2). Record: the bug has been there since v7.1 and is
present in this tree.

**3.2** There is no Fixes: tag. Record: the logic dates to the original
v7.1 import.

**3.3** Upstream file history: patch 01/10 (b3dd259d83801, the presence-
flag fix) touches a different hunk. Patches 03–06 come after this one.
This tree already carries a84122d8770b2 ("propagate EA truncate errors")
and bcc90f9fe12a2 (ACL rollback) from the same group of EA fixes.
Record: standalone. The v3 posting was explicitly a standalone revision
of patch 2.

**3.4** Baolin Liu has several ntfs fixes already in 7.3.y
(b7729ff67ac04, de91dbfce9dd2, 918f33b5f50f2). Record: regular
contributor.

**3.5** No new helpers or APIs are used. The only context drift is
`ntfs_attr_remove()`'s argument count in an untouched line. Record: no
dependencies.

## Phase 4: Mailing list

**4.1**
- `b4 dig -a`: v2 (2026-09-20, 02/10), v3 (a standalone respin of 02),
  then v4 00/10 "ntfs: persist Linux file attributes in an EA". The
  commit matches v4 02/10.
- On v2, Namjae asked that `ntfs_listxattr()` reuse the chain
  validation. v3 did that, and v4 carries it.
- There were no NAKs and no stable nomination.

**4.2** The patch had Namjae's review and Hyunchul's R-b. Namjae applied
the series on 2026-10-12.

**4.3** There is no bug report. The cover letter lists QEMU tests that
covered zero-terminated tails, malformed offsets, name terminators,
value lengths and query lengths.

**4.4** It belongs to a 10-patch series. Patches 1–6 are EA fixes and
7–10 are features ($LINUXFLAGS). This patch does not need the feature
patches.

**4.5** A lore search found only the v2, v3 and v4 threads. There was no
stable discussion.

## Phase 5: Semantic analysis

**5.1** Functions: `ntfs_ea_lookup`, `ntfs_get_ea`, `ntfs_set_ea`,
`ntfs_listxattr`.

**5.2** Callers:
- `ntfs_set_ea()` is reached from `ntfs_ea_set_wsl_inode()`. That is
  called from `ntfs_setattr()`, so every chmod/chown/chgrp writes
  `$LXUID/$LXGID/$LXMOD` (`file.c:367-381`). It is also called from
  inode creation (`namei.c:624`), from `ntfs_setxattr` and from the ACL
  setters.
- `ntfs_get_ea()` is reached from inode load (errors ignored,
  `inode.c:898`), from getxattr and from `ntfs_get_acl`.

**5.3** The callees read and write the $EA and $EA_INFORMATION
attributes.

**5.4** The bug is reachable without privileges. Any file owner can
chmod a file on a mounted NTFS volume whose EA list has a zero tail or
is corrupt (for example a crafted or foreign USB stick). With a zero
tail, the `$LXMOD` written by each chmod is unreachable. The new mode is
lost after reload, and each chmod appends another dead entry until the
size limit returns EFBIG.

In this tree `ntfs_get_acl` is wired only as `.get_acl`; there is no
`.get_inode_acl`. So EUCLEAN from it does not affect permission checks.

**5.5** The `next == 0` tail convention is also handled by ntfs3
(`unpacked_ea_size()`, `fs/ntfs3/xattr.c:24`).

## Phase 6: This tree

**6.1** The tree is v7.3.6, and the buggy code is present unchanged in
`fs/ntfs/ea.c`.

**6.2** `git merge-tree` 3-way gives a clean result. `git apply --check`
also applies cleanly. The resulting diff matches upstream hunk for hunk,
apart from line offsets.

**6.3** No equivalent fix is already in the tree.

## Phase 7: Subsystem

**7.1** Filesystem (fs/ntfs). Record: IMPORTANT tier; it affects users
of NTFS media.

**7.2** Very active: 60+ ntfs fixes have gone into 7.3.y since v7.3.

## Phase 8: Impact and risk

- **8.1 Who is affected:** users of the new ntfs driver
  (`CONFIG_NTFS_FS`).
- **8.2 Trigger:** chmod/chown/setxattr/listxattr on a file whose EA
  list has a zero tail or is malformed. An unprivileged file owner can
  trigger it.
- **8.3 Failure mode:** silent loss of EA metadata (WSL uid/gid/mode,
  user xattrs), further corruption of an already corrupt EA list, and
  inconsistent errnos. Severity MEDIUM, since there is no crash or OOB.
- **8.4 Risk vs. benefit:** moderate benefit, low risk. It is 81 lines
  in one file. Well-formed lists behave the same, and the new rejections
  apply only to already-malformed structures.

## Phase 9: Synthesis

**For:**
- Real EA data-integrity bugs (unreachable appended entries, writes on
  corrupt chains, removal leaving garbage) in code present since v7.1.
- Reviewed by the maintainers and tested against malformed images.
- Self-contained, applies cleanly, builds cleanly.
- Consistent with the many ntfs EA and robustness fixes already taken
  into 7.3.y.

**Against:**
- No crash or memory-safety impact.
- No stable tag.
- Errno changes (EIO/ENODATA → EUCLEAN) on malformed EA lists.
- It comes from a series whose cover letter is about a feature.

**Unresolved:** whether Windows or common tools actually write zero-tail
EA lists on disk.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (QEMU tests with malformed
images) |
| 2. Real bug | PASS |
| 3. Important | PASS, borderline (EA metadata loss and corruption
propagation) |
| 4. Small | PASS (+48/−33, one file) |
| 5. No new features | PASS |
| 6. Applies here | PASS |

**Exception category:** none.

## Verification
- [Phase 1] Read the full commit message of 7973cd834dbd0. Tags: author
  SoB, Hyunchul Lee R-b, Namjae Jeon SoB; no Fixes/Reported-by/Cc
  stable.
- [Phase 2] Read the old code at HEAD (`fs/ntfs/ea.c:48-92, 191-415,
  512-590`). The old lookup turns malformed entries into ENOENT, and the
  old remove path uses `actual_size` for zero tails.
- [Phase 3] `git blame`: the lookup comes from fc053f05ca282 and
  c451d34ae1420 (both in v7.1) and 937282f7d15b5 (v7.2). `merge-base
  --is-ancestor` confirmed those releases.
- [Phase 3] `git describe --contains` and an ancestor check: the commit
  is first in v7.4-rc1.
- [Phase 3] `git show b3dd259d83801`: the presence-flag fix is a
  separate, non-overlapping hunk and not a prerequisite.
- [Phase 4] `b4 dig -a`: v2, v3 and v4 found. Read the v4 cover letter
  and replies, v2 02/10 Namjae's listxattr request, v3 02/10 and the
  author's follow-up. No NAK, no stable nomination.
- [Phase 4] lei search: no stable-list discussion found.
- [Phase 5] Callers checked with grep: `ntfs_setattr` →
  `ntfs_ea_set_wsl_inode` → `ntfs_set_ea` on every chmod/chown
  (`file.c:367-381`). Inode load ignores get errors (`inode.c:898`).
  `.get_acl` only, no `get_inode_acl` (`file.c:1267/1282`,
  `namei.c:1557`).
- [Phase 5] ntfs3 `unpacked_ea_size()` treats size 0 as the computed
  size (`fs/ntfs3/xattr.c:24`).
- [Phase 6] `git merge-tree --merge-base 7973cd834dbd0~1 HEAD
  7973cd834dbd0` merged cleanly. The result diff matches upstream except
  for line offsets, and `git apply --check` passes.
- [Phase 6] Scratch worktree at `~/build` with defconfig plus NTFS_FS
  and NTFS_FS_POSIX_ACL: `make W=1 fs/ntfs/ea.o` gave rc=0 with no
  warnings. The worktree and output dir were removed afterwards.
- [Phase 7] `git log v7.3..HEAD -- fs/ntfs` shows heavy ntfs backport
  activity, including a84122d8770b2 from the same EA fix batch.
- UNVERIFIED: whether Windows or common NTFS writers produce zero-tail
  EA lists on disk. If they don't, the zero-tail case only matters for
  foreign or crafted media.

**YES**

 fs/ntfs/ea.c | 81 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 48 insertions(+), 33 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index a1147725d9596..1def7cfd75d68 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -53,10 +53,13 @@ static int ntfs_ea_lookup(char *ea_buf, s64 ea_buf_size, const char *name,
 	loff_t offset, p_ea_size;
 	unsigned int next;
 
+	if (!ea_buf_size)
+		return -ENOENT;
+
 	offset = 0;
 	do {
 		if (ea_buf_size - offset < sizeof(struct ea_attr))
-			break;
+			return -EUCLEAN;
 
 		p_ea = (const struct ea_attr *)&ea_buf[offset];
 		next = le32_to_cpu(p_ea->next_entry_offset);
@@ -64,31 +67,31 @@ static int ntfs_ea_lookup(char *ea_buf, s64 ea_buf_size, const char *name,
 
 		if (p_ea_size < sizeof(struct ea_attr) ||
 		    offset + p_ea_size > ea_buf_size)
-			break;
+			return -EUCLEAN;
 
 		if ((s64)p_ea->ea_name_length + 1 >
 		    p_ea_size - offsetof(struct ea_attr, ea_name))
-			break;
+			return -EUCLEAN;
 
 		actual_size = ALIGN(struct_size(p_ea, ea_name, 1 + p_ea->ea_name_length +
 					le16_to_cpu(p_ea->ea_value_length)), 4);
-		if (actual_size > p_ea_size)
-			break;
+		if (actual_size > p_ea_size ||
+		    p_ea->ea_name[p_ea->ea_name_length])
+			return -EUCLEAN;
 
-		if (p_ea->ea_name_length == name_len &&
+		if (name && p_ea->ea_name_length == name_len &&
 		    !memcmp(p_ea->ea_name, name, name_len)) {
 			*ea_offset = offset;
-			*ea_size = next ? next : actual_size;
+			*ea_size = p_ea_size;
 
 			if (ea_buf_size < *ea_offset + *ea_size)
-				goto out;
+				return -EUCLEAN;
 
 			return 0;
 		}
 		offset += next;
 	} while (next > 0 && offset < ea_buf_size);
 
-out:
 	return -ENOENT;
 }
 
@@ -126,7 +129,7 @@ static int ntfs_get_ea(struct inode *inode, const char *name, size_t name_len,
 		return PTR_ERR(p_ea_info);
 	if (ea_info_size != sizeof(struct ea_information)) {
 		kvfree(p_ea_info);
-		return -EIO;
+		return -EUCLEAN;
 	}
 
 	ea_info_qlen = le32_to_cpu(p_ea_info->ea_query_length);
@@ -137,7 +140,7 @@ static int ntfs_get_ea(struct inode *inode, const char *name, size_t name_len,
 		return PTR_ERR(ea_buf);
 
 	if (ea_info_qlen > all_ea_size) {
-		err = -EIO;
+		err = -EUCLEAN;
 		goto free_ea_buf;
 	}
 
@@ -162,7 +165,8 @@ static int ntfs_get_ea(struct inode *inode, const char *name, size_t name_len,
 		return ea_value_len;
 	}
 
-	err = -ENODATA;
+	if (err == -ENOENT)
+		err = -ENODATA;
 free_ea_buf:
 	kvfree(ea_buf);
 	return err;
@@ -216,7 +220,7 @@ static int ntfs_set_ea(struct inode *inode, const char *name, size_t name_len,
 			goto out;
 		}
 		if (ea_info_size != sizeof(struct ea_information)) {
-			err = -EIO;
+			err = -EUCLEAN;
 			goto out;
 		}
 
@@ -255,12 +259,29 @@ static int ntfs_set_ea(struct inode *inode, const char *name, size_t name_len,
 	}
 
 	if (ea_info_qsize > all_ea_size) {
-		err = -EIO;
+		err = -EUCLEAN;
+		goto out;
+	}
+
+	/* Validate the whole chain before modifying it, including its tail. */
+	err = ntfs_ea_lookup(ea_buf, ea_info_qsize, NULL, 0, &ea_off,
+			     &ea_size);
+	if (err != -ENOENT)
 		goto out;
+	/* A zero tail offset must be linked before appending another EA. */
+	for (ea_off = 0; ea_off < ea_info_qsize; ea_off += ea_size) {
+		p_ea = (struct ea_attr *)(ea_buf + ea_off);
+		ea_size = le32_to_cpu(p_ea->next_entry_offset);
+		if (!ea_size) {
+			ea_size = ea_info_qsize - ea_off;
+			p_ea->next_entry_offset = cpu_to_le32(ea_size);
+		}
 	}
 
 	err = ntfs_ea_lookup(ea_buf, ea_info_qsize, name, name_len, &ea_off,
 			&ea_size);
+	if (err && err != -ENOENT)
+		goto out;
 	if (ea_info_qsize && !err) {
 		if (flags & XATTR_CREATE) {
 			err = -EEXIST;
@@ -537,7 +558,7 @@ ssize_t ntfs_listxattr(struct dentry *dentry, char *buffer, size_t size)
 		goto out;
 	}
 	if (ea_info_size != sizeof(struct ea_information)) {
-		err = -EIO;
+		err = -EUCLEAN;
 		goto out;
 	}
 
@@ -550,32 +571,26 @@ ssize_t ntfs_listxattr(struct dentry *dentry, char *buffer, size_t size)
 		goto out;
 	}
 
-	if (ea_info_qsize > ea_buf_size || ea_info_qsize == 0)
+	if (ea_info_qsize > ea_buf_size) {
+		err = -EUCLEAN;
+		goto out;
+	}
+
+	/* Validate the entire chain, including size-only queries. */
+	err = ntfs_ea_lookup(ea_buf, ea_info_qsize, NULL, 0, &offset,
+			     &ea_size);
+	if (err != -ENOENT)
+		goto out;
+	err = 0;
+	if (!ea_info_qsize)
 		goto out;
 
 	offset = 0;
 	do {
-		if (ea_info_qsize - offset < sizeof(struct ea_attr)) {
-			err = -EIO;
-			goto out;
-		}
-
 		p_ea = (const struct ea_attr *)&ea_buf[offset];
 		next = le32_to_cpu(p_ea->next_entry_offset);
 		ea_size = next ? next : (ea_info_qsize - offset);
 
-		if (ea_size < sizeof(struct ea_attr) ||
-		    offset + ea_size > ea_info_qsize) {
-			err = -EIO;
-			goto out;
-		}
-
-		if ((int)p_ea->ea_name_length + 1 >
-			ea_size - offsetof(struct ea_attr, ea_name)) {
-			err = -EIO;
-			goto out;
-		}
-
 		if (buffer) {
 			if (ret + p_ea->ea_name_length + 1 > size) {
 				err = -ERANGE;
-- 
2.53.0

