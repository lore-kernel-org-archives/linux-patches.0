Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441718;
	b=k2IdGN2OvVjTJx/nJ0VQoCzGYm996hIzWPCFscm6tpjtR2saWNdIy6ZJkrVYrY2Rpggk
	 vKIuo7Ijzeau4qrQ5Q+2xA+rHM7vMCjoxhnM32o584zOgr6uoEJkHTmQbX2mhDa9uV95F
	 9hIjZYwTtXN6pocpy9ugOon4BO160e1h8StgOZU/nOaTadxnEAzkoivyHtsYJYlNP9CIV
	 2/FPUbtZUMrgl6Na2OrbVKY095jK7eOHTb9SRE22+b2wIHckQMsRLgqOwoMWWbOSkfD/y
	 eZ08BaLvZY1nfUxVp3RLVrHsqDS/qXiDgLEiHzn0MpOGkdx8TKphk0Cz7flPrVPBSYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/0vhQ9MJO1+fNHAjQVlGLadn+smGMQEQ/t1Fjmt7sEk=;
	b=Z2awZ4+2b1TKYICrqkSz7Z8FhAy6vrVLwo9vlMssV005C4wHqqiAzJZSNl3JRRq6NqQY
	 1uDcoTe1C72B9IpMzLdOU4TpAvb1bB3mmA1OsPiqHOrgyjTqXlWt2NRSsfif+CwiB/aL5
	 PGhymbhg0+4xGR5SEJuEj3Z6zFEAVcaLvVYDun9NMUnWGaBJ99HpgOnt7UeSSN0RSp1Re
	 A11vnrP9fQRFV1mUEo/BAf1/4gT4GvnOByu8d0kiw+wkUhWYz+d1cHnYceO9NO9OqQEWp
	 SOqWiEzrm7SlAYFsT1xxaDsqLpOErON2J+pTm+lVi/bMuf+k05sm2oJCVazFx/Zb7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1lwUFjUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581DB606A31D;
	Wed, 16 Dec 2026 17:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1lwUFjUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC2151F00936;
	Wed, 16 Dec 2026 17:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441718;
	bh=/0vhQ9MJO1+fNHAjQVlGLadn+smGMQEQ/t1Fjmt7sEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1lwUFjUQGhkbqsLHqx8JDBlPDAa7Nj3/VVfALqLQyIGdHDJhKOSpnkrdH/elPysT1
	 RTdGI5sGVklMPgvZds06gjM3rEp/jNHuSO1GMJyFmZjlIQ7RXF9kzPhl+RHiJ7qUVP
	 tQWYYzt1dpTxdg4BK6pzw8nN9LoKQZ6c3noozJGg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miao Li <limiao@kylinos.cn>,
	stable <stable@kernel.org>
Subject: [PATCH 6.12 525/747] usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0
Date: Wed, 16 Dec 2026 15:49:55 +0100
Message-ID: <20261216145320.033748397@linuxfoundation.org>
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

From: Miao Li <limiao@kylinos.cn>

commit 5bb5661e5317decdefc728431c2d46d1924a8ef8 upstream.

The Kingston DataTraveler 3.0 flash drive fails to initialize randomly
during reboot stress tests on the Huawei HiSilicon platform.
Adding the USB_QUIRK_DELAY_INIT quirk resolves the initialization failure,
this has been verified to survive over 1000 reboot cycles without error.

Signed-off-by: Miao Li <limiao@kylinos.cn>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20260728020500.94492-1-limiao870622@163.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -424,7 +424,8 @@ static const struct usb_device_id usb_qu
 			USB_QUIRK_CONFIG_INTF_STRINGS },
 
 	/* Kingston DataTraveler 3.0 */
-	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM },
+	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM |
+			USB_QUIRK_DELAY_INIT },
 
 	/* NVIDIA Jetson devices in Force Recovery mode */
 	{ USB_DEVICE(0x0955, 0x7018), .driver_info = USB_QUIRK_RESET_RESUME },


