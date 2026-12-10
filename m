Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916765;
	b=X4ZdNfMi0l8ZEbp8GvlVljEvjIzv1TcZmuRCjZNKvxJRlyGOtOMjsW5eE8Ejf0kLowfC
	 7788XI3wl2r5WHwA73jVt+fQeLAyIZ65DIv03yLJSidtfAmnt9CU2hfIcoVQBVLwwYXL0
	 LroWCUdLwhO5V0o2swRBMQW2rkPfmS9vHBk55svkSiiuteAILA1+jkrIYClNSYyr8Rzi+
	 VQ1aucg2rsNtOUW1yforKwRBYhByw+0H4sYJ6VIbzcVoeogZ6zkLalksxpQpvGGgUnNhT
	 Eip/rUQYJyJKK1BuaNn+9rX5iFd5mzF8/U3RxKyiLUfcd4da7vPRe/XLoqegHeJ15Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SjW2d1dinfmbCn9528XmO8MIW8rFZ2cycubXC1PiXso=;
	b=UmT09CzIqYDm0oh6HK6ED2O7qRu6P9qdOleIIjCZyvzj5wcdPTbDMo8kCt0JgDaRyfY/
	 f46O6oLoMzTD4GdhV6znbEvZ3hEk/XKUh/R3+WULvuHdU85qc7Dmhddci7n52iXvXeBQ/
	 p72n2wNmABbwUQ2aWlVngr2L1l5+XoE3LigyHp3TCa3/3nr+BhHO238fuBRJ4mwif2fzI
	 sTv0ltcAMbiP/9Vs465LNELP89yvkmgFsI24gUtMb8ekjoVpGFMoFAH692OCtAQVkdplm
	 1uEr0x2SKs3qarOGSoCYsVhnYbCCX4qlVnj8SM3mxZc9pvzEOYLYlyfXl9gd3UXh+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HetGFmhk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCCC606A31D;
	Thu, 10 Dec 2026 15:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HetGFmhk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932EC1F00936;
	Thu, 10 Dec 2026 15:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916765;
	bh=SjW2d1dinfmbCn9528XmO8MIW8rFZ2cycubXC1PiXso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HetGFmhkIJ/L/FIcg2uohg/Goq9rlqtgcj7KL8iB+J1VsGZ8ZOsbekiE8YDmtKD4I
	 tozEgCYswP2uuboylySfzclW3aa3+AqQPBajBuV7lfMDiu0qx9t+Az6MrRE8xI/sBY
	 ZhPwzpns1F6C0ySYq+QJWtCVbRrUUq0GIid28POI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.6 492/502] usb-storage: onetouch: Fix potential use-after-free on input failure
Date: Thu, 10 Dec 2026 14:40:40 +0100
Message-ID: <20261210134036.160567331@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

commit d3edf3c408198df8c8acd8dd3fe6a7a85881ec4e upstream.

If input_register_device() fails, onetouch_connect_input() frees the
onetouch state but leaves it installed in ss->extra. USB-storage cleanup
then calls onetouch_release_input() on the freed state.

Install the extra state and callbacks only after input registration
succeeds.

This issue was found by our static analysis tool under development.

Fixes: 17efe155253e ("USB: onetouch - handle errors from input_register_device()")
Cc: stable <stable@kernel.org>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261111-e5624093d6-usb-storage@mail.sdu.edu.cn
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/storage/onetouch.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/usb/storage/onetouch.c
+++ b/drivers/usb/storage/onetouch.c
@@ -237,16 +237,16 @@ static int onetouch_connect_input(struct
 	onetouch->irq->transfer_dma = onetouch->data_dma;
 	onetouch->irq->transfer_flags |= URB_NO_TRANSFER_DMA_MAP;
 
+	error = input_register_device(onetouch->dev);
+	if (error)
+		goto fail3;
+
 	ss->extra_destructor = onetouch_release_input;
 	ss->extra = onetouch;
 #ifdef CONFIG_PM
 	ss->suspend_resume_hook = usb_onetouch_pm_hook;
 #endif
 
-	error = input_register_device(onetouch->dev);
-	if (error)
-		goto fail3;
-
 	return 0;
 
  fail3:	usb_free_urb(onetouch->irq);


