Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380579;
	b=YZAsyBxHam80v+BhUcbTrCHeW9fELbwPiWHqaHPddYA/m7VRDr5wrPROJxzNO/EK9gQv
	 3UG+l8sRKfFGaALm/jio2D8klBfeb4bdb+CEMdhNIpjAYNaDs8h4mDqRY43HlVIwjwFKU
	 xR27IPeXomMw5BVKQCdQpc8gYEveZoWh364Q4bpQFGFnr8d0wxWi4Qk0pW/zuyhMXsT4j
	 AhPLTmiUHYZ5ANF/sYTcoHvOnjFQAvXYLyIbTDLIlBMXpxrrg0IK9PfK25ftmXg37JuFs
	 ySPbjBuTOeFismBG8z5gogqS3rn7M0fFo4mpF5ZPodcaJaVhemt26VY3LtcDFJahCzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BHRvSEq7tMyS3nCNhg1iRFD+mhfWAwEubArVDsQqia8=;
	b=Ud9Vm0TbNzL3QuzdtXmJWdJnCq/Q0EQpL1jeZ/OgHWneNRn863O3kkuKNmixaMLujidG
	 k5om596h4T2iOce8R9V2socgoiR1kgQk+Sa+F+YK0do42mIQNFuDcC0OzMZ2i42T2Aqjo
	 SZzctcs1oM7YWE5X6KoUpxB6WBJaBJ7zimrNiAjpJfVOt8VppGas8573BPQrIrwWEa7D0
	 dIW+EaIhh7b1+FiLVJZzLy5BcbMBN9tk8gwjWWz0Rs5lc1S+jHN1oYMV1mGu3OZvQHaET
	 Ro7+iMen7faeLccykzUnyKcUVq8a9kvBLGmT50Kfxus7ink6Kh9cBoYUEP97jmQPvTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ULCgo+l2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89970606A33E;
	Fri,  4 Dec 2026 10:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ULCgo+l2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9DD1F000C2;
	Fri,  4 Dec 2026 10:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380579;
	bh=BHRvSEq7tMyS3nCNhg1iRFD+mhfWAwEubArVDsQqia8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ULCgo+l2+gEvpF3i0WqkW5voXSruP0+OYsXDeEeu63gmQ5sSD3j/lgCIFvkzsvcXS
	 doayfqXtBdhpuoGbALp0l04AbckedLrVCO/A1l9toG2w699K5wjMpd3k1eCM9w8L1f
	 GVHOKZbC9kvdvG8FXKYjJaN9r679nZFenBgVR/eY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zizhi Wo <wozizhi@huawei.com>,
	Yu Kuai <yukuai@fygo.io>,
	Christoph Hellwig <hch@lst.de>,
	Bart Van Assche <bvanassche@acm.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 335/742] block: fix BLKSECDISCARD zero-length range causing page cache invalidation
Date: Fri,  4 Dec 2026 19:03:19 +0900
Message-ID: <20261204100643.947631407@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Zizhi Wo <wozizhi@huawei.com>

[ Upstream commit aea1c2ec03b399434ff1bafbb2f0d5076f74ce03 ]

Commit 697ba0b6ec4a ("block: fix integer overflow in BLKSECDISCARD") fixed
the start+len overflow via check_add_overflow() but did not handle the
start=0, len=0 case. There, start + len = 0, so end = 0 passes all checks,
and truncate_bdev_range()->truncate_inode_pages_range() is then called with
lend=UINT64_MAX, whitch is the "truncate to the end of file" sentinel, so
the entire page cache is invalidated.

Fix this by replacing the validation with blk_validate_byte_range(), which
already rejects a zero-length range and is what BLKDISCARD uses. This also
switches the alignment check from a hardcoded 512 to
bdev_logical_block_size().

Fixes: 0bd1ed4860d0 ("block: pass inclusive 'lend' parameter to truncate_inode_pages_range")
Signed-off-by: Zizhi Wo <wozizhi@huawei.com>
Reviewed-by: Yu Kuai <yukuai@fygo.io>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Link: https://patch.msgid.link/20261102080420.3774409-1-wozizhi@huaweicloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/ioctl.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/block/ioctl.c b/block/ioctl.c
index fb2f4b4d2505e..96da0c87802be 100644
--- a/block/ioctl.c
+++ b/block/ioctl.c
@@ -177,8 +177,7 @@ static int blk_ioctl_discard(struct block_device *bdev, blk_mode_t mode,
 static int blk_ioctl_secure_erase(struct block_device *bdev, blk_mode_t mode,
 		void __user *argp)
 {
-	uint64_t start, len, end;
-	uint64_t range[2];
+	uint64_t range[2], start, len;
 	int err;
 
 	if (!(mode & BLK_OPEN_WRITE))
@@ -190,15 +189,13 @@ static int blk_ioctl_secure_erase(struct block_device *bdev, blk_mode_t mode,
 
 	start = range[0];
 	len = range[1];
-	if ((start & 511) || (len & 511))
-		return -EINVAL;
-	if (check_add_overflow(start, len, &end) ||
-	    end > bdev_nr_bytes(bdev))
-		return -EINVAL;
+	err = blk_validate_byte_range(bdev, start, len);
+	if (err)
+		return err;
 
 	inode_lock(bdev->bd_mapping->host);
 	filemap_invalidate_lock(bdev->bd_mapping);
-	err = truncate_bdev_range(bdev, mode, start, end - 1);
+	err = truncate_bdev_range(bdev, mode, start, start + len - 1);
 	if (!err)
 		err = blkdev_issue_secure_erase(bdev, start >> 9, len >> 9,
 						GFP_KERNEL);
-- 
2.53.0



