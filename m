Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445269;
	b=3a6V3T87NgaTphQwzY8yoTguvkx7ZMjOuEYPCClVMQCRM7YZf+VOjC+W+X6TgfkaaMg3
	 aUtu+OCDu4CZy5BzDYQuLdSuZSd2+r2PaaeDpP1d2iTysn3RbY3bOgiu10SWwzEDrxdVN
	 JKa+V93+hDP5dzjbXKsXaFbaBZPmutxo2AYGv89c2/2WH8rNy2UyBUVu3GH2eXnlQsv+e
	 v9dTb/LIxVlZyTsNPLHwqSKN2yteKoYcO+hEYG5gEa+zckhBdiRrtT60OdlW7fbDA2n/3
	 H62EL5WY9HXj9BuJoyl91UBYZOCa3Pa5dFedS5C7JPZosDlU1EnWS3+2kMk6fUUJXTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MuLZ+9LnOcUln+sng1FdxcJw/3pi9SrXXjCG6Gf5BUA=;
	b=dxokLejaOJNSgdaEXblFFuTF2u5jXROtjGU7DXaJmsdN6k0GRDECeNdH1xRPqyC/mQc6
	 ICRxAnbbxl0Dvq/jJuBuNxuSlJglbA2h1RIkdrrMhGzavvPjfBPBnUFPpaLhep5Pi18ju
	 jomIxlAqcbNMlFqA6XXtdVE6Hmz0t5+tWUmzR1rVuIdnL48wQupP5ih8Xw8abalpQestv
	 jVriUX2WW8WKu/KQyuA6tLtT+qTNDvmRxxBIwpRosjhGMhuDEMDfhii43CJ6wV57bphxC
	 TBsAT5BfBz7IYFSSog5DI6hb5EEHUj5vB5Bll2dqZn2iHgKhjQMt4qrRMOZZEMUAkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="u0ESdRp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0C6606A31D;
	Wed, 16 Dec 2026 18:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u0ESdRp/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F34BC1F00936;
	Wed, 16 Dec 2026 18:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445269;
	bh=MuLZ+9LnOcUln+sng1FdxcJw/3pi9SrXXjCG6Gf5BUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u0ESdRp/uNDZ0ToL7PWSFp7U4SwwtUFYPgOpp+iwhyLF6vo9pe3wiW8GRpcsEQ274
	 D73HFyswCoo3ujcYA2KT+h9S6w25f7PebxyYt81PHCn28RZk3cdg1R+YIU8VK/7sM4
	 ak4VafPk8OA6QN5wYMKtkdCaf1OCc9hsQ9yhivy4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Pieters <davidpieters1978@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.1 399/540] USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall
Date: Wed, 16 Dec 2026 15:50:56 +0100
Message-ID: <20261216145257.312055335@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
 


