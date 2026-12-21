Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874698;
	b=xuWguB1wkMND6ewhePNyVaaeB0S5gOcY1vRfacBDuwZBp9Mv661Z0onEtsYDkPXIhZVp
	 fh0Alh2QkCaxHjgFky/4XHeSc7boFPGcLolHrf2QWCSu9DPXKCQa3tCLay+gb+hNW5LRi
	 1hzxOLDD1I918STfG2UZnBIJx+yog7ovWaJpEG+PmhGym2f/3n6NZNp9eBLTgHp4ygit8
	 26oPMs3CO2/KhMSHGfM9X22QaCUe6fW59CdUzaS+zrzmJymQKpgxO7kW4gtLvg87/jYg6
	 f0nNaY0CiOw8QXLRMACQI/ByVSF2/j0/ii01UiYD7geBUtSdwvj1hwMsy5+94BBXlzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=BYr2foK4KchlEDXA/fb2f+ahhayzDZe3gD944HFCh/k=;
	b=2G9EIk55tBRvA+v+tNVHZej6oE4z2v4MavAB2WrvyaJXAZtjjwMR92geOP9r0rv6Frt4
	 t7oWHQ8IhbT6zXYkJ8BFX7Kagpx51V4s8KDqn1trUEjfZT65oJf9Bb9Bkf/R4vVqie6vG
	 LT+kNxVwfUoJ3JGR6at4t6fa+kZt6B4XzgGGLA7bM0+fz1Bdw+fONG9KMfNla3MKzONIT
	 33yuosz1E/hiVod5oy6aYsASgCvg340cglblImrjqdEF12yJHPyppxS3oc+5flVTWwPh4
	 ziK3ZlHgI2o7QIagpgECisbqD7EYaJllMnJ+hGNQ30cW0x1kgIlkgR5eC5j/zsluYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU9XaitD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9BF613D2EA;
	Mon, 21 Dec 2026 17:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU9XaitD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E020F1F000DA;
	Mon, 21 Dec 2026 17:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874698;
	bh=BYr2foK4KchlEDXA/fb2f+ahhayzDZe3gD944HFCh/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nU9XaitD1dV18EjEIF1lGm9UKWB7scOXYLneYjo4vXkYSPG+r534E3NJ+JLeLKRdw
	 2twJRGbXQAFZ3Poi0aWIbhehNnZWeQa1jOPlFeLBiOuPQz3vzXBnTS2pOdviuSxGlb
	 siFNOVg6bmnM+2be54eCUuY33GIX4moiALDIJDFnvsulCd+6iPQSIZQTd1jwr4CpJe
	 XgBmx6ySePnePn0EYxpzrpDTnG9w7dZi3FLsRUnY9ahsVog53GYkO4s8paA1v4c7dN
	 Eqo10P4kDONROH+uZ0dA1tqdLyoM8wKJyBLInqdsR8ZEoMfzivqdnwNa+KDNXnG9m8
	 AaYTsUhy89WNQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tarun Khandelwal <tarun@supabase.io>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	miklos@szeredi.hu,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] fuse: propagate SB_POSIXACL to submounts
Date: Mon, 21 Dec 2026 12:02:07 -0500
Message-ID: <20261221171316.1184659-812-sashal@kernel.org>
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

From: Tarun Khandelwal <tarun@supabase.io>

[ Upstream commit ee8f6dfccba121900a00122e7c314352db4bcbb3 ]

fuse_fill_super_common() always sets SB_POSIXACL on the superblock, but
fuse_fill_super_submount() never does. Submount superblocks are created
from an fs_context with no sb_flags, so the superblock of an automounted
FUSE_ATTR_SUBMOUNT directory (e.g. a virtiofs export containing another
host mount) lacks SB_POSIXACL, even though it shares the fuse_conn, and
thus fc->posix_acl, with its parent.

Since IS_POSIXACL() is false on such a submount, the VFS:

 - fails setting POSIX ACLs with -EOPNOTSUPP and hides existing ACLs,
   without sending any request to the server;
 - applies the umask itself on create, so default ACLs on the server are
   not honoured for new files;
 - skips ACL checks in acl_permission_check(), so with
   default_permissions (implied by FUSE_POSIX_ACL) access is decided by
   the mode bits alone and restrictive ACL entries are not enforced.

Copy SB_POSIXACL from the parent superblock, as is already done for the
other superblock fields inherited from it. It cannot be set in
fuse_sb_defaults(), because fuse_fill_super_common() checks whether the
flag was passed at mount time to decide fc->dont_mask before setting it.

Reproducer, with virtiofsd 1.10.0 started with --posix-acl and an export
containing a nested mount:

  host# mount -t tmpfs none /srv/share
  host# mkdir /srv/share/child
  host# mount -t tmpfs none /srv/share/child
  host# touch /srv/share/rootfile /srv/share/child/childfile
  guest# mount -t virtiofs <tag> /mnt
  guest# setfacl -m u:12345:rw /mnt/rootfile           # works
  guest# setfacl -m u:12345:rw /mnt/child/childfile
  setfacl: /mnt/child/childfile: Operation not supported

