Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434662;
	b=y+jC2zVu0sNLvIxYWvE/+KOi/pjVqe+LB3J3VxrxCSZ45j8Td5X40tMSs7MZQ/+9Aw0k
	 isFb6p5jk5riCz5eSesOKu6UNJ3Xf8LVBGT7YdNUtzTOBRfqjTJs6lt3C4iwd4D6FWJ1m
	 /IGJq657p4hb5JcB8ujs3zQmIx4cequWn8lYMQFTOwYtyYJHB7caB7rnayOf649fvq1Ti
	 r27v4e5s7aVPHJUMIBWAZWWn5GvUajnga2LAe1nmniW9OAsYoed3VWsXkdJMRVLRvyQnr
	 LnTykkoFDpGKuI8wAgMICi2LfQgT0OdhVEAEnUwTsUURBuH7BK7PFXvBmuM0boE0RJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wz0SXF11Ce4JcGU+vDiRlRd+XFeJ78vGzv/hM47MxAQ=;
	b=bpbLqgjhKXiOEHbGyu8fa3spvhOrvUD2Gwe+LHqgjIILcgHfflFxZyrwWwOrkf2vf3DW
	 Cw2/1a0i9i8kI6dtFl6FYNZJPXuOOUjuZeDGwPkbGdfg/8miR14cAEzk8SPMav00lu0MQ
	 p04FO0ycxSi7dLf2MBRTwbg/M1Xmlxpgvoyvqm2KKPu5LbVr/7gVr6M0FtFkbhoSm6jo1
	 nQ28MymNc6sSG50TcStY9wMyI4MYPs6jjfQc1Ht8UdeB2KWEg65TiZgOnvobQVUeqwUIQ
	 KtyeCcCWxCtJQWPC6nHVMKHjOMJELymBUror/offXLiE/0Qo9tBpuS/LABzPeEXizBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=US5Z94qV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194C7606A338;
	Wed, 16 Dec 2026 15:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=US5Z94qV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B72A1F00936;
	Wed, 16 Dec 2026 15:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434662;
	bh=wz0SXF11Ce4JcGU+vDiRlRd+XFeJ78vGzv/hM47MxAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=US5Z94qVzRpXxzLZd3DyLoa9bo0IoHMEofYddfaGfQ+wfQ/JzFQXr5Ve5nxW/KYoc
	 0dKPiUkyhFYWWjzvj5c5hD2M1AQ3q319yVWnuvP2sE6MSFx4AQuSDRJKD0uCCU1VcD
	 505I3pa0oIOQ0bIayE1KaWW1ZcDLrJJvrbxXJSmw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0425/1124] ext4: propagate errors from fast commit i_blocks replay
Date: Wed, 16 Dec 2026 15:42:46 +0100
Message-ID: <20261216145353.054552943@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: lty <781735889@qq.com>

commit b28443aa879b2b5aefe8fb5b3f9b65c31233f5d7 upstream.

ext4_ext_replay_set_iblocks() breaks out of its mapping loop when
ext4_map_blocks() fails, but then continues with a partial block count
and unconditionally returns success. The fast commit replay caller also
ignores the helper return value.

Stop the count immediately on mapping errors, leave i_blocks unchanged,
and propagate the failure to abort inode replay.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Signed-off-by: lty <781735889@qq.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/tencent_ECF4DA918377A7A0D8863B860B0F3025C106@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c     |   26 ++++++++++++++++----------
 fs/ext4/fast_commit.c |    7 +++++--
 2 files changed, 21 insertions(+), 12 deletions(-)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6319,7 +6319,7 @@ int ext4_ext_replay_set_iblocks(struct i
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			goto cleanup;
 		if (ret > 0)
 			numblks += ret;
 		cur = cur + map.m_len;
@@ -6335,15 +6335,19 @@ int ext4_ext_replay_set_iblocks(struct i
 	cur = 0;
 	ret = skip_hole(inode, &cur);
 	if (ret < 0)
-		goto out;
+		goto cleanup;
 	path = ext4_find_extent(inode, cur, path, 0);
-	if (IS_ERR(path))
-		goto out;
+	if (IS_ERR(path)) {
+		ret = PTR_ERR(path);
+		goto cleanup;
+	}
 	numblks += path->p_depth;
 	while (cur < end) {
 		path = ext4_find_extent(inode, cur, path, 0);
-		if (IS_ERR(path))
-			break;
+		if (IS_ERR(path)) {
+			ret = PTR_ERR(path);
+			goto cleanup;
+		}
 		ex = path[path->p_depth].p_ext;
 		if (!ex)
 			goto cleanup;
@@ -6352,11 +6356,13 @@ int ext4_ext_replay_set_iblocks(struct i
 					ext4_ext_get_actual_len(ex));
 		ret = skip_hole(inode, &cur);
 		if (ret < 0)
-			break;
+			goto cleanup;
 
 		path2 = ext4_find_extent(inode, cur, path2, 0);
-		if (IS_ERR(path2))
-			break;
+		if (IS_ERR(path2)) {
+			ret = PTR_ERR(path2);
+			goto cleanup;
+		}
 
 		for (i = 0; i <= max(path->p_depth, path2->p_depth); i++) {
 			cmp1 = cmp2 = 0;
@@ -6377,7 +6383,7 @@ out:
 cleanup:
 	ext4_free_ext_path(path);
 	ext4_free_ext_path(path2);
-	return 0;
+	return ret;
 }
 
 int ext4_ext_clear_bb(struct inode *inode)
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2002,8 +2002,11 @@ static int ext4_fc_replay_inode(struct s
 	 * crashing. This should be fixed but until then, we calculate
 	 * the number of blocks the inode.
 	 */
-	if (!ext4_test_inode_flag(inode, EXT4_INODE_INLINE_DATA))
-		ext4_ext_replay_set_iblocks(inode);
+	if (!ext4_test_inode_flag(inode, EXT4_INODE_INLINE_DATA)) {
+		ret = ext4_ext_replay_set_iblocks(inode);
+		if (ret)
+			goto out_brelse;
+	}
 
 	inode->i_generation = le32_to_cpu(ext4_raw_inode(&iloc)->i_generation);
 	ext4_reset_inode_seed(inode);


