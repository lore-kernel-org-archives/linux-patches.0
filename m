Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914221;
	b=4WlC2KVtAFm++NcnO1veP7qA//CrQvQd6KOTLHW4cK1yhxmUhDhOKwD9tz3+6yvJ2PCX
	 KuyE6QLQg08CkSofRJsgzvRUdjlEuqTTQ8JhF/bc968McY0tDPTGnnmoWmf78bCTX12Sg
	 5XTY+qi+GuJmZIEl4RNkVQ2MiHHj6wuC673JmYs4GHvpw1v5+u1YbV1FvvsVvh9OG8y6a
	 EhifEztxDoi1X1/YNOamhM9kixvMOj6HKoEd6JqoHpJKc8CabCOyOxhRLUth7tmTpSN7O
	 m6h/+6n1x7Ns/xZkIxKn+FzdJSV+Q8vY+2jLq8QBgeb2JvHwhUXe2UGAuSqfjHvhU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFhIAwThNipoulbrVfh9VldkAm5CCGPwZTZVV+yyU44=;
	b=4NSXBUi4i2R+lr3oULvj8QstetzWdG6WWB33l+glI7RjOfBYbwNOEVf9ApLVFidKBtsm
	 f7bwusfxvLy3pYVt6AFGGY6RE6Zorrs7xXxZmus/EOGes39S58XlIuxcuBNGOyvo7Qos9
	 XIlumpbfIoMvtG3TliJP+B7Vp3jAkCN9JJLh+spi7aRR3otYnu1/b0lKJ929O2q3L0DOP
	 6D62jieGvs03todYjjPDDLndoLXkNSVX761KT5QjafleaqHYPqHXRS5EcUe8iGJnQBx1C
	 0IIdg8kVS7nQ+KFRnd/gbE+wZecpQKIyLWQhJoDlWrsQ6OyVsQ8juJZZIpFQpKgWEww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BUZtmmAL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140A4606A31A;
	Thu, 10 Dec 2026 14:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BUZtmmAL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A7411F0092B;
	Thu, 10 Dec 2026 14:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914220;
	bh=jFhIAwThNipoulbrVfh9VldkAm5CCGPwZTZVV+yyU44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BUZtmmALn7jvb/QYoQ9z8fSYANI+iW5MAWi6zFn75uMHrqsn4u0SsLnBEhdHt49aE
	 xsvrVrPUzxazfaGBPWO6O83fptFZUhugsXwXCJQ+6hh/ANpJI8VpzP5dP/8ucl7S0F
	 S7lSlvPt86ixeCrv6ZEBXocbsPg20qT2DHUbXu9A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kevinshq <kevinshq@163.com>,
	Shuai Liu <847807867@qq.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 191/592] mtd: rawnand: samsung: fix pages_per_eraseblock calculation
Date: Thu, 10 Dec 2026 14:34:22 +0100
Message-ID: <20261210134037.354337882@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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



