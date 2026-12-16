Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445414;
	b=Sp2A6DKfjycv82jEKD1l9e4iFz/bUj7dzosVR1fUdeogRKcMaseQ/x3+rTN/FTxrcuCr
	 rlo7vzxzSZW88fB4DczmAmaaO6BTkaOjL7tFrLBIzznmm6DNZNwB3NS7ivdKYi+YP2UGy
	 Pta1Cvun1Fr+9KG2yn9yk2pMHHSBPTy7sNseOh9bd42HyRtJ20MFbVqh9938cpjk70LNX
	 w7W2U4VEREK6hFldTqA6jwTqpb2gIak9zlRGt79gc4d+ap44GcOcwEQA6munaHVLryrij
	 xCGY0bewuIMr9LwcYd2lp7QMi+WWwyRjKiZbw91gtowVIC3xR9WvCfnnUUSc0KCYsuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s/dC2skNLC2z28CrFs2BTNaEmVFhhPNIkCg0oh/RuOY=;
	b=o+NI01xF3MTkUwpb79jZ5+5Un4CIimRvJU52+7a6j/zcTkYCJ7IPyWlnWSru23dXHozj
	 jU+L4aEpjBDj5jG6/1/o5cIdEgKBUVX+HYjE+9PieE57cMhmf/aUtaP8nfhbA7ufw98GK
	 ucMhIYto5Hey0gtZ3hF3heNX8pZtFcpBGba/hE3YZyRj6voqIneIGB+0WzRBuPPgT623f
	 +yx6J3fj5owiSetdojhcoVqoCRcEODSo49GbdNWivtBkhrKv7qFi10bzD6M+iDmGkaWqn
	 kYN6GxZXh20t+Y8pnSLiAPc3Shqv+WidginkJuVP3rNmShFtkciYulAMQjsLzi0gMeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lXundR1I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562BA606A322;
	Wed, 16 Dec 2026 18:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lXundR1I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3C31F00936;
	Wed, 16 Dec 2026 18:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445414;
	bh=s/dC2skNLC2z28CrFs2BTNaEmVFhhPNIkCg0oh/RuOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lXundR1IOcEqHR4h+9LUJeLdVUbx6OL1mZbyhz1LofqowyTGjU5V/vFFz9281aWZ+
	 iIxATECFFhdt/CHZ920NFq6ycRI2Ik5lDJ3BFQ7ZOwYNWRIStdXpALoEY1+rLKLRvO
	 bYl7bbWqISZ5jbPHV4cOuCTtZLFZeBCOlgz7WzRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lyude Paul <lyude@redhat.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.1 410/540] usb: core: Add quirk for Gigabyte Aorus Waterforce X II AIO coolers
Date: Wed, 16 Dec 2026 15:51:07 +0100
Message-ID: <20261216145257.667536979@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
 


