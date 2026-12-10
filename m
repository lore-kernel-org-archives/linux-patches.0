Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910477;
	b=BlXINmCkTD/nOWbr8JAcj3MVUPFdMeaMIASNQPdZmSPa0uVVeMTqjrxI474xfzMuQ82a
	 7M28rwl2aiJVTmVfn0E3/jXbjN8YZkanJByBUSJsz/1Td9aICURnd1gafRCggDXwP84fh
	 NGiHKRr5WBudlQr0/uwtfE4AUNOBt3E+B4J6/fv40+dtt/+6kHYNW746IDyVEGvExgX4I
	 t89IpI9AvwywC4URlS97giDRXBXeHyZsaAAAN1Thb1lQe+GGbU7F60Tf3QSFU+H5eV3yL
	 iEUWTIf29IPYzTiS3RmhyQEqcW4+0/XO7PYkr/2YlOgAKQDUFQJ9gKiQh4RbsimTn4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=liEw2LPVKrJ3zjLmCCOuEUdyW66DN+1OGI39iOqfU6o=;
	b=Em0TDnF6oteDnmEsHkszbB8IqBvt2rVdBRi/xN4//jbxUqCsdnHP10KL3BnqKTQL0RnT
	 qvpilTwF7ynyrar7G1j64WGdQHrXihQuYw5l7VTQBoce39FjM7QzRxDhqkI69A+3P56nK
	 5/CLOFHIYTvILWdVwfifQQ3MN8hZMKQVH2uOzX7lOuzT9mRazzQ2CMvkjkRbwnDZ/8WWb
	 xd4257tLg3M8JQyEcKHeu9XaxHZY0gWYxw//pvIuxB9bHUZMuCGd/zl/Xf5WCUob7nvkw
	 STEU4D4NCZIWhC6OrifrhGsAKHIWO5MTBNiQnubpET0Gc0bu/OKDq+ZYc/mhANes6DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKpdNKfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6327606A31D;
	Thu, 10 Dec 2026 13:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKpdNKfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371AF1F0092B;
	Thu, 10 Dec 2026 13:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910477;
	bh=liEw2LPVKrJ3zjLmCCOuEUdyW66DN+1OGI39iOqfU6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qKpdNKfEFQJuFB3bNGQs8IlAlyrNxs2fNV15BpleBJzcbptpg4bz+0EKW4sfYF4ys
	 hF+CVOpcKcVX/D4KjpO0LKuElnOaFy5LTKUzMYX54LktSUs163ruevxjCpDa2Wwv28
	 J+S0uH840TgAk5DMo2mfJdQ5tJGL31oxiga3oQnA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Jeff Layton <jlayton@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 128/509] fs: reintroduce SB_I_MULTIROOT
Date: Thu, 10 Dec 2026 14:34:35 +0100
Message-ID: <20261210134026.758806362@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Brauner <brauner@kernel.org>

commit a9f0be2c5cb901d6a3df1aa59f8fa21bd327c1c5 upstream.

On NFSv2 and NFSv3 ".." can walk out of a mount and out of a chroot as
well (again).

