Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384772;
	b=SJgTcF6adOr/RaddIpbykVfjE98Lh6L/zS8JkeA+A/x3tp+AQoScBO7fnG4cvsRqqCnm
	 ftsLMLqUNCMA/6AexRH3eYOBmEXeMOmVhfV3drc9x16XaFolGsUN2egd3HoIV6lP486J2
	 9Y0ayzs7658DwXOyz34cKJg4oqifwDDLNeC80xtQEDbnnAIYwP1kz4cRO09ZXLk2pzM+8
	 VtUWqBMfnRYCOv8ZuOeGPGUTZVRhz6cy30I4i4KrooJnyJTP4Hn7PguZAROdGd+esM7AD
	 LIjWjU1k021Fz/UoVGEYBaFa/iQ/8TYeuNnYDDuEphpNBzxWQbsJKjXSsMcsQgvWtyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384772;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OgibqRp5g9psLVWQw0npIpMXBbapb9RonNDIZtO6VRY=;
	b=EEi/jcCV2Q5DbP2cx3F3GV7yQ238vMtB/YgjKs37d/1KdCXtvo9XXStU61YC4OMLyC+o
	 GkalPGHi2QU7rmDxaSc0NLy3stW/ABPIfjzCTz89+WlmSwR6V+Km+tufSknVfSd+CN8Ri
	 OWb7XclKA/oXBVpz1FjOliLmny/TlNfD7SmRmMjy8MxHUT9jY3n+OS3VsVbO+RfMWj7H4
	 q7Q8H0gOV7FoNSwQ7mUl1qZa88ZKAySWOWrDToylDtjwepz0xKfZvJrjYz+HIwP+T0iZ4
	 5E+GHXm6qC+uGQt9BgjsBTx6Z3ZVtCswO0/E2Is+fOJIjJ0ffvjxNQhEWEVFmZD55dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xjFlkxu1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095FF606A335;
	Fri,  4 Dec 2026 11:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xjFlkxu1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77ACC1F000CE;
	Fri,  4 Dec 2026 11:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384771;
	bh=OgibqRp5g9psLVWQw0npIpMXBbapb9RonNDIZtO6VRY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xjFlkxu1oL3AIB5Q8wDx3jY53J0bFLGK+TX8EcyXrmFhvVT62brN53nyv+b7KSb74
	 +V2hdMNvgsKYb9JYr3nVKMjWuhxeJC5fT422zeSYfx5TzJRDHMjzM0KVGPq+mKXwVG
	 Y/EKxrjDdoCFRkW8IcOUTTqIaeFj5sh3qpvZZmUU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Goldstein <amir73il@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	Daehyeon Ko <4ncienth@gmail.com>
Subject: [PATCH 6.6 0280/1167] fs: make sure to call fsnotify_inoderemove() only once when inode is dead
Date: Fri,  4 Dec 2026 18:55:07 +0900
Message-ID: <20261204100709.343167487@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Amir Goldstein <amir73il@gmail.com>

[ Upstream commit 669bb5af15d41a21359d00a441490f87a88eb52a ]

Daehyeon reported a race wherein fsnotify_removeinode() can be called
when inode still has a live alias.  This can lead to several undesired
outcomes such as crashes in fsnotify code or avoidance of inode mark
notifications.

Check that inode is really "dead", meaning no nlink and no more aliases
before calling fsnotify_inoderemove() for final cleanup of inode marks.
Also do not allow open_by_handle() to add new aliases to a "dead" inode.

Ideally, we'd call fsnotify_inoderemove() once last inode reference is
dropped to make things simpler. Alas fsnotify inode marks currently hold
inode references and thus this doesn't work. Once we teach fsnotify to
avoid holding inode references, these games with dead inodes can go as
well.

Reported-and-tested-by: Daehyeon Ko <4ncienth@gmail.com>
Closes: https://lore.kernel.org/linux-fsdevel/20260827045007.3831259-1-4ncienth@gmail.com/
CC: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260902164924.1333135-2-jack@suse.cz
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Adapted the recheck to the __d_instantiate_anon() helper present in this tree, with older d_u.d_alias and d_u.d_rcu field names and no waiters reset. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/dcache.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index c0d7ab8c5aab0..2a15d88527916 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -382,6 +382,17 @@ static void dentry_free(struct dentry *dentry)
 		call_rcu(&dentry->d_u.d_rcu, __d_free);
 }
 
+/*
+ * If inode is unlinked and doesn't have any aliases (i.e., all fds pointing to
+ * it are closed), it is pretty much dead. Except that file handle lookup could
+ * still revive it which causes issues to fsnotify. So once inode reaches this
+ * state we make sure to block creating any new aliases.
+ */
+static bool inode_notify_dead(struct inode *inode)
+{
+	return !inode->i_nlink && hlist_empty(&inode->i_dentry);
+}
+
 /*
  * Release the dentry's inode, using the filesystem
  * d_iput() operation if defined.
@@ -391,14 +402,16 @@ static void dentry_unlink_inode(struct dentry * dentry)
 	__releases(dentry->d_inode->i_lock)
 {
 	struct inode *inode = dentry->d_inode;
+	bool notify_dead;
 
 	raw_write_seqcount_begin(&dentry->d_seq);
 	__d_clear_type_and_inode(dentry);
 	hlist_del_init(&dentry->d_u.d_alias);
 	raw_write_seqcount_end(&dentry->d_seq);
+	notify_dead = inode_notify_dead(inode);
 	spin_unlock(&dentry->d_lock);
 	spin_unlock(&inode->i_lock);
-	if (!inode->i_nlink)
+	if (notify_dead)
 		fsnotify_inoderemove(inode);
 	if (dentry->d_op && dentry->d_op->d_iput)
 		dentry->d_op->d_iput(dentry, inode);
@@ -2098,7 +2111,10 @@ static struct dentry *__d_instantiate_anon(struct dentry *dentry,
 
 	security_d_instantiate(dentry, inode);
 	spin_lock(&inode->i_lock);
-	res = __d_find_any_alias(inode);
+	if (!inode_notify_dead(inode))
+		res = __d_find_any_alias(inode);	/* recheck under lock */
+	else
+		res = ERR_PTR(-ESTALE);
 	if (res) {
 		spin_unlock(&inode->i_lock);
 		dput(dentry);
@@ -2145,7 +2161,12 @@ static struct dentry *__d_obtain_alias(struct inode *inode, bool disconnected)
 	if (IS_ERR(inode))
 		return ERR_CAST(inode);
 
-	res = d_find_any_alias(inode);
+	spin_lock(&inode->i_lock);
+	if (!inode_notify_dead(inode))
+		res = __d_find_any_alias(inode);	/* existing alias? */
+	else
+		res = ERR_PTR(-ESTALE);
+	spin_unlock(&inode->i_lock);
 	if (res)
 		goto out_iput;
 
-- 
2.53.0



