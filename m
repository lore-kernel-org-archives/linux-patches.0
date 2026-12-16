Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439281;
	b=3aHVy8X5F+Ex01ghC4Lg4ZdjdDlrVz/Q3sDuaoA8wlyAGWYqfgNPFvoXtmPFsEdSUqNR
	 c2jo6mbgkgDbpa142f+YnpCd/MLuqnUlvFxHjBJMJQeQU4gCGNriPncSofGjmtDY0fhwt
	 REGBRiQzQ7XJ2kW06sB6LGO6E6k0BCsfiGazalicU/69FdIcpzwtTGM+rC7Tvqz2f181c
	 eYJm+jhH0eYZDv0/pmmtoS0+NfBaplJ7h8YD2Goq8m603/ucw/HzvrC4nyG7VMNNbT8fe
	 aUFmPyXrnWrOLpFtPQwjKcQ/TjNSwla/fTsvb5xSh9TCJ6Ptx7vPo1Ho7g3BijcDSGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=odowyr9Whbo3h0hkb08e/3YqRnKX1hI8k5w0UTH2bq8=;
	b=XJ3JdttD+3qy1JfK3IQ5o7iBDmL04p8H+csCy/sm3qlVEgqh1J4JOnBPZNGMDnY0Iu+f
	 d1K42WAoF30xkBUdW+I4y0q9PCPageaPtpxqVf/N4Hyvu+KjhtVFqYnKsF8zPVKlzs6Z7
	 u0T06WHbEF77+Bh+cYfHgfL3DmMh9VKLC1iLxLdPiYQNugA+AWvWF+quhDPIINeFXSoQy
	 8rRU/4YlgTgQBbPsIGofk+fgunvZpv9tGWneKJ2tPAbMAUKl5Xw8c+DPQfdRwTM2fDj/S
	 4mOSAq8Axgv7K1bleFJqADKiNN/+1LfBnKFJSO/VCtkyQDWWgBtyxY38guFnnak8FMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HwdTMJfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEB4606A324;
	Wed, 16 Dec 2026 16:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HwdTMJfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DF831F00936;
	Wed, 16 Dec 2026 16:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439281;
	bh=odowyr9Whbo3h0hkb08e/3YqRnKX1hI8k5w0UTH2bq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HwdTMJfPR9vvz6VNRxP6z1WB1YxbptClk1ly5gDSBPaeashiGfSQEkGFnFWGUk4t9
	 uSj5p1AHnIEGqoBilYopx7TOfvng1AmF7CCGD89XSMGAys4eT/cVO/ZVy3jMkBmWXc
	 HXbIllVQytf2x3VGW0F5GqTX1akHXABQMq2E0Ctg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miao Li <limiao@kylinos.cn>,
	stable <stable@kernel.org>
Subject: [PATCH 6.18 592/986] usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0
Date: Wed, 16 Dec 2026 15:47:31 +0100
Message-ID: <20261216145343.096136887@linuxfoundation.org>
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
@@ -424,7 +424,8 @@ static const struct usb_device_id usb_qu
 			USB_QUIRK_CONFIG_INTF_STRINGS },
 
 	/* Kingston DataTraveler 3.0 */
-	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM },
+	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM |
+			USB_QUIRK_DELAY_INIT },
 
 	/* TOSHIBA TransMemory-Mx */
 	{ USB_DEVICE(0x0930, 0x1408), .driver_info = USB_QUIRK_NO_LPM },


