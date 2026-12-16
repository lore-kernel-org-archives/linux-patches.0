Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436246;
	b=Q4qbgEttoeSZzDvctZLWNnKuFn1i8YG31bY1/Jb+uWvhywNVWEROjM6KgopDahUkOSsT
	 Xhg4afrkQJ82xzlL9XWS9RCBYCo9VNs89y6DNDT1ebima0ObvKel7eKa7YevojNT/IASz
	 Ik4b6hIKIENN1qzTRE9a78/hMx3LM16o9yF6Kgy+twYkOqCmQHr69IqjwkyF6+ktX5s30
	 JeYAoFmsL5BSoKnA0Yn6iRiAIY/gonJGKtBid8hILGRQ+6vx41S19QgJJ+05G4BNMi54U
	 6cdfJo4/yWhfaDP/9V6z9+bhNMniKDU7uIxnAjdFq1oJ30EFExRlLXmhVwUUX/I9nyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/UFXgJU8567rMORaO6mBIkWTIHbVQVzx5NUoArHfilQ=;
	b=S/8fCv4nFcFRTgaJAu63AwQvknietPX9l7uO+XTt43JLWQMZjhD0/1tUjBBoIeBAFvqk
	 TO3YGKFx6a3QoeRH2yLJN4tmOPQVsC6wM2Ey71vd806ftVPRYMcnRb4A1D1Gw852GJOLq
	 n5LuTS7GwpaKxHb4Enib/kDVxXQaDg0r8rqB4IxQWwUuXf2XD2j29D0EQ7qVbrPUohuDW
	 oSbmTBQ6fxrWyJJ76WXrQqmWSjkC5DMJn1utB0wH5Vn9R9jfc2ZnLvXMumwhAXDEc2V8Z
	 I85oO8G9N6jPCh7tPaNfy1St6yzssEEDrASXA+0GYkbmpNvy6bgJQtsAxQRFO65zUDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jxxxa6JY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957D160A380E;
	Wed, 16 Dec 2026 15:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jxxxa6JY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B50031F0156B;
	Wed, 16 Dec 2026 15:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436246;
	bh=/UFXgJU8567rMORaO6mBIkWTIHbVQVzx5NUoArHfilQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jxxxa6JYkTBgrueuWiarI3qeQcKUTE3fkViPLj1hXTaw1iSq0+YUKnWcH2jX2VFAa
	 r4xDYP00etTfhSTdJRS8VE85dfuenQFH71ZtWXMJ4loV5yMPZ3wJrhYU+KA3wD4raC
	 XVL0UvUMcwyNQ36hWnP2DlCbuSqHFpoovCMOQG+A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Jiao <zhangjiao2@cmss.chinamobile.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 0949/1124] parisc: fix incorrect resource flags assignment in eisa_probe()
Date: Wed, 16 Dec 2026 15:51:30 +0100
Message-ID: <20261216145406.579800205@linuxfoundation.org>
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


