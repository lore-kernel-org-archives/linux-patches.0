Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441343;
	b=BlvC5AnLxDHo6IjALszFMqkw6R/cH5wAvoYzeA6ibQ/lZ4raNsguYwSqtxEVOQxaOYig
	 8wF5+kFliRAi92h/3sQoWS+HcqonfGLKkJNxbWQpdBo+sMlTYq9h2nCKvb51hya7RqBgj
	 07mg+05sqqFMm4r6GN1T8qjZdbD3SPIah2ZQX75z1OQfCjzo0PocTMLtH5V12tkNM/393
	 bOrTS0zhFAxzBaDe9AVoMxUY8P2HauOBhQ6ovRCoKJu2UReNO74yI2b0CEqdxKx7DFiLG
	 kQTN/JyYzn1fpQn9YQA78O2p7zSD5Pkf41wNO+Tmb3snZI3XofV7R0x2a8ohNTj0hWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lD+m154eIZUBVJtw5XEjuksACAnG60dGfxVpP60+9hA=;
	b=YTRvsmul/t/5HyWn4+uPVDr4SDKWjlwuJgR+c4CscUdIFmetLL+b3zBU2df/VyOhyIyb
	 banLO+j2sbgGAeYRR+HN+d/irh0eKE/bAiUyyR/VQQGWzDuxih8fYfzkXnqDd83k4T5Q+
	 BN7U89uGy2DxB4VFCeFxXvGkwRUw9XkWRnZ3SBOs6Jjy9k+2oRGah69DPso4mbKaRLE9P
	 hU1T9y3qeavV9bXzXV8WI0e0proo0NyyDKmAkK+a25Jn5EWlGqQRfA6kLKrGWq+BGdwqU
	 14mzdqW/+rVaDL8JIOgtN3g4hWLBsuH2G371ZpO+tC5M5IHttAY/NYk2dQesSomsKww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wnCqIBVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A14606A31D;
	Wed, 16 Dec 2026 17:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wnCqIBVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99611F00936;
	Wed, 16 Dec 2026 17:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441343;
	bh=lD+m154eIZUBVJtw5XEjuksACAnG60dGfxVpP60+9hA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wnCqIBVukiG9a6T3cp7Et6ScPVqobMyQbzQUZUnjiAL7ThPbCWAq1GJ1j/6lUScHl
	 uJT+OdY4WiAoZg9hGiPYvh94tTyLTKq1y8KBf5muBl2GN5q4CS1cojHv8qIha1BiBW
	 H7ycGNJBhyM6PFOsI9W6Fu7+NciCvrX/0ENdmZbc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 352/747] ext4: propagate errors from fast commit i_blocks replay
Date: Wed, 16 Dec 2026 15:47:02 +0100
Message-ID: <20261216145315.503566640@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -5987,7 +5987,7 @@ int ext4_ext_replay_set_iblocks(struct i
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			goto cleanup;
 		if (ret > 0)
 			numblks += ret;
 		cur = cur + map.m_len;
@@ -6003,15 +6003,19 @@ int ext4_ext_replay_set_iblocks(struct i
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
@@ -6020,11 +6024,13 @@ int ext4_ext_replay_set_iblocks(struct i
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
@@ -6045,7 +6051,7 @@ out:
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


