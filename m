Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873423;
	b=zI5CGRbb4+SejzPR2WdRrz10wdkjYeKHEKpwuGSI/iPtH4/4bJG5YLtYYR03vmxRtzjH
	 HO6ep7nVlspa1YynJ2Si9KQY6q6rZuGsaea05zyGGayXtuUZE5NOeqGm0RdTtYIr4kZWM
	 E2z8Em0sQa97R4x2NIZ1YFTxaqx5c3XE8tl+aEq/+rjqnv70UGFRDYer5t57J8FOVMsT6
	 LAxS6haIt7JYDVECVVEi5qDTCRPpE9f8PCCGb6OmUm2+sLMe4mYvGX13+kEKOSZvRP3Jk
	 4g0AxYBmMQLuMdWWExzW48mlF/fzad94zN1Wj2zRInbEbPsd2e4gIoLxGyYXlBfN8Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=9iJtPmuIy0tgaCQweXmYWQpwuts6GRmhb2jcifufbss=;
	b=RiPCeED7dS+yuEGK/QX0807P1Utx81ULOhXJKuCNKkppjsjm8wRVlBPTVFmnfMcdkLgp
	 62/JYD/IpSgnACOJrdTNmi6Ndtpq+7H/PLXyJT8pCs0hd1ExQLE6zbogI1AJ8pgH7oTpT
	 OV8Ex4vJl53EPwTpc4jyyH1Bxz3VU/qspy+dFaFyMhMZaNrjZJnYVdgNfdronPjNU6+nD
	 3a8P9R6fJO5g6zBS5bmmB7uH69YhXfsiNG9Z8GMulb7j4+wUQaw3ng/IkXB+5uvSg0axw
	 eG1sCcG1C8m5vwlzZQbs1VoVidf/Zq3PerQpCO+e/e4p5BNWwTKBeA5aR3mxhSWojHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUa8v8MU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CC8606EB10;
	Mon, 21 Dec 2026 17:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUa8v8MU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0182E1F00ACA;
	Mon, 21 Dec 2026 17:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873422;
	bh=9iJtPmuIy0tgaCQweXmYWQpwuts6GRmhb2jcifufbss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gUa8v8MUzNy3hLf9GZ4KXoviKZQYcajzM7K5f+T7QhMLpow0vh5Bo/F2EWdbOtIz6
	 blu4rLIv1V7B9XUDsLZYeWJXUuiXFSQtl+PN2npGbqHFE3DZ3VPnnMogjjueIuiQ5p
	 8NjFudJIHADKaKMYkVIiwMz05uufdVDFDWgeEUj8eXZusPw+uUeylxUmPjhrAnKHMq
	 JYGwmIoBt9F8EHL0OotLTl4XuGGPL4I5K08bqspH67BnD9m5JqszsPfcvoX2a2KhA/
	 zHqx8qKWAILqAO8x87aQ4hpqeWPjKlGNEzZ3V0GOzroEZgG3WiGqpfjeHVWDLBykC6
	 3pzwJjMxzqIwQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Baolin Liu <liubaolin@kylinos.cn>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ntfs: propagate EA write and truncate errors
Date: Mon, 21 Dec 2026 11:50:35 -0500
Message-ID: <20261221171316.1184659-120-sashal@kernel.org>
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

From: Baolin Liu <liubaolin@kylinos.cn>

[ Upstream commit 2c0f29069e4ac43c0e1bcff877c8a2a7745c2f17 ]

ntfs_write_ea() replaces negative write errors with EIO and ignores
errors when shrinking the attribute after writing a shorter list. This
can report success even though the final resize failed.

Preserve negative write errors, use EIO for short writes, and return
truncate failures to the caller.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I've finished the checks and am writing up the verdict. In short, this
is a one-line, zero-risk fix that only corrects which errno is reported.
Its truncate half is already in 7.3.6.

## Analysis: "ntfs: propagate EA write and truncate errors" (upstream
2c0f29069e4ac) for v7.3.6

### Phase 1: Commit message
- **1.1** Subsystem `ntfs:` (the new read-write NTFS driver). Verb
  "propagate". It claims to return the real errors from EA writes and
  truncates instead of hiding them.
- **1.2** Tags: Author Baolin Liu (Kylin), Reviewed-by Hyunchul Lee
  (ntfs co-maintainer), committed by Namjae Jeon (ntfs maintainer).
  There is no Fixes:, Reported-by:, Tested-by: or Cc: stable.
- **1.3** The message describes two defects:
  - `ntfs_write_ea()` turns every negative write error into `-EIO`.
  - It ignores errors from the shrinking truncate.

  The symptom is a wrong errno, or false success when the truncate
