Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435532;
	b=IKiUlwU7A+LYMNv3AEJ8+qinYFaToxXUSwznMJLMiHPcWPOGX6Tn5sctAOeAOKIU+bty
	 R4VK0HRxIkAqRC7PQQC/i5bM107IBaofLM6e7JorY0jT67w5pHGFO1gAOmT+LPJbaFx6G
	 EhyzND5rD5yJz4pu9w2zDPavU/ARMKzymqlMtLo6qGSwwgR3K9xE/e5a9zrrFRZJXP/H/
	 FLD8SS5xeFDA4eJaVzydNpwxK6Fr9KtDB3JeTOTUA+YJPb1Gs/ZBAXU0NjFFDc6mlsoMz
	 sNFaL5GXJ4gXzR3EyUc8HSO7cUYK6G7l0HZJ9v2LMixd65BhDsc6dXr7k94yXygpg1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MMnRD/n6RA9/jyy5b1XZ39ZVexyubXfsx5+XvfFvl+A=;
	b=BtbrRBmK0FDI+HVuu05TvZ1M6E2tID8Xojq6Pbqa/AyDOV2MffqnI+QpOS4Dqvsd+oe/
	 F0/SEdgf5HOXGe6XcNu2n78uAWOCygV0kww7SHNvz5RaFYhPfYdzOVJ6ySFVpp2TajJAz
	 R85sC2qzTY2mUzx0GrpC8ge0cxZslI/IHIamUeMVkWMbMmApX7MrvjOHxHitA1S9l/XEj
	 smemSizlAiEQuZXg6JPtTwzWhE4CvD/iRKnTqcHMn5NOUALNSy0/danOLRVUpnavLJx3Z
	 U5qo+4dBDrvtT52xpNEJAuosxz72w5YbwUn5dQqOg9xt2ZToQOyEuII8+V/wDfbUBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pzORCuS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634D4606A31D;
	Wed, 16 Dec 2026 15:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pzORCuS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BD7A1F00936;
	Wed, 16 Dec 2026 15:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435532;
	bh=MMnRD/n6RA9/jyy5b1XZ39ZVexyubXfsx5+XvfFvl+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pzORCuS8ggrDLB32EuWo1gBx3/9y/6ZmjqIv+vtFDnJt9cJjotF6Q84/uQKtx9VNj
	 FOqwqevMeHRosR55gYEY+zUzRbsKlLYTrihIJntbjz1AGqYjoSA7dvR/3BJz1Lzmer
	 zHBUmNb8uMqJKgHskbkQpEL1nWybWuPURMLgvmDQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Weihong Guan <weihong.guan@gmail.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH 7.3 0732/1124] USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F
Date: Wed, 16 Dec 2026 15:47:53 +0100
Message-ID: <20261216145401.115947790@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2074,6 +2074,9 @@ static const struct usb_device_id acm_id
 
 	/* CH343 supports CAP_BRK, but doesn't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	/* CH347F likewise; not its vendor interface */
+	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
+	  .driver_info = MISSING_CAP_BRK, },
 
 	/*
 	 * Lenovo Yoga Book 9 14IAH10 (83KJ) — INGENIC 17EF:6161 touchscreen