With this patch the second setfacl succeeds, ACLs set on the host are
reported by getfacl on the submount, and default ACLs and ACL-based
access checks behave the same as on the root mount. Tested on v7.3-rc5
in a QEMU guest.

Signed-off-by: Tarun Khandelwal <tarun@supabase.io>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'd backport this to 7.3.y. It's a 1-line fix for a bug that has existed
since v5.10, and it applies cleanly to this tree.

**Tree:** v7.3.6 (`git describe HEAD`, Makefile 7.3.6). The upstream
commit is `ee8f6dfccba12`, first in v7.4-rc1. `stable/linux-7.3.y` does
not have it.

## Phase 1: Commit message
- **1.1 Record:** subsystem `fuse:`, verb "propagate". The intent is to
  set SB_POSIXACL on FUSE submount superblocks the same way it is set on
  the root superblock.
- **1.2 Record:** the only tags are the author's SoB and Miklos
  Szeredi's SoB (the fuse maintainer). There is no Fixes:, Reported-by:,
  Tested-by:, Link: or Cc: stable tag.
- **1.3 Record:** the bug is that automounted FUSE_ATTR_SUBMOUNT
  superblocks (for example, virtiofs exporting a nested host mount)
  never get SB_POSIXACL. As a result:
  - setting POSIX ACLs fails with -EOPNOTSUPP, and existing ACLs are
    hidden;
  - the VFS applies the umask itself, so default ACLs on the server are
    ignored;
  - `acl_permission_check()` skips ACLs, so under `default_permissions`
    restrictive ACL entries are not enforced.

  The message includes a reproducer with virtiofsd `--posix-acl`, tested
on v7.3-rc5.
- **1.4 Record:** this is an explicit bug fix with both a functional and
  an access-control effect.

## Phase 2: Diff
- **2.1 Record:** `fs/fuse/inode.c`, +2 lines, in
  `fuse_fill_super_submount()` only. Single-file surgical fix.
- **2.2 Record:** before the patch, the submount sb_flags came from an
  fs_context with `sb_flags=0`, so SB_POSIXACL was missing. After it,
  `sb->s_flags |= parent_sb->s_flags & SB_POSIXACL`. This sits next to
  the existing copies of `s_xattr`, `s_export_op`, `s_time_gran` and the
  other fields taken from the parent.
- **2.3 Record:** logic/correctness bug: a missing superblock flag. It
  breaks the ACL API and bypasses ACL enforcement.
- **2.4 Record:** the fix is obviously correct. The submount shares the
  same `fuse_conn`, so `fc->posix_acl` and `fc->dont_mask` are identical
  to the parent's. The submount simply ends up behaving like the root
  mount. The commit message explains why the flag can't be set in
  `fuse_sb_defaults()` instead (the `dont_mask` check in
  `fuse_fill_super_common()`). Regression risk is minimal.

## Phase 3: Git history
- **3.1 Record:** `git blame` shows the submount code comes from
  `1866d779d5d2a` ("fuse: Allow fuse_fill_super_common() for submounts",
  fuse-update-5.10). The root's SB_POSIXACL handling dates from 2009 and
  2017.
- **3.2 Record:** there is no Fixes: tag. `git log -S SB_POSIXACL
  v5.9..HEAD -- fs/fuse/inode.c` finds nothing, so submounts never had
  the flag. The bug has been present since v5.10 and exists in this
  tree.
- **3.3 Record:** standalone patch, not part of a series, no
  prerequisites.
- **3.4 Record:** this is the author's only fs/ commit. The fuse
  maintainer applied it.