fails.
- **1.4** This is an explicit error-handling fix, not hidden.

Record: an errno-accuracy fix. The committed diff only covers the first
defect (see 3.2).

### Phase 2: Diff
- **2.1** One file, `fs/ntfs/ea.c`, +1/-1, in `ntfs_write_ea()`.
  Surgical.
- **2.2** Before, any `written != ea_size` gave `-EIO`. After, a
  negative `written` is passed up as-is, and a short positive write
  still gives `-EIO`.
- **2.3** Category (g), logic/error propagation.
  `ntfs_inode_attr_pwrite()` (`fs/ntfs/inode.c:3919`) returns these real
  errnos:
  - `-ENOMEM` (search ctx)
  - the error from `ntfs_attr_lookup()`
  - `ntfs_enlarge_attribute()` errors: `-EACCES`, `-EOPNOTSUPP`, and
    `ntfs_attr_truncate()` failures such as `-ENOSPC`

  All of these were reported as `-EIO`.
- **2.4** Obviously correct. It only changes the value returned on a
  path that already fails, and rollback in `ntfs_set_ea()` runs the same
  either way. Converting s64 to int is safe for errno values. Regression
  risk is essentially nil.

### Phase 3: Git history
- **3.1** `git blame` puts lines 33-36 in fc053f05ca28 ("ntfs: add
  reparse and ea operations"), merged for v7.1 (`describe --contains`
  lands in the 2026-04 merge window). The bug is present in this tree.
- **3.2** No Fixes: tag. The truncate half was already split out
  upstream as 27110888543c ("ntfs: propagate EA truncate errors", Fixes:
  fc053f05ca28). It is in this tree as a84122d8770b2 and shipped in
  `releases/7.3.6`. That is why the upstream diff of this commit is a
  single line, even though the subject mentions truncate.
- **3.3** It is patch 03/10 of the v4 series "ntfs: persist Linux file
  attributes in an EA":
  - Patches 01-06 are EA fixes.
  - Patches 07-10 are features: fileattr query, and persisting
    immutable, append-only and nodump.
  - None of 01, 02, 04, 05 or 06 is in this tree. This patch does not
    depend on them.
- **3.4** The author is a regular contributor. Review and merge were by
  the maintainers.
- **3.5** No prerequisites. `git apply --check` succeeds cleanly on
  v7.3.6.

### Phase 4: Mailing list
- **4.1** `b4 dig` found v2 (2026-09-20) and v4 (2026-09-23, the applied
  version). The thread has 15 messages.
  - The only replies are a ping from the author and Hyunchul's reply.
  - Namjae answered "Sorry for missing this patches. I will apply them."
  - No objections, NAKs or concerns were raised.
- **4.2** The maintainers (Namjae, Hyunchul) and `ntfs@lists.linux.dev`
  were on Cc.
- **4.3** No bug report. It was found by code inspection.
- **4.4** Series context is as in 3.3. The patch stands alone.
- **4.5** Nobody nominated it for stable in the thread. `stable-queue`
  only has the sibling truncate patch, in releases/7.3.6.

### Phase 5: Code semantics
- **5.1** Function changed: `ntfs_write_ea()`.
- **5.2** Its callers are all in `ntfs_set_ea()`. That in turn is
  reached from:
  - `ntfs_setxattr` (setxattr(2))
  - `ntfs_set_acl`
  - `ntfs_ea_set_wsl_inode`, called from `ntfs_setattr` (chmod/chown,
    `file.c:378`) and from mknod/create (`namei.c:624`)
- **5.3** The callee is `ntfs_inode_attr_pwrite()`, with the errno
  sources listed in 2.3.
- **5.4** Unprivileged users can reach it through setxattr/chmod on an
  NTFS mount. Every caller just passes the error up.
  - The one errno-specific branch is `err == -ENODATA` in `ntfs_set_acl`
    (`ea.c:1110`).
  - `-ENODATA` never appears in `attrib.c` or `inode.c`, so the new
    pass-through cannot reach that branch. The `ntfs_attr_lookup()` miss
    is `-ENOENT`.
- **5.5** The sibling patch 04 ("preserve EA attribute lookup errors")
  fixes the same kind of problem elsewhere. It is independent.

### Phase 6: Local tree
- **6.1** The tree is v7.3.6. The buggy line is at `fs/ntfs/ea.c:35` and
  has existed since v7.1.
- **6.2** Applies cleanly. Context matches, including the already-
  backported `err = ntfs_attr_truncate(...)`.
