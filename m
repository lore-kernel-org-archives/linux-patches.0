Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440638;
	b=e0hXxaMD/lRtxgYV6MaMcPVcmYurWWPe/bZ3MtGS4N/niE4pHSibcZAmDKX0bIxNuQOX
	 zS0DArSwcmVIZSawOtkYAoIuYxkXZZY/lNBNp8vHtPThCtVoLANt1HOwXS381rRgm27RW
	 tyqoXPCHGeDuTtTGWnhtt4E0Apa1jORWk/UuTZ9glY/xNuYtT5lMH6TT2J9JcKNwp+txh
	 XEASDANp1ikoXbo2zmVckkv1mLrpBTlJLisixWP2Y1IQURSGiQ3wnGes4O3NOuqdKhsJF
	 VJCpvl/NGph351dH9XkWG1XV93j975jTLInR80OfwC0j5cUHEj7mqMyi2rsPJNtAl+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iGeW0Ngy5yTK5Q6y6yFio1lxNUruyFymbZkhDqUCIqQ=;
	b=r4NXzww4rS+OGgEvWnp4iHHMwNbfbsSlA0/MvR108YGi7KkLCRU1A6cMXPp86LduHaxp
	 IFEn635XWGRx1r7h47HT0wNnuBZZMnxSBdwSs9smTI4s92D7M4+QA5V+NjAxbLwUit2mZ
	 E+cvadNvA3j7afDfIMiYch1/hX8KR9+iJzQKJJhhnLUonaCjpZsXTTsONK0d4xg0JNUAb
	 Z7A/Wd4u14QehtWsIcOXO47zGXrV5il6bbw7eB6Ldnk3N6bD6ldm3/C4B9yqUlCQyMic5
	 C4d1MK2vJgFL5sWaJX7dthzPm1BYMjAwHLA+eYiGwVx5nFmrmCpMqdUvEupvQu10nbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I6SDaWYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7543D606A322;
	Wed, 16 Dec 2026 17:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I6SDaWYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04AA1F01567;
	Wed, 16 Dec 2026 17:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440638;
	bh=iGeW0Ngy5yTK5Q6y6yFio1lxNUruyFymbZkhDqUCIqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I6SDaWYyAx6bsxF+P9FdwBI04lFldpndIU/EYjSog25j7u8pu6PI51UG3AcweSdvF
	 Mqc+vFcHgUbsHp3RF4AoN0bnr/vHuYXp03k9jOhLfIocyMMBV8bLV2FgACpjwEsryn
	 usnt4yyee79l5oSLl7Ld1XHLXzyKySUrIU90s+C8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 100/747] xhci: check for halted host before accessing virt devices in xhci_check_args()
Date: Wed, 16 Dec 2026 15:42:50 +0100
Message-ID: <20261216145308.371649684@linuxfoundation.org>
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
index dafd8567ea122..699527dc9aa2f 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1417,6 +1417,14 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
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
@@ -1432,9 +1440,6 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
 		}
 	}
 
-	if (xhci->xhc_state & XHCI_STATE_HALTED)
-		return -ENODEV;
-
 	return 1;
 }
 
@@ -3915,7 +3920,14 @@ static void xhci_free_dev(struct usb_hcd *hcd, struct usb_device *udev)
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



