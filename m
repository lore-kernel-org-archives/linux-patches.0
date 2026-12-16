Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439326;
	b=MXci9REODQBgp1tAZNpwCO2ohyPCzw80G/YCWa/3rkGLT1FgU7SmkgpR4DyNs9TXn4K3
	 KgzYO6l9LWXGsgqpwDUJfH6pgZtiyaBL/E5OoO8YQLXJ8zf8VLzPJ0i79qjWSSuBAev0Q
	 GtfchndLSi23NQFG4RU/BQJJtAeyxflYdCRD6OadBjs2n2mZxJNCvcYPwIAQpG+I6KQ0d
	 YOjaSuVm92TV/kPtSKXmUGeeWa0+8z5GZ4avYTM429TmAyiKlpvMPsAXAokuH8aEWGGGf
	 nvIBAh+/uc9e1y4lDIPBJSPOnkk3+VGYGZAkX/NJ/j9QcCfJ8wRtLMumyKMU+PsA8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Y8Q3UdFPZxcOOIk8tSlPi6hJdR59C4/xcnawObx3iY=;
	b=Olajcrub9sP3I7UoXmAUWnznp9ecMWc9PIfJGkJpBT4kyYCoXxuouxRI5AaIyndt2Wib
	 CvDO6CaPTlEdVlWRTBBNysL22Zd0Q3JLcW5c+e/OkMi8IL53VKtV16oDVHfLvQfcFzhMx
	 SGQrxlUXpvxiVQyGV3vcPZuM9WU7apKCLfWV5+eFipMzJ43sUujMKWhEbiR6Y2dRB7LQB
	 up5F8qdERbqLP0LbbscnROuNGqfNuYHRZkjldIKrppwRAZKrFkKd4mBUgg6Gq91x89AIp
	 0k7J4yRhlzUCGBOI1BOlECblJGgnFq4FVDcOXkl29AM9dplN21Au/7IiR3ejnTS+laQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0/11anmh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10277606A31D;
	Wed, 16 Dec 2026 16:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0/11anmh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601941F00936;
	Wed, 16 Dec 2026 16:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439325;
	bh=2Y8Q3UdFPZxcOOIk8tSlPi6hJdR59C4/xcnawObx3iY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0/11anmhkPTi7q4i0YBwgHvgl3eCMV0i7/avXvQUqOM28kvEYZVknx630bEGVK+jb
	 hDle7akMw30h1Z/xV9x3pw5ZYsbl7p//Q8gT5Pd1w07vImg5CdGjW7hEUJwJrjew2n
	 vQWFwrUzwdd1E4Z1M3gDSY1xxKrOw5hAJOExvhuA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH 6.18 657/986] mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions
Date: Wed, 16 Dec 2026 15:48:36 +0100
Message-ID: <20261216145344.643529611@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -990,6 +990,7 @@ static bool spinand_isbad(struct nand_de
 	struct spinand_device *spinand = nand_to_spinand(nand);
 	u8 marker[2] = { };
 	struct nand_page_io_req req = {
+		.type = NAND_PAGE_READ,
 		.pos = *pos,
 		.ooblen = sizeof(marker),
 		.ooboffs = 0,
@@ -1033,6 +1034,7 @@ static int spinand_markbad(struct nand_d
 	struct spinand_device *spinand = nand_to_spinand(nand);
 	u8 marker[2] = { };
 	struct nand_page_io_req req = {
+		.type = NAND_PAGE_WRITE,
 		.pos = *pos,
 		.ooboffs = 0,
 		.ooblen = sizeof(marker),


