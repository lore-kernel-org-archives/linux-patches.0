Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439211;
	b=FHm6tOtSRvTg5rl9r+xAhZEU1tidUz4XJ4HUz/qJPyyT5ZKujekIkIkgFIuKBC1o3zhL
	 BveVqnPc0iywHIro/g61XpzWolkYUhLvQKDG09PLSDI7QZcjP77xg8Ydj+Cem9Pd3RMDr
	 1xvsJ6P68KgssAZiXp3gLJhS5ajzSjxZXa9yn/yl+DX3SMW3Bh7ziIrwwooUxX+Q62rmm
	 4AZaBAfvrzKL/Ur+4DWrmbxw+vN6g7KjvkCsP13qKDyedzmHICKDba1JbRXPDVmtwgktj
	 UMHlHNt7+2dUfszmB8Euuf6LO4OV+SoxI2tENMw/T0IBrRM0b6AehhG8nI047E0sBpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bYcVmZM5JJKMDNfgdMifvugADd67vSrAA688UIi5O+U=;
	b=4h8uJlnj2kwMAujpgheHB4U56X1e0i8Y3rk6pkzPleLTD56QGRzJcioxXOAfcsnbRB4c
	 itA6rsHHTSWkxyi/OW8xgsf/hUM/OD3zS/p22NQXh13YraH0AMEs4Ty1jQsYMUzSKHZJe
	 nizkBYpgJEUpPV9z8D9Kso5t9r0LcOxk0kdWHDHu3Mwmgu8A6QKAohjD3jKpCkqKKDolu
	 ZvhMbi1PF9EPq3UdPT7C5rtM/5Clvxw/ZW0vTCIB1knou5AwBikdWR4H2e1Icpbqs2od3
	 eJR1hTKYpZImd5V7wmCZjLnno8ILbLAv6zUWAZ3wsd3eujpv64Ow4CFIqZ3Woi/xplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ca4TG88V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DEA606A321;
	Wed, 16 Dec 2026 16:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ca4TG88V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8270A1F01568;
	Wed, 16 Dec 2026 16:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439211;
	bh=bYcVmZM5JJKMDNfgdMifvugADd67vSrAA688UIi5O+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ca4TG88VbuoV8TIRkVB/5kRKzbJbzPzKr3jU6NV1DKaRcbFsPHapWKfhzysT4mrdU
	 e/oPTAEDvEzt/d0Mqj5TxO+NOLwU2SiUXODrJuLtWzzWL5tMIAFOMsFfRk0Etmuu2g
	 t+D6guZqhxKwpWmrqiLBUR/QLSnVC9NFl32YVOqA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Lennard Kittner <lennard@kittner.dev>
Subject: [PATCH 6.18 616/986] usb: core: Add quirk for HyperX Cloud III S Wireless dongle
Date: Wed, 16 Dec 2026 15:47:55 +0100
Message-ID: <20261216145343.672758546@linuxfoundation.org>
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


