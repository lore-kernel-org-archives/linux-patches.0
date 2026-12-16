Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439847;
	b=16Mod9ycKMMSrx6g8Y6dyn2tb51kA/52pUeCpvazYjrLlMzfUTnij5WTNwDaDp0vMR6b
	 McJbuE/cCPH0BuCTJvapfoRdToJ/WTiFoirrjx6hzPFpEBLRL6UY9PqAHzFLrvvYlfBLa
	 RgrcAr4WbYoB0k07gPwU6QbszozC5rjIbYPiy7FyyJc3isI4WMNCUNtze+eVrkA2Qt2o8
	 Qit0fpjL3VI0j36ASVM+lVN+MtAY/SKZi4KQJxk5L7xvHVdd9KNbPKQOhzw9tzPhUCIqJ
	 oOzDoWdvoMzAhs9qiPgIJpN3CiaLO+e/dFaVlz399w1rhmsEiFGMTDrOnRADvqQck0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=elAE1VSU6iuRHZtPEOh2C9IF8FX24NY1VMcZ+caW5H4=;
	b=r5vveQjZLANRMYynJdXip33vd9qluI0IRiMlKbK8fJ9tAmMJIlaj0jJgqZA4Xh2ypF0P
	 Hxo86qB3X2woK+08lcaWquu/QLUPV3qIh9OmBDk9eUY16YJ5ShgA2fPkbcp1uPy+aOSD6
	 PJItuWxQNkkxDye/SQJLdqnSH7Z+kAZ6UkCcv7FYTnDdBOZQaGZ7DGG/VO/gCzkvMuyhq
	 bFcpMyKISyNkITiJPGd3LrlO/ETpWtIMbDWS5OO8fvvwY/hGJF/ZS0DUcuwJSrNdll33U
	 4H9VCL2oNe5lx/wiymXI7qz8w4x4ngqy2h4rZWIb92GG4wWPagDEkqIyEkP5oSNlrKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DEQwux+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D63606A31D;
	Wed, 16 Dec 2026 16:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DEQwux+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561401F00936;
	Wed, 16 Dec 2026 16:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439846;
	bh=elAE1VSU6iuRHZtPEOh2C9IF8FX24NY1VMcZ+caW5H4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DEQwux+KvbtXJ+p+MznMQEHfcmFskBr0xgSn3JGgjgYR8rWIl1lrzZGT8/KyZaMCf
	 ZwQqdhhC4ZmE1LX2KSNjXBt3Zsrojb9QK6C2vP697gqIPBp+pjsk9A9D8uV/XlKWjg
	 P9rQg6fvBTzgiaElrmFX7DpWJCez4pqNGEnmhC5c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Jiao <zhangjiao2@cmss.chinamobile.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 804/986] parisc: fix incorrect resource flags assignment in eisa_probe()
Date: Wed, 16 Dec 2026 15:51:03 +0100
Message-ID: <20261216145348.194896212@linuxfoundation.org>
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

From: Zhang Jiao <zhangjiao2@cmss.chinamobile.com>

commit 53648eb53ec5b2f0de93119a3204b0449d9abcfe upstream.

The eisa_probe() function has a copy-paste error on line 318 where
lmmio_space.flags is incorrectly set to IORESOURCE_IO instead of
io_space.flags. This results in:

1. lmmio_space.flags being overwritten from the correct
   IORESOURCE_MEM to IORESOURCE_IO.
2. io_space.flags remaining uninitialized (0), causing the
   request_resource(&ioport_resource, ...) call to operate on an
   io_space resource with incorrect flags.

Fix by assigning IORESOURCE_IO to the correct io_space.flags field.

Signed-off-by: Zhang Jiao <zhangjiao2@cmss.chinamobile.com>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/parisc/eisa.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/parisc/eisa.c
+++ b/drivers/parisc/eisa.c
@@ -315,7 +315,7 @@ static int __init eisa_probe(struct pari
 	eisa_dev.hba.io_space.name = "EISA";
 	eisa_dev.hba.io_space.start = 0;
 	eisa_dev.hba.io_space.end = 0xffff;
-	eisa_dev.hba.lmmio_space.flags = IORESOURCE_IO;
+	eisa_dev.hba.io_space.flags = IORESOURCE_IO;
 	result = request_resource(&ioport_resource, &eisa_dev.hba.io_space);
 	if (result < 0) {
 		printk(KERN_ERR "EISA: failed to claim EISA Bus port space!\n");


