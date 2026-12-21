Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874041;
	b=IIFB3oPo3LxJDu55omEK5eyrlcqbwoynMCAeXXU3yQokgaY0YU/W74+DoBy+asc3/4Wb
	 Oe0aalyiSJNJ6FhBn2he5ud/Z4OWdSD6KcJRaScvBNEOVSzkGXalThPx6cJKyMTG10t5y
	 RHg0gjQxH8rzO+0VXDUhpmVTtrfAhcDUiXTZQbHnZbmkalzO9ZBwA9cqXjv2P1HegC690
	 lLzHldg2SQCIUp37Sy9zMKP0wo76aeM3rE4Apuj0tWn6A1YbPSLnnHiP/lGpzNFlt3LFa
	 U690C0Rcf8vRbZeraAvLkY/xM7K2yZXx8jdU09dq7O+SuXXD9ynx/7w8luYWOyhDtGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OMrVZsgvTVLVe8McFZ7knRZrClh2r85Yv1vKH6ZhCUI=;
	b=ElCLhTZeyMchoJ8Ri0Q0Jgg+wAp2cUgGTJKzjCcAk0pz2su4G0c8gKhi3fE2oFDESToY
	 NuqtTCtupANhORj54ZQXY0SP4iy4xYMG6tHBpSVSNXgMJW1lkLkRmQ3c0QgWO+XNgtClp
	 Dil0hFgcqpGYFfk3Xoz7HebiEOh+wf3Q9VIy52H+7DhXmtMtvjf6l1+A/8++IyoUSe80J
	 sJ76vyDcteYcEn3h6lNVbbuS+EZwgCBbeodjROWfO1FGz7EPym+6lvQW8Q15JwyjoGG9I
	 qdDJaV9PaM7rsWXT6cTcJLqRI8TlHjwadJWZZIjOI683akvYrvBuTnvVvc8L5ajRceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1uuUruo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD08A60DAA30;
	Mon, 21 Dec 2026 17:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1uuUruo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A0F1F000DA;
	Mon, 21 Dec 2026 17:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874041;
	bh=OMrVZsgvTVLVe8McFZ7knRZrClh2r85Yv1vKH6ZhCUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S1uuUruoFqqxst/vQaAU6czXGMpEZUnHJDi8rIs4AeqF8iwsV345U/39TdTxGCOyv
	 tltMBxAvkMeoFuMz4AaNfx4SGW6QmTPRtAGoWjc6heWoITHIA7un954jpACGiscXzr
	 cido3HW62fHV6DBccEp+6Lz/Uw4nY0q4IWla1PUKUQaLEO5qGTxluEzEMA6xF8xOBB
	 JGVRgSflAxa8quYjGqii2yXwJyYuBAcwo+lj4TLOGbRsGPpu81sOb+6chdRntNCobi
	 ezdQdvqycJnbxZ7fzOKbQgrjTYqIR2wgajDtI+du8OCsFzHqycSTH2c4hmySHFmNH9
	 ttj0t7K8nhxKA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Huiwen He <hehuiwen@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] smb: client: implement fileattr_set for compression flags
Date: Mon, 21 Dec 2026 11:56:02 -0500
Message-ID: <20261221171316.1184659-447-sashal@kernel.org>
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

From: Huiwen He <hehuiwen@kylinos.cn>

[ Upstream commit 273913b7c33a591e1747ffdc2bfc4daaf88bbb88 ]

CIFS handles FS_IOC_SETFLAGS in cifs_ioctl() because it does not
implement ->fileattr_set. This causes the request to fall back from the
generic fileattr path and bypass its permission and serialization checks.

Implement ->fileattr_set for regular files and directories and use the
existing compression helper for FS_COMPR_FL. Accept an unchanged
FS_CASEFOLD_FL reported by fileattr_get so chattr can update compression
on case-insensitive shares.

Tested chattr +c and -c on files and directories against Samba. Non-owner
and read-only mount requests were rejected by the VFS checks.

Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Reviewed-by: David Howells <dhowells@redhat.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: 273913b7c33a5 "smb: client: implement fileattr_set
for compression flags" for v7.3.6

