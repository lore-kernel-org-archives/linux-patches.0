Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444234;
	b=3nj6P2l3cEM7ZepWfPa99Wa9uMIqG+RCJ2Q6qe6uSdtGH5MFbN7FintSb+37OTOZ8lOA
	 8sPbTlD0eQPdeGoQB7QpCbTZVyutMTMcflTxGRarR8mBoBk/oIKydIr6kP80T7Z0jAKZV
	 qfEQlssvW3VURKxCJtRHx6majC+T3DZkiOcCbsgNtCS7JZmL1m7tC5xVS/rLa0a4Mrhqu
	 SvrckqR2MFIYTCb5pHn/UuYkHIbOKy76UgHwpbchuseeM/xxGf3/v3Mxco8RgjhrEd0GJ
	 PKiZhe5Lm0MI/JpPQQ2GitAQ1DDAoWoGrle4cXymhZF8+wP52ZZ0a2laFvJ9OHuTUDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wvfJHrTLsAn0hWM3u1pw8YqO54U3mYRSjSIaywVaLnk=;
	b=st8HVpf6MrGRmhNjASfK/59jRg9phOrWZXulkEcOrFCmf+Gl13KFlTAJZmfF/TWNnlgm
	 wdazM7477EotTjjLz2uPC7JKd1JUgzFWuUWSTnHq6Wgyuo0Iy7PDIYLyv5dW18Qfg9PiU
	 Kv+mZqf7Bo7czbeLaw8poF3HTAbBq2IGyxu9j8DoEjbU3hvf61X8ieX4gxfzLp+PSzQHk
	 oDrwV74FnrL3CggiH9tk1ItZrlZ4dc9rt9dSM/Xv2L+I2zTRieJMbSXWmY+RhvJ1TeG8g
	 eSSQsSi9TpBAkHmFfOUtzdUegw8Jj6z/0xa5BV/cQ2I3dkEo98DBOywRsuHGlh037xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sqiT2I1R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD08606A32F;
	Wed, 16 Dec 2026 18:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sqiT2I1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C60461F0156E;
	Wed, 16 Dec 2026 18:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444234;
	bh=wvfJHrTLsAn0hWM3u1pw8YqO54U3mYRSjSIaywVaLnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sqiT2I1RRII4WZUhaF0HPKA2IB//yM7p+289VC6xG/T81PjTOwoJMED1R4Q3ZoGcp
	 LJBoSuA1SG61Xt9ZMiU58+hyCAAwDnwBsarSRiWCDU03URaPzJo0+dD7L78Z93/RUN
	 tIihbfK2GpmD/ntzwLgFV2Ozm/zDlQBdFGLSXBKk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksa Sarai <cyphar@cyphar.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 010/540] namespace: allow bind mounts of ephemeral procfs files again
Date: Wed, 16 Dec 2026 15:44:27 +0100
Message-ID: <20261216145246.499453647@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit aad0a8ec0312234fb5d52598399c5cb7a2ad1a3b ]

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
[ sashal: Moved the cant_mount() check from d_set_mounted() to propagate_one() because bind mounts reserve a mountpoint on the source root. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/dcache.c |  4 +---
 fs/pnode.c  | 17 ++++++++++++++---
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 111ada96c33b0..ea37743bfe9d5 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1514,8 +1514,6 @@ EXPORT_SYMBOL(path_has_submounts);
  *
  * Only one of d_invalidate() and d_set_mounted() must succeed.  For
  * this reason take rename_lock and d_lock on dentry and ancestors.
- * Likewise for dont_mount() which marks a dentry that is being removed
- * under d_lock.
  */
 int d_set_mounted(struct dentry *dentry)
 {
@@ -1532,7 +1530,7 @@ int d_set_mounted(struct dentry *dentry)
 		spin_unlock(&p->d_lock);
 	}
 	spin_lock(&dentry->d_lock);
-	if (!d_unlinked(dentry) && !cant_mount(dentry)) {
+	if (!d_unlinked(dentry)) {
 		ret = -EBUSY;
 		if (!d_mountpoint(dentry)) {
 			dentry->d_flags |= DCACHE_MOUNTED;
diff --git a/fs/pnode.c b/fs/pnode.c
index 468e4e65a615d..f4b6508a802cd 100644
--- a/fs/pnode.c
+++ b/fs/pnode.c
@@ -224,8 +224,8 @@ static inline bool peers(struct mount *m1, struct mount *m2)
 
 static int propagate_one(struct mount *m)
 {
-	struct mount *child;
-	int type;
+	struct mount *child, *q;
+	int type, err;
 	/* skip ones added by this propagate_mnt() */
 	if (IS_MNT_NEW(m))
 		return 0;
@@ -269,7 +269,18 @@ static int propagate_one(struct mount *m)
 	last_dest = m;
 	last_source = child;
 	hlist_add_head(&child->mnt_hash, list);
-	return count_mounts(m->mnt_ns, child);
+	err = count_mounts(m->mnt_ns, child);
+	if (err || !cant_mount(child->mnt.mnt_root))
+		return err;
+
+	/* What is already there would end up on this root. */
+	read_seqlock_excl(&mount_lock);
+	q = __lookup_mnt(&m->mnt, mp->m_dentry);
+	/* A moved first_source is gone from there by then. */
+	if (q && q != first_source)
+		err = -ENOENT;
+	read_sequnlock_excl(&mount_lock);
+	return err;
 }
 
 /*
-- 
2.53.0



