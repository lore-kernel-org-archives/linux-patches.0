Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435451;
	b=SFQcaaUJRyikudq3OnWBvvi2ZZSz2qmSShYTzjzFvVeFf3WaukFmXW3a4OXwlHTuFmK4
	 UUJQZDLKJfUs+tGz0FOC7bt953ZvQvZXf7iSa/Sj7aTGa7FutgYtFMkKFomipBqAYv65T
	 zrSq0ESuX0VtTGWqYBfqu6LUVOJyFFBnorv49AtrJWhuHWTFchWSeJIy8jccu0M7JmA/c
	 oSYTwS3KDjO9jO9QUhwMoW+IyaqMwLdVu/zV31JQBI5+ihcVBJhplJzJE/OS+7z4sHtXZ
	 QvDCxb3nFE1M9QgzKJkW+xSK/DvzZWJ99rorK6qoD0m4Rq9CmISXyIl7UZXoXeDLW2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9G9ekx/pNZ321Bjr30AT/mUmgPt0I7XhkGds6x0eQrE=;
	b=UECI57v1h0Fg4BvkQNPmz01ONz/av0ifOrKBAjkX4uQMZhfBGDSAQxcZvyvYaLlGaI6w
	 /NwGo1ZoXkZvrXAmZ1qvKKNS+nV+c9gnz7pGv/YyQjUs6yyXrgtBaLombN+m9o4tKz6dq
	 opdQexbdG7/4/IcfB+oSgVORmsTZf2oVJzX3Kadsuz565JGC7KY2xcM0v412sDxLKxVyL
	 mye5XCHQcJVkuAEimtea1nv6U7tlFg5PI+kUfI2fXlp7UwMehPJFi8UzzXEJTEAAfog4o
	 n/2WFbyVUgMw1XUsdGqEsSIvrIzj3IYzRrlpgweprqrxlV2stu7p4FPUkkaWpOVAmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A+nAa1FA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41FD606A320;
	Wed, 16 Dec 2026 15:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A+nAa1FA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227CE1F00936;
	Wed, 16 Dec 2026 15:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435451;
	bh=9G9ekx/pNZ321Bjr30AT/mUmgPt0I7XhkGds6x0eQrE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A+nAa1FAU8Iqh94hFvc2eDTk8NHSN7M+1rJxI450K0diw4A3cUMmoM82c9Mtbi583
	 EZuIQYp7O70xhjLlkp5E1G7FsxjoB38PT/F5keKKCqqpRE3/B1SBnBWOAKEHgXgaQr
	 4v5sLigo2BN8dHW5RTW2AyuubbpgtCtReSa14hd8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Danny Zimmer <dzimmer50@googlemail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 7.3 0706/1124] USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad
Date: Wed, 16 Dec 2026 15:47:27 +0100
Message-ID: <20261216145400.449686611@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -587,6 +587,9 @@ static const struct usb_device_id usb_qu
 	/* VIA Labs, Inc. USB2.0 Hub */
 	{ USB_DEVICE(0x2109, 0x2817), .driver_info = USB_QUIRK_NO_LPM },
 
+	/* Mobapad C2 Lite gamepad - stalls on Device_Qualifier request */
+	{ USB_DEVICE(0x2345, 0xe06e), .driver_info = USB_QUIRK_DEVICE_QUALIFIER },
+
 	/* Raydium Touchscreen */
 	{ USB_DEVICE(0x2386, 0x3114), .driver_info = USB_QUIRK_NO_LPM },
 


