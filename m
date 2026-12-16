Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445361;
	b=vk+OFpebfenDQYMW+pUsPoCZCPariY/2W5zBmRCLdDpPTGfXCREbg9lazm0DXsG9CMVH
	 PgGtLmSPBg4kM3q3NuUCHBWh0XgaVip7KXkhs4JLjUX5mCzO97npbtMryySxG99PNI+tJ
	 /P/qfu64aXC1QFcwm5QSHbKli0jiNGacloU/YWQzxIKoyNOTGAYNSwgsLR0rc4Vx6Rpfs
	 mqgi9mvs9+Cm1QqdiaN96fs2v0ZCD8eaGAuyNEBLuORSbBNbGCQWnRnjl6WYBSbNQggR8
	 HkKcV/UkB0XETvU4Zvi0P7s+ObIpxyadS+qc6yHDGk9XG4y9x7pL8kttbnKYs4lnDRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8QDp3y6O4nYVE13rolxZd2TXjOL6VGDRzx72Q5FHDo8=;
	b=cfr7Rw5x+eKCMEmwqM9nc+EGhhHAsFyG+x2j3M3manTIxK0VzhrhTwu7Cb3EhycB+uR3
	 DnMf0pupEBinVkyu1mT9LkLIS1q8pvGS5YNsIN9gsXVPB70TjbNZWAesH2cJlmFJUg5Hl
	 h1LN0NZOboHZqAVdpCB88KTgFHsn0j/KJdmgw7+HLhYpkWtSpAPgASMo0BomGOIFWlPK7
	 xd8w8HLwcVLQk/1rmetEVjS+YbNHCySOh0rwMzj1mLilU7L/eIbRUfhOMtEEJqg+33zal
	 ecFkKuj2rJ7W3qYFwh6PAJpZ0H4ei34iaT5q8okqfMwDLwCzirPLp5FOk7MlWj9nCFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j8RKRV0z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC1A606A32D;
	Wed, 16 Dec 2026 18:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j8RKRV0z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564A81F00936;
	Wed, 16 Dec 2026 18:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445360;
	bh=8QDp3y6O4nYVE13rolxZd2TXjOL6VGDRzx72Q5FHDo8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j8RKRV0zZM5kNhUtGUgJcoqlF5KSWFr2NmNLY81uJhxp9/k+jtja8XYZi9m5xImWo
	 lXyxWGXnTMd8sxgl2RELs2x0soedxS2vWV9JOrKIE2EBiflV6XKB+WKj3R0O0qUK/Y
	 a1AM3dXhLIwXJTlU8LKiIT3qTY9XH7Yyxs5ycY5w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chien Kun Niu <rickyniu@google.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.1 433/540] xhci: Give back URB under lock in xhci_urb_dequeue()
Date: Wed, 16 Dec 2026 15:51:30 +0100
Message-ID: <20261216145258.258991027@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1948,8 +1948,8 @@ err_giveback:
 	if (urb_priv)
 		xhci_urb_free_priv(urb_priv);
 	usb_hcd_unlink_urb_from_ep(hcd, urb);
-	spin_unlock_irqrestore(&xhci->lock, flags);
 	usb_hcd_giveback_urb(hcd, urb, -ESHUTDOWN);
+	spin_unlock_irqrestore(&xhci->lock, flags);
 	return ret;
 }
 


