Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442571;
	b=q/JtGtbNrnHIm8Siz16z5SiGqoT1H8bA1ENfQYrgTeQTuUVyl5cuzH80r4aGlK2h4Pij
	 0qckzfW5YP6T0OmO7YttLqzDh5FLzAtsuIansO7AVGU1Jv3UJyxWzAQZ3uffyJKyYDErF
	 /amI1Nz9MUbIPofZKifakYPMgV1sjCl5WFjqoPeNx49HWgjPEoby5CS8XmGwEcMfgF7cQ
	 l7W3et8E+N+WP+Dd7nNAhfzBbJ9tb0vhX16+BaZqSQEp9Mvtn8jihnxwxuV+aVDm52rst
	 Cy2mpihe9ku4LbkwlkOOq4+dXkP0ng7eg+72o4kHiaMwkxeIN7OsaG9MYCRU8fhF4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JQKaSIfIltyJTh+hm0W/voaazFHQ4i9sxTjNyphYI1s=;
	b=mBesvWznC/P0VaC2vNT2yRLAlhnziNMUuIyPxkSDp/J7nj6lqVg7WUMC7s3Y53e4hAww
	 KmvjEUQx96pYaenNcrT0q+PMmy6hka9Ug2+zSCt09MplUqtgN8EAYgqgpr7d+2cT0+WKI
	 m4wl+on15VMDo/7nVfsvU37wsXAAnanSrGe3Cn1/CSrpcg0j4TcuHKs8bu4mfe6fG3D3T
	 eYTFJ/cFHWDBF01bs9uPOaVa9izujkSE/9aBEwZRDgmZhZkn2gNueyB66bpxlJtrenuMu
	 lwtv9sN/KhUeRN4ICuuoas7CK2gDZ4FaRqY/fhbWsmPeRb8FEzliUJkvhGQD+UFQzBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xVCC931m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DEA606A31D;
	Wed, 16 Dec 2026 17:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xVCC931m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4DD1F00936;
	Wed, 16 Dec 2026 17:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442571;
	bh=JQKaSIfIltyJTh+hm0W/voaazFHQ4i9sxTjNyphYI1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xVCC931m4+wAdDIGpxS9NbaBQ4IgWdqgVMiDXFzceVnzs+FKu8bfcuxumUrGykJrp
	 oMq3bbR8We8u0JnpjZhPt2vXrbaMnC3dgDaPtWoVB4fTBwZQMI7CoQ9xaeLyx1Uqh8
	 Kp6YWALeSmXfOMIBz725FgwZvTbIvvvp1bOqXJA4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 084/631] xhci: check for halted host before accessing virt devices in xhci_check_args()
Date: Wed, 16 Dec 2026 15:44:20 +0100
Message-ID: <20261216145256.291425533@linuxfoundation.org>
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
index 872fc123f52bc..bab988155c224 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1440,6 +1440,14 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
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
@@ -1455,9 +1463,6 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
 		}
 	}
 
-	if (xhci->xhc_state & XHCI_STATE_HALTED)
-		return -ENODEV;
-
 	return 1;
 }
 
@@ -3928,7 +3933,14 @@ static void xhci_free_dev(struct usb_hcd *hcd, struct usb_device *udev)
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



