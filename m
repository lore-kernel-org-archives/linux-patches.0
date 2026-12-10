Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917198;
	b=HeF1VS77JyXkNkx0SuNHjbG0bajFWb3fm8mBsk7iHr6PhIoyp3Ih5tZshz/t7ofmGkcd
	 Zc8eSIPjfywf1083NCA5+s8ohyAe9leiPhlD+5iC6cigScH8K4RxdS3vi/BZsfFUjzax3
	 7WoqS9+GqHdrNVa4g0FyLi/ZLretzt3dgYjWg7K3S3gxZHUhtkUc4mXK8pk64wRsJSr7g
	 r+/aOWJ5B1r/3q4dYS1T8kbCBy7Qt6b+YYu8MoqnBdPj4BqwdTSsrKtm3Ns57u3LuzPG+
	 ZgeNZ8toKJ3fsaj7yMxRlMB1mLv1gk/rV5AwQ8WEsxI6ygAyVX+dnzjlp/LCls1+X0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wToMgi3lWtOaK9Uf5d1ZxaXvuqHvi6jy627PE7ZusUw=;
	b=410EOqIjp4rnks24mwli0uxgnIFKoAeJmnhKt7qwvgCw3Iwrw0nePls59cxEYPd+JCYK
	 dbJg1LiyXYLUax5A/L0/Pinta3E0ELTe+MkqIZZlbNrAiQdawx07prTsDsFO9jXEEjipN
	 Pj99U9v2csMr/H06oECfs9Kw0AmqVYzZ0/wj5sFkJY7lcN7W2KUFt/YgMDOg2ZOedoTw8
	 9SlrcRe/dMFzzi4ivuH5yTcgl6yG6oH4Azt2hlIQ7PjHBRczZ/sg0o+pnE2fo9iTSjj66
	 uzJb4DVcyXUbGbjLwXgIJK29PC6owO/yNeyHF54OHF+d7h40j6hTQb8L6OMOwQyddEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VQ3QE12C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF60606A329;
	Thu, 10 Dec 2026 15:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VQ3QE12C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018EE1F0092B;
	Thu, 10 Dec 2026 15:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917198;
	bh=wToMgi3lWtOaK9Uf5d1ZxaXvuqHvi6jy627PE7ZusUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VQ3QE12CuXVYGTpPhFyj3napM7GvYyoVjc5qhwsW4x5RfUqmNxrKxzbEHzFfSXrvb
	 8BHc+mPmZkAMI+hp7ZQ2wIB9oCwyM/IFXLon7Bgefbu4rzZDj0pCUv08OHAoTQ+rQ9
	 JAHOwj9dnUbJa5yYjywFSAhhSR7ubBoX0bYs2qKc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniele Palmas <dnlplm@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.1 106/443] USB: cdc-acm: add control line state quirk for Telit QCX216 modems
Date: Thu, 10 Dec 2026 14:35:09 +0100
Message-ID: <20261210134022.845608327@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Daniele Palmas <dnlplm@gmail.com>

commit e0ae3c49e0b3d6b586da5257ffbb94895235dff0 upstream.

Add control line state quirk for the diagnostic port of the compositions
exposed by Telit QCX216-based modems, since the control line state
requests prevent the modem from sending the diagnostic data.

Signed-off-by: Daniele Palmas <dnlplm@gmail.com>
Link: https://patch.msgid.link/20261012092730.332531-1-dnlplm@gmail.com
Cc: stable <stable@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/class/cdc-acm.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2018,6 +2018,18 @@ static const struct usb_device_id acm_id
 	{ USB_DEVICE(0x1bc7, 0x0023), /* Telit 3G ACM + ECM composition */
 	.driver_info = SEND_ZERO_PACKET,
 	},
+	{ USB_DEVICE_INTERFACE_NUMBER(0x1bc7, 0x7020, 4), /* Telit LE910Q1 (RNDIS) diag port */
+	.driver_info = QUIRK_CONTROL_LINE_STATE,
+	},
+	{ USB_DEVICE_INTERFACE_NUMBER(0x1bc7, 0x7021, 4), /* Telit LE910Q1 (ECM) diag port */
+	.driver_info = QUIRK_CONTROL_LINE_STATE,
+	},
+	{ USB_DEVICE_INTERFACE_NUMBER(0x1bc7, 0x7028, 4), /* Telit LE310Q1 (RNDIS) diag port */
+	.driver_info = QUIRK_CONTROL_LINE_STATE,
+	},
+	{ USB_DEVICE_INTERFACE_NUMBER(0x1bc7, 0x7029, 4), /* Telit LE310Q1 (ECM) diag port */
+	.driver_info = QUIRK_CONTROL_LINE_STATE,
+	},
 
 	/* Exclude Goodix Fingerprint Reader */
 	{ USB_DEVICE(0x27c6, 0x5395),


