Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445302;
	b=Ar4xCJNH9TTpYXi2bHl2iRyyh1PZhBZ3GEoQbyU3YTJR9tJU5Wwa5LRMAOMgjMNzaLe2
	 ajBmUdoABCuDScmlGuflhSywVk57xMTdFuXyq5+nn2c5016DdtM4a9A1r9GllYB9L8wr0
	 EXgBxhK2l6DXQpyY3gX2X4DKbBm9RCAji9AnDyvuHRyfypurcsSOkmFimlQr/CIQQr5a9
	 y3zGNkZGBberMJAIRHUS2mKMQpcBh6d8/4NV9wSttjXUqgzYAXQLBeL5rQRtV9XSIDcut
	 AUnWOfcmjeR1zlZAzv10QaxdgjSSwv2ACl48VxDkb/3e0mxadRKjc66+Dk/RMe75Y1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kMcRLZABC8WYFCD9LSW0hSt5trBEPbxg4LEAHr2GMn8=;
	b=UkHUv6ExGVsNOkHomIjetqN1pWw71XUpoZjvgQEsxPcYAJC+Kfj13q4WpjuvTEe4gCTY
	 LT8BH3Pyxuzq3jvsAyRuivtFcdCpjC6ICAI6LDv9FQMsE4fB8bgUN/Ji+jOiZCzHhmO6A
	 5KMdorcpIWUlii7YN+EOuT5yuu0IGs4sF5MsyUPKjDc9TDrx2cmcGONdpMIY4c7AXdsXL
	 vW3A+5Ezce9X9H3Cuk/DGLz3ePVBkw1sUZVDNeMTD76w/4w3jsf/13Jp2FM6qgUBw4W8z
	 BZjpUU6Akd9UxBNWSwkutkxHzj9P9TCTcAyr1y6q/rMgx+3byQZS4BH2+XAeD+OGFGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BevwiOsG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84299606A320;
	Wed, 16 Dec 2026 18:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BevwiOsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95971F00936;
	Wed, 16 Dec 2026 18:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445302;
	bh=kMcRLZABC8WYFCD9LSW0hSt5trBEPbxg4LEAHr2GMn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BevwiOsGXyTlh0QMXRLmKy6aiLsmMLi453sJpUsyu6JRUV6bmQQYvk2cjyI1QofFC
	 FMDXD6ln2jP3a4XLqgWMcZBphVAUn+4HEYVx9EqMk7oc3iNZMY5K/av3cUAESAd6VU
	 BGlyCmN5vw0If6kEa0HynwN1BtxXPGrdf4TXBT0o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 6.1 405/540] usb: gadget: udc: Clear a pending connection when starting the UDC
Date: Wed, 16 Dec 2026 15:51:02 +0100
Message-ID: <20261216145257.526328241@linuxfoundation.org>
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

From: Alexey Charkov <alchark@flipper.net>

commit 39fbb9ba8831ca5af2792af50d9d9a02dbe710a3 upstream.

Since commit 62911bc82b03 ("usb: gadget: udc: skip pullup() if already
connected"), usb_gadget_connect_locked() returns early when
gadget->connected is set. A connection requested while the UDC is
stopped sets that flag too, without enabling the pullup. A later
gadget_bind_driver() or soft_connect "connect" then finds it set and
never enables the pullup, so the host doesn't see the gadget until it is
unbound and bound again.

This happens whenever a UDC driver reports VBUS through
usb_udc_vbus_handler() while no gadget driver is bound, e.g. when a
Type-C port controller switches the controller to the device role at
boot, seconds before userspace binds a configfs gadget.

The pullup is never enabled while the UDC is stopped, so clear
gadget->connected once it starts. The bind connects according to the
VBUS state that the core tracks anyway, and a function that deactivates
the gadget during bind still has the connection recorded for
usb_gadget_activate().

Fixes: 62911bc82b03 ("usb: gadget: udc: skip pullup() if already connected")
Cc: stable@kernel.org
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Signed-off-by: Alexey Charkov <alchark@flipper.net>
Link: https://patch.msgid.link/20261117-udc-connect-v3-1-9413b491d213@flipper.net
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/core.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/udc/core.c
+++ b/drivers/usb/gadget/udc/core.c
@@ -1235,8 +1235,16 @@ static inline int usb_gadget_udc_start_l
 	}
 
 	ret = udc->gadget->ops->udc_start(udc->gadget, udc->driver);
-	if (!ret)
+	if (!ret) {
 		udc->started = true;
+		/*
+		 * The pullup is never enabled while the UDC is stopped, so any
+		 * connection recorded meanwhile was only a request. Forget it,
+		 * so that the next usb_gadget_connect_locked() enables the
+		 * pullup rather than returning early.
+		 */
+		udc->gadget->connected = false;
+	}
 
 	return ret;
 }


