Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914820;
	b=p/j89bRQBEWbNupFYjsrREJcAUxrGVJBp8l3rQ39pdo+IKr4L1EwEwim6R9D57Kd5Va2
	 TMOqSX40PrLBsWvPVNCjHrku4u4wov9CQfk7GDfuyMFIVfAP+gcJ6snzSy/3PPzRca9nt
	 UPgogfCSdaFpPUbSVSaTU6t322wZMGYA9WuGsp19wmnbnNwCDZ0kVMlD8SOAYrv5IqxEL
	 ll9IlcSBBd/JiTwotW/MPxyx1dDATAdopkJ99dJlgD87o21k7VW60dak5k1SxAkmhJllw
	 6QmilvZdA3hYwmDRbH+wVSt1c06j7sRGxnYf6uZgqQCFMZNOsmSr2zFkwBPMV2b4mQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fOxLX8ra+sC875lefHwlbQfYhrHoZOzI5mWdkeXolw0=;
	b=ju5x6SF6fGJbndw3yWncygFouGqNE7FFxyT8Ul/0VeM/rVSGVo1Uk9vNQo+z0z4UnPPp
	 MZAIOJZ3F57IeUUARkVj2fyHXJf3YRKuZkTupeqeVVkh/9cXhMux0kvveGYDHAjwOEbqJ
	 3as9XG/LLS2zQvAVqkhUfYDRp9qy/99CQWEuFbd6tvqLLmN5Ovi4JWdZDo+iOp4znGRYW
	 DznYHk62/pUZgDV6csWLnGXvadrxsqW+Bp865/HGv/KrQKVZvLhJjqu9uuXBSaSVSJwIC
	 C37qTn1IYxXQOy4eEiLFPZSNBNNNWUTDdlHxUrZvCl5x+96Sf0nCMoJzxeosQ6UMwPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O+9JkmYW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644B960A3825;
	Thu, 10 Dec 2026 15:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O+9JkmYW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E311F00A13;
	Thu, 10 Dec 2026 15:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914820;
	bh=fOxLX8ra+sC875lefHwlbQfYhrHoZOzI5mWdkeXolw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O+9JkmYWG0VnrKuqGOFnZrzMa0/LivtquL6RqMJTqZi8zE+h+7Zx2DMI4caToogpC
	 a3SHMyTn3Ij9ZaA1lkhrDB6sTrJ1ZS7MKp9414twQa6SqiZSquZjEd135ahrfzAuVt
	 4gueqBonRR5QYSFhtwFjGneBCh3nAxkAb1vgdKH0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 404/592] btrfs: change return type of btrfs_lookup_bio_sums() to int
Date: Thu, 10 Dec 2026 14:37:55 +0100
Message-ID: <20261210134042.542561336@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: David Sterba <dsterba@suse.com>

[ Upstream commit 6f6e7e98b081d47d997ae8753539a51bee29856d ]

The type blk_status_t is from block layer and not related to checksums
in our context. Use int internally and do the conversions to blk_status_t
as needed in btrfs_submit_chunk().

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: d27d0039bc13 ("btrfs: fix bio counter and bioc leak when async checksumming fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/bio.c       |  3 ++-
 fs/btrfs/file-item.c | 12 ++++++------
 fs/btrfs/file-item.h |  2 +-
 3 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index 47ea3ee169ffa..c6c5791fce562 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -714,7 +714,8 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 	 */
 	if (bio_op(bio) == REQ_OP_READ && is_data_bbio(bbio)) {
 		bbio->saved_iter = bio->bi_iter;
-		ret = btrfs_lookup_bio_sums(bbio);
+		error = btrfs_lookup_bio_sums(bbio);
+		ret = errno_to_blk_status(error);
 		if (ret)
 			goto fail;
 	}
diff --git a/fs/btrfs/file-item.c b/fs/btrfs/file-item.c
index bebf11078880d..5658afe295cd0 100644
--- a/fs/btrfs/file-item.c
+++ b/fs/btrfs/file-item.c
@@ -338,7 +338,7 @@ static int search_csum_tree(struct btrfs_fs_info *fs_info,
  *
  * Return: BLK_STS_RESOURCE if allocating memory fails, BLK_STS_OK otherwise.
  */
-blk_status_t btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
+int btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 {
 	struct btrfs_inode *inode = bbio->inode;
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
@@ -349,12 +349,12 @@ blk_status_t btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 	u32 orig_len = bio->bi_iter.bi_size;
 	u64 orig_disk_bytenr = bio->bi_iter.bi_sector << SECTOR_SHIFT;
 	const unsigned int nblocks = orig_len >> fs_info->sectorsize_bits;
-	blk_status_t ret = BLK_STS_OK;
+	int ret = 0;
 	u32 bio_offset = 0;
 
 	if ((inode->flags & BTRFS_INODE_NODATASUM) ||
 	    test_bit(BTRFS_FS_STATE_NO_DATA_CSUMS, &fs_info->fs_state))
-		return BLK_STS_OK;
+		return 0;
 
 	/*
 	 * This function is only called for read bio.
@@ -371,12 +371,12 @@ blk_status_t btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 	ASSERT(bio_op(bio) == REQ_OP_READ);
 	path = btrfs_alloc_path();
 	if (!path)
-		return BLK_STS_RESOURCE;
+		return -ENOMEM;
 
 	if (nblocks * csum_size > BTRFS_BIO_INLINE_CSUM_SIZE) {
 		bbio->csum = kmalloc_array(nblocks, csum_size, GFP_NOFS);
 		if (!bbio->csum)
-			return BLK_STS_RESOURCE;
+			return -ENOMEM;
 	} else {
 		bbio->csum = bbio->csum_inline;
 	}
@@ -408,7 +408,7 @@ blk_status_t btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 		count = search_csum_tree(fs_info, path, cur_disk_bytenr,
 					 orig_len - bio_offset, csum_dst);
 		if (count < 0) {
-			ret = errno_to_blk_status(count);
+			ret = count;
 			if (bbio->csum != bbio->csum_inline)
 				kfree(bbio->csum);
 			bbio->csum = NULL;
diff --git a/fs/btrfs/file-item.h b/fs/btrfs/file-item.h
index 6181a70ec3efb..995539a68df8b 100644
--- a/fs/btrfs/file-item.h
+++ b/fs/btrfs/file-item.h
@@ -53,7 +53,7 @@ static inline u32 btrfs_file_extent_calc_inline_size(u32 datasize)
 
 int btrfs_del_csums(struct btrfs_trans_handle *trans,
 		    struct btrfs_root *root, u64 bytenr, u64 len);
-blk_status_t btrfs_lookup_bio_sums(struct btrfs_bio *bbio);
+int btrfs_lookup_bio_sums(struct btrfs_bio *bbio);
 int btrfs_insert_hole_extent(struct btrfs_trans_handle *trans,
 			     struct btrfs_root *root, u64 objectid, u64 pos,
 			     u64 num_bytes);
-- 
2.53.0



