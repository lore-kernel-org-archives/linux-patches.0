Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910527;
	b=aJ3fwpTl7zaI5Squa6n/qpLrH+eEotzoZbn7jkGeLAeIIBf42E+4JVn7jBHp/a7vBlAb
	 om/mOUS7mPVjakfIGK1gfblbUab10i34MX1ZVtTGeXbltvFW8Ku0VITf3xq2ZVl111Vev
	 1IEdS8inhvyxfZQyiSIGrDIkyHU4kMVLMhZxuzQyGv9IMoQoxVFgPsqVBvawLp9j+7Y2c
	 kKbune+sAg4gt7272NJ28JkMMSumh+H5hEFDwsHvv1mTOxdGSTJ2NLcuhNA+v6+06RkN7
	 ul/m/ZfTk54UtemypPHtEWEiQnf+EXQb3QzPI2onUAqrCihvwifoW/2RzV2Ufa48OiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5dbvr6vROdxjU6g7H/lWKzVX9LGXtL2hTga0x3+4l4Y=;
	b=adHfmkH3DZ39LgjH3O5HFlFRe07Y31LLKiFp7Kh8RQ0Wm8km/Q7xVBtJyICgsTXksxvl
	 bbLz/23yKGb1ymXgOSWTG9Ao+NP/pPoerbn0Lu0hmNbQl5cEBcarE18p47xT8vabK3C75
	 uyFvWwQ4w9cYevg2+Ypa/LSDPDYlat3miWUG7Lig+zT+4M3kbfyYSCJrgbudJ7oV9B92u
	 h93+Gl0QnjjjpvnJVpplntM47ALor86azx3isDFDPixqGg0fzBvnfH6kOhrnW6mndcFYv
	 Se9qZLHBy3ATXKrCJHPRUePjyf/zqlxlJUgaxejrAxhEdOyzWYhknfCzdYoAPUELUog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ql1b3Gcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCB2606A31A;
	Thu, 10 Dec 2026 13:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ql1b3Gcx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE4B81F00936;
	Thu, 10 Dec 2026 13:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910527;
	bh=5dbvr6vROdxjU6g7H/lWKzVX9LGXtL2hTga0x3+4l4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ql1b3GcxjfBt+AzdP7G+Q8zbAtnB/HqBG9Eig+8qsuEBP75urdarx+SUmo3Fg3dGM
	 N7Jg3MYiYjv14gTXnemr6bbKVqpihDW5ezbUDe7IMEd9kO9ImFVgVDW3zVzjbUrW5Q
	 Vym+chDM23BTeZVvtNaKt8EOzajjcHV2a42DBjFs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniele Palmas <dnlplm@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 7.3 117/509] USB: cdc-acm: add control line state quirk for Telit QCX216 modems
Date: Thu, 10 Dec 2026 14:34:24 +0100
Message-ID: <20261210134026.474123508@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


