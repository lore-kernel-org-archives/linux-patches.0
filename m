Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915812;
	b=fKLewwFGAPEeDFPPjIAVhjNRhm8kCMqBOCq35JVPXcvBdAQW9Chun5Hj0q7mpAhUUvuB
	 mk1SwJFZl9ElCPLcEn9GOJ+jALjF/u4Gy/G7N3diW77C1GYvceqL9Xtnr2cI3iLsKzTpj
	 pca5+ItUPjWKjjcfu5at2+KMSrGyu3U6E4JX7tNpMxIGYx7FXJbskEnPHxvKdcjoxl/af
	 Uxba9h56PZgkojmslTxV5aDxek4jFSxFbCAhH7KWcDvyQVXnLoRrTUiaELvtxiVjHsTbE
	 IuWqrbT96yTYCKmMkwr52fa9gkkvdDd8WVRpyoR5LeVq/tT+9yLwpGHIk3ick2W+jsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qc4QaeWEB4FNSrQLweXqtYkr4VZcTg/IFbEH7bcqRp4=;
	b=sGWI4yzbmAnANeN5sLyGAJJ2QbSrZs6oF/NZayR1bWfTNgUH94oKHxmklvse837m8X/s
	 GNoAT24mqm7u/iLR9SbwAL4A7cGUrBz4Ai4DETT9c8OvLcG+ClBrvM5ftcM68PPI69plx
	 3kKxFxXXSLN72Et2NdqB73XmRj+VbSfkPFJSULyxIJc/bEBr+3s3bf+UBorbek125R0ql
	 NNMobK5hDMpTYFs4ScJ5404ncjqPhJQt9vgeKLzfjteWZ+iDQOEIs7smzTt0KuUzAp0h7
	 sam7Y388ihhG8Fx3phueL+KDsasNl8p2tFo5JIYPA/mQGot2BqwhM+nBUaqJUGqc+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dGH4rwXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F78A606A31A;
	Thu, 10 Dec 2026 15:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dGH4rwXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B2F1F00A06;
	Thu, 10 Dec 2026 15:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915812;
	bh=Qc4QaeWEB4FNSrQLweXqtYkr4VZcTg/IFbEH7bcqRp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dGH4rwXinIiC7UZSliKRGHTTh3Cgw/wMw/vB9g80FlNWeL9HymcnJObDcE53NIgYE
	 vK+g/o3fn7EnIQvzpu0C8WHIG+GB4BwZK9ORzMkse7KlIJOgKXLvNcH7ohUkHnqMEW
	 7dGup2fTK1Z2JRgUTpU4/lrx1QxN9QkyhQ8sZhVQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kevinshq <kevinshq@163.com>,
	Shuai Liu <847807867@qq.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 163/502] mtd: rawnand: samsung: fix pages_per_eraseblock calculation
Date: Thu, 10 Dec 2026 14:35:11 +0100
Message-ID: <20261210134027.525758287@linuxfoundation.org>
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

From: Shuai Liu <847807867@qq.com>

[ Upstream commit 50ac56fbcb843c706265b2bd82db5842e304e190 ]

In samsung_nand_decode_id(), the division by memorg->pagesize binds
tighter than the left shift due to C operator precedence, so the
expression is evaluated as:

    (128 * 1024) << (shift / pagesize)

The shift amount is at most 7 while pagesize is at least 2048, so the
integer division always yields 0 and pages_per_eraseblock ends up
being 131072 regardless of the actual chip geometry.

nanddev_init() later computes mtd->erasesize as
pagesize * pages_per_eraseblock, overwriting the correct value set in
this function with an astronomic value (e.g. 0x20000000, 512 MiB, for
a chip with 4096-byte pages).  MTD then rejects partitions not
starting on such an eraseblock boundary and forces them read-only,
breaking the rootfs on affected boards.

Add parentheses around the shift expression so that the eraseblock
size is computed before being divided by the page size.

Reported-by: kevinshq <kevinshq@163.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222140
Fixes: 629a442cad5f ("mtd: rawnand: Fill memorg during detection")
Signed-off-by: Shuai Liu <847807867@qq.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mtd/nand/raw/nand_samsung.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_samsung.c b/drivers/mtd/nand/raw/nand_samsung.c
index 0be6b75638058..765c0a7d8b573 100644
--- a/drivers/mtd/nand/raw/nand_samsung.c
+++ b/drivers/mtd/nand/raw/nand_samsung.c
@@ -63,9 +63,9 @@ static void samsung_nand_decode_id(struct nand_chip *chip)
 
 		/* Get blocksize */
 		extid >>= 2;
-		memorg->pages_per_eraseblock = (128 * 1024) <<
-					       (((extid >> 1) & 0x04) |
-						(extid & 0x03)) /
+		memorg->pages_per_eraseblock = ((128 * 1024) <<
+						(((extid >> 1) & 0x04) |
+						 (extid & 0x03))) /
 					       memorg->pagesize;
 		mtd->erasesize = (128 * 1024) <<
 				 (((extid >> 1) & 0x04) | (extid & 0x03));
-- 
2.53.0



