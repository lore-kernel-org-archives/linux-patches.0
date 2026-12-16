Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435616;
	b=hJfVMWQ9J0wT2Wr5Ls9lSIv5l4r0m/LNF7lnttg4gbfU+53GSZXkitezInOq0JzGk5du
	 WmudGWdlfV7ZdmPZygFeiyFjrLhebaiTFWO7zny8i5z8+Jn13txiVNNtEtGrZN2gkyQKA
	 ne7k3TTDKRKHh977c/LVTupgCZh1a5wPlwZt8QXkph33A9XedV+434G4w1VXJciG96hoI
	 Bi42/oNtKmpQ45PclzfkNHvbzkA6OlFZcF1auIpGGtBRSqq1LAM1RAKQ/eDxPM2M9c9yZ
	 nFiKleiqRQFQFe9e2soCMCvESAK0Pv5ulixBZTYsgVBkfxt1K2013rFkCDG5+PIVI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aiCuk4B86LOlktjnXTPizQacXGOUTsHx5C2JeHMTS74=;
	b=RFJINIp0R8NSgKmtty0QugcOHC3Vj+hPDY1NepOAtAXav6nF6+6skB4Y8FZahHlbgCsc
	 IRuwzi4Df5k3yvA9LQ6hW2vvLsY5SQtaMmJv9Ygs+bukRp/bH2BRhfgef5RfB9eO1udhL
	 ebjhda89xoQwwAq5ayutD+ntShYvOpbJWjwcrVPopIp1zeWY6XiYQmpsv7bMxW6f58UJb
	 UUKFePYGKm/rkMhUTF812hSfBRE8sGQiX5nYGZItUjRz7L/FJOI41B58qY40S6tepMpp1
	 Drc0pvRZ9+ZR7WAzxgcV8148Ak+d4muv7aM30JPa0qHWy6wtFkzSaKl9kadgVLQrD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bh3wSbem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49A9606A320;
	Wed, 16 Dec 2026 15:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bh3wSbem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446541F00936;
	Wed, 16 Dec 2026 15:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435615;
	bh=aiCuk4B86LOlktjnXTPizQacXGOUTsHx5C2JeHMTS74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bh3wSbemvfIxj7RKJhLAK9h0zGh5nN6qb3lJdjifBDtHd7EZL9iypq8EkLbyyB7Xa
	 zSMYWlw+1oLYUgE+rcgN0ZNE9EPJ4wzkp4dpiUfA1qgnkJ8LPJq70n5LQdz8rN8T9S
	 nsj0++phfsX9LhtYbTkmqLAyrOIPJjY1NVvtlweI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 7.3 0763/1124] xhci: fix use-after-free for errors mid TD on empty halted rings
Date: Wed, 16 Dec 2026 15:48:24 +0100
Message-ID: <20261216145401.910549638@linuxfoundation.org>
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

commit a8e5706313d8bb3bce0aadd7ccf675cf16f8c34d upstream.

If a TD with an error mid TD is followed by an event that doesn't point
to that TD, handle_tx_event() gives back the TD with xhci_dequeue_td().
If this was the last TD of the URB, the URB is given back and the TD,
part of the freed urb_priv, is freed with it.

If the TD list is then empty and the endpoint is halted, handle_tx_event()
jumps to check_endpoint_halted and passes the now dangling td pointer to
xhci_handle_halted_endpoint(), which adds it to the endpoint's cancelled
TD list. This causes a use-after-free and corrupts the cancelled TD list.

Set td to NULL after giving it back. xhci_handle_halted_endpoint()
handles a NULL td, and td is reassigned if there are more TDs on the
ring.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-2b321b4d-f99f-4acd-9590-8dd98a82ebb5
Fixes: f42a36bae064 ("usb: xhci: Fix handling errors mid TD followed by other errors")
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-10-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/xhci-ring.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -2867,6 +2867,7 @@ static int handle_tx_event(struct xhci_h
 	if (td && td->error_mid_td && !trb_in_td(td, ep_trb_dma)) {
 		xhci_dbg(xhci, "Missing TD completion event after mid TD error\n");
 		xhci_dequeue_td(xhci, td, ep_ring, td->status);
+		td = NULL;
 	}
 
 	/*


