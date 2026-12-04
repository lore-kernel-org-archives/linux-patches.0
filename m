Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379755;
	b=PPqXRvC79mqw8eHsVy40OIIoznVaAzWQilKfRXx2nrNPHfXYPXSzWZHLMfmOUY39E1T1
	 nMYrTUp0BV2n8nUINNAZgR1b07obfwEfwHkmGW3V36PqNir7BV++nTR4Ba7bvjJhzm1W8
	 4Lf39Wbc8vnANURiXcwq+m5AdkdASTRzPoXiWD+aAoMhYwvCq5Pz7j7/Wuz37mzXyXloH
	 QJZBApgdxvF52lNIXl0pO/Jb1YLtti4gofuvGnMeJEir2zP4r6w5TOUKbdZDiAQlWK6mH
	 exOtrrXH283g9V8bKyB/382GYJ+wnpdgYpZV89x7mWzkcDdPHYxdG8+hLKwQ9Z7PNkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N9y/i4UMtmYn0QDc2uTsAMdcQmr7GYgTa6SHR4Cqta0=;
	b=3K11bGtT04czVngiTbTwKpsmWWn+5HjR3w9pDqzLbC22zB19XH2T2QZXZcpAPVlbU0Gs
	 V+GEPHV1a/5XQEN4Yw1KimG7Yqh2RDHkQEbDoIXMIDusURyIXPXVT3Cf6frDkzuL/1KKs
	 KTvJlhpIJlFzJeHFJ/3AbF5pCDIQ/QSlPiGsz7JJ4STV3ZQW5YSU0khW6DnUx6t9ePsIA
	 k8iFYDh9sEXW/g5TEFEQbilx+nSxXYO1aFtmHeTojOxLxJsK0CA7hLNNVkJk/LjLAniOQ
	 OpihzOkV9rYu1dnJ+t3VoGKGEOfvrZzc7HvC0WLs2POoljELN6lRuuepnF9gp9MDFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Stc1TJYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85642606A322;
	Fri,  4 Dec 2026 10:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Stc1TJYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7CD1F000C2;
	Fri,  4 Dec 2026 10:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379755;
	bh=N9y/i4UMtmYn0QDc2uTsAMdcQmr7GYgTa6SHR4Cqta0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Stc1TJYR/SivfGwKPxO6CQ8KN0kHeu0CqcrAko3WHRabf3hf3pQFQMnJMLTVMAjWa
	 ArzUvjKd6T6uTBVcStlmg7SdiPI+vTU+BqaHGWV6SHosF/3LZNR2vbptOZ1FifftCL
	 gRjIMhkfhUvAovFpuOZPyuj6Li+aauNSIi0R7ah8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0038/1167] fs/9p: switch vfsmount to use v9fs_get_new_inode
Date: Fri,  4 Dec 2026 18:51:05 +0900
Message-ID: <20261204100703.042186125@linuxfoundation.org>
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
index 958efc8423334..4ee00da0ef9be 100644
--- a/fs/9p/vfs_super.c
+++ b/fs/9p/vfs_super.c
@@ -110,7 +110,6 @@ static struct dentry *v9fs_mount(struct file_system_type *fs_type, int flags,
 	struct inode *inode = NULL;
 	struct dentry *root = NULL;
 	struct v9fs_session_info *v9ses = NULL;
-	umode_t mode = 0777 | S_ISVTX;
 	struct p9_fid *fid;
 	int retval = 0;
 
@@ -140,7 +139,7 @@ static struct dentry *v9fs_mount(struct file_system_type *fs_type, int flags,
 	else
 		sb->s_d_op = &v9fs_dentry_operations;
 
-	inode = v9fs_get_inode(sb, S_IFDIR | mode, 0);
+	inode = v9fs_get_new_inode_from_fid(v9ses, fid, sb);
 	if (IS_ERR(inode)) {
 		retval = PTR_ERR(inode);
 		goto release_sb;
@@ -152,32 +151,6 @@ static struct dentry *v9fs_mount(struct file_system_type *fs_type, int flags,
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



