Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912128;
	b=PMAvGcbs+8pMaeGtU3UTtLCD1RoVqXKB3+HwMDRoBdirJ9Duf+8+rtSPs8FjMzPdo1e4
	 GBVcPY5oMnYHOWefD0l/cnAPpFXALsNJsnI9+pMPoXB5eUemBATKEj3xgCBj0sh8FAkN8
	 DNRCqZ3C00ZTKkoTcXVTZwcMcQ31rih8r4jJViEYfgAKN4sVzI4uAK+4E++yv7z27ByHI
	 kZeb47YumhYd/6RvhWoOPx8RNkLQAGAXABGOL4E/DK+k1qhJx2uhormXK65R7y3XzJgEg
	 l9WSwZSgbVdy2ZxEJU6fNc5RyRDQa9iebP49kKEScCyPOIbEorw/NYYLtDkkctCauMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5xvvVuYuUPqrbNxEcEQWgbAxZ6AYk+DLOF7yBxyQCrc=;
	b=vsnxBDKEcbmeKfdB/t3sW9E3WFWeAfuTvl1/aphPx05058TJDLdOIQVT9sHqpHedHLJy
	 EWnbrqJCLLT1wFLlD/ru1gnmIhqd1BsQLH0utW8uK8kU6LJ+MPsw8ptuSQ+m9hs7fwdn3
	 jU2F0hgU2x6vu2zjHJG7jk5KtzBjLpUfGUo7cArVrQa4wiJIhnAInpPQzERxLIFg2WNhP
	 c/58grEdoYMSufvH5JM2BbH2ohUnygbAoVVlyIRymboG7rAe0/bZhrVkYGxMJiP3B/Rz1
	 BIM2FUUid3SKA90szzrIbhb414W/fZvUlneems2sXK7uZoIQkc2kiY3smet1on/5k2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J8Cas20l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA287606A327;
	Thu, 10 Dec 2026 14:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J8Cas20l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F4D1F00936;
	Thu, 10 Dec 2026 14:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912128;
	bh=5xvvVuYuUPqrbNxEcEQWgbAxZ6AYk+DLOF7yBxyQCrc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J8Cas20lqmubkC28aMtqv1ZCNFqhAhYNz1mhbINfyyTf8QSQDe/a/syA+ym1VRqiH
	 uu8lTkIIucdfhfnQIXwhDLXyEHKLXY+oB1pO+P1bB1nkUff2V14A76eI5t+nt+M55z
	 +62smxdnryOMKnKiK/MNSLvLaUBPHyJruMHe2e4w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 204/588] bdev: do not report a statx block size below the block size
Date: Thu, 10 Dec 2026 14:34:36 +0100
Message-ID: <20261210134037.377860736@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index e7d403dd70880..13eab5db53e9d 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1362,7 +1362,11 @@ void bdev_statx(const struct path *path, struct kstat *stat, u32 request_mask)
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



