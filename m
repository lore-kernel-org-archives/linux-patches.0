Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443834;
	b=ks+cRiq/3bJMcqwJxpCig4nLPEPsuoxBf5AsHN/hZpanffaPZfWkkguUeXXmPbGIH+m6
	 mzcGmhODYmrz0A3C9+9yKYSvQ1uAe0k4x3kk8jER12K/kEs66LEtd00rlalBp8EX+Qo1M
	 G40pkFQLWHZwx7ZupFL+0lyNQJzwrBWNOr0GG66TkEH8Icm8Gr2JdqTBUijzzg1MCwEoP
	 WcHOvQhzrC17xQyWDeMN04XwvnYG/o8b7epFAKFebdKRpcMVoGbc907JWpCyKbFvTwMOo
	 mqhSQ0I6RoTFdnJ3zbzowTbfijToV3LwkwUJn2BzkuTfMtSkucSsAPXRQsc6JbNvT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vHGCb8nQSwJ0J9ZtAep3FAhSlVP8D+DqPhOm/Q9YGU=;
	b=S1AZSCR1NOtIi56aPRogZKEv3u/14G0+e9Y4U2buAy+g5QLrHjNGYSB/YWDnhfuZeIxN
	 B8yRm8hZPPSYf9KcfJQ3PEniApFSll/0DA7LKwV70hj77wcoFMWehROB5hrV7eRhmRgyC
	 /cjZGCtEHbda/D0WTVic8+WYxgE50wlbjLgFXwqJKIp+BxHX/IkYJyecOEnm2RCCMhyK7
	 24ktMw8kfkPPa811egRKgUET9XTR+JtNb5pdy2XQj7mP2Dy2UBGDJFJGTayY5JYlu22+k
	 YOFqMk79KOp03k/X+3bLpRDdIuYTYdYpWLH17H7w1N7dP1WGx4OIIAhQOG6EH9YdlNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m6efro+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8FA606A333;
	Wed, 16 Dec 2026 17:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m6efro+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAAB41F01562;
	Wed, 16 Dec 2026 17:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443834;
	bh=1vHGCb8nQSwJ0J9ZtAep3FAhSlVP8D+DqPhOm/Q9YGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m6efro+iqxthJ8Lufjf8kxPDQ101qqtbMEsrxRT9fw448wP/0wpvKwHHx7gvFZ+Xk
	 gyoSlMW0Tz2QmfpDT4S9etPwq7/DP6ajitXVJhboVIKFAxt0G2IPGcVD0Mn3CGqupI
	 EfoFG9wnalqsCxu74vEEGiOQvc25//lD53yBWRLs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chien Kun Niu <rickyniu@google.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.6 489/631] xhci: Give back URB under lock in xhci_urb_dequeue()
Date: Wed, 16 Dec 2026 15:51:05 +0100
Message-ID: <20261216145307.089675994@linuxfoundation.org>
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
@@ -1821,8 +1821,8 @@ err_giveback:
 	if (urb_priv)
 		xhci_urb_free_priv(urb_priv);
 	usb_hcd_unlink_urb_from_ep(hcd, urb);
-	spin_unlock_irqrestore(&xhci->lock, flags);
 	usb_hcd_giveback_urb(hcd, urb, -ESHUTDOWN);
+	spin_unlock_irqrestore(&xhci->lock, flags);
 	return ret;
 }
 


