Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383672;
	b=qV2GWLkdJ8l7o34aOXGcqb8jnfH4QqLpfJCqc0TzvOkpdDc8RzfwyO/UYaBiEa+gEEQo
	 XpnlINxlEz7AHNGHGZ06fUy+/WHZmCaBbnYDes8aiSiexNPDPcWN9r7z1gT5NUkuUEW+N
	 S0IqKSIUtHOpWTzZE30nfgfn5jsn3FvHXJ/QV/cXpAjku0tdv6wb6gNnNtZiTNXX0dMoH
	 oq6LcMyJ8Coz0BgfKXQk6+kMispFg0Al5MBgN5j5UNovrlCzg+IG4V/aXYBrILLR9LYra
	 eBEwLeN6cX/+e3M61ElRUf/vBJZoHN+r6UiBtRJuhvKtnwyttbnrM14oo+L6eM0Xk7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N7AofGBxjVrpgLfnXtqkTiMrdTlwYnUD6817ijUBB30=;
	b=Whf/U1BveTZqUvvNq3FCbRy0nVS1CWSlWKUtZX3tg/cMLovPZeZy5zjuIIZuXeftYD7Y
	 gvnU406foqxcTvremOejMUHasqCvRyN0QNeg4TuIky6j1j+EaenR7E518v4ksPh+SywkQ
	 Rz6UiwMctuELXY2CMYBiDc/oQFhMMSCW9LNapJfGSpW88BwzRWUOyiObnsarNXIQ6Lx4+
	 Kn4kyyI7CztTRGdUU2ybvJZ4F7rDeTJou6wJSNYIZ6zhjQ32ECTfDQqEtcu05TjIvuf9R
	 MB9cjDDUUxaB6NXyRxhru0HnrHxcBO50uj0SsNAy0jrttxEsDrwUHCVfp3WNl8dFT/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="j/EOmA0p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5E1606A32C;
	Fri,  4 Dec 2026 11:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j/EOmA0p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E420D1F000CE;
	Fri,  4 Dec 2026 11:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383672;
	bh=N7AofGBxjVrpgLfnXtqkTiMrdTlwYnUD6817ijUBB30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j/EOmA0pMARE0ZdWw9+fV5wyfh8uBP7z4sDOG5oK+yRi/tFOaTPXkd2Lm2j8Qtn5X
	 ZKMl7Dvq+VyYpCUYVioASWtXPl7kVkuspb2RcVVOLb2mWJ07d257P++VcEt9Hi2yFX
	 pVKDFSL6EoJ8cY/w7I8foSHhZAVEZVavzZw6r0eE=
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
Subject: [PATCH 6.12 320/555] block: fix BLKSECDISCARD zero-length range causing page cache invalidation
Date: Fri,  4 Dec 2026 19:06:03 +0900
Message-ID: <20261204100621.770724580@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index f801bddf6fd1b..4fb7fb0704485 100644
--- a/block/ioctl.c
+++ b/block/ioctl.c
@@ -181,8 +181,7 @@ static int blk_ioctl_discard(struct block_device *bdev, blk_mode_t mode,
 static int blk_ioctl_secure_erase(struct block_device *bdev, blk_mode_t mode,
 		void __user *argp)
 {
-	uint64_t start, len, end;
-	uint64_t range[2];
+	uint64_t range[2], start, len;
 	int err;
 
 	if (!(mode & BLK_OPEN_WRITE))
@@ -194,15 +193,13 @@ static int blk_ioctl_secure_erase(struct block_device *bdev, blk_mode_t mode,
 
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



