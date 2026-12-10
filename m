Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914814;
	b=cv+LBL+VJy6pD+McxvfGVRQQrFF9jE/P99WclP1IggsBkMSQviw/lKOAcqum5QcZJjC7
	 yAVkEjCrWoitYlqpqwT55M4O2YRn+mST0C6oG71s6U9z6buGZSxn/A57rrMn5wKUkVq4H
	 dUxkJ18gJ7ZcU4/KURW1Lc5f8KHBmp0wJqxDE8oFVb5EF9zrQnOn51FgbGidaIbhRsAZZ
	 d7ietN6n5sLVX9VlnnbF/2sJAh5Nds+UNjid2gJEk7XXFVtocdEhlOqM3hX490SjppmcU
	 J9X35sVS8PKvcnModM4CJsu/HhaCYzaDtThT/ZUelxiSMa3QkaOxc6KkMxq4vInIf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lt/3XGf5f/dMA+piM+s0+6W+iXUVegYdWzay3T18D9Q=;
	b=FM1vVGUX+xFHs2l2G6vYyqAPMJ9e9XL22c7zrIvrSYcJKwmnbAW9zfL2ZqYvvTquopnC
	 AwpgHRaFdxE8KFdvRsTjgo+gdovX0+kmiQFSDT/NLufHwrEaljc3oEFVb5YBx3amNPLh5
	 XMFdotox2pvuYwiTCPBVBqspUfnK2hSgIDS8WYVtpJMFKNhL+Z6YAQR6FAmysE3IygR3C
	 pnB2Dz9wd/Q8KPCbShLAHcYbRnIKdei3A1nti9mihHW9aNF1Sznk1mYww6DIyJFFBkZEk
	 bDdaC6xaIF5A8QfDz3d1KoepAuZPX1S3l88MN2b9jjmV86VBdzoWcWGAPXizaBUk3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FZ9yhtmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F0C60A5BC0;
	Thu, 10 Dec 2026 15:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FZ9yhtmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9B891F0092B;
	Thu, 10 Dec 2026 15:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914814;
	bh=Lt/3XGf5f/dMA+piM+s0+6W+iXUVegYdWzay3T18D9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FZ9yhtmnKYxMxg6JlDQveYR6s/IENwWM0Bf3ZctnChgQfl+0PJvk3mxzKNtkL+PlF
	 tCZQU8vIBoeFX4kzViUHInVGSfxX/7UHS0HboxdfH6Cf8glq2FwSCdwWvcRVtLQ75D
	 v3YZfX9GyiWQ/g/99FIhTDb60Gc6eUdZPNjqLljE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 402/592] btrfs: use BTRFS_PATH_AUTO_FREE in btrfs_lookup_bio_sums()
Date: Thu, 10 Dec 2026 14:37:53 +0100
Message-ID: <20261210134042.494906863@linuxfoundation.org>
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

[ Upstream commit 3349ae34b75c790cf78aed64893599d0bec0e8ec ]

This is the trivial pattern for path auto free, initialize at the
beginning and free at the end.

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: d27d0039bc13 ("btrfs: fix bio counter and bioc leak when async checksumming fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/file-item.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/file-item.c b/fs/btrfs/file-item.c
index 886749b396728..bebf11078880d 100644
--- a/fs/btrfs/file-item.c
+++ b/fs/btrfs/file-item.c
@@ -343,7 +343,7 @@ blk_status_t btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 	struct btrfs_inode *inode = bbio->inode;
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	struct bio *bio = &bbio->bio;
-	struct btrfs_path *path;
+	BTRFS_PATH_AUTO_FREE(path);
 	const u32 sectorsize = fs_info->sectorsize;
 	const u32 csum_size = fs_info->csum_size;
 	u32 orig_len = bio->bi_iter.bi_size;
@@ -375,10 +375,8 @@ blk_status_t btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 
 	if (nblocks * csum_size > BTRFS_BIO_INLINE_CSUM_SIZE) {
 		bbio->csum = kmalloc_array(nblocks, csum_size, GFP_NOFS);
-		if (!bbio->csum) {
-			btrfs_free_path(path);
+		if (!bbio->csum)
 			return BLK_STS_RESOURCE;
-		}
 	} else {
 		bbio->csum = bbio->csum_inline;
 	}
@@ -446,7 +444,6 @@ blk_status_t btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 		bio_offset += count * sectorsize;
 	}
 
-	btrfs_free_path(path);
 	return ret;
 }
 
-- 
2.53.0