My verdict is YES. On 7.3, a local user who can only read a file on a
CIFS mount can change that file's compression setting on the server.
This patch closes that hole. It also fixes `chattr +c`/`-c` on
directories of case-insensitive shares. Both bugs came in with v7.2. The
patch applies cleanly here and the patched files compile.

## Phase 1: Commit message

**1.1 Subject.** Subsystem is `smb: client`. The verb is "implement",
which reads like a feature. The body says what it fixes: FS_IOC_SETFLAGS
on CIFS skips the generic VFS permission and serialization checks.
Record: [smb client] [implement] [route FS_IOC_SETFLAGS through
->fileattr_set so the VFS checks apply]

**1.2 Tags.** Signed-off-by Huiwen He (author). Reviewed-by
ChenXiaoSong. Reviewed-by David Howells. Signed-off-by Paulo Alcantara,
who committed it. No Fixes:, Reported-by:, Link: or Cc: stable.
Record: two reviewers, one of them David Howells; nothing from a bot or
a user report.

**1.3 Body.**
- CIFS handles FS_IOC_SETFLAGS in `cifs_ioctl()`, so the VFS owner check
  and inode-lock serialization are skipped.
- The patch also accepts an unchanged FS_CASEFOLD_FL, so chattr can
  update compression on case-insensitive shares.
- The author tested it against Samba: non-owner and read-only-mount
  requests were rejected.

Record: the bug is a missing owner/capability check plus a missing inode
lock on the SETFLAGS path, and chattr failing on case-insensitive
shares.

**1.4 Hidden fix?** Yes. "Implement fileattr_set" here is the way to get
the permission check, and the FS_CASEFOLD_FL handling fixes a real
chattr failure.
Record: a bug fix written up as an implementation change.

## Phase 2: Diff

**2.1 Inventory.** 3 files, +81/−14.
- `ioctl.c`: `cifs_set_compression_by_path()` and
  `cifs_ioctl_set_compression()` now take a dentry instead of a file
  (the latter is renamed `cifs_set_compression()`). A new
  `cifs_fileattr_set()` is added, plus a `!uniqueid` guard.
- `cifsfs.c`: `.fileattr_set` is added to the dir and file
  inode_operations. `cifs_fileattr_get()` now reads `cifsAttrs` with
  READ_ONCE.
- `cifsfs.h`: prototype.

Record: a small change confined to the SMB client.

**2.2 Flow.**
- Before: `ioctl_setflags()` runs `mnt_want_write_file()`, then
  `vfs_fileattr_set()`. With no `->fileattr_set` that returns
  -ENOIOCTLCMD, and the call falls through to `cifs_ioctl()`. That
  handler checks neither owner nor capability, takes no inode lock, and
  rejects any bit other than FS_COMPR_FL.
- After: `vfs_fileattr_set()` checks `inode_owner_or_capable()`, takes
  `inode_lock`, runs `fileattr_set_prepare()` and the LSM hook, then
  calls `cifs_fileattr_set()`. That function reuses the existing
  compression helper.

Record: the same compression operation, now behind the generic owner,
LSM and lock checks.

**2.3 Mechanism.** In this tree, `cifs_ioctl_set_compression()` (since
5693347de107a, v7.2) does three things:
1. It skips the caller's handle if that handle lacks FILE_WRITE_DATA.
2. It calls `cifs_get_writable_file(FIND_FSUID_ONLY)`.
   `__cifs_get_writable_file()` says "only filter by fsuid on multiuser
   mounts", so on a normal mount this returns any user's writable
   handle.
3. Otherwise it reopens the file by path with FILE_WRITE_DATA, using the
   mount credential.

So on a normal single-credential mount, a local user who can only open a
file read-only can set or clear its compression on the server. They
don't need to own it.

Separately, e50bc12f5a365 (v7.2) makes FS_IOC_GETFLAGS report
FS_CASEFOLD_FL on directories. chattr writes that bit back and
`cifs_ioctl` rejects it with EOPNOTSUPP, so `chattr +c dir` fails on
case-insensitive shares.

Record: a missing permission check (security) plus a logic bug in the
flag check.

**2.4 Quality.**
- The code is simple and reuses the existing helper.
- `vfs_fileattr_set()` already calls `fileattr_get` under the inode
  lock, so the nested `cifs_fileattr_get()` call is safe.
