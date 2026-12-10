Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915749;
	b=C93u3T96fA8ovtHd6NLEapI2FnD4N/p0aU/9rUlet9ZGYbEtzhWGAUsRuWAPafsMyvCQ
	 dv3ja1qK7Fiu4cUia6XWJAo/nF0PiKU8Z+FJxPvy24NNLwJw6+hvnv/7A8hUiFlOOCaZQ
	 DDTGGYtfOhxAAC9PpIf0PVVPSmNWHPkJ+2JjeSuE9qS6xlaXJId0K1GtbCZ5BuICjlIYt
	 KNv3aRdf7wcDhHtuUG1yohpQD2Qte9qF4ernPturOsjUdPlH5RbDifNXYLBa481t12hUq
	 R/QuMe+u6Z0fpaK1zKCcyd0hSA9KvfhreiK3Yg0KwZKydLhkBGAKAWYXyZc4+4sw+dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T9I8iCtgkqpyqHb2qE6XYzuwUOtlPfaPdSRgKznnIsk=;
	b=CC0mO6AHfRMgyrClRV0/X6l9H4BKcR0eN9FTv3ZQSDzk7teBfWKJmS31PEsuIJnYaQmd
	 oFQQS1dxQ9y8oKKEze2p7NzIHAxCNL4X0Eq7rltcCf9eF7ziCXjsYPuaqVsycpeEgNN/X
	 eyszrLX4gh4x4SImei/0w2Q+98a/q+E6+EVtR3garMi1yh9KapgAQ7n6OZeESiyIHxqB4
	 vaT4UWTGj+WnlSSvmIWilsHpZJ/P2BshC574EdsUDhpN5EAOMbqQTmDbifwMCeQkxOsjM
	 qdQnbT6NspPYYZMfZ7tw7LGDPas+LCU47d7TehedALjARiXRxZc3KSQed6dqMpp+wFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rVNEX3kr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A21606A31A;
	Thu, 10 Dec 2026 15:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rVNEX3kr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACB781F00936;
	Thu, 10 Dec 2026 15:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915749;
	bh=T9I8iCtgkqpyqHb2qE6XYzuwUOtlPfaPdSRgKznnIsk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rVNEX3krRDl0R3sVWSFfsxSVQzl7JjvodTpXrevZryKziqZCLtfbnPTXW1dsNVTD7
	 9zsj8Ts5omO5mrsZo+OjuLMPIq48g3o185G+AywP4mLRYna12hhjM6fQX47sZSIYZl
	 vffOZijSkkD86xgYvewU1LZe4r5ViNv/Ow1O88Dw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniele Palmas <dnlplm@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.6 139/502] USB: cdc-acm: add control line state quirk for Telit QCX216 modems
Date: Thu, 10 Dec 2026 14:34:47 +0100
Message-ID: <20261210134026.893781313@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -2049,6 +2049,18 @@ static const struct usb_device_id acm_id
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


