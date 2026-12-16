Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441446;
	b=kXCc5h/SvEx3QFK/Fd2VuTmn3u9dRhLY2A7fYBkQEqI6T2rhF2V3KFTiiolZ7BTJ8JBY
	 pmP3TimIdEtt4FU/3UKSbNj0Sv1Rw4QgaXsxfbdLRGjT5vWSHn1WyNXrrAfV7Wyki+QTg
	 8xJl4MrxXYgbBe7MynA7Toqq1bObzj0AgOgKV2pEHTT59D5yCCp3KrbMgncV32J6b9vZJ
	 kSZJAtYv1I1Xdc5Pb1M6+RKLbIN/gL5E3xHJmwsPfnx7pzf4aHXusHwKReFRQLky0dqJ5
	 urrzUWT08Gh66ojPz6+X2RLpoJYLMjsB/wW2/I+umCJHR8++FGjOLcE3cngNt04UmAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=av7CyF0QTk1Zi4U3/LWX7UpSgAkWNebj4//h3H/dwmo=;
	b=sQMu6EV+tq7abrFbSkT/6Ou06Z/LPsdsrU9xaeEE7gn6WxDLURxR1cfGbF1wWbZd/DcW
	 8bRQJIT6qajg+J48gRJY/38F0yVVVDR9pAEOP6Fo8Wm1/G8W8hU8IZKwsP1Sh88jiGpez
	 COUjwWauK8Rv2rfp11bVM8lToxDhZwjqLdGiabvmXs0Li7glu6U04t+8vUIU2ESTy5NYc
	 n/UYylgk7AjihI9+7U1quyqvtdg70iScoClvo/GgqM3FE28pJyvEYl692uoDCHsVqBEeL
	 UedikdybFTT31HyT9BjZPdrCM8mc7gEj3Ye5NLKvXOduuQ+PltOAK29AdHa0LgmfqCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wl8VnB8v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE034606A32C;
	Wed, 16 Dec 2026 17:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wl8VnB8v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3AC1F01562;
	Wed, 16 Dec 2026 17:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441446;
	bh=av7CyF0QTk1Zi4U3/LWX7UpSgAkWNebj4//h3H/dwmo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wl8VnB8vYOsSPLTuSRNtU7pvWRjRiLM2xxvBvADd4WEFNSpETZhetCtnjDdF9r2HF
	 9e3uT3YMOs3D33tzpU/j3RkeR/eaTul+nOiEMR5MnHE7eVuKegC62E/77x4dbhOgr9
	 34J/XfQNWwZu69DU4N5/c0FjlTyhd4n9TNG40xTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.12 389/747] can: gs_usb: gs_can_start_xmit(): dont leak uninitialized memory over USB
Date: Wed, 16 Dec 2026 15:47:39 +0100
Message-ID: <20261216145316.531644704@linuxfoundation.org>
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

From: Marc Kleine-Budde <mkl@pengutronix.de>

commit 4dfaa1160683505334c7c1ea5959099679d7dc42 upstream.

The driver allocates the transmission buffer using kmalloc(), which means
the memory remains uninitialized. Then various headers are filled and, but
only the actual CAN frame data payload (of length cfd->len or cf->len) is
copied into the buffer, leaving the remaining buffer uninitialized.

Fix this information leak, allocate the buffer with kzalloc().

Closes: https://sashiko.dev/#/bug/linux-0a8c0e8a-c623-426a-8db3-f55111f6cd84
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/can/usb/gs_usb.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -858,7 +858,7 @@ static netdev_tx_t gs_can_start_xmit(str
 	if (!urb)
 		goto nomem_urb;
 
-	hf = kmalloc(dev->hf_size_tx, GFP_ATOMIC);
+	hf = kzalloc(dev->hf_size_tx, GFP_ATOMIC);
 	if (!hf)
 		goto nomem_hf;
 


