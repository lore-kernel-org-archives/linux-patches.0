Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434687;
	b=qX6ckPK5SBIW5FeKvO3rxxyd34ZohJ8D+MhMykMeJ6hkwLyyePnC7jOBQWVUDjYQUj8f
	 aEbJPE/P8Uno+TDHlvYV59To46vc63Qh8CzN89so2ResvVtJMNaFhroKAk4323wdWAUw7
	 h/vHJif8P/dgpxNb6x4WLctNi9u3p95h5zMRmLdKhbTB3cwTd14zlYKf2O2UoHoixwMFT
	 ikIgCUXbW8WbJU8M66cTTNmqTAT6xa+a5WmUFOIR23u4sMBWPG87R1yE489hs+CZjI/WG
	 WTqoLuRp5xqxjhnQmyym9KkIfqaYa1FpwW0baXpkYLesoA597URIN3MplXvPGLgBO2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5oN7uO7Hutl/B6I9fFUJSa8w52/aT/2QdZ6TM+V0iyY=;
	b=XX8x9F/o8bE3a6VBYggqF6CmUkQhzLrQA6MijR8UmfZyZx9tNAlyNzNSrW9w+MSK3dJX
	 SBY95rz6SIZJCKD/+PtTW6/vBW3QfSYtPstg+4fz/ic8BZeh34i4O+fon9HMgPEh2ix6Z
	 f3bEb0ovssoqxA4O52hpZlzHWFxwsSqHL3WxbISqXX0cy1GVqTLizRw7fp+uKl18jtA5L
	 ysYkZceOBNqsdoAL+vRhJt/19sF8/YJOZs3HEPwkJnYVn7/dxG177DS1b50t+nruobWEi
	 xe0HnmtV4msCdDOcnJd34/9uTHMqPxVSkc3BIZLQMisBf9NaI232idcfvxpp1pmRISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnbXaL3X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C70606A683;
	Wed, 16 Dec 2026 15:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnbXaL3X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5A0A1F00936;
	Wed, 16 Dec 2026 15:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434687;
	bh=5oN7uO7Hutl/B6I9fFUJSa8w52/aT/2QdZ6TM+V0iyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UnbXaL3XMpuocaT88Ya+6HQLct/euMivtqQ0QPloXg+p+LrUV1KNcAXnYsXys/d/M
	 loHW7mRxF+N5XAy8gROyEU0nifQWNQ6jrnb/CUmMtYKVCcxaIc58XR6tS6C1SvG9F2
	 0krUM81s4XXbTtgTw3UhcqLWoqkfuZRFmmoQcOcU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Yi <yi.zhang@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0433/1124] ext4: add inode to orphan list before extent conversion
Date: Wed, 16 Dec 2026 15:42:54 +0100
Message-ID: <20261216145353.268509026@linuxfoundation.org>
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

From: Zhang Yi <yi.zhang@huawei.com>

commit 390d69dd5c82e402882d690754a72a3e898b701b upstream.

ext4_alloc_file_blocks() zeroes the blocks it has just allocated and
converts their unwritten extents in a handle started with
ext4_chunk_trans_blocks(), which reserves credits for a single extent.
The range is allocated with ext4_map_blocks() first and converted
afterwards, and only the unwritten extent conversion which runs on I/O
completion can modify the extent tree of that range in between, since
this path holds i_rwsem. If such a conversion converts part of the
range first, it splits the extent, and converting the whole range then
needs more credits than the handle has reserved.

Before commit 10660a0ca7ed ("ext4: rework handle credit accounting for
unwritten extent conversion"), this race condition led to insufficient
credits, which made the conversion fail with -ENOSPC in the middle of
the range. After it, ext4_convert_unwritten_extents() can extend or
restart the transaction. Restarting commits everything modified so
far, so the extents converted by the first iterations reach the disk
before this function adds the inode to the orphan list. A crash in
between leaves written extents beyond i_disksize on disk with the
inode not on the orphan list, which fsck complains about.

Add the inode to the orphan list before the conversion instead and keep
it there until i_disksize has caught up. A restart then commits the
orphan entry together with the extents converted so far, and the entry
is only removed by the transaction which raises i_disksize and i_size.

Fixes: 10660a0ca7ed ("ext4: rework handle credit accounting for unwritten extent conversion")
Fixes: f7237a775c8f ("ext4: protect WRITE_ZEROES written extents with orphan list")
Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261030021338.1768292-4-yi.zhang@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c |   47 ++++++++++++++++++++++++++++++++---------------
 1 file changed, 32 insertions(+), 15 deletions(-)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4735,6 +4735,23 @@ retry:
 				break;
 			}
 
+			/*
+			 * Add the inode to the orphan list before the
+			 * conversion, as it may restart the transaction and
+			 * commit the extents converted so far.  Written
+			 * extents must stay covered by the orphan list until
+			 * i_disksize catches up.
+			 */
+			if (new_size) {
+				ret2 = ext4_orphan_add(handle, inode);
+				orphan = true;
+				if (unlikely(ret2)) {
+					ret = ret2;
+					ext4_journal_stop(handle);
+					break;
+				}
+			}
+
 			ret = ext4_convert_unwritten_extents(handle,
 					inode, (loff_t)map.m_lblk << blkbits,
 					(loff_t)map.m_len << blkbits,
@@ -4742,23 +4759,21 @@ retry:
 			if (ret)
 				map.m_len = converted;
 
-			/*
-			 * If blocks beyond i_disksize are converted, add
-			 * the inode to the orphan list and advance the epos.
-			 */
-			if (new_size && converted) {
-				ret2 = ext4_orphan_add(handle, inode);
-				ret = ret ? ret : ret2;
-				orphan = true;
-			}
-
 			ret3 = ext4_journal_stop(handle);
 			ret = ret ? ret : ret3;
 		}
 
+		/*
+		 * The conversion may have failed without converting
+		 * anything. Only move epos over the blocks that were
+		 * actually converted, so that a failure updates
+		 * i_disksize just far enough to cover them.
+		 */
+		if (map.m_len)
+			epos = EXT4_LBLK_TO_B(inode, map.m_lblk + map.m_len);
+
 		map.m_lblk += map.m_len;
 		map.m_len = len_lblk = len_lblk - map.m_len;
-		epos = EXT4_LBLK_TO_B(inode, map.m_lblk);
 		if (ret)
 			break;
 	}
@@ -4766,12 +4781,13 @@ retry:
 	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
 		goto retry;
 
-	if (!epos || !new_size)
+	if (!new_size || (!epos && !orphan))
 		return ret;
 
 	/*
-	 * Allocate blocks, update the file size to match the size of the
-	 * already successfully allocated blocks.
+	 * Update the file size to match the size of the already
+	 * successfully allocated blocks, and release the orphan entry
+	 * if we added one.
 	 */
 	if (epos > new_size)
 		epos = new_size;
@@ -4789,7 +4805,8 @@ retry:
 		goto out;
 	}
 
-	ext4_update_inode_size(inode, epos);
+	if (epos)
+		ext4_update_inode_size(inode, epos);
 	if (orphan && inode->i_nlink)
 		ext4_orphan_del(handle, inode);
 


