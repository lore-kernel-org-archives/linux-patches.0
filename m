Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442534;
	b=I3tZOiUhTc/z6KeYOz1p/kYeaLuBgpsw88jVYulx4ktceCGGEehKQX+iQRXx7CjV/uNb
	 nwp8AoicOOUvY/q7/UOB2dk4oPCsVMEYNFnFbccnC5bW8FbJAz7Nj/SP+zOIFYafbgkxf
	 PE59LVYplq2ReDDqiHmUVs4DADQyEk8PiBRgDjPafz612HzxH2MHX8aszLBcFI7xuJTb8
	 Uo/FRmsD0d89udhK7AZsnqKq/eICM6suaQjAw/rS0dOLvuq16yGiSweHepLpGyMoFCKkl
	 wDKk2uAaO1A8/WriUS4GxRSSoJYH1bnF67ZEulcsloC/DEF3lmaFFWXhEzHA3O873PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W86nYJVh++4aYamUG9RKGkvAGpCGQeN0GoCv636b6Ng=;
	b=Tn+iOUHxYNqcBcs0k8WYKuZqqE1sh0lhUkxhBMt8Z8x3XGBTpF334TP1uKHmiELEUcZC
	 UfbAgWc12GTn0xPLAcn+eHlv11DXCa6+JzXRTg17pHws58CnRdX4I5nTxO5fWbcbqcfdu
	 dfMt6+zXr7ARJMM1+AkJD861/NV6FJfgDzyJgjltORAsFuhtzzJ3xYXZBBUeCH+Yc8K7H
	 8lJKDNVp0SjQXhdNXdr2clusN/X0IxuaVoP/CKr/qbgb7jKfRsfel1W3i6FESUXPO/L8s
	 LydEIwSoe0ulR1KDrlCuYhoUf/pP2Eb+SrtJe890vG5JeHSzOGRMnQJFo7FPFxujb6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="KDy0/1ty";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3091606A31D;
	Wed, 16 Dec 2026 17:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KDy0/1ty
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 337681F00936;
	Wed, 16 Dec 2026 17:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442534;
	bh=W86nYJVh++4aYamUG9RKGkvAGpCGQeN0GoCv636b6Ng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KDy0/1tyqTyJkJJqjspYc3Y/Sds1kyIVcY6d7rPrucTvuVfv3TfveXECW83pB6tJg
	 h+VJKkFyOuLMC1sAPa/8tUqbQUsEdF8fsJ5s4jFRisTRH9iuzCXcuu8WrLbu6vk9RZ
	 LMW2H9tPs2UmmQy3eNszCL5sfWDV5blZ08QRbCeI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Doruk Tan Ozturk <doruk@0sec.ai>,
	Jakub Kicinski <kuba@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 069/631] net: usb: ipheth: fix carrier_work UAF on disconnect
Date: Wed, 16 Dec 2026 15:44:05 +0100
Message-ID: <20261216145255.891608081@linuxfoundation.org>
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

From: Doruk Tan Ozturk <doruk@0sec.ai>

commit fde39b8a521780391fb4e5bda2c0aa4928947f12 upstream.

ipheth_sndbulk_callback() re-arms the carrier-check work on any
non-zero URB status:

	else
		schedule_delayed_work(&dev->carrier_work, 0);

Nothing ties that to the interface being up, so the work can be armed
again after ipheth_close() has already drained it, and stay armed
until the netdev whose private area embeds it is freed.

On unplug with a TX URB in flight, ipheth_disconnect() drains the work
through unregister_netdev() -> ipheth_close() ->
cancel_delayed_work_sync() and only then calls ipheth_kill_urbs().
usb_kill_urb() completes the in-flight TX URB with -ENOENT, so
ipheth_sndbulk_callback() runs after the drain and re-arms
carrier_work.

The same completion also re-arms the work if the interface is only
brought down while a TX URB is in flight, and
ipheth_carrier_check_work() then keeps re-queueing itself once a
second. unregister_netdev() does not call ipheth_close() for an
already-down interface, so nothing drains it on the later unplug
either.

In both cases free_netdev() frees the netdev while carrier_work is
still pending, and ipheth_carrier_check_work() dereferences freed
memory.