- **3.5 Record:** no dependencies. `git apply --check` succeeds on
  v7.3.6 at a -27 line offset.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig` found a single v1 at
  20260929094812.93374-1-tkhandelwal32@gmail.com. The sashiko review bot
  found no issues. The author pinged on Oct 14 and called it "a
  candidate for fixes". Miklos replied "Applied, thanks." There were no
  objections or NAKs.
- **4.2 Record:** sent to fuse-devel, linux-fsdevel and virtualization;
  the maintainer applied it.
- **4.3 Record:** there is no external bug report; the reproducer is in
  the commit message.
- **4.4 Record:** not part of a series.
- **4.5 Record:** a lore search returned only a false positive (the
  6.6.160 release diff, f2fs/shmem SB_POSIXACL lines). There has been no
  stable discussion.

## Phase 5: Code semantics
- **5.1 Record:** modified function: `fuse_fill_super_submount()`.
- **5.2 Record:** its only caller is `fuse_get_tree_submount()`.
- **5.3 Record:** relevant callees are `fuse_sb_defaults`, `bdi_get` and
  `fuse_iget`. It does no locking.
- **5.4 Record:** the call chain is `fuse_dentry_automount()` →
  `fs_context_for_submount()` (`alloc_fs_context(..., 0, 0, ...)`, so
  sb_flags is 0) → `fuse_get_tree_submount()` →
  `fuse_fill_super_submount()`. Any path walk into a submount directory
  triggers it. I confirmed the VFS effects in this tree:
  - `set_posix_acl()` and `vfs_get_acl()` return -EOPNOTSUPP when
    `!IS_POSIXACL` (`fs/posix_acl.c:945`, `:1190`);
  - `acl_permission_check()` only calls `check_acl` when `IS_POSIXACL`
    (`fs/namei.c:475`);
  - fuse's own umask handling depends on `dont_mask`
    (`fs/fuse/dir.c:852`).
- **5.5 Record:** when the server did not negotiate FUSE_POSIX_ACL, fuse
  ACL ops are already gated on `fc->posix_acl` (`fs/fuse/acl.c:88`), and
  the root superblock already has SB_POSIXACL in that case. The submount
  therefore gets exactly the root's behaviour.

## Phase 6: Local tree
- **6.1 Record:** the buggy code is present and identical at
  `fs/fuse/inode.c:1616-1639`.
- **6.2 Record:** clean apply, offset only.
- **6.3 Record:** this tree has no other fix for this bug;
  v7.3..`stable/linux-7.3.y` fuse commits don't include it.

## Phase 7: Subsystem
- **7.1 Record:** fs/fuse, IMPORTANT tier (virtiofs is widely used for
  VM/container shared filesystems).
- **7.2 Record:** fs/fuse is under active development; this code is
  mature (unchanged since v5.10).

## Phase 8: Impact and risk
- **8.1 Record:** affects users of virtiofs or FUSE submounts with POSIX
  ACLs enabled.
- **8.2 Record:** any access through a submount triggers it,
  deterministically. Unprivileged users in the guest can hit it, and it
  also skips ACL deny entries.
- **8.3 Record:** POSIX ACLs are unusable on submounts and restrictive
  ACL entries are not enforced under `default_permissions`. That is an
  access-control flaw: MEDIUM-HIGH.
- **8.4 Record:** the benefit is moderate to high (a correctness and
  security-relevant permission bug). The risk is very low: 1 line that
  mirrors the root superblock's existing configuration.

## Phase 9: Synthesis
- **For:** it's a real, reproducible bug present in this tree since
  v5.10, with access-control impact (ACL deny entries ignored). The fix
  is 1 line, applied by the maintainer, tested by the author with a
  reproducer, applies cleanly, and has no dependencies.
- **Against:** no Cc: stable tag and no external bug report.
- **Unresolved:** nothing material.
- **Stable rules:**
  1. Obviously correct and tested: PASS
  2. Real bug: PASS
  3. Important issue: PASS (permission enforcement and broken ACL
     functionality)
  4. Small and contained: PASS (+2 lines)
  5. No new features or APIs: PASS (it restores behaviour that matches
     the root mount)
  6. Applies to this tree: PASS
- **Exception category:** none applies; it qualifies on its own as a bug
  fix.

## Verification
- [Phase 1] `git show ee8f6dfccba12`: tags are only two SoBs; it
  includes the reproducer and the v7.3-rc5 test note.
- [Phase 2] Diff: one added line in `fuse_fill_super_submount()`.
- [Phase 3] `git blame`: submount code from `1866d779d5d2a` (5.10
  cycle); `git log -S SB_POSIXACL v5.9..HEAD` is empty for fuse/inode.c.
- [Phase 3] `git merge-base --is-ancestor`: the commit is first in
  v7.4-rc1 and absent from v7.3.6 and `stable/linux-7.3.y`.
- [Phase 4] `b4 dig -a`: only v1 exists. Thread mbox: sashiko-bot "no
  issues", maintainer "Applied, thanks.", no NAKs.
- [Phase 4] `lei q` for the subject: one false-positive hit in a stable
  release mail and no stable discussion.
- [Phase 5] Read `fs/fs_context.c:340` (submount sb_flags=0),
  `fs/posix_acl.c:945/1190`, `fs/namei.c:475`,
  `fs/fuse/inode.c:1767-1769`, `fs/fuse/acl.c:88`, `fs/fuse/dir.c:852`.
- [Phase 6] `git apply --check` on v7.3.6 succeeds (hunk offset -27).
- UNVERIFIED: I did not run the reproducer; I relied on the author's
  test report and on code reading.

**YES**

 fs/fuse/inode.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index e9552be3637bc..ef3c7fac4e83c 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -1629,6 +1629,8 @@ static int fuse_fill_super_submount(struct super_block *sb,
 	WARN_ON(sb->s_bdi != &noop_backing_dev_info);
 	sb->s_bdi = bdi_get(parent_sb->s_bdi);
 
+	sb->s_flags |= parent_sb->s_flags & SB_POSIXACL;
+
 	sb->s_xattr = parent_sb->s_xattr;
 	sb->s_export_op = parent_sb->s_export_op;
 	sb->s_time_gran = parent_sb->s_time_gran;
-- 
2.53.0

