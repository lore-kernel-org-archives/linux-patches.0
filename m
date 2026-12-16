Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439165;
	b=Q/EBFt03Z4aP3FUpSmdyEOz+CCHBOG5h5/xR7uzunnOwyXLpDjpwsRcA/gmJP4y3282E
	 XFMB15M4lK6X8W5A2t49HN1Rd3ZegC4FemSPAPQxQBRK2WRUcEQtccYjNzRpuTuU2Bsov
	 UycIBDGq19xN/xdx6xnKRTqA8H1reHBNOOW7KJQ7deqcgisxQifuER2omcl6uajL01iEx
	 9tkiS0oya2BxSe9oUdMp3XOvN5aAjkSLgrwJiVeiqMfsfph6M9zont4N/6wwCeMfLb9Fv
	 6ZAxOMj8MlyLLuL0mw00QUQbyGZeycFHFL2bkn1glpcbvuiFRXRoI5jK06lYlWcHerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aRV8jnyHOBEubdwyUm+tJISvRkip3B5E2ePYSUOnBRo=;
	b=XGgMWbiJ2jbBLrG16rc4Zl7wUL4iTSkvZm//o4+jzWujgJ2b9/EdBSb8d9xTgo/n5cB1
	 bKX+pCoqWq8jiiU8qFNVwQuYtflzhcZGlZMEpC8ZAnvXaevgdllJkNnxRvO/CaXpoW1j3
	 mxbleQl/LKjNGZADxdKhzeWNwy3rokOmPwA8p3Olxwq9wUw1fb57lOQWBlNy7h9PtuocU
	 MDZfs5jR1mkI05i44PKuqiJqBLjxt9uLjJR5Q4UP7H6LoROoXf3YJ60+qQorryc1F5spj
	 310MTjZIN3Ppxi8ttEDNwrSDKrBJIgHeX2eSszfgNg+9sijFi4exr+/aDFuGtJ/q2hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMmBD36O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C57E606A336;
	Wed, 16 Dec 2026 16:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMmBD36O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35891F0156A;
	Wed, 16 Dec 2026 16:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439165;
	bh=aRV8jnyHOBEubdwyUm+tJISvRkip3B5E2ePYSUOnBRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yMmBD36ON4bUx21yZcmeajVolrERq5c3Xgu04yiHok/rcPy/n9J9iFrQC/BCxeHk3
	 jh4rjmo3reEzNLQnKzWDMvR4QAI6Dn5rj4k/Zp+KSIrziW6myaD4fq7yw4pggAEBHY
	 jHAa+FniRobzuoyG9Yj2c9RJbkehH6M5C0FsTviQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Danny Zimmer <dzimmer50@googlemail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.18 593/986] USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad
Date: Wed, 16 Dec 2026 15:47:32 +0100
Message-ID: <20261216145343.120294265@linuxfoundation.org>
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

From: Danny Zimmer <dzimmer50@googlemail.com>

commit 1b37aebf5f22ee350fc9ae94c8e3f0394dc0972f upstream.

The Mobapad C2 Lite gamepad in its "Xbox 360 Controller for Windows" mode
(USB ID 2345:e06e) fails to enumerate on Linux and enters an endless
connect/reset loop. A USB trace shows the device returns its device
descriptor, but then stalls the Device_Qualifier request and stops
answering any further control transfers, so the host resets it and the
cycle repeats indefinitely.

The device works on Windows, which does not issue a Device_Qualifier
request. Setting USB_QUIRK_DEVICE_QUALIFIER so the host skips that request
lets the device enumerate normally; the configuration descriptor is then
read at its usual size without problems and the controller binds as an
xpad gamepad.

Tested on two hosts (x86_64/xhci and Raspberry Pi 3B/dwc_otg).

Signed-off-by: Danny Zimmer <dzimmer50@googlemail.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261022061214.3497578-1-dzimmer50@googlemail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -588,6 +588,9 @@ static const struct usb_device_id usb_qu
 	/* VIA Labs, Inc. USB2.0 Hub */
 	{ USB_DEVICE(0x2109, 0x2817), .driver_info = USB_QUIRK_NO_LPM },
 
+	/* Mobapad C2 Lite gamepad - stalls on Device_Qualifier request */
+	{ USB_DEVICE(0x2345, 0xe06e), .driver_info = USB_QUIRK_DEVICE_QUALIFIER },
+
 	/* Raydium Touchscreen */
 	{ USB_DEVICE(0x2386, 0x3114), .driver_info = USB_QUIRK_NO_LPM },
 