- The inode lock is now held across SMB open, FSCTL and close. I checked
  `cifs_oplock_break()`: it doesn't take `i_rwsem`, so this adds no
  deadlock with lease or oplock breaks.
- There is a small change in errors returned. FS_IOC_FSSETXATTR now
  gives EOPNOTSUPP (EPERM for non-owners) instead of ENOTTY.

Record: low regression risk.

## Phase 3: Git history

**3.1 Blame.** The by-path fallback came from 5693347de107a, and the
clear-compression path from 3ecad5de621ef. FS_CASEFOLD_FL reporting came
from e50bc12f5a365. All three are first in v7.2 and all are in this
tree.
Record: the bug was introduced in v7.2 and is present in 7.3.6.

**3.2 Fixes: tag.** None. The real origins are the three commits above,
all in the tree.

**3.3 Related commits.** Upstream follow-ups:
- c38f4e84c9356 (patch 2/2) only removes the now-dead `cifs_ioctl`
  handlers. It is optional.
- 2c455ddca7827 is Linus's merge fix for the const idmap. It isn't
  needed here: in 7.3, `i_op->fileattr_set` and `vfs_fileattr_set` still
  take a non-const `struct mnt_idmap *`, which matches this patch.

Record: the patch stands alone; no other commit is needed.

**3.4 Author.** Huiwen He also wrote the three v7.2 commits that this
patch corrects.
Record: the author is fixing up their own earlier work.

**3.5 Dependencies.** The patch relies on the `CIFS_SB()` _Generic macro
(handles a dentry), `kzalloc_obj` and `cifs_fileattr_get`, all present
in this tree. `git apply --check` succeeded with offsets only.
Record: applies cleanly.

## Phase 4: Mailing list

**4.1 Submission.** `b4 dig` found v1 on 2026-07-22 and a RESEND on
2026-08-05, both as a 2-patch series. The posted patch matches the
commit, including the `!uniqueid` and READ_ONCE changes. The cover
letter says the aim is to make "FS_IOC_SETFLAGS use the generic VFS
permission and serialization checks". The only reply is Namjae Jeon:
"Will apply these to #for-next". There were no objections and no stable
nomination.

**4.2 Reviewers.** linux-cifs and linux-fsdevel were Cc'd, along with
Steve French, Paulo Alcantara, David Howells and others.

**4.3 Bug report.** None. The bugs were found by the author during
development.

**4.4 Series.** Patch 2/2 is dead-code removal and isn't needed.

**4.5 Stable list.** I found no stable discussion.

## Phase 5: Code semantics

- **5.1 Functions:** `cifs_fileattr_set` (new), `cifs_set_compression`,
  `cifs_set_compression_by_path`, `cifs_fileattr_get`.
- **5.2 Callers:** `ioctl_setflags`/`ioctl_fssetxattr`/`file_setattr()`
  → `vfs_fileattr_set` → `cifs_fileattr_set`; the remaining `cifs_ioctl`
  caller becomes dead for SETFLAGS.
- **5.3 Callees:** `cifs_get_writable_file`, `server->ops->open`,
  `query_file_info`, `set_compression`, `close`.
- **5.4 Reachability:** any local user who can open a file on a CIFS
  mount can call `ioctl(FS_IOC_SETFLAGS)`. Read-only mounts are already
  rejected by `mnt_want_write_file()` in `ioctl_setflags()`, so the gap
  that matters is the owner check and the lock.
- **5.5 Similar code:** other filesystems with SETFLAGS go through
  `->fileattr_set`; CIFS was the odd one out.

Record: unprivileged users can reach the bug through a syscall.

## Phase 6: This tree

**6.1** The tree is v7.3.6 (mainline is v7.4-rc5, and 7.3 is the newest
stable). The buggy code is present at `fs/smb/client/ioctl.c:70`, `:143`
and `:512-556`, and `cifsfs.c:1193`.

**6.2** The patch applies cleanly. A targeted build of
`fs/smb/client/{ioctl,cifsfs,namespace}.o` (defconfig plus CIFS=y)
passed with no warnings, in a scratch worktree under `~/build` that I
removed afterwards.

