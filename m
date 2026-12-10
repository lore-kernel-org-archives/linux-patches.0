Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911582;
	b=xX4mRdetCT6lkdSCHwH07G3pkw2aUpDFJMl2ieoAM43ySt7P8T6lw6+m+nMY0S6f10Ma
	 Xwk/hdzlZmkZNpcEkOViinHIyrJLLfSnBS9REl7CxDjOMfGRPHLGdHhXDebWk50GkNfa9
	 YzT73FsAXaFd2gC7nJS8g6O3/EpET2bQDN4TUAzpttdc4YJ4wO33/STdZxvG8zUfSAtHB
	 yarxjUcWqrfr39dfQW2vrU5K0o3Dv+gsuSU9DxqXNPPX7sFrS9O6OMcqbc6i04E+VJak7
	 TAti7jSWgzkpLiVazKtAdEPRNHOH4Oh4ONJtCbIGVTI9LqYDzrrK6O+zxqCBqmd4KVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdD9c60M4njZw1XqpvcPefhyQsEzvwEzQNBaOFxIfiI=;
	b=2XfFQ2sD+3NssVL6/wpCtSW88XANXlcE0T3BbUUw0kplrz3WXEI4WF0aSc9rpm6dDLB0
	 fviQHv5ZFQe2MiDdQhSdFdHG4onivU4mlgDzUklOGl9tQSydj2PrrS0qRmSQY7i/QyZs1
	 45l0UmkBqS+EWfS+DBECCY5kakSE4SDeCKoDBd2Dqyc1Gy5Mwbua0kVK+AV/a1ajxfRrk
	 Y/Wyyhtq4XF1bhBmoi8IAggZyRv8rGbty69m+2qMF8azIhH2dR6FCpl7g6MW51mDcaTo5
	 lHvvaYlH93ecxPuFEX1UKDMEP8iL300Wbu6bkrYhA3z45PlgUAMwcvqkcFiAb9cMJPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L5uIm1ow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB13F606A330;
	Thu, 10 Dec 2026 14:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L5uIm1ow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DAB1F00936;
	Thu, 10 Dec 2026 14:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911582;
	bh=AdD9c60M4njZw1XqpvcPefhyQsEzvwEzQNBaOFxIfiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L5uIm1owIUr2ZADg02KUjFgFiAFU4+EefgJb5MPjnhlu/0S0IC/y7OSEqBdn0npLX
	 /HRFp9v+/MFArrdV1xs9tXr1CDqDqQyK/4Crq8Gzffoozd9CwkTC1Rckk/zr5YUVQw
	 +c7VHmmapm/Iwc8sp9MlW951p1d+O5xw8plyo5tg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 7.3 489/509] usb-storage: onetouch: Fix potential use-after-free on input failure
Date: Thu, 10 Dec 2026 14:40:36 +0100
Message-ID: <20261210134036.326053952@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


