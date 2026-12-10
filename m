Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911953;
	b=OzAwj2teNcYQjyezUDJrL/bd4kXZ+QjrQPDdBNN8NowENY8u6NQl0LqVYvcyTzmqTFqv
	 d1TwYudqFdWqmfFVjCygdWd/GispaIOCtaJY/90MnB/scTMXFC/iKY9qrLhnbK7XGGbId
	 GpPDzRtjh0+4e3aJmn/HTyYDBWGPC/3Za8D5xIZTdXmjojM/HOExzMp41fZlApm4SNgF2
	 ygNEys1q5UcBJEmAOJqqtjdVCFGnzdM/XF0wnx+No3491Q+dkjnb75tiAlYasJ8AFGEwG
	 wx0N5PWRMe9kJJnV+1AA0SY+Jo7aMrxBzqVtUxp8G2IkEPIfjhBtJQPl15FMsPDYRAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YndinqGqJCo8/Rx2nbsSVZu8/LoDjmnwuSfMOJ2nd80=;
	b=QGgSXQ4Wz4RezE0j9duZqMZmjqngPht9bqA/rj0iSRqnsLN44TTneyH4SdGpML3xRYIS
	 aZ1jWB3GdqpGmKn88TctSTrwoQwOEaYNMr1zWacOQk1gMG6KSOf0e3Zt+18pxTMZA3zuO
	 CcPbWZ79ChXVS8GWQe7mvVnLKZGgUigFOj9DoR1N243OB1uKJnQYrKYCkd/VqRJwq+KUO
	 4MFx+KAbhvjsdwaurak3Clyx3ObAdmW2QzPy/atWjyiZls9xPoGG2bb8fXaZUDIJBpCKY
	 AHusUARxVi0qD5BPWg8eOoXwEJPYb1YpFZdpqWmewGn2amu0tUAmEMX359jBQAIidoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wRbAgfec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A020606A330;
	Thu, 10 Dec 2026 14:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wRbAgfec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A502B1F0092B;
	Thu, 10 Dec 2026 14:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911953;
	bh=YndinqGqJCo8/Rx2nbsSVZu8/LoDjmnwuSfMOJ2nd80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wRbAgfecIhu6ozt+bESF3y6PqJwXQOLrVcA8DlQKG4snbAoNyXSd8N7pa/0DZMAB0
	 h8/GKYEgvXjzgORaGwtK3ONncGUvo9yuTVQDS3kdiSssZoytsropzYk5/f4EDLAe+b
	 n5701NrivxD8jY3U/DifWF3Jt5YA+vH6KxuCUJao=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksa Sarai <cyphar@cyphar.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.18 103/588] namespace: allow bind mounts of ephemeral procfs files again
Date: Thu, 10 Dec 2026 14:32:55 +0100
Message-ID: <20261210134034.721080167@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Brauner <brauner@kernel.org>

commit aad0a8ec0312234fb5d52598399c5cb7a2ad1a3b upstream.

