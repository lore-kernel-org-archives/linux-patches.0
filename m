Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918014;
	b=R873OMToWb21sAFtwvjd9X9TSE9P58Y0Fwd2RKbR7mxJvGkBweUqPysY5eC9o5eTKuyx
	 8D/I2Wpqp/7RGhbXeMLlGgyrslf0XbHw7HDv5GV3mj6jpgVkKs9gjZGZaIU84+hT27SdL
	 ISbvpeWK7Uz0zEkHm1kVasYQGjSNQ+Enh9JUrFQsgER/ixcxf2DAwpERxbXGYOY5ukouR
	 AMqJFdYo4i4M1MagxKhyu5Kju+yfVCQs+z7K01okkCt5boGd8TSIe1w8Vaeo12lXxp2d6
	 wJYhYPcqezwHH3Mazsin0JEQw3YqS36VRci4zcugvhMIqP1wTWWbWs1wOvlSVJq4lRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u/SSDuERFhmhju6hiPDKRdTh58QSdXGt9Oe9EffIMXA=;
	b=VWbuVAfzP81Rdxjuma0s5Gb+ER5bK1gU/0sIJ3qF2s4/pKEhpEQsbZ/u1XsdzvggO4jl
	 rH9AEQpIgePQsRU1hvLhfvQIjNBKxucgBrLu5jtEcux3TcnqCPWpWtJ+Xz0/1+EWIp2sp
	 6wFlYjQNGPlcho8qPZkMapu2VfsVFa2wsaLMHuYza2jh1yvvQOWrZ/23ig4letAO0jrb0
	 PkEmCQL9xg7Kz7aHT7gUZdffgMi1c9H8IBi1xpx4R00ILfczWIeYFtqOvZX2Y6x+dEYlC
	 gKBV0pF1tNb9XZutFTvDgnNpkXu7c9LRoMRqhvIIc1Hadwz+WSMqZw0spXRAc8+EMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SEYnA+qe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484C4606A31D;
	Thu, 10 Dec 2026 15:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SEYnA+qe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971D41F0092B;
	Thu, 10 Dec 2026 15:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918014;
	bh=u/SSDuERFhmhju6hiPDKRdTh58QSdXGt9Oe9EffIMXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SEYnA+qeK8A9kqs2rBEHkQhHpOF6X/x+m8to+AHdIQHCDEXlih54+oeKOz2nlfIhm
	 M1wZ2ieQRMGmJxZHxBqPfFgslGuLPTanPQACQDFuSgv1htWEqsD3rIFWUz420qUw/z
	 zH7JBOB9x3pfEh9LwfOzUdyrf54eywNNoO5J2RXI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.1 433/443] usb-storage: onetouch: Fix potential use-after-free on input failure
Date: Thu, 10 Dec 2026 14:40:36 +0100
Message-ID: <20261210134031.582590001@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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


