Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911872;
	b=NryDkGgSaVKbzBh7G6tbhqA1BGP4a3mTQHvFV6vh7FSU9SSO3cHBWqEf0Q5h2Ne0sG+N
	 V9sOh9XBJ/xcBlW5+R/wGSQ8U1rwbLAD22ZboYbIXHzkGjzraUTH/fILh3g80NOsO1CUr
	 PTHo2dG6Z8tjfW6J8ADjDrN5vW4DafM9OsUCL2OyG0bHpL/ypcZfjomEMT+pjc1VjO5LW
	 EjA/T7SPYE2BaEtaMHdbmd04qZgh+hu7z8rkvv1+f6Ag+Et8tX35JnNwlDIw7TRD4tWgX
	 8KGSe9fLDxG1lDBMFpc/pRC5fuhWWZFqoePTQOHZmmrIBc28seMl0OULHDBPk2L1Y7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g6atDe1rHMBuTGrVp9jWtxuTEmjiF7h/JqSbGKUg7eU=;
	b=v7B6N3ggC0SYUAGq45p8PMgAqCHlhetcveV/KhSM5SRX2QhCsx0G15vGuO++S2TsfM8M
	 c4I2tyVao/57+ZHxEFFFdc0a0dUkQ5ZdRrw0FYPtkfK4VQqYDvV2q97xyI+2TAPP7CvTC
	 i300c8btF+moIvEQMhVccTEMVIDasg6RAIk3JbPImQYIJLN0a/TRMaaQZTyDeklWYLRl1
	 ZB7WUnz0VXZLSX9zFBNBq7arsxf0IQU6pv9sOPvb8wrqtv++lAovQbMRrbfKhPePIfBlo
	 9BcJOKnevfvW8+nw9ukjmaVhK/W+qSrQd31A/RZso90CV4VozD1GdIXZHnmiFNOeGfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z7cckhSb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288DE606A31A;
	Thu, 10 Dec 2026 14:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z7cckhSb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CBCF1F0092B;
	Thu, 10 Dec 2026 14:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911872;
	bh=g6atDe1rHMBuTGrVp9jWtxuTEmjiF7h/JqSbGKUg7eU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z7cckhSbuakkv9m9f7EkboI1+qEhqXi4r8lQnYedJq4FXOospFsyHbWXVansEuM4a
	 MB/3U8z+o/AEE0SDQ5OW/ab2pqmtjLGTzd0E/tEbN4zSQJxZfg9JGeOWnZIhXPM9XB
	 o0BSZmNxh2EwIfHQrdPEul6PP/t8pTqAMu3IlC3s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniele Palmas <dnlplm@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.18 114/588] USB: cdc-acm: add control line state quirk for Telit QCX216 modems
Date: Thu, 10 Dec 2026 14:33:06 +0100
Message-ID: <20261210134034.992664982@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


