Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439228;
	b=1Nu5bFnMy8yAgQiS0fWnDLV+JTDbDXJmgViPhmzNo1r+2j1DzSFAB3RktKMeb+8iLqBR
	 JnEhId7EytmKWH9dw90B56B1/eMloNxroBSYzPFeaBWtsBh0On7CwJqgB7ztndgOEU6fq
	 z+kYPzOGe6VDLoXa3BTBLrrmFSDeaeZrCTbXJAIC8KjrJ+XG+5wUFLb/k0fpd0qYTDLIy
	 MIrZ5q6QTPw1icPoQuBq0MGXNIQgkledIN6UgOuDKE7XFoSRjJI4c3XVe1b2YTPTKsJIz
	 LYdKMVZo82dlNQ6WZYuWOQptmCn25nnoZgyRug8e7/JmSlYhI9Fh1fW3cpmJRECgueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vLNbLMlMb84O+M8c+Yx3euRROheeChknd9xVsHLmUps=;
	b=ZHAvC/5lz4TPv2CPwEXvKakKdDEjE78cFodyNPRiBieAb4bhl84dGIfktFDUuTLbRAvW
	 F0ibq16KVKZ4NrStLMC7i6t+0WDiLgDieka5sxNK7CJJCMawaGO6VyFtJdWkNciLweJde
	 pGcCKOg55gwD9HmfHtT+jSEm+HRP4UN9mrvOCB5M+StemLvWZRcKfAyYzcV/blxyxNznY
	 ydvVDjFoX4lSqBtf9poUNDWjShC8fF/ms6iJ+nJEpx2wbyeMKiJF4y5lBvZLcCf9/dKOP
	 LrK2OlOr4qx36z2s1+I7e47KonkFzvnYu3X0fspsq37QkCH4aEtvKCSsfDcSQnHqmSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PCUAcG7N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A211606A320;
	Wed, 16 Dec 2026 16:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PCUAcG7N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547E51F00936;
	Wed, 16 Dec 2026 16:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439227;
	bh=vLNbLMlMb84O+M8c+Yx3euRROheeChknd9xVsHLmUps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PCUAcG7NgGLv+6Lg/MiHyDbC589tHKyewicMuYKljxMArH8Ium8ICihPpIAN4Lauz
	 R3lGzpM+y02oKRBVuaq+VTa5swemWSX4ApmKtcHubjsOFdfM4liioi76I/18JApPP2
	 7IFrZrprDXZwVEo610GOZYLTIvcy766a6426zwXc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Pieters <davidpieters1978@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.18 595/986] USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall
Date: Wed, 16 Dec 2026 15:47:34 +0100
Message-ID: <20261216145343.167740629@linuxfoundation.org>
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

From: David Pieters <davidpieters1978@gmail.com>

commit 4b47b2c660a698c8b4982bd883d4d0cf81760184 upstream.

The 2.4GHz wireless USB receiver of the ELECOM DEFT Pro TrackBall
(056e:0132) and its wired counterpart (056e:0131) fail to handle USB
Link Power Management (LPM / USB 2.0 L1 sleep states) during initial
enumeration on modern USB host controllers. When LPM negotiation occurs
at boot, the device stalls and fails to register any input events until
it is physically unplugged and replugged.

Applying USB_QUIRK_NO_LPM prevents LPM negotiation and allows the device
to initialize properly at system boot.

Signed-off-by: David Pieters <davidpieters1978@gmail.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/CAJ3h-bPBQf20naK5VNOMkTR_5opJO9oKg9QvGMiGDvjOtH55XA@mail.gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -330,6 +330,10 @@ static const struct usb_device_id usb_qu
 	{ USB_DEVICE(0x04f3, 0x21b8), .driver_info =
 			USB_QUIRK_DEVICE_QUALIFIER },
 
+	/* ELECOM DEFT Pro TrackBall */
+	{ USB_DEVICE(0x056e, 0x0131), .driver_info = USB_QUIRK_NO_LPM },
+	{ USB_DEVICE(0x056e, 0x0132), .driver_info = USB_QUIRK_NO_LPM },
+
 	/* Roland SC-8820 */
 	{ USB_DEVICE(0x0582, 0x0007), .driver_info = USB_QUIRK_RESET_RESUME },
 


