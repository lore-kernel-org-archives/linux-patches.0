Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439290;
	b=rQgFi+K2VB4Cd7/CE9G2OyzlgvwQCWZvufQKWJJNS2pPRTReezFEET3Kg71sDAgIK4ck
	 UljekhgcT99CFA/s5DHKbOw5019fO73cpV1tmPZ6vKwgzEOrEZIERHGUY+xYPgNMxjfJi
	 68BenNrY0lbUfd9ukNotv3nkKSVZcYu6MNlLI29LbDd5wdqVjaEVUILrThmaCm57itl4u
	 TFFdAxn0AKH8sfq8UBLQXTxZf6QuDygJG5b43lo3/bP6zU20ap7xwju24Lmz2N7WcX4vY
	 Vt/1eYa3QECUCmQKWLeF4+Mtm3BErErkqLeVlwvqHmFdW0b74PQhlZpXgXLYjWno8IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z1KdfROIHVf/LTfBNtgXrsy32X0sIySiRob1TtRseKM=;
	b=Xq4pti08njlzQcvUrxtb8L4wlYh0Rgpgh0W9z05HgtoGmoIYdPwLWgJms31/co8GGRho
	 zQ4gt4lpeR8yY+W40p5G9K1XpgTdQxab/chRrsd8G/18ZhBddnrh7H04gveTjbZrlP80u
	 jcebtKTHRVbYsP+X3Q+9riigcqbtFV/eQsMBnlN2LK0ritYW6yYOGrVcAt3JnP/7XuWx0
	 7Xv/ev8sbgXOhONRI///nKVJWYYmRyOeccy4nUPMKJFDSgIcyhTPr/i+B7oFVAnmh2r+s
	 7hNyObeNH5lX9wK4EjpZg1A+ZOf1NVkJXSy/lEGlhSIlnVBGmGMmj7/OMAJ6o+pTpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PyJQY3fs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E48D606A31D;
	Wed, 16 Dec 2026 16:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PyJQY3fs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1708A1F00936;
	Wed, 16 Dec 2026 16:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439289;
	bh=Z1KdfROIHVf/LTfBNtgXrsy32X0sIySiRob1TtRseKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PyJQY3fsRZZmo1S6SpxTbX4Nv2I/g/uCnzUYZ5DoIy3xGW3UYk9ufzvHrMTbe+ypm
	 s0NMQxRC79JqDs1oUHFGFtMxe2f34JsKuCyq1ZYCRZl1ocwzuIJZToliMtb2VGhXuX
	 ES0YqWQFdm89/OoB25uOY8v4vP6eZtRaiuv33CVI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chien Kun Niu <rickyniu@google.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.18 645/986] xhci: Give back URB under lock in xhci_urb_dequeue()
Date: Wed, 16 Dec 2026 15:48:24 +0100
Message-ID: <20261216145344.355286363@linuxfoundation.org>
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

From: Chien Kun Niu <rickyniu@google.com>

commit 2249ae4ff9bda7eb7ed6899c2a5cac53db40b2d8 upstream.

Before commit 36dc01657b49 ("usb: host: xhci: Support running urb
giveback in tasklet context") set HCD_BH, usb_hcd_giveback_urb() ran
urb->complete() synchronously, so xHCI had to drop xhci->lock before
giving back an URB. That commit updated xhci_giveback_urb_in_irq() to
keep xhci->lock held across usb_hcd_giveback_urb(), covering normal
completions, xhci_process_cancelled_tds(), and xhci_hc_died(), while
the open-coded err_giveback path in xhci_urb_dequeue() was missed.

Dropping xhci->lock between usb_hcd_unlink_urb_from_ep() and
usb_hcd_giveback_urb() breaks per-endpoint giveback serialization: a
concurrent xhci_urb_dequeue() or xhci_hc_died() can acquire xhci->lock
and queue a later URB onto bh->head ahead of this one, completing URBs
out of order. When spinlocks disable interrupts, unlocking first also
causes a redundant IRQ restore/save bounce into bh->lock, and without
an IRQ-safe bh->lock it exposed task-context unlinks to a same-CPU
deadlock.

Move usb_hcd_giveback_urb() before spin_unlock_irqrestore(&xhci->lock,
flags) in err_giveback to match xhci_giveback_urb_in_irq().

Fixes: 36dc01657b49 ("usb: host: xhci: Support running urb giveback in tasklet context")
Cc: stable@vger.kernel.org
Signed-off-by: Chien Kun Niu <rickyniu@google.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-4-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/xhci.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1893,8 +1893,8 @@ err_giveback:
 	if (urb_priv)
 		xhci_urb_free_priv(urb_priv);
 	usb_hcd_unlink_urb_from_ep(hcd, urb);
-	spin_unlock_irqrestore(&xhci->lock, flags);
 	usb_hcd_giveback_urb(hcd, urb, -ESHUTDOWN);
+	spin_unlock_irqrestore(&xhci->lock, flags);
 	return ret;
 }
 


