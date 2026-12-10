Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910742;
	b=Gu+4u8xJHCaP7ySoqh3FrVCVQ+k4FY5En9mFl9cx10DQuYhWDOdnKJPwwMhR3deWAFTe
	 THKsowo1h//aoEnaV90wKWo2RkYceG2RX/h9/9yx69QHyzsocXiHBYjN2cW2gspHwAR3A
	 J+nA1VB873uyJBNMrcS70mpyMmI8KiQw9HPukre0BjYlwXbj0q7tEM8ZI5kIU8jH9JZ5A
	 1VKF4DKnZa+/zQW/2Hb/qBAySXEMTbo/QmMgda155786rVZIVYK6E9kkNbLL8imX/ew+6
	 rxDgIxzUHmfNxJXo6enej1U/3ZTPNajnhy0AaqZc9cQ0bzsgHmyHSVXvVz6a4kjXf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gJ5jvUVBWipNkuS84JKQhrtGQzM1She7xsFpdzn2uAU=;
	b=L2nhJoLRyUmcEcjw76VkLWQjBLzuPM0SWJrLMS8RnjTuj6XzttohRSBLaARCw661q3HB
	 RxP0Cubs9yYLl7mtkf0HXk7fZy4k9wbrwMeBTtmLSNLmLfAWqpwhScCVLhkCccU2AtrzG
	 x7daIWrWDYbe3GvxX7QcoQl23atvQl1DSNBPxBnH3c6uSIF9a+ULgEVKxlau2CYWoH1Fu
	 L6iVY9dbJfDzrT3FR6xBV8XO7Uq5jdMx3Qa7ochk/mgJBhgIz693PgJKLSwNA/vHvwRmg
	 5IMY/3E1pxb5ses4xblFQTihfeHC1a+tAatuv//IJkdmokoQi/+nVeTu8OpeIVHyktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RXsKmr0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752E9606A31D;
	Thu, 10 Dec 2026 13:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RXsKmr0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB38A1F0092B;
	Thu, 10 Dec 2026 13:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910742;
	bh=gJ5jvUVBWipNkuS84JKQhrtGQzM1She7xsFpdzn2uAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RXsKmr0tHptCxRDNMSgB/bA+LqRzTcQq+rp0RKUxOZeCHZLiy3eUceZZf4ae7If/w
	 6XovQCr6mVscyYSKzF5ELNJM6IdhfJHmuzfKYMMHcpW2k6dt1qAesVZ9McURb2vgq+
	 GewqwjZfWWZnE+U/9oUMB1b4zpGhE1wne703ZXkI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 221/509] bdev: do not report a statx block size below the block size
Date: Thu, 10 Dec 2026 14:36:08 +0100
Message-ID: <20261210134029.230321670@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

[ Upstream commit e7efca27aa9d143ab5b0aa11cd78d30e99347b55 ]

Commit 425fbcd62d2e ("bdev: use bdev_io_min() for statx block size")
made stat() report the minimum I/O size of a block device as
st_blksize, so that devices with a large minimum I/O size get large
enough I/O. Commit 777d0961ff95 ("fs: move the bdex_statx call to
vfs_getattr_nosec") did the same for fstat().

However, the minimum I/O size of most disks is 512 bytes, and
st_blksize was 4096 for them before. As of now, programs that size
their buffer by st_blksize, such as stdio, write to these disks 512
bytes at a time. Each write that covers only part of a block makes the
kernel read the block from the disk first.

The issue can be reproduced on a disk with 512-byte sectors with:

    stat -c %o /dev/vda

Before commit 425fbcd62d2e ("bdev: use bdev_io_min() for statx block
size"), the result is:

    4096

After that commit, the result is:

    512

This patch will report the block size of the block device when it is
larger than the minimum I/O size.

Fixes: 425fbcd62d2e ("bdev: use bdev_io_min() for statx block size")
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Link: https://patch.msgid.link/20261112174805.1200379-1-hengyul@cs.unc.edu
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/bdev.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/block/bdev.c b/block/bdev.c
index f20f91b3176e8..c9a3d7832c42a 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1430,7 +1430,11 @@ void bdev_statx(const struct path *path, struct kstat *stat, u32 request_mask)
 			0);
 	}
 
-	stat->blksize = bdev_io_min(bdev);
+	/*
+	 * A buffered write that covers only part of a block has to read the
+	 * block first, so do not report less than the block size.
+	 */
+	stat->blksize = max(bdev_io_min(bdev), block_size(bdev));
 
 	blkdev_put_no_open(bdev);
 }
-- 
2.53.0



