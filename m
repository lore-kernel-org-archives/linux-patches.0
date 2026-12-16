Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445417;
	b=QvgABMoz+QmYFOke3ueD4KfnwlS0002uidCJuP8oD2fdwDY1irQJWxm9nmY/0hKs3iQl
	 34h7yjfk+P4jp5hYWf82nnrV9h2ymHVNIj3fylYThpPlBbZ6c+jid6oIWGuTA5XisFNLK
	 XMl+1lFvUqux3uXghENcn1lS8xEztkSZY6EpE3cUEmU0BgACImrtzUVtMeqN34me/0wfq
	 Edi40s+6NmYEXsiX9lc+cGOSEsdqRp/J5Z7ITwEw23f/kCvD3e3qzLPQGqyKgT0Nwc5v0
	 vQL9cfI4e8qpSjfSjcUVK3nWghGYOXiKYNnIKmfq7f8al1POt0PgpOwh+RTjvqz/fyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xsXLQd1iTAW0vHXGN/UAthWV0ZCsldfmj4FZU933ULs=;
	b=jqsPV44KNlBgJ3ykzMXkZ5qxNPAASAl1B6H27tt1jNcGiIYXjHIao6UyurF++uuMris6
	 gIp5VSR3kUYbaO6ZSGnwfC4Z+VvmkxM+WsNCrQja4Nupa0HSERvWStM0BwMGWOeZSnWAr
	 8/SQgaasOgxXNGgKaVjzGL2Zer0jipIqxDUhcFQAfefbnXhva7ft554KrzUGAiOLaDC6u
	 EGOdjjb8nSLb4Sv0nMHLNC7ngQb2SVfZyiX28aI1xXHU0006YZ0ymN2e4sy0VUaIQrLAv
	 cCMrV8Uj43/XGEDD+iqDSAAYatVarLTsaWHnAlnUVdgeOnTfkLTp5RRWbXli0x8Nkng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cdVpiKMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F50D606A320;
	Wed, 16 Dec 2026 18:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cdVpiKMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7127B1F00936;
	Wed, 16 Dec 2026 18:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445417;
	bh=xsXLQd1iTAW0vHXGN/UAthWV0ZCsldfmj4FZU933ULs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cdVpiKMQPPbfFCEMFuYA3BzQy/5rP9j5gOwbRfvDST2U7UCoyQqa5puiAGyDVxGSb
	 1zFWaPYg58wWYLGaGMzgGmOwLDdYGemICKkWKEH9C3NRbjuWTbxDE9c1MlM5mjz5ys
	 wBKxPxzpeBNS+eCX7srkRaJnw8vL+K8K0xoOq1Yo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Lennard Kittner <lennard@kittner.dev>
Subject: [PATCH 6.1 411/540] usb: core: Add quirk for HyperX Cloud III S Wireless dongle
Date: Wed, 16 Dec 2026 15:51:08 +0100
Message-ID: <20261216145257.692838688@linuxfoundation.org>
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


