Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445394;
	b=ggF7bi+bdOkxQUZeMYcX8oRFZ6KKZua/AEA6Q0Zn2X9qDKSwiSdqt/YGU1XDO6tF3Pfn
	 7Mtx84+/w1VnZYRhFz7V4DyYDzHLKnX+G35ovAxUeBJB9BIvlAIqqoBNCdV2+RffmkdSA
	 PsIBVbKBEiC+dYANptUS337sWma+2u1aUke9iepT+IvnpYmrT3MROQV2A+Rvhf/RxgviO
	 x8PaFvnxia71ZO0LG5wj51GMmD8ymXu8bJZ9rjyA9Dq63wurToUCvwCLhPdxYDFXdvaXS
	 dP59Hd0HakcecfdnAkRIk4VKgOhNPx/0LxUfH5FZs/8746XTQV/cObGDhkOByT5T2mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3hLdZZDnjf8mjCy+FbpgMIHOAIaH7uuQgMU4adiscL8=;
	b=YfJPJcdcLbzEyJwUlOBQTPxLs/cqjNvQNjCI0JJXwARSLuvSuU6D4Zs6vWBLRfNw5Fyf
	 Kdweh+OLhuwNRyWBrvjSUCyi8HAVe8t23Unz6TbnznoSEro7UkVbh87G4vZ3P0JJxRc03
	 DdVC6oahPCyVvzdJNe04cyeTVrCsr/AP/bHhMJC+SDRzHYXDaYfqhRN7Nj4bLk4kDFYQ+
	 EmxhBGtuxd+VZkaT/Gr61ydJZPnpQ5iWc07x93XQFdSjq/xplqr21idasB4HWRzz3+Lyn
	 s47z/4275Oz9SukcO9ScvppGqPbnGhr33PZuwssf32iovDj4R5IWLHRTO781STrJVTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p2CbHFC9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB192606A31D;
	Wed, 16 Dec 2026 18:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p2CbHFC9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B54F1F00936;
	Wed, 16 Dec 2026 18:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445394;
	bh=3hLdZZDnjf8mjCy+FbpgMIHOAIaH7uuQgMU4adiscL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p2CbHFC975Q3jEleP2InkJi8YzrUS7k0bTwoIY5Jo16OpA/3A0p+HT/wu3a+AKngi
	 fSNlIWb6I4Sw3DGHprs60Sxn54Cq+tODoEyy0olJQx0tn4Oy4GjCcA8sU69hxQkEm9
	 cGGSK25yZTO7xNNw0Xik5PVgR4kbZDxiP7frj0jY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>,
	stable <stable@kernel.org>
Subject: [PATCH 6.1 408/540] usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub
Date: Wed, 16 Dec 2026 15:51:05 +0100
Message-ID: <20261216145257.619751347@linuxfoundation.org>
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


