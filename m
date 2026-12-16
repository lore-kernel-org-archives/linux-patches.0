Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435526;
	b=0e1tFLijUQkQAj16YJZ+JmWXMLbtZAqn5Zjx4WaYyy7DEVlmP5kKouyEkyhkt3l0IM+7
	 FUXu1/lyWBJEQEwgFQMSg55soS3v7U0dvarQTrtiYLdNeHPMpsPM2SP8yew3unIZJMwdj
	 pN1f8j3xkE6JDTpnM8jZ2ZdDpWTksNPs/fRsNDHtIZoTuytuBDzb10zfho6ciapL50BjA
	 JWtKuxc9TCxaLJmTLkTLCaMiriXJBw9kIX2mbMaRFE8BCFxEaQ0U9TrLPDI8WoeKLRAk9
	 ppshDKWgxpYstd3YAjZPBceK38OgktP3uzbL1Sr3Ph4wBXIghTYddbrJ9gpLz2LhWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HBtx+8kDiis3jfa7r0g1VT2HinQ/HwBQgC8zRGN4qrc=;
	b=pkF0FJfG+e3rLNx5xNZIExB38A/H5VvALrBm357E08HV9A5WwJfH4NQKZy5py2vfjev+
	 RsQ5vWmRt1Coa7H/RgNxXiuFrY5jTWibb2Ybqjf+Q70+AMS0s9xJAyoN+9eGQDZuX5UwN
	 02UGp0sFw9auL/bT3V1o0EhhszuzIO03vs3MD7Lz6mYVeMPW5Zp2mjymC0LCtWPXEXlb/
	 deIwNI6Mceixrbh1K+LkjQo/tWJzedBZ7zjU5oh1a76pVze+Oha/8BZaj6FHLv/LOOrFS
	 SLYZKA/DaiV2ZoWRyK+bq/jPa5vVhA62JxQRmfDt5UJxmv6kDIO0jxPRgPZSi6nb4YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e2OPUdwJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F057606A31D;
	Wed, 16 Dec 2026 15:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e2OPUdwJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947931F00936;
	Wed, 16 Dec 2026 15:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435526;
	bh=HBtx+8kDiis3jfa7r0g1VT2HinQ/HwBQgC8zRGN4qrc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e2OPUdwJDA5c1fQLyh4dmlX9m+B8Ay9G8mDekuSx7dHNG9Uwk5Iws41v+k7N6DZUY
	 NSC0SifL8WTQoRn0NpkpdBbIWp/agyAJpQpYnoGOCNvaXhUuRTupF/vxZEniZPaB4h
	 bnymX5fHZyBArHYqGydP1vuaBMQr1w0DhNhJqVRI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Daniel Quolke <daniel.quolke@mailbox.org>
Subject: [PATCH 7.3 0730/1124] USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver
Date: Wed, 16 Dec 2026 15:47:51 +0100
Message-ID: <20261216145401.068724525@linuxfoundation.org>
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

From: Daniel Quolke <daniel.quolke@mailbox.org>

commit ef03f7df332f785baa98714b0565688693ca2ab2 upstream.

The Keychron Ultra-Link 8K wireless receiver (3434:d028, firmware 1.06)
disconnects from the bus on its own a few minutes after every system
resume. No error is logged before the disconnect; the mouse freezes
briefly while the receiver re-enumerates.

Resetting the device on resume instead of resuming it normally avoids
this. Booting with usbcore.quirks=3434:d028:b has kept it stable across
suspend/resume cycles.

Cc: stable@kernel.org
Signed-off-by: Daniel Quolke <daniel.quolke@mailbox.org>
Link: https://patch.msgid.link/20261104164020.69235-1-daniel.quolke@mailbox.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -646,6 +646,9 @@ static const struct usb_device_id usb_qu
 	/* ezcap401 - BOS descriptor fetch hangs at SuperSpeed Plus */
 	{ USB_DEVICE(0x32ed, 0x0401), .driver_info = USB_QUIRK_NO_BOS },
 
+	/* Keychron Ultra-Link 8K receiver - disconnects after resume */
+	{ USB_DEVICE(0x3434, 0xd028), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 


