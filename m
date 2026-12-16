Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440142;
	b=4tCiYbG0RqQ4HrXTzNY+LrueqxfJ5GXt1O5ZGky7+dIcutrg+0+7qG3T9mxX9WcjaVEr
	 5iolZ1X917C2XDkyqAK2AyK5fKjWdJOn9h0S2sUS/amymNEk9yPZXM8v6ZuxlXcpQfgvi
	 lzf4MLMyQSBEAS+wdEuj0uV8TmSLiPxXS5MVNp3jQe1HtxXWJ/m7yyu0XwsrMRxZHzrqU
	 nFtkc526B2ELFkhvY0k798ao2sGj0OPA7GdwUCc3tNENAgwYe8Dz8cd+BrQ/Q5UzrbNVs
	 /tblLCakrh2B/6zVlVY0PMPHF7g8eN6CXNYw1ZwrkpUJ8v4iYHHYsa7wlhlr0Qvhedw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zd0qgb3oylTc4cW8Q0j21NZiwHJ77F2EtlZ/WwFH+bg=;
	b=WvIzfH6Nb2d9BYuRyhGWYgwelebQJxjQdAPQQvyy37t7a+uufb//aQNzfQ0MBy1oACbl
	 HSXGQOlwkTpGImSJtX1gLb4YT7Q0o0FJIrIJW3KbCYdFg4+nwCOSIII9KxOBriO+FUpAO
	 Nqe7qVe3+g7f55s4+ThXw3zHnwqsbF0/UjZ5RrlTJjYrchmUAIzw4pX1DESfY5juzvNFV
	 oqaJn50uz9t/5gocpmc5ZEVqKPb8HL6hjTVXIMcoP49GFrZLMCVghzg2qfKj3WyXaneio
	 1114wys8YnUPABbms2p2HpU8M+T2/JEKM37ZND5J1uoEAIZwbnIuujtNTGfL0cLkykA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VBDdLs1U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D312B606A326;
	Wed, 16 Dec 2026 16:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VBDdLs1U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7C41F01568;
	Wed, 16 Dec 2026 16:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440142;
	bh=zd0qgb3oylTc4cW8Q0j21NZiwHJ77F2EtlZ/WwFH+bg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VBDdLs1U+dJ+TItA00/LvseSBWftXqPrJInBqW53q6gB1UVlkPgq3KGPv2ov7D0nh
	 izdhu2C1euyRxiq1tEIWuuhUCxftE7ddVoQ+q/oe7PelL+PrAzQKKa+L236FSUO6Pr
	 uz+bzbyvSJGOpcNbMFhl6Z4KhpweorjCzQatOcFo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Niklas Neronin <niklas.neronin@linux.intel.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 947/986] usb: xhci: remove redundant function wrapper
Date: Wed, 16 Dec 2026 15:53:26 +0100
Message-ID: <20261216145351.683471504@linuxfoundation.org>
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

From: Niklas Neronin <niklas.neronin@linux.intel.com>

[ Upstream commit 77f60a6e8e83526fe8c17167349b87d6291fc1d2 ]

The function ring_doorbell_for_active_rings() rings the doorbell
for any rings with pending URBs. It has a trivial wrapper,
xhci_ring_doorbell_for_active_rings(), which takes the same
arguments and simply calls the former.

Since the wrapper adds no functionality, remove it and rename
ring_doorbell_for_active_rings() to xhci_ring_doorbell_for_active_rings().

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20260806142113.2436238-14-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 3a8ea89f0189 ("xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/xhci-ring.c |   20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -572,9 +572,8 @@ void xhci_ring_ep_doorbell(struct xhci_h
 }
 
 /* Ring the doorbell for any rings with pending URBs */
-static void ring_doorbell_for_active_rings(struct xhci_hcd *xhci,
-		unsigned int slot_id,
-		unsigned int ep_index)
+void xhci_ring_doorbell_for_active_rings(struct xhci_hcd *xhci, unsigned int slot_id,
+					 unsigned int ep_index)
 {
 	unsigned int stream_id;
 	struct xhci_virt_ep *ep;
@@ -597,13 +596,6 @@ static void ring_doorbell_for_active_rin
 	}
 }
 
-void xhci_ring_doorbell_for_active_rings(struct xhci_hcd *xhci,
-		unsigned int slot_id,
-		unsigned int ep_index)
-{
-	ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
-}
-
 static struct xhci_virt_ep *xhci_get_virt_ep(struct xhci_hcd *xhci,
 					     unsigned int slot_id,
 					     unsigned int ep_index)
@@ -1330,7 +1322,7 @@ reset_done:
 
 	/* Otherwise ring the doorbell(s) to restart queued transfers */
 	xhci_giveback_invalidated_tds(ep);
-	ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
+	xhci_ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
 }
 
 static void xhci_kill_ring_urbs(struct xhci_hcd *xhci, struct xhci_ring *ring)
@@ -1573,13 +1565,13 @@ cleanup:
 			 __func__);
 		xhci_invalidate_cancelled_tds(ep);
 		/* Try to restart the endpoint if all is done */
-		ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
+		xhci_ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
 		/* Start giving back any TDs invalidated above */
 		xhci_giveback_invalidated_tds(ep);
 	} else {
 		/* Restart any rings with pending URBs */
 		xhci_dbg(ep->xhci, "%s: All TDs cleared, ring doorbell\n", __func__);
-		ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
+		xhci_ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
 	}
 }
 
@@ -1614,7 +1606,7 @@ static void xhci_handle_cmd_reset_ep(str
 
 	/* if this was a soft reset, then restart */
 	if ((le32_to_cpu(trb->generic.field[3])) & TRB_TSP)
-		ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
+		xhci_ring_doorbell_for_active_rings(xhci, slot_id, ep_index);
 }
 
 static void xhci_handle_cmd_enable_slot(int slot_id, struct xhci_command *command,


