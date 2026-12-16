Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442194;
	b=4wXvhRF1AUlKjfubL2k0tro7jYsLaWdMfE6RSZGYCFCTntVa46EjwrRshJs7orb0fzY5
	 TPWRjYncafThNVx0IeMoYr4Q5eBxo+wf8tIICsOLTAKDEMdx017w+xR6t+FzBZn1lLr8c
	 jZYv23daOeaj1s9AKKX8L9Z47KAgcJX/AcGSeUtqwSbNjLQnJZI660XWFCXTsAX5F+K7u
	 ISmaVcEFP8HSpA5LvgCgFR8AzTRvarBdRxYMNI4F3tOXzUXaRi2/ESl1wG9JA3HJox3ns
	 +qxseXVmQCz3j0KR7jU5TtZp1Jzz+P+Eij0KBk1YuNW9La+lHWovYJHhGev8vIvKDYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ue5gvMKnpB8xvkl+AyRGc/LsZURfI7o0GipXY6e91As=;
	b=HyjBqyhyQnc/dckYuq3xzBS0ownORgE5PKGzD32BoX2IE89igM0GgXTCgW7Wf3Ddmv8Z
	 ilNRLMB144k5HjwmdjVzAdZPNbzAaefu/TTtqniglgBPpWdunBc1U7z5sA3KgeEe48MQO
	 XZGo/xQ3gdkwnmc0ZrHFt7cbBnDhMk51J4jYXkSl0TT2Gg5anSkh4s9uWm/b9bXHRAWDF
	 XrJhMmo487sW3p9xFn0+gng4Gz0ozkYAS09b95coa1zOJ+nHtZlQ/XpqkLFkukgqhoyM6
	 WdJu0tomT8wMeBuOHYxFdCzpRgVybGwcFVU1J/7PIWiAncgKQeTF506Zgo5XQ9h85gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MezerqbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5685A606A320;
	Wed, 16 Dec 2026 17:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MezerqbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EDCB1F00936;
	Wed, 16 Dec 2026 17:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442194;
	bh=ue5gvMKnpB8xvkl+AyRGc/LsZURfI7o0GipXY6e91As=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MezerqbPv5urvBm5r7LBb7GcQlq17h+ARstmEHrsz7ngjpX48TY955HgeG912BCiN
	 jIjD04atj5MFdNH1Kvn0cC2YLzhA6z+t9T2KjXN0Vl4eIknuUbWsUf+/MmJPjA9DLv
	 CCIQL/y5SPenQa0gSfEkVcoMLmn2P2BZWbEa2DiY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Jiao <zhangjiao2@cmss.chinamobile.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.12 694/747] parisc: fix incorrect resource flags assignment in eisa_probe()
Date: Wed, 16 Dec 2026 15:52:44 +0100
Message-ID: <20261216145324.007988363@linuxfoundation.org>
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