**6.3** No other fix for this is in v7.3..HEAD.

## Phase 7: Subsystem

**7.1** The SMB/CIFS client is IMPORTANT: widely used against Windows,
Samba and Azure.

**7.2** It is very active, with many 7.3.y fixes.

## Phase 8: Impact and risk

**8.1 Who is affected:** CIFS users with `CONFIG_CIFS` on 7.3.

**8.2 Trigger:** for the permission gap, any local user with read access
on a default (non-multiuser) mount. For the chattr bug, `chattr +c` or
`-c` on a directory of a case-insensitive share, such as a Windows
server.

**8.3 Severity:** MEDIUM.
- The permission gap lets a user change a server-side attribute of files
  they don't own. This is an integrity violation, but compression
  doesn't change file data.
- No inode-lock serialization.
- chattr fails on case-insensitive shares.

**8.4 Benefit vs risk:** moderate benefit for low risk. It fixes a
regression in the release just before this tree, and nothing else is
needed.

## Phase 9: Synthesis

**9.1 For:**
- It closes a real permission bypass introduced in v7.2.
- It fixes the v7.2 regression in chattr on case-insensitive share
  directories.
- It is small and self-contained, with two reviewers (one David
  Howells).
- It has been in mainline since 7.4-rc1 with no functional follow-up
  fixes.
- It applies cleanly and the patched files compile.

**Against:**
- It is framed as adding an inode operation.
- The FSSETXATTR error code changes slightly.
- The impact of the bypass is limited, since compression doesn't change
  data.

**Unresolved:** I did no runtime test against a server.

**9.2 Stable rules:**
1. Obviously correct and tested: PASS (reviewed, author-tested against
   Samba, compiles here).
2. Fixes a real bug: PASS (permission bypass and chattr regression).
3. Important issue: PASS, at medium severity (permission bypass).
4. Small and contained: PASS (+81/−14, smb client only).
5. No new features or APIs: PASS (no new userspace API; the existing
   ioctl now goes through the VFS checks).
6. Applies to this tree: PASS.

**9.3 Exception category:** none applies.

## Verification
- [Phase 1] Read the commit message and tags from `git show
  273913b7c33a5`: two Reviewed-by, no Fixes, Reported-by or Cc: stable.
- [Phase 2] Read the tree's `ioctl.c` lines 70–177 and 455–560 and
  `cifsfs.c` 1193–1241. Confirmed `cifs_ioctl` has no owner check and
  rejects any bit other than FS_COMPR_FL.
- [Phase 2] Read `fs/file_attr.c`: `vfs_fileattr_set` returns
  -ENOIOCTLCMD without `->fileattr_set`, and otherwise applies
  `inode_owner_or_capable`, `inode_lock` and the LSM hook.
  `ioctl_setflags` calls `mnt_want_write_file` first.
- [Phase 2] Read `__cifs_get_writable_file`: it filters by fsuid only on
  multiuser mounts, and returns -EBADF when no handle is found.
- [Phase 2] Read `cifs_oplock_break`: it takes no `i_rwsem`.
- [Phase 3] Ran `git merge-base --is-ancestor` on e50bc12f5a365,
  5693347de107a and 3ecad5de621ef: all first in v7.2 and all in HEAD.
- [Phase 3] Read follow-ups c38f4e84c9356 (cleanup) and 2c455ddca7827
  (const idmap, not needed). Confirmed `include/linux/fs.h:2037` takes a
  non-const idmap.
- [Phase 4] Ran `b4 dig -a` and fetched both threads with lei: v1 and
  RESEND, Namjae's "Will apply", no objections, no stable nomination.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeded. Targeted compile in a scratch worktree succeeded; worktree
  and output removed.
- UNVERIFIED: no runtime test against an SMB server.

**YES**

 fs/smb/client/cifsfs.c |  4 +-
 fs/smb/client/cifsfs.h |  2 +
 fs/smb/client/ioctl.c  | 89 ++++++++++++++++++++++++++++++++++++------
 3 files changed, 81 insertions(+), 14 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 2ee99d71c0eda..a6f01635f6089 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1264,7 +1264,7 @@ int cifs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	u32 attrs;
 
 	/* Preserve FS_COMPR_FL previously reported by cifs_ioctl(). */
