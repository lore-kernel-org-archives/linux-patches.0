Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435647;
	b=at/LB7sprn4baSqsH77SpKfj39D1r/wF+5PQScmeT8NIquzlUSgtF4kxPOYcxF7W0Jwv
	 B0+4hnM8LXEvYkBM2ejjiTgz4fzUAKVGkJRXCwddULMBYKtwW2r3CKF7F9nLo6ZiCmhCe
	 wvpmBp3lz6hczSvNY2tP5Sn/EFR3TbEAcSAESI+XR988lwuCLrYOIROSI1+pbuH6GhvJC
	 3N/TEdSwA8Be+5SqEN+JwdrO3zjmt3c0te7FHO4Sre3xLYvCpLFZNNHzZ5B8eoG14Nqmz
	 xgNOJs6+E3MB2DY+YfLnzCMXJLaTXhUqP9eerWH+P4SJCIk5fVcbAylErFXIP3jfwfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435647;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XTSi8EzT5vQQgj2CK3Yv2HCq7lQG1jM0yZzdLxWW8mE=;
	b=yBkZijRA+oZuc7lpKj+Rplroj/zRHR7nH1WAZR1Pgz2RTbRjxPSktckfx70wu0uzLT4j
	 AzR5ZgueUm1AzWpX1brd7ghtUy8z696utmti8lEjmtcLciBaaBbb7sdIZH3Sj4pgD7E6O
	 fksdY+fdMRLlCgrOFm5TzRZBdPaUPaf61r+N+BO35/b0xXMNdlf/mLu3iTMUFt3JOIyE8
	 4eojPAgYBuYJRhKxAlcSbJzLGg02SWeCc01gzj6EDh+dNRuQKqDwSC+18Nz/yOEWzOzty
	 svtNtT+glXVXZoBhFEhwNHdlwHAja6IUVWJkoAOWJfH2SUMRfqsMbHddnyW/FQWYO4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wKvAwshs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E0F606A31D;
	Wed, 16 Dec 2026 15:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wKvAwshs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 830FF1F00936;
	Wed, 16 Dec 2026 15:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435647;
	bh=XTSi8EzT5vQQgj2CK3Yv2HCq7lQG1jM0yZzdLxWW8mE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wKvAwshs74Hua/dsfZgXHs4yabMAa8My3cLa4pYX8eM1HHq4TOMu4yLiRrje061hF
	 hnWbBb9Bu2ou4OBCA2CjgH4yuCJexKd23zf7fB4H82sTxb2dMlUOPiaJj9FT6VZ87c
	 biTThss3i3ws9yVNOigVIzUGg0EaJUp/lGYyptDY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH 7.3 0773/1124] mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions
Date: Wed, 16 Dec 2026 15:48:34 +0100
Message-ID: <20261216145402.170061312@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -1105,6 +1105,7 @@ static bool spinand_isbad(struct nand_de
 	struct spinand_device *spinand = nand_to_spinand(nand);
 	u8 marker[2] = { };
 	struct nand_page_io_req req = {
+		.type = NAND_PAGE_READ,
 		.pos = *pos,
 		.ooblen = sizeof(marker),
 		.ooboffs = 0,
@@ -1148,6 +1149,7 @@ static int spinand_markbad(struct nand_d
 	struct spinand_device *spinand = nand_to_spinand(nand);
 	u8 marker[2] = { };
 	struct nand_page_io_req req = {
+		.type = NAND_PAGE_WRITE,
 		.pos = *pos,
 		.ooboffs = 0,
 		.ooblen = sizeof(marker),


