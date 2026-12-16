Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441715;
	b=pLs+dPAFUpd/+Q54CU5e7+Xh4h50tQ/SB795HWXvDFOLgfrw0rU5t5d3bznhzkk8LLnB
	 IU47w9+UbevFJ0AQo0XpOZacOMH6CJJXwdKKWD1pqjjfbj2YLqFWKKPoMdi86XzibyOVO
	 0uUC4iXQ1DbSj7nHjpsjuiIWninKE617iN2W/au2Aj9h/+Cqzy+yQ88CzBs43nAv5zG6y
	 1oE/+ALl2Nl+IcO9JTMRmtflyk9ue9qoh8iQZTjTbektOWOC5jg9xQMMZideinnz4ncFB
	 BvkdQIQf+3GmEyCJpjaJ8EsQ4oV9eq+Sgfe+o5HKiq6w75BXgQQzz6Gm3+tlBvLerwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sOKm+opyclviKEcIZpmkFwYMTjG8OaOmaXItkbBBn/I=;
	b=Q/0nNdD/vzF/Y9jrFTLUGrzgZdR8WyoIqaV2h7STqE9LEFI4kjSThpPRZhtj2SyR76Mh
	 BMY8MvsqVJa/EueYeOXKm9TAMdA3EpFWReCtlnqXTSaUxLrWlUP4AeGY4rZXTvgDh4KUB
	 fd9hDNOdcpGYPseiwx/k4Rq/XwalIJ7GbFsDjxoxZFjdNckIHNsUhvHtED/3YCK9QWlsk
	 qSOkxIMpGNGM5fP2AAVONfOPy24vnaexWv8EAJ/e9CaYL653GrojAOOlD+fWamnjgrsoN
	 C4g3DwyPIEx92QD9V0L5RcQWM7EdhDjdvev9nCBBX99pkBNdR8R3lx7QqptLulylozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZGUfGt3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A52606A320;
	Wed, 16 Dec 2026 17:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZGUfGt3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9FB1F00936;
	Wed, 16 Dec 2026 17:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441715;
	bh=sOKm+opyclviKEcIZpmkFwYMTjG8OaOmaXItkbBBn/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZGUfGt3BDE1de7gpNuyv1yNsgFWwMosiJyyQKQ3ifFmKlJfOaLECwz3zUwAFyyh6W
	 zVgeRw/5TGgYOiR+sUWSDk/v0Mw/AwhUCAXYNR6FoS0C1+T9OlWhushuq8L/UsQ3sn
	 dyy7jiOxwUAhlmqJhyL+tGNC/CHk62RrQvqaN8Mw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Haowen Bai <calvin.bai@ugreen.com>
Subject: [PATCH 6.12 524/747] usb: pci-quirks: abort xHCI handoff if MMIO is inaccessible
Date: Wed, 16 Dec 2026 15:49:54 +0100
Message-ID: <20261216145320.009278691@linuxfoundation.org>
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


