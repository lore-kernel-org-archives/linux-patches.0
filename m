Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439298;
	b=JqnS+yW1mWoH149xfDLH+l8rwNNgyv9SS3e3tQYRPoNzvQj+xuFx8gGLc8dVms4uprHB
	 45atbicK39ApEkIeL+QH68vLmXG932AOp4PBkuTOczUeyJExzM1CYl7xzqHX2ZZTnJVwD
	 TwrEgn1zQRnQqq8SXRtU6OL3T+EdQ2Z42Dqt8/jZ4JnWO7G4hDUJwJO+wgIqD2JUvk2dq
	 RpRtRqMPzmuzTBPmp9Q7lr1WRV8gUIgP8oiSfpWRoT5UIXGpDP1ZFVs24e/+kf8ZextRZ
	 dkOh0vEO0+k3jfhG/RAbJpCBWVdkoO1wrnoR1KUBV7Y5n8AEkS5sATnIAaq80FCsKDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZgHL0qkFMLqpvYatGJj+Bk5jGe+doFX9B6rk0CyOGko=;
	b=2nu8ifm6wbXvAbLCyZ5e/qnGLSmCarsjuCaPc7t14N1lx+kubbPEOfTD+053yCSMHuCQ
	 yv80W0qpGZ5GKrji/l4hSST43vJ1wxicHwDe/ahFEiQ5soxvVVLOi56owfkZroiAj/yh6
	 fQfhAOD3ZRM8BQBZRL+KJ7xyqJ4jNMWmBuSS84Zlw38uZlxXVOdahG7qBhr48CgQ0uWGH
	 olIeakLpF1d+Q4PEU8SmZMl8EkX5gIbXqf/2mazvOkkmzvk0VQe3cFTC2O2kfY6pO/eNG
	 h1XIn1dH1D9nKo9FrAM5qgiJgkL1Mh63nxjFN002L6nFzJcm3V+s5EfzKEoY/L1Y8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O2y6pIq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29658606A320;
	Wed, 16 Dec 2026 16:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O2y6pIq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768281F00936;
	Wed, 16 Dec 2026 16:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439298;
	bh=ZgHL0qkFMLqpvYatGJj+Bk5jGe+doFX9B6rk0CyOGko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O2y6pIq4GOfHEraT+Gvh4yXhGuYhIRksG/6Ub/6K/pvQ27yliPGlxXNt+wnKezBRS
	 0UbAocNEBbHpNT0dZw7EomXawekRaydxykcwvK0tuPGLYkISLvzCFnI5Ls5DGXWv9p
	 FDFOqNzFcxkZ8HTU3NUS8XZeYHLmId6JPjoH6s+E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.18 648/986] xhci: fix use-after-free for errors mid TD on empty halted rings
Date: Wed, 16 Dec 2026 15:48:27 +0100
Message-ID: <20261216145344.430602843@linuxfoundation.org>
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
@@ -2872,6 +2872,7 @@ static int handle_tx_event(struct xhci_h
 	if (td && td->error_mid_td && !trb_in_td(td, ep_trb_dma)) {
 		xhci_dbg(xhci, "Missing TD completion event after mid TD error\n");
 		xhci_dequeue_td(xhci, td, ep_ring, td->status);
+		td = NULL;
 	}
 
 	/*


