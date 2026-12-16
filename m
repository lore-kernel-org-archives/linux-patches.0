Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443649;
	b=hr1JCP0usrbv/M2IRkc5QtCJ+JBMKSX3+b7gWQu7XeWA0uFkRazSLkuaLp+BpyA1+hyF
	 w9GsLMgiB6EM78fD29i1Ztn/mdPcyErH4E8Oc476h2tBiEGjJEp51EgxUpc/F7aWQpijM
	 M26KuYyJaO5epvoWBl68Kv4trd/kKHG1ntMmVWCdknwjmsgKUP47gl44fkyi2VI8TRxOl
	 09Ex797KSSXxSKCq/VQXn8g7ojxMPiunmeJOeSXMms8V1k2LWhPU8byuNFiiSmzttvQrb
	 I9vp2puHxFLum+USV6vMPjDsB/ZRCtg4HxKyiqXufGrE7hU9mHoFuTNB8dYwiUj4wsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZNCJgWZdUX7693uexBwn0+zJBUg9xD7EkhcSLmr+NKU=;
	b=sH5GreOiL5uAcLnje5INjWaHn0q9JAdE8/j1jVZiA/StOtF7LfwA0fL5xNDj2fVUZ5tZ
	 xpL4vArvLo0uP/YSOtc17OsnDbL3qWGYwCjgb6Fmq8E4kwsSbAVwY+18Y7iFYet+KYw/Q
	 9OulUGQMzsrAmAeQnjWHgQ9UmdJ2bb0HSu6Z5rLQoaC6qX8ShrJgWebjt/V5I8YnjWNrK
	 Q1RGGcjywWOaW2c4fzSjDfniomga+aE7w/ACy4S8XwwN0t+AO1AYVJMjDyhYDQ8i0dpzy
	 P+F2RKZcxQk5ERx4br4B2IsTKDY5ElaRaLGJ49B6Y9S/gEdEJNpMAxRbZqsAhrN8HOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gFT5Nn0U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B821606A320;
	Wed, 16 Dec 2026 17:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gFT5Nn0U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EE8B1F01565;
	Wed, 16 Dec 2026 17:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443649;
	bh=ZNCJgWZdUX7693uexBwn0+zJBUg9xD7EkhcSLmr+NKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gFT5Nn0UvcWNjL/O6H1wsvfAk+0fy9fVRamk8tO3noQ6Sm8sfm7vfcUBTopaXnhNr
	 MGwqbo3Vf3WxPnXUehjDtcqqsmW1GiWTeVrg7QJXSJz/9TqRQkgiZsUX1KRMBAvDgg
	 WrInIfolx31dh6Tv/hqJx8BTO8wKvNyArfz4O+3w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>,
	stable <stable@kernel.org>
Subject: [PATCH 6.6 462/631] usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub
Date: Wed, 16 Dec 2026 15:50:38 +0100
Message-ID: <20261216145306.336873949@linuxfoundation.org>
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

From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

commit 07d35b715db577f9e75cfef337686f2757b7d185 upstream.

The Kinesis Advantage keyboard (05f3:0007) and its integrated USB hub
(05f3:0081) fail to re-enumerate after suspend/resume or warm reboot
when VBUS remains supplied, reporting "hub_ext_port_status failed
(err = 0)" until physically replugged.

Add USB_QUIRK_DISCONNECT_SUSPEND so the devices disconnect on suspend
and re-enumerate cleanly on resume, along with USB_QUIRK_DELAY_CTRL_MSG
to avoid control transfer failures during re-initialization.

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261123102950.934878-1-shivakumarmar@chromium.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -355,6 +355,15 @@ static const struct usb_device_id usb_qu
 	/* Genesys Logic hub, internally used by Moshi USB to Ethernet Adapter */
 	{ USB_DEVICE(0x05e3, 0x0616), .driver_info = USB_QUIRK_NO_LPM },
 
+	/* Kinesis Advantage keyboard */
+	{ USB_DEVICE(0x05f3, 0x0007), .driver_info =
+			USB_QUIRK_DISCONNECT_SUSPEND |
+			USB_QUIRK_DELAY_CTRL_MSG },
+	/* Kinesis Advantage keyboard integrated hub */
+	{ USB_DEVICE(0x05f3, 0x0081), .driver_info =
+			USB_QUIRK_DISCONNECT_SUSPEND |
+			USB_QUIRK_DELAY_CTRL_MSG },
+
 	/* Avision AV600U */
 	{ USB_DEVICE(0x0638, 0x0a13), .driver_info =
 	  USB_QUIRK_STRING_FETCH_255 },


