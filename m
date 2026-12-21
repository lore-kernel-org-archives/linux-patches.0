Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873686;
	b=Z1erqOObAPDTCUo9ULu9n/DGOXsTnxCu3D4x80TtBvswgo+dNdYCZPoxkLmQPBL7zrW2
	 jkOq/BkZh1vHDU14axFOCkJGbdKsJkf6MoHOl+8XqTRgNjb1j023Rhj+DmnIkN8bHRzQs
	 h/vRjt6G5qjjMYcGy5CMIsTok235YSnp7LRRJIHxyreZNzUNvMI3XpBfvNaWhoLvC41bU
	 KH34/Z5jzd/WcPTL4ZQa8X8mUVLYI6DFeuvqcaL9FJYlLBL6zLwdmiJM/bHC5ZuKp/50z
	 LJiXEOtzEPPY83yvxJrDI/oIn2cdO8bwnSad/wMXIA02tIlem4R57nv6s8sRRzyokzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UeCROs7lUD0c2ZYKlYb6GC+Br31bToPxgN2A3JgO5cw=;
	b=nKA12elzI/D2/z4DsTfyYKfvFOtg+VPOCqzzw1p/RHg7tqkgZHWfYNeryMGtmh6Iv/8l
	 cDF7KTEV3Wb0VXYjfR6xFbuuSPqPfimwwYtqKlYYndfdw+bjNgU8Eos834QEUBoWkMmKD
	 X7pMSguEhQvG5RF4Ow00X1VXk7RX2SlvnlwWOnCDCG6AT1W5RpJJFXER3YaavGspjxzWT
	 VYgh7Y2uf5uwtTl/xSWKQStyYwOTQeXS0eoPJ9PO6bgWIqgVAn6prS24ioUf2MdbNF9Jo
	 O9B2Y0SfsdqQhJEmp8KV7dAM60j5rcW1/s5ehsGJjwjDwwH9KAJ9bGzLPk7A6fIKdNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0fhsoZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B2A606F14E;
	Mon, 21 Dec 2026 17:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0fhsoZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C321F00AE8;
	Mon, 21 Dec 2026 17:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873686;
	bh=UeCROs7lUD0c2ZYKlYb6GC+Br31bToPxgN2A3JgO5cw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g0fhsoZY2P0Ch7zOXrcB6II3OXIZBnjCvmfivmoGZxpEvYi9GTblS3HRjfUNaoGC8
	 aRJAtHOaT1MsAbeueuKFjc5PpH7nIvJ9ezBcXxoy3MmIDpl0OzXjeUDhwQr4BZNEto
	 do5o7S/BwG3hajvjPdzYpGxDrb1leZPk5tQqx1Q5jmV/WSZofg/ZzBWA5Wn12Bwi9X
	 BvygIUKETUXYSkrqM5axnunTvy8lQIz7yA8ClLJpQCFsqwxDA7G9SYAF9fGhKkYgGx
	 84EbjYje6OXXDpejs8ubhVo876J+9a5H5Qjxry8UFg2YyfWRCV4ZfvTZTla6/mPljO
	 XvpmX9n43CNOg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Baolin Liu <liubaolin@kylinos.cn>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] fs/ntfs3: return -ERANGE for short xattr buffers
Date: Mon, 21 Dec 2026 11:53:00 -0500
Message-ID: <20261221171316.1184659-265-sashal@kernel.org>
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

[ Upstream commit f3b8ee6c05bed24a06192ea8e4cafcc06946c1bd ]

ntfs3 currently returns -ENODATA when the xattr exists
but the user buffer is too small.
Return -ERANGE instead.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: **YES** for 7.3.y. Commit f3b8ee6c05bed changes three
return values and applies cleanly to this tree. It fixes a wrong error
code that userspace can see, it carries almost no risk, and the same
author's matching fix for the `fs/ntfs` driver (with a Fixes: tag) is
already in 7.3.

## Phase 1: Commit message
- **1.1 Subject:** `fs/ntfs3:`, verb "return". It asks for the
  documented getxattr error code (`-ERANGE`) instead of `-ENODATA`.
- **1.2 Tags:** Only the author's SoB (Baolin Liu, kylinos) and the
  maintainer's SoB (Konstantin Komarov). No Reported-by, Tested-by,
  Reviewed-by, Link, Fixes or Cc: stable.
- **1.3 Body:** When the xattr exists but the user's buffer is too
  small, ntfs3 returns `-ENODATA`, which tells the caller the xattr does
  not exist. The fix returns `-ERANGE`, which is what getxattr(2)
  documents.
- **1.4 Hidden fix?** This is openly a bug fix: an error code that
  breaks the xattr API contract.

## Phase 2: The diff
- **2.1 Scope:** One file, `fs/ntfs3/xattr.c`, 3 lines changed, all in
  `ntfs_getxattr()`.
