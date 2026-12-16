Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439267;
	b=OG5MR5D4hWuRxgbW6FqArYcx1xKRwFj7/YbaEhRqnzbpsyEKJC4sRCOag15LivrD1/1U
	 tKJ0gw2fQsgeTspoP2cf/ZNniafNhXdXrG7a9WGGvGkwfDPF4zEbdRS87cjyg1/S7vqvY
	 fa5PNK4g1n8DHMi6/r1NAz/NL48TOM3jL/1GVRQVYlcvDTrBYy/HDLtxT9C8dizZFy7Q0
	 G5TcFq3m9BEXTD/fj2/W549n4mZq/fGUSnyTG9qzq7u963p+ptKlLcLSenecPzg6KIGHp
	 I6kB1+W1d5yowFxDMqRAq1r1FxthggD7SdqY95xUVb59AUWIk4hFLlpauxiQEcpgKyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439267;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZaEw0R7E7+DY7FOB5MFWlJ3Qh0mL0Y4RSuahrhpUjvM=;
	b=x0AurqYrRkDvAxMQXblnfFc6PVqOHs4S8QfNtWbrJnCFyaI9C5UB/ATt8/L5LNVv3eKc
	 9+xHkznPeIXV13MCJP56Q7ahzgxOvvC4nnsHr4K3fnNvbAWLn5s04Y+DtqrMYDm88pStx
	 Ak3Kf860pgcNa7HqyICT7df/QNYKJPd0ewgH+lsXxszFdbaIx3JZan7BYrGw6kOqNjdmG
	 bQLTASetZuFnX2BfaQsyuri/ZFYggJZ+PXqMn5BcBjZSorh6BUDjwohI/4zjuyKn7b/H8
	 6K/fygbu5OjcGFLIGoLRBatXjC33j9oz+F0sSQNYrb2GjZTNZp9yB1WhMm3Sho2Gq3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rN8DFa0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F94606A31D;
	Wed, 16 Dec 2026 16:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rN8DFa0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46001F01562;
	Wed, 16 Dec 2026 16:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439267;
	bh=ZaEw0R7E7+DY7FOB5MFWlJ3Qh0mL0Y4RSuahrhpUjvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rN8DFa0fkTVNdJJW3gq54amJfFXMbpYilGC44Vt7VxkcEPfNCBvsFWarsHq9fpgN/
	 MMetO3GPtFayIz9GvOUeeDuMpsosCYNydSqHLPXV/fm9WNsoX+4KN0r8LSpSNvtOwm
	 XxBK69vEM0JtDN53FLuBbuAxoAdSXB5ffr5rL3fQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.18 597/986] usb: misc: onboard-hub: add support for Microchip USB2422
Date: Wed, 16 Dec 2026 15:47:36 +0100
Message-ID: <20261216145343.213862555@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

commit 56e2cfb32881fb63f647420b90d716cb388bcaa1 upstream.

Add support for the Microchip USB2422 USB2.0 Hub. It is similar to
the USB2412. It provides two downstream ports. It is supplied by
a single 3v3 power source, and provides a reset pin. So add the
generic compatible, defined as "usbVID,PID", and reuse existing
usb424_data.
This hub can be found on stm32mp257f-dk board.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20260821-usb-onboard-hub-2422-v1-v1-1-d1cee9685524@foss.st.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/misc/onboard_usb_dev.c |    1 +
 drivers/usb/misc/onboard_usb_dev.h |    1 +
 2 files changed, 2 insertions(+)

--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -662,6 +662,7 @@ static const struct usb_device_id onboar
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0610) }, /* Genesys Logic GL852G USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0620) }, /* Genesys Logic GL3523 USB 3.1 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2412) }, /* USB2412 USB 2.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2422) }, /* USB2422 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2514) }, /* USB2514B USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2517) }, /* USB2517 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2744) }, /* USB5744 USB 2.0 HUB */
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -124,6 +124,7 @@ static const struct onboard_dev_pdata xm
 
 static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb424,2412", .data = &microchip_usb424_data, },
+	{ .compatible = "usb424,2422", .data = &microchip_usb424_data, },
 	{ .compatible = "usb424,2514", .data = &microchip_usb2514_data, },
 	{ .compatible = "usb424,2517", .data = &microchip_usb424_data, },
 	{ .compatible = "usb424,2744", .data = &microchip_usb5744_data, },


