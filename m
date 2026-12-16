Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432980;
	b=rmaFQembNTak74bhgZ9Fm46NOqFOByKRVHaL6j7NEhoc3fjuG8JoTVaYbqU8Pf872fFV
	 C5z3lcvzynPXFzI9KlxNhaNWctqYr1eB6RAWzxsOC9HSHOCZrIYVm60DWJ/gU88UD1tOZ
	 vnk0DQ4xW/Kdd86t6HBncTPkYmTUdJ1nw32XnA2u6PYaGB/N5dmlAhQr7ZFzOOriVijzM
	 aTYE0mxWhAZpEZiJTaOgHC9/rbyAYb6k2zfDrUMy6uH0E1bOCY/g+Yav+fuZ9HPJZ6rh3
	 h3uBFRBvm8PJu1lqd41uqap5ZWn/AA33E98Q4TL9YvTcvsW4vqxzelNbzBWZNfAzuKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432980;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIYpSL8/3oLQn6O/83+e2tVJozNI49SCviEdSPecJ3s=;
	b=WNaquaI864u8BY4AvNwctN6QrJtb/FUiJAFlgt+2i2W0ygAShkjaDHIp9RiSliG6roe5
	 9TKaUiQA2dtE5gYfUWWYTtz9mp69QA97VmihNn+eWMWFMFvhVF8f/Vg0gln2rSgZ8v64e
	 oe5Ux982Jq8lhIYC5dBjrdiDLOhDDMi0yDfncfQBfzvQBw5c+DMH2GN5Qwb2tTwQdt7T6
	 uchCHQPAq5ONs32vy9sHZpuR/t1tgOfl1p/liTpBjZFDsPCE7d8K+u77OpeiJQvtsv5zJ
	 TJ0dPEV23yXnkfTirUO1ybVPb6rDoGoBhSFEPwPL2Y1snk9AglQdGgK6T5yAM6nmrCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="U/9FkLoo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525A0606A324;
	Wed, 16 Dec 2026 14:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U/9FkLoo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B4D1F00936;
	Wed, 16 Dec 2026 14:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432980;
	bh=TIYpSL8/3oLQn6O/83+e2tVJozNI49SCviEdSPecJ3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U/9FkLootwQphub05U5xNw3CSW3hjME3roeqReAoRC6glN2W9rq0d4gEYg5KJ+R1z
	 u8UeZI1rT2sY8ftv1NNytIjaMG0wLHJu8rXN+Zr1kQGpK/6FW84GnB4glBSLB2xAzV
	 BiEQ71h+/AQVJRtAdd7APyKeUE3Xk7nDoH+AHhss=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0043/1124] xhci: check for halted host before accessing virt devices in xhci_check_args()
Date: Wed, 16 Dec 2026 15:36:24 +0100
Message-ID: <20261216145343.764901658@linuxfoundation.org>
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
index c5000b82b1078..74b2626cad1f8 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1514,6 +1514,14 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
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
@@ -1529,9 +1537,6 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
 		}
 	}
 
-	if (xhci->xhc_state & XHCI_STATE_HALTED)
-		return -ENODEV;
-
 	return 1;
 }
 
@@ -4127,7 +4132,14 @@ static void xhci_free_dev(struct usb_hcd *hcd, struct usb_device *udev)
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



