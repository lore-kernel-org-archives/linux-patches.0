Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435449;
	b=Khk/5oYUjFRdNDmIVcN5YtazxRBprqi4RGDh+EYEeBO9uWKmr/NQo2EQDrVh1tZ2DvTT
	 6dVp6YDwMgMPIe4QNmJ0prhJwqUfOOscixzcGFCBOvPVNr+mK+r/6sw3u1x9TcKjWvg30
	 B3Mc1G1je4fi7gnFwLya33S+yJ6QsCs4qmAdNMPODfylmi3wNP3Sf7oA0hSuESuNd/ZK0
	 JYGxWbd0xbHEodO/tk5yOaGD5rPnhBO3p18Tnw8mfzL4ag/QEORtWkOBdE2gZrLkbpTuv
	 Etm6kKxJSqSxdjHW09W9kSjCjR34Q8qCvgTFlJyVUDz5CIlvX3ps5HRqVHoRiZNII/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QQhuCjW9rxKk8GYXw04sATIUprzhpEiOKhxRFVIncx0=;
	b=l7zbV2D7/L5wsA2/+61VzK9ERhJDaL5MaUU2Dsc0BwQMSQShUXo/2T8myzKBzQLRssHX
	 dFf0hjSQEjO+8/MJQbxgGyzR9GcXsmfTH4S0jWGSkGJfy3TYMr/F5cmU9JG63w1AwFTE4
	 s9bzJi6Wh+9I+nagnPeDpdZF+g+XpX+mSmEOs+ehGy32qBzst3+TjBuFmyPk9MJtCNDR6
	 8IRUj1F+epz4kfhGx7DPsZQ0RNVNZRIeji8EVE8Y/mBk9nUfIgB43bl7FPu+v0NUUn+Hs
	 1fdf67pPmgdaFxX537d3t+QCXL0cWvFDo+5edf09sQ/tMUwLw6blK1LVX005YyLbB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BXLpi6PL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1299606A322;
	Wed, 16 Dec 2026 15:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BXLpi6PL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5262D1F00936;
	Wed, 16 Dec 2026 15:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435448;
	bh=QQhuCjW9rxKk8GYXw04sATIUprzhpEiOKhxRFVIncx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BXLpi6PLjmJb+vEfzCENZzfYf6jD5FJ47Od1F36CibUvxMK0Wb6Q64O4ywS0pMRyZ
	 MQEl4fDXl2akgHhElWrY8MNQMXuxh4ap0th7vxnNAsVAtH/OoZWPY1Likjoe6S/6OF
	 E6Y0Q3J5F7m1f9C1EsGtlzwTE9BPtqTVi7s2eeyo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miao Li <limiao@kylinos.cn>,
	stable <stable@kernel.org>
Subject: [PATCH 7.3 0705/1124] usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0
Date: Wed, 16 Dec 2026 15:47:26 +0100
Message-ID: <20261216145400.422680329@linuxfoundation.org>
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

From: Miao Li <limiao@kylinos.cn>

commit 5bb5661e5317decdefc728431c2d46d1924a8ef8 upstream.

The Kingston DataTraveler 3.0 flash drive fails to initialize randomly
during reboot stress tests on the Huawei HiSilicon platform.
Adding the USB_QUIRK_DELAY_INIT quirk resolves the initialization failure,
this has been verified to survive over 1000 reboot cycles without error.

Signed-off-by: Miao Li <limiao@kylinos.cn>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20260728020500.94492-1-limiao870622@163.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -423,7 +423,8 @@ static const struct usb_device_id usb_qu
 			USB_QUIRK_CONFIG_INTF_STRINGS },
 
 	/* Kingston DataTraveler 3.0 */
-	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM },
+	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM |
+			USB_QUIRK_DELAY_INIT },
 
 	/* TOSHIBA TransMemory-Mx */
 	{ USB_DEVICE(0x0930, 0x1408), .driver_info = USB_QUIRK_NO_LPM },


