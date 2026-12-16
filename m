Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442452;
	b=DVdzUmEPUZ6aAlxuDn6rjiiyoGKypIPMQzi9l8iv6N8PH3zZGbvdSUSkUyu2BAcc+Hq3
	 CcyGtvhyNgunxjaiEcL6h3Ei/OhbPlZLZfsw7oK5SOM1ELKcOvUAn0Sh96Mo4bnXd1DAV
	 Oj4lVfByoa2K9wnWTvkyz6wMjIYFUdO4XD0bxwtj0IJUYmPvh9Q2gcfadDB594wAdEEg2
	 9BdBKBTl6UB8FVRfeao4W089k9qka2SDkCX54+Zdg/eojcrp5RdmMKlO8vW8NtVOErPaH
	 OeFlvgPtmZxIBUV3Tq/errYUrnrLL2i0l1jbVmDYJHelHoi/11JzrSVrC5GTZSDg7jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NhPRAdyUvmhgkM8ADSDQaDjYVutpoK7LiDTC+dmF9vg=;
	b=E63InfdiFEvcOTxDYhhnIE47Aau6sIgAmb6wZvpKf+f/0tNup5VUtoYx9jBDBrd6SR85
	 Aud56SccLi/cZXILHVXWXuIJ8b0sSnVXd+QRbJWdtG3/qZpY9Kc07dNnX8Sap8dsnQ8A+
	 +ojg5KwpZXyAX3Wc2Nb+QdaP/d/TAZjsbS4NHjvc5UHvGufmRsXLQ6ccETJrAAvAVQMgI
	 xS0jsR/DkwundUVF3QPRGQ/7wLEgYIF2v9HMnJngOLt818iiCT3EVP8LpbPyhOJq/yR/6
	 hmGV19rO+GS7gi+vPfZVfafGgknzMngjd+KFphlAj99XNc9bI+InWHygPh2W1KGVOzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Na5f8AFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C2D606A320;
	Wed, 16 Dec 2026 17:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Na5f8AFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78271F01562;
	Wed, 16 Dec 2026 17:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442452;
	bh=NhPRAdyUvmhgkM8ADSDQaDjYVutpoK7LiDTC+dmF9vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Na5f8AFGUM46gs1VgjW/+5lhqJhH3P1w44J9ZmOUGjHoo4RH4gvEVbUuCfI477s8D
	 Cpn/vAXiAPw0KDBmEAU+N4mLWYZuD9sS3vnlgnsUmjzVRl5WmGwptaEz3O120EKxqa
	 cK1+JeGeDU18S1gg1jzjEoYr8kuAZZJAtwZfIQEQ=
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
Subject: [PATCH 6.6 034/631] block: fix discard alignment for non-power-of-two granularities
Date: Wed, 16 Dec 2026 15:43:30 +0100
Message-ID: <20261216145254.840968191@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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



