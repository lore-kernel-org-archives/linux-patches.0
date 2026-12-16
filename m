Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435463;
	b=bPyv44HgmDaD1DMTtKb7VXJX6DdigMcn8L3/wrXbho4rIPzgWmR8XwJk/NIH1cxlmYmk
	 wTrDqJTT45pA+qH9jA57asu3YxSXcHMbDXXvLvNrEXpFj1ByW7cnB0ed/90s5juNMNsGM
	 3hq9e8zR0Hw+775L2MMqwrS7fikfXxXzniGHyijVhYT/WVGgf1fc+/wrbiSQ98qankPCl
	 dmLVSZ9wj2yZvstCVdRCGP1Sh8VzGr/vZU4nXfDKKbiYqxS2W4Lji9H+4IOS63TNuGBPq
	 dIM1wrGKJH8C+71PhMwl4omF2skSUFK3kPalhiu0r4CnmRvnkTFQa9OF3yyQG5naYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wTdNvlZOO6io2tmQXj5Yh5yfv8gGqhLGGppQAbGVv/E=;
	b=BiIcHezHgqCRCLSR/89HIC0yqiR7qeFFoK0Y1Ps2OD9dVadJxPFO2IAgFOGI2VeJvsGx
	 rUp6ZV3HtKRceHrthB+xl4BwmaSSmajRNSKOWDrsHZqkU9UoL96Zv+/QVmPYZHWk/NxNO
	 9fbRGI0nix+/KbiqsT5guabOZfzA4EtS1IZakGjb9PnsgezJ9tLndDuH4TjA76d4+xsrv
	 j5ULkDqE8QfUEneUD6LnuG2vuw4b/9VZyzLRLMgqPiYJKiLO2EzXz2B2eqP9GshURln5L
	 pBkK/hfUoFyqswYYBHlIGGVZUIqxKkm4HZ7pzh+XF5VUh5CpzQocD3JjiVKhb6rVj8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bJP/5l/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E92606A31D;
	Wed, 16 Dec 2026 15:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bJP/5l/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F6A1F00936;
	Wed, 16 Dec 2026 15:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435462;
	bh=wTdNvlZOO6io2tmQXj5Yh5yfv8gGqhLGGppQAbGVv/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bJP/5l/EOor6QQBQkplSbwQTMn8/E7WMXO1D903Wlz1z0S4C6LxDUWTtIV77levOU
	 KSPSBMdjNxOCT4PEPsWOmKBAnLqmu/DIT7Cbphb5sFQpFX8a2hJ3fycmt7yObhbtph
	 4gf9K3uaJwkbI5/9URzr94IZ/6I9+oYEauRCEP+k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	stable <stable@kernel.org>
Subject: [PATCH 7.3 0710/1124] usb: misc: onboard-hub: add support for Microchip USB2422
Date: Wed, 16 Dec 2026 15:47:31 +0100
Message-ID: <20261216145400.551343252@linuxfoundation.org>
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
@@ -667,6 +667,7 @@ static const struct usb_device_id onboar
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0620) }, /* Genesys Logic GL3523 USB 3.1 HUB */
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0625) }, /* Genesys Logic GL3590 USB 3.2 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2412) }, /* USB2412 USB 2.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2422) }, /* USB2422 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2514) }, /* USB2514B USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2517) }, /* USB2517 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2744) }, /* USB5744 USB 2.0 HUB */
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -137,6 +137,7 @@ static const struct onboard_dev_pdata xm
 static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb-a-connector", .data = &usb_a_conn_data, },
 	{ .compatible = "usb424,2412", .data = &microchip_usb424_data, },
+	{ .compatible = "usb424,2422", .data = &microchip_usb424_data, },
 	{ .compatible = "usb424,2514", .data = &microchip_usb2514_data, },
 	{ .compatible = "usb424,2517", .data = &microchip_usb424_data, },
 	{ .compatible = "usb424,2744", .data = &microchip_usb5744_data, },


