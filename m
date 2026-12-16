Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439182;
	b=OHm/r652HyG4/PQLyC5YVEvutw/TleHbulRTcJb5YZ0mq7jqhU1uyVlSQTrBkscYU9A9
	 XofpjajHNQNwn5POX5L9Ac0wHTBYHSMsc4bFIQ6zXqrP0ByoYjCcDpByREpf5g23U5CGs
	 /K4UK+tiX+lBtmMnvyQb6B1wlQMAjSlyZx7E+yBiSH1d+yutTbeijMCrbJTAc1kcb1DMh
	 +Vqcgk9zSj1rI94hbUsWrhlauKqw9llCddB5s3hlKXyfOIyIztPZnMLP4R1eFyuIngFkO
	 c3jHUtoI74sdA6SySLcOZJsP2SUL1TuK04KbNPa6Nzuzxdx9E6O7dSVeC3xPAHKL9Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E7+n8GAQyKzrQ1GD/Dbu59UMJufW9YJl/lEAZG9seqQ=;
	b=NHzzytImN5XXDHTCv9r9ie+zvRs8t6+Y4IwFfbIxHXk68s9h01lZx/R1PoWCCZGU0A83
	 DskZCOwFK1WAKZ9tBBNAPQXQG5+KY/KVSzkIPahRH9OuOiTfBBUMyV2h8v0L2knd+aLda
	 1TXpI61gBjxClYrJ5C+zGsz44zoj+8gfCeYvaiT1lpO/B9OokVocRCFbvTS11+AGPU76B
	 BY186aHSysWtA2LZeDQ3hD/PID1HFo13osTXemzpDRjBNvcWxs3PqF0yFHkQE+NTi7Xnl
	 ENyabuzQT2DA4UDu8MdcvO5YKBLab9fibUdIvLp869ZszNcYf4fAlpKY0MFF8sIm5ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dWJ+E4Qy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32E1606A32F;
	Wed, 16 Dec 2026 16:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dWJ+E4Qy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134581F01567;
	Wed, 16 Dec 2026 16:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439182;
	bh=E7+n8GAQyKzrQ1GD/Dbu59UMJufW9YJl/lEAZG9seqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dWJ+E4QyaLg8x5LkH+V5cpNKOsuUembr7IsRimUlhv/EKHYPqL5ZOzY+cpfnLq3Jw
	 QMaabUoQShew+o32YcnZgosip7MTs7UrCMZEPImCGRwhb0hx1M+OHyrjKPMSbTattw
	 LH/Pry3UjoyEna9PdHyP4Fh+98a17yrCcpBjRmE8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 6.18 607/986] usb: gadget: udc: Clear a pending connection when starting the UDC
Date: Wed, 16 Dec 2026 15:47:46 +0100
Message-ID: <20261216145343.454072555@linuxfoundation.org>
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


