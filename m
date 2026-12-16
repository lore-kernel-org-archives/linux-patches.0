Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443727;
	b=THFr58BEljkCyaMYNunf5TUIplanVleIlVt4fpTtBiuzEP2wPFOalXXSpof05szArfP3
	 bBFl1pMiUQU1u8MECvCtucBy17t84SFsVchdvIr1WSo2JVKP53IEFbP9r3McjyTX0F+1R
	 LK1EkYGPzZlQDNAZoT9N93IgaRDuqB6ryqvIA6YE3z/N/ZRkemL2gNN2BdwjJID2Pz5Hm
	 M+MoMYo6rbEeHeCBZhZQQ0gDhZbqYymFjMO5KesfMXjWkVQ9TKLciz2YvQ7NveYslcnO9
	 DzFaSh4Wn0A3YaYhlN++rb43HgqBDZpFp4TYMeA8+KIHR0Tn4WU4ApcgEfTHX2+nq1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jfL+2rT+5dhS1PfoOXCvrwK2RsSIu9O5GuJsdzhJtDg=;
	b=OviaF6spB2hbS2r++5E2YRZHa/n0QvTHOOdWIGl3ZESK8xETcgu0+4kv4WDAuKb6f7/3
	 /GDtMl7Wd+ORlbLYnTy4h4zwE5CBG9Hbxpdkgag2cPdBfqsJk3mNB+4HZ+WUyAWnqOqo5
	 NSiy8YlzvRY/zoIeBTuuQj/3RhCejXDXGtinsRp5M18dgGjbYvFt13yYsqW+0pXDx2FkO
	 +TnV9xkyRcladbtImQGDlz+GkqzdFAdBe2HEoMaOv6SoUCDTMzYmqQh9vuO+kzH+7MiNl
	 gI28KbPuwBv8j6L4Z2Bmj9dqW0BthYRxA9JDQ737nSl8C5rzubN+hCa115kZwZaBt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hAxTKkl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E34C606A686;
	Wed, 16 Dec 2026 17:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hAxTKkl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 761671F00936;
	Wed, 16 Dec 2026 17:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443727;
	bh=jfL+2rT+5dhS1PfoOXCvrwK2RsSIu9O5GuJsdzhJtDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hAxTKkl85Hdat3lnAxJnv0fdr5bD+LSWj+VaLQ84qietf8uoffnDQ8e3vFb3VOeGj
	 KK6SxPgU9/7Nc83krKTxUdj4H6UbgKSCGo7ojps9s426dHU4LH296DcZ/nSpwfqKWV
	 mm6ormrGurz+3A6TUCSERfkg50Z3HoA6ocaKxkT0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Pieters <davidpieters1978@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.6 451/631] USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall
Date: Wed, 16 Dec 2026 15:50:27 +0100
Message-ID: <20261216145306.035150951@linuxfoundation.org>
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
 


