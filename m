Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914146;
	b=YyMTE05WEL2KKq9ZiACC843hyFVXfGOcUl3947gjvmzaBfFfX16dpEx/+kHycKw0imyE
	 VpUL1sXBJsfsfohBRapikxqsPXcROwKY6AnW/CLEksJsuU12OQGB7s3J4HpLnAGimHXB+
	 c+CLfyVwoSym2Ifn7e8UyRlvJo05n62mH1r2rYqEQUf0q5LUQIavgwkMZHhmzCtPa0VWj
	 EVlmoXZiUxTcZEr2e+ILUMitZzxzq1grT5QAT74o62q8YcVdeotxn5/y7u9k7+RaX/PPU
	 /qvcJyP/XlZR8iy/0KlNQHj09LMXLzCwsZZx8/SXXKiBofFeFEoaOrKpEsAXWB9a8Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vX0yeNJlw2dTkeLokLZW69k+JP87oPEPfoZmuvIRe74=;
	b=qruDBUj4sRyf9iKWxVJvLlGCGuC32ybw1XDGPg5F4KmVrBWx5hI4ykYsVSutTRoaG8Bg
	 ItrPVj1BjEFrhalXmdj7sFCObJtfhiHCgFT0hO3eHX9e0agw5xox23GEu+p9gaxdAwm6f
	 MBD3cd3Ka+tlqSt/v65XYjY0yR16Oax8VtSQFJAGAKHZKgC6wg37m6j8cU+a6zLG4p7Lh
	 16/i/D42NkCE6teWswJv2lsC/HtvfK/lkU73LT1DlvgyNy1u5BTyGMaxWSAVmYowRUOr6
	 Z184gqK8R+dogsB4fI5aMuOYyXoHsUi5oLo9S//9crLGifd2ixfLE4AxHxTWXdb7ezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Rj/1U4c9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8652606A327;
	Thu, 10 Dec 2026 14:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rj/1U4c9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088B41F0092B;
	Thu, 10 Dec 2026 14:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914146;
	bh=vX0yeNJlw2dTkeLokLZW69k+JP87oPEPfoZmuvIRe74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rj/1U4c9+yd1dpVBoYNiHrqSK01M4cXZNgtmHqKDTyFBOo65c0PekMhMrdyKdw74Z
	 txEXwt7RsLrSfHzlHowh30EWGVrycNGdG3lvoWHvOIiBORgybAHRUil8vuy9au9H+6
	 wi0k+D3Bhf6GvQpN4FvhDDv75ElTsRlOd2tSV5BQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniele Palmas <dnlplm@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.12 164/592] USB: cdc-acm: add control line state quirk for Telit QCX216 modems
Date: Thu, 10 Dec 2026 14:33:55 +0100
Message-ID: <20261210134036.638147068@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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