-	if (CIFS_I(inode)->cifsAttrs & ATTR_COMPRESSED)
+	if (READ_ONCE(CIFS_I(inode)->cifsAttrs) & ATTR_COMPRESSED)
 		fa->flags |= FS_COMPR_FL;
 
 	/*
@@ -1325,6 +1325,7 @@ const struct inode_operations cifs_dir_inode_ops = {
 	.get_acl = cifs_get_acl,
 	.set_acl = cifs_set_acl,
 	.fileattr_get = cifs_fileattr_get,
+	.fileattr_set = cifs_fileattr_set,
 };
 
 const struct inode_operations cifs_file_inode_ops = {
@@ -1336,6 +1337,7 @@ const struct inode_operations cifs_file_inode_ops = {
 	.get_acl = cifs_get_acl,
 	.set_acl = cifs_set_acl,
 	.fileattr_get = cifs_fileattr_get,
+	.fileattr_set = cifs_fileattr_set,
 };
 
 const char *cifs_get_link(struct dentry *dentry, struct inode *inode,
diff --git a/fs/smb/client/cifsfs.h b/fs/smb/client/cifsfs.h
index e3d820c9778bc..1196acd78afc0 100644
--- a/fs/smb/client/cifsfs.h
+++ b/fs/smb/client/cifsfs.h
@@ -91,6 +91,8 @@ extern const struct inode_operations cifs_namespace_inode_operations;
 
 struct file_kattr;
 int cifs_fileattr_get(struct dentry *dentry, struct file_kattr *fa);
+int cifs_fileattr_set(struct mnt_idmap *idmap, struct dentry *dentry,
+		      struct file_kattr *fa);
 
 
 /* Functions related to files and directories */
diff --git a/fs/smb/client/ioctl.c b/fs/smb/client/ioctl.c
index 2f152d76be7d8..7c7bffb805b24 100644
--- a/fs/smb/client/ioctl.c
+++ b/fs/smb/client/ioctl.c
@@ -10,6 +10,7 @@
 
 #include <linux/fs.h>
 #include <linux/file.h>
+#include <linux/fileattr.h>
 #include <linux/mount.h>
 #include <linux/mm.h>
 #include <linux/pagemap.h>
@@ -67,11 +68,11 @@ static long cifs_ioctl_query_info(unsigned int xid, struct file *filep,
 	return rc;
 }
 
