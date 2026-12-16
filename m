Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443265;
	b=b7zNf7W3V93praIg4CWHl7yoEnJuAlZNHXg3glGFl2FyHasl51sNMKflKqvG8Pp02zim
	 6AH+YPThfgBUsvTG0ealRkFKgc0UWJz+1kecEixhu8f6gl3/Nq45K+lM0NHdtWRk++jLb
	 4VCqjVKQig8+NPfa+U934ig6P5l8BUt3q8F21LI0n1qZ6i/8gNuspC0aKX7Pq+9/Gv8+Z
	 cEafUDbx0MPl1x57zVAABFBvRMqTfN1rH5CbQbq+YY+F9otHV/wbZmsfGhLopgfTbvTFQ
	 x2+VlecJAKPBv0iWVxgwQrQgVBwJPe74jSJ6dmeNffrADH56AnvSeYWQfm1JGtiwaJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WJaEmEhDp2LDKIiHCa6qN2dxp3XbXrf4z93lKvjAsaQ=;
	b=D9PjPfJDT8UOOEl+ZeXzONrj+0q99xxF79zli86O32/6GwtIFdNgolBYMwyPihpyuaPI
	 FkCl8783G9Wc5vK1/9DFQNDh2QX/0w/wY0VfAc5YtCKWcSulLae/C3IfQoBsaajRinNB0
	 1bUGe7hWQr7q5z8cC5MrDzePHZ+kk1w1yhLOsKxM1pIdE4HJ4FsMGeY08C/qRquI0Pw8j
	 aFCpZGBvGzs1KjhF0P49SHuOAnq2AgVo3J5Ix4+56j/iXDLU5BACL27ZIr+5pdi4LBK0j
	 5VZxdWdGEOJTHowXZVPcGTg7Nb47t3EcJcvOHgzyrE2RUk5PU6yXVIcWtn0/7Jjz0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=001jYiOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36497606A31D;
	Wed, 16 Dec 2026 17:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=001jYiOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8392B1F00936;
	Wed, 16 Dec 2026 17:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443265;
	bh=WJaEmEhDp2LDKIiHCa6qN2dxp3XbXrf4z93lKvjAsaQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=001jYiOnp9lZDkXdxgivSkf6ZwF+oWQ0+gvsdEycYnOrB9atwLU+FHFmT1scwHVJY
	 E1n8Nwu2lal7BuXWJbdY2owIlTjP++btGQ8b0dT58+T5653aHmP8Scn149GafTRf6K
	 YKzox9+Ge9IOtEBW5nJVc7FOQ94ngA2Or92LJJ0U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 286/631] ext4: propagate errors from fast commit block cleanup
Date: Wed, 16 Dec 2026 15:47:42 +0100
Message-ID: <20261216145301.693490690@linuxfoundation.org>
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

From: lty <781735889@qq.com>

commit 4a5cc4d1a7f0b22fef7e42e6fbedd4c41ff7ac77 upstream.

ext4_ext_clear_bb() stops scanning when ext4_map_blocks() fails, but it
returns success to its caller. It also ignores failures from extent lookup
and replay-region allocation. ext4_fc_replay_inode() ignores the helper
result and continues replay with stale block bitmap accounting.

Propagate all cleanup errors from ext4_ext_clear_bb() and abort inode
replay when cleanup fails.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Testing: QEMU fast-commit replay with an injected -EIO at the
ext4_ext_clear_bb() mapping call. The unpatched kernel completed recovery
and e2fsck reported a free-block count mismatch; the patched kernel aborted
recovery with EIO. Also built the ext4 target objects with the expanded
error paths.

Signed-off-by: lty <781735889@qq.com>
Link: https://patch.msgid.link/tencent_FBD69AA6034FE7AF98BC3B90CB1EF012C106@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c     |   31 ++++++++++++++++++-------------
 fs/ext4/fast_commit.c |    5 ++++-
 2 files changed, 22 insertions(+), 14 deletions(-)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6212,27 +6212,32 @@ int ext4_ext_clear_bb(struct inode *inod
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			goto out;
 		if (ret > 0) {
 			path = ext4_find_extent(inode, map.m_lblk, path, 0);
-			if (!IS_ERR(path)) {
-				for (j = 0; j < path->p_depth; j++) {
-					ext4_mb_mark_bb(inode->i_sb,
-							path[j].p_block, 1, false);
-					ext4_fc_record_regions(inode->i_sb, inode->i_ino,
-							0, path[j].p_block, 1, 1);
-				}
-			} else {
-				path = NULL;
+			if (IS_ERR(path)) {
+				ret = PTR_ERR(path);
+				goto out;
+			}
+			for (j = 0; j < path->p_depth; j++) {
+				ext4_mb_mark_bb(inode->i_sb,
+						path[j].p_block, 1, false);
+				ret = ext4_fc_record_regions(inode->i_sb,
+							     inode->i_ino, 0,
+							     path[j].p_block, 1, 1);
+				if (ret)
+					goto out;
 			}
 			ext4_mb_mark_bb(inode->i_sb, map.m_pblk, map.m_len, false);
-			ext4_fc_record_regions(inode->i_sb, inode->i_ino,
-					map.m_lblk, map.m_pblk, map.m_len, 1);
+			ret = ext4_fc_record_regions(inode->i_sb, inode->i_ino,
+						     map.m_lblk, map.m_pblk, map.m_len, 1);
+			if (ret)
+				goto out;
 		}
 		cur = cur + map.m_len;
 	}
 
 out:
 	ext4_free_ext_path(path);
-	return 0;
+	return ret < 0 ? ret : 0;
 }
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1562,8 +1562,11 @@ static int ext4_fc_replay_inode(struct s
 
 	inode = ext4_iget(sb, ino, EXT4_IGET_NORMAL);
 	if (!IS_ERR(inode)) {
-		ext4_ext_clear_bb(inode);
+		ret = ext4_ext_clear_bb(inode);
 		iput(inode);
+		inode = NULL;
+		if (ret)
+			goto out;
 	}
 	inode = NULL;
 


