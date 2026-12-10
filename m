Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910591;
	b=VNXovH5Jnm9NwM7vtux7d4YVOxyTVUnlFCcprqaIUWPgilxw2F0b2r9DuWKdTDz+//gP
	 0OVD23Ttz1ZeKyrvk2AOxAop+PT9a2Qi3PxEuckfkQBu68BbHcYObTeNYDAv5wOQMioJ4
	 DmNy45ikHDSCy6g3g6Tmn+NumkEZy08N3Qz3F75eo8MiauqpL4F8Yn1I0JUqIdCY4YoJ8
	 CUkUnu5cIiN4sNMUbvKmbz3x6Z3FyztybACpVtO1NvoXvdSsUHMUho+QNPLGdTEm/RRY5
	 Xu6gSOT0oiUMv+UfR9Gg76c1lAoj2ci0zyO5LFPmV78au+fpohK6dt8d8QOHMIKNmbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/lZI6HaEyp6MRgZJphZ4dQ3MAM5uufRz8vQ0/G+4J+E=;
	b=3NaOHK1PO3PjFiWkhB1VS9J4tM9W4pVQNk6cEB0FfBA9rieIMZlwg6OyUAXsJUkYQ+iG
	 UrNrSynWo0Ft7rMARfcrSYt5bKBhd1M0q33gaH86a0MS/Pv5xaJdHpdZA0IW8D0oSpGHi
	 h6VRDT+BcunIkeyckFqPJwJJ1aFZlYLtappnE9Gy2mp0DT+fwz7piiSbJPPIdPaVIQSbK
	 rpoXwo0DP7FghTZG9cQeNeQ99XkKjiyf9NSclQwew6nqloJmRQZYs4pPPfWhSFCZxI0k7
	 X5sVqPiN+kgEZ9VEP3xXXPWSvuC7BUjHI4lL5d9bqdc8i+Hc3M93Bshws4YKns8PHVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XIKVZwo5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AD6606A31A;
	Thu, 10 Dec 2026 13:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XIKVZwo5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C431F0092B;
	Thu, 10 Dec 2026 13:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910591;
	bh=/lZI6HaEyp6MRgZJphZ4dQ3MAM5uufRz8vQ0/G+4J+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XIKVZwo5sIA1AJqg/EgYTKnInSzBRaZ91jdYaeX4oYnbOiN5EjQFsMJZ6ijeFcLg4
	 dVJ1OYWJvmgga+ZQ65AB+DuOpt9UtDbiLd7+LaxQs3DsPKJH9j1FRXSzLgoJg8z/pz
	 GoGKbXSa+bQXfIseOeQVoE/5MJh2PwwGO6l1NxWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kevinshq <kevinshq@163.com>,
	Shuai Liu <847807867@qq.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 168/509] mtd: rawnand: samsung: fix pages_per_eraseblock calculation
Date: Thu, 10 Dec 2026 14:35:15 +0100
Message-ID: <20261210134027.814657055@linuxfoundation.org>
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



