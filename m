Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442435;
	b=ZzEj375H0ZNFRE86ZHnUacb051CL1hVpSotlpV++u6wVuvnK9yvPQJu5nPxiLJR4/g0O
	 nYhajmZMipRKip6IOBDzQXa8T9o7YZK9pL4CL86g4fHZWO8aVo4rbJuZXEDyfodskBQ9F
	 sttsVYh9soz4yntcewtkYaXJPZNWgtX+3M5eCCnk3EuyelpR0/yrHdVnf9Bs9MeL0R+G+
	 q8zcxSrvtQiM3pN8bbC3ZdEArAvu+1UdEZsxTvHuuaVz1XxJ+tWrDqk54AB1aLDt4O2zJ
	 ROawtKqbFUSU+A9IUjYo3Bmetdd5zreYPL65EqHOF23I0BegHNDgF3nmPMWWnrT5VFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=csfpxhzhAlheGVBEhPnyFootd9EsvqS3nYSkIA7im2c=;
	b=bOkJejxfwQ9E0vcNymAKFzI2JYAapNk5CdQ4Yfv9DQwD3kQ2zT8301vKTTry/5taxHlv
	 zUl/0MKDCLbIu67XnZDUEHEQc01Q4ApO9SlyYbIO3foOvESHAXYm6U4koTlaGXustxOu2
	 BmbTIzuGAIhsmvyHVVyO85wsNJ52IJ5vNmtzNyRV2FrV+t/Ph+pQwBfsyq+1d1vmMLS4T
	 1Ns5O90ED69VnnTP8QtnfjwchB5dzQbkJNb3w/+NgmV4GlQlxKJ0ZP2iN0hz6UqIRo04v
	 99HJCLxX6pO6qvpT70PH9hIPFt2X9XuSf9uEXORozfFVb+o0Q1h3o4QnnZcBh3sGQXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UIOzP+15;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA00F606A31D;
	Wed, 16 Dec 2026 17:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UIOzP+15
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EC771F00936;
	Wed, 16 Dec 2026 17:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442435;
	bh=csfpxhzhAlheGVBEhPnyFootd9EsvqS3nYSkIA7im2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UIOzP+15JvtUEzwxe4DXI+C9Critg1I97nRP2zHKxq9VVHZ/9ae+1iiugoPuEwSk4
	 kxguna9+R2XhHcfF7EnjZsVDkgB+n2fkjYDNqr8LtxagyrGS8+oLA+gE3IpEAv7x7A
	 aNTtwPZXsAbfeFmzpmFAij6w9N+tyke5EunvxcEA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksa Sarai <cyphar@cyphar.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 008/631] namespace: allow bind mounts of ephemeral procfs files again
Date: Wed, 16 Dec 2026 15:43:04 +0100
Message-ID: <20261216145254.068674819@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced mount_goes_beneath() with the existing beneath flag in attach_recursive_mnt() and a lookup under mount_lock in propagate_one(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/dcache.c    |  4 +---
 fs/namespace.c |  9 +++++++++
 fs/pnode.c     | 15 +++++++++++++--
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 818a9cb8f016d..2d828cb3d13d1 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1517,8 +1517,6 @@ EXPORT_SYMBOL(path_has_submounts);
  *
  * Only one of d_invalidate() and d_set_mounted() must succeed.  For
  * this reason take rename_lock and d_lock on dentry and ancestors.
- * Likewise for dont_mount() which marks a dentry that is being removed
- * under d_lock.
  */
 int d_set_mounted(struct dentry *dentry)
 {
@@ -1535,7 +1533,7 @@ int d_set_mounted(struct dentry *dentry)
 		spin_unlock(&p->d_lock);
 	}
 	spin_lock(&dentry->d_lock);
-	if (!d_unlinked(dentry) && !cant_mount(dentry)) {
+	if (!d_unlinked(dentry)) {
 		ret = -EBUSY;
 		if (!d_mountpoint(dentry)) {
 			dentry->d_flags |= DCACHE_MOUNTED;
diff --git a/fs/namespace.c b/fs/namespace.c
index 7d96beb50e835..183655898678d 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2353,6 +2353,15 @@ static int attach_recursive_mnt(struct mount *source_mnt,
 	if (IS_ERR(smp))
 		return PTR_ERR(smp);
 
+	/*
+	 * Don't mount on top of a root that dont_mount() was called on. It's
+	 * a mountpoint now so a later detach_mounts() will find it.
+	 */
+	if (beneath && cant_mount(smp->m_dentry)) {
+		err = -ENOENT;
+		goto out;
+	}
+
 	/* Is there space to add these mounts to the mount namespace? */
 	if (!moving) {
 		err = count_mounts(ns, source_mnt);
diff --git a/fs/pnode.c b/fs/pnode.c
index daf19052d60f9..0a0f78bf53973 100644
--- a/fs/pnode.c
+++ b/fs/pnode.c
@@ -224,7 +224,7 @@ static inline bool peers(const struct mount *m1, const struct mount *m2)
 static int propagate_one(struct mount *m, struct mountpoint *dest_mp)
 {
 	struct mount *child;
-	int type;
+	int type, err;
 	/* skip ones added by this propagate_mnt() */
 	if (IS_MNT_NEW(m))
 		return 0;
@@ -268,7 +268,18 @@ static int propagate_one(struct mount *m, struct mountpoint *dest_mp)
 	last_dest = m;
 	last_source = child;
 	hlist_add_head(&child->mnt_hash, list);
-	return count_mounts(m->mnt_ns, child);
+	err = count_mounts(m->mnt_ns, child);
+	if (!err && cant_mount(child->mnt.mnt_root)) {
+		struct mount *q;
+
+		read_seqlock_excl(&mount_lock);
+		q = __lookup_mnt(&m->mnt, dest_mp->m_dentry);
+		/* A moved source is gone from there by then. */
+		if (q && q != first_source)
+			err = -ENOENT;
+		read_sequnlock_excl(&mount_lock);
+	}
+	return err;
 }
 
 /*
-- 
2.53.0



