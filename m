Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439141;
	b=4okyJxRCF08nrsWZ4KYg0NpSlD27OitfN9WzRomYHMbHU+8HJtmVH7k3EwKYVX9fpFDk
	 RhqG8f4Qm5bB41nlSzZXK87hGJnrpLNtpiDPLF7WkbaHDlQM2O4k3fbbgu+DAibOCBM/S
	 6AxDjzUCdTThG6fuxp3HGr0NKKWEWzte9DyWp8hwHdfzzE+aYwI9hP0XkxfOIpytL13Z6
	 ea0DNeovW9UCD5CYlg5TfEo1lN6gbPWCDsbza/zLvQwuK3pct/iB5LgjjNhsmalnzPLgA
	 rfBv909ZCMdaq5B1VPQfLqRGVCAl1LlkBrvERJn6aSI2iN9Ot2JW56hfmT/PMl6w7Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b1vIIXjZ4x3spIIgBmI+rPxLRFcwANMM9lM6R6pbQR4=;
	b=eaLFyNvyU27MOzTj/gLvBtjjTSkhRKQMgSV3fmhwrwyZLv+rHVQUnCPY0DTN89K9KixX
	 UJSzOh4T/MxugNFdIeOrZy/YehhbCJE0VXqKp8UaMXH74LkvWLq6rAQ/Y6OtjzDC1q5ET
	 YrQ5khOtBIzCg9RKUjwVsTLg+pL6HDLO6qBcWqA7YKYXi7GmjMUxi7SKsS2a7+5YDrzIp
	 qc5hvqwTjnlQTd+4QNMY74D/jXrcSDfchQ1cOG0G45AsVmG2iWVivfKpYv4t4zHrvVhHm
	 VE0Mf34n2UJnqQVxeSoALMvSZd2gj6Wtwp7z1oLvxfY3lmigcc3nnXyJPBQJovCa0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yQZLAr1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10903606A33A;
	Wed, 16 Dec 2026 16:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yQZLAr1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF0F1F00936;
	Wed, 16 Dec 2026 16:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439140;
	bh=b1vIIXjZ4x3spIIgBmI+rPxLRFcwANMM9lM6R6pbQR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yQZLAr1bBYlMk50yiSINeGJAGjcsxXq8zQjm75dxTQNaJhFFB8vbiN9RFFmcpyqgU
	 EyBtQFSc0cex6N4UK1IVwY4YfeJrDPvArTR+vjT7+LJSn34hSQvER/P2mn2wYjLhuI
	 Z6XCwjRHjBtahtcL8+jvBBPYpx+CzfDfeTRGf7HI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Haowen Bai <calvin.bai@ugreen.com>
Subject: [PATCH 6.18 591/986] usb: pci-quirks: abort xHCI handoff if MMIO is inaccessible
Date: Wed, 16 Dec 2026 15:47:30 +0100
Message-ID: <20261216145343.070994026@linuxfoundation.org>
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

From: Haowen Bai <calvin.bai@ugreen.com>

commit 187b32cd9db4d514b3062ac6647c105ef6a12d15 upstream.

The xHCI early handoff quirk polls the BIOS ownership, CNR, and HALT bits
with readl_poll_timeout_atomic(). Unlike xhci_handshake(), handshake()
does not treat an all-ones read as an inaccessible controller.

If the controller becomes inaccessible, readl() can return U32_MAX. The CNR
bit then never clears, and the atomic poll keeps retrying. The atomic poll
budget is decremented using the requested delay and loop iterations, but
not the time spent in readl(). Slow failed MMIO reads can therefore keep
the PCI hotplug thread spinning far beyond the nominal timeout and trigger
a soft lockup. The 26-second value in the first warning is the watchdog
threshold, not the handshake timeout; repeated warnings showed the thread
still stuck up to 260 seconds before a controlled reboot, leaving the
system unavailable to normal management. Comparing the watchdog timestamps
with the RBP loop counter in the dumps (about 1,372 iterations in 26 s and
15,638 in 260 s) implies roughly 16-19 ms per polling iteration, despite
configured 10 us delay; these values are inferred, not direct measurements
of an individual readl().

