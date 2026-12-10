Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911972;
	b=O9EeoBkrPy3wWxnxvIg2SiK3p16NVnvFuL79L6qdn9eyxiI3UPISaM5+jnFPX8rwysi1
	 0l3So4UvPFVajeIdLThHNC6jYcvTwvFnIqJOJPb2p1ctlxJa9zL9wuvGgwoMcF3icKh9R
	 LnvWt/h1vrgaljiRJpJtnRMfYJjP4Jdr/m6FyKwwyV58fz0MPZ5uiqmukwPvbduGJhshd
	 0mQJgjO/ISG28EGVZsV5gsmPv6uhhXdKAXsjGGTaGISqyiitFKuEjmb7tud2C9i4KLyl8
	 wCCN8fu546hqH9nqYV/TDSFponxM79TzBbtUl2rvRE03G7SqW2aEALuFSvTRxHaTwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/EhTq0zONUideU1ZGlJgeKtb/EK/zeZh3/26xxBiosw=;
	b=WmyZMFy1OoZZTo0+pLtRVrYBTx3dgZTPZ2ovBHgS8u6mPRbvN2hKnzoWlxGd8glWzkWC
	 0YJFSj8SBvXc65cO97zzFtufL04ycsO2RA7lpzAlao8AomdQaSqOAnfbT4svAOuAGVvxh
	 2De1pm6LtlOzri1Cd7Xb7ZZ3RHClI+2zAy7fFj7bFFbU0b+uvtO5znFNxDL4U0Q4bRLS2
	 dPupjp1vhpViYz7lfYt3Wvb3BO9KU751Lh8aR6HZSAAs1qxGKvYpCaxIN/1MYL7SVBZF0
	 Aw+0fSCPvFRm/ZZresP9XaechwBxw3FTmypiSy1ZypJuF68FYmJjxpuYxdsnsmOx/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hvf49hPk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC05606A33E;
	Thu, 10 Dec 2026 14:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hvf49hPk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37C61F00936;
	Thu, 10 Dec 2026 14:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911972;
	bh=/EhTq0zONUideU1ZGlJgeKtb/EK/zeZh3/26xxBiosw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hvf49hPk7e5ZxGZhjIVgtINjIQKI22vrYKLl2XGT6YrWjbInDymk5CArRwnO3knXP
	 gOiTdUu3AoBMWU2YynzhiBqd7ttYQysIO92PCAOcm2okdn+jhCu+TxvWLJYVW9EPSq
	 6C51kdsCqvlkuUpk3C6ndnlHKHYKhiLSa7DkWjC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kevinshq <kevinshq@163.com>,
	Shuai Liu <847807867@qq.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 150/588] mtd: rawnand: samsung: fix pages_per_eraseblock calculation
Date: Thu, 10 Dec 2026 14:33:42 +0100
Message-ID: <20261210134035.956150876@linuxfoundation.org>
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



