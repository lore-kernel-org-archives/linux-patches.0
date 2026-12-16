Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441846;
	b=qZp+vNb6RrO1ExY9d9jcKA9DzQsDHFgYqYWlviE5xxyBZZ1oKER13f6RVnVaefBIDb4c
	 V/f1VXY+j1MbloFV+EDsb3/hFo/T2GSLvP25U4RPTkirZfBo95YsS4Cb8LHEupNIF6+Rl
	 XiHdg3Ye8Lnvl+IDfUIJzC/qLRjc6SckNOMjJ5j89q/mT1FNw2m0wT5BWIiKW3x6yY08d
	 S6JHTnnsK42T0hUsfX4N1yUcDITTw8PcuwHKg5A7OfzJfRPL9fg7mvdIOuUgTS/MqmavZ
	 W+EQnHcUs/Fm2G8KH1aET6ca3D7j7dw4fv7x+eWVwv6O/HNf0ZSSB+TfRW5fCL9jPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7oFqWjOmq/6EpJLPs4smoFVmawiWeR3D37LiMie2tsA=;
	b=ua27P1VpC6xQzVn2P0P+6DnwMLPyIH5j1brh8BfjCNPqGrCPXOXbY4QMxlvJVLqrH56M
	 cA4otwAzJDWZ+wCHo/Bx5zlSWefLHirE/wZRcpIa6uR2se+InTVpZ5P0NX6iH2cb5qGBa
	 dnnjJq1qopNVSkZKaoCV0H8Z08I3ONUTC9egE5qXb9pxmGvuCIevksWzajxg69ckDpy1Z
	 nT8QQHOhihkOxMFnkLK2Nio1pLJMOFnVVbOpZE/u+AwKT7+xDVT4+jv3v0g41EsfUnNla
	 14h+MNGhioisuZT56TG9xv/i3hbFVErAD9FVkxK47Xf4UjVbuISpZmvtnMR+AjOtaQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMNoeiwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00A0606A31D;
	Wed, 16 Dec 2026 17:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMNoeiwq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DA61F01562;
	Wed, 16 Dec 2026 17:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441846;
	bh=7oFqWjOmq/6EpJLPs4smoFVmawiWeR3D37LiMie2tsA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sMNoeiwqGuPq9Dnq26Ctf7CbTd58jZS9lhswnD1XqncP2ncD5JmeTm28ssW4k0JIa
	 V6nqsBA766rlXQPqCRhTyqvcUhyp09y9inR+o/wBlZbS+2isP1VEYOZBuseQ38mvYD
	 Y5NltZWe83fvQlM3rEBxgTg6h6xkMWxPwGh6NmkA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chien Kun Niu <rickyniu@google.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.12 570/747] xhci: Give back URB under lock in xhci_urb_dequeue()
Date: Wed, 16 Dec 2026 15:50:40 +0100
Message-ID: <20261216145321.086357903@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -1788,8 +1788,8 @@ err_giveback:
 	if (urb_priv)
 		xhci_urb_free_priv(urb_priv);
 	usb_hcd_unlink_urb_from_ep(hcd, urb);
-	spin_unlock_irqrestore(&xhci->lock, flags);
 	usb_hcd_giveback_urb(hcd, urb, -ESHUTDOWN);
+	spin_unlock_irqrestore(&xhci->lock, flags);
 	return ret;
 }
 