Commit 75f4197f1e11 ("dcache: don't put a mountpoint on a dentry that's
being removed") made d_set_mounted() refuse dentries that dont_mount()
was called on. I overlooked that procfs calls dont_mount() on the files
in /proc/<pid>/{fd,fdinfo,map_files} and below /proc/<pid>/net when it
creates them and that attach_recursive_mnt() makes a mountpoint out of
the root of every source in case it goes beneath a mount. So
bind-mounting one of these files fails with ENOENT now. libpathrs does
that in its tests, e.g., by bind-mounting /proc/1/fd/0 over
/proc/self/exe.

Nothing may be mounted on top of these files but they can be the source
of a mount. So drop the check from d_set_mounted() again and refuse such
a root only if the source or one of its copies would go beneath a mount
that is already there. attach_recursive_mnt() checks the source and
propagate_mnt() checks each copy right after making it. The root is a
mountpoint by then so either we see the flag or detach_mounts() finds
the mount, same as before.

Fixes: 75f4197f1e11 ("dcache: don't put a mountpoint on a dentry that's being removed")
Cc: stable@vger.kernel.org
Reported-by: Aleksa Sarai <cyphar@cyphar.com>
Link: https://patch.msgid.link/20261126-work-mount-cant_mount-v1-1-781d911a32e1@kernel.org
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/dcache.c    |    5 ++---
 fs/namespace.c |   25 +++++++++++++++++++++++++
 fs/pnode.c     |    6 ++++++
 fs/pnode.h     |    2 ++
 4 files changed, 35 insertions(+), 3 deletions(-)

--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1447,8 +1447,7 @@ static __cacheline_aligned_in_smp DEFINE
  *
  * Only one of d_invalidate() and d_set_mounted() must succeed.  For
  * this reason take rename_lock, d_set_mounted_lock and d_lock on dentry
- * and ancestors.  Likewise for dont_mount() which marks a dentry that
- * is being removed under d_lock.
+ * and ancestors.
  */
 int d_set_mounted(struct dentry *dentry)
 {
@@ -1466,7 +1465,7 @@ int d_set_mounted(struct dentry *dentry)
 		spin_unlock(&p->d_lock);
 	}
 	spin_lock(&dentry->d_lock);
-	if (!d_unlinked(dentry) && !cant_mount(dentry)) {
+	if (!d_unlinked(dentry)) {
 		ret = -EBUSY;
 		if (!d_mountpoint(dentry)) {
 			dentry->d_flags |= DCACHE_MOUNTED;
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2517,6 +2517,21 @@ int count_mounts(struct mnt_namespace *n
 	return 0;
 }
 
+/*
+ * Would @source_mnt or a copy of it go beneath a mount that is already at
+ * @mp on @parent? Call under namespace_sem, without mount_lock.
+ */
+bool mount_goes_beneath(struct mount *parent, struct mountpoint *mp,
+			struct mount *source_mnt)
+{
+	struct mount *q;
+
+	guard(mount_locked_reader)();
+	q = __lookup_mnt(&parent->mnt, mp->m_dentry);
+	/* a moved @source_mnt is gone from there by then */
+	return q && q != source_mnt;
+}
+
 enum mnt_tree_flags_t {
 	MNT_TREE_BENEATH = BIT(0),
 	MNT_TREE_PROPAGATION = BIT(1),
@@ -2633,6 +2648,16 @@ static int attach_recursive_mnt(struct m
 	if (err)
 		return err;
 
+	/*
+	 * Don't mount on top of a root that dont_mount() was called on. It's
+	 * a mountpoint now so a later detach_mounts() will find it.
+	 */
+	if (cant_mount(root.mp->m_dentry) &&
+	    mount_goes_beneath(dest_mnt, dest_mp, source_mnt)) {
+		err = -ENOENT;
+		goto out;
+	}
+
 	/* Is there space to add these mounts to the mount namespace? */
 	if (!moving) {
 		err = count_mounts(ns, source_mnt);
--- a/fs/pnode.c
+++ b/fs/pnode.c
@@ -351,6 +351,12 @@ int propagate_mnt(struct mount *dest_mnt
 			err = count_mounts(n->mnt_ns, this);
 			if (err)
 				break;
+			/* what is already there would end up on this root */
+			if (cant_mount(topmost_overmount(this)->mnt.mnt_root) &&
+			    mount_goes_beneath(n, dest_mp, source_mnt)) {
+				err = -ENOENT;
+				break;
+			}
 			type = CL_MAKE_SHARED;
 		} while ((n = next_peer(n)) != m);
 	}
--- a/fs/pnode.h
+++ b/fs/pnode.h
@@ -59,6 +59,8 @@ struct mount *copy_tree(struct mount *,
 bool is_path_reachable(struct mount *, struct dentry *,
 			 const struct path *root);
 int count_mounts(struct mnt_namespace *ns, struct mount *mnt);
+bool mount_goes_beneath(struct mount *parent, struct mountpoint *mp,
+			struct mount *source_mnt);
 bool propagation_would_overmount(const struct mount *from,
 				 const struct mount *to,
 				 const struct mountpoint *mp);


