Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440282;
	b=c3k4wOM28pMMpA0euYUEdhJSHS6FLth5f5hBJdFU3+NCYLsDlSdfuF5xeeRorOycTAF4
	 GKYoaEzgmXw7ZYWT2pEAUu6BpjLuTDx/u5kSEFHiuJ2xSOwq6XS1STUPk9plGmsseRK5v
	 D/pIWQAhkAHWXr5/Nu7Z0LrkBejks1lhQ7hmRpi+1v9jbdeFLUBTrZcLsNh8/JWNLGWYx
	 Jg5OopuxD0Nl+7JQMIfjAA5hG6BthiFwKDMQBWfdoyfbCAi+6sUrHKioCTtCnjZS82qjd
	 aDQkRyVQW4SGT4igiZUemWW7mluZkifllm5CAHb9ULM2HoQEJAZ93/CT0pLscZVB4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tev6NfKC3fhTw2CwmjfWMeYvzEe0heguQ5l7hObRi1Y=;
	b=cKVkAO/PN0tlxZgoyJbdBZegGsDSx+Dktjs55nDqPmzolG0SfudrR0MFQ+3GIMGKCbnJ
	 OEbpHlAP7MKO/4kKWDuld9YCLVvX1DzhhF1gYmjc9q+6doTfGpsGn2rXdOyNEGcpNJR0S
	 EHO4ASgSk4QS5N9+ooh0Q9ocbEbh1FmJ52iMozsK5iGB8Sl5o4YJF4R4X70jiFRpWaFS4
	 FrMg9wcJxIFBQ6W1FThMyvMMh+U/pRIIWPaKXIA/2BVRujM3SQ/9qrsk7gop4bqQp0zul
	 +DBlweEnRQtM5UjSZWIxwTYX8jdqcOMgXBoZ7j4GuB2mgM1iTS6guo7juBJNQXabwVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h3P9VPVg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FEC606A320;
	Wed, 16 Dec 2026 16:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h3P9VPVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56AD1F00936;
	Wed, 16 Dec 2026 16:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440282;
	bh=tev6NfKC3fhTw2CwmjfWMeYvzEe0heguQ5l7hObRi1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h3P9VPVgPeVi9nu/w+/2Lpmw+s6tD+cLjGjsL8FyIIiu9yt3x/NPNxUIilCOG5I0e
	 s6v9B/alcJb6bEIv0DKYCOz4HGFOmZXzXZqyr6Wqql/bT5gpgrClCADESfHo7fqXrf
	 qNO6s7cfGawDkmeWwd3V0qpl25SMcufamFk+5tJ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aleksa Sarai <cyphar@cyphar.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 006/747] namespace: allow bind mounts of ephemeral procfs files again
Date: Wed, 16 Dec 2026 15:41:16 +0100
Message-ID: <20261216145305.685903763@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Split the upstream helper’s mountability check between attach_recursive_mnt() for the source and propagate_one() for propagated copies. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/dcache.c    |  4 +---
 fs/namespace.c |  9 +++++++++
 fs/pnode.c     | 15 +++++++++++++--
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 55270ad327b48..34b2ee7db3014 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1390,8 +1390,6 @@ EXPORT_SYMBOL(path_has_submounts);
  *
  * Only one of d_invalidate() and d_set_mounted() must succeed.  For
  * this reason take rename_lock and d_lock on dentry and ancestors.
- * Likewise for dont_mount() which marks a dentry that is being removed
- * under d_lock.
  */
 int d_set_mounted(struct dentry *dentry)
 {
@@ -1408,7 +1406,7 @@ int d_set_mounted(struct dentry *dentry)
 		spin_unlock(&p->d_lock);
 	}
 	spin_lock(&dentry->d_lock);
-	if (!d_unlinked(dentry) && !cant_mount(dentry)) {
+	if (!d_unlinked(dentry)) {
 		ret = -EBUSY;
 		if (!d_mountpoint(dentry)) {
 			dentry->d_flags |= DCACHE_MOUNTED;
diff --git a/fs/namespace.c b/fs/namespace.c
index d188ad61f40ae..8c32774b1a556 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2527,6 +2527,15 @@ static int attach_recursive_mnt(struct mount *source_mnt,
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
index 425f566e52459..a7782e4a9541b 100644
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



