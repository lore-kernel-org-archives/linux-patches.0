Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438478;
	b=ufB6GLQmFQjCO0beFgqmATaW0O1bQqRqYbWiTeHAHSpu3CgxNyLVNVJWrLpF/gSb9Hay
	 xYyOdRnKMg60fqZF7Yh/ekXYYPPhimGEwPKcohlPUjfegTm244xEAqw9bVuQquxl5DuBB
	 QPxPVYF1YyzQMrMxA6mup58kAKPN3K2FoZmvkOBu+Bn0paIkPWEHoU1BWFEi2g8IJv3yc
	 SLYyCtAVsEQSbXVjyShLJdpeqK6H40ct6fydMc76NWpTGXZAuH0cM6+eBhL5P+uD3eIua
	 Jr+A50Aod/1Lzpg6ajrdezuViUy0a5mzDSJJ+RhOVYxvpieuH2z0W9LJaHCfcBl1a6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gbc5YVVPutf08glDdkIVFQ7k5TcPGoCOpnZ0bjFZz5U=;
	b=UeziexvGySkBguVxxG+LZnsx/5XftRqGTjjLzYQG6XTKG7Ataf8XeVumm+LvkGv8cjDl
	 UatOmbcDaHGbZGVwPLiNQO6tZqhUPuY215rP771smF85CDvI9fZS8Ug7BpX0VaqH+3saE
	 Hl3MF9aXmyVT86HmG4f/2r3MkNTxJOhuYUhshvLp+wZqeCXMbV5KRO/Tr37bk0B7clJHd
	 yalUE6yOZcBeRJb/utGN2rT4r/rhccQ5T3d7Uh5dPNqO7ALTFooc8BUoM4zx+Klcp44fA
	 TxGRKEndZQme1v1GmiIc9gc3h/hlWAwlg8NZhvJbD8Tc/ldMm2YNW24klCfL9rakuZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ygrO5yfT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214E6606A33C;
	Wed, 16 Dec 2026 16:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ygrO5yfT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2771F01562;
	Wed, 16 Dec 2026 16:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438478;
	bh=Gbc5YVVPutf08glDdkIVFQ7k5TcPGoCOpnZ0bjFZz5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ygrO5yfTVa/tHB8GT+yqwFtlqJM7gTQC/zBlcTXLNaRX3BCZe1Np4nqi1jL/B7p4O
	 QJ4tLMpJTxlUTwkjb4Y6aIXHFF5Z1uK1XX9aVMdjc5a7YrPUZ8NKx8Zg5YLTMG3guR
	 Qr9SuGA4IUI0ogIVK+vKZl/5P2WOLOwmMAvA1RTk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lukas Czerner <lukas@czerner.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 358/986] ext4: fix failed migrate freeing extent tree blocks
Date: Wed, 16 Dec 2026 15:43:37 +0100
Message-ID: <20261216145337.836195311@linuxfoundation.org>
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

From: Lukas Czerner <lukas@czerner.cz>

commit 6bda1a98b7ce2f88a0e206756999f608f8437722 upstream.

In case ext4_ext_swap_inode_data() fails it will clean up a failed
migration by freeing the extent tree in the tmp_inode. However, in
case we already copied the temporary inode's extent tree root into
the original inode, the process has been functionally finished.
The error case clean up calls free_ext_block() which will free those
extent tree blocks while the original inode already points at them and
the filesystem ends up with multiply claimed blocks.

Fix it by resetting the temporary inode's root to an empty tree right
after copying i_data to the original inode, so free_ext_block() won't
free the original inode extent tree blocks. Move temporary inode's
i_blocks as well so eviction won't try to truncate metadata blocks the
tmp_inode no longer owns.

Signed-off-by: Lukas Czerner <lukas@czerner.cz>
Link: https://patch.msgid.link/20261025201803.3043712-2-lukas@czerner.cz
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/ext4.h    |    1 +
 fs/ext4/extents.c |   11 ++++++++++-
 fs/ext4/migrate.c |   13 ++++++++++++-
 3 files changed, 23 insertions(+), 2 deletions(-)

--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -3805,6 +3805,7 @@ struct ext4_extent;
  */
 #define EXT_MAX_BLOCKS	0xffffffff
 
+extern void ext4_ext_init_root(struct inode *inode);
 extern void ext4_ext_tree_init(handle_t *handle, struct inode *inode);
 extern int ext4_ext_index_trans_blocks(struct inode *inode, int extents);
 extern int ext4_ext_map_blocks(handle_t *handle, struct inode *inode,
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -875,7 +875,11 @@ ext4_ext_binsearch(struct inode *inode,
 
 }
 
-void ext4_ext_tree_init(handle_t *handle, struct inode *inode)
+/*
+ * Initialize the extent tree of inode. This only changes the in-memory
+ * inode, the caller has to mark the inode dirty.
+ */
+void ext4_ext_init_root(struct inode *inode)
 {
 	struct ext4_extent_header *eh;
 
@@ -885,6 +889,11 @@ void ext4_ext_tree_init(handle_t *handle
 	eh->eh_magic = EXT4_EXT_MAGIC;
 	eh->eh_max = cpu_to_le16(ext4_ext_space_root(inode, 0));
 	eh->eh_generation = 0;
+}
+
+void ext4_ext_tree_init(handle_t *handle, struct inode *inode)
+{
+	ext4_ext_init_root(inode);
 	ext4_mark_inode_dirty(handle, inode);
 }
 
--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -322,6 +322,12 @@ static int ext4_ext_swap_inode_data(hand
 	 */
 	ext4_set_inode_flag(inode, EXT4_INODE_EXTENTS);
 	memcpy(ei->i_data, tmp_ei->i_data, sizeof(ei->i_data));
+	/*
+	 * The extent tree belongs to the inode now. Make tmp_inode's extent
+	 * tree empty, so that cleaning up tmp_inode can't free the tree
+	 * blocks, if we fail to finish the migration.
+	 */
+	ext4_ext_init_root(tmp_inode);
 
 	/*
 	 * Update i_blocks with the new blocks that got
@@ -331,10 +337,13 @@ static int ext4_ext_swap_inode_data(hand
 	 * While converting to extents we need not
 	 * update the original inode i_blocks for extent blocks
 	 * via quota APIs. The quota update happened via tmp_inode already.
+	 * Clear tmp_inode i_blocks to avoid truncating original data blocks
+	 * in case we fail to finish the migration.
 	 */
 	spin_lock(&inode->i_lock);
 	inode->i_blocks += tmp_inode->i_blocks;
 	spin_unlock(&inode->i_lock);
+	tmp_inode->i_blocks = 0;
 	up_write(&EXT4_I(inode)->i_data_sem);
 
 	/*
@@ -555,7 +564,9 @@ err_out:
 		if (retval)
 			/*
 			 * if we fail to swap inode data free the extent
-			 * details of the tmp inode
+			 * details of the tmp inode.  If the tree was already
+			 * moved to the original inode, the tmp_inode has an
+			 * empty tree and there is nothing to free.
 			 */
 			free_ext_block(handle, tmp_inode);
 	}


