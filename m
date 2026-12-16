Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444482;
	b=q5cDeXbLRekfzywABD+dEd1hBaVbN4hL2KIgrRGiiefqK1ng2Gxdm5X++NpkN/GwRnjQ
	 VE9xH2ACapOUFIejhTXCE1VaEmdeNAaIBEqNVLmg8lBxbf/HCr+4KKgvg6SbR7jJEW0Ej
	 Kyp8cH9ofyDvSsXuDMV7lXMOyHnmF3GD4nKfuHLj6PvXoPOiSMtefrd7qJGEP3weT1z+k
	 pldVYxajnQgBVEFCwwhbiLnxw9Ex3M/Dg/YP7cqU0ZZ57c0fJ7B0I/rt4WJx47q4jTQe4
	 Fj6UASSiGEk1zNqmZ26Xt6M3wmPqoni/HanfwJSn6ajxn19iv9yX6U2B6X6is2+xdeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xk8CIW/crOvW/y51DnlMu+5oMjGE4ZgHquBYF4SWMKk=;
	b=YPzJl8Gw8QXQdBzkCUizFDtrCkfsmyXsBAuQCIa/TU4S2tsSrhI5HhVxjFpWxu5ru0ee
	 Q8/Bk9VeyDjAnz9OYOUp7dUV38rPah8LAsK4kb7f54X9dmRFZDKMeoBIlKZ0yYTRDz04/
	 JsgTvFcbyGW+Kp3ovw0CqVYjslthOzYusEy6wRLer8SHfsTDCeK0pkmwYyQTbyIXBT7R8
	 upLlMO8Oos3vdccK2VwnG8PM+WJ7vnijh28oqDl8OaasU+6AT5nyt621/Bc+aMWd0Q1TT
	 r9JwIbRXMawrl3tadRx9s0BK80uPG6As2pTt6iGMN4hSLRSzXgKD5i6scDzB4qMoWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C8b3Lz+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22552606A326;
	Wed, 16 Dec 2026 18:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C8b3Lz+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F21A1F01562;
	Wed, 16 Dec 2026 18:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444482;
	bh=Xk8CIW/crOvW/y51DnlMu+5oMjGE4ZgHquBYF4SWMKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C8b3Lz+IQQtVDy44X8zHeqCCeZi1dfscTDZqdQzCyglY3WWPva3GnHf+y1K2RIfS8
	 vACBPqvAyTq9d13aaddGfNu7Gk0qbgEHnY5Bf0DlAPgItM0BwS3tam+Ly5y6HBwzLJ
	 JZsNILXqKpe1cWrdflxuZMghpATbVz6aoYJRt8fU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 086/540] xhci: check for halted host before accessing virt devices in xhci_check_args()
Date: Wed, 16 Dec 2026 15:45:43 +0100
Message-ID: <20261216145248.458968318@linuxfoundation.org>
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

From: Mathias Nyman <mathias.nyman@linux.intel.com>

[ Upstream commit 7d692f99a9e918867c6d8b273608ef426fd715c2 ]

xhci_resume() may halt and reset xHC. It then frees all virt devices
without holding xhci->lock, before the host is reinitialized and
started again.

xhci_check_args() reads xhci->devs[udev->slot_id], and only checks
for a halted host after it has dereferenced the virt device.

If an URB is submitted while the virt devices are freed, this can lead
to a NULL pointer dereference, or a use-after-free of a virt device
whose rings and contexts were already freed.

This is possible during runtime resume. Userspace can allow a device
opened via usbfs to runtime suspend with USBDEVFS_ALLOW_SUSPEND, and
still submit URBs to it.

Check for a halted host first in xhci_check_args(). XHCI_STATE_HALTED is
set under xhci->lock by xhci_halt() before the virt devices are freed,
and cleared only when xhci_start() starts the host again.

Fixes: 203a86613fb3 ("xhci: Avoid NULL pointer deref when host dies.")
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-3-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/host/xhci.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 7e137f671e056..577123ef3f88b 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1567,6 +1567,14 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
 	}
 
 	xhci = hcd_to_xhci(hcd);
+
+	/*
+	 * Check halted before touching virt devices. Resume halts the host and
+	 * frees all virt devices without xhci->lock if it needs to be reset.
+	 */
+	if (xhci->xhc_state & XHCI_STATE_HALTED)
+		return -ENODEV;
+
 	if (check_virt_dev) {
 		if (!udev->slot_id || !xhci->devs[udev->slot_id]) {
 			xhci_dbg(xhci, "xHCI %s called with unaddressed device\n",
@@ -1582,9 +1590,6 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
 		}
 	}
 
-	if (xhci->xhc_state & XHCI_STATE_HALTED)
-		return -ENODEV;
-
 	return 1;
 }
 
@@ -4044,7 +4049,14 @@ static void xhci_free_dev(struct usb_hcd *hcd, struct usb_device *udev)
 	if (ret <= 0 && ret != -ENODEV)
 		return;
 
+	/* Halted host returns -ENODEV before virt device is checked */
+	if (!udev->slot_id || !xhci->devs[udev->slot_id])
+		return;
+
 	virt_dev = xhci->devs[udev->slot_id];
+	if (virt_dev->udev != udev)
+		return;
+
 	slot_ctx = xhci_get_slot_ctx(xhci, virt_dev->out_ctx);
 	trace_xhci_free_dev(slot_ctx);
 
-- 
2.53.0



