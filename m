Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445378;
	b=dj2D1kNeTSYnOQx+Kl4m9G5pUvWXgqoKqR5zon0fnMIhDbhAIwmcykD88H86EnINvXWL
	 QQYIU3kVaZkyJCoBzXuz2F1+K27YAXD8m7CyelT00GenmXcIuK8QH3CjsYHTKlj7YDd8h
	 0BEIhpwA/xyudEpgu8E2DCAe/QhClIafYWvuhZ0EtNG4Pb+Ee4upbvdZZZHZoV6QWfRYQ
	 NAG2B0Xfhqs/D4Qyi+Dyi+0i7Y5PPOxID6DQuc+EzL43TBQBJJn3/5fpcB3B/M5f0mhqK
	 8CVwtD4NLn+SZYbaPAezRYnIkKfwTie2m8z/weBU8nEKUZ886GhHs8kHr5D668ZbwrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445378;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NKKks7MRk9MQZT2V6QMOtu1FhtN7qfDFbTPF9est7aI=;
	b=eXaejRZj4YjN4sxDYz+NqTK+xn2jHifCBIhHCABmHopDTXZqxBknTJvBVP99kB8EqeJm
	 K9AIS8rMftv9XbeUvwDufJhSddXKtVoO5NdzT9llgWqmyTYrO8vgjMR+wHIllToFpncJa
	 35d5aihvlcXOqN1XP/0ZitR8VTwlYDW7d5l4tgYVlOoZegwvmCaz8xPu+WJILjz83URKz
	 nMwsQqC38ARtwOj/WsNlikqyDYLrUBFMkah2roREk1aJnm5ivz0qaNZv/c4VzkdNqgNL9
	 xdjn1OlGcAcfsJOp9BZ8guoM8q5vtXd4uEdhKkYeLA5ICdqG7EHGc8DujuvwfkEd5Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BWgovWpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF807606A322;
	Wed, 16 Dec 2026 18:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BWgovWpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A40B1F00936;
	Wed, 16 Dec 2026 18:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445377;
	bh=NKKks7MRk9MQZT2V6QMOtu1FhtN7qfDFbTPF9est7aI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BWgovWpXiRjH/yDm5rlI4E2Ev7EM5e/q/OSCKVz2QtWeWIO4hPSZposDeoBbIp7a5
	 +2f1hoO8dUhiHfVsOtb2UJpbDBfaao2+H6EDPtWWB070cEBdO+rMi1fEMgJW4hGN/9
	 aPYZ+e/sLOErnTXS06BPYnb7w9PZMeeAJBRCUfag=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH 6.1 438/540] mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions
Date: Wed, 16 Dec 2026 15:51:35 +0100
Message-ID: <20261216145258.391338573@linuxfoundation.org>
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

From: Gabor Juhos <j4g8y7@gmail.com>

commit 14b6830335eb6d70dec7a235094d66c22d38eb07 upstream.

Commit 701981cab016 ("mtd: nand: Add a NAND page I/O request type")
added a 'type' member to the 'nand_page_io_req' structure and updated
the request iterators to utilize that, but the spinand_{is,mark}bad()
functions were not updated by the commit. However in both of these
functions the new member is implicitly inititalized to zero which
corresponds to NAND_PAGE_READ. This is correct for the spinand_isbad()
function since that uses a read request to get the bad block marker
bytes, but the spinand_markbad() function does a write request so it
should set the request type to NAND_PAGE_WRITE.

Change the spinand_markbad() function to set the request type to the
correct NAND_PAGE_WRITE value. For consistency, also update the
spinand_isbad() function to set the request type to NAND_PAGE_READ
explicitly.

Cc: stable@vger.kernel.org
Fixes: 701981cab016 ("mtd: nand: Add a NAND page I/O request type")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/log/192383 # See "**Investigating `req->type` in NAND Write Operations**"
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mtd/nand/spi/core.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -746,6 +746,7 @@ static bool spinand_isbad(struct nand_de
 	struct spinand_device *spinand = nand_to_spinand(nand);
 	u8 marker[2] = { };
 	struct nand_page_io_req req = {
+		.type = NAND_PAGE_READ,
 		.pos = *pos,
 		.ooblen = sizeof(marker),
 		.ooboffs = 0,
@@ -781,6 +782,7 @@ static int spinand_markbad(struct nand_d
 	struct spinand_device *spinand = nand_to_spinand(nand);
 	u8 marker[2] = { };
 	struct nand_page_io_req req = {
+		.type = NAND_PAGE_WRITE,
 		.pos = *pos,
 		.ooboffs = 0,
 		.ooblen = sizeof(marker),


