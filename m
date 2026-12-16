Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441723;
	b=3UycqH76Z1BU1pvK+OusvvnbZTrAbQzP8p4s/bp1TOANmyF+Hwy0i4sA/QtyVAdNnLAT
	 p0eNPUs2a1iEiemmHfQlMRuTUobDUBpBVSchUrj2TLDzf43NGcfult6pFrTFngYD//hAu
	 vqDFF/CutW6oh5ihqC64XKxl5tUkdJG1F3KAfofkZh84ScrXjB1blmNwEJe3seGL157wq
	 PPXyyxtYceYH8D0OfzeWvplIDWZLQLHgRQCodS/RdLus1gVOgugiUOvLmrngEasiYLNP+
	 SdbC6Kkhwgoj6bvN1x8plN3fT/REWUdv2TYk8W1VzZBbwZ8bLdoCaTjJiD0iMNnR4SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pAtCuIDdVddxRLGcgu03wzI+oyZYwv6dlW2MLQPk/3c=;
	b=HFAiVM0hs3Vp14RE+QR8qgn3rTJmq1SiY7VF+aZ4G5M0SZ0Sz28l71MLthuYpLvYloeN
	 KhLePAGR74VIMUOaFcvjJgqS9Ynolwx8JljsK9KAnu9bTFAIGz3JE4jLtqK8NFNFmnqnL
	 iqW4zG7TSNUGgy1eAMN4SfM4wgbTIdNoe0sHSGqGZvRez1rhFfNRDTdbtuP1wj6FGxHyc
	 IkFVyS3ZArwPDgG1S0XoGoUzesRhadviKokGsyI+YsL7zflCoAQWAQ3kqqf2ciIXiF0hQ
	 si9T67nb/ikldTMNfpvNNE4EGhdO/lgWGfbMsBnRJkGCN6Zn95QwPfk+BYT6fKeFyUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wlnZS8Tm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A87606A31D;
	Wed, 16 Dec 2026 17:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wlnZS8Tm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3577D1F00936;
	Wed, 16 Dec 2026 17:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441723;
	bh=pAtCuIDdVddxRLGcgu03wzI+oyZYwv6dlW2MLQPk/3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wlnZS8Tm189GErbKNmtlF8/IsEPRafVE7XNKm1Ov7A/qxNG1wa3KWrYR1Qcd5b2W5
	 FP333ud4P178MgcGmv5XRnhEE6hFpL2RgGDlRvF94OPgdFSuhXlvQ0Wr6pscaC8vKO
	 +9uqGnP3ZwZPAan/M/DN4P1/tfDfhIB87+YD1Dg0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Danny Zimmer <dzimmer50@googlemail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.12 526/747] USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad
Date: Wed, 16 Dec 2026 15:49:56 +0100
Message-ID: <20261216145320.056535780@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -585,6 +585,9 @@ static const struct usb_device_id usb_qu
 	/* VIA Labs, Inc. USB2.0 Hub */
 	{ USB_DEVICE(0x2109, 0x2817), .driver_info = USB_QUIRK_NO_LPM },
 
+	/* Mobapad C2 Lite gamepad - stalls on Device_Qualifier request */
+	{ USB_DEVICE(0x2345, 0xe06e), .driver_info = USB_QUIRK_DEVICE_QUALIFIER },
+
 	/* Raydium Touchscreen */
 	{ USB_DEVICE(0x2386, 0x3114), .driver_info = USB_QUIRK_NO_LPM },
 


