Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445305;
	b=tlDHXAjx9XlLYeDHIGxBXWkySIAwgBwNzeyeC0LSwpQGi18EbWbIZ/es8BV3UjhoZnrO
	 NoYhSKpwaPqNqnZx7SCn3fTwYe0jMFxyx1POsnEwtLEVnNNw609y0/QndThWqI4niKJ+r
	 SkMAwR/jl4dkMe6ZaPoBfGdhz47KgM0MOisvrV8JvIIXJYGs2qW3lb/USM3bPig+sLMW4
	 Axv4jp49PiFnawDjANISw18ATDctIkMkhrIfDGxt7d9gjms4oBwLWL+Rl3tyJAu3dxBFZ
	 ezm/YkpGHg7qex8QtW7GiNnHzjZXIa4Q1fyghT1e2XbukrZo0VNBsrQCgEtSA+TMj6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=duI17LDC8L39wzEGtb5SsGn10hxcdhDXx+ZB9wxmsFI=;
	b=pBGFYq7LV4eO7C8W9ZmUsh01CD5AoiQBj3sIez216Qgpwl87Gs4eKxedfYoqWPFIOBk3
	 ikCbnqDWvbq1Ur1qFhOl/NAwtOgdh6JQT9D5cPIlA6xkofsjaIztP5T9bkwxIf81wtJ1S
	 7MUuehFiC7mUr1V4VNGPaI5bRwMW3azr2bxh4YncRs0tSjS0wVOw2D7ORBJHP9v8mSEoW
	 dtwYHd5OdEVL1SbM8obm41IBnPIU+DJJ0RlAjYv6imkNMEz2kY5dpGIgHptOH47xNdXn2
	 XJPvVANO82aKXWCUYOqrKEgCt6EpBauGif/WLNaTQ1XR3o7Gu8w+FFm7UxjUrDurT9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ipO70/9r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E4C606A31D;
	Wed, 16 Dec 2026 18:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ipO70/9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3F21F01562;
	Wed, 16 Dec 2026 18:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445305;
	bh=duI17LDC8L39wzEGtb5SsGn10hxcdhDXx+ZB9wxmsFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ipO70/9rL7GCpXw4C11TTuZKPCcVDGSL2upEHKB+MuBBxqujncpFAJTa+TDq+pwzP
	 PQiuhZq+QEHNJnQaXwcrIV4bGmqYaU73FcCwI6Z1nXpuLPQQrV8xt6mTRZzJQMV3Pm
	 M7wqBQI1RbgWCshyjZ7l3/PxJOKa1e15Win74zD0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Weihong Guan <weihong.guan@gmail.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH 6.1 414/540] USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F
Date: Wed, 16 Dec 2026 15:51:11 +0100
Message-ID: <20261216145257.766843934@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2049,6 +2049,9 @@ static const struct usb_device_id acm_id
 
 	/* CH343 supports CAP_BRK, but doesn't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	/* CH347F likewise; not its vendor interface */
+	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
+	  .driver_info = MISSING_CAP_BRK, },
 
 	/*
 	 * Lenovo Yoga Book 9 14IAH10 (83KJ) — INGENIC 17EF:6161 touchscreen