Tie the work to the interface state instead of chasing the completion:
disable it in ipheth_close() and enable it in ipheth_open(), so a
schedule_delayed_work() from the URB completion is a no-op whenever
the interface is not up. disable_delayed_work_sync() also waits for a
running instance, so it fully replaces the cancel_delayed_work_sync()
it takes the place of. The work starts out disabled in ipheth_probe()
so the enable/disable counts balance from the first open.

Reproduced under KASAN on linux-next (next-20260731) with dummy_hcd and
raw-gadget standing in for the device, driving the second path above (the
interface is already down, so unregister_netdev() does not call
ipheth_close()): 15 of 15 unpatched boots report a slab-use-after-free in
__run_timers(), freed by ipheth_disconnect() and re-armed from
ipheth_sndbulk_callback() via queue_delayed_work_on(). The
same trigger on a kernel differing only by this patch reports 0 of 15,
and the carrier check still functions across open/close cycles.

The reproducer needs an attached USB device that stops draining bulk OUT,
plus a link down and unplug, driven as root. It is not a privilege
boundary crossing and no exploit primitive was developed.

Found by 0sec (https://0sec.ai).

Fixes: bb1b40c7cb86 ("usbnet: ipheth: prevent TX queue timeouts when device not ready")
Cc: stable@vger.kernel.org
Signed-off-by: Doruk Tan Ozturk <doruk@0sec.ai>
Link: https://patch.msgid.link/20260802120602.42595-1-doruk@0sec.ai
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: serialize TX rearming with close on old workqueues ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/usb/ipheth.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/ipheth.c b/drivers/net/usb/ipheth.c
index a19789b571905..b181425acc9f2 100644
--- a/drivers/net/usb/ipheth.c
+++ b/drivers/net/usb/ipheth.c
@@ -113,6 +113,8 @@ struct ipheth_device {
 	u8 bulk_in;
 	u8 bulk_out;
 	struct delayed_work carrier_work;
+	spinlock_t carrier_lock; /* protects carrier_work_enabled */
+	bool carrier_work_enabled;
 	bool confirmed_pairing;
 	int (*rcvbulk_callback)(struct urb *urb);
 	size_t rx_buf_len;
@@ -339,6 +341,7 @@ static void ipheth_rcvbulk_callback(struct urb *urb)
 static void ipheth_sndbulk_callback(struct urb *urb)
 {
 	struct ipheth_device *dev;
+	unsigned long flags;
 	int status = urb->status;
 
 	dev = urb->context;
@@ -352,11 +355,14 @@ static void ipheth_sndbulk_callback(struct urb *urb)
 		dev_err(&dev->intf->dev, "%s: urb status: %d\n",
 		__func__, status);
 
-	if (status == 0)
+	if (status == 0) {
 		netif_wake_queue(dev->net);
-	else
-		// on URB error, trigger immediate poll
-		schedule_delayed_work(&dev->carrier_work, 0);
+	} else {
+		spin_lock_irqsave(&dev->carrier_lock, flags);
+		if (dev->carrier_work_enabled)
+			schedule_delayed_work(&dev->carrier_work, 0);
+		spin_unlock_irqrestore(&dev->carrier_lock, flags);
+	}
 }
 
 static int ipheth_carrier_set(struct ipheth_device *dev)
@@ -478,6 +484,7 @@ static int ipheth_open(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
 	struct usb_device *udev = dev->udev;
+	unsigned long flags;
 	int retval = 0;
 
 	usb_set_interface(udev, IPHETH_INTFNUM, IPHETH_ALT_INTFNUM);
@@ -490,6 +497,9 @@ static int ipheth_open(struct net_device *net)
 	if (retval)
 		return retval;
 
+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = true;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	schedule_delayed_work(&dev->carrier_work, IPHETH_CARRIER_CHECK_TIMEOUT);
 	return retval;
 }
@@ -497,8 +507,12 @@ static int ipheth_open(struct net_device *net)
 static int ipheth_close(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
+	unsigned long flags;
 
 	netif_stop_queue(net);
+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = false;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	cancel_delayed_work_sync(&dev->carrier_work);
 	return 0;
 }
@@ -632,6 +646,7 @@ static int ipheth_probe(struct usb_interface *intf,
 		dev->rcvbulk_callback = ipheth_rcvbulk_callback_ncm;
 	}
 
+	spin_lock_init(&dev->carrier_lock);
 	INIT_DELAYED_WORK(&dev->carrier_work, ipheth_carrier_check_work);
 
 	retval = ipheth_alloc_urbs(dev);
-- 
2.53.0



