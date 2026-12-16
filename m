Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441779;
	b=QisH5Eh2GZr40DR9Gi3B3nXDf0wmY9sMPIsNcB5HKkgRmWvrg4AlbBmEEqBf3K1goMZS
	 pjuWJ8ObdrR33o7P5XQM6oiNBhki+42Mt6imliXjZteOVdH5KNul5KXhG6YHLvnRmHG5R
	 HY4asyb1SLl0O7HBgU8kTkrd8/tn6Mo9eLZt+pT/78WsrVSNnIXYhIyhluO8sBM7maG60
	 4vVy7O0P1topjVRc+lAb1RBb7dp2O6H7bT7OoNx+Zow6gBg3dDiZOiGuvIevV27irpp4x
	 ugYhzTvVJxTRLz0dQY/aiK3vfUpMBAcz85aqoP7q4gwvyabOU3N0hpfamwFw+CYJrRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sDZM6hwo+dsv6CnqGAaz+5JBHMxGSR3C1u7ZU9kGJd4=;
	b=SLGb+8GoXCfgPXlR+sU08GkA3wUrFkjqMAGb9XQWxa6a/7RogbnGxbFlyRKpash1Lh23
	 kaoSjodnAt8h+yg19l9G8DPuFDt06PC9Ekg92oA0J1g0Ea0tawoHbaedQrQ3DEJapbBzL
	 +rFhm2wT99IY2zTBzYcY3tbM6sNNtY+RPQSyRLBhyVxuybUyhH/P5Yw3x+3x1MKV/aCOB
	 FY7xQpSPJaBnd19HsJ8KSlSBfuO/T6SqrEb2TpLKIK6K2WhdjtWhvJ1qSeRHXBY+zeBx/
	 WmWWrz4iiMnQmWJmIY/JqHDrcVysNlxgduwt4xPDRXmRFqOMQGfSirC6pKLmHbVI48Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yj5FoJw8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B48A606A31D;
	Wed, 16 Dec 2026 17:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yj5FoJw8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A078D1F00936;
	Wed, 16 Dec 2026 17:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441779;
	bh=sDZM6hwo+dsv6CnqGAaz+5JBHMxGSR3C1u7ZU9kGJd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yj5FoJw8FGlaAYEmTM8+eCOQge0IEqDXZmPU6mv8lyKEVfwVW7wtoz4l9eCKNxgu0
	 i7jzKXpV4Xj7C1FBQWLKYR00Knb4tmMpXJJwq2Hp5HanZ6anU2NKsLiieB6ayRu0AB
	 ieCGGwDbCh/l2qUcCYT5yyP42iq7UoeQL5fSq8/g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Daniel Quolke <daniel.quolke@mailbox.org>
Subject: [PATCH 6.12 545/747] USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver
Date: Wed, 16 Dec 2026 15:50:15 +0100
Message-ID: <20261216145320.499318858@linuxfoundation.org>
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
 


