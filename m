Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379602;
	b=AsjW6vfofJubA9rDTGLaz2wxTRYI4haSmwiRAs3QsPZsHzodv5KC5rtDmaHubkBjZfnV
	 3IXp5qmEwSD42Z61LMD+zpH/MTWPzWAVY9PzHsiLCsr9k8Qycm0BNjRe6q0wVd82Yvf0W
	 Zie53zqfARtmRCV8c4EbWJzhmYKN/EyQynJSmacq6tj8Bus6W/BBqTRjOGSSyLR7vYayL
	 lEZLPY4rYUYsAe1dZLgsIBPV6PTdMT+Df+W/ycZAipNaXqPpbKQFieDwJv8hLK9+JvhZi
	 coC8rrs0vLdZzdjfvb6O1YEQ6MUUhbZLlxUqsZ9cl9xkfwBX9dVLQk+1RD/HZNgEYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EzoPZH/iUd1c86vxPwSHOdVkMnZIFEvySSyAx91E8fo=;
	b=rIO7DiAB+Xibvt2aESTkxhlYd398T1yWrrW2DQanxeDExAFiYq6hIkkrBgcng395QrIM
	 jUhIQww/q52QampQpOfIDZhEsJvozxnOZWXJNnbuACK46PE6Jq/KjbntiK55bn0LkSCks
	 Y/LrzfvTCfN4TTUA0bG+LDrUFQJRD+iPpVkmigub9Sojyt4GuZkcXrpYMUNO69yaN0dVJ
	 DcV7/QsYTHIvC/fy/yu+Dc2F6VWzeg8O+e5cFQxEkOQs2DjMWYl8N0NzYqqGdhZ3NUuPa
	 85LPgEvd2LEBFKo4miz62gNcSG4p5z1amVTLUXlFsGZQQFn+dkxbj7e1Kt+ONFCRMKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dv2yiN9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54824606A322;
	Fri,  4 Dec 2026 10:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dv2yiN9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9381F000C2;
	Fri,  4 Dec 2026 10:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379602;
	bh=EzoPZH/iUd1c86vxPwSHOdVkMnZIFEvySSyAx91E8fo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dv2yiN9x7Pa3IRsTWNORi3mhLwDJ3Vy/O8yqOhlNKKUrR/D4qcZNs+bPpscVkLQYr
	 P62QDAZ8ZEcWIh5kB18qP0DQTsFpO+HCjLgebZIp8P56so/rFyrW7QPkkeKw6HsoQd
	 uGs3fVXxRsVMOobwTTRFoKsj3Auj5edn4VMnBdcE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0024/1059] fs/9p: switch vfsmount to use v9fs_get_new_inode
Date: Fri,  4 Dec 2026 18:52:35 +0900
Message-ID: <20261204100644.661022791@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Eric Van Hensbergen <ericvh@kernel.org>

[ Upstream commit fe1371d0f8c6a9aa4441ddd09ea6d4f31b975a81 ]

In the process of cleaning up inode number allocation, I noticed several functions which didn't use the standard helper
allocators.  This patch fixes the allocation in the mount entrypoint.

Signed-off-by: Eric Van Hensbergen <ericvh@kernel.org>
Stable-dep-of: 8bb0279930cc ("9p: skip intermediate directory entry name copy in p9dirent_read()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/9p/vfs_super.c | 29 +----------------------------
 1 file changed, 1 insertion(+), 28 deletions(-)

diff --git a/fs/9p/vfs_super.c b/fs/9p/vfs_super.c
index 7c35347f1d9be..1266b80ba1032 100644
--- a/fs/9p/vfs_super.c
+++ b/fs/9p/vfs_super.c
@@ -113,7 +113,6 @@ static struct dentry *v9fs_mount(struct file_system_type *fs_type, int flags,
 	struct inode *inode = NULL;
 	struct dentry *root = NULL;
 	struct v9fs_session_info *v9ses = NULL;
-	umode_t mode = 0777 | S_ISVTX;
 	struct p9_fid *fid;
 	int retval = 0;
 
@@ -143,7 +142,7 @@ static struct dentry *v9fs_mount(struct file_system_type *fs_type, int flags,
 	else
 		sb->s_d_op = &v9fs_dentry_operations;
 
-	inode = v9fs_get_inode(sb, S_IFDIR | mode, 0);
+	inode = v9fs_get_new_inode_from_fid(v9ses, fid, sb);
 	if (IS_ERR(inode)) {
 		retval = PTR_ERR(inode);
 		goto release_sb;
@@ -155,32 +154,6 @@ static struct dentry *v9fs_mount(struct file_system_type *fs_type, int flags,
 		goto release_sb;
 	}
 	sb->s_root = root;
-	if (v9fs_proto_dotl(v9ses)) {
-		struct p9_stat_dotl *st = NULL;
-
-		st = p9_client_getattr_dotl(fid, P9_STATS_BASIC);
-		if (IS_ERR(st)) {
-			retval = PTR_ERR(st);
-			goto release_sb;
-		}
-		d_inode(root)->i_ino = v9fs_qid2ino(&st->qid);
-		v9fs_stat2inode_dotl(st, d_inode(root), 0);
-		kfree(st);
-	} else {
-		struct p9_wstat *st = NULL;
-
-		st = p9_client_stat(fid);
-		if (IS_ERR(st)) {
-			retval = PTR_ERR(st);
-			goto release_sb;
-		}
-
-		d_inode(root)->i_ino = v9fs_qid2ino(&st->qid);
-		v9fs_stat2inode(st, d_inode(root), sb, 0);
-
-		p9stat_free(st);
-		kfree(st);
-	}
 	retval = v9fs_get_acl(inode, fid);
 	if (retval)
 		goto release_sb;
-- 
2.53.0



