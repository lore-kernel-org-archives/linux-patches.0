Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439222;
	b=Ngj3QPkEi+Zu381s5FjvHNpuDjrYP6UFEyLQdg52rOePIZk4n5CC7JFzd0NktNmBWGm/
	 rKrJTQSX85TiE5iN39bwB9l+ux9nEjLdZMDBmS9vmxRLR8txTo5YOYqEXs5LVrZUAtzP1
	 GkmKGVpfOo7kHF/35XCXo2L3OCvwCsveKAdAXIGJu3WTn+W2u0PU4sBcRBSGqy5rmb+OI
	 /pyOD8ZRCNNGBOYx5FPdZo0EYNiu4F2xQ6eeXfaTrJbJqJTRJ5epFFgQwwf3zncfqHSf4
	 vA0/qXwFXxiW2QhJeAMB53yjg4tBi3nMuUei/8M8IaYiIlozvh/Zsmz76OOcLSUQw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HS6SpuBdiWsnolfMPA6Mm3E8HWu6f9vYXvwawT1MVn0=;
	b=ALL869EjOP7VFlyahyEo4+p1qnrmCsFZSH4uUlndGI0KKS6WQAqulaWq1U9JvPmCgwif
	 qD3Dxz5nfpGYWDHObjMSkV6IPlfYFTkcterFskMCsPWXCOgAqHpWvDvMZhiPzikn9ojue
	 OsqpoIpTG1hR/JaIW5getVx3u8iIZWrZ/gSPKtQfLANZ+CeN6LDMK6IxjwBcDfhrTO9On
	 mL9l+m34mUrsxWzhTHuA9rDy7prvVc0C7LrLQkE/WxLta6Nj7Wvjk74Xw3QRZVwTs+f91
	 215ssrQpXc9DZo590aDIVMMT9zo/P510NFSAcDiw5VTx91YIuV/t44sHTj6L+0swxwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rce5wm5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0C9606A31D;
	Wed, 16 Dec 2026 16:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rce5wm5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976EB1F00936;
	Wed, 16 Dec 2026 16:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439222;
	bh=HS6SpuBdiWsnolfMPA6Mm3E8HWu6f9vYXvwawT1MVn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rce5wm5nZmg0PhlTezFcirSRHt5cwFW5+iAGXpeorChlKIAOGYw4znan8jzIp2827
	 PlOBxddk/JBIwRp7czN7Dfz+GyPZu1CJ5Rb9ZWB5B7c5XN0KHtQWT8VJGMFwpM4sSn
	 L/p9kXhUQ6doXedie8a6voQIwXfn/KMsTzqxCNBg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	=?UTF-8?q?Petr=20Krac=C3=ADk?= <petrkr@petrkr.net>
Subject: [PATCH 6.18 620/986] usb: cdc-acm: Restore CAP_BRK functionality to CH9102
Date: Wed, 16 Dec 2026 15:47:59 +0100
Message-ID: <20261216145343.764230116@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Petr Kracík <petrkr@petrkr.net>

commit 9479d2eba502d4fe3d895a155bde5cec2ee783fb upstream.

Like the CH343, the CH9102 (1a86:55d4) does not advertise
CAP_BRK. Apply the existing MISSING_CAP_BRK quirk to restore
communication with DS2480B 1-Wire adapters.

Tested successfully with DigiTemp and OWServer on Linux 6.12.117.

Fixes: 66aad7d8d3ec5 ("usb: cdc-acm: return correct error code on unsupported break")
Cc: stable@kernel.org
Signed-off-by: Petr Kracík <petrkr@petrkr.net>
Link: https://patch.msgid.link/20261202-fix-ch9102-break-v1-1-ff254915e57d@petrkr.net
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/class/cdc-acm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2078,8 +2078,9 @@ static const struct usb_device_id acm_id
 	.driver_info = IGNORE_DEVICE,
 	},
 
-	/* CH343 supports CAP_BRK, but doesn't advertise it */
+	/* CH343 and CH9102 support CAP_BRK, but don't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	{ USB_DEVICE(0x1a86, 0x55d4), .driver_info = MISSING_CAP_BRK, },
 	/* CH347F likewise; not its vendor interface */
 	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
 	  .driver_info = MISSING_CAP_BRK, },


