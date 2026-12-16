Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443660;
	b=cpiuXICMTU7zNFZ73L4JW1a2Qm1OZTgasaXWy+uLntT+zz1GoadY5mffv1FG6JBe//PF
	 iqc5YYYPOM7Ncu6FKcIMKiTctNIBtH85P8qNzEu8uxAAlTRwJDQCpBp1j/hqPEXJ66ytp
	 HpTRjFxl4n6JNi3OOCMQWQtFe47cAB0q4Qe+BdcnTMLgBDC5o6l0oFgRxMI2QPduZ8a7h
	 zMJztbWsTMc8XQt1TICgVQ3SbQXNsvAMk2qFqKaYLW8GzJQQc3OASmykxMl3Vvt3GkPVe
	 QKWyHtqyLpwyeeThlc6O5eRHGyjfKJ/JMSXJLAZONEOgCFa2lVTGQnC3TQQ9odXr0dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FJ5m7AH6Z8AZazDgyEfijAGsZZnbIzym1ivOZdV1LZQ=;
	b=PbEuGZeCc6guI4Mhs8RUbC8o1vgQqFl2WfDgXxVKx8y6nF4Y0cE6qXbsKxYybc/WYWnH
	 mRGdie3zCCK9zT2YcqhG61aBL7RbeSnd4afaKKy9C7I8DvoGpPH8vP90A1D6dn0OI28Zr
	 QQprTyG812tz8ecAgNpfnlnBbNUavoTrZxrgvbSpwm08+MVfXDDS1NVgZm5JIFWnuNnAN
	 oR+N0PGLJHTjBW188b0wlZy8xmdc8h7U3ur4fXQ9NX3LznaDVu4UEKbMytPeXy9V+Hewy
	 idr8LCgqWB1AfwXy+3UIRlAQTVUzTRPrqvSiNBDGDpJWBtnV/XWVOryfSlpYecADhWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKzdPLik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46362606A31D;
	Wed, 16 Dec 2026 17:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKzdPLik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E461F01562;
	Wed, 16 Dec 2026 17:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443660;
	bh=FJ5m7AH6Z8AZazDgyEfijAGsZZnbIzym1ivOZdV1LZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tKzdPLikSeagS1ys8a3/bpob+Id2L4hZRtjBbiYE3IszgovT9cWldKU8/etZebtg0
	 HhuOdqIRRzE/OYL6smHyblhbYOo05QJFL18o7F0cYm45TXxVG0/R+g3SYzN8YI3yBX
	 UTZ5QFGdc5ZVse9t/xtocURyrjF1RJxbamJ/PIF8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Lennard Kittner <lennard@kittner.dev>
Subject: [PATCH 6.6 465/631] usb: core: Add quirk for HyperX Cloud III S Wireless dongle
Date: Wed, 16 Dec 2026 15:50:41 +0100
Message-ID: <20261216145306.414775697@linuxfoundation.org>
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

From: Lennard Kittner <lennard@kittner.dev>

commit bccbcbf4de77fc35b4aed0ff2740d1be24b5d79a upstream.

Add USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE for the HyperX Cloud III S
Wireless dongle (03f0:02cc, 03f0:06be). The quirk was introduced in
commit 152f174a1361 ("usb: core: Add quirk for 255-bytes initial
config read"). It makes the dongle see the same initial request as
on Windows.

The dongle changes its firmware mode depending on the wLength of
the first GET_DESCRIPTOR(CONFIGURATION) request after power-up.
Windows requests 255 bytes, while Linux requests 9 bytes.

With 9 bytes, everything coming from the headset (replies to state
queries and state change notifications) is dropped until the next
power cycle. Audio and commands to the headset still work, but
userspace tools are unable to query information such as the battery
level.

A Windows ETW/xHCI trace shows the 255-byte request. USBPcap starts
recording too late to see it.

Tested with 03f0:02cc on 7.2.9, using a kernel built with this
patch: after power-cycling the dongle (unplug, wait 5 s, replug),
and when the dongle is already plugged in at boot, the headset
reports battery state and link notifications.

Tested with 03f0:06be by a user on 7.3 using the equivalent
usbcore.quirks=03f0:06be:r parameter: without it the headset did
not respond to queries, with it the headset responds. A second user
with 03f0:06be confirmed that it works with the quirk on 7.3.

Cc: stable@kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lennard Kittner <lennard@kittner.dev>
Link: https://patch.msgid.link/20261129132659.1193398-1-lennard@kittner.dev
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -207,6 +207,12 @@ static const struct usb_device_id usb_qu
 	{ USB_DEVICE(0x0218, 0x0401), .driver_info =
 			USB_QUIRK_CONFIG_INTF_STRINGS },
 
+	/* HyperX Cloud III S Wireless dongle */
+	{ USB_DEVICE(0x03f0, 0x02cc), .driver_info =
+			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x03f0, 0x06be), .driver_info =
+			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+
 	/* HP 5300/5370C scanner */
 	{ USB_DEVICE(0x03f0, 0x0701), .driver_info =
 			USB_QUIRK_STRING_FETCH_255 },


