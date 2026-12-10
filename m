Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916474;
	b=ANiNdEPldzWGe9uhP2fqGQsBypDYB1rrdyNX/ViQPKm2hxUxeebP8lQ3BOeftYIiGg8h
	 KOOLZtuQ7HZMAXqAY2J9Qse2FA02khGUOIwLap7vxLAqDsD0phOKJ9ScH3lgV3NvuyyKJ
	 Box7YDYzdyXDQBO5s4hs8/J2wHZ5pySNxoCrHpTERV8NSbCa/hnNvTyHGjbdvL1lNngmR
	 163dTCuxiz8Z2hdd0yzgBo3aqRtFTDZB202gVwJZXqmzchOcAed2cVeS6ae/px+/dJY/j
	 bKD+vhQAjhVGQFOvbPbETv7B7AIbVctV0gEVW7iE4ciZMREbrez+hs9m4bTd9O8C9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x87471XYRiXtS8TwYLF+skcSFG/hfaeHFTkiKS/V+bo=;
	b=yCXgHbCpm9FLsz9W94ZAVHKm7Rz868QMt4h7PVjsE0kQE4BFtnkrQ0l5Ho3VbqFGY7Ox
	 /rBFrwXnBJTAQJzbbNjEXOFAMsaIa3W7Vp4uUpKVh8TWACsbm1rdCq9wyJXjoSV3RuYdT
	 9WNVJLusnKvQLkPEN1V3sy+iQJoRsl+Q4dak6j0P9x6qtLncanc6dDloVJLRORe6mOEnp
	 xfkjucXt01Vz8CgMpMMCYwpYDnoDpOO3R3rO3423P9zT0/QiN2o95/z98QPQDZhf9NJIp
	 u/uQTJ5dEXe2RHhyzupJlkOQSqhG7rp01L7x9wFuG1K/YPFlT9gG3h9/PvRONPQ5y3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mYzFwJLh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01B8606A31A;
	Thu, 10 Dec 2026 15:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mYzFwJLh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F6A1F00A06;
	Thu, 10 Dec 2026 15:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916473;
	bh=x87471XYRiXtS8TwYLF+skcSFG/hfaeHFTkiKS/V+bo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mYzFwJLhTWs6ohKPl6ciPAumuG6+7qOD4yyhD1QmO6C/XIZbhiEOcdAKJZL3xCkQf
	 B+SYpPpQY+hrLI9tvRF8fS7yQ6FHbfzJI8gxzVlcX+zLKlQ5Ruptv2Gc/oebT1sGnh
	 TDVvmB9fImjv0UapLrhjNlJypEk66HZsDClC4WHw=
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
Subject: [PATCH 6.6 387/502] block: fix BLKSECDISCARD zero-length range causing page cache invalidation
Date: Thu, 10 Dec 2026 14:38:55 +0100
Message-ID: <20261210134033.422013741@linuxfoundation.org>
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
[ sashal: Reused the handler's overflow and bounds checks and added the remaining checks inline because blk_validate_byte_range() is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/ioctl.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/block/ioctl.c b/block/ioctl.c
index b72dc6ae40a97..29fdfb9196ffa 100644
--- a/block/ioctl.c
+++ b/block/ioctl.c
@@ -142,7 +142,9 @@ static int blk_ioctl_secure_erase(struct block_device *bdev, blk_mode_t mode,
 
 	start = range[0];
 	len = range[1];
-	if ((start & 511) || (len & 511))
+	if ((start | len) & (bdev_logical_block_size(bdev) - 1))
+		return -EINVAL;
+	if (!len)
 		return -EINVAL;
 	if (check_add_overflow(start, len, &end) ||
 	    end > bdev_nr_bytes(bdev))
-- 
2.53.0