- **2.2 Hunks:** The same one-line change in three places:
  - `system.dos_attrib`, when `size < 1`
  - `system.ntfs_attrib` / `system.ntfs_attrib_be`, when `size < 4`
  - `system.ntfs_security`, when `size < sd_size`

  In each case `-ENODATA` becomes `-ERANGE`.
- **2.3 Bug type:** Logic and API correctness (wrong error code). In the
  same file, `ntfs_get_ea()` already returns `-ERANGE` when a normal EA
  is too big for the buffer. Only these three built-in names got it
  wrong.
- **2.4 Quality:** Obviously correct. It only changes the error code on
  an error path, with no change to locking, memory or control flow.

## Phase 3: Git history
- **3.1 Blame:** All three lines come from be71b5cba2e648 (Konstantin
  Komarov, 2021-08), the commit that added ntfs3 in v5.15. They have
  been unchanged since and are present in this tree.
- **3.2 Fixes target:** No Fixes: tag. In effect it fixes
  be71b5cba2e648, which is in this tree.
- **3.3 File history:** In mainline this is f3b8ee6c05bed
  (`v7.4-rc1~36^2~30`, ntfs3_for_7.4 pull). It is a single standalone
  patch, not part of a series.
- **3.4 Author:** Baolin Liu sent the matching fix for the separate
  `fs/ntfs` driver: ada728801999e "ntfs: return -ERANGE for undersized
  xattr buffer". That one has `Fixes: fc053f05ca28`, was Reviewed-by
  Hyunchul Lee, and is already in this tree (`v7.3-rc2~32^2~20`). Its
  commit message spells out the problem: `-ENODATA` "tells userspace the
  attribute does not exist".
- **3.5 Dependencies:** None. `git apply --check` passes on v7.3.6; the
  only difference is a 3-line offset.

## Phase 4: Mailing list
- **4.1** `b4 dig`: there is one version, v1 [PATCH], at https://patch.m
  sgid.link/20260709071849.2558133-1-liubaolin12138@163.com. The author
  followed up with a reproducer: a loop-mounted mkntfs image and a small
  C program that reads `system.ntfs_attrib` with a short buffer and gets
  `ENODATA`. Komarov replied on 2026-09-28 that the patch was applied.
  There were no objections and no stable discussion.
- **4.2** `b4 dig -w`: sent to the maintainer, ntfs3@lists.linux.dev and
  LKML.
- **4.3** No external bug report. The author's own reproducer is the
  only report.
- **4.4** Not part of a series. The related patch is the `fs/ntfs` fix
  in 3.4.
- **4.5** Stable-list search: not done, so no stable-specific discussion
  was checked.

## Phase 5: Code reach
- **5.1** Changed function: `ntfs_getxattr()`, the `.get` hook of the
  ntfs3 xattr handler.
- **5.2 Callers:** Reached from getxattr(2), lgetxattr(2) and
  fgetxattr(2) through `do_getxattr()` → `vfs_getxattr()`. In
  `fs/xattr.c:797`, `size == 0` gives a NULL kernel buffer (the size-
  probe path), and any `size > 0` gives a non-NULL buffer. So the buggy
  branch runs whenever userspace passes `0 < size < needed`:
  - It is effectively unreachable from a syscall for `dos_attrib`, which
    needs only 1 byte.
  - It is reachable for `ntfs_attrib` with 1–3 bytes.
  - It is easily reachable for `ntfs_security`, whose size varies. A
    caller with a fixed-size buffer that is too small sees "does not
    exist" instead of "buffer too small", so it may skip the security
    descriptor rather than retry with a larger buffer.
- **5.3/5.4:** Any unprivileged user who can read a file on an ntfs3
  mount can trigger it. The result is a wrong error code, not a crash.
- **5.5:** `ntfs_listxattr()` lists only on-disk EAs, not these
  `system.*` names. So tools that copy whatever listxattr returns
  (overlayfs copy-up, glib) never hit this path; only callers that ask
  for these names directly do.

## Phase 6: This tree
- **6.1** This tree is v7.3.6. The buggy code is present at lines 791,
  805 and 845 of `fs/ntfs3/xattr.c`.
- **6.2** The patch applies cleanly (offset 3).
- **6.3** No earlier version of this fix exists in this tree. The only
  `-ERANGE` change to `fs/ntfs3` since v7.3 is f63c866dba9ca, which is a
  different fix.

## Phase 7: Subsystem
- ntfs3 is an important filesystem for reading and writing Windows
  volumes. It gets a lot of fixes; 24 ntfs3 commits landed in 7.3.y
  after v7.3.

