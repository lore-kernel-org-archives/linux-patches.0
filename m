Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873446;
	b=Cb+zqS3Oz7mUXZIG7d/FctXWfECKqFXk8vFyQlb1uzk8xGH1pLtVhazAaxBjUA5bGY7U
	 QosfP3RyuZiWiHUPh03+eI3HkbRSrdTMRxwaxreMA0AkOq8sfE9ICc0uZdtyydGCGZolW
	 MpHIZLKRHYV2xKSmrRgg4F5QmUGzJ/hCWsUa3ZW8kixoWzzKFxO9ENwPsbvaI9PEeOODK
	 8ruoJqGuHW8qU/xDNova3r8qGM7w/ba+krXIDmHr4uwT57fpjRRgxYqdGwwAkuFoPTrTZ
	 J/Z6Qgi2b4yg4CpbU7/34rHesZzqwgeC+kKuXPd3kPgXhTbAcSrUxFdD/I34M1e5YPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=qiRwGeLjzA7v6aBu4eELU2boa9U1aEvAwri4dA6xZq4=;
	b=14FH63/ypXjgcWocFMP3xadlK3Ycen+lRegqkGo5cIlQugCXI2ai00tOF/qAdywCIIt4
	 u2dCtWv/KGyyXR2Fb1MOsNEN8dpILCHz5Gs4VL0tt5Qj/3WHUKZ17R/Ca4WMXrqJt0jxg
	 G3V406pfQmC+RD+afLRnCAeY3tZ967y2jfcfJX7qJDRnChbd1h/o1EVivX5+r5KY3aek6
	 b3WjC8wqIxumgSFlommD/F5T/rTeIqAdpx4vOySysSe8vxgrgN9ZqLsfq98VFuOT+Uvd0
	 J0aGtstml9n/AMs0+OzoC5Kejpp0sDdLciskCIPHNtpfOqSVL3p2fWR44qcT6IEc6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbdrdOY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01B6607EB2B;
	Mon, 21 Dec 2026 17:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbdrdOY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F161F000E8;
	Mon, 21 Dec 2026 17:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873446;
	bh=qiRwGeLjzA7v6aBu4eELU2boa9U1aEvAwri4dA6xZq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AbdrdOY7vSKFEFT6EMQC7p76ScHI5NsW0ACoVDTUdYEaNiwWnPxTNVIKTZ/0gU8+V
	 Vu/XLJCQj5j8srCOLvvkHp51eM5QpAif5/OC1NNx8MjCWqeSc5w6YaGEi3gtArUtas
	 WD0u+GvWcT7j3AN1bjaEQEhMi5ixYd+qDPpjQk2lT4gRdoPJ11EdLekE2dw4CXBwpt
	 AYQzS90AEcyiLe/IlQ221Zrvz9+zd+zAIdUZKSMCpC3RZzsuHxBsmrlBOrJG+KjtDs
	 kxRH9HZLvKlJEgqO8CB3BQt7VGiUFAfVNhYA2esus4WN3ovaWRVwdVcHJ/sgOl633E
	 YiiPBc1VnwgnQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Baolin Liu <liubaolin@kylinos.cn>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ntfs: keep the EA presence flag after creating the first entry
Date: Mon, 21 Dec 2026 11:50:48 -0500
Message-ID: <20261221171316.1184659-133-sashal@kernel.org>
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

[ Upstream commit b3dd259d838016b605418cbaace3af777499824a ]

The successful EA update path tests ea_info_qsize when updating
NInoHasEA, but this size excludes the appended entry. Creating the first
EA, or replacing the only entry, can therefore clear the cached presence
flag despite a successful update. Reads then return ENODATA until
reload.

Include the appended entry in the size used for the presence test.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Verdict: YES for v7.3.6.** This is a one-line fix for a real bug that
users can trigger from userspace. The patch applies cleanly here, and
the buggy code has been in the driver since v7.1.

