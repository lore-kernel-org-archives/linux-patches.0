Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443730;
	b=S/mhe8yjVKYPN3gK9JLJm0sctfr/j2PMIllvpccuKsbEY690SIPICePZhWDG+LCR87XL
	 naXpALODZ0w+JRTZnFuoEIX652074pYMUf1mc18EddFCHR7JNG1OzOXG5d63PijGOV3js
	 N2k0sL+fyQQP0Rb+B7odnWYBK+OIajsCpSQdBureVAbIvHWnDSEyloS7OwzPlD/tzqyiW
	 +qkQK2VqHJK41XCsqdkPnVhdfL78VoPU6KlJnQxPizUqmpZ3jDGUfFkYlRlBEMJubi0k9
	 L08p6qv/lD+l2BTQI18GSTUwpJ0LYnl1WtyEq4C27qLXS2IM3PcYH0fKhmqzHVRWkXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ePPZFq9eiNzTgZrixv0eIRm0wAAJnRe0AckoPUUAQGs=;
	b=ziGXryfikbe/QQH8+X5yLqR3QvzJJh0bItfT7CIY9//n2j9zbTGGrpOcGI3bLckZAo+e
	 2QW+joj8/TV33jkhOSLOwWJZMSfol2+wQUV7EieWmEr7o6ktgQ3/LBrDWR+8jV43TV8I6
	 znZpQwnA9qTaDvFo5Stx/JupJuSSueQgzfM4KLtpYVEzNDcys0smmNU8zl4IVeSJL/luT
	 916Q7oCodH9gDGyy5dRN4RUoc0ElFtRi8umeQowlfCegB7v4wFyQekyH+oCwdOAM1Uem8
	 e5CcFM0WDMfbKt1SViMX30bdcCq9u3FXVOWOf2jrMMlGM8chV0jHbUH0PzjoJGf1uNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HY6X9/JX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2CC606A327;
	Wed, 16 Dec 2026 17:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HY6X9/JX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589BF1F00936;
	Wed, 16 Dec 2026 17:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443729;
	bh=ePPZFq9eiNzTgZrixv0eIRm0wAAJnRe0AckoPUUAQGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HY6X9/JXz7NQovDZn8HCWbBDjcXCnhRPI17Y3+G8Y53KgAxikaZBn1Jdfgrkcdr5z
	 U1uWwPDEoXp1CMpi3cp2BM60UiaZ0kI5iQb6UnBykCk1jnt0DhrK53LNTY/lR88JuY
	 iJo4Zr42wbPu9/4wi9xkO5dx6pK93/EwAjrYsRCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.6 452/631] usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3
Date: Wed, 16 Dec 2026 15:50:28 +0100
Message-ID: <20261216145306.062409358@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 


