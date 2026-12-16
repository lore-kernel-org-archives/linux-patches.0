Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439219;
	b=DFu2Q2d6ntgGbc0hieEX8MIq1INhxTGOJCAo7Yg5zJ7wXa7K9Afp4ranI9/MSN4tPz/w
	 jRPV2UzGxeJ2uWUXKxdILuHOXk/6UgO5tATEtbt91fJr5BZEyPpsRuGVEYNPW4r7op1Gu
	 Ihu/ZQRHqNhTYcA1qe32fHZKtkIwOT023TwHnadj+U9brxuVL9jq6rodmSROyw1lSL0G7
	 CjvJbuGFhIkYoCxgSkhxAXI80Zx5xRcMLASh8DPgrGTBwqbbPVMN/a1PC/10tGI0YRgm0
	 LxmAhHmZbABZX4UOElARcBb1R3Q4cQ3sN/kAkWo5k+N5KE12EeZ9f+0DNPr33R/fxUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iNk0JzKEQ6I2mau+y/7dIGj+WqKwWNvxSn/muW1UoA0=;
	b=M23CVRaJWUV3eeR4z77Ux0KXoNl3gVncTojgy5GGaSiVYWHIWdaiaWeurAVkJNP8NIXa
	 yfRDbexRHm58NSC6LEm61whooW2wys3VeDBKYz0JItQebBqlMRpo2V1O7uUjUxL0IiN41
	 +m6SgGwdvjesXtwqKE2BsFcFtW+2eVmbLRitPCFNel27FMOVBmw2x2xN9DQFFS7v7gHyL
	 zQOEHpGxk9XX/3gYyNUDnbxYljeSEf0Mj5vPpvmpRmXUfmah7GQpFWrAXHV7BB+MaKlx5
	 7Sc7agbHeurF5dRJZI8OhReQ1vJyg29r97dNfzy+G7+CbecqhR0ETEtx7Hx32OezApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=POF6xpoB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997C1606A31D;
	Wed, 16 Dec 2026 16:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=POF6xpoB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4B141F00936;
	Wed, 16 Dec 2026 16:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439219;
	bh=iNk0JzKEQ6I2mau+y/7dIGj+WqKwWNvxSn/muW1UoA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=POF6xpoB/1Cw67DJEy+0T/+LT7hE9dIXiFlWY9o0FoaLSYz/orhNJYYaaZ8l4GJBW
	 vHxd2wCnI5Vikht1B7T6x8npv12pOWxVuh+Ojr6W5nP7T8Pq9twYWVkmk/ba2awoFx
	 WycbjRrIWcB43Nzg2bYcl2YojKaxrepfdZM1p2W4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Weihong Guan <weihong.guan@gmail.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH 6.18 619/986] USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F
Date: Wed, 16 Dec 2026 15:47:58 +0100
Message-ID: <20261216145343.741409460@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Weihong Guan <weihong.guan@gmail.com>

commit 5bd1507e726887d82629fb7653c63d61bf7405a6 upstream.

The WCH CH347F (1a86:55de) presents its two UARTs as CDC ACM
interfaces whose descriptors advertise only line coding
(bmCapabilities 0x02), yet it carries out SEND_BREAK: on (0xffff)
then off (0) drives a BREAK on the UART. Since 66aad7d8d3ec ("usb:
cdc-acm: return correct error code on unsupported break"), cdc-acm
refuses TIOCSBRK on such a device with -EOPNOTSUPP, so
tcsendbreak() fails.

The CH343 had the same trouble and got MISSING_CAP_BRK in
14ae24cba291 ("usb: cdc-acm: Restore CAP_BRK functionnality to
CH343"). Give the CH347F the same quirk. Match its control
interfaces by class: its interface 4 is vendor-specific (SPI, I2C,
JTAG), and a plain USB_DEVICE() entry has cdc-acm probe it and fail.

Tested on a CH347F EVT board, each UART wired to a CH583 whose
serial bootloader is entered by a BREAK: without the quirk
tcsendbreak() fails with -EOPNOTSUPP on both ttyACMs; with it the
BREAK reaches the CH583 every time on either UART, and the
bootloader's test suite passes on each, 61 of 61.

Fixes: 66aad7d8d3ec ("usb: cdc-acm: return correct error code on unsupported break")
Cc: stable@kernel.org
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
Acked-by: Oliver Neukum <oneukum@suse.com>
Link: https://patch.msgid.link/20261130044249.178335-1-weihong.guan@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/class/cdc-acm.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2080,6 +2080,9 @@ static const struct usb_device_id acm_id
 
 	/* CH343 supports CAP_BRK, but doesn't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	/* CH347F likewise; not its vendor interface */
+	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
+	  .driver_info = MISSING_CAP_BRK, },
 
 	/*
 	 * Lenovo Yoga Book 9 14IAH10 (83KJ) — INGENIC 17EF:6161 touchscreen