Return -ENODEV when the polled register reads U32_MAX and stop the handoff
before issuing further accesses. This prevents an inaccessible xHCI from
keeping the PCI hotplug thread busy and making the system unavailable. An
eGPU may still fail to enumerate, but that failure must remain controlled
rather than causing a kernel Soft Lockup and taking down SSH or desktop
management. The existing timeout behavior for non-all-ones reads is
preserved, matching xhci_handshake().

A Thunderbolt-attached AMD Radeon Pro W5700 in a Razer Core X enclosure
reproduced this on an x86_64 UGREEN DXP8800 Plus with an Intel Core
i5-1235U. The GPU's xHCI function 0000:06:00.2 (1002:7316) triggered
the soft lockup in irq/123-pciehp; the register dump contained
RAX=U32_MAX:

  watchdog: BUG: soft lockup - CPU#6 stuck for 26s! [irq/123-pciehp:139]
  RIP: 0010:quirk_usb_early_handoff+0x552/0x7e0
  register state: RAX=00000000ffffffff

The call trace was:

  pci_do_fixups
  pci_bus_add_device
  pci_bus_add_devices
  pciehp_configure_device
  pciehp_handle_presence_or_link_change
  pciehp_ist
  irq_thread_fn

The failure reproduced on two hot-plug attempts and did not occur when the
enclosure was connected before boot.

Fixes: 66d4eadd8d06 ("USB: xhci: BIOS handoff and HW initialization.")
Cc: stable <stable@kernel.org>
Acked-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Signed-off-by: Haowen Bai <calvin.bai@ugreen.com>
Link: https://patch.msgid.link/02C44DCEA968C75D+20260914022743.30852-1-calvin.bai@ugreen.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/pci-quirks.c |   22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1026,15 +1026,22 @@ static void quirk_usb_disable_ehci(struc
  * Returns 0 when the mask bits have the value done.
  * Returns -ETIMEDOUT if this condition is not true after
  * wait_usec microseconds have passed.
+ * Returns -ENODEV if the register reads as all-ones (hardware removed).
  */
 static int handshake(void __iomem *ptr, u32 mask, u32 done,
 		int wait_usec, int delay_usec)
 {
 	u32	result;
+	int	ret;
 
-	return readl_poll_timeout_atomic(ptr, result,
-					 ((result & mask) == done),
-					 delay_usec, wait_usec);
+	ret = readl_poll_timeout_atomic(ptr, result,
+					(result & mask) == done ||
+					PCI_POSSIBLE_ERROR(result),
+					delay_usec, wait_usec);
+	if (PCI_POSSIBLE_ERROR(result))
+		return -ENODEV;
+
+	return ret;
 }
 
 /*
@@ -1205,6 +1212,9 @@ static void quirk_usb_handoff_xhci(struc
 		timeout = handshake(base + ext_cap_offset, XHCI_HC_BIOS_OWNED,
 				0, 1000000, 10);
 
+		if (timeout == -ENODEV)
+			goto iounmap;
+
 		/* Assume a buggy BIOS and take HC ownership anyway */
 		if (timeout) {
 			dev_warn(&pdev->dev,
@@ -1235,6 +1245,9 @@ hc_init:
 	 */
 	timeout = handshake(op_reg_base + XHCI_STS_OFFSET, XHCI_STS_CNR, 0,
 			5000000, 10);
+	if (timeout == -ENODEV)
+		goto iounmap;
+
 	/* Assume a buggy HC and start HC initialization anyway */
 	if (timeout) {
 		val = readl(op_reg_base + XHCI_STS_OFFSET);
@@ -1251,6 +1264,9 @@ hc_init:
 	/* Wait for the HC to halt - poll every 125 usec (one microframe). */
 	timeout = handshake(op_reg_base + XHCI_STS_OFFSET, XHCI_STS_HALT, 1,
 			XHCI_MAX_HALT_USEC, 125);
+	if (timeout == -ENODEV)
+		goto iounmap;
+
 	if (timeout) {
 		val = readl(op_reg_base + XHCI_STS_OFFSET);
 		dev_warn(&pdev->dev,


