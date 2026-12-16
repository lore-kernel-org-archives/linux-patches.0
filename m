Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441729;
	b=IsSj+ss/XDkyO86DCrNCjBe3Ae8quG99Kw48R6xCpYoxqGkR27I9RXJ3zsXQbWvCKI+t
	 FH2FXCZ1A10l/xuXijmHB67rRQfuAyRbY+e940tjBmaihPXZ61hkMDQrCb7ih4766hR8p
	 G22+HWNmUvVTXqhSFMcL01Z74Lw0g8xWZIVC+g6g5D3Q+9JhjkkomiEBSoN3+HztgysMg
	 PLbfyEs7Bf19s+O2z5M6kVgbW3QDY6M/A2OuAckfWM1Nrnos8n+MPAVsCe7hwzjmwJ14u
	 sVpCfD2NedXdKCYRtxwCognD349+z/Hf1ZCbbaBM9NCAtJxbQubmtRk7eBBhTim04ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zkyCs/JwnGAJrDn6AvwEqEJY9NQdNyvt3T6l51MSLrc=;
	b=VpFPbjwhM4g+XTVgkVVWf+Clo+CQ4zA+Bm8oxAWbJthddPv40sPPLOtpnM9qD/k0ChlT
	 t8m4pMebwhbthicvbkRloApkMsb9XTAzSUgkS4XACmsfO1zPZePE29t0taH9d8iiB97Gx
	 NQMwONrd1sMakcO3y2jYPwXTMyCArDPnLJnuZy/4428tlAqCAH7JtSjgkJ5U2MQEif2Ib
	 cnEslO6LrxZ9WkISSn8NciGSGQlt7QpexbRPQdL1rb16d412hvDIJg8MFrrpn24EIUfrx
	 c3us+zfBQwpWkjvB8XSeP8zcTnRsiyNqR6EyxKQvUBixYnwALErdSeWpGxa/kGBrKVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WHNqqTSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575B8606A31D;
	Wed, 16 Dec 2026 17:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WHNqqTSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4A21F00936;
	Wed, 16 Dec 2026 17:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441729;
	bh=zkyCs/JwnGAJrDn6AvwEqEJY9NQdNyvt3T6l51MSLrc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WHNqqTSxNU1GAy/1PR1t0C3ZVcOWYgq8ErIcxmmbdT/0elLuyv+J5Sb+9Q7PGYY7x
	 UuDQT98Um9IbBuJf2gUUFgBYSM5alHwvC76uf0gvkMviquHR0xzyFGuDXQCkO8pW43
	 Dt8HcGU1gY+VpxrA4fE0B7L3Cs7N65oT9i4XgbPA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.12 528/747] usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3
Date: Wed, 16 Dec 2026 15:49:58 +0100
Message-ID: <20261216145320.102570172@linuxfoundation.org>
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

From: Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>

commit 37e473bce2c908ad276cd1d3ce0e2aba42db2f3a upstream.

The Razer BlackShark V3 and V3 Pro wireless dongles fingerprint the
USB host by its configuration-descriptor read pattern during
enumeration. Unless they see a single full-length (wLength=255)
request like Windows sends, they refuse to bring up the wireless
telemetry relay and battery, charging and EQ state all read back as
zero.

USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE already implements exactly this
behaviour, so just register it for the four BlackShark V3 PIDs:

  0x0576  V3 Pro (wired USB-C)
  0x0577  V3 Pro (2.4GHz dongle)
  0x0579  V3     (wired USB-C)
  0x057a  V3     (2.4GHz dongle)

Both the dongle and the wired transport enumerate the same firmware
and need the quirk. Verified on 0x057a and 0x0577: with the quirk the
vendor channel answers and battery/charging/EQ read correctly;
without it every vendor GET returns zero.

Tested-by: Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>
Signed-off-by: Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261128061910.742824-1-memobayoglu2007@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -503,6 +503,11 @@ static const struct usb_device_id usb_qu
 	/* Razer - Razer Blade Keyboard */
 	{ USB_DEVICE(0x1532, 0x0116), .driver_info =
 			USB_QUIRK_LINEAR_UFRAME_INTR_BINTERVAL },
+	/* Razer - Razer BlackShark V3 / V3 Pro (wired and dongle) */
+	{ USB_DEVICE(0x1532, 0x0576), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x1532, 0x0577), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x1532, 0x0579), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x1532, 0x057a), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 	/* Razer - Razer Kiyo Pro Webcam */
 	{ USB_DEVICE(0x1532, 0x0e05), .driver_info = USB_QUIRK_NO_LPM },
 


