Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441773;
	b=c+DNoO5MUClON610VeLVxF0F782btbFtRwgG0UD+8+LXWfbGfUr2cpTNGfpA4hyyAhG1
	 5zlx0Fsrx9saLzT48k7XaBLGoFmKi4lyVTefMZO5pLGejSkFD04R9eYekfKDRHnn4W/Ru
	 53wfFXnwBv4BTv7fTPRCMXdXR+h43SZL7ISGqD81/I9Unk53l3l/DZkukmZA9t/oQK2/+
	 vZukjlRRXmkFzanjG102cCla5WlF7Z/n8kcmg3meCB6rRMA4AG1QQnRoFQBQeN5AGIy6Z
	 oL9DfDvBhVZ8XbyqAdDgMR3Msd402yAfBM7MIs+PYz8L+9j/DiUcI+ecKUQb8mbn/Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kxz+FDWeCgsMZIO7W/NauKqbA++RaE8uk3iMM8Lonms=;
	b=yl/1WOVYb5atFZ3/yGEtDM2UD2ZUjr332zUsVVAGC5iPjuY6ZmZ/OMIE7+uCAQkZDPJZ
	 DjXoKOHmeFtGfc6AXA8VDebCbeDFkrj4siqWP6xHf4FpalH4KQIkl+LJ94sg4WPx/ur49
	 eNgJb3Q1VwmGtqzeX/yPWxRgWlDvm1k563SqtGbOQASO041UqwUt3gY0KcA9hxYGNYa1d
	 4Bf64AVpmcw5t5qJUZzwBJRqR19QGuR3l4VBtuBhQ/u6hzv949J+RessYqZIp+Qb9qH00
	 EryxvcfUIT0u/sfljjHJEe8X9yXLmLFR9zm18QGg6CY0BxRPj/AVPAzDtBqGRRaaJ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Em6yaDDv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8007606A31D;
	Wed, 16 Dec 2026 17:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Em6yaDDv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030AD1F00936;
	Wed, 16 Dec 2026 17:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441773;
	bh=Kxz+FDWeCgsMZIO7W/NauKqbA++RaE8uk3iMM8Lonms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Em6yaDDveb1rxQRyvRXBB0NPPRxqBO1D1aA2CZiBaAeVZa3qPbrnfhucsfabjB+bH
	 IppdW2hdy3sJzKVsAwf3GYTffJiKqB+skTuNkHsNU3pz2Jc1PX/L9xbphWwBntIBkP
	 b2YALZPmXBGoQHEKU8OpH2Hr2AAEuF0y5q7PaSXg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lyude Paul <lyude@redhat.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.12 543/747] usb: core: Add quirk for Gigabyte Aorus Waterforce X II AIO coolers
Date: Wed, 16 Dec 2026 15:50:13 +0100
Message-ID: <20261216145320.451126563@linuxfoundation.org>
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

From: Lyude Paul <lyude@redhat.com>

commit 5940f76c05c4cef02f4c36f3920d22a6c2114a78 upstream.

The "Aorus Waterforce" is one of those fancy gaming water coolers that
comes with fun LEDs and an entire dedicated LCD screen. A minor issue I've
noticed with this cooler on Linux, is that we fail to actually
reset the device when coming out of standby, ish:

  [  281.652184] usb 7-10.4: reset high-speed USB device number 7 using xhci_hcd
  [  287.179843] usb 7-10.4: PM: dpm_run_callback(): usb_dev_resume returns -5
  [  287.179854] usb 7-10.4: PM: failed to resume async: error -5

Generally this isn't fatal, as even when the water cooler doesn't resume it
will still reconnect itself moments later:

  15:48:12 GoldenWind kernel: usb 7-10.4: USB disconnect, device number 14
  15:48:12 GoldenWind kernel: usb 7-10.4: new high-speed USB device number
     15 using xhci_hcd
  15:48:14 GoldenWind kernel: usb 7-10.4: New USB device found,
     idVendor=0414, idProduct=7a5e, bcdDevice= 2.00
  15:48:14 GoldenWind kernel: usb 7-10.4: New USB device strings: Mfr=1,
     Product=2, SerialNumber=0
  15:48:14 GoldenWind kernel: usb 7-10.4: Product: Castor3
  15:48:14 GoldenWind kernel: usb 7-10.4: Manufacturer: ITE Tech.
  15:48:14 GoldenWind kernel: hid-generic 0003:0414:7A5E.000D:
     hiddev98,hidraw2: USB HID v1.01 Device [ITE Tech. Castor3] on
     usb-0000:74:00.0-10.4/input0

My guess here is that the device simply doesn't support resets properly -
since that seems to be the only quirk I've found that actually works. Note
that the device still ends up disconnecting and reconnecting after resume,
but this seems to be normal behavior.

So, let's fix this by adding the USB_QUIRK_RESET quirk for this USB device.
This seems to work perfectly fine and prevents us from getting the
aforementioned errors on resume.

Signed-off-by: Lyude Paul <lyude@redhat.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20260824195419.234898-1-lyude@redhat.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -218,6 +218,9 @@ static const struct usb_device_id usb_qu
 	{ USB_DEVICE(0x03f0, 0xa31d), .driver_info =
 			USB_QUIRK_DISCONNECT_SUSPEND },
 
+	/* Gigabyte ITE Tech. Castor3 (Aorus Waterforce X II AIO coolers) */
+	{ USB_DEVICE(0x0414, 0x7a5e), .driver_info = USB_QUIRK_RESET },
+
 	/* Creative SB Audigy 2 NX */
 	{ USB_DEVICE(0x041e, 0x3020), .driver_info = USB_QUIRK_RESET_RESUME },
 