-static int cifs_set_compression_by_path(unsigned int xid, struct file *filep,
+static int cifs_set_compression_by_path(unsigned int xid, struct dentry *dentry,
 					struct cifs_tcon *tcon,
 					__u16 compression_state)
 {
-	struct inode *inode = file_inode(filep);
+	struct inode *inode = d_inode(dentry);
 	struct cifs_sb_info *cifs_sb = CIFS_SB(inode->i_sb);
 	struct TCP_Server_Info *server = tcon->ses->server;
 	struct cifs_open_parms oparms;
@@ -92,11 +93,11 @@ static int cifs_set_compression_by_path(unsigned int xid, struct file *filep,
 	    cifs_sb->mnt_cifs_serverino_autodisabled)
 		return -EOPNOTSUPP;
 
-	if (d_unhashed(filep->f_path.dentry))
+	if (d_unhashed(dentry))
 		return -ESTALE;
 
 	page = alloc_dentry_path();
-	full_path = build_path_from_dentry(filep->f_path.dentry, page);
+	full_path = build_path_from_dentry(dentry, page);
 	if (IS_ERR(full_path)) {
 		free_dentry_path(page);
 		return PTR_ERR(full_path);
@@ -123,6 +124,10 @@ static int cifs_set_compression_by_path(unsigned int xid, struct file *filep,
 		goto close;
 
 	uniqueid = le64_to_cpu(data.fi.IndexNumber);
+	if (!uniqueid) {
+		rc = -EOPNOTSUPP;
+		goto close;
+	}
 	if (uniqueid != CIFS_I(inode)->uniqueid) {
 		rc = -ESTALE;
 		goto close;
@@ -140,14 +145,14 @@ static int cifs_set_compression_by_path(unsigned int xid, struct file *filep,
 	return rc;
 }
 
-static int cifs_ioctl_set_compression(unsigned int xid, struct file *filep,
-				      struct cifs_tcon *tcon,
-				      struct cifsFileInfo *cfile,
-				      __u16 compression_state)
+static int cifs_set_compression(unsigned int xid, struct dentry *dentry,
+				struct cifs_tcon *tcon,
+				struct cifsFileInfo *cfile,
+				__u16 compression_state)
 {
 	struct cifsFileInfo *wfile;
 	struct cifs_tcon *wtcon;
-	struct inode *inode = file_inode(filep);
+	struct inode *inode = d_inode(dentry);
 	int rc;
 
 	if (!tcon->ses->server->ops->set_compression)
@@ -172,10 +177,68 @@ static int cifs_ioctl_set_compression(unsigned int xid, struct file *filep,
 		return rc;
 	}
 
-	return cifs_set_compression_by_path(xid, filep, tcon,
+	return cifs_set_compression_by_path(xid, dentry, tcon,
 					    compression_state);
 }
 
+int cifs_fileattr_set(struct mnt_idmap *idmap, struct dentry *dentry,
+		      struct file_kattr *fa)
+{
+	struct cifs_sb_info *cifs_sb = CIFS_SB(dentry);
+	struct inode *inode = d_inode(dentry);
+	struct file_kattr current_fa = {};
+	u32 allowed = FS_COMPR_FL;
+	struct tcon_link *tlink;
+	__u16 compression_state;
+	bool enable_compression;
+	struct cifs_tcon *tcon;
+	unsigned int xid;
+	int rc;
+
+	if (!fa->flags_valid)
+		return -EOPNOTSUPP;
+
+	/*
+	 * chattr writes back all flags returned by fileattr_get(). Accept
+	 * FS_CASEFOLD_FL only when it reflects the share's casefold state.
+	 */
+	if (fa->flags & FS_CASEFOLD_FL) {
+		rc = cifs_fileattr_get(dentry, &current_fa);
+		if (rc)
+			return rc;
+		if (current_fa.flags & FS_CASEFOLD_FL)
+			allowed |= FS_CASEFOLD_FL;
+	}
+	if (fa->flags & ~allowed)
+		return -EOPNOTSUPP;
+
+	enable_compression = fa->flags & FS_COMPR_FL;
+	compression_state = enable_compression ? COMPRESSION_FORMAT_DEFAULT :
+						 COMPRESSION_FORMAT_NONE;
+
+	tlink = cifs_sb_tlink(cifs_sb);
+	if (IS_ERR(tlink))
+		return PTR_ERR(tlink);
+	tcon = tlink_tcon(tlink);
+
+	xid = get_xid();
+	rc = cifs_set_compression(xid, dentry, tcon, NULL, compression_state);
+	free_xid(xid);
+	cifs_put_tlink(tlink);
+
+	if (!rc) {
+		spin_lock(&inode->i_lock);
+		if (enable_compression)
+			CIFS_I(inode)->cifsAttrs |= FILE_ATTRIBUTE_COMPRESSED;
+		else
+			CIFS_I(inode)->cifsAttrs &= ~FILE_ATTRIBUTE_COMPRESSED;
+		spin_unlock(&inode->i_lock);
+	}
+
+	cifs_dbg(FYI, "set compress flag rc %d\n", rc);
+	return rc;
+}
+
 static long cifs_ioctl_copychunk(unsigned int xid, struct file *dst_file,
 			unsigned long srcfd)
 {
@@ -541,9 +604,9 @@ long cifs_ioctl(struct file *filep, unsigned int command, unsigned long arg)
 				COMPRESSION_FORMAT_DEFAULT :
 				COMPRESSION_FORMAT_NONE;
 
-			rc = cifs_ioctl_set_compression(xid, filep, tcon,
-						pSMBFile,
-						compression_state);
+			rc = cifs_set_compression(xid, filep->f_path.dentry,
+						  tcon, pSMBFile,
+						  compression_state);
 			if (rc == 0) {
 				spin_lock(&inode->i_lock);
 				if (enable_compression)
-- 
2.53.0

