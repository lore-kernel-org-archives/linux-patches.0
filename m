Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917778;
	b=wwJBueLizJnKNufuF5QBpzKOti5m6ok6AsaBaZBJywcD08PkllYONvB2q/f+KKMXOW+l
	 CtXXPuR9Db4kvwK5F89JMZ/pJO6EBY+GjshgK2gnxNF4qP37HC6TF3OReFH6nNRoaD6vB
	 zCQHFI5aZdOvSMr9ctszPJE2ulJoqyMKHvCr5vUy3kIVQtbbFGehyz0OHCIa/g+VC1Kxe
	 wfOpitoY8tKSXDOi9Jh4rooGyQp2EERHV9tflYzMJC87ykNPgDXqq3oNhtnCWzfVm+sfg
	 7opbeQMFuyIk2UNfHFhoyVz+qSSEUbDm0gJ1LPtIZ4IWAmuZ1rIGpIVNDZUuS68aCZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917778;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ko8C/DAh1VmI3dG/ygTld9jS0Bkh00DdVvVPnkqOBk0=;
	b=CGt2+wW4JaWXRScBmMO5gw8AUKPSh05J9WzMalN/vdum8tK/wtUNe2zxd0LrR5BBTmqI
	 0JQYc8EhlypM8PG9UchkP6TgizR/aE4hQU+tmp7SNsr2ll01VSUpU5n3OuDaxAdh5wmQ2
	 5K8YD6SdqTEts3k0Dpbf/lL2GJq+y+bo0ZBO+5v0JB8nm07TjJ9Si/FO8p3iWdFDltqtT
	 bbZk2y6YBjAtQ0NsQvM0IAhehVWE5ln/n1BTzDVib+s1E6zDoU0RsY46UrwFN92iy7pVa
	 L/CAPmtx/QWLLI7gB9i9oZNPqfvo040biymnS0UpfMDzRo1Fm1XM+JGMEWLO+q92dFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D7vrKAcX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BB0606A329;
	Thu, 10 Dec 2026 15:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D7vrKAcX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275141F0092B;
	Thu, 10 Dec 2026 15:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917777;
	bh=ko8C/DAh1VmI3dG/ygTld9jS0Bkh00DdVvVPnkqOBk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D7vrKAcX/EvHvp4l40t7a5GbwFQnvq6mHXFaT4cMNnrzoiyXYlCCUTdVzyJz5HCs3
	 fjopqQErFsenzRjxMfGjByLp9bHh0oQQMcb27w3XNefin3yKfXJi0X8Qe9P1L3xBMl
	 jjnpxY9vly3Jag4tjTu6V0OKS8ic5SzR2v3mrmRI=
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
Subject: [PATCH 6.1 349/443] block: fix BLKSECDISCARD zero-length range causing page cache invalidation
Date: Thu, 10 Dec 2026 14:39:12 +0100
Message-ID: <20261210134029.373519978@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Used inline range checks in the secure-erase handler because blk_validate_byte_range() is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/ioctl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/ioctl.c b/block/ioctl.c
index 60a564ffae746..d1394cb0d0a24 100644
--- a/block/ioctl.c
+++ b/block/ioctl.c
@@ -142,7 +142,7 @@ static int blk_ioctl_secure_erase(struct block_device *bdev, fmode_t mode,
 
 	start = range[0];
 	len = range[1];
-	if ((start & 511) || (len & 511))
+	if (!len || !IS_ALIGNED(start | len, bdev_logical_block_size(bdev)))
 		return -EINVAL;
 	if (check_add_overflow(start, len, &end) ||
 	    end > bdev_nr_bytes(bdev))
-- 
2.53.0



