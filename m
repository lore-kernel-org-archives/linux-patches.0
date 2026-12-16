Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445590;
	b=Et07PDwg/p0CheLFc5/7P8Ko3sSKYMLPZTP1nSV0mtjW58qOWttNzjJHRAsBkVH2Udd2
	 UIORI1obIEKIl90RlaYbst5Fs5pECyXypxyjDsUhtse3djrzoA366nzLgLtc+1W7wDs5v
	 J+4Uk0tRFaVatvIO6KETFA9nyJOcvIjiingsm61/meOtjT3th+SjPhYRc2PwLH3Dj/deu
	 8UiJypoV6JARxH0xmx7FcTiIrjNGjj5y1mMAZujT3kUTRDoPCskIPHc+SYLA3e+cTHc1v
	 eGQEypEzxVUz+pcBYUv3+gadykarONxd4prsDh8cOlvpVYG52v7h2XpMRlEX8ieyRlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bpKUAp6mBaL4op3P9F2E96VggDFGKWALFNKa5M1e6cY=;
	b=d3gcMeBL58jA6Aa2S3lfDDHCekAin4fcSNAcKYEc9QxQEbZdRHzqJt/6ENPvVHRBcc0x
	 GPVL4IqTPSXOGzuk0vC0pPRq/fMQK5wtaOfKvYKmFGBJFheCOKgvu3lPQP2O4r1LEhwUA
	 uy3ECLCw5IqUOpIUXSk06dkSG8whSFTnM09mr74WHFciLS3JuOVp7wotNmp7EmMRChBTq
	 6PH3Oi1aGutH+3Lf8OEUdBuA+OLsrU91JZX8mU1lIiNiUYlS0qy5+W3iH5Bx72Ldq0Cqv
	 Ct6Awe2pmoGR48nGi6tH5XhW2jnr9mWEhD4jcL7DuknMMTM6CfxGBLudqScHn4gKETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o41j969K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED7A606A31D;
	Wed, 16 Dec 2026 18:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o41j969K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3084D1F00936;
	Wed, 16 Dec 2026 18:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445590;
	bh=bpKUAp6mBaL4op3P9F2E96VggDFGKWALFNKa5M1e6cY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o41j969KharjVdXN9AUW+aQfbFFKacd3qZWLX46jTJmvi5FSpAMkW+35L2STA3mkf
	 suOdOKVvBE4EHBHIZnQsMA22GpUhx1H00WRh6eurSVXc7GVLuWgegYpitokfR2+fK1
	 rJyDYjQBhzDXtvtCYaP2DKYYd5I/3pbixaV7ybLg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Jiao <zhangjiao2@cmss.chinamobile.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 515/540] parisc: fix incorrect resource flags assignment in eisa_probe()
Date: Wed, 16 Dec 2026 15:52:52 +0100
Message-ID: <20261216145300.429065441@linuxfoundation.org>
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


