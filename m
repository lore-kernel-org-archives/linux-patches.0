Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438530;
	b=fqaKyzh8CMQnnfihZyIUkr0oRn67kyxINlpdck+OhjOAEgBAE1V9R12g4UwRnGOlU8r7
	 Z4L4+0OZ54Y3eZlbrH+qbBTrOf5FK/wj2oyPtSAWDKDu3Uam7vmjgMJWo2yP6Snsp4ZyX
	 CD1TkM7hfLaXahSGgMF8AVA3PGEe15l1wuh/5oyO6pZsOdtfHD1ERBUQuCOhs9GPz95bM
	 1aUimUOE6YN8k8HomocO6vJxHi5jX0l4+UXBdyQUWNBkgkM4A5lpl/gkpAQ8JSMBUDNMB
	 x/0lwCpv2iKoF1w7BgYA5ddcrTXGafg0CGsZtSJoR4jhJwnsWNNghrEpwN14XD1SFDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YK4VUiRBBGd8InUSRGTGD/UK3uyJYe1hSeCGodI2UbY=;
	b=T1lBMpjO7q72NsX486CNl4x+bC+Lkf5TX4CYSAD1XCjh3Ckqo5mJpJ+a/Ucq/rUGMSn8
	 Ir/HnwSdrNQ30BCvkA2DuiDY37g89/eRoC/2zi1H4xlHnTcS1UCQsMSFUREfKM1JA+48Z
	 vIUqVariK6KSQRJtqknOKgt3L73QS4QWKGm2uSFOz/PHxdqRo5X7MxmsmMuznJl8vukH5
	 crm2ppjmh7xE2i7EW6+o3rs5fj49djxWJMbeQ3mCywv9XunZTEStJ65oqYtpgzq/A2UrN
	 YcSUYS60GliiupRuR8U4Bs5aBG349eg73xpaTWk8o1+7RxDttXWMVqF4VPrAUYXDNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hhQikmsn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9264606A31D;
	Wed, 16 Dec 2026 16:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hhQikmsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7B01F01562;
	Wed, 16 Dec 2026 16:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438530;
	bh=YK4VUiRBBGd8InUSRGTGD/UK3uyJYe1hSeCGodI2UbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hhQikmsnIyn1DhueQNKI4TUbh8eWkQ1EBAk/fIjWh5+O+BSxf2Dt3yGPw4QVYw0Dy
	 tV2wMYXfGWOh6Uwv2EsJUgsvqPBiHsbCzJmGXUCrzilvdCNnRbVWLOnTQtMm3mdvEE
	 seDcbcDM82d47/y8usA7vEZehpLja7+djTGdiHro=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 376/986] ext4: propagate errors from fast commit i_blocks replay
Date: Wed, 16 Dec 2026 15:43:55 +0100
Message-ID: <20261216145338.228802376@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -6152,7 +6152,7 @@ int ext4_ext_replay_set_iblocks(struct i
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			goto cleanup;
 		if (ret > 0)
 			numblks += ret;
 		cur = cur + map.m_len;
@@ -6168,15 +6168,19 @@ int ext4_ext_replay_set_iblocks(struct i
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
@@ -6185,11 +6189,13 @@ int ext4_ext_replay_set_iblocks(struct i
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
@@ -6210,7 +6216,7 @@ out:
 cleanup:
 	ext4_free_ext_path(path);
 	ext4_free_ext_path(path2);
-	return 0;
+	return ret;
 }
 
 int ext4_ext_clear_bb(struct inode *inode)
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1621,8 +1621,11 @@ static int ext4_fc_replay_inode(struct s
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


