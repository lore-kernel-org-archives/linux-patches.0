Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915283;
	b=tir0M5bEJaML6/0o1QUJEq0snDME/sQfz6X3NQULQVpp4lkIrrf/vQRG3YXv/aj3NMZO
	 /V6X56Su7oIWcDGeHZIcFa/ztLOltNao6BgFfNaMDeuDmM1Ta4xwlai4ykCjGhXp1qVRA
	 INb2CRcaZ3NhfSpVw39hE0VmehjDplzFMLO4LT7zUZfSxjltSOIh0FqD7M9SxdIeIPXrS
	 AX4r5KQAQkGbNSpHGmOvVkvsrGhSTk6KYoyngFxV3MhH8K5YoP/piWg5ov2UGmBRJOu97
	 C4ZZ0/PHXQKqJAI+OBkvb+DQrKQ6cphDBHZT/v+/yBfoSsuPnpwwQVRucoOD5ajZfUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915283;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fTqrn87ja5gSX48amGO0TP8cyWPOjwv6xDrybNkuNcs=;
	b=dxoOQuxfHsE9mndBTOgK8opnoA5VqEcZ+T/oM5AiTTiCiIYy8vnOFJngHVnzEGVtX5kr
	 D3yYzSyFHo1RX1zMCmxNQOkqnxvFi+nlnFvOvLXEqElHGectoc5TR4ePEPnedHPBLxQ5y
	 ZAsMJ1MZrROocXnGqpYqKk8CUb02lI/fFc5gzk6+fdC3JPBTHUqYfGUfBl2G6dLnhJPGA
	 LsmFX1y+Yng1QvcNrQz7GpbEb8vs2dj/0TE/0uiJRVJV0pFGM03TRWArQUt0RSKLgvumt
	 1vNN3bn+K9C7eyW8WCYic1HIrp1Id2d6YuYIBpzKQDS9YtUTPUN1v379Cj0HGkMm4VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QAesuhlY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECEE606A31A;
	Thu, 10 Dec 2026 15:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QAesuhlY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52D31F0092B;
	Thu, 10 Dec 2026 15:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915283;
	bh=fTqrn87ja5gSX48amGO0TP8cyWPOjwv6xDrybNkuNcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QAesuhlYEuyptSvTCQX97R2UQ19Bxr4xe1maxECsj+KXznrlwgzPjzYOBGxaUBxAX
	 HPfGqNcoVB6hZQvSkBfs2scaizHsB2tbYO7Be+TV6yjkP5H2+lDAYrULULjjz5+e+h
	 mCC0C4+qwlOpSwK1U9qFOdRxnMobDiD1QLcdi9wk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Faqiang Zhu <faqiang.zhu@nxp.com>,
	Kuen-Han Tsai <khtsai@google.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.12 569/592] usb: gadget: u_ether: Protect dev->gadget access with dev->lock
Date: Thu, 10 Dec 2026 14:40:40 +0100
Message-ID: <20261210134046.567598367@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Kuen-Han Tsai <khtsai@google.com>

commit e6beabd9982c0e36a87d4741aa3b95acba3bc120 upstream.

Commit e002e92e88e1 ("usb: gadget: u_ether: Fix NULL pointer deref in
eth_get_drvinfo") added a NULL check for dev->gadget in
eth_get_drvinfo(), but the check and subsequent dereferences are not
serialized against gether_detach_gadget(). If unbind clears dev->gadget
concurrently after the NULL check, eth_get_drvinfo() can still
dereference a NULL or freed gadget pointer.

Extend dev->lock to protect dev->gadget across gether_set_gadget(),
gether_detach_gadget(), eth_get_drvinfo(), and rx_submit(). Also use
gether_set_gadget() in gether_setup_name() for consistency.

Reported-by: Faqiang Zhu <faqiang.zhu@nxp.com>
Fixes: e002e92e88e1 ("usb: gadget: u_ether: Fix NULL pointer deref in eth_get_drvinfo")
Fixes: ec35c1969650 ("usb: gadget: f_ncm: Fix net_device lifecycle with device_move")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Kuen-Han Tsai <khtsai@google.com>
Reviewed-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20260923-u-ether-gadget-npe-v1-2-ff466c55ecc0@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/u_ether.c |   23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

--- a/drivers/usb/gadget/function/u_ether.c
+++ b/drivers/usb/gadget/function/u_ether.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/gfp.h>
 #include <linux/device.h>
+#include <linux/cleanup.h>
 #include <linux/ctype.h>
 #include <linux/etherdevice.h>
 #include <linux/ethtool.h>
@@ -53,8 +54,7 @@
 #define GETHER_MAX_ETH_FRAME_LEN (GETHER_MAX_MTU_SIZE + ETH_HLEN)
 
 struct eth_dev {
-	/* lock is held while accessing port_usb
-	 */
+	/* lock is held while accessing port_usb and gadget */
 	spinlock_t		lock;
 	struct gether		*port_usb;
 
@@ -112,6 +112,8 @@ static void eth_get_drvinfo(struct net_d
 
 	strscpy(p->driver, "g_ether", sizeof(p->driver));
 	strscpy(p->version, UETH__VERSION, sizeof(p->version));
+
+	guard(spinlock_irqsave)(&dev->lock);
 	if (dev->gadget) {
 		strscpy(p->fw_version, dev->gadget->name, sizeof(p->fw_version));
 		strscpy(p->bus_info, dev_name(&dev->gadget->dev), sizeof(p->bus_info));
@@ -144,7 +146,7 @@ static void rx_complete(struct usb_ep *e
 static int
 rx_submit(struct eth_dev *dev, struct usb_request *req, gfp_t gfp_flags)
 {
-	struct usb_gadget *g = dev->gadget;
+	struct usb_gadget *g;
 	struct sk_buff	*skb;
 	int		retval = -ENOMEM;
 	size_t		size = 0;
@@ -152,6 +154,7 @@ rx_submit(struct eth_dev *dev, struct us
 	unsigned long	flags;
 
 	spin_lock_irqsave(&dev->lock, flags);
+	g = dev->gadget;
 	if (dev->port_usb)
 		out = dev->port_usb->out_ep;
 	else
@@ -787,8 +790,7 @@ struct eth_dev *gether_setup_name(struct
 	net->min_mtu = ETH_HLEN;
 	net->max_mtu = GETHER_MAX_MTU_SIZE;
 
-	dev->gadget = g;
-	SET_NETDEV_DEV(net, &g->dev);
+	gether_set_gadget(net, g);
 	SET_NETDEV_DEVTYPE(net, &gadget_type);
 
 	status = register_netdev(net);
@@ -889,10 +891,11 @@ EXPORT_SYMBOL_GPL(gether_register_netdev
 
 void gether_set_gadget(struct net_device *net, struct usb_gadget *g)
 {
-	struct eth_dev *dev;
+	struct eth_dev *dev = netdev_priv(net);
+
+	scoped_guard(spinlock_irqsave, &dev->lock)
+		dev->gadget = g;
 
-	dev = netdev_priv(net);
-	dev->gadget = g;
 	SET_NETDEV_DEV(net, &g->dev);
 }
 EXPORT_SYMBOL_GPL(gether_set_gadget);
@@ -914,8 +917,10 @@ void gether_detach_gadget(struct net_dev
 {
 	struct eth_dev *dev = netdev_priv(net);
 
+	scoped_guard(spinlock_irqsave, &dev->lock)
+		dev->gadget = NULL;
+
 	device_move(&net->dev, NULL, DPM_ORDER_NONE);
-	dev->gadget = NULL;
 }
 EXPORT_SYMBOL_GPL(gether_detach_gadget);
 


