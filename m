Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439202;
	b=kaZ9Y3qgjXKJX5HRaKMDwTRDQ5Ju/Rkzwhi8rKbJAEP/556GjBzExUFjKUbIr2MgZcYN
	 aWazpnJLxd1I9Ek2l3lt4vbdEu3B+H1KKQqCMkUP6BjxwW2xy8ooE1bJqi+yEY4AP6NOG
	 kYZJpVJIE94OFWjJaXIA48BkRlDKKFkR+PQdbLNbbTq8WGtAwq/akZfBpnwkp4KO7W66g
	 px7EY3GpQq+KSFw7xLvJuzKItH5Tw0tM0A9WONVebVY4MS7BYMFhxvw4kr3myhbR97Vzo
	 JGYC21QHc9Hiux1E+Q/kPdBpmJknsTWvKzpPy7cxkQWrDggC5MWdL+gvqtpfJVHkvlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2UoYmyMZ+dCk6RUsTXKqXSPkDN5K4fYR9U6HvZYsCic=;
	b=FCi41LaIuqJjd9YmRi2jKtx71OiZFDJJ50idp6u1o4VRaTelPWf6awgsSeGfToCNwaen
	 QN+qwQSZv6IzKf2bplTQ/4KaPvTCy0Z13upBuEMOXjVmlk1giXk51Ms2ADaaO/o78CtdN
	 DNKofJ6FQY1HZgZy3yU4Olrsuq9i86mc6T/P+a3SU3s1YA0he2HNqUhRWCRi34RTfNV0c
	 eMJPjd4aDhaFEU7wJwGG9oOdjHNRhdbIxCgk0xG7gu86ivHK2FUWjGiQGJT+sSMKS0JTd
	 3XHIIh8vvYYVPaTPoqPVfWY9MBJdFUfwb8H5yKPZGiouu1C2ltj34skN3mC5BQXgS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aGUhHKTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6855F606A31D;
	Wed, 16 Dec 2026 16:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aGUhHKTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95961F00936;
	Wed, 16 Dec 2026 16:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439202;
	bh=2UoYmyMZ+dCk6RUsTXKqXSPkDN5K4fYR9U6HvZYsCic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aGUhHKTnlg+Gx8AK83aO4GWwx1OnbkeYrikjaJFWjAO0SWV5H2dMtEMtgffV2marH
	 5TJNEtF4LDU22WpY/bBM8SjsZu73mEYALVUr1ROfc8c4NTwiBaxuQ+bO1a/FBHp6dY
	 DCOqROyFIBBMXukcjYOODQfxYm4dSuCQwjSIh/nk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>,
	stable <stable@kernel.org>
Subject: [PATCH 6.18 613/986] usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub
Date: Wed, 16 Dec 2026 15:47:52 +0100
Message-ID: <20261216145343.600837367@linuxfoundation.org>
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

From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

commit 07d35b715db577f9e75cfef337686f2757b7d185 upstream.

The Kinesis Advantage keyboard (05f3:0007) and its integrated USB hub
(05f3:0081) fail to re-enumerate after suspend/resume or warm reboot
when VBUS remains supplied, reporting "hub_ext_port_status failed
(err = 0)" until physically replugged.

Add USB_QUIRK_DISCONNECT_SUSPEND so the devices disconnect on suspend
and re-enumerate cleanly on resume, along with USB_QUIRK_DELAY_CTRL_MSG
to avoid control transfer failures during re-initialization.

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261123102950.934878-1-shivakumarmar@chromium.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -355,6 +355,15 @@ static const struct usb_device_id usb_qu
 	/* Genesys Logic hub, internally used by Moshi USB to Ethernet Adapter */
 	{ USB_DEVICE(0x05e3, 0x0616), .driver_info = USB_QUIRK_NO_LPM },
 
+	/* Kinesis Advantage keyboard */
+	{ USB_DEVICE(0x05f3, 0x0007), .driver_info =
+			USB_QUIRK_DISCONNECT_SUSPEND |
+			USB_QUIRK_DELAY_CTRL_MSG },
+	/* Kinesis Advantage keyboard integrated hub */
+	{ USB_DEVICE(0x05f3, 0x0081), .driver_info =
+			USB_QUIRK_DISCONNECT_SUSPEND |
+			USB_QUIRK_DELAY_CTRL_MSG },
+
 	/* Avision AV600U */
 	{ USB_DEVICE(0x0638, 0x0a13), .driver_info =
 	  USB_QUIRK_STRING_FETCH_255 },


