Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443741;
	b=ImWBAR4u9ODJTIE5VCuEcoX6U1OdlHE4nrbmZfNswVN1kk9QPnEyjsI87ShOL34IHV3l
	 E3fO0j0o23Hvo0wVIT0bbmajevMLm+jHwSec/xCdwIHNBFM4q1jiRCCiTqgqVh7Upc1XS
	 H6BgwjUZqImR69c6b4AYaU4HKaQs14AVcnhY4xwPDLTix0sj2wPhw10bn4FwI3LuH2te3
	 ozFXdI/tqpalgrTCLI1oS6VkHXl0dtYngaj8ONEArB1QHkDcRaPscKSllWGB/Gwvdyrxx
	 saBmXSZwe3t83qCasLbpauk1CIjc0sMtfwOCO0Sez+wlqVEg786jutuEUppbYeNSP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8+qPlDcdnhvJDgR1B+jcUvj3jVbDJgF3PKQdaEGnWrc=;
	b=qMs2iprZlv5mWfMapmjOUhh4CuDoAVGf7gVVlp4NsvJnRp364+129neqHC61lN40852R
	 vAt89VGGHE0oFO2BHsV9h9y+3FuCcL/8VneLdadGpCCrH3PfF1rAF6sGq7yoaD0KCWrcd
	 /yejZBAlQQKc0p9E9CQ5iaJt5TKXogK8ihEyuhkrbsWUR3SMbhkpa7RVMqoENmRHIx8l/
	 3cp3TeH/txzn7kpX71T6KgZah8j4pXpFPFbfz/rsSv3UID0uXgO8JMlw8Qwa9cqeTa4EI
	 paPrzdXliLSmDIhPp00egczL/fr5T5mMD2G3yau97npSWhEB6Wr2YtWp287NKqkFIhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Jn2aF/0I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134C0606A683;
	Wed, 16 Dec 2026 17:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jn2aF/0I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9DE1F00936;
	Wed, 16 Dec 2026 17:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443740;
	bh=8+qPlDcdnhvJDgR1B+jcUvj3jVbDJgF3PKQdaEGnWrc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jn2aF/0IqoX3DztV8ArpWc9bgTDXq63joJFeJNx5gBiLSVGgSw01bC1q0vjkwr2ca
	 tJ7gZrIQhM2S8kP5QscDLVlluytel3EL4gTj4DAw9KMUjKPqgTH0qsPGHpt5xypgP4
	 JZsT6EXTbW+Klitx20YcMk9vKPX1huN3n3IslUDE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH 6.6 495/631] mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions
Date: Wed, 16 Dec 2026 15:51:11 +0100
Message-ID: <20261216145307.320508500@linuxfoundation.org>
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


