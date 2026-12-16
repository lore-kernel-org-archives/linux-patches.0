Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443663;
	b=XumSqZ0RtXe0E3iMV77pLaDmhx2wtkSC8HjIudkktFTM0LZUS7IVDryVozisuh9hwzGj
	 e4Ww3SKYGmFdpYO/zURZtQzVNekCiXr9dbsWj4UjIYaaTbKR5iolNKTL8wUGp25KJ58uo
	 GGTDbviyRfJC9Hu7Rxp+GKrEf02VMRUjDoogwdP4NXnB6IRR3RBRUa03x4BnaMTt57Dxy
	 cYXLP3eyUk/4u5kQ4TcT7IxKYh1L+X0G2n6RLkT6srQfb6L/tdW1psXiGeyhLpaIqBA5B
	 NVudsw2TJC3ml2yve5LzMhLp9n1b785ntHQJKjy7g3yJvzO1kGLPeJljXDCBwBl4yIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=axSxupxIptz487e7NwpwjXy8EccMUQFJpxLabFCbskw=;
	b=duDTRyHhzqK651EdA2aG+2ACEItUHZCGheTYffBrIsD4H2T4EnEGwZzc2ghlWvTK1GBr
	 sWmcnCoIvyFC0+K3Tn+oNd2wIjIGDXiN5k8xwCgRbenJG6fkf9zF2uHVNm3XUazKNlvfo
	 8NYuJdiAzZrOhB4BqFISZTsk3YcMKDRgvGGdWwmXeIhlbknnyhEDLvS04hoATQfqdiGvE
	 yWhK53hi3EMPCc7mNIo+9v5pnjP+3rN4sEomRcvwSVTPM2cuLJIIIHMwrOQ5ty8ZaJv7P
	 doFgDrKENZu+BK2GtQeBJg/YQ2AvxSy5gd41W7uF773x/uf/1xJ76p6UwAlbot9MNpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mcFEXzJS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB85606A320;
	Wed, 16 Dec 2026 17:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mcFEXzJS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C2D81F00936;
	Wed, 16 Dec 2026 17:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443663;
	bh=axSxupxIptz487e7NwpwjXy8EccMUQFJpxLabFCbskw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mcFEXzJSGpCHIod/8oJtKQnE/nT7YY5gX1v5vojGEc70BAwjAI2oTdPSvUAU9V6qK
	 Q/gvs61zrVXGgfpyxGOknt3iVUTtdthphLsCqr0FaVmHTq1k8H45APDCvRTilkPO67
	 Qd8v97bFTT3hkb8no/if8sopYOQ1n9TWKXpUsHsk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Daniel Quolke <daniel.quolke@mailbox.org>
Subject: [PATCH 6.6 466/631] USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver
Date: Wed, 16 Dec 2026 15:50:42 +0100
Message-ID: <20261216145306.441635865@linuxfoundation.org>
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
@@ -638,6 +638,9 @@ static const struct usb_device_id usb_qu
 	/* ezcap401 - BOS descriptor fetch hangs at SuperSpeed Plus */
 	{ USB_DEVICE(0x32ed, 0x0401), .driver_info = USB_QUIRK_NO_BOS },
 
+	/* Keychron Ultra-Link 8K receiver - disconnects after resume */
+	{ USB_DEVICE(0x3434, 0xd028), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 


