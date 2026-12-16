Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435495;
	b=jVs3nOT/bQ3yMGD3wRGjox5cFIrVstG4KWFYQYkKuXD0TUcrHZQgwdvo9RItbRoC5yKd
	 zbCmPBEi/QAybCz39BVwYvRp8Dmm/LYpKdn4TBbF/xx5vv0b9mElQz6kago4uL6wkoWOM
	 9xXGM+BppsKD92bsu61imZirCEOPYNceVNAfQgN0paqjtWlV4VGm/G6/7ht60DJj16WgB
	 weogygnGKr185A54a2iStKxlbvwiXtsn7bmkKzUw/nPOp64KDVM6NbTsSBV93iSEzed0+
	 otXzKwseOy1zFtFceOElMIvhCOL+fIHKlCE19NzNlfXNtPnZjfiSETUyAXinix1vh7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o6CkYEPgMut4w+8YX0waRfW5PYS6PkxEgHQ9GgGBp6Q=;
	b=3TD0P0eF0exttblkg/PWsa2f67m1g2ot/W1zeWEVqFhNqUq7UPVRJI1Ma4qrzHd9l6oT
	 jX0hzZVJA8/4ojBi9Y2wQFfwBD/fo6xYsTE1Db1einJ7cQTT7cv2KK8yJUQmKQslBHJW5
	 CnbBU8aLSVZWNeynwqrJxEzvmsN863NwqX1mr3GPZ+xzbx2IK7331CCRDqNkEVoBOXRdm
	 FTkWTyjRtONgW139rxtF7BCVOxAYRhIUq/fZzS5gyOAxI6/bGQo6zYQNiEuVpoIcdCwzG
	 MjYE6rld5TW3QPMxiYpym7aNYsCs6t+NBggUCq8DfvpsT4IICoTzTb42wqa2Eo7owJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BqbS+H7d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2DD606A320;
	Wed, 16 Dec 2026 15:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BqbS+H7d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DF151F00936;
	Wed, 16 Dec 2026 15:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435495;
	bh=o6CkYEPgMut4w+8YX0waRfW5PYS6PkxEgHQ9GgGBp6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BqbS+H7d+Tn6RZ3c5o2zjZ27zSJG4GOz74mrz+rhzdw7198ntAbAOIU4mDp9O7BMn
	 sTbuidORqMCV6AKxyC4xjYxjEcr1dgtu9RaExSSXi2fpH82s58fBQN/HGJZvOn4MC0
	 eVmEFXeZlrvv+tBJkTuso6lvVreqoeLxJXTI9+AA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 7.3 0720/1124] usb: gadget: udc: Clear a pending connection when starting the UDC
Date: Wed, 16 Dec 2026 15:47:41 +0100
Message-ID: <20261216145400.817239425@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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


