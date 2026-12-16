Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444218;
	b=MyHfA+N+2WOv85h+4XDclJdJkO79UYU5GHV0RaoZXLif3H2VZBxpRfNDIKvUJj+ATQXe
	 UMTvZpAqAmlKXHAVfUKXxgAd6Id0dYHOWpcE10fhjz6thcbtHShFFr2jJCqiGoNSz7q5/
	 8Rz0wNAyGNY3B3WYhsOXq+7JC35nRbmUh8LYse3L5U43stODOekBMfPO7xpljZ1f07Tcd
	 l9Z5pIAqOhI+W9TcSHYAX21WWSjE1jUGicfzfqJO2twJiAatXrfUcrQy49uQSnASwAQcs
	 DoWctRwREHkxMXO3xL5/HhFjNP+yn8JYzZZWMJ6Ae9dLvUP12GMc6lr1duu6+tYt1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ko++5WgDVxc3pGBXCmoByIuWzkhF8NdfC6/P8CrW8U=;
	b=YrCU1k/BLqf23O4fC5mCABrWJUP/mmeV4ldMdXrfpNHsIhbe/HSJfYeg5Z5YmOQOXxYq
	 bE7wOqE38KC2GpOg1/lIw1hS/hCZBpgi2hCpvSc7ST6vGPcCgbmYY4p2jsce2NH8LxjqU
	 9qXKY6P2z2HeRTia3O5rgoVFE11KxVjDJ/IKQdMEXDUHP8QvgqY7U9x1XpvhpYNlyn7jb
	 8cjctrZOyKxZfFMjJ2MLF4tzJXSf7vnCzsWWISDDoXa5z8NdtjscWPkpDoR6un/f3RK7S
	 DcEg3ruHDMfxmpBsWhNqT5u7w/z4IAC1jZliRvvA4ep2p65MrJovBhvbI3j3D9gHj7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PFquNwFf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00376606A6AA;
	Wed, 16 Dec 2026 18:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PFquNwFf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0361F01565;
	Wed, 16 Dec 2026 18:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444217;
	bh=9ko++5WgDVxc3pGBXCmoByIuWzkhF8NdfC6/P8CrW8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PFquNwFfIBQOS0F2H8DBlTZhAiKn8zTwHD04hoGJN3mHu9ssEZVRHZ3hClOEshhFV
	 alvnnfmqSRmnyLhan6QqxddPrFJPWFLZpmXe3Iw6r04Q9+5rXRspJIG7bGpdKxHzCu
	 hlc7hyLKryVJ/xTUV77FQCJOkiQdJwGbsSHA0FJY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ming-Hung Tsai <mtsai@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Christoph Hellwig <hch@lst.de>,
	Hungyu Lin <dennylin0707@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 033/540] block: fix discard alignment for non-power-of-two granularities
Date: Wed, 16 Dec 2026 15:44:50 +0100
Message-ID: <20261216145247.127019067@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

[ Upstream commit f6ce3d09d6480b56e357336ac080952f9525eab0 ]

bio_discard_limit() uses round_up() and round_down(), which require a
power-of-two alignment. However, discard_granularity need not be a power
of two. For example, dm-thin supports data block sizes that are arbitrary
multiples of 64 KiB and advertises the block size as its granularity.

With a 192 KiB granularity, discarding one complete block at offset
384 KiB is split into 128 KiB and 64 KiB bios. Neither covers a complete
thin block, so dm-thin ignores both and the mapping remains allocated.

Use div_u64_rem() to find the starting sector's remainder without
modifying the sector. Round the maximum bio size down with rounddown()
and subtract the remainder so that the next bio starts on a granularity
boundary. This handles non-power-of-two granularities and avoids a small
initial bio when a large discard starts at an unaligned sector.

When discard is unsupported or disabled, discard_granularity can be zero.
Return BIO_MAX_SECTORS in that case so the existing bio submission checks
can handle unsupported discard requests without dividing by zero.

Fixes: 9b15d109a6b2 ("block: improve discard bio alignment in __blkdev_issue_discard()")
Reported-by: Ming-Hung Tsai <mtsai@redhat.com>
Link: https://lore.kernel.org/r/CALjSBEvjbiGDVewuapWKhGDtaxZwcn4=22raUiBEOyj22rY7-g@mail.gmail.com
Suggested-by: Christoph Hellwig <hch@infradead.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Tested-by: Usama Arif <usama.arif@linux.dev>
Link: https://patch.msgid.link/20261120101758.45513-1-dennylin0707@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ sashal: Retained UINT_MAX in bio_discard_limit() in place of the equivalent BIO_MAX_SIZE. ]
[ sashal: Divide by max(discard_granularity >> SECTOR_SHIFT, 1U): this tree
  does not floor the discard granularity at the physical block size, so a
  granularity below 512 bytes would divide by zero. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-lib.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/block/blk-lib.c b/block/blk-lib.c
index e59c3069e8351..49f3069ea761c 100644
--- a/block/blk-lib.c
+++ b/block/blk-lib.c
@@ -3,6 +3,7 @@
  * Functions related to generic helpers functions
  */
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/bio.h>
 #include <linux/blkdev.h>
@@ -13,26 +14,25 @@
 static sector_t bio_discard_limit(struct block_device *bdev, sector_t sector)
 {
 	unsigned int discard_granularity = bdev_discard_granularity(bdev);
-	sector_t granularity_aligned_sector;
+	u32 unaligned_sectors;
+
+	if (!discard_granularity)
+		return BIO_MAX_SECTORS;
 
 	if (bdev_is_partition(bdev))
 		sector += bdev->bd_start_sect;
 
-	granularity_aligned_sector =
-		round_up(sector, discard_granularity >> SECTOR_SHIFT);
-
-	/*
-	 * Make sure subsequent bios start aligned to the discard granularity if
-	 * it needs to be split.
-	 */
-	if (granularity_aligned_sector != sector)
-		return granularity_aligned_sector - sector;
-
 	/*
-	 * Align the bio size to the discard granularity to make splitting the bio
-	 * at discard granularity boundaries easier in the driver if needed.
+	 * Align the bio size to the discard granularity to make splitting the
+	 * bio at discard granularity boundaries easier in the driver if needed.
+	 *
+	 * If the current sector is not aligned, shorten the range so that the
+	 * next one is aligned.
 	 */
-	return round_down(UINT_MAX, discard_granularity) >> SECTOR_SHIFT;
+	div_u64_rem(sector, max(discard_granularity >> SECTOR_SHIFT, 1U),
+		    &unaligned_sectors);
+	return (rounddown(UINT_MAX, discard_granularity) >> SECTOR_SHIFT) -
+		unaligned_sectors;
 }
 
 int __blkdev_issue_discard(struct block_device *bdev, sector_t sector,
-- 
2.53.0



