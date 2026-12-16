Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435604;
	b=CPHGJH1MKC/gAQ+V62qYwFRUHRGyl0n/ko0A0jzRKHysEw4FJ9jFgBSgmRhdWq+6m8vL
	 ykI9Q/TkL4tAO56wylmPrADFwcdSDiEHp+bY5wK1IGJ3L1z87ZqMfiqsbcYiha8YWnceV
	 aFeOpzlnafH7q1q82yHrT3nz9Wy5JIV0atOgN1lgJ3N8W7eqSpm/Q3mYEywgXykVVZqXH
	 g7T8LWA6i8RLxkVXjFheuk4sRB2B/aOa6ShLS+H+c1iQm4BQIyp/QH4thZi58UaNPRsPG
	 NZ8JUSvIpGq7XRtzE2RDBPYrQmtCb0Lw1BBISyltQGNIyQGUlGHPwbI98Whj6aK+HWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tB5jlKRPiepeFq1qSPBuVL5DJ5erOUCUqypa7kmhsFE=;
	b=RmsfIHoJ392YrAIzBPt6ziSUcO9J3rWw70Y/Vbo5hPUrxnABZS2J6YACSH64qVCosztc
	 oXrVlPaFv3hq/84eHVGEvpaKD4SrObFMV4Iaxm6Oy4XqP+rVkeV/KprOf8Dh1kcc+SYhs
	 1dP2kJoADX9rZJ1DZ5sjsm0CxiUZKLFR3yMGOxB9+trnQctnSU2UKUoOvewMFOi5zEFAJ
	 oJTtXXlYF72SRqNRlsiXqXhJN6z8g77Qi7s0T6unlckNNEL/+huqpKrP3pNEjsih+IhgG
	 tF87H19a656eEFsotE/UsvEIfzk8ieWQOn7t1inUego7JHljFkD2kn23PP+iL1LdCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oON70053;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30DC606A321;
	Wed, 16 Dec 2026 15:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oON70053
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 121FB1F01562;
	Wed, 16 Dec 2026 15:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435604;
	bh=tB5jlKRPiepeFq1qSPBuVL5DJ5erOUCUqypa7kmhsFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oON70053zzxeGlHpaZNbrocM7hw8tbcRFFkTLQ71rVpq7mCb6FGNGgP4CpERnM0lI
	 Z0fv+l+mN2j6WvvmMdP+QJtF1KOAoh+/EaCouDrE6lQRSQSt9oxgMPiky6bMEt743u
	 zccL5z4HHYLI8KDvMDuPh55C0+QfBFxNmX9ewSZ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chien Kun Niu <rickyniu@google.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 7.3 0759/1124] xhci: Give back URB under lock in xhci_urb_dequeue()
Date: Wed, 16 Dec 2026 15:48:20 +0100
Message-ID: <20261216145401.805648780@linuxfoundation.org>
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
@@ -1886,8 +1886,8 @@ err_giveback:
 	if (urb_priv)
 		xhci_urb_free_priv(urb_priv);
 	usb_hcd_unlink_urb_from_ep(hcd, urb);
-	spin_unlock_irqrestore(&xhci->lock, flags);
 	usb_hcd_giveback_urb(hcd, urb, -ESHUTDOWN);
+	spin_unlock_irqrestore(&xhci->lock, flags);
 	return ret;
 }
 


