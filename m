Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444009;
	b=VFnBJ9wWSea+LwtWmbz6BFhm+KnKvUlfpSQZS0j2GZUXqjkyyKJveAdF5P/ZVfuFz0RT
	 B/G0Nge9asbqkgKMtEULq6nksd7RkD+QSV7urJUj4NldGWPsYinKf4fKvEayaQY9qyHwB
	 gaTfUkZg7hMb5m8PscLXu6a1S05aLKllflkhXe5M+Vd7cmt/VMQG1SW5aebgU1SsbxhG6
	 y35xDNbV0O2LXUquryRQ2ypcSKwffjmBDYrf7xqGK4y34XZXoWyY8MiQd2MPWEh9Y9fHR
	 00cetEMFl76IagOXbiwwcnyoiNBM4cR6xN6pGsBMgsr111RfxuPoxxfCrKtOb7YQbqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r3OqqbeEOS03H52DnIhCpZmT2Qs74sbuiQaAYyiJSn4=;
	b=v+V33Lgr0oEfvTFXsC0KgHV9wZZsibd88i9FyGWSUBqQpIzJzkcRs4BJX9WyR+qBSQVB
	 hC6LTkz6zyNTccBhKx9BsaXoTNUQoDnzcDNrZpFEP+04Tb9q4Cqkem7NnJ+dk41FEGGWD
	 ztJrJEGg8oM2Z/0wC78CyAQLyqB7pJeHjfoxiQkyvkYOCFS7RCYz4TcYRkTRMeB2OFUWo
	 263Qb+KUEQvlTl7xVKLwxUIkwzEaw9sH9olmrwwVB4cv0EZ+lyr58E9zNG8PsUwCxJe9t
	 SVgdfNRGRwtRKzKNmDJznnHI0rtNYKYvJvpzw66mlmO+yvPTDVQko6OefGS/Llz2XJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s7j5Z1Oa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D414606A683;
	Wed, 16 Dec 2026 18:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s7j5Z1Oa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0EB1F00936;
	Wed, 16 Dec 2026 18:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444009;
	bh=r3OqqbeEOS03H52DnIhCpZmT2Qs74sbuiQaAYyiJSn4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s7j5Z1OagHpzFmh0m0RlK62WwMkWJ5Ic8f+YgYPBVutU3QTSA4c5oZBDb5YhnK7oj
	 bHahHptnKca52uyU71K9K4M3Hrv1/P3ngAw7k7vrSwOYsXtys7jVeyb+XrSTVMBv9l
	 IcMOCE7BRcsB4RJO5S8MpBuxDlNXQX/MOGX8j/Zk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Jiao <zhangjiao2@cmss.chinamobile.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 589/631] parisc: fix incorrect resource flags assignment in eisa_probe()
Date: Wed, 16 Dec 2026 15:52:45 +0100
Message-ID: <20261216145309.890704292@linuxfoundation.org>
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


