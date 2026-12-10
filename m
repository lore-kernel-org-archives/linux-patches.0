Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910519;
	b=n3Nq4aBRuhU51AjgaBOaYUHFT89rD0CxjnzExgS3ljGoWcljPkQedICNUjLlDNuDIvxs
	 IOJw31buqC++v4VwAwJr/Hy7nlX2eScAIBKGFr0IR0pOmon1AdL9dRGUrqzZqVHZ06lMW
	 j6rAIJGIlrF9sP78Uv5ryHfZLXD0jAkzcuNi6gI9SlBoivxm2o3pNhlPK6ok9jPTWfVRT
	 Krhn2Ssp90CZkULCZatHjH2yKfeMcPU5JXs8L0zJ4eTzgiJOv7Kl75PaI1/7O7hKfoIBs
	 +wZjI41qYgqtjj1HfQcoui0M7ctt7VrrBzDyguQLrY3aXP2LwXg93D7nGNrpX6SKZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jKaWkvksTHdpEb4tZc8EoOvJw1LB3B15BY7U3GOya/s=;
	b=MhhT+cStkJDiNXVw8+V5sfav0TjIbVMxM7yPuxucRiIVJPqdWYNxBn5jkUUZc/4mVeEq
	 LAlD2R0KbQgkEq2UL4+YJCqpn8sqdd0BEh9D5LWOvjU25LgXNL4CSWq9jo5y2KyBIo4Dh
	 DStIqEWH1N3sxYowceRITudm1X8PmI3wZGS0Md//lNEZhm8wkueLOUaeqKSnuonmCzPcN
	 Sa+Av3684Ih63Ec76UPNq8cCeJ3/PdmWuRqqVG+DBsxe/58HgDmZfLoafxP+/Gfok/ig5
	 QUgq9QrPopWtaN+mNUGQdTvkLM+lP23KAa44yPfwt/YtaD9B9gKXkrjriQmdiVCEKJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LNAFPRbX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F4A606A335;
	Thu, 10 Dec 2026 13:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LNAFPRbX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC2E1F00A06;
	Thu, 10 Dec 2026 13:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910519;
	bh=jKaWkvksTHdpEb4tZc8EoOvJw1LB3B15BY7U3GOya/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LNAFPRbX+ATwkjJVDUaX8Y/erO1A2wwlu62koaG1Uen2Ji9udoL4oKfeuaoJum4DH
	 mWk8bt+c5xBt0itxsQwCIcP8JdAUdV30i1Ac+Fsui17nNxlxFYCTkZVROuSX3zFEQS
	 mrPQ8I/OoAflr79hiKKoDVI6KDG0pbllhK+R9s3I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ming-Hung Tsai <mtsai@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Christoph Hellwig <hch@lst.de>,
	Hungyu Lin <dennylin0707@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 141/509] block: fix discard alignment for non-power-of-two granularities
Date: Thu, 10 Dec 2026 14:34:48 +0100
Message-ID: <20261210134027.108684038@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

commit f6ce3d09d6480b56e357336ac080952f9525eab0 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 block/blk-lib.c |   28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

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
-	return round_down(BIO_MAX_SIZE, discard_granularity) >> SECTOR_SHIFT;
+	div_u64_rem(sector, discard_granularity >> SECTOR_SHIFT,
+		    &unaligned_sectors);
+	return (rounddown(BIO_MAX_SIZE, discard_granularity) >> SECTOR_SHIFT) -
+		unaligned_sectors;
 }
 
 struct bio *blk_alloc_discard_bio(struct block_device *bdev,


