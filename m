Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435457;
	b=GiaRUr107QeyH2piWAqg2PunbHPEV2pzeS0eLCRn4oV2VpKzBI4pleYpYruE+Ml5S+5Z
	 Ml30QFnDbDoR79lVtRqiSF25uJNM8Eh9v8lE9dP7X3dfwchYhTeilfOWvTmGMMCtkMvFO
	 MevNdv6snoMbK+TpXDcA0/SInYXMtbQRLqPieMoYVkODuxVUzCnbo8M7agPmcdXQnbC2V
	 tgzmL5nMZ80cLM7tqSgrDUSeXQeWXa2MHQXcqqioSLEGYC0QwRFqxXVIFdJ7UuMfPRrMN
	 8Au30QJCpQLk8hozd3yPGVhyWJDuz8Z1hIqh5zzTd6urXN9fv5CgZzy3BId+jWNmyLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2lAUxpr76uOpxVQESPL/PxZytGBpt/4jqbZYeiM9TQw=;
	b=pJ+I7a/sJA8LATAFx3fSu75G9BdoMKoEwBNeZ7LNEWZEfueNUUnyd1lsysJagGBhoP9G
	 63h2OZyTY8Slc5FUeVLFRPYdVfNLc1EzH6Do8igm88a2fpCX7tQn/u/LiCOZwo6xqX02X
	 rtqmE5D2r0vD8n6a58asg4O1jjdENVyR6Z4+mhC4amddnXI5H86aupFvmL7sGbN+jNgaU
	 RLS81M+31Rv2P2Kk6QOH8LVZnoTgeDnpNzWoXcnhNGMCzgg+JxdmdJAf0/53eWEP6jNd5
	 BfhjCh269MHXGL+8uR9He3nRJ0gwwzA7KGD1VAnCO3RJM5TfM/GgqeY/Iar9Cjcv8Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V+UEvJod;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B41E606A320;
	Wed, 16 Dec 2026 15:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V+UEvJod
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0BD11F01562;
	Wed, 16 Dec 2026 15:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435457;
	bh=2lAUxpr76uOpxVQESPL/PxZytGBpt/4jqbZYeiM9TQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V+UEvJodQuKul0gVM/YKX8Ivs0+pDKXMqSdq1W+/+1tocQ1xDNmLGVH0UQPz8cg4J
	 fL3rltsZnLTeaRqh7f3uj6zAW+1bFaWEgigFxMuX8J+NDB6DaB6pSnUeJxSuswIyEr
	 37EYFiEg8Ki7texbyahF85p8zqmjP0PT/UvZfUfA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Pieters <davidpieters1978@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 7.3 0708/1124] USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall
Date: Wed, 16 Dec 2026 15:47:29 +0100
Message-ID: <20261216145400.501363126@linuxfoundation.org>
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
@@ -329,6 +329,10 @@ static const struct usb_device_id usb_qu
 	{ USB_DEVICE(0x04f3, 0x21b8), .driver_info =
 			USB_QUIRK_DEVICE_QUALIFIER },
 
+	/* ELECOM DEFT Pro TrackBall */
+	{ USB_DEVICE(0x056e, 0x0131), .driver_info = USB_QUIRK_NO_LPM },
+	{ USB_DEVICE(0x056e, 0x0132), .driver_info = USB_QUIRK_NO_LPM },
+
 	/* Roland SC-8820 */
 	{ USB_DEVICE(0x0582, 0x0007), .driver_info = USB_QUIRK_RESET_RESUME },
 


