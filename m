Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443262;
	b=Ez7cU61NHStbYk/jruuIGEfdVH/2Xh1qXYnh/TAQbggDEMSXhXw3wOm09vAExGUi8wmy
	 zcIGr1dq/ZmuJdMG0JGSkcbSpfxmAotig1DUL+RPCf1Kw/wKOHudtiI5CSed7m6Q9iRsx
	 89r4Nq9pf0YwzRV3hkgVuAVLMb4KaasnBBLZZnu26WsM+MZvyQBK9icy4HWln9zoHBd0/
	 3h6KpLZ/nudnfNeAteIfvn9iRGv/WLFpG8NaRQb9CH/2hULO91+3AU6JFhwnm8V8aEkxG
	 u4eYJcuxtaVIqSKO8FYaCdQbGBbQ1kif59f6oYNaESb4nMAaIGnpxe2ys+hkrr86PLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QSbq564oxXBRRaKE2Zgtupg/Er9Iy0zERv8OLKHMK5Y=;
	b=YNdiDfY/2HsXhfTAkSQyIGHhfIPDWW9lq/nefX/IsC2862wXhHaKg0xeSh9kC+0C7O3t
	 AgecgxmnAgToMdalXiaq2sPuiScRk8fK7QwhrVMEPfhOFYRrThu7FQVz+7BeF3Sfb6Lp/
	 1afLmePfLgIeR/ompFhJzUg8QDsm73hVjMC6zN1ei+MEWy3Pt1EPh0lCiCV0b5Zl/VV4u
	 N1yJY9+v/rHY0T+VWuFiDqV5xXZjY5IEjkXpQoR5usVMEuAS2LwTIXVG3oVmBtxhDP3XH
	 BzOMGp65fUKBuAs8OJNzTQ9Vob4Fp8KKMuUYiM77oZuFiZs3R8/LFaHsUaQrph22u5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wev036NF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF41606A31D;
	Wed, 16 Dec 2026 17:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wev036NF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9761F01565;
	Wed, 16 Dec 2026 17:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443262;
	bh=QSbq564oxXBRRaKE2Zgtupg/Er9Iy0zERv8OLKHMK5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wev036NF+WrQt6Yooa+58XxhP+TvQp78gw/WRQN5YjLxKW/ofeQQSQOl2eb91basc
	 xBIa2FK9+IWmZX1K9tylenmqYzRnZRQElEZ5291YwDQrGWBRFpkwgAeOx+Jq8l6vwS
	 WRF66IVaq1tt7T3nU/4P20VmPqpDfdjZcJ0xKsf4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.6 285/631] ext4: propagate errors from fast commit i_blocks replay
Date: Wed, 16 Dec 2026 15:47:41 +0100
Message-ID: <20261216145301.668986170@linuxfoundation.org>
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
@@ -6118,7 +6118,7 @@ int ext4_ext_replay_set_iblocks(struct i
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			goto cleanup;
 		if (ret > 0)
 			numblks += ret;
 		cur = cur + map.m_len;
@@ -6134,15 +6134,19 @@ int ext4_ext_replay_set_iblocks(struct i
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
@@ -6151,11 +6155,13 @@ int ext4_ext_replay_set_iblocks(struct i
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
@@ -6176,7 +6182,7 @@ out:
 cleanup:
 	ext4_free_ext_path(path);
 	ext4_free_ext_path(path2);
-	return 0;
+	return ret;
 }
 
 int ext4_ext_clear_bb(struct inode *inode)
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1623,8 +1623,11 @@ static int ext4_fc_replay_inode(struct s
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