**The bug.** Setting the first extended attribute on an NTFS file makes
it unreadable until the inode is evicted from cache. So does replacing
the value of a file's only attribute. For example, `setfattr -n user.foo
-v bar f` succeeds, then `getfattr -n user.foo f` returns ENODATA and
`listxattr` comes back empty. Nothing is lost on disk; the attributes
reappear after an unmount/mount or inode eviction. Nothing crashes.

## Phase 1: Commit message
- **1.1 Record:** subsystem `ntfs:` (the newer ntfs driver in
  `fs/ntfs/`); verb "keep", a fix for a wrongly cleared cached flag.
- **1.2 Record:** Author Baolin Liu; Reviewed-by Hyunchul Lee (ntfs
  reviewer); Signed-off-by Namjae Jeon (ntfs maintainer). No Fixes:,
  Reported-by:, Link: or Cc: stable.
- **1.3 Record:** The success path decides `NInoHasEA` from
  `ea_info_qsize`, but that size does not include the entry that was
  just appended. Creating the first EA, or replacing the only one,
  therefore clears the flag. Reads then return ENODATA until the inode
  is reloaded.
- **1.4 Record:** This is an outright correctness fix, not a disguised
  one.

## Phase 2: Diff
- **2.1 Record:** `fs/ntfs/ea.c`, +1 line, in `ntfs_set_ea()`. Single-
  file, surgical.
- **2.2 Record:** Before: when `ntfs_set_ea()` reaches `out:` with `err
  == 0`, it tests the old queried size. That size is 0 when there were
  no EAs before, or when the only entry was removed for replacement, so
  `NInoClearHasEA()` runs. After: the size includes the appended entry,
  so `NInoSetHasEA()` runs. The new line sits only on the fully
  successful append path, after all writes succeed.
- **2.3 Record:** Logic error, specifically a stale size used to update
  cached state. Readers gate on the flag: `ntfs_get_ea()` returns
  -ENODATA when `!NInoHasEA` (ea.c:120), and `ntfs_listxattr()` returns
  0 (ea.c:527).
- **2.4 Record:** Obviously correct. `ea_info_qsize` is not used after
  that point except in the `out:` test. Regression risk is negligible.

## Phase 3: Git history
- **3.1 Record:** `git blame` puts the post-success flag logic in
  fc053f05ca28 ("ntfs: add reparse and ea operations"), first released
  in v7.1 (`git describe --contains` gives v7.1-rc1~95^2~34). The `if
  (!err)` wrapper came from ac727d86fb84, which is in v7.3. The test was
  already `ea_info_qsize > 0` in fc053f05, so the bug has existed since
  v7.1.
- **3.2 Record:** There is no Fixes: tag. The effective origin is
  fc053f05, which is in this tree.
- **3.3 Record:** Upstream b3dd259d8380 is patch 1/10 of the "persist
  Linux file attributes in an EA" series. Patches 7–10 are features;
  patch 1 does not depend on any of them. No upstream commit carries
  `Fixes: b3dd259d`.
- **3.4 Record:** The author has several ntfs EA fixes, including
  ac727d86, which is already in this tree. The maintainer applied this
  one.
- **3.5 Record:** No prerequisites. It applies standalone.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig -a` found the series as v2 (2026-09-20) and v4
  01/10 (2026-09-23, `20260923060246.2499192-2-liubaolin12138@163.com`).
  The committed patch is v4.
- **4.2 Record:** The series went to Namjae Jeon, Hyunchul Lee,
  ntfs@lists.linux.dev and LKML. It carries Hyunchul's Reviewed-by, and
  Namjae replied on 2026-10-12: "I will appy them."
- **4.3 Record:** There is no external bug report. The cover letter says
  the author tested first-EA creation and removal and
  XATTR_CREATE/REPLACE in QEMU.
- **4.4 Record:** Only patch 1 is needed; the rest of the series is
  hardening and features.
- **4.5 Record:** The `lei` search of lore timed out, so I could not
  check for stable-list discussion.

## Phase 5: Code semantics
- **5.1 Record:** One function changed, `ntfs_set_ea()`.
- **5.2 Record:** Callers are `ntfs_setxattr()` (the setxattr syscall,
  through the `""`-prefix handler that covers every xattr name), the ACL
  set path (ea.c:1105, 1131, 1136), and `ntfs_ea_set_wsl_inode()`
  (`$LX*` on chmod/chown).
- **5.3 Record:** It calls `ntfs_attr_add`, `ntfs_write_ea` and
  `mark_mft_record_dirty`.
- **5.4 Record:** An unprivileged user can trigger the bug on any file
  they can set a user.* xattr on: setxattr followed by getxattr or
  listxattr. Visible results:
  - getxattr returns ENODATA.
  - listxattr returns an empty list.
  - The ACL get path (ea.c:1010) also misses the entry.
