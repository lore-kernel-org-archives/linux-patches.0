Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439258;
	b=iifw/G8MCKVj2EaSMP50MJMKHjOE7vYXCpD/Mxdq241knB8PheWIh6/gBK7byhkBkWl/
	 ZePQfHRcFvMo0ya/TrF+91hPVrJYUgkfMIJObezrGVsAI6TxGZAh/KMpB4Sjm69W9suSG
	 4/nKzETEIUo9Y63rs8sDLPAXwVQ8kMoSgAgFwvgax3LC9X8qzEHBuCo2dVTca79tekKk1
	 nMYt666EWbCnxuyJ+zQWKHNxfFv9O4uL3BDrtyjBoBKo22niVszx/x4kVflv9fjLsvzl3
	 qpfLb+Ne3TkhD94nNckWXsz82eVjjB49MebfH0WEtZ/gALKxMWdW8TdHyA8Ocz2iMEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vQW8Ky2JntGtdodopewdjtHZo2goWoXvgxu8t64zoc4=;
	b=Vj3caMlt34Bj+3GzHe1e02CPvCRzk5wx66OcL9vWvHbZclbRtDoX1LsXONUjjQO4Vucr
	 twVfOdx1lmUBBUK0qbSClNhySSw3QN4OxSvcRlRtnPuUfgH8PsQbM2509YQctaMr3xrfZ
	 btfqKK6qVM0qBAXARtohGgldiKpb5t72vmhupF+5nGEVOHHIJPBKZcGHY0mq0ul8o8cEh
	 iY9Kus2zJLRmVLgZ1Ep09/eQmR84u7I2iLfzE16cYjFAiZJIWh9gqoIYrnp4R/KANUc9W
	 3MRolyxSBzxP6jQ/G5LhwXkk9atJZz3PyoFBKU/nWk3G6f/2mvShAErT0BV65hmceDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZCJ5IJdu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ECF606A320;
	Wed, 16 Dec 2026 16:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZCJ5IJdu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B651F00936;
	Wed, 16 Dec 2026 16:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439258;
	bh=vQW8Ky2JntGtdodopewdjtHZo2goWoXvgxu8t64zoc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZCJ5IJdupnA1drhFvQY35r3/bpBDyhPX60lhls7ybLiZBePKTkVUd6e7WOaTXv178
	 A6Z6yY01lvc7wTuamKRDf+2oT8T3g194BtQtISJ73YJ0nY79fN7RpqpKs4gujIpjVX
	 CiOl9sTLK8Qee4U9bXlzelSzgTMKwtpP2kJ2c0MQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.18 596/986] usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3
Date: Wed, 16 Dec 2026 15:47:35 +0100
Message-ID: <20261216145343.191236164@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -509,6 +509,11 @@ static const struct usb_device_id usb_qu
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
 


