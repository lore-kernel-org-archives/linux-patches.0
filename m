Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441748;
	b=gGZ1NYCYPLVJX6YHeVHRg6cbHNjkQb9tUAl6dSgRjwECOBPFSpxc+fIo7pXgExlbf8si
	 tMxT34GbnMQtlgj8DYmgKA+sQ0if/jhk3xTbLFEnlMNJeSyvEKBB55EDfFzq0sZkQi8RI
	 /3whx73N7xIgMipnfL8SxN1olfZ136KnshHPOm2PMZAX+kh08kYgYL/50SqtCxzGcMQ7A
	 LZMK3jfQ3S0RfmUVgPR9lAOfKd4O3doh7YohwgJwRVxwMUURXmwT/tRDH0/B9gKt2GviR
	 gOvIUCjH26qS2nVKm9nWXRPcW2QomG+yHw+cT5J+FBw0wrj4K5/xhi2XcyT2894OwUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SawVTmnCkqvsTTdOwQtQE49+bJCmxQ86KEBT/A7L/eY=;
	b=o8OIXggAhS8LAOmnevRqV4pI36YbChX6OUtwbtIx44ouy0XwNetJyioB5xJ13CKGSgpj
	 nRBYvNQ2SGnnNM4Qexl1rd4tftxLfTDDU0NWacxZT16Ximzz77A8Av814fXIceOsF0FEv
	 XvJu73kEGwEy4KbVJz8KoXf6Il9bLNTTDvbg0lxO8JCzMSe0NmRNKPZsVNbCXlbKRStY5
	 34ZRHeCE0f//O3/x67TjtqwCXVscmsntdFRp0BhLCpeVD4jXtAiYR993kQ0v5TEjiqltx
	 uWQY+HLacg8SH+nJefk+/TZzfXCwcipqF8QS/7jNiMnYKESXwUgltpn8VR+86rg2iHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n94ZLezu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89EE606A31D;
	Wed, 16 Dec 2026 17:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n94ZLezu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365571F00936;
	Wed, 16 Dec 2026 17:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441748;
	bh=SawVTmnCkqvsTTdOwQtQE49+bJCmxQ86KEBT/A7L/eY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n94ZLezuh144AMOKlgVLYZntmobha/AfR2M95zfTf/+MjFcxVgPRZhpO0glAIxyBH
	 HAGPx2tb4XwjCJ8No9jGn/3wkni6Tzo9a2n+oV1WEVJljlGibQ5yg6pwALG9yZpyNF
	 2i9O75CPhxwwh5go4W5/oVwLyV/9Hc/6kOGcFdVM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 6.12 535/747] usb: gadget: udc: Clear a pending connection when starting the UDC
Date: Wed, 16 Dec 2026 15:50:05 +0100
Message-ID: <20261216145320.268099696@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


