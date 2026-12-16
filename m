Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435613;
	b=QTRgcwqzBHv8EeZoxX/Dpjhy+9RVrQy0fM0tlVBV9hUFsaoLE8HPX6KGFHqkRkUysCO5
	 lNaoRJXpqB3quRCAlYPmZUyfv/MyjIBC6ORZrQe3Ze/tDKIoKmaRNbpxnKkO84u5+Mzmv
	 7F0mkUu2qOi53M+bQNWKoUTy58SdOI0L26ZMvzKC8tG4ToYxz0sCr5EdcbdxnNoEiv2XM
	 Dw2/PGjmWWRCebAvM9f8lJhxW+Q6INZX2f26da11XcyGop9Vh8R0XlG8cAszL9Ko5UF9X
	 HQTY51P5gIfvKCHfX4Lu2DHu2somqc3CDBTthEfyAHkq/+6yz9XXFu6bmMCo62HG0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P4pIExBYnvsS/2URENayy1hkBppafIHiJgtORgQrHW8=;
	b=k71c17K2PCoSTENnFIc3k0e2UbXQZj9VrSg9lQ6Eho3QjD5fdAurHbIFgrxGlrv0ij5m
	 YKSx4k09+4AasMCsh0NR9FDRuw2HLBOzhHipB8Ywg4monpXN/Zh0bRTiXya++ZtB5Gz9c
	 /JeEqeeMk1GsJFZO9kjCm8kP//1QJ/sX8hPpuws03RygpyuBgYHdbjapP/xFxOmkNPW9x
	 6QFTsJBE/y8Njn+FX1vtfi9HuHSV68beH9F4ruPtpg6MIeYttELFOR/YpNVmnGyZ/hrqf
	 p+j10CcbwPSlrUAL9338ZdG391pnjGkOJ5XfCffLdmaGA1ZtkEgOJ+FQjMUDcbMlrGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oTJPHf0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3250E606A31D;
	Wed, 16 Dec 2026 15:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oTJPHf0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8039F1F00936;
	Wed, 16 Dec 2026 15:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435613;
	bh=P4pIExBYnvsS/2URENayy1hkBppafIHiJgtORgQrHW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oTJPHf0AILI1c8whoLn16t773/9INdiRUFkQmMkO4GC26rbO4UwUuAo/0sH3lKit6
	 FKeO99JszuvZAWmrXmFZmXerWjNSd9am3PMAz7d+Fw8as7b3aRkkk55FNfaEZTJElA
	 2s+B85Mei7Q58sfoicEhnq4UPyw3KiT3NMPYaBBs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Olli Salenius <opsalenius@gmail.com>,
	Michal Pecio <michal.pecio@gmail.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 7.3 0762/1124] xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()
Date: Wed, 16 Dec 2026 15:48:23 +0100
Message-ID: <20261216145401.883913050@linuxfoundation.org>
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

From: Mathias Nyman <mathias.nyman@linux.intel.com>

commit 3a8ea89f018971d8b595ebf61022871d991a0299 upstream.

xhci_urb_enqueue() checks vdev->rhub_port->link_inactive before queueing
a URB, but rhub_port is only set in xhci_setup_addressable_virt_dev()
when the device is enabled or addressed.

If the virt device is freed and reallocated for an existing usb device,
the new virt device has no rhub_port until usb core enables or addresses
the device again. This happens for example when the xHC is reset during
resume, and xhci_discover_or_reset_device() reallocates the virt device
during reset-resume.

usb core does not send URBs to the device in this window, but a driver
that keeps submitting I/O across system suspend does. This was reported
with hid-steelseries-arctis, whose status polling work sends a control
request during reset-resume after the xHC failed to restore its state:

 BUG: kernel NULL pointer dereference, address: 0000000000000020
 Workqueue: events steelseries_status_timer_work_handler [hid_steelseries_arctis]
 RIP: 0010:xhci_urb_enqueue+0x1c8/0x350
 Call Trace:
  usb_hcd_submit_urb+0x91/0x190
  usb_start_wait_urb+0x8f/0x1d0
  usb_control_msg+0xdd/0x150
  usbhid_raw_request+0x11e/0x140
  steelseries_arctis_9_request_status+0x63/0xb0 [hid_steelseries_arctis]

Refuse to queue URBs to a device that has no root hub port yet. This
also ensures no TDs are queued for a device without rhub_port, which the
transfer event and halted endpoint handling code dereference as well.

Reported-by: Olli Salenius <opsalenius@gmail.com>
Closes: https://lore.kernel.org/all/CACQx0bG4bvt4bHa+WG4u2UGmUc_YMUnhpWovz5+rzp76Jpb9ZA@mail.gmail.com/
Suggested-by: Michal Pecio <michal.pecio@gmail.com>
Fixes: e3d757dc9257 ("xhci: include all root port children in recovery prevention on link error")
Cc: stable@vger.kernel.org
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-11-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/xhci.c |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1631,6 +1631,7 @@ static int xhci_check_ep0_maxpacket(stru
 static int xhci_urb_enqueue(struct usb_hcd *hcd, struct urb *urb, gfp_t mem_flags)
 {
 	struct xhci_hcd *xhci = hcd_to_xhci(hcd);
+	struct xhci_virt_device *vdev;
 	unsigned long flags;
 	int ret = 0;
 	unsigned int slot_id, ep_index;
@@ -1683,9 +1684,11 @@ static int xhci_urb_enqueue(struct usb_h
 		goto free_priv;
 	}
 
-	ep_state = &xhci->devs[slot_id]->eps[ep_index].ep_state;
+	vdev = xhci->devs[slot_id];
+	ep_state = &vdev->eps[ep_index].ep_state;
 
-	if (xhci->devs[slot_id]->rhub_port->link_inactive ||
+	/* rhub_port is only set once the device is enabled or addressed */
+	if (!vdev->rhub_port || vdev->rhub_port->link_inactive ||
 	    *ep_state & EP_DROP_PENDING) {
 		xhci_dbg(xhci, "Can't queue urb, port disconnect or link inactive\n");
 		ret = -ENODEV;


