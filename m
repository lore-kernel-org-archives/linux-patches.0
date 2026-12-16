Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441871;
	b=lkKeLW7EIsiwEFccWGeOAvylnYeEjcImdJLEJeJC54tBTCjxDZRavKRdKFAvfRhxiT7N
	 MQJvDyYl0eLwlYux93MUTNRpZb+yHXoCMwpc9bAYR9Y5vDqJNTiS1BQflg7qzS+OaQMU7
	 z7q+gfzh+FL32OdGkeVDqaEwX9E3Sn0VonumEXKJse6QnbKbiI++Vbt2ii6M6A0qZLtKm
	 G8fyxGyPm28v2xgW3Of6PMn4BTjNU1apCzurv9xsQbB4hDZKCcbyXEbSvl1hMuOhTZ12M
	 l9aznQqFkGTtCEdAVmEV+XUrRDO2SMGJuEIYvdMhCjARkTJOXBG7U0JTx+YenSKjjZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4eaj1PGcvulRlPOWRKvSot7gRUf5UduWh0gD7UvA67A=;
	b=HHzFRgYqcQbAG2T/PuVR+IEBQGT317ObWlv9BAba+gxSRQfp/cyBnzud5mKJVfOupr5a
	 yjuQXntWotcNAoATyevmB3OGNAQpzO4KBOwy/iWr67VBoBzZ6UIJXSfWRQCjNlPmNErVu
	 5x+j+NtEFLCV1YIESCycBHLLX8whyYNMANrfKJsNISgEHw8Y7IGajyWjAN5AWkWorYdKX
	 QhPTDXSRk/3r7BUc+XthtgePsisrCLhj+k1YioUD6Q1At0lQ/i/h0v6CB+HphU3xVMXk/
	 2DtRxaDTzYKaYLtzAuYI8dmNxM5OcMyp1dYCl9hq/jCnLIoFNsBYn5ehJUF33qPaeMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q5A6wSd4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B039E606A31D;
	Wed, 16 Dec 2026 17:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q5A6wSd4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 103ED1F01566;
	Wed, 16 Dec 2026 17:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441871;
	bh=4eaj1PGcvulRlPOWRKvSot7gRUf5UduWh0gD7UvA67A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q5A6wSd4MhXCkLic2oh0lihQHkFBKJo6LEsWkgUg1bxvt26QqdPixq43R8oslIK1t
	 nJaMY6GZ47ZTYLNnrPsxL0BbQJOrBzXYB3/xgcxIp0AhBlsxCGlVEnUDr4V0t5C3tD
	 m2B7pyghUlk+qQ95xIUj39c1c9WmXGXU781wjeeg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH 6.12 578/747] mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions
Date: Wed, 16 Dec 2026 15:50:48 +0100
Message-ID: <20261216145321.273661477@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -940,6 +940,7 @@ static bool spinand_isbad(struct nand_de
 	struct spinand_device *spinand = nand_to_spinand(nand);
 	u8 marker[2] = { };
 	struct nand_page_io_req req = {
+		.type = NAND_PAGE_READ,
 		.pos = *pos,
 		.ooblen = sizeof(marker),
 		.ooboffs = 0,
@@ -975,6 +976,7 @@ static int spinand_markbad(struct nand_d
 	struct spinand_device *spinand = nand_to_spinand(nand);
 	u8 marker[2] = { };
 	struct nand_page_io_req req = {
+		.type = NAND_PAGE_WRITE,
 		.pos = *pos,
 		.ooboffs = 0,
 		.ooblen = sizeof(marker),


