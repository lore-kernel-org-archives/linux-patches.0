Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382163;
	b=008fQn2r0N4uJfeLPPuWl2oDZi8NNVkWYjovggxjH8k3dJM+EIDZHfDASHOkPhGb9Sfe
	 n2IxRwSiOHBPMbz9de+yO6nQH02sgs3DWgi0+6Smsd77UOWU7SyG2yrkqkQHBe7HJfLGe
	 jSD9UWJzi8ZwDAgtezGS+iC5dQMR3gnp8WHqULSJZKc3zwbBIxS8aYtarTE2c1R+ESVqw
	 BrrujM1jiG3qEfpWWva2NVPrq0tCjh55qLb0la93eqDN4OWayYpR8Wr5PPjKI/3clQDL9
	 uUKYILCbxejGGbd+US2Ry1tMIZRUaDn9FIO8e1ZFBYQKDXNGdxyWgNA1UW3t5v6Py5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+smypuktVjjoUVLoDivfNfJNdXroOCj3Ughd7yLimWI=;
	b=L2OdygsdYX7TGdOy+rT0ZYbiCgOks7pb37i91olayVLyi5+882nKlH3EInHXzcOxZsCQ
	 wjZXKHMImzFnHY8zXDhn/EDnLtCzAb7v69R1CjIBY2fJ7brxAh5PV8v3UqrZ9v7qqZVVp
	 DkOvhnSrqxltR7Lq/na4CRGxxOF9JaVOlGx1DljObPMXxti7zQI6xCCzZ7ndoWdczbZKY
	 xCDlYLwEuyrdtECfWkMDh9fwgyVuNox7toBIPTq2SjRU3S2FvjyFYWHePFp0aaCeSDYnU
	 RNVqRcLQzRpHIKLOyvXIgXpbDJcyBl7CFBkvDb+WwGY+P6rrOPsfvz4r3SRct/LatqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fZjhkv8M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB5A606A322;
	Fri,  4 Dec 2026 11:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fZjhkv8M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C61C1F000C2;
	Fri,  4 Dec 2026 11:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382163;
	bh=+smypuktVjjoUVLoDivfNfJNdXroOCj3Ughd7yLimWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fZjhkv8Mj7eHavp7r7mJZoOskrXH05px8F8o1gyBx/tFJPwxB1evzaOAuzCcuBAYP
	 cLzbKctEmaJrvhu7d9PmjgJhNYaC3uxIj+9S0lt+6IS/7S84bMH3kqEqVfNLHhcAsa
	 IItm3zBTkhjrhj6kE6tQJhI9cmyXmIYr2dle1sl0=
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
Subject: [PATCH 6.18 336/703] block: fix BLKSECDISCARD zero-length range causing page cache invalidation
Date: Fri,  4 Dec 2026 19:03:55 +0900
Message-ID: <20261204100636.722064260@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index 73ba266948f3c..8d043b5cd22e1 100644
--- a/block/ioctl.c
+++ b/block/ioctl.c
@@ -183,8 +183,7 @@ static int blk_ioctl_discard(struct block_device *bdev, blk_mode_t mode,
 static int blk_ioctl_secure_erase(struct block_device *bdev, blk_mode_t mode,
 		void __user *argp)
 {
-	uint64_t start, len, end;
-	uint64_t range[2];
+	uint64_t range[2], start, len;
 	int err;
 
 	if (!(mode & BLK_OPEN_WRITE))
@@ -196,15 +195,13 @@ static int blk_ioctl_secure_erase(struct block_device *bdev, blk_mode_t mode,
 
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