- **5.5 Record:** The only other place that sets the flag is inode load
  (inode.c:897), which is why a reload hides the bug.

## Phase 6: Local tree
- **6.1 Record:** Running `git describe HEAD` gives v7.3.6. The buggy
  code is present (ea.c:402–412), with no `ea_info_qsize += new_ea_size`
  line.
- **6.2 Record:** `git apply --check` passes (one hunk, offset −1 line).
- **6.3 Record:** No other fix for this bug is in the tree. ac727d86 is
  in the tree, but it addresses the error path, not this one.

## Phase 7: Subsystem
- **7.1 Record:** `fs/ntfs` is a filesystem, so importance is high for
  anyone mounting NTFS volumes.
- **7.2 Record:** Very active: 68 ntfs commits in v7.3..v7.3.6, and many
  EA fixes upstream.

## Phase 8: Impact and risk
- **8.1 Record:** Affects ntfs users who use xattrs, ACLs or WSL
  metadata.
- **8.2 Record:** Triggers deterministically on the first xattr set on
  any file, and when replacing a file's only xattr. Unprivileged users
  can trigger it.
- **8.3 Record:** Xattrs that were just written can't be read back until
  the inode is reloaded. Data on disk is intact. Severity: MEDIUM. It is
  a functional failure of a basic syscall pair, not a crash.
- **8.4 Record:** Benefit is moderate. Risk is very low (one line,
  success path only). The trade-off favours backporting.

## Phase 9: Synthesis
- **9.1:**
  - For: the bug is deterministic and basic setxattr/getxattr is broken;
    the fix is one line and obviously correct; reviewed, applied by the
    maintainer, tested by the author; applies cleanly; the bug exists in
    this tree.
  - Against: no crash or corruption; it's patch 1 of a mostly-feature
    series (but it stands alone).
  - Unresolved: stable-list history.
- **9.2:**
  1. Obviously correct and tested: PASS.
  2. Fixes a real bug: PASS.
  3. Important issue: PASS, at moderate severity. Freshly written
     xattrs/ACLs can't be read back, which is close to a data-loss
     symptom even though disk data is intact.
  4. Small and contained: PASS (+1 line).
  5. No new features or APIs: PASS.
  6. Applies to the local tree: PASS.
- **9.3:** No exception category applies.
- **9.4:** YES.

## Verification
- [Phase 1] Read the upstream commit b3dd259d8380 in origin/master: tags
  as listed; no Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Read `ntfs_set_ea()` in the local tree. When there are no
  prior EAs, `ea_info_qsize` stays 0 through the `alloc_new_ea` path, so
  `NInoClearHasEA` runs on success. Confirmed `ntfs_get_ea()` and
  `ntfs_listxattr()` return early when `!NInoHasEA`.
- [Phase 3] `git blame`: the flag logic came from fc053f05 (v7.1-rc1)
  and ac727d86 (in v7.3). `git show fc053f05:fs/ntfs/ea.c` shows the
  same `ea_info_qsize > 0` test.
- [Phase 3] No upstream commit references b3dd259d. Other
  v7.3..origin/master changes to ea.c are not needed.
- [Phase 4] `b4 dig -a` returned v2 and v4 of the series. Read the
  thread mbox: cover letter, Hyunchul's reply, and Namjae's "I will appy
  them". No NAKs.
- [Phase 5] grep: callers of `ntfs_set_ea` and `ntfs_get_ea` are the
  xattr handler, the ACL paths and WSL; all flag setters are
  ea.c:409/411 and inode.c:897.
- [Phase 6] `git describe HEAD`: v7.3.6. `git show b3dd259d | git apply
  --check`: hunk succeeds at offset −1.
- UNVERIFIED: stable-list discussion (`lei` query timed out).

**YES**

 fs/ntfs/ea.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 082db077a4ede..685d5bd516721 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -402,6 +402,7 @@ static int ntfs_set_ea(struct inode *inode, const char *name, size_t name_len,
 
 	if (packed_ea_size)
 		*packed_ea_size = p_ea_info->ea_length;
+	ea_info_qsize += new_ea_size;
 	mark_mft_record_dirty(ni);
 out:
 	if (!err) {
-- 
2.53.0

