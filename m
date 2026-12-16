Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443638;
	b=3FebjnBJJlh+/j2NAUT9yyd0Wrqw9VLfFRqOUshDoLhygNTU6F9T8sNEkwqaRbdgssYK
	 Ppfp3Ac3lTMXyOjpxUqbqkJfg2eH5xvvFm/UQ2slwvMstL8RKXNP1/OZII+GdcxmVD7Bo
	 ixJ9xdoJX+btxpKu9X1zIW4U3+OlVLNBuPxHP0qKYnVYCOPNEqmveOv02ebDhX9RAZ/LF
	 7Ymt6tDs6vxa1slB36ZX6PJp+2x7oiuobzKhtq2P1hM+f3R2ZpxcNOOnPFtVCcifZlT5K
	 w+clxgDQpflnO04Rlhnu1tt9erzTV3lQkLiNI/VDLjpM7vXXIU81jwg04ckT9F1O1iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wpHAeEdlL2+lQvPW7xnJQnDZ/D9kh8k8a5UghoU++Ac=;
	b=5FafgfcCiNHtCTrYSFxtlcCnHj3Kn0iC0TkChQoCKpOYsT7qYhvtWR2Zx3CUYIWuOI3o
	 P6wRIi6AncIWg6XNLaKAOHHIzWv60STPoZN3Zg80Cixrikm4AhB+lGUD789X3DNY8mXzb
	 bNZhuBhSIB6Vtky6cg2GR5lM+Y47r55NfsM23Ba8owF1u8j3Po0vXZpxQNiB4hos4MaoO
	 ebGzpAL+20Bqp81k9ssHtr1a7x4WkHypFVHfg4/OzwWYv2J4fX2qoOJzk7Go9GvKNptWO
	 CAR2E5xTw2fQXJdBb9xMOYOl8MIIbvc3/8x1D++Cjmg1qBWNE0WtMw7FzwvfGUJozeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SX6h5vEJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DF0606A320;
	Wed, 16 Dec 2026 17:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SX6h5vEJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A728D1F00936;
	Wed, 16 Dec 2026 17:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443638;
	bh=wpHAeEdlL2+lQvPW7xnJQnDZ/D9kh8k8a5UghoU++Ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SX6h5vEJG3AkB3nJ73wGlFkQ2XEE9ZUDRvupsJbX6q4i8471IN0fQnhvgNvalDdNr
	 feF1fZIrJo+DlVB4K74gl2sQyMQJA9upOOM53u9IHTZysBr716lqvC4/FN6wY+d549
	 WwyEuL8bHQBNc067F1SWGWejud0j7swypx2PQGi8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 6.6 458/631] usb: gadget: udc: Clear a pending connection when starting the UDC
Date: Wed, 16 Dec 2026 15:50:34 +0100
Message-ID: <20261216145306.231509531@linuxfoundation.org>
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


