Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435607;
	b=XT3H4xfrS/raf8ayQYKgMZRXA3OCslR5/pg2SLkJy3ZJciESc8nuph4EwO988AJ12rA+
	 F6T/RQKjLFsqJ40Ai/83JmURa4AHvDu85JjdrxUD9WQmGwf4BI6bT5NhZDo4gmE7f9GsU
	 0rNqt+/30XwyjbFvhvYNSuHfijjt3BmfHESnTIAy5VijVG4xY+I6Gk3IAk9Z5HqRV2W1B
	 g/U+JHBTu6TrUDhatupxlcNDypmyn9gLfVodlOKFSYTIJgivioMiWU+tZVRMxvHGmtcvU
	 Br7Gj+TIDyrnDkV60vspvs8C7C7ZMVFsKtnytoDMtCzP7RhtW1frLJBjqFWuLjyVf0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o3qArcIMuvhijHSG6zmsxKckS0X2zgh0NwTx3XSfKYc=;
	b=J98OghyvymEbn7V0xVg61hfN1qfgLQkwNsv29YJ0HRqjJrp6HREhkwj8ttZ6pBuY5FHq
	 45IxnY1FLp2kck9dRMlfPPdLtK5M1b3qIoFUyDDGLhtRLTDx7jBrXD+zH/cQofKYpPuP1
	 3HzvDgX39fcgp87ufrAN0dIH/0loIW+BnwanQ92SmlNfAcrxSU286fJ2Xuf+W0HijJqfO
	 0Q1qIUwN4jIMcf6H07atKAQM5suDFPDrKuZ6ZncTf1IWNLk9rSBAonH0NVESDiowqYtgN
	 pHMIDASMm80AfRnhDb/DAzeSzf9tmnUAMdA19mP27bzsFnWceTusUS0/X+2MTRZTbfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OKoG1dRZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7514D606A320;
	Wed, 16 Dec 2026 15:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OKoG1dRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAFB71F01562;
	Wed, 16 Dec 2026 15:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435607;
	bh=o3qArcIMuvhijHSG6zmsxKckS0X2zgh0NwTx3XSfKYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OKoG1dRZMv8vRAcWl2TFpsLH767mO3nYU6XKHqzwMuTbmFWxAXd5rf9zo3U+lgxxz
	 mOL2BBGnhGwp0EjhtccgxdvnWF07+7z2pyUpXTy4pzb4jM8w1hq/Ll7SkBSGLJAQce
	 3+It5YFJzWZy483w4jr159CYHflQp243FHPbjgEs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Pecio <michal.pecio@gmail.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 7.3 0760/1124] usb: xhci: Fix ep0 maxpacket update on enabled slots
Date: Wed, 16 Dec 2026 15:48:21 +0100
Message-ID: <20261216145401.832274868@linuxfoundation.org>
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

From: Michal Pecio <michal.pecio@gmail.com>

commit e214556a001aa4c5b4e6597acb20a3007e6a763d upstream.

A slot in Enabled state has uninitialized output contexts;
it doesn't need and cannot accept Evaluate Context command.
Attempting the command only results in a (harmless) warning,
observed when core uses "old scheme" on a full-speed device:

  WARN: invalid context state for evaluate context command.

This problem doesn't seem to have existed before ep0 update
was moved from urb_enqueue() to endpoint_reset(). USB core
doesn't use URBs before enable_device() or address_device(),
but it may call endpoint_reset() on ep0.

A more serious bug has been identified by Sashiko review bot.
Transaction Error of Address Device may cause the slot to be
reallocated and left in Enabled state, but the input context
is (needlessly) regenerated before actually being needed by
the next Address Device. xhci_check_ep0_maxpacket() corrupts
this context by copying uninitialized ep0 output context.

This matters when core resets a device and doesn't reallocate
udev after address_device() errors. Some HCs reject the next
Address Device with Parameter Error, some break. ASMedia HCs
write a Setup Stage TRB to the event ring and stop working:

  ERROR unknown event type 2
  INFO: task usbreset:4071 blocked for more than 122 seconds.

This exact case is a relatively recent regression, but even
if xhci_setup_device() didn't regenerate the input context
on Transaction Error, next iteration could regenerate it and
keep it there when command timeout leaves the slot Enabled.

We can kill both bugs with one stone by checking slot state.
If it's Enabled, do nothing and let next xhci_setup_device()
configure ep0 later. It will actually ignore the packet size
requested by core, but its defaults match core expectations
at the time of address_device() and enable_device() calls.

Fixes: e34900f46cd6 ("xhci: Reconfigure endpoint 0 max packet size only during endpoint reset")
Fixes: af8e119f52e9 ("xhci: Fix Panther point NULL pointer deref at full-speed re-enumeration")
Cc: stable@vger.kernel.org
Signed-off-by: Michal Pecio <michal.pecio@gmail.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-2-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/xhci.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1559,6 +1559,11 @@ static int xhci_check_ep0_maxpacket(stru
 	int hw_max_packet_size;
 	int ret = 0;
 
+	/* Only slots initialized by successful Address Device command need updating */
+	if (GET_SLOT_STATE(le32_to_cpu(xhci_get_slot_ctx(xhci, vdev->out_ctx)->dev_state))
+	    == SLOT_STATE_ENABLED)
+		return 0;
+
 	ep_ctx = xhci_get_ep_ctx(xhci, vdev->out_ctx, 0);
 	hw_max_packet_size = MAX_PACKET_DECODED(le32_to_cpu(ep_ctx->ep_info2));
 	max_packet_size = usb_endpoint_maxp(&vdev->udev->ep0.desc);


