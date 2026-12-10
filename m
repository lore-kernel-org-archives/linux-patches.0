Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916490;
	b=bEylesj77SmgMw0ATmHedWPxvktQlSuPNGnv8B8RcNGM9c2I/IPZVR3WoMtJOaLJKiTh
	 pxycfJcytXG8r1490pd9rUuKhnsNIrpArI/6h/eMXRmiMYmb4cjwGGvMHHDQBJAEKtROi
	 w1sgP+jlpUFeLNwLRSBFgMJNwSCU49o6q/L6+chb25ZZ1aNHMUpnT/kKtdqNwjaO6+n5N
	 gYkxDLoG9aazsGGY1ZL92RgZT7M7XPjPr4rWi9oLqCnUN3SgPEAxVwSdGOdoZS+jXeGRw
	 smvel9Ob4vLyQFDiH8pQnlgwc37Q84dhx2WLZFGDpn6VFdBcOrbU/GbTwc/7vQ5f3fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yvGHzn9p0p7eH8WqM47DI+m6Ebrs8TQBZYBIAoGaClk=;
	b=PXUaR2YN8+29VcsAc7DlsBEBm39+O3tgXdz5xxN2amLCe7x28dc72xzKgTHIIE1fDVeW
	 c6DGHMRX+ZdylYOMVt84cA7nwRYGIC5hnGUOcXds6w5Ravu694/NPLD4rkXUXusfQrnW3
	 Qhp/klM5Q4epmlJxowq4DF96NIepmxbygo9TGKr/mFUMMA4SGbNxiZPrRZEzsfjZEBpKM
	 3KdDPqgaz4IaFdOgMxF4j+1YyH0Rr6mYqcihddXPMTVYtGfNEXP7ZfsfPBIf0lBQnTy9+
	 6XhhgOrkfIJ4pVwFKsi3+kPWegx4E2eMN0AV1HYtV6mrQKyOJ+Y2TvvTbPpGjbsUY0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=itQids3r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE31606A33E;
	Thu, 10 Dec 2026 15:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=itQids3r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E9C1F00A11;
	Thu, 10 Dec 2026 15:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916490;
	bh=yvGHzn9p0p7eH8WqM47DI+m6Ebrs8TQBZYBIAoGaClk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=itQids3r5hv4Usrb0S0byErPOsjGvW96es3HqTsNUPoPRSBSwouiU/JLxjyX5Sba1
	 uNaly7aRgzpwcUVxHe7VTHMEca7DGBI+D2mV5saOZmB4qzg8xqCoJmUHxA0Jo4H7p7
	 YsxmhfnvNcbh92CYJaAwYN63v/etud6I0oyxi90E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Elvers <tristanelvers@gmail.com>,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 355/502] btrfs: send: fix missing hole punching during incremental send
Date: Thu, 10 Dec 2026 14:38:23 +0100
Message-ID: <20261210134032.579748075@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 398ee8a011d9187e83fc24738b3391e508da91da ]

When using the no-holes feature (enabled by default since btrfs-progs
v5.15) and doing an incremental send, we can miss issuing a hole punching
command when the following conditions happen:

1) A hole is punched in a tail section of a file extent item that happens
   to be the last item in a leaf (for example the extent covers the file
   range [1M, 3M) and a hole is punched in the range [2M, 3M)). Between
   the end of this file extent item's range and the i_size, there are
   other file extent items;

2) The next leaf was not modified in the send snapshot, remaining shared
   with the parent snapshot.

In this scenario we are unable to detect a hole was punched and never
issue a hole punch command because with no-holes there we don't have an
explicit file extent item to mark a hole.

Fix this by teaching maybe_send_hole() to detect such case.
A test case for fstests will follow soon.