path_connected() makes ".." fail with ENOENT when the parent isn't
reachable from the root of the mount anymore. It was added in
commit 397d425dc26d ("vfs: Test for and handle paths that are
unreachable from their mnt_root") for directories that get renamed out
from under a bind mount. To avoid calling is_subdir() for every ".." it
takes a shortcut. If the root of the mount is the root of the superblock
every dentry is assumed to be reachable and the check is skipped.

That doesn't hold for nfs. By default the client shares a single
superblock between mounts of the same server filesystem, i.e. mounts
that report the same filesystem identifier and use the same mount
options. Those mounts can be of disjoint subtrees, e.g. two
subdirectories of one export. NFSv2 and NFSv3 provide no way to find
the common root of these trees so s_root is simply the root of whatever
subtree got mounted first. For that mount mnt_root == s_root and
path_connected() never calls is_subdir().

This was fixed in commit 95dd77580ccd ("fs: Teach path_connected to
handle nfs filesystems with multiple roots."). That added SB_I_MULTIROOT
which nfs raised on every superblock it might share, and
path_connected() stopped taking the shortcut for such superblocks.

When nfs was converted to the new mount api in commit f2aedb713c28
("NFS: Add fs_context support.") nfs_fs_mount_common() was rewritten
into nfs_get_tree_common() and the two lines raising SB_I_MULTIROOT got
lost on the way. The changelog doesn't mention it. Nothing else raised
the flag so from v5.6 onwards path_connected() took the shortcut for nfs
again.

Then commit 402dd2cf46b1 ("fs: remove the unused SB_I_MULTIROOT flag")
noticed that the flag was dead, named the fs_context conversion as the
commit that removed its last user, and removed the flag together with
the check in path_connected().

But the flag was only unused because the conversion had dropped it by
accident. Et voila, we're back in 2018. Mount two disjoint
subdirectories of the same export with vers=3 and without nosharecache:

    mount -t nfs -o vers=3 srv:/export/a /mnt/a
    mount -t nfs -o vers=3 srv:/export/b/sub /mnt/b

Both mounts share a superblock and s_root is the root of /mnt/a. A
process sits in /mnt/a/D1/D. Someone with write access to both trees
renames D into b/sub, either on the server, through another client or
through a mount of a common parent on the same client. For a rename on
the server it's enough that anyone looks up /mnt/b/D afterwards.
nfs_lookup() finds the cached directory inode and d_splice_alias()
moves the existing dentry under the root of /mnt/b.

Now ".." from the old working directory lands in /mnt/b which isn't
reachable from /mnt/a at all. That works from inside a chroot to /mnt/a
as well. And if the root of the export is mounted too and someone walks
down to b/sub through it then the root of /mnt/b gets spliced in below
it and ".." climbs all the way up to the root of the exported
filesystem.

This reproduces on v7.4-rc3 with a single ext4 filesystem exported by
knfsd and both subdirectories mounted over loopback. With this patch
applied ".." fails with ENOENT instead.

Only mounts whose root is s_root are affected, i.e. the subtree that got
mounted first and bind mounts of its root. Mounts with nosharecache get
their own superblock.

Reintroduce SB_I_MULTIROOT and raise it again in nfs_get_tree_common()
where nfs_fs_mount_common() used to raise it. Like before nfs raises it
on every superblock it may share, independent of the protocol version.
That means ".." on such superblocks always goes through is_subdir()
again.

Fixes: f2aedb713c28 ("NFS: Add fs_context support.")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261118-work-nfs-multiroot-v1-1-66e4458b7d32@kernel.org
Acked-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/namei.c                     |    4 ++--
 fs/nfs/super.c                 |    2 ++
 include/linux/fs/super_types.h |    1 +
 3 files changed, 5 insertions(+), 2 deletions(-)

--- a/fs/namei.c
+++ b/fs/namei.c
@@ -822,8 +822,8 @@ static bool path_connected(struct vfsmou
 {
 	struct super_block *sb = mnt->mnt_sb;
 
-	/* Bind mounts can have disconnected paths */
-	if (mnt->mnt_root == sb->s_root)
+	/* Bind mounts and multi-root filesystems can have disconnected paths */
+	if (!(sb->s_iflags & SB_I_MULTIROOT) && (mnt->mnt_root == sb->s_root))
 		return true;
 
 	return is_subdir(dentry, mnt->mnt_root);
--- a/fs/nfs/super.c
+++ b/fs/nfs/super.c
@@ -1340,6 +1340,8 @@ int nfs_get_tree_common(struct fs_contex
 		error = nfs_get_cache_cookie(s, ctx);
 		if (error < 0)
 			goto error_splat_super;
+		if (!(server->flags & NFS_MOUNT_UNSHARED))
+			s->s_iflags |= SB_I_MULTIROOT;
 	}
 
 	error = nfs_get_root(s, fc);
--- a/include/linux/fs/super_types.h
+++ b/include/linux/fs/super_types.h
@@ -359,5 +359,6 @@ struct super_block {
 #define SB_I_NOIDMAP	0x00002000	/* No idmapped mounts on this superblock */
 #define SB_I_ALLOW_HSM	0x00004000	/* Allow HSM events on this superblock */
 #define SB_I_NO_DATA_INTEGRITY	0x00008000 /* fs cannot guarantee data persistence on sync */
+#define SB_I_MULTIROOT	0x00010000	/* Multiple roots to the dentry tree */
 
 #endif /* _LINUX_FS_SUPER_TYPES_H */