## Phase 8: Impact and risk
- **8.1** Affects ntfs3 users.
- **8.2** Triggered by getxattr on `system.ntfs_attrib*` or
  `system.ntfs_security` with a buffer that is too small. Unprivileged
  users can trigger it, and it is deterministic.
- **8.3** Severity is LOW–MEDIUM. Userspace is wrongly told an existing
  attribute is missing, which can make backup or copy tools that use a
  fixed buffer silently drop the NTFS security descriptor or attributes.
  ntfs-3g also exposes these same xattr names.
- **8.4** Benefit is low–moderate. Risk is very low: 3 lines, error code
  only. I could not find a plausible user that depends on `-ENODATA`
  here, since `-ERANGE` is the documented value.

## Phase 9: Synthesis
**For backporting:**
- Fixes a real bug that userspace can see, with a reproducer.
- Code has been there since v5.15 and is in this tree.
- Trivial, obviously correct, and applies cleanly.
- The matching `fs/ntfs` fix (with a Fixes: tag) is already in 7.3, so
  7.3 currently handles this one way in `fs/ntfs` and the other way in
  `fs/ntfs3`.

**Against:**
- No crash or corruption.
- No independent user report.
- No Fixes: tag or Cc: stable.

**Stable rules checklist:**
1. Obviously correct: PASS
2. Real bug: PASS (reproducer posted)
3. Important: weak PASS (wrong API behaviour that can lose metadata in
   copy tools; not a crash)
4. Small: PASS (3 lines)
5. No new feature: PASS
6. Applies here: PASS

**Exception category:** None.

**Decision:** Very low risk, a real API correctness fix, and consistent
with the `fs/ntfs` fix already in this tree.

## Verification
- [Phase 1] Parsed tags from `git show f3b8ee6c05bed`: only the two
  SoBs.
- [Phase 2] Read `ntfs_getxattr()` in this tree (lines 770–860): three
  `-ENODATA` sites, all in short-buffer branches. `ntfs_get_ea()`
  returns `-ERANGE` for its own short-buffer case.
- [Phase 3] `git blame`: lines 791/805/845 come from be71b5cba2e648
  (2021, v5.15 merge window).
- [Phase 3] `git describe --contains`: f3b8ee6c05bed → v7.4-rc1;
  ada728801999e → v7.3-rc2 (in this tree).
- [Phase 3] `git apply --check` on v7.3.6: all 3 hunks apply (offset 3).
- [Phase 4] `b4 dig -a`: v1 only. Saved the thread with `b4 dig -m`:
  patch, author's reproducer mail, maintainer's "applied" reply; no
  NAKs.
- [Phase 4] `b4 dig -w`: recipients were the maintainer,
  ntfs3@lists.linux.dev and LKML.
- [Phase 5] `fs/xattr.c` `do_getxattr()`: `size == 0` gives a NULL
  buffer, `size > 0` a non-NULL one. The error code is passed to
  userspace unchanged (it becomes E2BIG only when the requested size is
  ≥ XATTR_SIZE_MAX).
- [Phase 5] `ntfs_listxattr()` lists only on-disk EAs.
- [Phase 6] `git describe HEAD` = v7.3.6. `git log --grep=ERANGE
  v7.3..HEAD -- fs/ntfs3/`: no existing copy of this fix.
- UNVERIFIED: whether any widely used userspace tool reads
  `system.ntfs_security` with a fixed buffer without probing the size
  first. This is why I rate the severity LOW–MEDIUM rather than higher.
- UNVERIFIED: lore stable-list search. The `lei` query matched far too
  broadly, so I discarded its results.

**YES**

 fs/ntfs3/xattr.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index 7b02da27f5db5..67a4e2c357495 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -788,7 +788,7 @@ static int ntfs_getxattr(const struct xattr_handler *handler, struct dentry *de,
 		if (!buffer) {
 			err = sizeof(u8);
 		} else if (size < sizeof(u8)) {
-			err = -ENODATA;
+			err = -ERANGE;
 		} else {
 			err = sizeof(u8);
 			*(u8 *)buffer = le32_to_cpu(ni->std_fa);
@@ -802,7 +802,7 @@ static int ntfs_getxattr(const struct xattr_handler *handler, struct dentry *de,
 		if (!buffer) {
 			err = sizeof(u32);
 		} else if (size < sizeof(u32)) {
-			err = -ENODATA;
+			err = -ERANGE;
 		} else {
 			err = sizeof(u32);
 			*(u32 *)buffer = le32_to_cpu(ni->std_fa);
@@ -842,7 +842,7 @@ static int ntfs_getxattr(const struct xattr_handler *handler, struct dentry *de,
 		if (!buffer) {
 			err = sd_size;
 		} else if (size < sd_size) {
-			err = -ENODATA;
+			err = -ERANGE;
 		} else {
 			err = sd_size;
 			memcpy(buffer, sd, sd_size);
-- 
2.53.0

