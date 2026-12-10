Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914825;
	b=qloQYuq4FI0ECektBafqudqQd7zxUj65CcwB1UWiIQKxNU5dZnyuApb6kCTKRWk6cUOX
	 tIt0NRnRg6/W6cjoftVJPGHjM5agpm2XePZWn043442EHIFNMHkPzjgHPmN+S2Ugcj2K7
	 QHsmguomfbapVcVazUwHmIWI+zZFg3qE/c+GnR53SnLIjRwZwNOuGRwTLxz5ES5AvbVPI
	 hBu9omKkG8cVyQpk+KUkg2ujMGmiVWpX+DpVdPip30NjhUoNzTic4V5sqnAXrlZsOV+nC
	 5C/ILknfvmpG1piovGYEApCaKc5FhEbGjzSnbIKBkzk4yWH08KEBClwTz3rC/0SXzHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+PcKLevym7ous8NJlvEF2ZCTVBK3n4Lr10HhSxy9onA=;
	b=lV/0BVHHjPvDK3I3+Evf9JjuCtMdhsoV0/BybZtNOe87Kj2L8VIvfmuAsZ9xT3ALQpJT
	 SCXhxZP+T3GekgjcEAFrp9nVHg7pJgQFP73bHtrV5xxCMZNK9tVC1yWrlCfFmJR31H2jh
	 av1mUx8u+j0V3PyGfqH7BOH4hYgvWm/1zqhocFkSNoK0MhccyI2EUgW9TZKvUFXFxegJC
	 Lm+Q2JLhrBFurA9Aq8VTVriuyrXzaufTrUiXbXEGmtv3f7bgAP2znTigrKdcEs6GBd3so
	 I/p7vvxZgipgbIccw8D6xBY84491N5HPi6PQHu4iGlpEH1KwrOrj9dvUVNRiQeXOEAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=It9cEY4g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50A260A382F;
	Thu, 10 Dec 2026 15:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=It9cEY4g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151B91F00A11;
	Thu, 10 Dec 2026 15:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914825;
	bh=+PcKLevym7ous8NJlvEF2ZCTVBK3n4Lr10HhSxy9onA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=It9cEY4gutyjMREOFXejNUVyzngVj12UzVbsYC/9r2bW0BHQS0tpZyaAl7f8Puol3
	 pOjp5AuBsQQza7Lt04otSVs4RCLmtLhT5nUSq4eb/XbE96AEhAk0nMDfctSSJjbbbI
	 25EXDnhq4QIzafAM6PoYxnih5bhW1+7iPLo3f4XM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 406/592] btrfs: rename ret to status in btrfs_submit_chunk()
Date: Thu, 10 Dec 2026 14:37:57 +0100
Message-ID: <20261210134042.586810277@linuxfoundation.org>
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

[ Upstream commit beaa7cdb6a1fef3baa3048ddf74dd43e4d481f55 ]

We're using 'status' for the blk_status_t variables, rename 'ret' so we
can use it for proper return type.

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: d27d0039bc13 ("btrfs: fix bio counter and bioc leak when async checksumming fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/bio.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index 0c9590bd017e9..b5f470377fd9a 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -674,7 +674,7 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 	bool use_append = btrfs_use_zone_append(bbio);
 	struct btrfs_io_context *bioc = NULL;
 	struct btrfs_io_stripe smap;
-	blk_status_t ret;
+	blk_status_t status;
 	int error;
 
 	if (!bbio->inode || btrfs_is_data_reloc_root(inode->root))
@@ -686,7 +686,7 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 	error = btrfs_map_block(fs_info, btrfs_op(bio), logical, &map_length,
 				&bioc, &smap, &mirror_num);
 	if (error) {
-		ret = errno_to_blk_status(error);
+		status = errno_to_blk_status(error);
 		btrfs_bio_counter_dec(fs_info);
 		goto end_bbio;
 	}
@@ -700,7 +700,7 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 
 		split = btrfs_split_bio(fs_info, bbio, map_length);
 		if (IS_ERR(split)) {
-			ret = errno_to_blk_status(PTR_ERR(split));
+			status = errno_to_blk_status(PTR_ERR(split));
 			btrfs_bio_counter_dec(fs_info);
 			goto end_bbio;
 		}
@@ -715,8 +715,8 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 	if (bio_op(bio) == REQ_OP_READ && is_data_bbio(bbio)) {
 		bbio->saved_iter = bio->bi_iter;
 		error = btrfs_lookup_bio_sums(bbio);
-		ret = errno_to_blk_status(error);
-		if (ret)
+		status = errno_to_blk_status(error);
+		if (status)
 			goto fail;
 	}
 
@@ -750,14 +750,14 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 				goto done;
 
 			error = btrfs_bio_csum(bbio);
-			ret = errno_to_blk_status(error);
-			if (ret)
+			status = errno_to_blk_status(error);
+			if (status)
 				goto fail;
 		} else if (use_append ||
 			   (btrfs_is_zoned(fs_info) && inode &&
 			    inode->flags & BTRFS_INODE_NODATASUM)) {
-			ret = btrfs_alloc_dummy_sum(bbio);
-			if (ret)
+			status = btrfs_alloc_dummy_sum(bbio);
+			if (status)
 				goto fail;
 		}
 	}
@@ -778,10 +778,10 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 		ASSERT(bbio->bio.bi_pool == &btrfs_clone_bioset);
 		ASSERT(remaining);
 
-		btrfs_bio_end_io(remaining, ret);
+		btrfs_bio_end_io(remaining, status);
 	}
 end_bbio:
-	btrfs_bio_end_io(bbio, ret);
+	btrfs_bio_end_io(bbio, status);
 	/* Do not submit another chunk */
 	return true;
 }
-- 
2.53.0



