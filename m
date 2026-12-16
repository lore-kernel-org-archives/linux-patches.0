Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439214;
	b=nI7/X9RdjehU3js8lmsv+I9T8DODPTVv9tOtdXBRxFkjLuqAWCmEhHhpmKbjaP2myTg4
	 wJQx60hwgfMnueWtcJR+DQ6SvG5/LjSB6zYqwHLGZ7cI1m+1XzJZd/ycr10OttphwzrDk
	 MxjkqPZKN620zOVhn72xL/1/iWVfiFHYJkY+BjrJG8SyegD3KEGJ2SsXYlIkygZ//oae2
	 Rt5MGiEFpDvNcJ+rH5oQyyT0IcecSVneejpLwySlFqeNwYme7M/3iLKN3bVZW8E2uxu39
	 Q3AbKFmCihh1d2cmj0W+ZGZONba4ljVfnZnlueMhph4IEpzC/LTFyNZhxoFF+cgH54g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A9kjRWyn4GbmseTXdJUkLr5XZ4/ZqtrYAxhAphjwon0=;
	b=i/cFSrMG3dKEF8Wv6kL9YIQ4G0CmEc9NjQ8owatsiVWJsxFeEjYjvRfBKc0WkmerPl/a
	 eXf0Fv26FZEYf4qeb2nBvWghU/kgzcgpjVGDRd6YJ9tOZemhtzrve5ZgS5aVOPPIah561
	 WcugZUMx+5JeFOf1J6KGS1FUBXRLQ0ympq1/E1jg2oktsmTVsmQn4dF/Eqyfmf9+qZR4v
	 XE3gucgKwx9LY+uYC65kBLSKc7rF/1piCyVELLPpMbVMrAd1ddfK2wWfLnpZa8R0NA5V8
	 frvx9zoAGLTpO4tk47wolGvn9IlKxrQXLfCccCsC0h79dcUx7F0CwMuC7xToPGkBDqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y7Cs2Qq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06785606A326;
	Wed, 16 Dec 2026 16:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y7Cs2Qq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591651F00936;
	Wed, 16 Dec 2026 16:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439213;
	bh=A9kjRWyn4GbmseTXdJUkLr5XZ4/ZqtrYAxhAphjwon0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y7Cs2Qq5NOnyffBDjYtZer5FSJs7onkHG924hpBvax65euZfpBfQjwc9relGFZFFx
	 79I3gmbLjXK/p85cdKCVvI45GLFJRK+VDeHXdCIvOb/ZqwQMvyp+QS7gWDYCvBihFx
	 /PQbBErin8dDVsIzz6Xa2ByOP45Xt/T0QiyNpf20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Daniel Quolke <daniel.quolke@mailbox.org>
Subject: [PATCH 6.18 617/986] USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver
Date: Wed, 16 Dec 2026 15:47:56 +0100
Message-ID: <20261216145343.695272436@linuxfoundation.org>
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

From: Daniel Quolke <daniel.quolke@mailbox.org>

commit ef03f7df332f785baa98714b0565688693ca2ab2 upstream.

The Keychron Ultra-Link 8K wireless receiver (3434:d028, firmware 1.06)
disconnects from the bus on its own a few minutes after every system
resume. No error is logged before the disconnect; the mouse freezes
briefly while the receiver re-enumerates.

Resetting the device on resume instead of resuming it normally avoids
this. Booting with usbcore.quirks=3434:d028:b has kept it stable across
suspend/resume cycles.

Cc: stable@kernel.org
Signed-off-by: Daniel Quolke <daniel.quolke@mailbox.org>
Link: https://patch.msgid.link/20261104164020.69235-1-daniel.quolke@mailbox.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -647,6 +647,9 @@ static const struct usb_device_id usb_qu
 	/* ezcap401 - BOS descriptor fetch hangs at SuperSpeed Plus */
 	{ USB_DEVICE(0x32ed, 0x0401), .driver_info = USB_QUIRK_NO_BOS },
 
+	/* Keychron Ultra-Link 8K receiver - disconnects after resume */
+	{ USB_DEVICE(0x3434, 0xd028), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 