- **6.3** The truncate half is already here (a84122d8770b2). This patch
  is the remaining half.

### Phase 7: Subsystem
- **7.1** `fs/ntfs` is a specific filesystem: IMPORTANT, but limited to
  NTFS users.
- **7.2** Very active. The new driver is getting a steady stream of
  fixes, and 7.3.y is taking many of them.

### Phase 8: Impact and risk
- **8.1** Affects NTFS (new driver) users who set xattrs or ACLs, or use
  WSL-mode metadata.
- **8.2** Triggered when an EA write fails, for example on a full volume
  (`-ENOSPC` from enlarging the attribute) or under memory pressure.
  Unprivileged users can trigger it.
- **8.3** The failure mode is a wrong errno: setxattr, setfacl, chmod or
  mknod report "Input/output error" instead of "No space left on device"
  or ENOMEM. EIO usually signals media failure or corruption, so it is
  misleading. There is no crash, corruption or security impact. Severity
  LOW-MEDIUM.
- **8.4** Benefit is low but real and visible to users. Risk is
  effectively zero: one line, only changing an errno on an already-
  failing path, and no caller branches on the replaced values. The ratio
  favours backporting.

### Phase 9: Synthesis
- **For:**
  - Real, user-visible error-reporting bug in code present since v7.1.
  - One line, obviously correct, reviewed by an ntfs maintainer.
  - Applies cleanly with no dependencies.
  - Completes a fix whose other half already shipped in 7.3.6.
- **Against:**
  - No crash, corruption or security impact; the errno is just wrong.
  - Not reported by any user.
  - Comes from a feature series, but this patch is self-contained.
- **Stable rules checklist:**
  1. Obviously correct: PASS
  2. Real bug: PASS (wrong errno to userspace)
  3. Important: weak PASS (misleading EIO on ENOSPC/ENOMEM, low
     severity)
  4. Small: PASS (1 line)
  5. No new features: PASS
  6. Applies: PASS (verified)
- **Exception category:** none.
- **Decision:** a low-priority but correct, zero-risk error-propagation
  fix. It finishes the job of an already-backported sibling, so
  backporting is reasonable.

### Verification
- [Phase 1] Read upstream 2c0f29069e4ac in `linux-next/master`. Tags
  confirmed: Reviewed-by Hyunchul Lee, SoB Namjae Jeon, no
  Fixes/Reported-by.
- [Phase 2] Diff is +1/-1 in `ntfs_write_ea()`. Read
  `ntfs_inode_attr_pwrite()` (`inode.c:3919`) and
  `ntfs_enlarge_attribute()` (`inode.c:3690`), which return negative
  errnos (`-ENOMEM`, `-EACCES`, `-EOPNOTSUPP`, truncate/lookup errors).
- [Phase 3] `git blame` shows the lines come from fc053f05ca28 (v7.1
  merge window). `git merge-base --is-ancestor 2c0f29069e4ac HEAD` says
  not in tree. a84122d8770b2 is in the tree and is upstream 27110888543c
  (the truncate half).
- [Phase 3] Sibling series commits b3dd259d83801, 7973cd834dbd0,
  fe80c8c80dc1b, 6fba59ab89a7b and 1cbfb3c2d57f1 are not in this tree.
  None is needed for this patch.
- [Phase 4] `b4 dig -a` found v2 and v4 (applied). The saved mbox has
  replies only from the author, Hyunchul and Namjae (applying), with no
  concerns and no stable mention.
- [Phase 5] Grepped the callers: `ntfs_set_ea` callers in `ea.c`,
  `file.c:378`, `namei.c:624`. All just pass the error up. The only
  errno comparisons are `-ENODATA`, and `-ENODATA` appears nowhere in
  `attrib.c`/`inode.c`.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds.
  `stable-queue/releases/7.3.6` has `ntfs-propagate-ea-truncate-
  errors.patch` and no other patch from this series.
- UNVERIFIED: whether any user actually hit the wrong errno. No report
  was found, and the patch came from code inspection.

**YES**

 fs/ntfs/ea.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 685d5bd516721..a1147725d9596 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -32,7 +32,7 @@ static int ntfs_write_ea(struct ntfs_inode *ni, __le32 type, char *value, s64 ea
 
 	written = ntfs_inode_attr_pwrite(ea_vi, ea_off, ea_size, value, false);
 	if (written != ea_size)
-		err = -EIO;
+		err = written < 0 ? written : -EIO;
 	else {
 		struct ntfs_inode *ea_ni = NTFS_I(ea_vi);
 
-- 
2.53.0