Reported-by: Tristan Elvers <tristanelvers@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/CAFoLKK+aErV4p6ZJPnVeH5SHQ5++0f=8ZgxPWe-E-CkeKBs8PA@mail.gmail.com/
Fixes: 16e7549f045d ("Btrfs: incompatible format change to remove hole extents")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Replaced BTRFS_PATH_AUTO_FREE with explicit path cleanup in maybe_send_hole(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/send.c | 73 ++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 69 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/send.c b/fs/btrfs/send.c
index 1532683b493a3..f8c20df7194cc 100644
--- a/fs/btrfs/send.c
+++ b/fs/btrfs/send.c
@@ -6568,6 +6568,9 @@ static int range_is_hole_in_parent(struct send_ctx *sctx,
 static int maybe_send_hole(struct send_ctx *sctx, struct btrfs_path *path,
 			   struct btrfs_key *key)
 {
+	struct btrfs_path *next_path;
+	const u64 cur_extent_end = btrfs_file_extent_end(path);
+	u64 next_offset;
 	int ret = 0;
 
 	if (sctx->cur_ino != key->objectid || !need_send_hole(sctx))
@@ -6597,14 +6600,76 @@ static int maybe_send_hole(struct send_ctx *sctx, struct btrfs_path *path,
 		ret = range_is_hole_in_parent(sctx,
 					      sctx->cur_inode_last_extent,
 					      key->offset);
+		if (ret == 0)
+			ret = send_hole(sctx, key->offset);
+		else if (ret == 1)
+			ret = 0;
+
 		if (ret < 0)
 			return ret;
-		else if (ret == 0)
-			ret = send_hole(sctx, key->offset);
+	}
+	sctx->cur_inode_last_extent = cur_extent_end;
+
+	/*
+	 * If we are the last file extent item in a leaf, we may have had a tail
+	 * section that got a hole punched or the extent replaced with a smaller
+	 * one, and if there is no change in the next leaf, we must find out if
+	 * we have such a hole and punch it.
+	 */
+	if (!btrfs_fs_incompat(sctx->send_root->fs_info, NO_HOLES) ||
+	    (sctx->cur_inode_size <= cur_extent_end) ||
+	    (path->slots[0] != btrfs_header_nritems(path->nodes[0]) - 1))
+		return 0;
+
+	next_path = alloc_path_for_send();
+	if (!next_path)
+		return -ENOMEM;
+
+	ret = btrfs_search_slot(NULL, sctx->send_root, key, next_path, 0, 0);
+	if (ret < 0)
+		goto out_free_path;
+	if (WARN_ON(ret != 0)) {
+		ret = -EUCLEAN;
+		goto out_free_path;
+	}
+
+	ret = btrfs_next_leaf(sctx->send_root, next_path);
+	if (ret < 0) {
+		goto out_free_path;
+	} else if (ret > 0) {
+		/*
+		 * No next leaf, must punch hole to i_size and set the path back
+		 * to where it was before.
+		 */
+		next_offset = sctx->cur_inode_size;
+	} else {
+		struct btrfs_key next_key;
+
+		btrfs_item_key_to_cpu(next_path->nodes[0], &next_key,
+				      next_path->slots[0]);
+		if (next_key.objectid != key->objectid ||
+		    next_key.type != BTRFS_EXTENT_DATA_KEY)
+			next_offset = sctx->cur_inode_size;
 		else
-			ret = 0;
+			next_offset = next_key.offset;
 	}
-	sctx->cur_inode_last_extent = btrfs_file_extent_end(path);
+	btrfs_free_path(next_path);
+
+	if (next_offset == cur_extent_end)
+		return 0;
+
+	ret = range_is_hole_in_parent(sctx, sctx->cur_inode_last_extent, next_offset);
+	if (ret == 0)
+		ret = send_hole(sctx, next_offset);
+	else if (ret == 1)
+		ret = 0;
+
+	sctx->cur_inode_last_extent = next_offset;
+
+	return ret;
+
+out_free_path:
+	btrfs_free_path(next_path);
 	return ret;
 }
 
-- 
2.53.0



