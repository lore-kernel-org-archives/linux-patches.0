Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436915;
	b=1oqcnoV/hGDcsniirdTkQ6wSYw4tvBnXaO5GmmAJP6+LVL2wJJnI1HoVOHItDt2Y2bAM
	 bvAQXTPDrIZzfXNlXB/8ii0Qn8POKWqJAoCOtEQBy+qJKke8LvvqBB/G0fYlh0AZWOzZ5
	 5vtvrtILbvs6ZiTlQ+SWB6O7BDfXY7KvBnA04ycUxELTnTaorW4TmSKBGM8VD7Bpmki7P
	 uKM2Etn+8wXQKoRWUohDiHZx6Yx07feFbpVxrQMBk6IQU34feKh0I8EoSz111MK55Gcuf
	 XsTDow3kRpOCvib8R4hB0aKWcEjZ1z5oS4599HdlFPnrsI2j8MYzw7AbatrV2PS/wXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iDY7ee++6yjqbOKPdj+ttx+qfzaY+239Es25RWP5Lk4=;
	b=FNv9Pv1BSZcrnAPjrSD/lAHVu/fgXiCGICwdvoZ9/b8k5/Zn+MMlQT53ktXEqAQPsUe+
	 X/7Qv+oDzR4kkccayjcNCt5MSOwtMDagUd8OKvjKUbdQNrpZ7h5bb4pmtar+27zq/6NvX
	 vVDjO1O2byg1lcUKG4o61S8zJyDn027dZaJLowSTbQXcGdIdS/IURASSkOdO381pczuzM
	 vzy13NkcYoboXgEDNVEkox//tz3rHEOkLYkhgEJdR3Zycs7DyJRk8vkHAOzOc9q2rFaTb
	 gnzq6l5ANq6+Q11nLHluNQ5NCIL5XFcztcfMKeUTOROAdWCexQbMkshqd6so97p+8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xgzBfduV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE53606A320;
	Wed, 16 Dec 2026 16:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xgzBfduV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A41D1F00936;
	Wed, 16 Dec 2026 16:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436914;
	bh=iDY7ee++6yjqbOKPdj+ttx+qfzaY+239Es25RWP5Lk4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xgzBfduVZ8jbw9C+XuzXSlQaI19zYf7esbYLxyRvQ0iqHsk/wVcHE/mT06gf1iOH7
	 YFFZ59n8VRy/if6jhHYm2IoTTKV76b2pljZRe9AsqQIScP0l3sMsNBK+rNL2SIQXi3
	 FeRWfI1Op2VRwLa0rI7BpohV68K7jnKBmJ9K9DQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 065/986] xhci: check for halted host before accessing virt devices in xhci_check_args()
Date: Wed, 16 Dec 2026 15:38:44 +0100
Message-ID: <20261216145331.177013679@linuxfoundation.org>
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
index 5a870aec94c82..c4e48592cce14 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1522,6 +1522,14 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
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
@@ -1537,9 +1545,6 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
 		}
 	}
 
-	if (xhci->xhc_state & XHCI_STATE_HALTED)
-		return -ENODEV;
-
 	return 1;
 }
 
@@ -4124,7 +4129,14 @@ static void xhci_free_dev(struct usb_hcd *hcd, struct usb_device *udev)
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



