Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439292;
	b=Y37mtSAmk7yuDkYx/eoHXj9eOm0WbPWdBVwNHhbWLvynZXtrXmAMAmXDTbvEJWMojVPH
	 voAfKR03LwrRz1xiSO06jVlTSg2lJR6WUOA0WbG52xrcicRAE2f53PQJheH03WQLME9R6
	 ME4b6zzLnnZs6GR47OQ00yzRcLgrMv50kAMyg4+dbGnh3JDv7FBbhSwFwbFSg6QwYdczE
	 l7WFv1UpEyd5jd/qULah1r9Q0W8nDJiYuoVtxkBWLUm227HRHeNy28go/aXOys/yB+Lb7
	 1VtC22wujm/XGjtWEQNsBvkVXgGox8qhhs3vKwprCmCO5UzzY7at5d8JAk9Kn7IKzGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1LExxCTpaBxMCZ0utLS19Kyqq6I1z+eYLbmGIjx/zHA=;
	b=vzsDZTWRxRqo52pyENOLtXQk6ycoZTMWylWvhhMEtdltNb0E3BHCrRJzx3zhEU5ovegv
	 MaTeDfK78XHTtz3WC+7+pP+TfELK7JemGyxgTuL9IPHy6TbfwksDExXbU/ua1A7bR1/zL
	 lltEylELp8669syFn50knKtT8UkR8h9n9MCNsFJ92P2OMUo8g7Tu32IkPrlaW30AdCqH4
	 RdsSZyLUi+E7ZpD73r/K2OzXPKQBMknUIOGhg+0oGEf5JInEFxBQQRuAXDNGcX1R446Db
	 tMqkxJIhL554SV5j7+0ybL8G7iyqm8i9C4eb9G04ARc2imsvIHJJoA+CEYa0mnmAvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JZT3Wpow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDDE606A31D;
	Wed, 16 Dec 2026 16:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JZT3Wpow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D16E61F00936;
	Wed, 16 Dec 2026 16:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439292;
	bh=1LExxCTpaBxMCZ0utLS19Kyqq6I1z+eYLbmGIjx/zHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JZT3WpowmKgmthAwjZXv/Kmlr3Azzg1Cf7IER5dQ2sZ7Tl0nPbeZb0QuP57O1gVjh
	 JStbF5rT7HQeFYAdyM7BOhE3uzymX4nbebLaIQ9da9bmIwfGkmXE8Pg8A4QGVgBWht
	 +S4BrjFZ/CCYb+SXIWYQ9G5DF266DhPNeiLWqK18=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Pecio <michal.pecio@gmail.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.18 646/986] usb: xhci: Fix ep0 maxpacket update on enabled slots
Date: Wed, 16 Dec 2026 15:48:25 +0100
Message-ID: <20261216145344.380526486@linuxfoundation.org>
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
@@ -1567,6 +1567,11 @@ static int xhci_check_ep0_maxpacket(stru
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


